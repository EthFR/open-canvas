  ;; Function 2100
  ;; Initial table slot: 1431
  (func $fn_2100 (type 0) (param i32)
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=236
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 236
      i32.add
      call $fn_253
    end
    local.get 0
    i32.const 0
    i32.store offset=276)
  ;; Function 2101
  ;; Public source: skia_private::TArray<SkPoint, true>::resize_back(int) | modules/skparagraph/src/Run.cpp (shared by several files) | match: exact
  (func $fn_2101 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 2
        local.get 1
        i32.lt_s
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.shr_u
            local.get 1
            i32.ge_s
            br_if 0 (;@4;)
            local.get 1
            i32.const 536870912
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 0
              i32.load offset=4
              local.set 2
            end
            local.get 3
            i64.const 536870911
            i64.store offset=24
            local.get 3
            i32.const 8
            i32.store offset=16
            local.get 3
            i32.const 8
            i32.add
            local.get 3
            i32.const 16
            i32.add
            local.get 1
            local.get 2
            i32.add
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 3
            i32.load offset=12
            local.set 5
            local.get 3
            i32.load offset=8
            local.set 2
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              i32.const 3
              i32.shl
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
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
            if  ;; label = @5
              local.get 0
              i32.load
              call $free_if_nonzero_208
            end
            local.get 0
            local.get 2
            i32.store
            local.get 0
            local.get 5
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.or
            i32.store offset=8
            local.get 0
            i32.load offset=4
            local.set 2
          end
          local.get 0
          local.get 1
          local.get 2
          i32.sub
          call $fn_470
          drop
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        local.get 2
        local.get 2
        i32.const 31
        i32.shr_s
        i32.const -1
        i32.xor
        i32.and
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.store offset=4
      end
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2102
  ;; Public source: skia_private::TArray<float, true>::resize_back(int) | modules/skparagraph/src/Decorations.cpp (shared by several files) | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_2102 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 2
        local.get 1
        i32.lt_s
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.shr_u
            local.get 1
            i32.ge_s
            br_if 0 (;@4;)
            local.get 1
            i32.const 1073741824
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 0
              i32.load offset=4
              local.set 2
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
            local.get 1
            local.get 2
            i32.add
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 3
            i32.load offset=12
            local.set 5
            local.get 3
            i32.load offset=8
            local.set 2
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              i32.const 2
              i32.shl
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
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
            if  ;; label = @5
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
            local.get 0
            i32.load offset=4
            local.set 2
          end
          local.get 0
          local.get 1
          local.get 2
          i32.sub
          call $fn_408
          drop
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        local.get 2
        local.get 2
        i32.const 31
        i32.shr_s
        i32.const -1
        i32.xor
        i32.and
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.store offset=4
      end
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2103
  ;; Public source: SkStrikeSpec::MakeCanonicalized(SkFont const&, SkPaint const*) | src/core/SkStrikeSpec.cpp | match: close
  (func $fn_2103 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 188
    i32.add
    local.tee 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 4
    i32.const 0
    i32.store offset=48
    local.get 4
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 4
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    local.get 4
    local.set 5
    local.get 2
    if  ;; label = @1
      local.get 4
      local.get 2
      call $fn_1212
    end
    local.get 3
    i32.const 0
    i32.store8 offset=184
    local.get 3
    i32.const 0
    i32.store8 offset=164
    f32.const 0x1p+0 (;=1;)
    local.set 6
    local.get 0
    local.get 3
    i32.const 28
    i32.add
    local.get 5
    local.get 1
    i32.const 908636
    call $fn_5758
    if (result i32)  ;; label = @1
      local.get 1
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 0
      i32.store offset=164
      local.get 3
      local.get 1
      i64.load offset=11 align=1
      i64.store offset=175 align=1
      local.get 3
      local.get 1
      i64.load offset=4 align=4
      i64.store offset=168 align=4
      local.get 3
      i32.const 1
      i32.store8 offset=184
      local.get 3
      i32.const 164
      i32.add
      local.tee 0
      i32.const 0
      call $fn_5492
      local.set 6
      local.get 5
      call $fn_5188
      local.get 0
    else
      local.get 1
    end
    local.get 5
    local.get 3
    i32.const 12
    i32.add
    local.tee 0
    i64.const 1056964608
    i64.store offset=8 align=4
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 3
    i32.const 908636
    call $fn_2104
    local.tee 0
    call $fn_3578
    local.set 1
    local.get 0
    i32.load offset=124
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=124
    local.get 1
    local.get 2
    i32.store offset=124
    local.get 0
    i32.load offset=128
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=128
    local.get 1
    local.get 2
    i32.store offset=128
    local.get 0
    i32.load offset=132
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=132
    local.get 1
    local.get 6
    f32.store offset=136
    local.get 1
    local.get 2
    i32.store offset=132
    local.get 0
    call $fn_1559
    drop
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=184
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=164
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
    call $fn_249
    drop
    local.get 3
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 2104
  ;; Public source: SkStrikeSpec::SkStrikeSpec(SkFont const&, SkPaint const&, SkSurfaceProps const&, SkScalerContextFlags, SkMatrix const&) | src/core/SkStrikeSpec.cpp | match: likely
  (func $fn_2104 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=132
    local.get 0
    i64.const 0
    i64.store offset=124 align=4
    local.get 6
    i64.const 0
    i64.store offset=8 align=4
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 7
    i32.const 8
    i32.add
    local.tee 2
    local.get 6
    i32.const 8
    i32.add
    local.tee 3
    call $fn_5739
    local.get 2
    local.get 3
    local.get 0
    call $fn_5738
    local.get 7
    i32.const -64
    i32.sub
    global.set 0
    local.get 6
    i32.load offset=12
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=124
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=124
    block  ;; label = @1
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
    local.get 6
    i32.load offset=8
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=128
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=128
    block  ;; label = @1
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
    local.get 1
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=132
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=132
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
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2105
  (func $fn_2105 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_2104
    drop)
  ;; Function 2106
  ;; Public source: skpathutils::FillPathWithPaint(SkPath const&, SkPaint const&, SkPathBuilder*, SkRect const*, SkMatrix const&) | src/core/SkPathUtils.cpp | match: likely
  ;; Direct call path from pencil_path_make_stroked
  ;; Direct callers in the API: pencil_path_make_stroked
  (func $via_path_make_stroked_2106 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      call $fn_730
      i32.eqz
      if  ;; label = @2
        local.get 2
        call $fn_1048
        i32.const 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 4
        f32.load
        local.get 4
        f32.load offset=12
        call $fn_330
        local.tee 5
        local.get 5
        f32.sub
        local.get 4
        f32.load offset=4
        local.get 4
        f32.load offset=16
        call $fn_330
        local.tee 6
        f32.mul
        local.tee 7
        local.get 7
        f32.eq
        if  ;; label = @3
          local.get 6
          local.get 5
          local.get 5
          local.get 6
          f32.lt
          select
          local.tee 5
          f32.const 0x0p+0 (;=0;)
          f32.gt
          br_if 1 (;@2;)
        end
        f32.const 0x1p+0 (;=1;)
        local.set 5
      end
      local.get 8
      i32.const 16
      i32.add
      local.get 1
      local.get 5
      call $via_path_make_stroked_791
      local.set 9
      local.get 8
      i32.const 8
      i32.add
      i32.const 0
      call $fn_524
      local.set 10
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        local.get 0
        local.get 9
        local.get 3
        local.get 4
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 12)
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 2
        i32.const 0
        call $fn_391
        local.get 10
        local.get 8
        call $fn_533
        local.get 8
        call $fn_217
        drop
        local.get 10
        local.set 0
      end
      local.get 9
      local.get 2
      local.get 0
      call $fn_2642
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 0
        call $fn_3499
        drop
      end
      local.get 2
      i32.load offset=260
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 2
        i32.load offset=256
        local.tee 0
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            f32.load
            local.tee 5
            local.get 5
            f32.sub
            local.get 0
            f32.load offset=4
            f32.mul
            local.tee 5
            local.get 5
            f32.eq
            local.set 3
            local.get 5
            local.get 5
            f32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            local.get 1
            i32.ne
            br_if 1 (;@3;)
          end
        end
        local.get 3
      else
        i32.const 1
      end
      i32.eqz
      if  ;; label = @2
        local.get 2
        call $fn_1048
      end
      local.get 9
      call $fn_263
      local.get 10
      call $fn_217
      drop
      i32.const 0
      i32.ne
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2107
  (func $fn_2107 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 942264
    i32.store
    local.get 0
    i32.const 2564
    i32.add
    i32.const 80
    local.get 0
    i32.const 4
    i32.add
    i32.const 2560
    i32.const 1
    call $fn_1799
    drop
    local.get 0
    i32.const 0
    i32.store offset=2600
    local.get 0
    i32.const 2604
    i32.add
    local.tee 3
    i64.const 1056964608
    i64.store offset=8 align=4
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store offset=2624
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=2632 align=4
    local.get 0
    i32.const -1
    i32.store offset=2648
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=2652 align=4
    local.get 0
    i32.const 0
    i32.store offset=2688
    local.get 0
    i64.const 17179869184
    i64.store offset=2680 align=4
    local.get 0
    local.get 0
    i32.const 2668
    i32.add
    i32.store offset=2676
    local.get 2
    i32.const 1264
    call $allocate_or_abort_207
    local.get 1
    local.get 3
    call $fn_5223
    i32.store offset=12
    local.get 0
    local.get 2
    i32.const 12
    i32.add
    call $fn_2023
    block  ;; label = @1
      local.get 2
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2108
  ;; Public source: void extend_pts<(SkPaint::Cap)1>(std::__2::optional<SkPathVerb>, std::__2::optional<SkPathVerb>, SkSpan<SkPoint, 4294967295ul>) | src/core/SkScan_Hairline.cpp | match: exact
  (func $fn_2108 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load16_u align=1
      local.tee 0
      i32.const 256
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 255
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 6
      f32.load offset=4
      local.set 13
      local.get 6
      f32.load
      local.set 14
      local.get 6
      local.set 0
      local.get 2
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      local.tee 5
      local.set 3
      block (result f32)  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 13
            local.get 0
            f32.load offset=12
            f32.sub
            local.set 12
            local.get 14
            local.get 0
            f32.load offset=8
            f32.sub
            local.tee 11
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 12
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 3
            i32.const 1
            i32.sub
            local.tee 3
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 12
          f32.store offset=12
          local.get 4
          local.get 11
          f32.store offset=8
          f32.const 0x0p+0 (;=0;)
          local.set 11
          local.get 5
          local.set 3
          f32.const 0x1.921fb6p-2 (;=0.392699;)
          br 1 (;@2;)
        end
        local.get 4
        local.get 12
        f32.store offset=12
        local.get 4
        local.get 11
        f32.store offset=8
        local.get 4
        i32.const 8
        i32.add
        call $fn_412
        drop
        local.get 4
        f32.load offset=12
        f32.const 0x1.921fb6p-2 (;=0.392699;)
        f32.mul
        local.set 11
        local.get 4
        f32.load offset=8
        f32.const 0x1.921fb6p-2 (;=0.392699;)
        f32.mul
      end
      local.set 12
      block  ;; label = @2
        local.get 7
        local.get 3
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        local.get 7
        i32.lt_u
        select
        local.get 3
        i32.sub
        local.tee 10
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 0
          br 1 (;@2;)
        end
        local.get 12
        f32x4.splat
        local.get 11
        f32x4.splat
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 16 17 18 19
        local.set 15
        local.get 3
        local.get 10
        i32.const -4
        i32.and
        local.tee 5
        i32.add
        local.set 3
        local.get 6
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 6
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          local.get 9
          v128.load align=4
          local.get 15
          f32x4.add
          v128.store align=4
          local.get 9
          local.get 9
          v128.load offset=16 align=4
          local.get 15
          f32x4.add
          v128.store offset=16 align=4
          local.get 8
          i32.const 4
          i32.add
          local.tee 8
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        local.get 10
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 0
        f32.load
        local.get 12
        f32.add
        f32.store
        local.get 0
        local.get 0
        f32.load offset=4
        local.get 11
        f32.add
        f32.store offset=4
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 7
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u
          br_table 0 (;@3;) 1 (;@2;) 1 (;@2;) 1 (;@2;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        local.get 2
        i32.load offset=4
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.tee 0
        i32.const 4
        i32.sub
        f32.load
        local.set 12
        local.get 0
        i32.const 8
        i32.sub
        local.tee 0
        f32.load
        local.set 11
        local.get 0
        local.set 1
        local.get 5
        i32.const 1
        i32.sub
        local.tee 2
        local.set 3
        block (result f32)  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.const 8
              i32.sub
              local.tee 6
              f32.load
              local.set 13
              local.get 4
              local.get 12
              local.get 1
              i32.const 4
              i32.sub
              f32.load
              f32.sub
              local.tee 14
              f32.store offset=12
              local.get 4
              local.get 11
              local.get 13
              f32.sub
              local.tee 13
              f32.store offset=8
              local.get 13
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 1 (;@4;)
              local.get 14
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 1 (;@4;)
              local.get 6
              local.set 1
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              br_if 0 (;@5;)
            end
            f32.const 0x0p+0 (;=0;)
            local.set 11
            local.get 2
            local.set 3
            f32.const -0x1.921fb6p-2 (;=-0.392699;)
            br 1 (;@3;)
          end
          local.get 4
          i32.const 8
          i32.add
          call $fn_412
          drop
          local.get 4
          f32.load offset=12
          f32.const 0x1.921fb6p-2 (;=0.392699;)
          f32.mul
          local.set 11
          local.get 4
          f32.load offset=8
          f32.const 0x1.921fb6p-2 (;=0.392699;)
          f32.mul
        end
        local.set 12
        loop  ;; label = @3
          local.get 0
          local.get 0
          f32.load
          local.get 12
          f32.add
          f32.store
          local.get 0
          local.get 0
          f32.load offset=4
          local.get 11
          f32.add
          f32.store offset=4
          local.get 0
          i32.const 8
          i32.sub
          local.set 0
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2109
  ;; Public source: void extend_pts<(SkPaint::Cap)2>(std::__2::optional<SkPathVerb>, std::__2::optional<SkPathVerb>, SkSpan<SkPoint, 4294967295ul>) | src/core/SkScan_Hairline.cpp | match: exact
  (func $fn_2109 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load16_u align=1
      local.tee 0
      i32.const 256
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 255
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 6
      f32.load offset=4
      local.set 13
      local.get 6
      f32.load
      local.set 14
      local.get 6
      local.set 0
      local.get 2
      i32.load offset=4
      local.tee 7
      i32.const 1
      i32.sub
      local.tee 5
      local.set 3
      block (result f32)  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 13
            local.get 0
            f32.load offset=12
            f32.sub
            local.set 12
            local.get 14
            local.get 0
            f32.load offset=8
            f32.sub
            local.tee 11
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 12
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 3
            i32.const 1
            i32.sub
            local.tee 3
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 12
          f32.store offset=12
          local.get 4
          local.get 11
          f32.store offset=8
          f32.const 0x0p+0 (;=0;)
          local.set 11
          local.get 5
          local.set 3
          f32.const 0x1p-1 (;=0.5;)
          br 1 (;@2;)
        end
        local.get 4
        local.get 12
        f32.store offset=12
        local.get 4
        local.get 11
        f32.store offset=8
        local.get 4
        i32.const 8
        i32.add
        call $fn_412
        drop
        local.get 4
        f32.load offset=12
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.set 11
        local.get 4
        f32.load offset=8
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
      end
      local.set 12
      block  ;; label = @2
        local.get 7
        local.get 3
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        local.get 7
        i32.lt_u
        select
        local.get 3
        i32.sub
        local.tee 10
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 0
          br 1 (;@2;)
        end
        local.get 12
        f32x4.splat
        local.get 11
        f32x4.splat
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 16 17 18 19
        local.set 15
        local.get 3
        local.get 10
        i32.const -4
        i32.and
        local.tee 5
        i32.add
        local.set 3
        local.get 6
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 6
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          local.get 9
          v128.load align=4
          local.get 15
          f32x4.add
          v128.store align=4
          local.get 9
          local.get 9
          v128.load offset=16 align=4
          local.get 15
          f32x4.add
          v128.store offset=16 align=4
          local.get 8
          i32.const 4
          i32.add
          local.tee 8
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        local.get 10
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 0
        f32.load
        local.get 12
        f32.add
        f32.store
        local.get 0
        local.get 0
        f32.load offset=4
        local.get 11
        f32.add
        f32.store offset=4
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 7
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u
          br_table 0 (;@3;) 1 (;@2;) 1 (;@2;) 1 (;@2;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        local.get 2
        i32.load offset=4
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.tee 0
        i32.const 4
        i32.sub
        f32.load
        local.set 12
        local.get 0
        i32.const 8
        i32.sub
        local.tee 0
        f32.load
        local.set 11
        local.get 0
        local.set 1
        local.get 5
        i32.const 1
        i32.sub
        local.tee 2
        local.set 3
        block (result f32)  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.const 8
              i32.sub
              local.tee 6
              f32.load
              local.set 13
              local.get 4
              local.get 12
              local.get 1
              i32.const 4
              i32.sub
              f32.load
              f32.sub
              local.tee 14
              f32.store offset=12
              local.get 4
              local.get 11
              local.get 13
              f32.sub
              local.tee 13
              f32.store offset=8
              local.get 13
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 1 (;@4;)
              local.get 14
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 1 (;@4;)
              local.get 6
              local.set 1
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              br_if 0 (;@5;)
            end
            f32.const 0x0p+0 (;=0;)
            local.set 11
            local.get 2
            local.set 3
            f32.const -0x1p-1 (;=-0.5;)
            br 1 (;@3;)
          end
          local.get 4
          i32.const 8
          i32.add
          call $fn_412
          drop
          local.get 4
          f32.load offset=12
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.set 11
          local.get 4
          f32.load offset=8
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
        end
        local.set 12
        loop  ;; label = @3
          local.get 0
          local.get 0
          f32.load
          local.get 12
          f32.add
          f32.store
          local.get 0
          local.get 0
          f32.load offset=4
          local.get 11
          f32.add
          f32.store offset=4
          local.get 0
          i32.const 8
          i32.sub
          local.set 0
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2110
  ;; Public source: SkAutoPixmapStorage::tryAlloc(SkImageInfo const&) | src/core/SkAutoPixmapStorage.cpp | match: exact
  (func $fn_2110 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 0
    i32.load offset=28
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 2
    if  ;; label = @1
      local.get 2
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_762
    local.get 1
    i32.load offset=4
    local.tee 2
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 1
      local.get 1
      i64.load32_s offset=12
      local.get 2
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i64.load32_s
      i64.mul
      local.tee 5
      i32.wrap_i64
      i32.const 0
      local.get 5
      i64.const 2147483648
      i64.lt_u
      select
      local.tee 3
      call $fn_857
      local.tee 2
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      call $fn_313
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call $fn_628
      local.get 0
      i32.load offset=28
      local.set 1
      local.get 0
      local.get 2
      i32.store offset=28
      i32.const 1
      local.set 4
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 4)
  ;; Function 2111
  ;; Public source: hb_font_get_glyph_v_origin_nil(hb_font_t*, void*, unsigned int, int*, int*, void*) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  ;; Initial table slot: 1349, 3129, 4597, 4605, 7388
  (func $fn_2111 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    i32.const 0)
  ;; Function 2112
  ;; Public source: SkEdgeClipper::next(SkPoint*) | src/core/SkEdgeClipper.cpp | match: close
  (func $fn_2112 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 3
              local.get 1
              i32.load offset=8
              i32.ge_u
              br_if 0 (;@5;)
              i32.const 1
              local.set 4
              local.get 1
              local.get 3
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 1
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load8_u
                      local.tee 5
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 4 (;@5;) 2 (;@7;) 4 (;@5;)
                    end
                    local.get 1
                    i32.load
                    local.tee 3
                    local.get 1
                    i32.sub
                    i32.const 440
                    i32.ge_s
                    br_if 4 (;@4;)
                    local.get 2
                    local.get 3
                    v128.load align=4
                    v128.store align=4
                    i32.const 16
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.load
                  local.tee 3
                  local.get 1
                  i32.sub
                  i32.const 8
                  i32.add
                  i32.const 440
                  i32.ge_s
                  br_if 4 (;@3;)
                  local.get 2
                  local.get 3
                  v128.load align=4
                  v128.store align=4
                  local.get 2
                  local.get 3
                  i64.load offset=16 align=4
                  i64.store offset=16 align=4
                  i32.const 24
                  br 1 (;@6;)
                end
                local.get 1
                i32.load
                local.tee 3
                local.get 1
                i32.sub
                i32.const 16
                i32.add
                i32.const 440
                i32.ge_s
                br_if 4 (;@2;)
                local.get 2
                local.get 3
                v128.load align=4
                v128.store align=4
                local.get 2
                local.get 3
                v128.load offset=16 align=4
                v128.store offset=16 align=4
                i32.const 32
              end
              local.get 1
              i32.load
              i32.add
              i32.store
            end
            local.get 0
            local.get 4
            i32.store8 offset=1
            local.get 0
            local.get 5
            i32.store8
            return
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 0
          global.set 0
          local.get 0
          i32.const 518
          i32.store offset=4
          local.get 0
          i32.const 32549
          i32.store offset=8
          br 2 (;@1;)
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 0
        i32.const 523
        i32.store offset=4
        local.get 0
        i32.const 32510
        i32.store offset=8
        br 1 (;@1;)
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 528
      i32.store offset=4
      local.get 0
      i32.const 32471
      i32.store offset=8
    end
    local.get 0
    i32.const 43671
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 2113
  (func $fn_2113 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 1
      i32.const 21
      i32.const 4
      call $fn_261
      local.set 5
      local.get 1
      i32.load offset=4
      local.set 6
      local.get 1
      local.get 5
      i32.const 16
      i32.add
      i32.store offset=4
      local.get 1
      i32.const 1331
      local.get 5
      local.get 6
      i32.sub
      call $fn_262
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 5
      i32.const 4
      i32.add
      i32.const 0
      call $fn_524
      local.get 5
      i32.const 0
      i32.store8 offset=14
      local.get 5
      i32.const 0
      i32.store16 offset=12
      local.get 0
      local.get 5
      i32.store offset=12
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      call $fn_731
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 4
      i32.store8 offset=14
      local.get 0
      local.get 3
      i32.store8 offset=13
      local.get 0
      i32.const 1
      i32.store8 offset=12
    end)
  ;; Function 2114
  (func $fn_2114 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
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
      local.get 2
      i32.const -1
      i32.store offset=48
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=52 align=4
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 2
          i32.const 40
          i32.add
          i32.const 8
          i32.const 1
          call $fn_751
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          call $fn_269
          i32.store offset=48
          local.get 1
          local.get 2
          i32.const 52
          i32.add
          call $fn_518
          local.get 2
          i64.load offset=40 align=4
          i64.const 8386662862485547891
          i64.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=48
          i32.const 82
          i32.sub
          i32.const 29
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.const -64
      i32.sub
      i32.load
      i32.store offset=32
      local.get 2
      local.get 2
      i64.load offset=56 align=4
      i64.store offset=24
      local.get 2
      local.get 2
      v128.load offset=40 align=4
      v128.store offset=8 align=8
      local.get 1
      call $fn_269
      local.tee 3
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=44
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.const 0
        local.get 3
        i32.sub
        local.tee 0
        call $fn_906
        local.get 0
        local.get 1
        i32.load offset=48
        local.get 4
        call_indirect (type 6)
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 2
          i32.const 8
          i32.add
          call $fn_5809
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.load offset=24
            br_if 1 (;@3;)
            local.get 0
            i32.const 0
            i32.store
            br 2 (;@2;)
          end
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        i32.store offset=76
        local.get 2
        local.get 3
        i32.store offset=72
        local.get 2
        i32.const 72
        i32.add
        local.get 2
        i32.const 40
        i32.add
        call $via_picture_recorder_make_1746
        local.tee 4
        local.get 2
        i32.const 20
        i32.add
        call $via_picture_recorder_begin_recording_2043
        local.get 1
        call $fn_5798
        local.get 0
        local.get 4
        call $via_picture_recorder_finish_2522
        local.get 4
        call $via_picture_recorder_dispose_1117
        drop
      end
      local.get 3
      call $via_picture_serialize_1804
      call $free
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 2115
  ;; Public source: SkRecords::FillBounds::bounds(SkRecords::DrawArc const&) const | src/core/SkRecordDraw.cpp | match: exact
  ;; Direct call path from pencil_picture_recorder_finish
  (func $via_picture_recorder_finish_2115 (type 4) (param i32 i32 i32)
    (local i32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    v128.load offset=52 align=4
    v128.store align=8
    local.get 3
    f32.load
    local.tee 4
    local.get 3
    f32.load offset=8
    local.tee 5
    f32.gt
    if  ;; label = @1
      local.get 3
      local.get 4
      f32.store offset=8
      local.get 3
      local.get 5
      f32.store
    end
    local.get 3
    f32.load offset=4
    local.tee 4
    local.get 3
    f32.load offset=12
    local.tee 5
    f32.gt
    if  ;; label = @1
      local.get 3
      local.get 4
      f32.store offset=12
      local.get 3
      local.get 5
      f32.store offset=4
    end
    block  ;; label = @1
      local.get 2
      call $via_picture_recorder_finish_581
      if  ;; label = @2
        local.get 3
        local.get 2
        local.get 3
        local.get 3
        call $via_picture_recorder_finish_580
        v128.load align=4
        v128.store align=8
        local.get 1
        local.get 3
        call $via_picture_recorder_finish_698
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          v128.load align=4
          v128.store align=4
          br 2 (;@1;)
        end
        local.get 1
        i32.const 28
        i32.add
        local.get 3
        local.get 3
        call $fn_259
        drop
        local.get 3
        local.get 1
        call $fn_329
        i32.eqz
        if  ;; label = @3
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          br 2 (;@1;)
        end
        local.get 0
        local.get 3
        v128.load align=8
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2116
  ;; Public source: SkLineClipper::IntersectLine(SkPoint const*, SkRect const&, SkPoint*) | src/core/SkLineClipper.cpp | match: exact
  (func $fn_2116 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    f32.load offset=12
    local.tee 7
    local.get 0
    f32.load offset=4
    local.tee 6
    local.get 6
    local.get 7
    f32.lt
    local.tee 4
    select
    local.set 11
    local.get 7
    local.get 6
    local.get 6
    local.get 7
    f32.gt
    select
    local.set 13
    local.get 0
    f32.load offset=8
    local.tee 9
    local.get 0
    f32.load
    local.tee 12
    local.get 9
    local.get 12
    f32.gt
    select
    local.set 10
    local.get 1
    f32.load offset=12
    local.set 5
    local.get 1
    f32.load offset=8
    local.set 7
    local.get 1
    f32.load offset=4
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        f32.load
        local.tee 6
        local.get 9
        local.get 12
        local.get 9
        local.get 12
        f32.lt
        select
        local.tee 9
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 13
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 10
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 11
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 1
        local.get 0
        local.get 2
        i32.eq
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        v128.load align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 10
      local.get 9
      f32.sub
      local.set 12
      local.get 6
      local.get 10
      f32.ge
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 6
        local.get 10
        f32.gt
        br_if 1 (;@1;)
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.gt
        br_if 1 (;@1;)
      end
      local.get 7
      local.get 9
      f32.le
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.gt
        br_if 1 (;@1;)
        local.get 7
        local.get 9
        f32.lt
        br_if 1 (;@1;)
      end
      local.get 11
      local.get 13
      f32.sub
      local.set 10
      local.get 8
      local.get 11
      f32.ge
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 10
        f32.const 0x0p+0 (;=0;)
        f32.gt
        br_if 1 (;@1;)
        local.get 8
        local.get 11
        f32.gt
        br_if 1 (;@1;)
      end
      local.get 5
      local.get 13
      f32.le
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 10
        f32.const 0x0p+0 (;=0;)
        f32.gt
        br_if 1 (;@1;)
        local.get 5
        local.get 13
        f32.lt
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 0
      v128.load align=4
      v128.store
      local.get 8
      local.get 3
      i32.const 4
      i32.const 12
      local.get 4
      select
      i32.or
      local.tee 1
      f32.load
      f32.gt
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.const 8
        local.get 4
        select
        i32.or
        local.get 0
        local.get 8
        call $fn_5797
        f32.store
        local.get 1
        local.get 8
        f32.store
      end
      local.get 5
      local.get 3
      i32.const 12
      i32.const 4
      local.get 4
      select
      i32.or
      local.tee 1
      f32.load
      f32.lt
      if  ;; label = @2
        local.get 3
        i32.const 8
        i32.const 0
        local.get 4
        select
        i32.or
        local.get 0
        local.get 5
        call $fn_5797
        f32.store
        local.get 1
        local.get 5
        f32.store
      end
      i32.const 0
      local.set 1
      local.get 3
      f32.load offset=8
      local.tee 8
      local.get 3
      f32.load
      local.tee 5
      local.get 5
      local.get 8
      f32.lt
      local.tee 0
      select
      local.tee 11
      local.get 6
      f32.le
      local.get 5
      local.get 8
      local.get 0
      select
      local.get 7
      f32.ge
      i32.or
      if  ;; label = @2
        local.get 5
        local.get 7
        f32.gt
        br_if 1 (;@1;)
        local.get 5
        local.get 6
        f32.lt
        br_if 1 (;@1;)
        local.get 5
        local.get 8
        f32.ne
        br_if 1 (;@1;)
      end
      local.get 6
      local.get 3
      i32.const 0
      i32.const 8
      local.get 0
      select
      i32.or
      local.tee 1
      f32.load
      f32.gt
      if  ;; label = @2
        local.get 3
        local.get 6
        call $fn_5792
        local.set 5
        local.get 1
        local.get 6
        f32.store
        local.get 3
        i32.const 4
        i32.const 12
        local.get 0
        select
        i32.or
        local.get 5
        f32.store
      end
      local.get 7
      local.get 11
      f32.lt
      if  ;; label = @2
        local.get 3
        local.get 7
        call $fn_5792
        local.set 6
        local.get 3
        i32.const 8
        i32.const 0
        local.get 0
        select
        i32.or
        local.get 7
        f32.store
        local.get 3
        i32.const 12
        i32.const 4
        local.get 0
        select
        i32.or
        local.get 6
        f32.store
      end
      local.get 2
      local.get 3
      v128.load
      v128.store align=4
      i32.const 1
      local.set 1
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 2117
  ;; Public source: SkBinaryWriteBuffer::~SkBinaryWriteBuffer() | src/core/SkWriteBuffer.cpp | match: close
  ;; Initial table slot: 1222
  (func $fn_2117 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=64
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 0
    i32.const 915120
    i32.store
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.const 12
        i32.mul
        local.tee 2
        i32.add
        local.set 1
        local.get 2
        i32.const 12
        i32.sub
        local.tee 2
        i32.const 12
        i32.div_u
        local.set 3
        local.get 2
        i32.const 36
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 48
          i32.sub
          local.set 7
          local.get 1
          i32.const 36
          i32.sub
          local.set 8
          local.get 1
          i32.const 24
          i32.sub
          local.set 9
          local.get 1
          i32.const 12
          i32.sub
          local.set 10
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const -12
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const -12
            i32.mul
            local.tee 3
            i32.add
            local.tee 12
            local.get 3
            local.get 8
            i32.add
            local.tee 13
            local.get 3
            local.get 9
            i32.add
            local.tee 14
            local.get 3
            local.get 10
            i32.add
            local.tee 3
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
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 12
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.load offset=36
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=32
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
      i32.load offset=28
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
  ;; Function 2118
  ;; Direct callers in the API: pencil_path_make_oval
  (func $fn_2118 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 i64 i64 i64 v128)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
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
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 4
        local.get 4
        i32.const 112
        i32.add
        local.get 1
        local.get 2
        local.get 3
        call $fn_2701
        local.tee 1
        i64.load
        local.tee 6
        i64.store offset=104
        local.get 4
        local.get 1
        i64.load offset=8
        local.tee 7
        i64.store offset=96
        local.get 4
        local.get 1
        i64.load offset=16
        local.tee 8
        i64.store offset=88
        local.get 1
        v128.load offset=24 align=4
        local.set 9
        local.get 4
        i32.const 1
        i32.store8 offset=80
        local.get 4
        local.get 9
        v128.store offset=64 align=8
        local.get 1
        i32.load8_u offset=48
        local.set 1
        local.get 4
        local.get 4
        i32.load offset=80
        i32.store offset=24
        local.get 4
        i32.const 1
        i32.store8 offset=60
        local.get 4
        local.get 1
        i32.store offset=56
        local.get 4
        local.get 6
        i64.store offset=48
        local.get 4
        local.get 7
        i64.store offset=40
        local.get 4
        local.get 8
        i64.store offset=32
        local.get 4
        local.get 4
        v128.load offset=64 align=8
        v128.store offset=8 align=8
        local.get 4
        local.get 4
        i64.load offset=56 align=4
        i64.store
        local.get 0
        local.get 4
        i32.const 48
        i32.add
        local.get 4
        i32.const 40
        i32.add
        local.get 4
        i32.const 32
        i32.add
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        call $fn_2122
        local.get 2
        i32.const 2
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.tee 0
        local.get 2
        i32.atomic.store8 offset=88
        local.get 0
        local.get 2
        i32.store8 offset=92
        local.get 0
        i32.const 1
        i32.store8 offset=90
        local.get 0
        local.get 3
        i32.store8 offset=91
      end
      local.get 4
      i32.const 240
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2119
  ;; Public source: SkWriter32::writeSampling(SkSamplingOptions const&) | src/core/SkWriter32.cpp | match: close
  (func $fn_2119 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 1
    i32.load
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 7
      i32.const 4
      i32.add
      local.tee 5
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      local.get 5
      local.get 4
      i32.const 1
      i32.shr_u
      local.get 4
      i32.add
      local.tee 4
      local.get 4
      local.get 5
      i32.lt_u
      select
      i32.const 4096
      i32.add
      local.tee 4
      i32.store offset=8
      local.get 0
      i32.load offset=16
      local.tee 8
      i32.eq
      local.set 6
      local.get 4
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        i32.const 0
        i32.store
        local.get 4
        call $fn_588
        local.set 2
      end
      local.get 0
      i32.load
      local.set 4
      local.get 0
      local.get 2
      i32.store
      local.get 4
      if  ;; label = @2
        local.get 4
        call $free_if_nonzero_208
        local.get 0
        i32.load
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=4
      local.get 8
      i32.const 0
      i32.ne
      local.get 6
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=16
      local.get 4
      memory.copy
    end
    local.get 0
    local.get 5
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.tee 2
    local.get 7
    i32.add
    local.get 3
    i32.store
    local.get 1
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=4
      local.set 8
      block  ;; label = @2
        local.get 7
        i32.const 8
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.le_u
        br_if 0 (;@2;)
        i32.const 0
        local.set 4
        local.get 0
        i32.const 0
        i32.store offset=4
        local.get 0
        local.get 6
        local.get 3
        i32.const 1
        i32.shr_u
        local.get 3
        i32.add
        local.tee 3
        local.get 3
        local.get 6
        i32.lt_u
        select
        i32.const 4096
        i32.add
        local.tee 3
        i32.store offset=8
        local.get 2
        local.get 0
        i32.load offset=16
        local.tee 9
        i32.eq
        local.set 10
        local.get 0
        i32.load
        local.set 2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          local.get 2
          local.get 3
          call $fn_588
          local.set 4
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 4
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free_if_nonzero_208
          local.get 0
          i32.load
          local.set 4
        end
        local.get 0
        local.get 4
        i32.store offset=4
        local.get 9
        i32.const 0
        i32.ne
        local.get 10
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 0
          i32.load offset=16
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 0
      local.get 6
      i32.store offset=12
      local.get 2
      local.get 5
      i32.add
      local.get 8
      i32.store
      local.get 7
      i32.const 12
      i32.add
      local.set 5
      local.get 0
      i32.load offset=8
      local.set 3
      local.get 1
      i32.load8_u offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        f32.load offset=8
        local.set 11
        block  ;; label = @3
          local.get 3
          local.get 5
          i32.ge_u
          br_if 0 (;@3;)
          i32.const 0
          local.set 4
          local.get 0
          i32.const 0
          i32.store offset=4
          local.get 0
          local.get 5
          local.get 3
          i32.const 1
          i32.shr_u
          local.get 3
          i32.add
          local.tee 3
          local.get 3
          local.get 5
          i32.lt_u
          select
          i32.const 4096
          i32.add
          local.tee 3
          i32.store offset=8
          local.get 2
          local.get 0
          i32.load offset=16
          local.tee 8
          i32.eq
          local.set 9
          local.get 0
          i32.load
          local.set 2
          local.get 3
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            local.get 2
            local.get 3
            call $fn_588
            local.set 4
            local.get 0
            i32.load
            local.set 2
          end
          local.get 0
          local.get 4
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            call $free_if_nonzero_208
            local.get 0
            i32.load
            local.set 4
          end
          local.get 0
          local.get 4
          i32.store offset=4
          local.get 8
          i32.const 0
          i32.ne
          local.get 9
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=12
          local.tee 2
          if  ;; label = @4
            local.get 4
            local.get 0
            i32.load offset=16
            local.get 2
            memory.copy
          end
          local.get 0
          i32.load offset=4
          local.set 2
        end
        local.get 0
        local.get 5
        i32.store offset=12
        local.get 2
        local.get 6
        i32.add
        local.get 11
        f32.store
        local.get 1
        f32.load offset=12
        local.set 11
        block  ;; label = @3
          local.get 7
          i32.const 16
          i32.add
          local.tee 4
          local.get 0
          i32.load offset=8
          local.tee 3
          i32.le_u
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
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
          local.get 2
          local.get 0
          i32.load offset=16
          local.tee 7
          i32.eq
          local.set 6
          local.get 0
          i32.load
          local.set 2
          local.get 3
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            local.get 2
            local.get 3
            call $fn_588
            local.set 1
            local.get 0
            i32.load
            local.set 2
          end
          local.get 0
          local.get 1
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            call $free_if_nonzero_208
            local.get 0
            i32.load
            local.set 1
          end
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 7
          i32.const 0
          i32.ne
          local.get 6
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=12
          local.tee 2
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.load offset=16
            local.get 2
            memory.copy
          end
          local.get 0
          i32.load offset=4
          local.set 2
        end
        local.get 0
        local.get 4
        i32.store offset=12
        local.get 2
        local.get 5
        i32.add
        local.get 11
        f32.store
        return
      end
      local.get 1
      i32.load offset=16
      local.set 8
      block  ;; label = @2
        local.get 3
        local.get 5
        i32.ge_u
        br_if 0 (;@2;)
        i32.const 0
        local.set 4
        local.get 0
        i32.const 0
        i32.store offset=4
        local.get 0
        local.get 5
        local.get 3
        i32.const 1
        i32.shr_u
        local.get 3
        i32.add
        local.tee 3
        local.get 3
        local.get 5
        i32.lt_u
        select
        i32.const 4096
        i32.add
        local.tee 3
        i32.store offset=8
        local.get 2
        local.get 0
        i32.load offset=16
        local.tee 9
        i32.eq
        local.set 10
        local.get 0
        i32.load
        local.set 2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          local.get 2
          local.get 3
          call $fn_588
          local.set 4
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 4
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free_if_nonzero_208
          local.get 0
          i32.load
          local.set 4
        end
        local.get 0
        local.get 4
        i32.store offset=4
        local.get 9
        i32.const 0
        i32.ne
        local.get 10
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 0
          i32.load offset=16
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 0
      local.get 5
      i32.store offset=12
      local.get 2
      local.get 6
      i32.add
      local.get 8
      i32.store
      local.get 1
      i32.load offset=20
      local.set 6
      block  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        local.tee 4
        local.get 0
        i32.load offset=8
        local.tee 3
        i32.le_u
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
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
        local.get 2
        local.get 0
        i32.load offset=16
        local.tee 7
        i32.eq
        local.set 8
        local.get 0
        i32.load
        local.set 2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          local.get 2
          local.get 3
          call $fn_588
          local.set 1
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 1
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free_if_nonzero_208
          local.get 0
          i32.load
          local.set 1
        end
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 7
        i32.const 0
        i32.ne
        local.get 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=16
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 0
      local.get 4
      i32.store offset=12
      local.get 2
      local.get 5
      i32.add
      local.get 6
      i32.store
    end)
  ;; Function 2120
  ;; Direct callers in the API: pencil_image_make_shader, pencil_image_make_shader_cubic
  (func $fn_2120 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 6
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 6
    i32.const 12
    i32.add
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_2659
    block  ;; label = @1
      local.get 6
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
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2121
  (func $fn_2121 (type 0) (param i32)
    (local i32)
    call $fn_2665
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
  ;; Function 2122
  (func $fn_2122 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f32 f32 f32 f32 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 9
          i32.const 2
          i32.shl
          local.tee 13
          local.get 1
          i32.load offset=4
          local.tee 10
          i32.const 3
          i32.shl
          local.tee 11
          i32.const 96
          i32.add
          local.tee 14
          i32.add
          local.tee 7
          local.get 2
          i32.load offset=4
          local.tee 12
          i32.add
          local.tee 15
          local.get 7
          i32.lt_u
          br_if 0 (;@3;)
          local.get 10
          i32.const 536870911
          i32.gt_u
          br_if 0 (;@3;)
          local.get 11
          i32.const -97
          i32.gt_u
          br_if 0 (;@3;)
          local.get 9
          i32.const 1073741823
          i32.gt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 14
          i32.lt_u
          br_if 0 (;@3;)
          local.get 15
          call $allocate_or_abort_207
          local.tee 6
          i32.const 1
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.tee 7
          i32.const 0
          i32.store offset=8
          local.get 7
          i32.const 0
          i32.store8 offset=4
          local.get 7
          i32.const 1
          i32.store
          local.get 7
          i64.const 17179869184
          i64.store offset=24 align=4
          local.get 7
          local.get 7
          i32.const 12
          i32.add
          i32.store offset=20
          local.get 6
          i64.const 0
          i64.store offset=68 align=4
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=52 align=4
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=36 align=4
          i32.const 908552
          i64.const 1
          i64.atomic.rmw.add
          local.tee 16
          i64.const 4611686018427387904
          i64.ge_u
          br_if 1 (;@2;)
          local.get 6
          i32.const 0
          i32.store8 offset=92
          local.get 6
          i32.const 0
          i32.store16 offset=90
          local.get 6
          i32.const 4
          i32.store8 offset=88
          local.get 6
          local.get 16
          i64.store offset=80
          local.get 12
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 12
          i32.store offset=56
          local.get 6
          local.get 9
          i32.store offset=48
          local.get 6
          local.get 10
          i32.store offset=40
          local.get 6
          local.get 6
          i32.const 96
          i32.add
          local.tee 7
          i32.store offset=36
          local.get 6
          local.get 7
          local.get 11
          i32.add
          local.tee 7
          i32.store offset=44
          local.get 6
          local.get 7
          local.get 13
          i32.add
          i32.store offset=52
        end
        local.get 1
        i64.load align=4
        local.tee 16
        i64.const 32
        i64.shr_u
        local.tee 17
        i32.wrap_i64
        local.set 1
        local.get 17
        local.get 6
        i64.load offset=36 align=4
        local.tee 18
        i64.const 32
        i64.shr_u
        i64.ne
        if  ;; label = @3
          call $fn_1808
        end
        block  ;; label = @3
          local.get 1
          i32.const 3
          i32.shl
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 18
          i32.wrap_i64
          local.get 16
          i32.wrap_i64
          local.get 1
          memory.copy
        end
        local.get 3
        i64.load align=4
        local.tee 16
        i64.const 32
        i64.shr_u
        local.tee 17
        i32.wrap_i64
        local.set 1
        local.get 17
        local.get 6
        i64.load offset=44 align=4
        local.tee 18
        i64.const 32
        i64.shr_u
        i64.ne
        if  ;; label = @3
          call $fn_1808
        end
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.shl
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 18
          i32.wrap_i64
          local.get 16
          i32.wrap_i64
          local.get 1
          memory.copy
        end
        local.get 2
        i64.load align=4
        local.tee 16
        i64.const 32
        i64.shr_u
        local.tee 17
        local.get 6
        i64.load offset=52 align=4
        local.tee 18
        i64.const 32
        i64.shr_u
        i64.ne
        if  ;; label = @3
          call $fn_1808
        end
        block  ;; label = @3
          local.get 16
          i64.const 4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 17
          i32.wrap_i64
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 18
          i32.wrap_i64
          local.get 16
          i32.wrap_i64
          local.get 1
          memory.copy
        end
        local.get 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load offset=40
              i32.eqz
              if  ;; label = @6
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=60 align=4
                local.get 6
                i32.const 0
                i32.store8 offset=89
                br 1 (;@5;)
              end
              local.get 4
              i32.load8_u offset=16
              local.get 4
              f32.load offset=12
              local.set 19
              local.get 4
              f32.load offset=8
              local.set 20
              local.get 4
              f32.load offset=4
              local.set 21
              local.get 4
              f32.load
              local.set 22
              local.get 6
              block (result i32)  ;; label = @6
                local.get 5
                i32.load8_u offset=4
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 5
                  i32.load
                  br 1 (;@6;)
                end
                local.get 8
                local.get 6
                i64.load offset=52 align=4
                local.tee 16
                i64.store offset=48 align=4
                local.get 8
                local.get 16
                i64.store offset=16
                i32.const 0
                local.set 0
                block  ;; label = @7
                  local.get 8
                  i32.load offset=20
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.load offset=16
                  local.tee 3
                  local.set 2
                  local.get 1
                  i32.const 4
                  i32.ge_u
                  if  ;; label = @8
                    local.get 3
                    local.get 1
                    i32.const -4
                    i32.and
                    local.tee 4
                    i32.add
                    local.set 2
                    loop  ;; label = @9
                      local.get 23
                      local.get 0
                      local.get 3
                      i32.add
                      v128.load32_zero align=1
                      i16x8.extend_low_i8x16_u
                      i32x4.extend_low_i16x8_u
                      local.tee 24
                      i32x4.extract_lane 3
                      i32.const 126496
                      i32.add
                      local.get 24
                      i32x4.extract_lane 2
                      i32.const 126496
                      i32.add
                      local.get 24
                      i32x4.extract_lane 1
                      i32.const 126496
                      i32.add
                      local.get 24
                      i32x4.extract_lane 0
                      i32.const 126496
                      i32.add
                      v128.load8_splat
                      v128.load8_lane 1
                      v128.load8_lane 2
                      v128.load8_lane 3
                      i16x8.extend_low_i8x16_u
                      i32x4.extend_low_i16x8_u
                      v128.or
                      local.set 23
                      local.get 0
                      i32.const 4
                      i32.add
                      local.tee 0
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 23
                    local.get 23
                    local.get 24
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                    v128.or
                    local.tee 23
                    local.get 23
                    local.get 23
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    v128.or
                    i32x4.extract_lane 0
                    local.set 0
                    local.get 1
                    local.get 4
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 3
                  i32.add
                  local.set 1
                  loop  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.load8_u
                    i32.const 126496
                    i32.add
                    i32.load8_u
                    i32.or
                    local.set 0
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.const 255
                i32.and
              end
              i32.store8 offset=89
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 6
                local.get 19
                local.get 21
                local.get 19
                local.get 21
                f32.gt
                select
                f32.store offset=72
                local.get 6
                local.get 20
                local.get 22
                local.get 20
                local.get 22
                f32.gt
                select
                f32.store offset=68
                local.get 6
                local.get 19
                local.get 21
                local.get 19
                local.get 21
                f32.lt
                select
                f32.store offset=64
                local.get 6
                local.get 20
                local.get 22
                local.get 20
                local.get 22
                f32.lt
                select
                f32.store offset=60
                br 1 (;@5;)
              end
              local.get 6
              i32.load offset=40
              local.set 4
              local.get 6
              i32.load offset=36
              local.set 0
              block  ;; label = @6
                local.get 6
                i32.load offset=56
                local.tee 1
                i32.const 2
                i32.lt_u
                br_if 0 (;@6;)
                local.get 6
                i32.load offset=52
                local.get 1
                i32.add
                i32.const 1
                i32.sub
                i32.load8_u
                br_if 0 (;@6;)
                local.get 4
                i32.eqz
                br_if 5 (;@1;)
                local.get 0
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                local.tee 1
                i32.const 8
                i32.sub
                f32.load
                local.tee 19
                local.get 19
                f32.sub
                local.get 1
                i32.const 4
                i32.sub
                f32.load
                f32.mul
                local.tee 19
                local.get 19
                f32.ne
                br_if 2 (;@4;)
                local.get 4
                i32.const 1
                i32.sub
                local.set 4
              end
              local.get 8
              local.get 4
              i32.store offset=60
              local.get 8
              local.get 0
              i32.store offset=56
              local.get 8
              local.get 8
              i64.load offset=56 align=4
              i64.store offset=8
              local.get 8
              i32.const 28
              i32.add
              local.get 8
              i32.const 8
              i32.add
              call $fn_458
              local.get 8
              i32.load8_u offset=44
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              local.get 8
              v128.load offset=28 align=4
              v128.store offset=60 align=4
            end
            local.get 6
            i32.const 1
            i32.atomic.rmw.add
            drop
            local.get 6
            br 1 (;@3;)
          end
          i32.const 0
        end
        i32.store
        local.get 6
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.const 4
          i32.add
          call $fn_962
          local.get 6
          call $free
        end
        local.get 8
        i32.const -64
        i32.sub
        global.set 0
        return
      end
      call $fn_3586
    end
    unreachable)
  ;; Function 2123
  ;; Public source: SkScan::FillPath(SkPathRaw const&, SkRegion const&, SkBlitter*) | src/core/SkScan_Path.cpp | match: close
  (func $fn_2123 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 i64 i64 f32 f32 f32 f32)
    global.get 0
    i32.const 768
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=16
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 3
      i32.const 96
      i32.add
      local.tee 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 4
      i32.const -1
      i32.store offset=16
      local.get 4
      local.set 19
      local.get 3
      v128.const i32x4 0xffffc001 0xffffc001 0x00003fff 0x00003fff
      v128.store offset=208
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 4
            i64.extend_i32_s
            local.get 1
            i32.load
            local.tee 7
            i64.extend_i32_s
            i64.sub
            local.tee 27
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.tee 6
            i64.extend_i32_s
            local.get 1
            i32.load offset=4
            local.tee 5
            i64.extend_i32_s
            i64.sub
            local.tee 28
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 27
            local.get 28
            i64.or
            i64.const 2147483647
            i64.gt_u
            br_if 0 (;@4;)
            local.get 6
            i32.const 16383
            i32.gt_s
            br_if 0 (;@4;)
            local.get 4
            i32.const 16383
            i32.gt_s
            br_if 0 (;@4;)
            local.get 7
            i32.const -16383
            i32.lt_s
            br_if 0 (;@4;)
            local.get 5
            i32.const -16383
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            i32.const 12
            i32.add
            local.set 17
            local.get 1
            i32.const 4
            i32.add
            local.set 11
            local.get 1
            i32.const 8
            i32.add
            local.set 15
            local.get 1
            i32.const 16
            i32.add
            br 1 (;@3;)
          end
          local.get 19
          local.get 1
          local.get 3
          i32.const 208
          i32.add
          i32.const 1
          call $fn_2059
          local.get 3
          i32.load offset=112
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
          local.get 3
          i32.const 108
          i32.add
          local.set 17
          local.get 3
          i32.const 100
          i32.add
          local.set 11
          local.get 3
          i32.const 104
          i32.add
          local.set 15
          local.get 19
          local.set 1
          local.get 3
          i32.const 112
          i32.add
        end
        local.set 4
        local.get 3
        local.get 0
        v128.load offset=24 align=4
        v128.store offset=80 align=8
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 3
            f32.load offset=80
            local.tee 29
            local.get 3
            f32.load offset=88
            local.tee 30
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            f32.load offset=84
            local.tee 31
            local.get 3
            f32.load offset=92
            local.tee 32
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 30
            f32.const 0x1p+29 (;=5.36871e+08;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 29
            f32.const -0x1p+29 (;=-5.36871e+08;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 31
            f32.const -0x1p+29 (;=-5.36871e+08;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.get 32
            f32.const 0x1p+29 (;=5.36871e+08;)
            f32.le
            br_if 1 (;@3;)
            drop
          end
          local.get 3
          v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
          v128.store offset=208
          local.get 3
          i32.const 80
          i32.add
          local.get 3
          i32.const 208
          i32.add
          call $fn_329
          if  ;; label = @4
            local.get 3
            f32.load offset=92
            local.set 32
            local.get 3
            f32.load offset=88
            local.set 30
            local.get 3
            f32.load offset=84
            local.set 31
            local.get 3
            f32.load offset=80
            local.set 29
            i32.const 1
            br 1 (;@3;)
          end
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=80 align=8
          f32.const 0x0p+0 (;=0;)
          local.set 32
          f32.const 0x0p+0 (;=0;)
          local.set 30
          f32.const 0x0p+0 (;=0;)
          local.set 31
          f32.const 0x0p+0 (;=0;)
          local.set 29
          i32.const 1
        end
        local.set 7
        local.get 3
        local.get 29
        f64.promote_f32
        f64.const -0x1.0cp-1 (;=-0.523438;)
        f64.add
        f64.ceil
        local.tee 26
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 26
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 26
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 26
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        local.tee 6
        i32.store offset=64
        local.get 3
        local.get 30
        f64.promote_f32
        f64.const 0x1.0cp-1 (;=0.523438;)
        f64.add
        f64.floor
        local.tee 26
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 26
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 26
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 26
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        local.tee 5
        i32.store offset=72
        local.get 3
        local.get 31
        f64.promote_f32
        f64.const -0x1.0cp-1 (;=-0.523438;)
        f64.add
        f64.ceil
        local.tee 26
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 26
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 26
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 26
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        local.tee 8
        i32.store offset=68
        local.get 3
        local.get 32
        f64.promote_f32
        f64.const 0x1.0cp-1 (;=0.523438;)
        f64.add
        f64.floor
        local.tee 26
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 26
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 26
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 26
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        local.tee 12
        i32.store offset=76
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i64.extend_i32_s
            local.get 6
            i64.extend_i32_s
            i64.sub
            local.tee 27
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 12
            i64.extend_i32_s
            local.get 8
            i64.extend_i32_s
            i64.sub
            local.tee 28
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 27
            local.get 28
            i64.or
            i64.const 2147483648
            i64.lt_u
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=40
          i32.const 2
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          local.get 1
          call $fn_3609
          br 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=40
        local.set 6
        local.get 3
        i32.const 913628
        i32.store offset=4
        local.get 3
        i64.const 0
        i64.store offset=8 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=20 align=4
        local.get 3
        i64.const 0
        i64.store offset=40 align=4
        local.get 3
        local.get 1
        i32.store offset=60
        local.get 3
        i32.const 0
        i32.store offset=56
        local.get 3
        i32.const 913688
        i32.store offset=36
        local.get 3
        i32.const 36
        i32.add
        local.set 20
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 2
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=208 align=8
              local.get 3
              i32.const 208
              i32.add
              local.get 1
              local.get 3
              i32.const -64
              i32.sub
              call $fn_248
              i32.eqz
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              i32.load
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=60
                local.set 4
                block  ;; label = @7
                  local.get 7
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load
                  local.set 7
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=72
                    local.tee 6
                    i64.extend_i32_s
                    local.get 3
                    i32.load offset=64
                    local.tee 5
                    i64.extend_i32_s
                    i64.sub
                    local.tee 27
                    i64.const 0
                    i64.le_s
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=76
                    local.tee 8
                    i64.extend_i32_s
                    local.get 3
                    i32.load offset=68
                    local.tee 12
                    i64.extend_i32_s
                    i64.sub
                    local.tee 28
                    i64.const 0
                    i64.le_s
                    br_if 0 (;@8;)
                    local.get 27
                    local.get 28
                    i64.or
                    i64.const 2147483647
                    i64.gt_u
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 4
                    i32.load offset=12
                    local.tee 8
                    i32.gt_s
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=8
                    local.tee 10
                    local.get 6
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 12
                    local.get 4
                    i32.load offset=4
                    local.tee 9
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 7
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 10
                    i64.extend_i32_s
                    local.get 7
                    i64.extend_i32_s
                    i64.sub
                    local.tee 27
                    i64.const 0
                    i64.le_s
                    br_if 0 (;@8;)
                    local.get 8
                    i64.extend_i32_s
                    local.get 9
                    i64.extend_i32_s
                    i64.sub
                    local.tee 28
                    i64.const 0
                    i64.le_s
                    br_if 0 (;@8;)
                    local.get 27
                    local.get 28
                    i64.or
                    i64.const 2147483647
                    i64.gt_u
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 0
                    i32.store offset=60
                    local.get 3
                    local.get 2
                    i32.store offset=56
                    br 5 (;@3;)
                  end
                  local.get 5
                  local.get 7
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=8
                  local.get 6
                  i32.ge_s
                  br_if 2 (;@5;)
                end
                local.get 3
                local.get 2
                i32.store offset=16
                local.get 3
                local.get 4
                v128.load align=4
                v128.store offset=20 align=4
                local.get 3
                local.get 3
                i32.const 4
                i32.add
                local.tee 2
                i32.store offset=56
                br 3 (;@3;)
              end
              local.get 3
              local.get 1
              i32.store offset=52
              local.get 3
              local.get 2
              i32.store offset=48
              local.get 20
              local.set 2
            end
            local.get 3
            local.get 2
            i32.store offset=56
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=56
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=68
          local.set 10
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=40
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 1
            i32.load
            local.tee 4
            i32.store offset=208
            local.get 3
            local.get 15
            i32.load
            local.tee 7
            i32.store offset=216
            local.get 3
            local.get 11
            i32.load
            local.tee 6
            i32.store offset=212
            local.get 3
            local.get 10
            i32.store offset=220
            local.get 7
            i64.extend_i32_s
            local.get 4
            i64.extend_i32_s
            i64.sub
            local.tee 27
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 10
            i64.extend_i32_s
            local.get 6
            i64.extend_i32_s
            i64.sub
            local.tee 28
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 27
            local.get 28
            i64.or
            i64.const 2147483647
            i64.gt_u
            br_if 0 (;@4;)
            local.get 2
            local.get 3
            i32.const 208
            i32.add
            local.get 1
            call $fn_2671
            local.get 3
            i32.load offset=68
            local.set 10
          end
          local.get 3
          i32.load offset=76
          local.set 7
          local.get 3
          i32.load offset=60
          local.set 12
          local.get 3
          i32.const 914416
          i32.store offset=208
          local.get 3
          i32.const 0
          i32.store offset=212
          local.get 3
          i32.const 216
          i32.add
          local.tee 4
          i32.const 0
          i32.store offset=12
          local.get 4
          i64.const 0
          i64.store offset=4 align=4
          local.get 4
          i32.const 4
          i32.store
          local.get 4
          local.get 3
          i32.const 744
          i32.add
          local.get 3
          i32.const 232
          i32.add
          i32.const 512
          i32.const 512
          call $fn_375
          local.get 3
          i32.const 913964
          i32.store offset=208
          local.get 3
          i32.const 1
          i32.store8 offset=760
          block  ;; label = @4
            local.get 3
            i32.const 208
            i32.add
            local.get 0
            local.get 1
            i32.const 0
            local.get 12
            select
            call $fn_5855
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=40
              i32.const 2
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 15
              i32.load
              local.tee 6
              i64.extend_i32_s
              local.get 1
              i32.load
              local.tee 4
              i64.extend_i32_s
              i64.sub
              local.tee 27
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 17
              i32.load
              local.tee 5
              local.get 7
              local.get 5
              local.get 7
              i32.lt_s
              select
              local.tee 5
              i64.extend_i32_s
              local.get 11
              i32.load
              local.tee 7
              local.get 10
              local.get 7
              local.get 10
              i32.gt_s
              select
              local.tee 7
              i64.extend_i32_s
              i64.sub
              local.tee 28
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 27
              local.get 28
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 1 (;@4;)
              local.get 2
              local.get 4
              local.get 7
              local.get 6
              local.get 4
              i32.sub
              local.get 5
              local.get 7
              i32.sub
              local.get 2
              i32.load
              i32.load offset=20
              call_indirect (type 9)
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=212
            local.set 5
            local.get 3
            i32.const 913924
            i32.store offset=176
            local.get 3
            i32.const 913924
            i32.store offset=144
            block  ;; label = @5
              local.get 4
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              i32.const 1
              local.set 6
              i32.const 64
              local.get 4
              i32.const 2
              i32.sub
              i32.clz
              i32.const 1
              i32.shl
              i32.sub
              local.get 5
              local.get 4
              i32.const 1138
              call $fn_3592
              local.get 4
              i32.const 1
              i32.sub
              local.tee 8
              i32.const 1
              i32.and
              local.get 4
              i32.const 2
              i32.ne
              if  ;; label = @6
                local.get 8
                i32.const -2
                i32.and
                local.set 16
                i32.const 0
                local.set 9
                loop  ;; label = @7
                  local.get 5
                  local.get 6
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.const 4
                  i32.sub
                  local.tee 14
                  i32.load
                  local.get 8
                  i32.load
                  local.tee 18
                  i32.store offset=4
                  local.get 18
                  local.get 14
                  i32.load
                  i32.store offset=8
                  local.get 8
                  i32.load
                  local.get 8
                  i32.load offset=4
                  local.tee 14
                  i32.store offset=4
                  local.get 14
                  local.get 8
                  i32.load
                  i32.store offset=8
                  local.get 6
                  i32.const 2
                  i32.add
                  local.set 6
                  local.get 9
                  i32.const 2
                  i32.add
                  local.tee 9
                  local.get 16
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              local.tee 6
              i32.const 4
              i32.sub
              local.tee 8
              i32.load
              local.get 6
              i32.load
              local.tee 6
              i32.store offset=4
              local.get 6
              local.get 8
              i32.load
              i32.store offset=8
            end
            local.get 5
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            i32.load
            local.set 6
            local.get 5
            i32.load
            local.set 5
            local.get 3
            i32.const -2147483647
            i32.store offset=196
            local.get 3
            local.get 5
            i32.store offset=180
            local.get 3
            i64.const -9223372032559808512
            i64.store offset=184 align=4
            local.get 5
            local.get 3
            i32.const 176
            i32.add
            i32.store offset=8
            local.get 3
            i32.const 2147483647
            i32.store offset=164
            local.get 3
            i32.const 0
            i32.store offset=148
            local.get 3
            local.get 6
            i32.store offset=152
            local.get 6
            local.get 3
            i32.const 144
            i32.add
            i32.store offset=4
            local.get 11
            i32.load
            local.set 6
            local.get 17
            i32.load
            local.set 5
            local.get 3
            i32.const 914456
            i32.store offset=116
            local.get 3
            i64.const 0
            i64.store offset=120 align=4
            local.get 7
            local.get 5
            local.get 5
            local.get 7
            i32.gt_s
            select
            local.get 7
            local.get 12
            select
            local.set 18
            local.get 10
            local.get 6
            local.get 6
            local.get 10
            i32.lt_s
            select
            local.get 10
            local.get 12
            select
            local.set 9
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load8_u offset=40
                  local.tee 7
                  i32.const 2
                  i32.and
                  local.tee 21
                  if  ;; label = @8
                    local.get 3
                    local.get 2
                    i32.store offset=128
                    local.get 3
                    local.get 1
                    i32.load
                    i32.store offset=132
                    local.get 3
                    local.get 15
                    i32.load
                    local.tee 22
                    i32.store offset=136
                    i32.const 1139
                    local.set 10
                    local.get 3
                    i32.const 116
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const 2
                  i32.ge_s
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=44
                    i32.const 3
                    i32.lt_u
                    br_if 2 (;@6;)
                  end
                  local.get 15
                  i32.load
                  local.set 22
                  i32.const 0
                  local.set 10
                  local.get 2
                end
                local.set 13
                i32.const 1
                i32.const -1
                local.get 7
                i32.const 1
                i32.and
                select
                local.set 14
                i32.const -2147483647
                local.set 12
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=180
                  local.set 7
                  local.get 21
                  if  ;; label = @8
                    local.get 13
                    local.get 9
                    i32.const 1
                    local.get 10
                    call_indirect (type 4)
                  end
                  i32.const 0
                  local.set 16
                  i32.const 0
                  local.set 11
                  local.get 9
                  local.get 7
                  i32.load offset=20
                  i32.ge_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 11
                      local.get 7
                      local.tee 5
                      i32.load offset=12
                      i32.const 32768
                      i32.add
                      i32.const 16
                      i32.shr_s
                      local.tee 4
                      local.get 14
                      local.get 16
                      i32.and
                      select
                      local.set 11
                      block  ;; label = @10
                        local.get 16
                        local.get 5
                        i32.load8_s offset=29
                        i32.add
                        local.tee 16
                        local.get 14
                        i32.and
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 11
                        i32.sub
                        local.tee 4
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 13
                        local.get 11
                        local.get 9
                        local.get 4
                        local.get 13
                        i32.load
                        i32.load offset=8
                        call_indirect (type 6)
                      end
                      local.get 5
                      i32.load offset=4
                      local.set 7
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 9
                            local.get 5
                            i32.load offset=24
                            i32.eq
                            if  ;; label = @13
                              local.get 7
                              local.set 4
                              local.get 5
                              i32.load8_u offset=30
                              if  ;; label = @14
                                local.get 5
                                local.get 5
                                i32.load
                                i32.load offset=8
                                call_indirect (type 1)
                                br_if 2 (;@12;)
                                local.get 5
                                i32.load offset=4
                                local.set 4
                              end
                              local.get 5
                              i32.load offset=8
                              local.tee 6
                              local.get 4
                              i32.store offset=4
                              local.get 4
                              local.get 6
                              i32.store offset=8
                              br 3 (;@10;)
                            end
                            local.get 5
                            local.get 5
                            i32.load offset=16
                            local.get 5
                            i32.load offset=12
                            i32.add
                            local.tee 4
                            i32.store offset=12
                            br 1 (;@11;)
                          end
                          local.get 5
                          i32.load offset=12
                          local.set 4
                        end
                        local.get 4
                        local.get 12
                        i32.ge_s
                        if  ;; label = @11
                          local.get 4
                          local.set 12
                          br 1 (;@10;)
                        end
                        local.get 5
                        i32.load offset=8
                        local.tee 23
                        local.set 6
                        loop  ;; label = @11
                          local.get 6
                          local.tee 8
                          i32.load offset=8
                          local.tee 6
                          if  ;; label = @12
                            local.get 8
                            i32.load offset=12
                            local.get 4
                            i32.gt_s
                            br_if 1 (;@11;)
                          end
                        end
                        local.get 8
                        i32.load offset=4
                        local.get 5
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 23
                        local.get 5
                        i32.load offset=4
                        local.tee 4
                        i32.store offset=4
                        local.get 4
                        local.get 23
                        i32.store offset=8
                        local.get 5
                        local.get 8
                        i32.store offset=8
                        local.get 5
                        local.get 8
                        i32.load offset=4
                        local.tee 4
                        i32.store offset=4
                        local.get 4
                        local.get 5
                        i32.store offset=8
                        local.get 8
                        local.get 5
                        i32.store offset=4
                      end
                      local.get 7
                      i32.load offset=20
                      local.get 9
                      i32.le_s
                      br_if 0 (;@9;)
                    end
                  end
                  block  ;; label = @8
                    local.get 14
                    local.get 16
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 22
                    local.get 11
                    i32.sub
                    local.tee 4
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 13
                    local.get 11
                    local.get 9
                    local.get 4
                    local.get 13
                    i32.load
                    i32.load offset=8
                    call_indirect (type 6)
                  end
                  local.get 21
                  if  ;; label = @8
                    local.get 13
                    local.get 9
                    i32.const 0
                    local.get 10
                    call_indirect (type 4)
                  end
                  local.get 9
                  i32.const 1
                  i32.add
                  local.tee 9
                  local.get 18
                  i32.ge_s
                  br_if 2 (;@5;)
                  block  ;; label = @8
                    local.get 7
                    i32.load offset=20
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load offset=12
                    local.tee 5
                    local.get 7
                    i32.load offset=8
                    local.tee 6
                    i32.load offset=12
                    i32.ge_s
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 6
                      local.tee 4
                      i32.load offset=8
                      local.tee 6
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=12
                        local.get 5
                        i32.gt_s
                        br_if 1 (;@9;)
                      end
                    end
                    loop  ;; label = @9
                      local.get 7
                      local.tee 6
                      i32.load offset=4
                      local.set 7
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 4
                          local.tee 5
                          i32.load offset=4
                          local.tee 4
                          local.get 6
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 4
                          i32.load offset=12
                          local.get 6
                          i32.load offset=12
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                        local.get 6
                        i32.load offset=8
                        local.tee 4
                        local.get 7
                        i32.store offset=4
                        local.get 7
                        local.get 4
                        i32.store offset=8
                        local.get 6
                        local.get 5
                        i32.store offset=8
                        local.get 6
                        local.get 5
                        i32.load offset=4
                        local.tee 4
                        i32.store offset=4
                        local.get 4
                        local.get 6
                        i32.store offset=8
                        local.get 5
                        local.get 6
                        i32.store offset=4
                      end
                      local.get 6
                      local.set 4
                      local.get 7
                      i32.load offset=20
                      local.get 9
                      i32.eq
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.load offset=188
                  local.set 12
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 3
              i32.load offset=180
              local.get 2
              local.get 9
              local.get 18
              call $fn_5840
            end
            local.get 3
            i32.const 116
            i32.add
            call $fn_410
            drop
          end
          local.get 3
          i32.const 914416
          i32.store offset=208
          call $fn_280
          drop
          call $fn_264
          drop
          local.get 0
          i32.load8_u offset=40
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          i32.load
          local.tee 0
          i32.store offset=208
          local.get 3
          local.get 15
          i32.load
          local.tee 4
          i32.store offset=216
          local.get 3
          local.get 3
          i32.load offset=76
          local.tee 7
          i32.store offset=212
          local.get 3
          local.get 17
          i32.load
          local.tee 6
          i32.store offset=220
          local.get 4
          i64.extend_i32_s
          local.get 0
          i64.extend_i32_s
          i64.sub
          local.tee 27
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 6
          i64.extend_i32_s
          local.get 7
          i64.extend_i32_s
          i64.sub
          local.tee 28
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 27
          local.get 28
          i64.or
          i64.const 2147483647
          i64.gt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.const 208
          i32.add
          local.get 1
          call $fn_2671
        end
        local.get 20
        call $fn_410
        drop
        local.get 3
        i32.const 4
        i32.add
        call $fn_410
        drop
      end
      local.get 19
      call $via_picture_recorder_finish_368
    end
    local.get 3
    i32.const 768
    i32.add
    global.set 0)
  ;; Function 2124
  ;; Public source: SkString::SkString(unsigned long) | src/core/SkString.cpp | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_2124 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1853300
      i32.store
      local.get 0
      return
    end
    block  ;; label = @1
      local.get 1
      i32.const -10
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 12
      i32.add
      local.tee 2
      local.get 1
      i32.const 9
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const -4
      i32.and
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store8 offset=8
      local.get 2
      i32.const 1
      i32.store offset=4
      local.get 2
      local.get 1
      i32.store
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      i32.load
      local.set 1
      local.get 0
      local.get 2
      i32.store
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      local.get 0
      return
    end
    call $fn_1138
    unreachable)
  ;; Function 2125
  ;; Public source: SkAAClip::setRegion(SkRegion const&) | src/core/SkAAClip.cpp | match: close
  (func $fn_2125 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 9
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=16
            i32.const 1
            i32.add
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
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
          i32.const 0
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        call $fn_3596
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.set 10
      local.get 1
      i32.load
      local.set 11
      local.get 9
      i32.const 48
      i32.add
      local.tee 2
      i32.const 0
      i32.store offset=12
      local.get 2
      i64.const 0
      i64.store offset=4 align=4
      local.get 2
      i32.const 8
      i32.store
      local.get 2
      local.set 7
      local.get 9
      i32.const 32
      i32.add
      local.tee 2
      i32.const 0
      i32.store offset=12
      local.get 2
      i64.const 0
      i64.store offset=4 align=4
      local.get 2
      i32.const 1
      i32.store
      local.get 2
      local.set 4
      local.get 7
      i32.const 1024
      local.get 1
      i32.load offset=12
      local.get 1
      i32.load offset=4
      i32.sub
      local.tee 2
      local.get 2
      i32.const 1024
      i32.ge_s
      select
      call $fn_444
      local.get 4
      i32.const 512
      local.get 1
      i32.load offset=8
      local.get 1
      i32.load
      i32.sub
      local.tee 2
      local.get 2
      i32.const 512
      i32.ge_s
      select
      i32.const 7
      i32.shl
      call $fn_444
      local.get 9
      i32.const 4
      i32.add
      local.get 1
      call $fn_2055
      local.tee 6
      i32.load8_u offset=24
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 6
            i32.load offset=20
            local.get 10
            i32.sub
            local.tee 8
            i32.ge_s
            if  ;; label = @5
              local.get 2
              local.set 8
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 12
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=8
              local.get 5
              i32.add
              local.get 1
              i32.load
              i32.sub
              local.tee 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 4
                i32.const 2
                call $fn_499
                local.get 4
                i32.load offset=4
                local.get 4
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
                local.get 3
                local.get 3
                i32.const 255
                i32.ge_u
                select
                local.tee 5
                i32.store8
                local.get 3
                local.get 5
                i32.sub
                local.tee 3
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 2
              local.get 6
              i32.load offset=12
              local.get 10
              i32.sub
              local.tee 3
              i32.ge_s
              br_if 0 (;@5;)
              local.get 7
              call $fn_238
              local.get 7
              i32.load offset=4
              local.get 7
              i32.load offset=12
              i32.const 3
              i32.shl
              i32.add
              local.tee 2
              i32.const 8
              i32.sub
              local.get 3
              i32.const 1
              i32.sub
              i32.store
              local.get 2
              i32.const 4
              i32.sub
              local.get 4
              i32.load offset=12
              i32.store
              local.get 1
              i32.load offset=8
              local.get 1
              i32.load
              i32.sub
              local.tee 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 4
                i32.const 2
                call $fn_499
                local.get 4
                i32.load offset=4
                local.get 4
                i32.load offset=12
                i32.add
                local.tee 2
                i32.const 1
                i32.sub
                i32.const 0
                i32.store8
                local.get 2
                i32.const 2
                i32.sub
                i32.const 255
                local.get 3
                local.get 3
                i32.const 255
                i32.ge_u
                select
                local.tee 2
                i32.store8
                local.get 3
                local.get 2
                i32.sub
                local.tee 3
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            local.get 7
            call $fn_238
            local.get 7
            i32.load offset=4
            local.get 7
            i32.load offset=12
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.const 8
            i32.sub
            local.tee 12
            local.get 8
            i32.const 1
            i32.sub
            i32.store
            local.get 2
            i32.const 4
            i32.sub
            local.get 4
            i32.load offset=12
            i32.store
            i32.const 0
            local.set 3
          end
          local.get 6
          i32.load offset=8
          local.tee 5
          local.get 11
          i32.sub
          local.tee 13
          local.get 3
          i32.sub
          local.tee 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              i32.const 2
              call $fn_499
              local.get 4
              i32.load offset=4
              local.get 4
              i32.load offset=12
              i32.add
              local.tee 2
              i32.const 1
              i32.sub
              i32.const 0
              i32.store8
              local.get 2
              i32.const 2
              i32.sub
              i32.const 255
              local.get 3
              local.get 3
              i32.const 255
              i32.ge_u
              select
              local.tee 2
              i32.store8
              local.get 3
              local.get 2
              i32.sub
              local.tee 3
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
            end
            local.get 6
            i32.load offset=8
            local.set 5
          end
          local.get 6
          i32.load offset=16
          local.get 5
          i32.sub
          local.tee 2
          local.set 3
          local.get 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              i32.const 2
              call $fn_499
              local.get 4
              i32.load offset=4
              local.get 4
              i32.load offset=12
              i32.add
              local.tee 5
              i32.const 1
              i32.sub
              i32.const 255
              i32.store8
              local.get 5
              i32.const 2
              i32.sub
              i32.const 255
              local.get 3
              local.get 3
              i32.const 255
              i32.ge_u
              select
              local.tee 5
              i32.store8
              local.get 3
              local.get 5
              i32.sub
              local.tee 3
              i32.const 0
              i32.gt_s
              br_if 0 (;@5;)
            end
          end
          i32.const 0
          local.get 2
          local.get 13
          i32.add
          local.tee 3
          i32.sub
          local.set 5
          local.get 6
          call $fn_1763
          local.get 8
          local.set 2
          local.get 6
          i32.load8_u offset=24
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load offset=8
      local.get 5
      i32.add
      local.get 1
      i32.load
      i32.sub
      local.tee 3
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          i32.const 2
          call $fn_499
          local.get 4
          i32.load offset=4
          local.get 4
          i32.load offset=12
          i32.add
          local.tee 2
          i32.const 1
          i32.sub
          i32.const 0
          i32.store8
          local.get 2
          i32.const 2
          i32.sub
          i32.const 255
          local.get 3
          local.get 3
          i32.const 255
          i32.ge_u
          select
          local.tee 2
          i32.store8
          local.get 3
          local.get 2
          i32.sub
          local.tee 3
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.load offset=12
      local.tee 8
      i32.const 3
      i32.shl
      local.tee 3
      local.get 4
      i32.load
      local.get 4
      i32.load offset=12
      i32.mul
      local.tee 6
      i32.add
      i32.const 12
      i32.add
      i32.const 2
      call $fn_313
      local.tee 2
      i32.const 1
      i32.atomic.store
      local.get 2
      local.get 6
      i32.store offset=8
      local.get 2
      local.get 8
      i32.store offset=4
      local.get 2
      i32.const 12
      i32.add
      local.set 8
      local.get 7
      i32.load offset=12
      local.get 7
      i32.load
      i32.mul
      local.tee 6
      if  ;; label = @2
        local.get 8
        local.get 7
        i32.load offset=4
        local.get 6
        memory.copy
      end
      local.get 4
      i32.load
      local.get 4
      i32.load offset=12
      i32.mul
      local.tee 6
      if  ;; label = @2
        local.get 3
        local.get 8
        i32.add
        local.get 4
        i32.load offset=4
        local.get 6
        memory.copy
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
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
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 4
      call $fn_264
      drop
      local.get 7
      call $fn_264
      drop
      i32.const 0
    end
    drop
    local.get 9
    i32.const -64
    i32.sub
    global.set 0)
