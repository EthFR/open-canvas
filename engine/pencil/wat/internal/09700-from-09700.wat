  ;; Function 9700
  ;; Public source: SkRecordCanvas::onClipRect(SkRect const&, SkClipOp, SkCanvas::ClipEdgeStyle) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2838
  (func $fn_9700 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_3305
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 4
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 24
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 20
    i32.or
    local.get 0
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 20
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 0
    local.get 5
    local.get 6
    i32.add
    local.tee 0
    i32.const 20
    i32.add
    i32.store offset=24
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    local.tee 4
    local.get 0
    i32.store offset=4
    local.get 4
    i32.const 13
    i32.store
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    local.get 2
    i32.const 2147483647
    i32.and
    i32.const -2147483648
    i32.const 0
    local.get 3
    i32.const 1
    i32.eq
    select
    i32.or
    i32.store offset=16)
  ;; Function 9701
  ;; Public source: SkRecordCanvas::didTranslate(float, float) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2811
  (func $fn_9701 (type 31) (param i32 f32 f32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 12
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 8
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 8
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 8
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 7
    i32.store
    local.get 0
    local.get 2
    f32.store offset=4
    local.get 0
    local.get 1
    f32.store)
  ;; Function 9702
  ;; Public source: SkRecordCanvas::didScale(float, float) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2812
  (func $fn_9702 (type 31) (param i32 f32 f32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 12
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 8
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 8
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 8
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 8
    i32.store
    local.get 0
    local.get 2
    f32.store offset=4
    local.get 0
    local.get 1
    f32.store)
  ;; Function 9703
  ;; Public source: SkRecordCanvas::didSetM44(SkM44 const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2810
  (func $fn_9703 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 2
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 68
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 64
    i32.or
    local.get 0
    i32.load offset=28
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 64
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 0
    local.get 3
    local.get 4
    i32.add
    local.tee 0
    i32.const -64
    i32.sub
    i32.store offset=24
    local.get 2
    i32.const 3
    i32.shl
    i32.add
    local.tee 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 6
    i32.store
    local.get 0
    local.get 1
    v128.load offset=48 align=4
    v128.store offset=48 align=4
    local.get 0
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=32 align=4
    local.get 0
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=16 align=4
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4)
  ;; Function 9704
  ;; Public source: SkRecordCanvas::didConcat44(SkM44 const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2809
  (func $fn_9704 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 2
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 68
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 64
    i32.or
    local.get 0
    i32.load offset=28
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 64
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 0
    local.get 3
    local.get 4
    i32.add
    local.tee 0
    i32.const -64
    i32.sub
    i32.store offset=24
    local.get 2
    i32.const 3
    i32.shl
    i32.add
    local.tee 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 10
    i32.store
    local.get 0
    local.get 1
    v128.load offset=48 align=4
    v128.store offset=48 align=4
    local.get 0
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=32 align=4
    local.get 0
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=16 align=4
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4)
  ;; Function 9705
  ;; Public source: SkRecordCanvas::didRestore() | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2808
  (func $fn_9705 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    call $fn_2478
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 1
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 44
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 40
    i32.or
    local.get 0
    i32.load offset=28
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 40
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 0
    local.get 3
    local.get 4
    i32.add
    local.tee 0
    i32.const 40
    i32.add
    i32.store offset=24
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.tee 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 1
    i32.store
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    call $fn_5283
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9706
  ;; Public source: SkRecordCanvas::onDoSaveBehind(SkRect const*) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2806
  (func $fn_9706 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2696
      local.tee 2
      local.get 2
      i32.load offset=36
      i32.const 20
      i32.add
      i32.store offset=36
      i32.const 0
      local.get 2
      i32.load offset=24
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.tee 4
      i32.const 16
      i32.or
      local.get 2
      i32.load offset=28
      local.get 3
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 2
        i32.const 20
        i32.add
        i32.const 16
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 2
        i32.load offset=24
        local.tee 3
        i32.sub
        i32.const 3
        i32.and
        local.set 4
      end
      local.get 2
      local.get 3
      local.get 4
      i32.add
      local.tee 3
      i32.const 16
      i32.add
      i32.store offset=24
      local.get 3
      local.get 1
      v128.load align=4
      v128.store align=4
    end
    local.get 0
    i32.load offset=2696
    local.tee 2
    i32.load offset=8
    local.tee 1
    local.get 2
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 2
      call $fn_419
      local.get 2
      i32.load offset=8
      local.set 1
    end
    local.get 2
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 2
    local.get 2
    i32.load offset=36
    i32.const 8
    i32.add
    i32.store offset=36
    local.get 2
    i32.load offset=16
    i32.const 0
    local.get 2
    i32.load offset=24
    local.tee 0
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 4
    i32.or
    local.get 2
    i32.load offset=28
    local.get 0
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 2
      i32.const 20
      i32.add
      i32.const 4
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 2
      i32.load offset=24
      local.tee 0
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 2
    local.get 0
    local.get 4
    i32.add
    local.tee 0
    i32.const 4
    i32.add
    i32.store offset=24
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.tee 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 4
    i32.store
    local.get 0
    local.get 3
    i32.store
    i32.const 0)
  ;; Function 9707
  ;; Initial table slot: 2805
  (func $fn_9707 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        i32.const -1
        local.get 6
        i32.const 2
        i32.shl
        local.tee 3
        i32.const 4
        i32.add
        local.tee 2
        local.get 2
        local.get 3
        i32.lt_u
        select
        call $allocate_or_abort_207
        local.tee 2
        local.get 6
        i32.store
        local.get 2
        i32.const 4
        i32.add
        local.set 7
        i32.const 0
        local.set 2
        local.get 3
        if  ;; label = @3
          local.get 7
          i32.const 0
          local.get 3
          memory.fill
        end
        loop  ;; label = @3
          local.get 2
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 7
            local.get 1
            i32.load offset=8
            local.tee 3
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 7
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            i32.load
            local.set 3
            local.get 5
            local.get 4
            i32.store
            local.get 3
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
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 1
          i32.load offset=12
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load
      local.tee 5
      if  ;; label = @2
        local.get 0
        i32.load offset=2696
        local.tee 4
        local.get 4
        i32.load offset=36
        i32.const 20
        i32.add
        i32.store offset=36
        i32.const 0
        local.get 4
        i32.load offset=24
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        i32.const 16
        i32.or
        local.get 4
        i32.load offset=28
        local.get 2
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 4
          i32.const 20
          i32.add
          i32.const 16
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 4
          i32.load offset=24
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.set 3
        end
        local.get 4
        local.get 2
        local.get 3
        i32.add
        local.tee 8
        i32.const 16
        i32.add
        i32.store offset=24
        local.get 8
        local.get 5
        v128.load align=4
        v128.store align=4
      end
      local.get 1
      i32.load offset=4
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=2696
        local.tee 4
        local.get 4
        i32.load offset=36
        i32.const 56
        i32.add
        i32.store offset=36
        i32.const 0
        local.get 4
        i32.load offset=24
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        i32.const 52
        i32.or
        local.get 4
        i32.load offset=28
        local.get 2
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 4
          i32.const 20
          i32.add
          i32.const 52
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 4
          i32.load offset=24
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.set 3
        end
        local.get 4
        local.get 2
        local.get 3
        i32.add
        local.tee 2
        i32.const 52
        i32.add
        i32.store offset=24
        local.get 2
        local.get 5
        call $fn_286
      else
        i32.const 0
      end
      local.set 5
      local.get 1
      i32.load offset=16
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      f32.load offset=32
      local.set 11
      local.get 0
      i32.load offset=2696
      local.tee 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=12
      i32.eq
      if  ;; label = @2
        local.get 0
        call $fn_419
        local.get 0
        i32.load offset=8
        local.set 3
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 0
      local.get 0
      i32.load offset=36
      i32.const 36
      i32.add
      i32.store offset=36
      local.get 0
      i32.load offset=16
      local.get 0
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 10
      i32.const 32
      i32.or
      local.get 0
      i32.load offset=28
      local.get 2
      i32.sub
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 0
        i32.const 20
        i32.add
        i32.const 32
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 0
        i32.load offset=24
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
      else
        local.get 10
      end
      local.get 2
      i32.add
      local.tee 0
      i32.const 32
      i32.add
      i32.store offset=24
      local.get 3
      i32.const 3
      i32.shl
      i32.add
      local.tee 2
      local.get 0
      i32.store offset=4
      local.get 2
      i32.const 3
      i32.store
      local.get 0
      local.get 4
      i32.store offset=8
      local.get 0
      local.get 5
      i32.store offset=4
      local.get 0
      local.get 8
      i32.store
      local.get 1
      i32.load offset=28
      local.set 2
      local.get 0
      local.get 11
      f32.store offset=16
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 1
      i32.load offset=20
      local.set 1
      local.get 0
      local.get 6
      i32.store offset=28
      local.get 0
      local.get 7
      i32.store offset=24
      local.get 0
      local.get 1
      i32.store offset=20
      i32.const 1
      return
    end
    unreachable)
  ;; Function 9708
  ;; Public source: SkRecordCanvas::willSave() | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2804
  (func $fn_9708 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 1
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    i32.load offset=16
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
    i32.const 1854472
    i32.store offset=4
    local.get 0
    i32.const 2
    i32.store)
  ;; Function 9709
  ;; Initial table slot: 2830
  (func $fn_9709 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    local.get 1
    local.get 2
    local.get 13
    i32.const 12
    i32.add
    local.get 13
    i32.const 8
    i32.add
    call $fn_5800
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          i32.const 82595525
          i32.ge_u
          br_if 1 (;@2;)
          local.get 2
          i32.const 52
          i32.mul
          local.tee 8
          i32.const 4
          i32.add
          call $allocate_or_abort_207
          local.tee 9
          local.get 2
          i32.store
          local.get 9
          i32.const 4
          i32.add
          local.tee 14
          local.get 8
          i32.add
          local.set 9
          local.get 14
          local.set 8
          loop  ;; label = @4
            local.get 8
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 8
            i32.const 0
            i32.store8 offset=48
            local.get 8
            i64.const 1065353216
            i64.store offset=40 align=4
            local.get 8
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 8
            i64.const -4294967296
            i64.store offset=32 align=4
            local.get 8
            i32.const 52
            i32.add
            local.tee 8
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 0
          local.set 8
          loop  ;; label = @4
            block  ;; label = @5
              local.get 14
              local.get 8
              i32.const 52
              i32.mul
              local.tee 12
              i32.add
              local.tee 9
              local.get 1
              local.get 12
              i32.add
              local.tee 12
              i32.eq
              br_if 0 (;@5;)
              local.get 12
              i32.load
              local.tee 11
              if  ;; label = @6
                local.get 11
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 9
              i32.load
              local.set 10
              local.get 9
              local.get 11
              i32.store
              local.get 10
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 10
              local.get 10
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 9
            local.get 12
            v128.load offset=4 align=4
            v128.store offset=4 align=4
            local.get 9
            local.get 12
            i64.load offset=41 align=1
            i64.store offset=41 align=1
            local.get 9
            local.get 12
            i64.load offset=36 align=4
            i64.store offset=36 align=4
            local.get 9
            local.get 12
            v128.load offset=20 align=4
            v128.store offset=20 align=4
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        if  ;; label = @3
          local.get 0
          i32.load offset=2696
          local.tee 1
          local.get 1
          i32.load offset=36
          i32.const 56
          i32.add
          i32.store offset=36
          local.get 1
          i32.const 0
          local.get 1
          i32.load offset=24
          local.tee 12
          i32.sub
          i32.const 3
          i32.and
          local.tee 8
          i32.const 52
          i32.or
          local.get 1
          i32.load offset=28
          local.get 12
          i32.sub
          i32.gt_u
          if (result i32)  ;; label = @4
            local.get 1
            i32.const 20
            i32.add
            i32.const 52
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 1
            i32.load offset=24
            local.tee 12
            i32.sub
            i32.const 3
            i32.and
          else
            local.get 8
          end
          local.get 12
          i32.add
          local.tee 1
          i32.const 52
          i32.add
          i32.store offset=24
          local.get 1
          local.get 6
          call $fn_286
          local.set 16
        end
        i32.const 0
        local.set 12
        i32.const 0
        local.set 1
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=2696
          local.tee 1
          local.get 13
          i32.load offset=12
          local.tee 10
          i32.const 3
          i32.shl
          local.tee 9
          local.get 1
          i32.load offset=36
          i32.add
          i32.const 4
          i32.add
          i32.store offset=36
          local.get 10
          i32.const 536870912
          i32.ge_u
          br_if 2 (;@1;)
          local.get 1
          i32.const 0
          local.get 1
          i32.load offset=24
          local.tee 6
          i32.sub
          i32.const 3
          i32.and
          local.tee 8
          local.get 9
          i32.or
          local.get 1
          i32.load offset=28
          local.get 6
          i32.sub
          i32.gt_u
          if (result i32)  ;; label = @4
            local.get 1
            i32.const 20
            i32.add
            local.get 9
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 1
            i32.load offset=24
            local.tee 6
            i32.sub
            i32.const 3
            i32.and
          else
            local.get 8
          end
          local.get 6
          i32.add
          local.tee 1
          local.get 9
          i32.add
          i32.store offset=24
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 6
          i32.const 0
          local.set 9
          block  ;; label = @4
            local.get 10
            i32.const 6
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 3
            i32.sub
            i32.const 16
            i32.lt_u
            br_if 0 (;@4;)
            local.get 10
            i32.const 536870910
            i32.and
            local.set 9
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 1
              local.get 8
              i32.const 3
              i32.shl
              local.tee 11
              i32.add
              local.get 3
              local.get 11
              i32.add
              v128.load align=4
              v128.store align=4
              local.get 8
              i32.const 2
              i32.add
              local.tee 8
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 9
            local.get 10
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 10
          local.get 9
          local.tee 8
          i32.sub
          i32.const 3
          i32.and
          local.tee 11
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 8
              i32.const 3
              i32.shl
              local.tee 15
              i32.add
              local.get 3
              local.get 15
              i32.add
              i64.load align=4
              i64.store align=4
              local.get 8
              i32.const 1
              i32.add
              local.set 8
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 9
          local.get 10
          i32.sub
          i32.const -4
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 1
            local.get 8
            i32.const 3
            i32.shl
            local.tee 6
            i32.add
            local.get 3
            local.get 6
            i32.add
            i64.load align=4
            i64.store align=4
            local.get 1
            local.get 6
            i32.const 8
            i32.add
            local.tee 9
            i32.add
            local.get 3
            local.get 9
            i32.add
            i64.load align=4
            i64.store align=4
            local.get 1
            local.get 6
            i32.const 16
            i32.add
            local.tee 9
            i32.add
            local.get 3
            local.get 9
            i32.add
            i64.load align=4
            i64.store align=4
            local.get 1
            local.get 6
            i32.const 24
            i32.add
            local.tee 6
            i32.add
            local.get 3
            local.get 6
            i32.add
            i64.load align=4
            i64.store align=4
            local.get 8
            i32.const 4
            i32.add
            local.tee 8
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=2696
          local.tee 3
          local.get 13
          i32.load offset=8
          local.tee 9
          i32.const 40
          i32.mul
          local.tee 8
          local.get 3
          i32.load offset=36
          i32.add
          i32.const 4
          i32.add
          i32.store offset=36
          local.get 9
          i32.const 107374183
          i32.ge_u
          br_if 2 (;@1;)
          i32.const 0
          local.get 3
          i32.load offset=24
          local.tee 12
          i32.sub
          i32.const 3
          i32.and
          local.tee 6
          local.get 8
          i32.or
          local.get 3
          i32.load offset=28
          local.get 12
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 3
            i32.const 20
            i32.add
            local.get 8
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 3
            i32.load offset=24
            local.tee 12
            i32.sub
            i32.const 3
            i32.and
            local.set 6
          end
          local.get 3
          local.get 6
          local.get 12
          i32.add
          local.tee 12
          local.get 8
          i32.add
          i32.store offset=24
          local.get 9
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 6
          i32.const 0
          local.set 8
          local.get 9
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 9
            i32.const 134217724
            i32.and
            local.set 15
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 12
              local.get 8
              i32.const 40
              i32.mul
              local.tee 11
              i32.add
              local.tee 10
              local.get 4
              local.get 11
              i32.add
              local.tee 11
              v128.load align=4
              v128.store align=4
              local.get 10
              local.get 11
              i64.load offset=32 align=4
              i64.store offset=32 align=4
              local.get 10
              local.get 11
              v128.load offset=16 align=4
              v128.store offset=16 align=4
              local.get 12
              local.get 8
              i32.const 1
              i32.or
              i32.const 40
              i32.mul
              local.tee 11
              i32.add
              local.tee 10
              local.get 4
              local.get 11
              i32.add
              local.tee 11
              i64.load offset=32 align=4
              i64.store offset=32 align=4
              local.get 10
              local.get 11
              v128.load offset=16 align=4
              v128.store offset=16 align=4
              local.get 10
              local.get 11
              v128.load align=4
              v128.store align=4
              local.get 12
              local.get 8
              i32.const 2
              i32.or
              i32.const 40
              i32.mul
              local.tee 11
              i32.add
              local.tee 10
              local.get 4
              local.get 11
              i32.add
              local.tee 11
              i64.load offset=32 align=4
              i64.store offset=32 align=4
              local.get 10
              local.get 11
              v128.load offset=16 align=4
              v128.store offset=16 align=4
              local.get 10
              local.get 11
              v128.load align=4
              v128.store align=4
              local.get 12
              local.get 8
              i32.const 3
              i32.or
              i32.const 40
              i32.mul
              local.tee 11
              i32.add
              local.tee 10
              local.get 4
              local.get 11
              i32.add
              local.tee 11
              i64.load offset=32 align=4
              i64.store offset=32 align=4
              local.get 10
              local.get 11
              v128.load offset=16 align=4
              v128.store offset=16 align=4
              local.get 10
              local.get 11
              v128.load align=4
              v128.store align=4
              local.get 8
              i32.const 4
              i32.add
              local.set 8
              local.get 3
              i32.const 4
              i32.add
              local.tee 3
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 9
          i32.const 3
          i32.and
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 12
            local.get 8
            i32.const 40
            i32.mul
            local.tee 9
            i32.add
            local.tee 3
            local.get 4
            local.get 9
            i32.add
            local.tee 9
            v128.load align=4
            v128.store align=4
            local.get 3
            local.get 9
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 3
            local.get 9
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 8
            i32.const 1
            i32.add
            local.set 8
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=2696
        local.tee 0
        i32.load offset=8
        local.tee 3
        local.get 0
        i32.load offset=12
        i32.eq
        if  ;; label = @3
          local.get 0
          call $fn_419
          local.get 0
          i32.load offset=8
          local.set 3
        end
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=8
        local.get 0
        local.get 0
        i32.load offset=36
        i32.const 56
        i32.add
        i32.store offset=36
        local.get 0
        i32.load offset=16
        i32.const 0
        local.get 0
        i32.load offset=24
        local.tee 4
        i32.sub
        i32.const 3
        i32.and
        local.tee 6
        i32.const 52
        i32.or
        local.get 0
        i32.load offset=28
        local.get 4
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 20
          i32.add
          i32.const 52
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 0
          i32.load offset=24
          local.tee 4
          i32.sub
          i32.const 3
          i32.and
          local.set 6
        end
        local.get 0
        local.get 4
        local.get 6
        i32.add
        local.tee 0
        i32.const 52
        i32.add
        i32.store offset=24
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        local.get 0
        i32.store offset=4
        local.get 3
        i32.const 41
        i32.store
        local.get 0
        local.get 12
        i32.store offset=20
        local.get 0
        local.get 1
        i32.store offset=16
        local.get 0
        local.get 2
        i32.store offset=12
        local.get 0
        local.get 2
        i32.store offset=8
        local.get 0
        local.get 14
        i32.store offset=4
        local.get 0
        local.get 16
        i32.store
        local.get 0
        local.get 5
        i64.load align=4
        i64.store offset=24 align=4
        local.get 0
        local.get 5
        v128.load offset=8 align=4
        v128.store offset=32 align=4
        local.get 0
        local.get 7
        i32.store offset=48
        local.get 13
        i32.const 16
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 9710
  ;; Initial table slot: 54
  (func $fn_9710 (type 0) (param i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    call_indirect (type 0))
  ;; Function 9711
  ;; Public source: SkRecordCanvas::onDrawEdgeAAQuad(SkRect const&, SkPoint const*, SkCanvas::QuadAAFlags, SkRGBA4f<(SkAlphaType)3> const&, SkBlendMode) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2837
  (func $fn_9711 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2696
      local.tee 7
      local.get 7
      i32.load offset=36
      i32.const 36
      i32.add
      i32.store offset=36
      i32.const 0
      local.get 7
      i32.load offset=24
      local.tee 6
      i32.sub
      i32.const 3
      i32.and
      local.tee 8
      i32.const 32
      i32.or
      local.get 7
      i32.load offset=28
      local.get 6
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 7
        i32.const 20
        i32.add
        i32.const 32
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 7
        i32.load offset=24
        local.tee 6
        i32.sub
        i32.const 3
        i32.and
        local.set 8
      end
      local.get 7
      local.get 6
      local.get 8
      i32.add
      local.tee 6
      i32.const 32
      i32.add
      i32.store offset=24
      local.get 6
      local.get 2
      i64.load align=4
      i64.store align=4
      local.get 6
      local.get 2
      i64.load offset=8 align=4
      i64.store offset=8 align=4
      local.get 6
      local.get 2
      i64.load offset=16 align=4
      i64.store offset=16 align=4
      local.get 6
      local.get 2
      i64.load offset=24 align=4
      i64.store offset=24 align=4
    end
    local.get 0
    i32.load offset=2696
    local.tee 2
    i32.load offset=8
    local.tee 0
    local.get 2
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 2
      call $fn_419
      local.get 2
      i32.load offset=8
      local.set 0
    end
    local.get 2
    local.get 0
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 2
    local.get 2
    i32.load offset=36
    i32.const 48
    i32.add
    i32.store offset=36
    local.get 2
    i32.load offset=16
    i32.const 0
    local.get 2
    i32.load offset=24
    local.tee 7
    i32.sub
    i32.const 3
    i32.and
    local.tee 8
    i32.const 44
    i32.or
    local.get 2
    i32.load offset=28
    local.get 7
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 2
      i32.const 20
      i32.add
      i32.const 44
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 2
      i32.load offset=24
      local.tee 7
      i32.sub
      i32.const 3
      i32.and
      local.set 8
    end
    local.get 2
    local.get 7
    local.get 8
    i32.add
    local.tee 2
    i32.const 44
    i32.add
    i32.store offset=24
    local.get 0
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
    local.get 2
    i32.store offset=4
    local.get 0
    i32.const 40
    i32.store
    local.get 1
    v128.load align=4
    local.set 10
    local.get 2
    local.get 3
    i32.store offset=20
    local.get 2
    local.get 6
    i32.store offset=16
    local.get 2
    local.get 10
    v128.store align=4
    local.get 2
    local.get 4
    v128.load align=4
    v128.store offset=24 align=4
    local.get 2
    local.get 5
    i32.store offset=40)
  ;; Function 9712
  ;; Initial table slot: 2833
  (func $fn_9712 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 12
    i32.add
    local.get 2
    call $fn_236
    local.set 7
    local.get 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 4
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 28
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 2
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 24
    i32.or
    local.get 0
    i32.load offset=28
    local.get 2
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 24
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 2
    local.get 5
    i32.add
    local.tee 0
    i32.const 24
    i32.add
    i32.store offset=24
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    local.tee 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 39
    i32.store
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.const 16
    i32.add
    local.get 7
    call $fn_234
    drop
    local.get 0
    local.get 3
    i32.store offset=20
    local.get 7
    call $fn_209
    drop
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9713
  ;; Initial table slot: 2834
  (func $fn_9713 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 52
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 48
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 48
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 48
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 38
    i32.store
    local.get 1
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 3
    i32.store
    local.get 0
    local.get 1
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 0
    local.get 2
    i64.load offset=32 align=4
    i64.store offset=40 align=4
    local.get 0
    local.get 2
    v128.load offset=16 align=4
    v128.store offset=24 align=4
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=8 align=4)
  ;; Function 9714
  ;; Initial table slot: 2829
  (func $fn_9714 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 9
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=2696
      local.tee 10
      local.get 10
      i32.load offset=36
      i32.const 56
      i32.add
      i32.store offset=36
      i32.const 0
      local.get 10
      i32.load offset=24
      local.tee 14
      i32.sub
      i32.const 3
      i32.and
      local.tee 12
      i32.const 52
      i32.or
      local.get 10
      i32.load offset=28
      local.get 14
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 10
        i32.const 20
        i32.add
        i32.const 52
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 10
        i32.load offset=24
        local.tee 14
        i32.sub
        i32.const 3
        i32.and
        local.set 12
      end
      local.get 10
      local.get 12
      local.get 14
      i32.add
      local.tee 10
      i32.const 52
      i32.add
      i32.store offset=24
      local.get 10
      local.get 9
      call $fn_286
    else
      i32.const 0
    end
    local.set 17
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    i32.const 0
    local.set 14
    i32.const 0
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2696
        local.tee 11
        local.get 5
        i32.const 4
        i32.shl
        local.tee 10
        local.get 11
        i32.load offset=36
        i32.add
        i32.const 4
        i32.add
        i32.store offset=36
        local.get 5
        i32.const 268435456
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 11
        i32.load offset=24
        local.tee 9
        i32.sub
        i32.const 3
        i32.and
        local.tee 15
        local.get 10
        i32.or
        local.get 11
        i32.load offset=28
        local.get 9
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 11
          i32.const 20
          i32.add
          local.get 10
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 11
          i32.load offset=24
          local.tee 9
          i32.sub
          i32.const 3
          i32.and
          local.set 15
        end
        local.get 11
        local.get 9
        local.get 15
        i32.add
        local.tee 9
        local.get 10
        i32.add
        i32.store offset=24
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 15
        i32.const 0
        local.set 11
        local.get 5
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 268435452
          i32.and
          local.set 12
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 9
            local.get 11
            i32.const 4
            i32.shl
            local.tee 16
            i32.add
            local.get 2
            local.get 16
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 9
            local.get 16
            i32.const 16
            i32.or
            local.tee 13
            i32.add
            local.get 2
            local.get 13
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 9
            local.get 16
            i32.const 32
            i32.or
            local.tee 13
            i32.add
            local.get 2
            local.get 13
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 9
            local.get 16
            i32.const 48
            i32.or
            local.tee 13
            i32.add
            local.get 2
            local.get 13
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 11
            i32.const 4
            i32.add
            local.set 11
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 3
        i32.and
        local.tee 13
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 9
          local.get 11
          i32.const 4
          i32.shl
          local.tee 10
          i32.add
          local.get 2
          local.get 10
          i32.add
          v128.load align=4
          v128.store align=4
          local.get 11
          i32.const 1
          i32.add
          local.set 11
          local.get 15
          i32.const 1
          i32.add
          local.tee 15
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2696
        local.tee 10
        local.get 5
        i32.const 4
        i32.shl
        local.tee 2
        local.get 10
        i32.load offset=36
        i32.add
        i32.const 4
        i32.add
        i32.store offset=36
        local.get 5
        i32.const 268435456
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 10
        i32.load offset=24
        local.tee 14
        i32.sub
        i32.const 3
        i32.and
        local.tee 12
        local.get 2
        i32.or
        local.get 10
        i32.load offset=28
        local.get 14
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 10
          i32.const 20
          i32.add
          local.get 2
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 10
          i32.load offset=24
          local.tee 14
          i32.sub
          i32.const 3
          i32.and
          local.set 12
        end
        local.get 10
        local.get 12
        local.get 14
        i32.add
        local.tee 14
        local.get 2
        i32.add
        i32.store offset=24
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 12
        i32.const 0
        local.set 11
        local.get 5
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 268435452
          i32.and
          local.set 10
          i32.const 0
          local.set 15
          loop  ;; label = @4
            local.get 14
            local.get 11
            i32.const 4
            i32.shl
            local.tee 13
            i32.add
            local.get 3
            local.get 13
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 14
            local.get 13
            i32.const 16
            i32.or
            local.tee 2
            i32.add
            local.get 2
            local.get 3
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 14
            local.get 13
            i32.const 32
            i32.or
            local.tee 2
            i32.add
            local.get 2
            local.get 3
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 14
            local.get 13
            i32.const 48
            i32.or
            local.tee 2
            i32.add
            local.get 2
            local.get 3
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 11
            i32.const 4
            i32.add
            local.set 11
            local.get 15
            i32.const 4
            i32.add
            local.tee 15
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 3
        i32.and
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 14
          local.get 11
          i32.const 4
          i32.shl
          local.tee 2
          i32.add
          local.get 2
          local.get 3
          i32.add
          v128.load align=4
          v128.store align=4
          local.get 11
          i32.const 1
          i32.add
          local.set 11
          local.get 12
          i32.const 1
          i32.add
          local.tee 12
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 16
      i32.const 0
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2696
        local.tee 3
        local.get 5
        i32.const 2
        i32.shl
        local.tee 2
        local.get 3
        i32.load offset=36
        i32.add
        i32.const 4
        i32.add
        i32.store offset=36
        local.get 5
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 3
        i32.load offset=24
        local.tee 12
        i32.sub
        i32.const 3
        i32.and
        local.tee 15
        local.get 2
        i32.or
        local.get 3
        i32.load offset=28
        local.get 12
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 3
          i32.const 20
          i32.add
          local.get 2
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 3
          i32.load offset=24
          local.tee 12
          i32.sub
          i32.const 3
          i32.and
          local.set 15
        end
        local.get 3
        local.get 2
        local.get 12
        local.get 15
        i32.add
        local.tee 2
        i32.add
        i32.store offset=24
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        i32.const 0
        local.set 10
        block  ;; label = @3
          local.get 5
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 1073741820
          i32.and
          local.set 10
          i32.const 0
          local.set 11
          loop  ;; label = @4
            local.get 2
            local.get 11
            i32.const 2
            i32.shl
            local.tee 13
            i32.add
            local.get 4
            local.get 13
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 11
            i32.const 4
            i32.add
            local.tee 11
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 10
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 10
        local.set 11
        local.get 5
        i32.const 3
        i32.and
        local.tee 12
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 11
            i32.const 2
            i32.shl
            local.tee 13
            i32.add
            local.get 4
            local.get 13
            i32.add
            i32.load
            i32.store
            local.get 11
            i32.const 1
            i32.add
            local.set 11
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 5
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          local.get 11
          i32.const 2
          i32.shl
          local.tee 10
          i32.add
          local.get 4
          local.get 10
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 10
          i32.const 4
          i32.add
          local.tee 3
          i32.add
          local.get 3
          local.get 4
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 10
          i32.const 8
          i32.add
          local.tee 3
          i32.add
          local.get 3
          local.get 4
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 10
          i32.const 12
          i32.add
          local.tee 3
          i32.add
          local.get 3
          local.get 4
          i32.add
          i32.load
          i32.store
          local.get 11
          i32.const 4
          i32.add
          local.tee 11
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      if  ;; label = @2
        local.get 0
        i32.load offset=2696
        local.tee 10
        local.get 10
        i32.load offset=36
        i32.const 20
        i32.add
        i32.store offset=36
        i32.const 0
        local.get 10
        i32.load offset=24
        local.tee 3
        i32.sub
        i32.const 3
        i32.and
        local.tee 4
        i32.const 16
        i32.or
        local.get 10
        i32.load offset=28
        local.get 3
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 10
          i32.const 20
          i32.add
          i32.const 16
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 10
          i32.load offset=24
          local.tee 3
          i32.sub
          i32.const 3
          i32.and
          local.set 4
        end
        local.get 10
        local.get 3
        local.get 4
        i32.add
        local.tee 16
        i32.const 16
        i32.add
        i32.store offset=24
        local.get 16
        local.get 8
        v128.load align=4
        v128.store align=4
      end
      local.get 0
      i32.load offset=2696
      local.tee 3
      i32.load offset=8
      local.tee 4
      local.get 3
      i32.load offset=12
      i32.eq
      if  ;; label = @2
        local.get 3
        call $fn_419
        local.get 3
        i32.load offset=8
        local.set 4
      end
      local.get 3
      local.get 4
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 3
      local.get 3
      i32.load offset=36
      i32.const 60
      i32.add
      i32.store offset=36
      local.get 3
      i32.load offset=16
      i32.const 0
      local.get 3
      i32.load offset=24
      local.tee 11
      i32.sub
      i32.const 3
      i32.and
      local.tee 12
      i32.const 56
      i32.or
      local.get 3
      i32.load offset=28
      local.get 11
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 20
        i32.add
        i32.const 56
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 3
        i32.load offset=24
        local.tee 11
        i32.sub
        i32.const 3
        i32.and
        local.set 12
      end
      local.get 3
      local.get 11
      local.get 12
      i32.add
      local.tee 3
      i32.const 56
      i32.add
      i32.store offset=24
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      local.tee 0
      local.get 3
      i32.store offset=4
      local.get 0
      i32.const 35
      i32.store
      local.get 3
      local.get 6
      i32.store offset=24
      local.get 3
      local.get 5
      i32.store offset=20
      local.get 3
      local.get 2
      i32.store offset=16
      local.get 3
      local.get 14
      i32.store offset=12
      local.get 3
      local.get 9
      i32.store offset=8
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 3
      local.get 17
      i32.store
      local.get 3
      local.get 7
      i64.load align=4
      i64.store offset=28 align=4
      local.get 3
      local.get 7
      v128.load offset=8 align=4
      v128.store offset=36 align=4
      local.get 3
      local.get 16
      i32.store offset=52
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9715
  ;; Public source: SkRecordCanvas::onDrawPatch(SkPoint const*, unsigned int const*, SkPoint const*, SkBlendMode, SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2824
  (func $fn_9715 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2696
      local.tee 7
      local.get 7
      i32.load offset=36
      i32.const 100
      i32.add
      i32.store offset=36
      i32.const 0
      local.get 7
      i32.load offset=24
      local.tee 6
      i32.sub
      i32.const 3
      i32.and
      local.tee 9
      i32.const 96
      i32.or
      local.get 7
      i32.load offset=28
      local.get 6
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 7
        i32.const 20
        i32.add
        i32.const 96
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 7
        i32.load offset=24
        local.tee 6
        i32.sub
        i32.const 3
        i32.and
        local.set 9
      end
      local.get 7
      local.get 6
      local.get 9
      i32.add
      local.tee 6
      i32.const 96
      i32.add
      i32.store offset=24
      local.get 6
      local.get 1
      i64.load align=4
      i64.store align=4
      local.get 6
      local.get 1
      i64.load offset=8 align=4
      i64.store offset=8 align=4
      local.get 6
      local.get 1
      i64.load offset=16 align=4
      i64.store offset=16 align=4
      local.get 6
      local.get 1
      i64.load offset=24 align=4
      i64.store offset=24 align=4
      local.get 6
      local.get 1
      i64.load offset=32 align=4
      i64.store offset=32 align=4
      local.get 6
      local.get 1
      i64.load offset=40 align=4
      i64.store offset=40 align=4
      local.get 6
      local.get 1
      i64.load offset=48 align=4
      i64.store offset=48 align=4
      local.get 6
      local.get 1
      i64.load offset=56 align=4
      i64.store offset=56 align=4
      local.get 6
      local.get 1
      i64.load offset=64 align=4
      i64.store offset=64 align=4
      local.get 6
      local.get 1
      i64.load offset=72 align=4
      i64.store offset=72 align=4
      local.get 6
      local.get 1
      i64.load offset=80 align=4
      i64.store offset=80 align=4
      local.get 6
      local.get 1
      i64.load offset=88 align=4
      i64.store offset=88 align=4
    end
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=2696
      local.tee 1
      local.get 1
      i32.load offset=36
      i32.const 20
      i32.add
      i32.store offset=36
      i32.const 0
      local.get 1
      i32.load offset=24
      local.tee 8
      i32.sub
      i32.const 3
      i32.and
      local.tee 7
      i32.const 16
      i32.or
      local.get 1
      i32.load offset=28
      local.get 8
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.const 20
        i32.add
        i32.const 16
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 1
        i32.load offset=24
        local.tee 8
        i32.sub
        i32.const 3
        i32.and
        local.set 7
      end
      local.get 1
      local.get 7
      local.get 8
      i32.add
      local.tee 8
      i32.const 16
      i32.add
      i32.store offset=24
      local.get 8
      local.get 2
      i32.load
      i32.store
      local.get 8
      local.get 2
      i32.load offset=4
      i32.store offset=4
      local.get 8
      local.get 2
      i32.load offset=8
      i32.store offset=8
      local.get 8
      local.get 2
      i32.load offset=12
      i32.store offset=12
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2696
      local.tee 1
      local.get 1
      i32.load offset=36
      i32.const 36
      i32.add
      i32.store offset=36
      i32.const 0
      local.get 1
      i32.load offset=24
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 7
      i32.const 32
      i32.or
      local.get 1
      i32.load offset=28
      local.get 2
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.const 20
        i32.add
        i32.const 32
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 1
        i32.load offset=24
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.set 7
      end
      local.get 1
      local.get 2
      local.get 7
      i32.add
      local.tee 2
      i32.const 32
      i32.add
      i32.store offset=24
      local.get 2
      local.get 3
      i64.load align=4
      i64.store align=4
      local.get 2
      local.get 3
      i64.load offset=8 align=4
      i64.store offset=8 align=4
      local.get 2
      local.get 3
      i64.load offset=16 align=4
      i64.store offset=16 align=4
      local.get 2
      local.get 3
      i64.load offset=24 align=4
      i64.store offset=24 align=4
    end
    local.get 0
    i32.load offset=2696
    local.tee 1
    i32.load offset=8
    local.tee 3
    local.get 1
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 1
      call $fn_419
      local.get 1
      i32.load offset=8
      local.set 3
    end
    local.get 1
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 1
    local.get 1
    i32.load offset=36
    i32.const 72
    i32.add
    i32.store offset=36
    local.get 1
    i32.load offset=16
    i32.const 0
    local.get 1
    i32.load offset=24
    local.tee 0
    i32.sub
    i32.const 3
    i32.and
    local.tee 7
    i32.const 68
    i32.or
    local.get 1
    i32.load offset=28
    local.get 0
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 1
      i32.const 20
      i32.add
      i32.const 68
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 1
      i32.load offset=24
      local.tee 0
      i32.sub
      i32.const 3
      i32.and
      local.set 7
    end
    local.get 1
    local.get 0
    local.get 7
    i32.add
    local.tee 0
    i32.const 68
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 27
    i32.store
    local.get 0
    local.get 5
    call $fn_286
    local.tee 0
    local.get 4
    i32.store offset=64
    local.get 0
    local.get 2
    i32.store offset=60
    local.get 0
    local.get 8
    i32.store offset=56
    local.get 0
    local.get 6
    i32.store offset=52)
  ;; Function 9716
  ;; Initial table slot: 2832
  (func $fn_9716 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 6
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 6
    end
    local.get 0
    local.get 6
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 132
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 128
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 128
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 128
    i32.add
    i32.store offset=24
    local.get 6
    i32.const 3
    i32.shl
    i32.add
    local.tee 6
    local.get 0
    i32.store offset=4
    local.get 6
    i32.const 37
    i32.store
    local.get 0
    local.get 3
    call $fn_286
    local.tee 7
    i32.const 52
    i32.add
    local.set 0
    local.get 1
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 3
    i32.store
    local.get 1
    i32.load offset=4
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 1
    i32.load offset=8
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 1
    i32.load offset=12
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 3
    i32.store offset=12
    local.get 0
    i64.const 17179869184
    i64.store offset=28 align=4
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=24
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.add
      local.get 0
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 4
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 6
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 6
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 1
      i32.load offset=28
      local.tee 4
      local.get 0
      i32.load offset=32
      i32.const 1
      i32.shr_u
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 5
        local.get 4
        i32.const 1073741824
        i32.ge_u
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=28
          local.set 5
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
        local.get 4
        local.get 5
        i32.add
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 3
        i32.load offset=12
        local.set 8
        local.get 3
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          i32.const 2
          i32.shl
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          i32.load offset=24
          local.get 5
          memory.copy
        end
        local.get 0
        i32.load8_u offset=32
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 4
        i32.store offset=24
        local.get 0
        local.get 8
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.or
        i32.store offset=32
        local.get 1
        i32.load offset=28
        local.set 4
      end
      local.get 0
      local.get 4
      i32.store offset=28
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      local.set 8
      loop  ;; label = @2
        local.get 6
        i32.const 2
        i32.shl
        local.tee 5
        local.get 0
        i32.load offset=24
        i32.add
        local.get 5
        local.get 8
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load offset=28
          local.set 4
        end
        local.get 5
        i32.store
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=68
    i32.store offset=68
    local.get 0
    local.get 1
    v128.load offset=52 align=4
    v128.store offset=52 align=4
    local.get 0
    local.get 1
    v128.load offset=36 align=4
    v128.store offset=36 align=4
    local.get 2
    i32.load
    local.set 0
    local.get 2
    i32.const 0
    i32.store
    local.get 7
    local.get 0
    i32.store offset=124)
  ;; Function 9717
  ;; Initial table slot: 2831
  (func $fn_9717 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 4
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const -64
    i32.sub
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 60
    i32.or
    local.get 0
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 60
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 0
    local.get 5
    local.get 6
    i32.add
    local.tee 0
    i32.const 60
    i32.add
    i32.store offset=24
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    local.tee 4
    local.get 0
    i32.store offset=4
    local.get 4
    i32.const 36
    i32.store
    local.get 0
    local.get 3
    call $fn_286
    local.tee 0
    local.get 2
    i32.store offset=56
    local.get 0
    local.get 1
    i32.store offset=52)
  ;; Function 9718
  ;; Initial table slot: 2836
  (func $fn_9718 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 1
    call $via_picture_recorder_finish_3566
    local.get 0
    i32.load offset=2692
    i32.add
    i32.store offset=2692
    local.get 3
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=2696
      local.tee 4
      local.get 4
      i32.load offset=36
      i32.const 56
      i32.add
      i32.store offset=36
      local.get 4
      i32.const 0
      local.get 4
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.tee 6
      i32.const 52
      i32.or
      local.get 4
      i32.load offset=28
      local.get 5
      i32.sub
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 4
        i32.const 20
        i32.add
        i32.const 52
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 4
        i32.load offset=24
        local.tee 5
        i32.sub
        i32.const 3
        i32.and
      else
        local.get 6
      end
      local.get 5
      i32.add
      local.tee 4
      i32.const 52
      i32.add
      i32.store offset=24
      local.get 4
      local.get 3
      call $fn_286
    else
      i32.const 0
    end
    local.set 6
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 2
    i32.const 908636
    local.get 2
    select
    local.set 2
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 52
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 48
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 48
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 48
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 28
    i32.store
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 6
    i32.store
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    call $fn_5283)
  ;; Function 9719
  ;; Initial table slot: 2823
  (func $fn_9719 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 12
              i32.add
              local.get 1
              call $fn_5489
              local.get 4
              i32.load offset=12
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            i32.const 1
            i32.atomic.rmw.add
            drop
            local.get 1
            i32.load offset=8
            if  ;; label = @5
              local.get 1
              f32.load offset=32
              local.set 9
              local.get 1
              f32.load offset=28
              local.set 10
              br 2 (;@3;)
            end
            local.get 4
            i32.const 12
            i32.add
            local.get 1
            call $fn_5489
            local.get 4
            i32.load offset=12
            local.set 5
            local.get 4
            i32.const 0
            i32.store offset=12
            local.get 3
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              call $fn_756
              call $free_if_nonzero_208
            end
            local.get 4
            i32.load offset=12
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            call $fn_756
            call $free_if_nonzero_208
          end
          local.get 1
          f32.load offset=32
          local.set 9
          local.get 1
          f32.load offset=28
          local.set 10
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          local.set 3
        end
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      i32.const 1
    end
    local.set 7
    local.get 0
    i32.load offset=2696
    local.tee 1
    i32.load offset=8
    local.tee 0
    local.get 1
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 1
      call $fn_419
      local.get 1
      i32.load offset=8
      local.set 0
    end
    local.get 1
    local.get 0
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 1
    local.get 1
    i32.load offset=36
    i32.const 68
    i32.add
    i32.store offset=36
    local.get 1
    i32.load offset=16
    i32.const 0
    local.get 1
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 64
    i32.or
    local.get 1
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 1
      i32.const 20
      i32.add
      i32.const 64
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 1
      i32.load offset=24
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
    local.tee 1
    i32.const -64
    i32.sub
    i32.store offset=24
    local.get 0
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 33
    i32.store
    local.get 1
    local.get 2
    call $fn_286
    local.tee 0
    local.get 9
    f32.store offset=60
    local.get 0
    local.get 10
    f32.store offset=56
    local.get 0
    local.get 3
    i32.store offset=52
    block  ;; label = @1
      local.get 7
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      call $fn_756
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9720
  ;; Initial table slot: 2844
  (func $fn_9720 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 60
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 56
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 56
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 56
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 34
    i32.store
    local.get 0
    local.get 2
    call $fn_286
    local.get 1
    i32.store offset=52)
  ;; Function 9721
  ;; Initial table slot: 43
  (func $fn_9721 (type 2) (param i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 1
    i32.store)
  ;; Function 9722
  ;; Initial table slot: 2822
  (func $fn_9722 (type 50) (param i32 i32 f32 f32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 5
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 5
    end
    local.get 0
    local.get 5
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 68
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 6
    i32.sub
    i32.const 3
    i32.and
    local.tee 7
    i32.const 64
    i32.or
    local.get 0
    i32.load offset=28
    local.get 6
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 64
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 6
      i32.sub
      i32.const 3
      i32.and
      local.set 7
    end
    local.get 0
    local.get 6
    local.get 7
    i32.add
    local.tee 0
    i32.const -64
    i32.sub
    i32.store offset=24
    local.get 5
    i32.const 3
    i32.shl
    i32.add
    local.tee 5
    local.get 0
    i32.store offset=4
    local.get 5
    i32.const 33
    i32.store
    local.get 0
    local.get 4
    call $fn_286
    local.tee 0
    local.get 3
    f32.store offset=60
    local.get 0
    local.get 2
    f32.store offset=56
    local.get 0
    local.get 1
    i32.store offset=52)
  ;; Function 9723
  ;; Initial table slot: 2828
  (func $fn_9723 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.load offset=8
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      i32.const 1
      i32.add
      local.get 2
      i32.load offset=12
      i32.const 1
      i32.add
      i32.mul
      local.set 10
    end
    local.get 5
    if  ;; label = @1
      local.get 0
      i32.load offset=2696
      local.tee 6
      local.get 6
      i32.load offset=36
      i32.const 56
      i32.add
      i32.store offset=36
      i32.const 0
      local.get 6
      i32.load offset=24
      local.tee 11
      i32.sub
      i32.const 3
      i32.and
      local.tee 13
      i32.const 52
      i32.or
      local.get 6
      i32.load offset=28
      local.get 11
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 6
        i32.const 20
        i32.add
        i32.const 52
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 6
        i32.load offset=24
        local.tee 11
        i32.sub
        i32.const 3
        i32.and
        local.set 13
      end
      local.get 6
      local.get 11
      local.get 13
      i32.add
      local.tee 6
      i32.const 52
      i32.add
      i32.store offset=24
      local.get 6
      local.get 5
      call $fn_286
      local.set 16
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    i32.const 0
    local.set 13
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load
        local.tee 9
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2696
        local.tee 6
        local.get 2
        i32.load offset=12
        local.tee 5
        i32.const 2
        i32.shl
        local.tee 7
        local.get 6
        i32.load offset=36
        i32.add
        i32.const 4
        i32.add
        i32.store offset=36
        local.get 5
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 6
        i32.load offset=24
        local.tee 12
        i32.sub
        i32.const 3
        i32.and
        local.tee 8
        local.get 7
        i32.or
        local.get 6
        i32.load offset=28
        local.get 12
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 6
          i32.const 20
          i32.add
          local.get 7
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 6
          i32.load offset=24
          local.tee 12
          i32.sub
          i32.const 3
          i32.and
          local.set 8
        end
        local.get 6
        local.get 8
        local.get 12
        i32.add
        local.tee 8
        local.tee 13
        local.get 7
        i32.add
        i32.store offset=24
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 11
        i32.const 0
        local.set 7
        block  ;; label = @3
          local.get 5
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 8
          local.get 9
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 1073741820
          i32.and
          local.set 7
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 13
            local.get 6
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.get 8
            local.get 9
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 7
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 7
        local.set 6
        local.get 5
        i32.const 3
        i32.and
        local.tee 8
        if  ;; label = @3
          loop  ;; label = @4
            local.get 13
            local.get 6
            i32.const 2
            i32.shl
            local.tee 12
            i32.add
            local.get 9
            local.get 12
            i32.add
            i32.load
            i32.store
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.get 5
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          local.get 7
          local.get 9
          i32.add
          i32.load
          i32.store
          local.get 13
          local.get 7
          i32.const 4
          i32.add
          local.tee 8
          i32.add
          local.get 8
          local.get 9
          i32.add
          i32.load
          i32.store
          local.get 13
          local.get 7
          i32.const 8
          i32.add
          local.tee 8
          i32.add
          local.get 8
          local.get 9
          i32.add
          i32.load
          i32.store
          local.get 13
          local.get 7
          i32.const 12
          i32.add
          local.tee 7
          i32.add
          local.get 7
          local.get 9
          i32.add
          i32.load
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 9
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2696
        local.tee 6
        local.get 2
        i32.load offset=16
        local.tee 5
        i32.const 2
        i32.shl
        local.tee 7
        local.get 6
        i32.load offset=36
        i32.add
        i32.const 4
        i32.add
        i32.store offset=36
        local.get 5
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 6
        i32.load offset=24
        local.tee 12
        i32.sub
        i32.const 3
        i32.and
        local.tee 8
        local.get 7
        i32.or
        local.get 6
        i32.load offset=28
        local.get 12
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 6
          i32.const 20
          i32.add
          local.get 7
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 6
          i32.load offset=24
          local.tee 12
          i32.sub
          i32.const 3
          i32.and
          local.set 8
        end
        local.get 6
        local.get 8
        local.get 12
        i32.add
        local.tee 8
        local.tee 14
        local.get 7
        i32.add
        i32.store offset=24
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 11
        i32.const 0
        local.set 7
        block  ;; label = @3
          local.get 5
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 8
          local.get 9
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 1073741820
          i32.and
          local.set 7
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 14
            local.get 6
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.get 8
            local.get 9
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 7
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 7
        local.set 6
        local.get 5
        i32.const 3
        i32.and
        local.tee 8
        if  ;; label = @3
          loop  ;; label = @4
            local.get 14
            local.get 6
            i32.const 2
            i32.shl
            local.tee 12
            i32.add
            local.get 9
            local.get 12
            i32.add
            i32.load
            i32.store
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.get 5
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 14
          local.get 6
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          local.get 7
          local.get 9
          i32.add
          i32.load
          i32.store
          local.get 14
          local.get 7
          i32.const 4
          i32.add
          local.tee 8
          i32.add
          local.get 8
          local.get 9
          i32.add
          i32.load
          i32.store
          local.get 14
          local.get 7
          i32.const 8
          i32.add
          local.tee 8
          i32.add
          local.get 8
          local.get 9
          i32.add
          i32.load
          i32.store
          local.get 14
          local.get 7
          i32.const 12
          i32.add
          local.tee 7
          i32.add
          local.get 7
          local.get 9
          i32.add
          i32.load
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 12
      i32.const 0
      local.set 5
      block  ;; label = @2
        local.get 2
        i32.load offset=8
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2696
        local.tee 6
        local.get 10
        local.get 6
        i32.load offset=36
        i32.add
        i32.const 1
        i32.add
        i32.store offset=36
        block  ;; label = @3
          local.get 6
          i32.load offset=28
          local.get 6
          i32.load offset=24
          local.tee 5
          i32.sub
          local.get 10
          i32.lt_u
          if  ;; label = @4
            local.get 6
            i32.const 20
            i32.add
            local.get 10
            i32.const 1
            call $fn_232
            local.get 6
            local.get 6
            i32.load offset=24
            local.tee 5
            local.get 10
            i32.add
            i32.store offset=24
            br 1 (;@3;)
          end
          local.get 6
          local.get 5
          local.get 10
          i32.add
          i32.store offset=24
          local.get 10
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 9
        i32.const 0
        local.set 8
        block  ;; label = @3
          local.get 10
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 7
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 10
          i32.const -16
          i32.and
          local.set 8
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 5
            local.get 6
            i32.add
            local.get 6
            local.get 7
            i32.add
            v128.load align=1
            v128.store align=1
            local.get 6
            i32.const 16
            i32.add
            local.tee 6
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 8
          local.get 10
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 8
        local.set 6
        local.get 10
        i32.const 3
        i32.and
        local.tee 11
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 6
            i32.add
            local.get 6
            local.get 7
            i32.add
            i32.load8_u
            i32.store8
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        local.get 10
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 5
          local.get 6
          i32.add
          local.get 6
          local.get 7
          i32.add
          i32.load8_u
          i32.store8
          local.get 5
          local.get 6
          i32.const 1
          i32.add
          local.tee 8
          i32.add
          local.get 7
          local.get 8
          i32.add
          i32.load8_u
          i32.store8
          local.get 5
          local.get 6
          i32.const 2
          i32.add
          local.tee 8
          i32.add
          local.get 7
          local.get 8
          i32.add
          i32.load8_u
          i32.store8
          local.get 5
          local.get 6
          i32.const 3
          i32.add
          local.tee 8
          i32.add
          local.get 7
          local.get 8
          i32.add
          i32.load8_u
          i32.store8
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=24
        local.tee 15
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2696
        local.tee 6
        local.get 10
        i32.const 2
        i32.shl
        local.tee 11
        local.get 6
        i32.load offset=36
        i32.add
        i32.const 4
        i32.add
        i32.store offset=36
        local.get 10
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 6
        i32.load offset=24
        local.tee 8
        i32.sub
        i32.const 3
        i32.and
        local.tee 7
        local.get 11
        i32.or
        local.get 6
        i32.load offset=28
        local.get 8
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 6
          i32.const 20
          i32.add
          local.get 11
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 6
          i32.load offset=24
          local.tee 8
          i32.sub
          i32.const 3
          i32.and
          local.set 7
        end
        local.get 6
        local.get 7
        local.get 8
        i32.add
        local.tee 8
        local.tee 12
        local.get 11
        i32.add
        i32.store offset=24
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 9
        i32.const 0
        local.set 11
        block  ;; label = @3
          local.get 10
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 8
          local.get 15
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 10
          i32.const 1073741820
          i32.and
          local.set 11
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 12
            local.get 6
            i32.const 2
            i32.shl
            local.tee 7
            i32.add
            local.get 7
            local.get 15
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 10
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 11
        local.set 6
        local.get 10
        i32.const 3
        i32.and
        local.tee 7
        if  ;; label = @3
          loop  ;; label = @4
            local.get 12
            local.get 6
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.get 8
            local.get 15
            i32.add
            i32.load
            i32.store
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 11
        local.get 10
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 12
          local.get 6
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          local.get 7
          local.get 15
          i32.add
          i32.load
          i32.store
          local.get 12
          local.get 7
          i32.const 4
          i32.add
          local.tee 8
          i32.add
          local.get 8
          local.get 15
          i32.add
          i32.load
          i32.store
          local.get 12
          local.get 7
          i32.const 8
          i32.add
          local.tee 8
          i32.add
          local.get 8
          local.get 15
          i32.add
          i32.load
          i32.store
          local.get 12
          local.get 7
          i32.const 12
          i32.add
          local.tee 7
          i32.add
          local.get 7
          local.get 15
          i32.add
          i32.load
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load offset=20
      local.set 7
      local.get 0
      i32.load offset=2696
      local.tee 0
      i32.load offset=8
      local.tee 9
      local.get 0
      i32.load offset=12
      i32.eq
      if  ;; label = @2
        local.get 0
        call $fn_419
        local.get 0
        i32.load offset=8
        local.set 9
      end
      local.get 0
      local.get 9
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 0
      local.get 0
      i32.load offset=36
      i32.const 76
      i32.add
      i32.store offset=36
      local.get 0
      i32.load offset=16
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 6
      i32.sub
      i32.const 3
      i32.and
      local.tee 8
      i32.const 72
      i32.or
      local.get 0
      i32.load offset=28
      local.get 6
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 20
        i32.add
        i32.const 72
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 0
        i32.load offset=24
        local.tee 6
        i32.sub
        i32.const 3
        i32.and
        local.set 8
      end
      local.get 0
      local.get 6
      local.get 8
      i32.add
      local.tee 0
      i32.const 72
      i32.add
      i32.store offset=24
      local.get 9
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      local.get 0
      i32.store offset=4
      local.get 6
      i32.const 20
      i32.store
      local.get 0
      local.get 1
      i32.store offset=4
      local.get 0
      local.get 16
      i32.store
      local.get 2
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 13
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=8
      local.get 2
      i32.load offset=16
      local.set 1
      local.get 0
      local.get 12
      i32.store offset=32
      local.get 0
      local.get 5
      i32.store offset=28
      local.get 0
      local.get 10
      i32.store offset=24
      local.get 0
      local.get 14
      i32.store offset=20
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      local.get 7
      v128.load align=4
      v128.store offset=36 align=4
      local.get 0
      local.get 3
      v128.load align=4
      v128.store offset=52 align=4
      local.get 0
      local.get 4
      i32.store offset=68
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9724
  ;; Initial table slot: 2827
  (func $fn_9724 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128)
    local.get 5
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=2696
      local.tee 7
      local.get 7
      i32.load offset=36
      i32.const 56
      i32.add
      i32.store offset=36
      local.get 7
      i32.const 0
      local.get 7
      i32.load offset=24
      local.tee 8
      i32.sub
      i32.const 3
      i32.and
      local.tee 9
      i32.const 52
      i32.or
      local.get 7
      i32.load offset=28
      local.get 8
      i32.sub
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 7
        i32.const 20
        i32.add
        i32.const 52
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 7
        i32.load offset=24
        local.tee 8
        i32.sub
        i32.const 3
        i32.and
      else
        local.get 9
      end
      local.get 8
      i32.add
      local.tee 7
      i32.const 52
      i32.add
      i32.store offset=24
      local.get 7
      local.get 5
      call $fn_286
    else
      i32.const 0
    end
    local.set 9
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=2696
    local.tee 7
    i32.load offset=8
    local.tee 0
    local.get 7
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 7
      call $fn_419
      local.get 7
      i32.load offset=8
      local.set 0
    end
    local.get 7
    local.get 0
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 7
    local.get 7
    i32.load offset=36
    i32.const 72
    i32.add
    i32.store offset=36
    local.get 7
    i32.load offset=16
    i32.const 0
    local.get 7
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 8
    i32.const 68
    i32.or
    local.get 7
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 7
      i32.const 20
      i32.add
      i32.const 68
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 7
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 8
    end
    local.get 7
    local.get 5
    local.get 8
    i32.add
    local.tee 5
    i32.const 68
    i32.add
    i32.store offset=24
    local.get 0
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
    local.get 5
    i32.store offset=4
    local.get 0
    i32.const 21
    i32.store
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 9
    i32.store
    local.get 5
    local.get 2
    v128.load align=4
    v128.store offset=8 align=4
    local.get 5
    local.get 3
    v128.load align=4
    v128.store offset=24 align=4
    local.get 5
    local.get 4
    i64.load align=4
    i64.store offset=40 align=4
    local.get 4
    v128.load offset=8 align=4
    local.set 11
    local.get 5
    local.get 6
    i32.store offset=64
    local.get 5
    local.get 11
    v128.store offset=48 align=4)
  ;; Function 9725
  ;; Initial table slot: 2826
  (func $fn_9725 (type 44) (param i32 i32 f32 f32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 5
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=2696
      local.tee 6
      local.get 6
      i32.load offset=36
      i32.const 56
      i32.add
      i32.store offset=36
      local.get 6
      i32.const 0
      local.get 6
      i32.load offset=24
      local.tee 7
      i32.sub
      i32.const 3
      i32.and
      local.tee 8
      i32.const 52
      i32.or
      local.get 6
      i32.load offset=28
      local.get 7
      i32.sub
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 6
        i32.const 20
        i32.add
        i32.const 52
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 6
        i32.load offset=24
        local.tee 7
        i32.sub
        i32.const 3
        i32.and
      else
        local.get 8
      end
      local.get 7
      i32.add
      local.tee 6
      i32.const 52
      i32.add
      i32.store offset=24
      local.get 6
      local.get 5
      call $fn_286
    else
      i32.const 0
    end
    local.set 8
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=2696
    local.tee 6
    i32.load offset=8
    local.tee 0
    local.get 6
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 6
      call $fn_419
      local.get 6
      i32.load offset=8
      local.set 0
    end
    local.get 6
    local.get 0
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 6
    local.get 6
    i32.load offset=36
    i32.const 44
    i32.add
    i32.store offset=36
    local.get 6
    i32.load offset=16
    i32.const 0
    local.get 6
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 7
    i32.const 40
    i32.or
    local.get 6
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 6
      i32.const 20
      i32.add
      i32.const 40
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 6
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 7
    end
    local.get 6
    local.get 5
    local.get 7
    i32.add
    local.tee 5
    i32.const 40
    i32.add
    i32.store offset=24
    local.get 0
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
    local.get 5
    i32.store offset=4
    local.get 0
    i32.const 19
    i32.store
    local.get 5
    local.get 3
    f32.store offset=12
    local.get 5
    local.get 2
    f32.store offset=8
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 8
    i32.store
    local.get 5
    local.get 4
    i64.load align=4
    i64.store offset=16 align=4
    local.get 5
    local.get 4
    v128.load offset=8 align=4
    v128.store offset=24 align=4)
  ;; Function 9726
  ;; Initial table slot: 2820
  (func $fn_9726 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const -64
    i32.sub
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 60
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 60
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 60
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 26
    i32.store
    local.get 0
    local.get 2
    call $fn_286
    i32.const 52
    i32.add
    local.set 0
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
    i32.load16_u offset=4
    i32.store16 offset=4)
  ;; Function 9727
  ;; Initial table slot: 2835
  (func $fn_9727 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=2700
      local.tee 3
      br_if 0 (;@1;)
      i32.const 16
      call $allocate_or_abort_207
      local.tee 3
      i32.const 0
      i32.store offset=12
      local.get 3
      i64.const 0
      i64.store offset=4 align=4
      local.get 3
      i32.const 4
      i32.store
      local.get 0
      i32.load offset=2700
      local.set 4
      local.get 0
      local.get 3
      i32.store offset=2700
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.load offset=12
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        local.tee 6
        local.set 3
        local.get 5
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 6
          i32.load
          local.tee 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 6
          i32.const 4
          i32.add
          local.set 3
        end
        local.get 5
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 6
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 6
        loop  ;; label = @3
          local.get 3
          i32.load
          local.tee 5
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
          local.get 3
          i32.load offset=4
          local.tee 5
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
          local.get 3
          i32.const 8
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call $fn_838
      local.get 4
      call $fn_264
      call $free
      local.get 0
      i32.load offset=2700
      local.set 3
    end
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 3
    call $fn_238
    local.get 3
    i32.load offset=4
    local.get 3
    i32.load offset=12
    i32.const 2
    i32.shl
    i32.add
    i32.const 4
    i32.sub
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2696
      local.tee 3
      local.get 3
      i32.load offset=36
      i32.const 44
      i32.add
      i32.store offset=36
      i32.const 0
      local.get 3
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 40
      i32.or
      local.get 3
      i32.load offset=28
      local.get 4
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 20
        i32.add
        i32.const 40
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 3
        i32.load offset=24
        local.tee 4
        i32.sub
        i32.const 3
        i32.and
        local.set 5
      end
      local.get 3
      local.get 4
      local.get 5
      i32.add
      local.tee 4
      i32.const 40
      i32.add
      i32.store offset=24
      local.get 4
      local.get 2
      i64.load offset=32 align=4
      i64.store offset=32 align=4
      local.get 4
      local.get 2
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      local.get 4
      local.get 2
      v128.load align=4
      v128.store align=4
    end
    local.get 7
    local.get 1
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 0
    i32.load offset=2700
    i32.load offset=12
    local.set 5
    local.get 0
    i32.load offset=2696
    local.tee 3
    i32.load offset=8
    local.tee 1
    local.get 3
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 3
      call $fn_419
      local.get 3
      i32.load offset=8
      local.set 1
    end
    local.get 3
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 3
    local.get 3
    i32.load offset=36
    i32.const 28
    i32.add
    i32.store offset=36
    local.get 3
    i32.load offset=16
    i32.const 0
    local.get 3
    i32.load offset=24
    local.tee 0
    i32.sub
    i32.const 3
    i32.and
    local.tee 2
    i32.const 24
    i32.or
    local.get 3
    i32.load offset=28
    local.get 0
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 3
      i32.const 20
      i32.add
      i32.const 24
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 3
      i32.load offset=24
      local.tee 0
      i32.sub
      i32.const 3
      i32.and
      local.set 2
    end
    local.get 3
    local.get 0
    local.get 2
    i32.add
    local.tee 0
    i32.const 24
    i32.add
    i32.store offset=24
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.tee 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 18
    i32.store
    local.get 0
    local.get 4
    i32.store
    local.get 0
    local.get 7
    v128.load align=4
    v128.store offset=4 align=4
    local.get 0
    local.get 5
    i32.const 1
    i32.sub
    i32.store offset=20
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9728
  ;; Public source: SkRecordCanvas::onDrawDRRect(SkRRect const&, SkRRect const&, SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2817
  (func $fn_9728 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 4
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 160
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 156
    i32.or
    local.get 0
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 156
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 0
    local.get 5
    local.get 6
    i32.add
    local.tee 0
    i32.const 156
    i32.add
    i32.store offset=24
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    local.tee 4
    local.get 0
    i32.store offset=4
    local.get 4
    i32.const 22
    i32.store
    local.get 0
    local.get 3
    call $fn_286
    local.tee 0
    local.get 1
    i32.load offset=48
    i32.store offset=100
    local.get 0
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=84 align=4
    local.get 0
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=68 align=4
    local.get 0
    local.get 1
    v128.load align=4
    v128.store offset=52 align=4
    local.get 0
    local.get 2
    v128.load offset=32 align=4
    v128.store offset=136 align=4
    local.get 0
    local.get 2
    v128.load offset=16 align=4
    v128.store offset=120 align=4
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=104 align=4
    local.get 0
    local.get 2
    i32.load offset=48
    i32.store offset=152)
  ;; Function 9729
  ;; Public source: SkRecordCanvas::onDrawRRect(SkRRect const&, SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2816
  (func $fn_9729 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 108
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 104
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 104
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 104
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 30
    i32.store
    local.get 0
    local.get 2
    call $fn_286
    local.tee 0
    local.get 1
    i32.load offset=48
    i32.store offset=100
    local.get 0
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=84 align=4
    local.get 0
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=68 align=4
    local.get 0
    local.get 1
    v128.load align=4
    v128.store offset=52 align=4)
  ;; Function 9730
  ;; Public source: SkRecordCanvas::onDrawArc(SkRect const&, float, float, bool, SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2819
  (func $fn_9730 (type 44) (param i32 i32 f32 f32 i32 i32)
    (local i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 6
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 6
    end
    local.get 0
    local.get 6
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 84
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 7
    i32.sub
    i32.const 3
    i32.and
    local.tee 8
    i32.const 80
    i32.or
    local.get 0
    i32.load offset=28
    local.get 7
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 80
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 7
      i32.sub
      i32.const 3
      i32.and
      local.set 8
    end
    local.get 0
    local.get 7
    local.get 8
    i32.add
    local.tee 0
    i32.const 80
    i32.add
    i32.store offset=24
    local.get 6
    i32.const 3
    i32.shl
    i32.add
    local.tee 6
    local.get 0
    i32.store offset=4
    local.get 6
    i32.const 17
    i32.store
    local.get 0
    local.get 5
    call $fn_286
    local.set 0
    local.get 1
    v128.load align=4
    local.set 10
    local.get 0
    local.get 4
    i32.store offset=76
    local.get 0
    local.get 3
    f32.store offset=72
    local.get 0
    local.get 2
    f32.store offset=68
    local.get 0
    local.get 10
    v128.store offset=52 align=4)
  ;; Function 9731
  ;; Public source: SkRecordCanvas::onDrawOval(SkRect const&, SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2818
  (func $fn_9731 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 72
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 68
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 68
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 68
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 23
    i32.store
    local.get 0
    local.get 2
    call $fn_286
    local.get 1
    v128.load align=4
    v128.store offset=52 align=4)
  ;; Function 9732
  ;; Public source: SkMemoryStream::~SkMemoryStream() | match: likely
  ;; Initial table slot: 33
  (func $fn_9732 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 908796
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 9733
  ;; Public source: SkRecordCanvas::onDrawRegion(SkRegion const&, SkPaint const&) | src/core/SkRecordCanvas.cpp | match: likely
  ;; Initial table slot: 2821
  (func $fn_9733 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 76
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 72
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 72
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 72
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.store
    local.get 0
    local.get 2
    call $fn_286
    i32.const 52
    i32.add
    local.get 1
    call $fn_2561
    drop)
  ;; Function 9734
  ;; Public source: SkRecordCanvas::onDrawRect(SkRect const&, SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2815
  (func $fn_9734 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 72
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 68
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 68
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 68
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 31
    i32.store
    local.get 0
    local.get 2
    call $fn_286
    local.get 1
    v128.load align=4
    v128.store offset=52 align=4)
  ;; Function 9735
  ;; Public source: SkRecordCanvas::onDrawPoints(SkCanvas::PointMode, unsigned long, SkPoint const*, SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2825
  (func $fn_9735 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=2696
        local.tee 5
        local.get 2
        i32.const 3
        i32.shl
        local.tee 7
        local.get 5
        i32.load offset=36
        i32.add
        i32.const 4
        i32.add
        i32.store offset=36
        local.get 2
        i32.const 536870912
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 5
        i32.load offset=24
        local.tee 6
        i32.sub
        i32.const 3
        i32.and
        local.tee 9
        local.get 7
        i32.or
        local.get 5
        i32.load offset=28
        local.get 6
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 5
          i32.const 20
          i32.add
          local.get 7
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 5
          i32.load offset=24
          local.tee 6
          i32.sub
          i32.const 3
          i32.and
          local.set 9
        end
        local.get 5
        local.get 7
        local.get 6
        local.get 9
        i32.add
        local.tee 6
        local.tee 7
        i32.add
        i32.store offset=24
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 5
        block  ;; label = @3
          local.get 2
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          i32.const 536870910
          i32.and
          local.set 5
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 7
            local.get 6
            i32.const 3
            i32.shl
            local.tee 9
            i32.add
            local.get 3
            local.get 9
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 6
            i32.const 2
            i32.add
            local.tee 6
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 5
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 2
        local.get 5
        local.tee 6
        i32.sub
        i32.const 3
        i32.and
        local.tee 9
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 6
            i32.const 3
            i32.shl
            local.tee 10
            i32.add
            local.get 3
            local.get 10
            i32.add
            i64.load align=4
            i64.store align=4
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 2
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 7
          local.get 6
          i32.const 3
          i32.shl
          local.tee 5
          i32.add
          local.get 3
          local.get 5
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 7
          local.get 5
          i32.const 8
          i32.add
          local.tee 8
          i32.add
          local.get 3
          local.get 8
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 7
          local.get 5
          i32.const 16
          i32.add
          local.tee 8
          i32.add
          local.get 3
          local.get 8
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 7
          local.get 5
          i32.const 24
          i32.add
          local.tee 5
          i32.add
          local.get 3
          local.get 5
          i32.add
          i64.load align=4
          i64.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=2696
      local.tee 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=12
      i32.eq
      if  ;; label = @2
        local.get 0
        call $fn_419
        local.get 0
        i32.load offset=8
        local.set 3
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 0
      local.get 0
      i32.load offset=36
      i32.const 68
      i32.add
      i32.store offset=36
      local.get 0
      i32.load offset=16
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 8
      i32.sub
      i32.const 3
      i32.and
      local.tee 6
      i32.const 64
      i32.or
      local.get 0
      i32.load offset=28
      local.get 8
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 20
        i32.add
        i32.const 64
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 0
        i32.load offset=24
        local.tee 8
        i32.sub
        i32.const 3
        i32.and
        local.set 6
      end
      local.get 0
      local.get 6
      local.get 8
      i32.add
      local.tee 0
      i32.const -64
      i32.sub
      i32.store offset=24
      local.get 3
      i32.const 3
      i32.shl
      i32.add
      local.tee 3
      local.get 0
      i32.store offset=4
      local.get 3
      i32.const 29
      i32.store
      local.get 0
      local.get 4
      call $fn_286
      local.tee 0
      local.get 7
      i32.store offset=60
      local.get 0
      local.get 2
      i32.store offset=56
      local.get 0
      local.get 1
      i32.store offset=52
      return
    end
    call $fn_225
    unreachable)
  ;; Function 9736
  ;; Public source: SkRecordCanvas::onDrawBehind(SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2814
  (func $fn_9736 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 2
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 56
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 52
    i32.or
    local.get 0
    i32.load offset=28
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 52
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 0
    local.get 3
    local.get 4
    i32.add
    local.tee 0
    i32.const 52
    i32.add
    i32.store offset=24
    local.get 2
    i32.const 3
    i32.shl
    i32.add
    local.tee 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 24
    i32.store
    local.get 0
    local.get 1
    call $fn_286
    drop)
  ;; Function 9737
  ;; Public source: SkRecordCanvas::onDrawPaint(SkPaint const&) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2813
  (func $fn_9737 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 2
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 56
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 4
    i32.const 52
    i32.or
    local.get 0
    i32.load offset=28
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 52
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 4
    end
    local.get 0
    local.get 3
    local.get 4
    i32.add
    local.tee 0
    i32.const 52
    i32.add
    i32.store offset=24
    local.get 2
    i32.const 3
    i32.shl
    i32.add
    local.tee 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 25
    i32.store
    local.get 0
    local.get 1
    call $fn_286
    drop)
  ;; Function 9738
  ;; Public source: SkRecord::~SkRecord() | match: likely
  ;; Initial table slot: 2798
  (func $fn_9738 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 936960
    i32.store
    local.get 0
    i32.load offset=8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        call $via_picture_recorder_finish_1747
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 20
    i32.add
    call $fn_280
    drop
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    call $free
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9739
  ;; Public source: SkMemoryStream::~SkMemoryStream() | src/core/SkStream.cpp | match: likely
  ;; Initial table slot: 32
  (func $fn_9739 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 908796
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=4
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 9740
  ;; Public source: SkRecord::~SkRecord() | src/core/SkRecord.cpp | match: exact
  ;; Initial table slot: 2797
  (func $fn_9740 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 936960
    i32.store
    local.get 0
    i32.load offset=8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        call $via_picture_recorder_finish_1747
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 20
    i32.add
    call $fn_280
    drop
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9741
  ;; Public source: SkSL::ProgramVisitor::visitStatementPtr(std::__2::unique_ptr<SkSL::Statement, std::__2::default_delete<SkSL::Statement>> const&) | src/core/SkMesh.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2179
  (func $fn_9741 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.load
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 3))
  ;; Function 9742
  ;; Public source: SkSL::ProgramVisitor::visitExpressionPtr(std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>> const&) | src/core/SkMesh.cpp (shared by several files) | match: exact
  ;; Initial table slot: 2178
  (func $fn_9742 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.load
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 3))
  ;; Function 9743
  ;; Public source: check_for_passthrough_local_coords_and_dead_varyings(SkSL::Program const&, unsigned int*)::Visitor::visitProgramElement(SkSL::ProgramElement const&) | src/core/SkMesh.cpp | match: exact
  ;; Initial table slot: 2777
  (func $fn_9743 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 0 (;@5;) 2 (;@3;)
            end
            local.get 1
            i32.load offset=12
            local.tee 1
            i64.load offset=12 align=4
            local.tee 3
            i64.const -4294967296
            i64.and
            i64.const 34359738368
            i64.ne
            br_if 2 (;@2;)
            local.get 3
            i32.wrap_i64
            i64.load align=1
            i64.const 8315736636251070806
            i64.ne
            br_if 2 (;@2;)
            local.get 0
            local.get 1
            i32.store offset=8
            i32.const 0
            return
          end
          local.get 1
          i32.load offset=12
          local.tee 2
          i32.load8_u offset=54
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=36
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=32
          i32.load
          local.set 2
          local.get 0
          i32.const 1
          i32.store8 offset=20
          local.get 0
          local.get 2
          i32.store offset=12
          local.get 0
          local.get 1
          call $fn_786
          local.get 0
          i32.const 0
          i32.store8 offset=20
          return
        end
        local.get 0
        local.get 1
        call $fn_786
        local.set 2
      end
      local.get 2
      return
    end
    unreachable)
  ;; Function 9744
  ;; Public source: check_for_passthrough_local_coords_and_dead_varyings(SkSL::Program const&, unsigned int*)::Visitor::visitStatement(SkSL::Statement const&) | src/core/SkMesh.cpp | match: exact
  ;; Initial table slot: 2776
  (func $fn_9744 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=20
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_451
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        local.tee 3
        i32.const -2
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_451
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        i32.const 21
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_451
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        local.tee 5
        i32.load offset=8
        i32.const 37
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=24
            i32.const 1
            local.get 3
            i32.shl
            i32.or
            i32.store offset=24
          end
          local.get 0
          i32.const -2
          i32.store offset=16
          local.get 0
          local.get 1
          call $fn_451
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        i32.load offset=24
        local.tee 2
        i32.load offset=8
        i32.const 50
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=24
            i32.const 1
            local.get 3
            i32.shl
            i32.or
            i32.store offset=24
          end
          local.get 0
          i32.const -2
          i32.store offset=16
          local.get 0
          local.get 1
          call $fn_451
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.tee 6
        local.get 2
        i32.load offset=16
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=24
            i32.const 1
            local.get 3
            i32.shl
            i32.or
            i32.store offset=24
          end
          local.get 0
          i32.const -2
          i32.store offset=16
          local.get 0
          local.get 1
          call $fn_451
          local.set 2
          br 1 (;@2;)
        end
        i32.const 0
        local.set 2
        local.get 3
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 5
          i32.load offset=16
          local.get 3
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          i32.const -2
          i32.store offset=16
          local.get 0
          local.get 0
          i32.load offset=24
          i32.const 1
          local.get 3
          i32.shl
          i32.or
          i32.store offset=24
          local.get 0
          local.get 1
          call $fn_451
          local.set 2
          br 1 (;@2;)
        end
        local.get 4
        i32.const 8
        i32.add
        local.get 6
        i32.load offset=20
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=72
        call_indirect (type 2)
        local.get 5
        i32.load offset=16
        local.tee 2
        local.get 4
        i32.load offset=12
        i32.ge_u
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=8
        local.get 2
        i32.const 72
        i32.mul
        i32.add
        i32.load offset=68
        local.tee 2
        local.get 0
        i32.load offset=4
        i32.load
        i32.load offset=4
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 2
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=24
            i32.const 1
            local.get 2
            i32.shl
            i32.or
            i32.store offset=24
          end
          local.get 0
          i32.const -2
          i32.store offset=16
          local.get 0
          local.get 1
          call $fn_451
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        i32.load offset=16
        i32.store offset=16
        i32.const 0
        local.set 2
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      return
    end
    unreachable)
  ;; Function 9745
  ;; Public source: check_for_passthrough_local_coords_and_dead_varyings(SkSL::Program const&, unsigned int*)::Visitor::visitExpression(SkSL::Expression const&) | src/core/SkMesh.cpp | match: exact
  ;; Initial table slot: 2775
  (func $fn_9745 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.const 37
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_585
        return
      end
      local.get 1
      i32.load offset=24
      i32.load offset=12
      local.tee 3
      local.get 2
      local.get 3
      i32.load
      i32.load offset=28
      call_indirect (type 3)
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_585
        return
      end
      local.get 0
      local.get 0
      i32.load offset=24
      i32.const 1
      local.get 1
      i32.load offset=16
      i32.shl
      i32.or
      i32.store offset=24
    end
    i32.const 0)
  ;; Function 9746
  ;; Public source: SkRuntimeEffect::~SkRuntimeEffect() | match: likely
  ;; Initial table slot: 2766
  (func $fn_9746 (type 0) (param i32)
    local.get 0
    call $fn_5297
    call $free)
  ;; Function 9747
  ;; Public source: RuntimeEffectRPCallbacks::fromLinearSrgb(void const*) | src/core/SkRuntimeEffect.cpp | match: exact
  ;; Initial table slot: 2773
  (func $fn_9747 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 12
      i32.add
      call $fn_2484
      i32.const 3
      local.get 0
      i32.load offset=16
      i32.const 3
      call $fn_428
      local.tee 2
      i32.load8_u offset=1
      i32.const 1
      i32.shl
      local.get 2
      i32.load8_u
      i32.or
      local.get 2
      i32.load8_u offset=2
      i32.const 5
      i32.shl
      i32.or
      local.get 2
      i32.load8_u offset=3
      i32.const 2
      i32.shl
      i32.or
      local.get 2
      i32.load8_u offset=4
      i32.const 6
      i32.shl
      i32.or
      local.get 2
      i32.load8_u offset=5
      i32.const 3
      i32.shl
      i32.or
      local.get 2
      i32.load8_u offset=6
      i32.const 4
      i32.shl
      i32.or
      i32.const 255
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 132
      i32.or
      local.get 3
      i32.load offset=8
      local.get 4
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 132
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 3
        i32.load offset=4
        local.tee 4
        i32.sub
        i32.const 3
        i32.and
        local.set 5
      end
      local.get 3
      local.get 4
      local.get 5
      i32.add
      local.tee 3
      i32.const 132
      i32.add
      i32.store offset=4
      local.get 3
      local.get 2
      i32.const 132
      memory.copy
      local.get 0
      i32.load offset=4
      i32.const 238
      local.get 1
      call $via_image_encode_to_bytes_227
      local.get 3
      local.get 0
      i32.load offset=4
      call $via_image_encode_to_bytes_983
      local.get 0
      i32.load offset=4
      i32.const 238
      local.get 1
      call $via_image_encode_to_bytes_227
    end
    local.get 6
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 9748
  ;; Public source: RuntimeEffectRPCallbacks::toLinearSrgb(void const*) | src/core/SkRuntimeEffect.cpp | match: exact
  ;; Initial table slot: 2772
  (func $fn_9748 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 12
      i32.add
      local.get 2
      i32.const 3
      call $fn_2484
      i32.const 3
      call $fn_428
      local.tee 2
      i32.load8_u offset=1
      i32.const 1
      i32.shl
      local.get 2
      i32.load8_u
      i32.or
      local.get 2
      i32.load8_u offset=2
      i32.const 5
      i32.shl
      i32.or
      local.get 2
      i32.load8_u offset=3
      i32.const 2
      i32.shl
      i32.or
      local.get 2
      i32.load8_u offset=4
      i32.const 6
      i32.shl
      i32.or
      local.get 2
      i32.load8_u offset=5
      i32.const 3
      i32.shl
      i32.or
      local.get 2
      i32.load8_u offset=6
      i32.const 4
      i32.shl
      i32.or
      i32.const 255
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 132
      i32.or
      local.get 3
      i32.load offset=8
      local.get 4
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 132
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 3
        i32.load offset=4
        local.tee 4
        i32.sub
        i32.const 3
        i32.and
        local.set 5
      end
      local.get 3
      local.get 4
      local.get 5
      i32.add
      local.tee 3
      i32.const 132
      i32.add
      i32.store offset=4
      local.get 3
      local.get 2
      i32.const 132
      memory.copy
      local.get 0
      i32.load offset=4
      i32.const 238
      local.get 1
      call $via_image_encode_to_bytes_227
      local.get 3
      local.get 0
      i32.load offset=4
      call $via_image_encode_to_bytes_983
      local.get 0
      i32.load offset=4
      i32.const 238
      local.get 1
      call $via_image_encode_to_bytes_227
    end
    local.get 6
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 9749
  ;; Public source: RuntimeEffectRPCallbacks::appendBlender(int) | src/core/SkRuntimeEffect.cpp | match: exact
  ;; Initial table slot: 2771
  (func $fn_9749 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=64
    local.get 1
    i32.gt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=60
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.const 4
        i32.add
        local.get 1
        i32.load
        i32.load offset=32
        call_indirect (type 3)
        return
      end
      local.get 0
      i32.load offset=4
      i32.const 67
      i32.const 0
      call $via_image_encode_to_bytes_227
      i32.const 1
      return
    end
    unreachable)
  ;; Function 9750
  ;; Public source: RuntimeEffectRPCallbacks::appendColorFilter(int) | src/core/SkRuntimeEffect.cpp | match: exact
  ;; Initial table slot: 2770
  (func $fn_9750 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=64
    local.get 1
    i32.gt_u
    if  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 1
        local.get 0
        i32.load offset=60
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 2
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 1
        local.get 0
        i32.const 4
        i32.add
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 5)
        local.set 3
        i32.const 0
      end
      local.get 3
      i32.or
      i32.const 1
      i32.and
      return
    end
    unreachable)
  ;; Function 9751
  ;; Public source: RuntimeEffectRPCallbacks::appendShader(int) | src/core/SkRuntimeEffect.cpp | match: exact
  ;; Initial table slot: 2769
  (func $fn_9751 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=64
      i32.ge_u
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=60
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 4
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=24
          call_indirect (type 1)
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.load offset=72
          i32.ge_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=68
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.load
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.const 4
            i32.add
            local.get 0
            i32.load offset=56
            local.get 2
            i32.load
            i32.load offset=44
            call_indirect (type 5)
            br 2 (;@2;)
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=56
          i32.const 124
          memory.copy
          local.get 3
          i32.const 0
          i32.store8 offset=124
          local.get 2
          local.get 0
          i32.const 4
          i32.add
          local.get 1
          local.get 2
          i32.load
          i32.load offset=44
          call_indirect (type 5)
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load offset=8
        i32.const 361252
        call $fn_1397
        i32.const 1
      end
      local.get 3
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9752
  ;; Initial table slot: 2762
  (func $fn_9752 (type 1) (param i32) (result i32)
    i32.const 11)
  ;; Function 9753
  ;; Initial table slot: 2761
  (func $fn_9753 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.load8_u offset=72
    i32.const 64
    i32.and
    i32.const 6
    i32.shr_u)
  ;; Function 9754
  ;; Public source: SkRuntimeShader::getTypeName() const | src/shaders/SkRuntimeShader.cpp | match: exact
  ;; Initial table slot: 2759
  (func $fn_9754 (type 1) (param i32) (result i32)
    i32.const 42069)
  ;; Function 9755
  ;; Initial table slot: 2758
  (func $fn_9755 (type 1) (param i32) (result i32)
    i32.const 2755)
  ;; Function 9756
  ;; Initial table slot: 2757
  (func $fn_9756 (type 0) (param i32)
    local.get 0
    call $fn_5301
    call $free)
  ;; Function 9757
  ;; Initial table slot: 2755
  (func $fn_9757 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load8_u offset=96
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.sub
          i32.const 107
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          i32.const -64
          i32.sub
          local.get 1
          call $fn_269
          local.tee 4
          call $fn_3372
          local.get 2
          i32.load offset=64
          local.tee 3
          br_if 1 (;@2;)
          local.get 4
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=97
              local.get 1
              local.get 1
              i32.load offset=4
              i32.store
            end
          end
          local.get 1
          i32.load8_u offset=97
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 2
        i32.const -64
        i32.sub
        local.tee 4
        i32.const 1853300
        i32.store
        local.get 1
        local.get 4
        call $fn_1726
        local.get 2
        i32.const 36
        i32.add
        i32.const 2754
        local.get 2
        i32.const 124
        i32.add
        local.get 4
        call $fn_234
        local.tee 5
        call $fn_2525
        local.get 2
        i32.load offset=36
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=36
        local.get 5
        call $fn_209
        drop
        local.get 4
        call $fn_209
        drop
        local.get 3
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=97
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.store8 offset=97
          local.get 1
          local.get 1
          i32.load offset=4
          i32.store
        end
        i32.const 0
        local.set 3
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 120
        i32.add
        local.get 1
        call $fn_905
        local.get 2
        i32.const 0
        i32.store8 offset=104
        local.get 2
        i32.const 0
        i32.store8 offset=64
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.sub
          i32.const 92
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          call $fn_269
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.store8 offset=104
          local.get 2
          i64.const 69784829952
          i64.store offset=96
          local.get 2
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=80
          local.get 2
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=64
          local.get 1
          local.get 2
          i32.const -64
          i32.sub
          call $fn_822
        end
        local.get 2
        i64.const 34359738368
        i64.store offset=56 align=4
        local.get 2
        local.get 2
        i32.const 36
        i32.add
        i32.store offset=52
        block  ;; label = @3
          local.get 1
          local.get 3
          local.get 2
          i32.const 52
          i32.add
          call $fn_3367
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=120
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=120
          local.get 2
          local.get 1
          i32.store offset=28
          local.get 2
          local.get 2
          i64.load offset=52 align=4
          local.tee 6
          i64.store offset=20 align=4
          local.get 2
          local.get 6
          i64.store offset=8
          local.get 2
          i32.const 32
          i32.add
          local.get 3
          local.get 2
          i32.const 28
          i32.add
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const -64
          i32.sub
          i32.const 0
          local.get 2
          i32.load8_u offset=104
          select
          call $fn_2524
          local.get 2
          i32.load offset=32
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=32
          local.get 0
          local.get 1
          i32.store
          local.get 2
          i32.load offset=28
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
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
        i32.load offset=56
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=52
          local.tee 1
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load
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
            i32.const 4
            i32.add
            local.tee 1
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.load8_u offset=60
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load offset=52
          call $free_if_nonzero_208
        end
        local.get 2
        i32.load offset=120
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
      local.get 3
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
    local.get 2
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9758
  ;; Initial table slot: 2760
  (func $fn_9758 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.load offset=12
      local.tee 2
      i32.const 500
      i32.sub
      i32.const 29
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 1
      i32.const 0
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 3
      local.get 0
      i32.load offset=8
      i32.load offset=20
      i32.load
      local.tee 2
      i32.load
      local.get 2
      local.get 2
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      i32.store offset=36
      local.get 3
      local.get 2
      call $fn_218
      i32.store offset=40
      local.get 1
      i32.load
      i32.load offset=40
      local.set 2
      local.get 3
      local.get 3
      i64.load offset=36 align=4
      i64.store offset=16
      local.get 1
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      call_indirect (type 2)
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add
          drop
          local.get 3
          local.get 2
          i32.store offset=32
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.store offset=44
        local.get 0
        i32.load offset=40
        local.tee 2
        if  ;; label = @3
          local.get 3
          i32.const 32
          i32.add
          local.get 2
          local.get 3
          i32.const 44
          i32.add
          local.get 2
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          local.get 3
          i32.load offset=32
          local.tee 2
          br_if 1 (;@2;)
          local.get 1
          i32.const 0
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          br 2 (;@1;)
        end
        call $fn_237
        unreachable
      end
      local.get 1
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=16
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=32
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
      local.tee 4
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=8
        local.get 4
        call_indirect (type 2)
      end
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=52
    local.set 2
    local.get 3
    local.get 0
    i32.load offset=48
    local.tee 0
    i32.store offset=24
    local.get 3
    local.get 2
    local.get 0
    i32.sub
    i32.const 2
    i32.shr_s
    i32.store offset=28
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    call $fn_5298
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9759
  ;; Initial table slot: 2763
  (func $fn_9759 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 128
    i32.add
    call $fn_2044
    local.get 0
    i32.load offset=8
    i32.load offset=20
    i32.load offset=4
    i32.load offset=48
    local.get 3
    i32.load offset=128
    local.tee 5
    i32.load offset=8
    i32.le_s
    local.set 4
    block  ;; label = @1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    i32.const 0
    local.set 5
    block  ;; label = @1
      local.get 4
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=12
          call $fn_2527
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i64.const 69784829952
          i64.store offset=64
          local.get 3
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=48
          local.get 3
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=32
          local.get 3
          i32.const 128
          i32.add
          local.get 2
          local.get 1
          local.get 3
          i32.const 32
          i32.add
          call $fn_1737
          i32.const 0
          local.set 4
          local.get 3
          i32.load8_u offset=252
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.load offset=40
          local.set 4
          local.get 3
          local.get 2
          i32.load offset=36
          local.tee 2
          i32.store offset=112
          local.get 3
          local.get 4
          local.get 2
          i32.sub
          i32.const 24
          i32.div_s
          i32.store offset=116
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.atomic.rmw.add
              drop
              local.get 3
              local.get 2
              i32.store offset=108
              br 1 (;@4;)
            end
            local.get 3
            local.get 1
            i32.load offset=12
            i32.store offset=32
            local.get 0
            i32.load offset=40
            local.tee 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 3
            i32.const 108
            i32.add
            local.get 2
            local.get 3
            i32.const 32
            i32.add
            local.get 2
            i32.load
            i32.load offset=24
            call_indirect (type 4)
          end
          local.get 1
          i32.load offset=4
          local.set 2
          local.get 1
          i32.load offset=12
          local.set 4
          local.get 0
          i32.load offset=16
          local.set 6
          local.get 3
          local.get 3
          i64.load offset=112 align=4
          i64.store offset=16
          local.get 3
          i32.const 120
          i32.add
          local.get 3
          i32.const 16
          i32.add
          local.get 3
          i32.const 108
          i32.add
          local.get 6
          i32.eqz
          local.get 4
          local.get 2
          call $fn_3368
          block  ;; label = @4
            local.get 3
            i32.load offset=108
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          local.get 0
          i32.load offset=52
          local.set 4
          local.get 0
          i32.load offset=48
          local.set 2
          local.get 0
          i32.load offset=8
          local.tee 0
          i32.load offset=64
          local.set 6
          local.get 0
          i32.load offset=60
          local.set 0
          local.get 3
          i32.const 936716
          i32.store offset=32
          local.get 3
          local.get 1
          i32.load
          local.tee 7
          i32.store offset=36
          local.get 3
          local.get 1
          i32.load offset=4
          local.tee 8
          i32.store offset=40
          local.get 3
          local.get 1
          i32.load offset=8
          i32.store offset=44
          local.get 3
          local.get 1
          i32.load offset=12
          i32.store offset=48
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=52 align=4
          local.get 3
          local.get 1
          i32.load offset=32
          i32.store offset=68
          local.get 1
          v128.load offset=36 align=4
          local.set 9
          local.get 3
          local.get 6
          local.get 0
          i32.sub
          i32.const 3
          i32.shr_s
          i32.store offset=104
          local.get 3
          local.get 0
          i32.store offset=100
          local.get 3
          local.get 4
          local.get 2
          i32.sub
          i32.const 2
          i32.shr_s
          i32.store offset=96
          local.get 3
          local.get 2
          i32.store offset=92
          local.get 3
          local.get 9
          v128.store offset=72 align=4
          local.get 3
          local.get 3
          i32.const 128
          i32.add
          i32.store offset=88
          local.get 3
          local.get 3
          i64.load offset=120
          local.tee 10
          i64.store offset=24
          local.get 3
          local.get 10
          i64.store offset=8
          local.get 5
          local.get 7
          local.get 8
          local.get 3
          i32.const 32
          i32.add
          local.get 3
          i32.const 8
          i32.add
          call $fn_2534
          local.set 4
        end
        local.get 5
        i32.const 0
        i32.ne
        local.get 4
        i32.and
        local.set 5
      end
      local.get 3
      i32.const 256
      i32.add
      global.set 0
      local.get 5
      return
    end
    call $fn_237
    unreachable)
  ;; Function 9760
  ;; Public source: SkRuntimeBlender::getTypeName() const | src/core/SkRuntimeBlender.cpp | match: exact
  ;; Initial table slot: 2747
  (func $fn_9760 (type 1) (param i32) (result i32)
    i32.const 41722)
  ;; Function 9761
  ;; Initial table slot: 2746
  (func $fn_9761 (type 1) (param i32) (result i32)
    i32.const 2743)
  ;; Function 9762
  ;; Initial table slot: 2745
  (func $fn_9762 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 936572
    i32.store
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.sub
            local.tee 3
            i32.load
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
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=16
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=20
      local.get 0
      i32.load offset=24
      drop
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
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
  ;; Function 9763
  ;; Initial table slot: 2744
  (func $fn_9763 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 936572
    i32.store
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.sub
            local.tee 3
            i32.load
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
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=16
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=20
      local.get 0
      i32.load offset=24
      drop
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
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
  ;; Function 9764
  ;; Initial table slot: 2751
  (func $fn_9764 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 112
    i32.add
    call $fn_2044
    local.get 0
    i32.load offset=8
    i32.load offset=20
    i32.load offset=4
    i32.load offset=48
    local.get 2
    i32.load offset=112
    local.tee 3
    i32.load offset=8
    i32.le_s
    block  ;; label = @1
      local.get 3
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
    i32.const 0
    local.set 3
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const 0
      call $fn_2527
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.load offset=40
        local.set 4
        local.get 2
        local.get 3
        i32.load offset=36
        local.tee 3
        i32.store offset=240
        local.get 2
        local.get 4
        local.get 3
        i32.sub
        i32.const 24
        i32.div_s
        i32.store offset=244
        local.get 0
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        local.get 3
        i32.store offset=236
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 1
        i32.load offset=12
        local.set 4
        local.get 2
        local.get 2
        i64.load offset=240 align=4
        i64.store offset=16
        local.get 2
        i32.const 248
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        i32.const 236
        i32.add
        i32.const 0
        local.get 4
        local.get 3
        call $fn_3368
        block  ;; label = @3
          local.get 2
          i32.load offset=236
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.tee 4
          if  ;; label = @4
            local.get 3
            i32.load offset=12
            local.get 3
            i32.load offset=8
            local.get 4
            call_indirect (type 2)
          end
          local.get 3
          call $free
        end
        local.get 2
        i32.const 112
        i32.add
        i32.const 908636
        call $fn_1496
        local.tee 4
        i32.const 1
        i32.store8 offset=121
        local.get 0
        i32.load offset=20
        local.set 6
        local.get 0
        i32.load offset=16
        local.set 3
        local.get 0
        i32.load offset=8
        local.tee 0
        i32.load offset=64
        local.set 7
        local.get 0
        i32.load offset=60
        local.set 0
        local.get 2
        i32.const 936716
        i32.store offset=36
        local.get 2
        local.get 1
        i32.load
        local.tee 8
        i32.store offset=40
        local.get 2
        local.get 1
        i32.load offset=4
        local.tee 9
        i32.store offset=44
        local.get 2
        local.get 1
        i32.load offset=8
        i32.store offset=48
        local.get 2
        local.get 1
        i32.load offset=12
        i32.store offset=52
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=56 align=4
        local.get 2
        local.get 1
        i32.load offset=32
        i32.store offset=72
        local.get 1
        v128.load offset=36 align=4
        local.set 10
        local.get 2
        local.get 7
        local.get 0
        i32.sub
        i32.const 3
        i32.shr_s
        i32.store offset=108
        local.get 2
        local.get 0
        i32.store offset=104
        local.get 2
        local.get 6
        local.get 3
        i32.sub
        i32.const 2
        i32.shr_s
        i32.store offset=100
        local.get 2
        local.get 3
        i32.store offset=96
        local.get 2
        local.get 4
        i32.store offset=92
        local.get 2
        local.get 10
        v128.store offset=76 align=4
        local.get 2
        local.get 2
        i64.load offset=248
        local.tee 11
        i64.store offset=24
        local.get 2
        local.get 11
        i64.store offset=8
        local.get 5
        local.get 8
        local.get 9
        local.get 2
        i32.const 36
        i32.add
        local.get 2
        i32.const 8
        i32.add
        call $fn_2534
      else
        local.get 0
      end
      local.get 5
      i32.const 0
      i32.ne
      i32.and
      local.set 3
    end
    local.get 2
    i32.const 256
    i32.add
    global.set 0
    local.get 3)
  ;; Function 9765
  ;; Initial table slot: 2743
  (func $fn_9765 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 1
    i32.load8_u offset=96
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.sub
          i32.const 107
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          i32.const 28
          i32.add
          local.get 1
          call $fn_269
          local.tee 4
          call $fn_3372
          local.get 2
          i32.load offset=28
          local.tee 3
          br_if 1 (;@2;)
          local.get 4
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=97
              local.get 1
              local.get 1
              i32.load offset=4
              i32.store
            end
          end
          local.get 1
          i32.load8_u offset=97
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 2
        i32.const 28
        i32.add
        local.tee 4
        i32.const 1853300
        i32.store
        local.get 1
        local.get 4
        call $fn_1726
        local.get 2
        i32.const 60
        i32.add
        i32.const 2742
        local.get 2
        i32.const 56
        i32.add
        local.get 4
        call $fn_234
        local.tee 5
        call $fn_2525
        local.get 2
        i32.load offset=60
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=60
        local.get 5
        call $fn_209
        drop
        local.get 4
        call $fn_209
        drop
        local.get 3
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=97
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.store8 offset=97
          local.get 1
          local.get 1
          i32.load offset=4
          i32.store
        end
        i32.const 0
        local.set 3
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 60
        i32.add
        local.get 1
        call $fn_905
        local.get 2
        i64.const 34359738368
        i64.store offset=48 align=4
        local.get 2
        local.get 2
        i32.const 28
        i32.add
        i32.store offset=44
        block  ;; label = @3
          local.get 1
          local.get 3
          local.get 2
          i32.const 44
          i32.add
          call $fn_3367
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=60
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=60
          local.get 2
          local.get 1
          i32.store offset=20
          local.get 2
          local.get 2
          i64.load offset=44 align=4
          local.tee 6
          i64.store offset=12 align=4
          local.get 2
          local.get 6
          i64.store
          local.get 2
          i32.const 24
          i32.add
          local.get 3
          local.get 2
          i32.const 20
          i32.add
          local.get 2
          call $via_runtime_effect_make_blender_3364
          local.get 2
          i32.load offset=24
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=24
          local.get 0
          local.get 1
          i32.store
          local.get 2
          i32.load offset=20
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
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
        i32.load offset=48
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=44
          local.tee 1
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load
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
            i32.const 4
            i32.add
            local.tee 1
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.load8_u offset=52
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load offset=44
          call $free_if_nonzero_208
        end
        local.get 2
        i32.load offset=60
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
      local.get 3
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
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9766
  ;; Public source: SkRuntimeColorFilter::getTypeName() const | src/effects/colorfilters/SkRuntimeColorFilter.cpp | match: exact
  ;; Initial table slot: 2736
  (func $fn_9766 (type 1) (param i32) (result i32)
    i32.const 40097)
  ;; Function 9767
  ;; Initial table slot: 2735
  (func $fn_9767 (type 1) (param i32) (result i32)
    i32.const 2732)
  ;; Function 9768
  ;; Initial table slot: 2734
  (func $fn_9768 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 936508
    i32.store
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.sub
            local.tee 3
            i32.load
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
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=16
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=20
      local.get 0
      i32.load offset=24
      drop
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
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
  ;; Function 9769
  ;; Initial table slot: 2733
  (func $fn_9769 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 936508
    i32.store
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.sub
            local.tee 3
            i32.load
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
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=16
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=20
      local.get 0
      i32.load offset=24
      drop
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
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
  ;; Function 9770
  ;; Initial table slot: 2732
  (func $fn_9770 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 1
    i32.load8_u offset=96
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.sub
          i32.const 107
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          i32.const 28
          i32.add
          local.get 1
          call $fn_269
          local.tee 4
          call $fn_3372
          local.get 2
          i32.load offset=28
          local.tee 3
          br_if 1 (;@2;)
          local.get 4
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=97
              local.get 1
              local.get 1
              i32.load offset=4
              i32.store
            end
          end
          local.get 1
          i32.load8_u offset=97
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 2
        i32.const 28
        i32.add
        local.tee 4
        i32.const 1853300
        i32.store
        local.get 1
        local.get 4
        call $fn_1726
        local.get 2
        i32.const 60
        i32.add
        i32.const 2731
        local.get 2
        i32.const 56
        i32.add
        local.get 4
        call $fn_234
        local.tee 5
        call $fn_2525
        local.get 2
        i32.load offset=60
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=60
        local.get 5
        call $fn_209
        drop
        local.get 4
        call $fn_209
        drop
        local.get 3
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=97
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.store8 offset=97
          local.get 1
          local.get 1
          i32.load offset=4
          i32.store
        end
        i32.const 0
        local.set 3
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 60
        i32.add
        local.get 1
        call $fn_905
        local.get 2
        i64.const 34359738368
        i64.store offset=48 align=4
        local.get 2
        local.get 2
        i32.const 28
        i32.add
        i32.store offset=44
        block  ;; label = @3
          local.get 1
          local.get 3
          local.get 2
          i32.const 44
          i32.add
          call $fn_3367
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=60
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=60
          local.get 2
          local.get 1
          i32.store offset=20
          local.get 2
          local.get 2
          i64.load offset=44 align=4
          local.tee 6
          i64.store offset=12 align=4
          local.get 2
          local.get 6
          i64.store
          local.get 2
          i32.const 24
          i32.add
          local.get 3
          local.get 2
          i32.const 20
          i32.add
          local.get 2
          call $fn_3365
          local.get 2
          i32.load offset=24
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=24
          local.get 0
          local.get 1
          i32.store
          local.get 2
          i32.load offset=20
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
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
        i32.load offset=48
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=44
          local.tee 1
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load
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
            i32.const 4
            i32.add
            local.tee 1
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.load8_u offset=52
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          i32.load offset=44
          call $free_if_nonzero_208
        end
        local.get 2
        i32.load offset=60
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
      local.get 3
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
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9771
  ;; Initial table slot: 2739
  (func $fn_9771 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.load8_u offset=72
    i32.const 7
    i32.shr_u)
  ;; Function 9772
  ;; Initial table slot: 2738
  (func $fn_9772 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 112
    i32.add
    call $fn_2044
    local.get 0
    i32.load offset=8
    i32.load offset=20
    i32.load offset=4
    i32.load offset=48
    local.get 2
    i32.load offset=112
    local.tee 3
    i32.load offset=8
    i32.le_s
    block  ;; label = @1
      local.get 3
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
    i32.const 0
    local.set 3
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const 0
      call $fn_2527
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.load offset=40
        local.set 4
        local.get 2
        local.get 3
        i32.load offset=36
        local.tee 3
        i32.store offset=240
        local.get 2
        local.get 4
        local.get 3
        i32.sub
        i32.const 24
        i32.div_s
        i32.store offset=244
        local.get 0
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        local.get 3
        i32.store offset=236
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 1
        i32.load offset=12
        local.set 4
        local.get 2
        local.get 2
        i64.load offset=240 align=4
        i64.store offset=16
        local.get 2
        i32.const 248
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        i32.const 236
        i32.add
        i32.const 0
        local.get 4
        local.get 3
        call $fn_3368
        block  ;; label = @3
          local.get 2
          i32.load offset=236
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.tee 4
          if  ;; label = @4
            local.get 3
            i32.load offset=12
            local.get 3
            i32.load offset=8
            local.get 4
            call_indirect (type 2)
          end
          local.get 3
          call $free
        end
        local.get 2
        i32.const 112
        i32.add
        i32.const 908636
        call $fn_1496
        local.tee 4
        i32.const 1
        i32.store8 offset=121
        local.get 0
        i32.load offset=20
        local.set 6
        local.get 0
        i32.load offset=16
        local.set 3
        local.get 0
        i32.load offset=8
        local.tee 0
        i32.load offset=64
        local.set 7
        local.get 0
        i32.load offset=60
        local.set 0
        local.get 2
        i32.const 936716
        i32.store offset=36
        local.get 2
        local.get 1
        i32.load
        local.tee 8
        i32.store offset=40
        local.get 2
        local.get 1
        i32.load offset=4
        local.tee 9
        i32.store offset=44
        local.get 2
        local.get 1
        i32.load offset=8
        i32.store offset=48
        local.get 2
        local.get 1
        i32.load offset=12
        i32.store offset=52
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=56 align=4
        local.get 2
        local.get 1
        i32.load offset=32
        i32.store offset=72
        local.get 1
        v128.load offset=36 align=4
        local.set 10
        local.get 2
        local.get 7
        local.get 0
        i32.sub
        i32.const 3
        i32.shr_s
        i32.store offset=108
        local.get 2
        local.get 0
        i32.store offset=104
        local.get 2
        local.get 6
        local.get 3
        i32.sub
        i32.const 2
        i32.shr_s
        i32.store offset=100
        local.get 2
        local.get 3
        i32.store offset=96
        local.get 2
        local.get 4
        i32.store offset=92
        local.get 2
        local.get 10
        v128.store offset=76 align=4
        local.get 2
        local.get 2
        i64.load offset=248
        local.tee 11
        i64.store offset=24
        local.get 2
        local.get 11
        i64.store offset=8
        local.get 5
        local.get 8
        local.get 9
        local.get 2
        i32.const 36
        i32.add
        local.get 2
        i32.const 8
        i32.add
        call $fn_2534
      else
        local.get 0
      end
      local.get 5
      i32.const 0
      i32.ne
      i32.and
      local.set 3
    end
    local.get 2
    i32.const 256
    i32.add
    global.set 0
    local.get 3)
  ;; Function 9773
  ;; Public source: SkSL::(anonymous namespace)::ReturnsInputAlphaVisitor::visitStatement(SkSL::Statement const&) | src/sksl/analysis/SkSLReturnsInputAlpha.cpp | match: exact
  ;; Initial table slot: 2729
  (func $fn_9773 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load offset=8
    i32.const 21
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=12
      call $fn_3373
      i32.const 1
      i32.xor
      return
    end
    local.get 0
    local.get 1
    call $fn_451)
  ;; Function 9774
  ;; Public source: SkSL::(anonymous namespace)::ReturnsInputAlphaVisitor::visitProgramElement(SkSL::ProgramElement const&) | src/sksl/analysis/SkSLReturnsInputAlpha.cpp | match: exact
  ;; Initial table slot: 2730
  (func $fn_9774 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 1
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 4
      i32.load offset=36
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=32
      local.tee 4
      i32.load
      i32.load offset=20
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load
      i32.load offset=20
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.load
      local.tee 2
      i32.store offset=8
      local.get 5
      i32.const 4
      i32.add
      local.get 0
      i32.load offset=4
      local.get 2
      call $fn_1123
      i32.const 1
      local.set 2
      local.get 5
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_786
      local.set 2
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 9775
  ;; Public source: SkSL::RP::ScratchLValue::push(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2724
  (func $fn_9775 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=28
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.store offset=16
        local.get 0
        local.get 1
        i32.store offset=8
        block  ;; label = @3
          local.get 1
          i32.load offset=188
          local.tee 7
          if  ;; label = @4
            local.get 1
            i32.load offset=184
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            i32.load
            local.set 5
            local.get 1
            local.get 7
            i32.const 1
            i32.sub
            i32.store offset=188
            br 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.load offset=180
          i32.const 1
          i32.add
          local.tee 5
          i32.store offset=180
        end
        local.get 0
        i32.const 1
        i32.store8 offset=28
        local.get 0
        local.get 5
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load offset=176
        local.tee 7
        i32.store offset=24
        local.get 5
        local.get 7
        i32.ne
        if  ;; label = @3
          local.get 1
          local.get 5
          i32.store offset=44
          local.get 1
          local.get 5
          i32.store offset=176
        end
        i32.const 0
        local.set 5
        local.get 1
        local.get 0
        i32.load offset=12
        i32.const 1
        call $fn_266
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=24
        local.tee 5
        local.get 0
        i32.load offset=16
        local.tee 7
        i32.load offset=176
        i32.eq
        br_if 0 (;@2;)
        local.get 7
        local.get 5
        i32.store offset=44
        local.get 7
        local.get 5
        i32.store offset=176
      end
      local.get 2
      i64.load align=4
      local.set 9
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.set 2
          local.get 3
          i32.load offset=4
          local.set 3
          local.get 0
          i32.load offset=16
          local.set 5
          local.get 6
          local.get 9
          i64.store offset=40
          local.get 0
          i32.load offset=20
          local.set 7
          local.get 6
          local.get 9
          i64.store offset=24
          global.get 0
          i32.const 32
          i32.sub
          local.tee 0
          global.set 0
          local.get 6
          i32.const 24
          i32.add
          local.tee 8
          i32.const 4
          i32.add
          v128.const i32x4 0x00000218 0xffffffff 0xffffffff 0x00000000
          v128.load32_lane 3
          local.set 11
          local.get 8
          i32.load
          local.set 8
          local.get 0
          local.get 3
          i32.store offset=24
          local.get 0
          local.get 2
          local.get 8
          i32.sub
          i32.store offset=20
          local.get 0
          local.get 7
          i32.store offset=16
          local.get 0
          local.get 11
          v128.store
          local.get 0
          local.get 5
          i32.const 24
          i32.add
          local.tee 2
          i32.load offset=20
          i32.store offset=28
          local.get 2
          local.get 0
          call $fn_337
          local.get 0
          i32.const 32
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=32
        local.set 2
        local.get 0
        i32.load offset=16
        local.get 6
        local.get 9
        i64.store offset=40
        local.get 0
        i32.load offset=20
        local.set 0
        local.get 6
        local.get 9
        i64.store offset=16
        i32.const 24
        i32.add
        local.get 6
        i32.const 16
        i32.add
        local.get 0
        local.get 2
        call $fn_1356
      end
      i32.const 1
      local.set 5
      local.get 4
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 4
      i64.load align=4
      local.tee 10
      i64.store offset=8
      local.get 6
      local.get 10
      i64.store offset=32
      local.get 1
      i32.const 24
      i32.add
      local.get 9
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.get 6
      i32.const 8
      i32.add
      call $fn_863
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0
    local.get 5)
  ;; Function 9776
  ;; Public source: SkSL::RP::ScratchLValue::fixedSlotRange(SkSL::RP::Generator*) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2722
  (func $fn_9776 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    local.get 1
    i32.load offset=32
    i32.store offset=4)
  ;; Function 9777
  ;; Public source: SkSL::RP::ScratchLValue::~ScratchLValue() | match: likely
  ;; Initial table slot: 2720
  (func $fn_9777 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=28
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.load offset=176
      local.tee 5
      i32.store offset=24
      local.get 5
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.store offset=44
        local.get 2
        local.get 4
        i32.store offset=176
      end
      local.get 1
      i32.const 24
      i32.add
      local.get 0
      i32.load offset=32
      local.get 1
      i32.load offset=44
      call $fn_441
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.load offset=176
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.store offset=44
      local.get 2
      local.get 1
      i32.store offset=176
    end
    local.get 0
    i32.load8_u offset=28
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 3
      local.get 0
      i32.load offset=20
      i32.store offset=12
      i32.const 184
      i32.add
      local.get 3
      i32.const 12
      i32.add
      call $fn_645
    end
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 936092
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9778
  ;; Public source: SkSL::RP::ScratchLValue::~ScratchLValue() | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2719
  (func $fn_9778 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=28
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.load offset=176
      local.tee 3
      i32.store offset=24
      local.get 3
      local.get 0
      i32.load offset=20
      local.tee 3
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.store offset=44
        local.get 2
        local.get 3
        i32.store offset=176
      end
      local.get 1
      i32.const 24
      i32.add
      local.get 0
      i32.load offset=32
      local.get 1
      i32.load offset=44
      call $fn_441
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.load offset=176
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.store offset=44
      local.get 2
      local.get 1
      i32.store offset=176
    end
    local.get 0
    i32.load8_u offset=28
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 4
      local.get 0
      i32.load offset=20
      i32.store offset=12
      i32.const 184
      i32.add
      local.get 4
      i32.const 12
      i32.add
      call $fn_645
    end
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 936092
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 9779
  ;; Public source: SkSL::RP::DynamicIndexLValue::store(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2718
  (func $fn_9779 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=12
    local.set 0
    local.get 5
    local.get 2
    i64.load align=4
    local.tee 6
    i64.store offset=24
    local.get 5
    local.get 4
    i64.load align=4
    local.tee 7
    i64.store offset=16
    local.get 0
    i32.load
    i32.load offset=28
    local.set 2
    local.get 5
    local.get 6
    i64.store offset=8
    local.get 5
    local.get 7
    i64.store
    local.get 0
    local.get 1
    local.get 5
    i32.const 8
    i32.add
    local.get 3
    local.get 5
    local.get 2
    call_indirect (type 10)
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9780
  ;; Public source: SkSL::RP::DynamicIndexLValue::push(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2717
  (func $fn_9780 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=12
    local.set 0
    local.get 5
    local.get 2
    i64.load align=4
    local.tee 6
    i64.store offset=24
    local.get 5
    local.get 4
    i64.load align=4
    local.tee 7
    i64.store offset=16
    local.get 0
    i32.load
    i32.load offset=24
    local.set 2
    local.get 5
    local.get 6
    i64.store offset=8
    local.get 5
    local.get 7
    i64.store
    local.get 0
    local.get 1
    local.get 5
    i32.const 8
    i32.add
    local.get 3
    local.get 5
    local.get 2
    call_indirect (type 10)
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9781
  ;; Public source: SkSL::RP::DynamicIndexLValue::fixedSlotRange(SkSL::RP::Generator*) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2715
  (func $fn_9781 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    local.get 1
    i32.load offset=12
    local.tee 3
    local.get 2
    local.get 3
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    local.get 1
    i32.load offset=32
    i32.load offset=12
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=64
    call_indirect (type 1)
    i32.store offset=4)
  ;; Function 9782
  ;; Public source: SkSL::RP::DynamicIndexLValue::isWritable() const | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2714
  (func $fn_9782 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=12
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 1))
  ;; Function 9783
  ;; Public source: SkSL::RP::DynamicIndexLValue::~DynamicIndexLValue() | match: likely
  ;; Initial table slot: 2713
  (func $fn_9783 (type 0) (param i32)
    local.get 0
    call $fn_3378
    call $free)
  ;; Function 9784
  ;; Public source: SkSL::RP::SwizzleLValue::store(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2711
  (func $fn_9784 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i32.load offset=4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.set 4
      local.get 5
      local.get 2
      i64.load align=4
      local.tee 7
      i64.store offset=24
      local.get 5
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.load8_u offset=4
      i32.store offset=20
      local.get 5
      local.get 0
      i32.store offset=16
      local.get 4
      i32.load
      i32.load offset=28
      local.set 0
      local.get 5
      local.get 7
      i64.store offset=8
      local.get 5
      local.get 5
      i64.load offset=16 align=4
      i64.store
      local.get 4
      local.get 1
      local.get 5
      i32.const 8
      i32.add
      local.get 3
      local.get 5
      local.get 0
      call_indirect (type 10)
      local.set 6
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 9785
  ;; Public source: SkSL::RP::SwizzleLValue::push(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2710
  (func $fn_9785 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i32.load offset=4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.set 4
      local.get 5
      local.get 2
      i64.load align=4
      local.tee 7
      i64.store offset=24
      local.get 5
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.load8_u offset=4
      i32.store offset=20
      local.get 5
      local.get 0
      i32.store offset=16
      local.get 4
      i32.load
      i32.load offset=24
      local.set 0
      local.get 5
      local.get 7
      i64.store offset=8
      local.get 5
      local.get 5
      i64.load offset=16 align=4
      i64.store
      local.get 4
      local.get 1
      local.get 5
      i32.const 8
      i32.add
      local.get 3
      local.get 5
      local.get 0
      call_indirect (type 10)
      local.set 6
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 9786
  ;; Public source: SkSL::RP::SwizzleLValue::swizzle() | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2709
  (func $fn_9786 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=12
    local.tee 1
    i32.load8_u offset=4
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 9787
  ;; Public source: SkSL::RP::SwizzleLValue::fixedSlotRange(SkSL::RP::Generator*) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2707
  (func $fn_9787 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=8
    local.tee 0
    local.get 2
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 4))
  ;; Function 9788
  ;; Public source: SkSL::RP::SwizzleLValue::~SwizzleLValue() | match: likely
  ;; Initial table slot: 2705
  (func $fn_9788 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 936092
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 9789
  ;; Public source: SkSL::RP::SwizzleLValue::~SwizzleLValue() | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2704
  (func $fn_9789 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 936092
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 9790
  ;; Public source: SkSL::RP::LValueSlice::~LValueSlice() | match: likely
  ;; Initial table slot: 2703
  (func $fn_9790 (type 0) (param i32)
    (local i32)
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
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 936092
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 9791
  ;; Public source: SkSL::RP::LValueSlice::~LValueSlice() | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2702
  (func $fn_9791 (type 1) (param i32) (result i32)
    (local i32)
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
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 936092
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 9792
  ;; Public source: SkSL::RP::VariableLValue::store(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2701
  (func $fn_9792 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.set 10
    local.get 2
    i64.load align=4
    local.set 18
    block  ;; label = @1
      local.get 4
      i32.load offset=4
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 5
          local.get 18
          i64.store offset=160
          local.get 3
          i32.load offset=4
          local.set 4
          local.get 5
          i32.const 152
          i32.add
          local.get 1
          i32.const 92
          i32.const 68
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.load offset=28
          i32.const 8
          i32.and
          select
          i32.add
          local.get 2
          call $fn_561
          local.get 5
          local.get 5
          i64.load offset=160
          i64.store offset=48
          local.get 5
          local.get 5
          i64.load offset=152 align=4
          i64.store offset=40
          global.get 0
          i32.const 32
          i32.sub
          local.tee 2
          global.set 0
          local.get 5
          i32.const 48
          i32.add
          local.tee 8
          i32.load
          local.set 6
          local.get 5
          i32.load offset=44
          local.set 7
          local.get 5
          i32.load offset=40
          local.set 9
          local.get 2
          local.get 8
          v128.load32_zero offset=4
          local.get 4
          i32x4.replace_lane 1
          v128.store offset=12 align=4
          local.get 2
          local.get 7
          local.get 9
          i32.add
          i32.store offset=8
          local.get 2
          local.get 6
          i32.store offset=4
          local.get 2
          i32.const 546
          i32.store
          local.get 2
          local.get 10
          i32.load offset=20
          i32.store offset=28
          local.get 10
          local.get 2
          call $fn_337
          local.get 2
          i32.const 32
          i32.add
          global.set 0
          br 2 (;@1;)
        end
        local.get 5
        local.get 18
        i64.store offset=32
        local.get 5
        local.get 18
        i64.store offset=168
        local.get 10
        local.get 5
        i32.const 32
        i32.add
        local.get 18
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        call $fn_5330
        br 1 (;@1;)
      end
      local.get 3
      if  ;; label = @2
        local.get 5
        local.get 18
        i64.store offset=144
        local.get 3
        i32.load offset=4
        local.set 8
        local.get 5
        i32.const 136
        i32.add
        local.get 1
        i32.const 92
        i32.const 68
        local.get 0
        i32.load offset=8
        local.tee 6
        i32.load offset=28
        i32.const 8
        i32.and
        select
        i32.add
        local.get 6
        call $fn_561
        local.get 5
        local.get 4
        i64.load align=4
        local.tee 19
        i64.store offset=128
        local.get 5
        local.get 5
        i64.load offset=144
        i64.store offset=88
        local.get 5
        local.get 5
        i64.load offset=136 align=4
        i64.store offset=80
        local.get 5
        local.get 19
        i64.store offset=72
        global.get 0
        i32.const 32
        i32.sub
        local.tee 4
        global.set 0
        local.get 5
        i32.load offset=84
        local.set 14
        local.get 5
        i32.load offset=80
        local.set 15
        local.get 5
        i32.load offset=88
        local.set 16
        block  ;; label = @3
          local.get 5
          i32.load offset=76
          local.tee 9
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 6
            br 1 (;@3;)
          end
          local.get 9
          i32.const 3
          i32.and
          local.set 12
          local.get 5
          i32.load offset=72
          local.get 9
          i32.add
          local.set 7
          block  ;; label = @4
            local.get 9
            i32.const 4
            i32.lt_u
            if  ;; label = @5
              i32.const 0
              local.set 6
              br 1 (;@4;)
            end
            local.get 9
            i32.const -4
            i32.and
            local.set 17
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 7
              i32.const 2
              i32.sub
              i32.load8_s
              local.get 6
              i32.const 8
              i32.shl
              local.get 7
              i32.const 1
              i32.sub
              i32.load8_s
              i32.const 4
              i32.shl
              i32.or
              i32.or
              i32.const 8
              i32.shl
              local.get 7
              i32.const 3
              i32.sub
              i32.load8_s
              i32.const 4
              i32.shl
              i32.or
              local.get 7
              i32.const 4
              i32.sub
              local.tee 7
              i32.load8_s
              i32.or
              local.set 6
              local.get 11
              i32.const 4
              i32.add
              local.tee 11
              local.get 17
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 7
            i32.const 1
            i32.sub
            local.tee 7
            i32.load8_s
            local.get 6
            i32.const 4
            i32.shl
            i32.or
            local.set 6
            local.get 13
            i32.const 1
            i32.add
            local.tee 13
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 8
        i32.store offset=24
        local.get 4
        local.get 2
        i32.store offset=20
        local.get 4
        local.get 6
        i32.store offset=16
        local.get 4
        local.get 9
        i32.store offset=12
        local.get 4
        local.get 16
        i32.store offset=4
        local.get 4
        i32.const 550
        i32.store
        local.get 4
        local.get 14
        local.get 15
        i32.add
        i32.store offset=8
        local.get 4
        local.get 10
        i32.load offset=20
        i32.store offset=28
        local.get 10
        local.get 4
        call $fn_337
        local.get 4
        i32.const 32
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      local.get 5
      local.get 18
      i64.store offset=120
      local.get 5
      local.get 4
      i64.load align=4
      local.tee 19
      i64.store offset=112
      local.get 5
      local.get 18
      i64.store offset=64
      local.get 5
      local.get 19
      i64.store offset=56
      global.get 0
      i32.const 32
      i32.sub
      local.tee 4
      global.set 0
      local.get 5
      i32.const -64
      i32.sub
      i32.load
      local.set 12
      block  ;; label = @2
        local.get 5
        i32.load offset=60
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=56
        local.get 7
        i32.add
        local.set 8
        local.get 7
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 7
          i32.const -4
          i32.and
          local.set 13
          loop  ;; label = @4
            local.get 8
            i32.const 2
            i32.sub
            i32.load8_s
            local.get 6
            i32.const 8
            i32.shl
            local.get 8
            i32.const 1
            i32.sub
            i32.load8_s
            i32.const 4
            i32.shl
            i32.or
            i32.or
            i32.const 8
            i32.shl
            local.get 8
            i32.const 3
            i32.sub
            i32.load8_s
            i32.const 4
            i32.shl
            i32.or
            local.get 8
            i32.const 4
            i32.sub
            local.tee 8
            i32.load8_s
            i32.or
            local.set 6
            local.get 11
            i32.const 4
            i32.add
            local.tee 11
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 3
        i32.and
        local.tee 11
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 8
          i32.const 1
          i32.sub
          local.tee 8
          i32.load8_s
          local.get 6
          i32.const 4
          i32.shl
          i32.or
          local.set 6
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 0
      i32.store offset=24
      local.get 4
      local.get 2
      i32.store offset=20
      local.get 4
      local.get 6
      i32.store offset=16
      local.get 4
      v128.const i32x4 0x00000225 0x00000000 0xffffffff 0x00000000
      local.get 12
      i32x4.replace_lane 1
      local.get 7
      i32x4.replace_lane 3
      v128.store
      local.get 4
      local.get 10
      i32.load offset=20
      i32.store offset=28
      local.get 10
      local.get 4
      call $fn_337
      local.get 4
      i32.const 32
      i32.add
      global.set 0
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=48
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=52
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 24
      i32.add
      local.set 2
      local.get 1
      i32.load offset=144
      local.set 4
      local.get 3
      if  ;; label = @2
        local.get 5
        local.get 18
        i64.store offset=104
        local.get 3
        i32.load offset=4
        local.set 3
        local.get 5
        i32.const 96
        i32.add
        local.get 1
        i32.const 92
        i32.const 68
        local.get 0
        i32.load offset=8
        local.tee 0
        i32.load offset=28
        i32.const 8
        i32.and
        select
        i32.add
        local.get 0
        call $fn_561
        local.get 5
        local.get 5
        i64.load offset=104
        i64.store offset=24
        local.get 5
        local.get 5
        i64.load offset=96 align=4
        i64.store offset=16
        global.get 0
        i32.const 32
        i32.sub
        local.tee 0
        global.set 0
        local.get 5
        i32.load offset=24
        local.set 1
        local.get 5
        i32.load offset=20
        local.set 10
        local.get 5
        i32.load offset=16
        local.set 8
        local.get 5
        i32.load offset=28
        local.set 6
        local.get 0
        i32.const 0
        i32.store offset=24
        local.get 0
        local.get 3
        i32.store offset=20
        local.get 0
        local.get 6
        i32.store offset=16
        local.get 0
        local.get 4
        i32.store offset=12
        local.get 0
        local.get 8
        local.get 10
        i32.add
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        i32.const 566
        i32.store
        local.get 0
        local.get 2
        i32.load offset=20
        i32.store offset=28
        local.get 2
        local.get 0
        call $fn_337
        local.get 0
        i32.const 32
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      local.get 5
      i32.const -1
      i32.store offset=172
      local.get 5
      local.get 18
      i64.store32 offset=168
      local.get 5
      local.get 5
      i64.load offset=168 align=4
      i64.store offset=8
      local.get 2
      i32.const 524
      local.get 5
      i32.const 8
      i32.add
      local.get 4
      local.get 18
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      call $fn_331
    end
    local.get 5
    i32.const 176
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 9793
  ;; Public source: SkSL::RP::VariableLValue::push(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2700
  (func $fn_9793 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.set 6
    local.get 2
    i64.load align=4
    local.set 10
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 0
      i32.load8_u offset=28
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 5
          local.get 10
          i64.store offset=88
          local.get 3
          i32.load offset=4
          local.set 2
          local.get 5
          i32.const 80
          i32.add
          local.get 1
          i32.const 92
          i32.add
          local.get 0
          call $fn_561
          local.get 5
          local.get 5
          i64.load offset=88
          i64.store offset=56
          local.get 5
          local.get 5
          i64.load offset=80 align=4
          i64.store offset=48
          global.get 0
          i32.const 32
          i32.sub
          local.tee 0
          global.set 0
          local.get 5
          i32.const 56
          i32.add
          local.tee 3
          i32.load
          local.set 7
          local.get 5
          i32.load offset=52
          local.set 8
          local.get 5
          i32.load offset=48
          local.set 9
          local.get 0
          local.get 3
          v128.load32_zero offset=4
          local.get 2
          i32x4.replace_lane 1
          v128.store offset=12 align=4
          local.get 0
          local.get 8
          local.get 9
          i32.add
          i32.store offset=8
          local.get 0
          local.get 7
          i32.store offset=4
          local.get 0
          i32.const 543
          i32.store
          local.get 0
          local.get 6
          i32.load offset=20
          i32.store offset=28
          local.get 6
          local.get 0
          call $fn_337
          local.get 0
          i32.const 32
          i32.add
          global.set 0
          br 2 (;@1;)
        end
        local.get 5
        local.get 10
        i64.store offset=40
        local.get 5
        local.get 10
        i64.store offset=72
        local.get 6
        local.get 5
        i32.const 40
        i32.add
        call $fn_3382
        br 1 (;@1;)
      end
      local.get 3
      if  ;; label = @2
        local.get 3
        i32.load offset=4
        local.set 2
        local.get 5
        i32.const 96
        i32.add
        local.get 1
        i32.const 68
        i32.add
        local.get 0
        call $fn_561
        local.get 5
        local.get 10
        i64.store offset=32
        local.get 5
        local.get 10
        i64.store offset=104
        local.get 5
        local.get 5
        i64.load offset=96 align=4
        i64.store offset=24
        local.get 6
        local.get 5
        i32.const 32
        i32.add
        local.get 2
        local.get 5
        i32.const 24
        i32.add
        i32.const 541
        call $fn_5331
        br 1 (;@1;)
      end
      local.get 5
      local.get 10
      i64.store offset=16
      local.get 5
      local.get 10
      i64.store offset=104
      local.get 6
      local.get 5
      i32.const 16
      i32.add
      i32.const 540
      call $fn_1357
    end
    local.get 4
    i32.load offset=4
    if  ;; label = @1
      local.get 5
      local.get 4
      i64.load align=4
      local.tee 11
      i64.store offset=8
      local.get 5
      local.get 11
      i64.store offset=64
      local.get 1
      i32.const 24
      i32.add
      local.get 10
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.get 5
      i32.const 8
      i32.add
      call $fn_863
    end
    local.get 5
    i32.const 112
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 9794
  ;; Public source: SkSL::RP::VariableLValue::fixedSlotRange(SkSL::RP::Generator*) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2698
  (func $fn_9794 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 2
    i32.const 92
    i32.const 68
    local.get 1
    i32.load offset=8
    local.tee 0
    i32.load offset=28
    i32.const 8
    i32.and
    select
    i32.add
    local.get 0
    call $fn_561)
  ;; Function 9795
  ;; Public source: SkSL::RP::VariableLValue::isWritable() const | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2697
  (func $fn_9795 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.load8_u offset=28
    i32.const 8
    i32.and
    i32.eqz)
  ;; Function 9796
  ;; Public source: SkSL::RP::LValue::~LValue() | match: likely
  ;; Initial table slot: 2681
  (func $fn_9796 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 936092
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 9797
  ;; Public source: SkSL::RP::ImmutableLValue::push(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2694
  (func $fn_9797 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.set 6
    local.get 2
    i64.load align=4
    local.set 7
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 3
        i32.load offset=4
        local.set 2
        local.get 5
        i32.const 48
        i32.add
        local.get 1
        i32.const 116
        i32.add
        local.get 0
        i32.load offset=8
        call $fn_561
        local.get 5
        local.get 7
        i64.store offset=32
        local.get 5
        local.get 7
        i64.store offset=56
        local.get 5
        local.get 5
        i64.load offset=48 align=4
        i64.store offset=24
        local.get 6
        local.get 5
        i32.const 32
        i32.add
        local.get 2
        local.get 5
        i32.const 24
        i32.add
        i32.const 539
        call $fn_5331
        br 1 (;@1;)
      end
      local.get 5
      local.get 7
      i64.store offset=16
      local.get 5
      local.get 7
      i64.store offset=56
      local.get 6
      local.get 5
      i32.const 16
      i32.add
      i32.const 538
      call $fn_1357
    end
    local.get 4
    i32.load offset=4
    if  ;; label = @1
      local.get 5
      local.get 4
      i64.load align=4
      local.tee 8
      i64.store offset=8
      local.get 5
      local.get 8
      i64.store offset=40
      local.get 1
      i32.const 24
      i32.add
      local.get 7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.get 5
      i32.const 8
      i32.add
      call $fn_863
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    i32.const 1)
  ;; Function 9798
  ;; Public source: SkSL::RP::ImmutableLValue::fixedSlotRange(SkSL::RP::Generator*) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2692
  (func $fn_9798 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 2
    i32.const 116
    i32.add
    local.get 1
    i32.load offset=8
    call $fn_561)
  ;; Function 9799
  ;; Public source: SkSL::RP::UnownedLValueSlice::store(SkSL::RP::Generator*, SkSL::RP::SlotRange, SkSL::RP::AutoStack*, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineCodeGenerator.cpp | match: exact
  ;; Initial table slot: 2688
  (func $fn_9799 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=8
    local.set 0
    local.get 5
    local.get 2
    i64.load align=4
    local.tee 6
    i64.store offset=24
    local.get 5
    local.get 4
    i64.load align=4
    local.tee 7
    i64.store offset=16
    local.get 0
    i32.load
    i32.load offset=28
    local.set 2
    local.get 5
    local.get 6
    i64.store offset=8
    local.get 5
    local.get 7
    i64.store
    local.get 0
    local.get 1
    local.get 5
    i32.const 8
    i32.add
    local.get 3
    local.get 5
    local.get 2
    call_indirect (type 10)
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
