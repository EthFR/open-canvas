  ;; Function 700
  (func $fn_700 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 2
    v128.load align=4
    local.set 7
    local.get 2
    v128.load offset=4 align=4
    local.set 8
    local.get 2
    v128.load offset=8 align=4
    local.set 9
    local.get 2
    v128.load offset=12 align=4
    local.set 10
    local.get 2
    v128.load offset=16 align=4
    local.set 11
    local.get 2
    v128.load offset=20 align=4
    local.set 12
    local.get 2
    v128.load offset=24 align=4
    local.set 13
    local.get 2
    v128.load offset=28 align=4
    local.set 14
    local.get 2
    v128.load offset=32 align=4
    local.set 15
    local.get 2
    v128.load offset=36 align=4
    local.set 16
    local.get 2
    v128.load offset=40 align=4
    local.set 17
    local.get 2
    v128.load offset=44 align=4
    local.set 18
    local.get 0
    local.get 1
    v128.load align=4
    local.tee 3
    local.get 2
    v128.load offset=48 align=4
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 1
    v128.load offset=16 align=4
    local.tee 4
    local.get 2
    v128.load32_splat offset=52
    f32x4.mul
    local.get 1
    v128.load offset=32 align=4
    local.tee 5
    local.get 2
    v128.load32_splat offset=56
    f32x4.mul
    local.get 1
    v128.load offset=48 align=4
    local.tee 6
    local.get 2
    v128.load32_splat offset=60
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    v128.store offset=48 align=4
    local.get 0
    local.get 3
    local.get 15
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 4
    local.get 16
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 5
    local.get 17
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 6
    local.get 18
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    v128.store offset=32 align=4
    local.get 0
    local.get 3
    local.get 11
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 4
    local.get 12
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 5
    local.get 13
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 6
    local.get 14
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    v128.store offset=16 align=4
    local.get 0
    local.get 3
    local.get 7
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 4
    local.get 8
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 5
    local.get 9
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 6
    local.get 10
    local.get 3
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    v128.store align=4)
  ;; Function 701
  ;; Direct callers in the API: pencil_picture_make_shader, pencil_shader_make_with_local_matrix
  (func $fn_701 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const 69784829952
    i64.store offset=80
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 3
    i32.const 44
    i32.add
    local.get 1
    local.get 3
    i32.const 48
    i32.add
    local.tee 4
    local.get 1
    i32.load
    i32.load offset=56
    call_indirect (type 4)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=44
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i64.const 69784829952
        i64.store offset=32
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 3
        local.get 2
        local.get 4
        call $fn_406
        local.get 3
        local.get 3
        i64.load offset=32
        i64.store offset=80
        local.get 3
        i32.const -64
        i32.sub
        local.get 3
        v128.load offset=16
        v128.store
        local.get 3
        local.get 3
        v128.load
        v128.store offset=48
        local.get 4
        local.set 2
        local.get 3
        i32.load offset=44
        local.tee 1
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    i32.const 52
    call $allocate_or_abort_207
    local.tee 4
    i32.const 1
    i32.store offset=4
    local.get 4
    i32.const 939912
    i32.store
    local.get 4
    i32.const 912768
    i32.store
    local.get 4
    local.get 2
    i64.load align=4
    i64.store offset=8 align=4
    local.get 4
    local.get 2
    v128.load offset=8 align=4
    v128.store offset=16 align=4
    local.get 4
    local.get 2
    v128.load offset=24 align=4
    v128.store offset=32 align=4
    local.get 4
    local.get 1
    i32.store offset=48
    local.get 0
    local.get 4
    i32.store
    block  ;; label = @1
      local.get 3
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
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 702
  ;; Public source: hb_paint_push_clip_glyph_nil(hb_paint_funcs_t*, void*, unsigned int, hb_font_t*, void*) | third_party/externals/harfbuzz/src/hb-paint.cc | match: exact
  ;; Initial table slot: 849, 1061, 1062, 1063, 1095, 1107, 1108, 1143, 1144, 1145, 1150, 1377, 3042, 3431, 3628, 4504, 4507, 5783, 7736
  (func $fn_702 (type 9) (param i32 i32 i32 i32 i32))
  ;; Function 703
  ;; Public source: out | match: exact
  (func $fn_703 (type 4) (param i32 i32 i32)
    local.get 0
    i32.load8_u
    i32.const 32
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 0
      call $fn_6037
      drop
    end)
  ;; Function 704
  ;; Public source: GrOpFlushState::drawMesh(GrSimpleMesh const&) | src/gpu/ganesh/GrOpFlushState.cpp | match: likely
  (func $fn_704 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=28
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=216
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 3
        local.get 2
        i32.store offset=4
        local.get 3
        i32.const 12
        i32.add
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        i32.const 4
        i32.add
        i32.const 0
        call $fn_937
        local.get 3
        i32.load offset=4
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 3
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 3
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=216
        local.get 1
        i32.load offset=32
        local.get 1
        i32.load offset=36
        call $fn_2198
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
      local.get 1
      i32.load offset=28
      local.tee 4
      if  ;; label = @2
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      i32.load8_u offset=24
      local.set 5
      local.get 0
      i32.load offset=216
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 3
      local.get 2
      i32.store offset=12
      local.get 3
      local.get 4
      i32.store offset=4
      local.get 3
      i32.const 12
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 4
      i32.add
      local.get 5
      call $fn_937
      local.get 3
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=8
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=12
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.load offset=8
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=216
        local.get 2
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load16_u offset=20
        local.get 1
        i32.load16_u offset=22
        local.get 1
        i32.load offset=36
        call $fn_3824
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=216
      local.get 2
      local.get 4
      local.get 1
      i32.load offset=12
      local.get 1
      i32.load offset=32
      local.get 1
      i32.load offset=36
      call $fn_3822
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 705
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::drawFilledQuad(GrClip const*, GrPaint&&, DrawQuad*, GrUserStencilSettings const*) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: exact
  (func $fn_705 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 5
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.add
        local.get 6
        i32.const 8
        i32.add
        i32.const 66589
        call $fn_236
        local.tee 5
        call $fn_352
        local.get 5
        call $fn_209
        drop
      end
      local.get 0
      local.get 1
      local.get 4
      local.get 3
      local.get 2
      call $fn_3777
      local.tee 7
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 0
      local.set 5
      local.get 1
      i32.const 0
      local.get 7
      i32.const 2
      i32.ne
      select
      local.set 7
      local.get 3
      i32.load offset=104
      local.set 1
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          i32.const 2
          i32.const 0
          local.get 1
          select
          local.set 5
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        local.get 0
        i32.load8_u offset=68
        i32.const 1
        i32.eq
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.tee 5
        if (result i32)  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 5
        i32.const 2
        i32.const 2
        local.get 1
        i32.const 0
        i32.ne
        local.get 0
        i32.load8_u offset=68
        i32.const 1
        i32.and
        select
        local.get 5
        i32.load8_s offset=4
        i32.const 1
        i32.gt_s
        select
        local.set 5
      end
      local.get 0
      i32.load offset=4
      drop
      local.get 2
      local.get 5
      local.get 3
      local.get 4
      call $fn_2187
      local.set 1
      local.get 6
      i32.const 0
      i32.store offset=24
      local.get 0
      local.get 7
      local.get 1
      local.get 6
      i32.const 8
      i32.add
      call $fn_454
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 706
  ;; Public source: DefaultGeoProc::~DefaultGeoProc() | src/gpu/ganesh/GrDefaultGeoProcFactory.cpp | match: exact
  ;; Initial table slot: 6937, 6954, 6962, 6969, 7354, 7448, 7466, 7484, 7524, 7545, 7728, 7822, 7882, 8324, 8331, 8361, 8369, 8374
  (func $fn_706 (type 0) (param i32)
    local.get 0
    call $fn_676)
  ;; Function 707
  ;; Public source: hb_map_iter_t<OT::Layout::Common::Coverage::iter_t, graph::PairPosFormat2::shrink(graph::PairPosFormat2::split_context_t&, unsigned int)::'lambda'(unsigned int), (hb_function_sortedness_t)1, (void*)0>::__item__() const | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_707 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        i32.load offset=8
        local.tee 3
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.load16_u offset=2 align=1
        local.tee 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        if (result i32)  ;; label = @3
          i32.const 810032
        else
          local.get 4
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.const 4
          i32.add
        end
        i32.load16_u align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 3
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=16
      local.set 3
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          i32.load offset=8
          local.tee 1
          i32.load16_u align=1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        local.get 1
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.sub
        local.tee 2
        local.get 1
        i32.load16_u offset=4 align=1
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        if (result i32)  ;; label = @3
          i32.const 810032
        else
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.const 6
          i32.add
        end
        i32.load16_u align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        local.set 2
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        i32.const 810682
        local.get 1
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 4
        i32.add
        local.set 5
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.const 1
        i32.sub
        local.set 1
        i32.const 0
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 1
            local.get 2
            i32.add
            i32.const 1
            i32.shr_u
            local.tee 4
            i32.const 6
            i32.mul
            i32.add
            local.tee 6
            i32.load16_u align=1
            local.tee 7
            i32.const 8
            i32.shl
            local.get 7
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 3
            i32.le_u
            if  ;; label = @5
              local.get 6
              i32.load16_u offset=2 align=1
              local.tee 2
              i32.const 8
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.get 3
              i32.lt_u
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.add
                local.set 2
                br 2 (;@4;)
              end
              local.get 5
              local.get 4
              i32.const 6
              i32.mul
              i32.add
              br 3 (;@2;)
            end
            local.get 4
            i32.const 1
            i32.sub
            local.set 1
          end
          local.get 1
          local.get 2
          i32.ge_s
          br_if 0 (;@3;)
        end
        i32.const 810682
      end
      i32.load16_u offset=4 align=1
      local.tee 1
      i32.const 8
      i32.shl
      local.get 1
      i32.const 8
      i32.shr_u
      i32.or
      local.set 2
    end
    local.get 0
    local.get 3
    i32.store
    local.get 0
    local.get 2
    i32.const 65535
    i32.and
    i32.store offset=4)
  ;; Function 708
  ;; Public source: hb_map_iter_t<OT::Layout::Common::Coverage::iter_t, graph::PairPosFormat2::split_subtables(graph::gsubgpos_graph_context_t&, unsigned int)::'lambda'(unsigned int), (hb_function_sortedness_t)1, (void*)0>::__item__() const | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_708 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        i32.load offset=8
        local.tee 3
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.load16_u offset=2 align=1
        local.tee 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        if (result i32)  ;; label = @3
          i32.const 810032
        else
          local.get 4
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.const 4
          i32.add
        end
        i32.load16_u align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 3
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=16
      local.set 3
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          i32.load
          local.tee 1
          i32.load16_u align=1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        local.get 1
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.sub
        local.tee 2
        local.get 1
        i32.load16_u offset=4 align=1
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        if (result i32)  ;; label = @3
          i32.const 810032
        else
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.const 6
          i32.add
        end
        i32.load16_u align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        local.set 2
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        i32.const 810682
        local.get 1
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 4
        i32.add
        local.set 5
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.const 1
        i32.sub
        local.set 1
        i32.const 0
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 1
            local.get 2
            i32.add
            i32.const 1
            i32.shr_u
            local.tee 4
            i32.const 6
            i32.mul
            i32.add
            local.tee 6
            i32.load16_u align=1
            local.tee 7
            i32.const 8
            i32.shl
            local.get 7
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 3
            i32.le_u
            if  ;; label = @5
              local.get 6
              i32.load16_u offset=2 align=1
              local.tee 2
              i32.const 8
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.get 3
              i32.lt_u
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.add
                local.set 2
                br 2 (;@4;)
              end
              local.get 5
              local.get 4
              i32.const 6
              i32.mul
              i32.add
              br 3 (;@2;)
            end
            local.get 4
            i32.const 1
            i32.sub
            local.set 1
          end
          local.get 1
          local.get 2
          i32.ge_s
          br_if 0 (;@3;)
        end
        i32.const 810682
      end
      i32.load16_u offset=4 align=1
      local.tee 1
      i32.const 8
      i32.shl
      local.get 1
      i32.const 8
      i32.shr_u
      i32.or
      local.set 2
    end
    local.get 0
    local.get 3
    i32.store
    local.get 0
    local.get 2
    i32.const 65535
    i32.and
    i32.store offset=4)
  ;; Function 709
  (func $fn_709 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        call $fn_1080
        local.tee 8
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=40
        local.set 2
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=20
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=24
          if  ;; label = @4
            local.get 0
            i32.load offset=20
            br 1 (;@3;)
          end
          i32.const 810032
        end
        i32.load16_u align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 6
        i32.const 9
        i32.shr_u
        local.set 4
        local.get 2
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=28
              local.tee 1
              local.get 2
              i32.atomic.load offset=20
              local.tee 3
              i32.le_u
              br_if 0 (;@5;)
              local.get 7
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              i32.load
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 3
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 1
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.load
                  local.tee 10
                  local.get 4
                  i32.gt_s
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 10
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 3
                end
                local.get 1
                local.get 3
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 2
            local.get 5
            i32.atomic.store offset=20
            local.get 2
            i32.load offset=44
            local.get 9
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
          local.get 6
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 6
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shr_u
          i32.wrap_i64
          i32.const 1
          i32.and
        end
        local.get 2
        i32.load8_u offset=48
        i32.eq
        br_if 1 (;@1;)
      end
    end
    local.get 8)
  ;; Function 710
  ;; Public source: SkTCoincident::setPerp(SkTCurve const&, double, SkDPoint const&, SkTCurve const&) | src/pathops/SkPathOpsTSect.cpp | match: exact
  (func $fn_710 (type 169) (param i32 i32 f64 i32 i32)
    (local i32 f64 f64)
    global.get 0
    i32.const 512
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 496
    i32.add
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 29)
    local.get 5
    local.get 3
    v128.load align=8
    v128.store offset=464 align=8
    local.get 5
    local.get 3
    f64.load
    local.get 5
    f64.load offset=504
    f64.add
    f64.store offset=480
    local.get 5
    local.get 3
    f64.load offset=8
    local.get 5
    f64.load offset=496
    f64.sub
    f64.store offset=488
    local.get 5
    i32.const 0
    i32.store16 offset=452
    local.get 5
    i32.const 0
    i32.store8 offset=457
    local.get 5
    i32.const 0
    i32.const 448
    memory.fill
    local.get 5
    i32.const 0
    i32.store8 offset=454
    local.get 5
    i32.const 256
    i32.store16 offset=455 align=1
    local.get 5
    i32.const 0
    i32.store offset=448
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 5
          local.get 5
          i32.const 464
          i32.add
          local.get 4
          i32.load
          i32.load offset=48
          call_indirect (type 5)
          local.tee 1
          br_table 0 (;@3;) 1 (;@2;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=24
        local.get 0
        i64.const -4616189618054758400
        i64.store offset=16
        local.get 0
        v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
        v128.store align=8
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      f64.load offset=240
      f64.store offset=16
      local.get 0
      local.get 5
      v128.load align=8
      v128.store align=8
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        f64.load offset=16
        local.get 3
        f64.load
        local.tee 2
        f64.sub
        local.tee 6
        local.get 6
        f64.mul
        local.get 5
        f64.load offset=24
        local.get 3
        f64.load offset=8
        local.tee 6
        f64.sub
        local.tee 7
        local.get 7
        f64.mul
        f64.add
        local.get 0
        f64.load
        local.get 2
        f64.sub
        local.tee 2
        local.get 2
        f64.mul
        local.get 0
        f64.load offset=8
        local.get 6
        f64.sub
        local.tee 2
        local.get 2
        f64.mul
        f64.add
        f64.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        f64.load offset=248
        f64.store offset=16
        local.get 0
        local.get 5
        v128.load offset=16 align=8
        v128.store align=8
      end
      local.get 0
      local.get 3
      local.get 0
      call $fn_503
      i32.store8 offset=24
    end
    local.get 5
    i32.const 512
    i32.add
    global.set 0)
  ;; Function 711
  ;; Public source: SkFindUnitQuadRoots(float, float, float, float*) | src/core/SkGeometry.cpp | match: exact
  (func $fn_711 (type 102) (param f32 f32 f32 i32) (result i32)
    (local i32 i32 i32 f32 f32 f64)
    block  ;; label = @1
      local.get 0
      f32.const 0x0p+0 (;=0;)
      f32.eq
      if  ;; label = @2
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        local.get 2
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        local.get 2
        local.get 2
        f32.neg
        local.get 2
        f32.const 0x0p+0 (;=0;)
        f32.gt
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
        br_if 1 (;@1;)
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
        br_if 1 (;@1;)
        local.get 3
        local.get 0
        f32.store
        i32.const 1
        return
      end
      local.get 1
      f64.promote_f32
      local.tee 9
      local.get 9
      f64.mul
      local.get 0
      f64.promote_f32
      f64.const -0x1p+2 (;=-4;)
      f64.mul
      local.get 2
      f64.promote_f32
      f64.mul
      f64.add
      local.tee 9
      f64.const 0x0p+0 (;=0;)
      f64.lt
      br_if 0 (;@1;)
      local.get 9
      f64.sqrt
      f32.demote_f64
      local.tee 7
      local.get 7
      f32.sub
      local.tee 8
      local.get 8
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 7
      f32.neg
      local.get 7
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.lt
      select
      f32.add
      f32.const -0x1p-1 (;=-0.5;)
      f32.mul
      local.tee 1
      f32.neg
      local.set 7
      local.get 3
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.eq
        local.tee 6
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 7
        local.get 1
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.lt
        local.tee 4
        select
        local.tee 8
        local.get 0
        f32.neg
        local.get 0
        local.get 4
        select
        local.tee 0
        f32.ge
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 8
        local.get 0
        f32.div
        local.tee 0
        f32.const 0x0p+0 (;=0;)
        f32.gt
        local.get 0
        f32.const 0x0p+0 (;=0;)
        f32.lt
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 3
        local.get 0
        f32.store
        i32.const 1
      end
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 6
        br_if 0 (;@2;)
        local.get 2
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        local.get 2
        f32.neg
        local.get 2
        local.get 2
        f32.const 0x0p+0 (;=0;)
        f32.lt
        local.tee 6
        select
        local.tee 0
        local.get 7
        local.get 1
        local.get 6
        select
        local.tee 1
        f32.ge
        br_if 0 (;@2;)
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
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        f32.store
        i32.const 1
        local.set 5
      end
      block  ;; label = @2
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        local.get 3
        i32.sub
        local.tee 4
        i32.const 8
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load
        local.tee 0
        local.get 3
        f32.load offset=4
        local.tee 1
        f32.gt
        if  ;; label = @3
          local.get 3
          local.get 0
          f32.store offset=4
          local.get 3
          local.get 1
          f32.store
          i32.const 8
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        f32.ne
        if  ;; label = @3
          i32.const 8
          local.set 4
          br 1 (;@2;)
        end
        local.get 5
        local.get 3
        i32.sub
        i32.const 4
        i32.sub
        local.set 4
      end
      local.get 4
      i32.const 2
      i32.shr_s
      local.set 4
    end
    local.get 4)
  ;; Function 712
  ;; Public source: hb_buffer_t::next_glyph() | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_712 (type 0) (param i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=65
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=76
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load offset=88
          local.tee 2
          local.get 0
          i32.load offset=84
          local.tee 3
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.load offset=68
            i32.eq
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 0
            i32.load offset=80
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            call $fn_290
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=76
            local.set 1
            local.get 0
            i32.load offset=88
            local.set 2
            local.get 0
            i32.load offset=84
            local.set 3
          end
          local.get 2
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 1
          local.get 3
          local.get 0
          i32.load offset=68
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
          i32.load offset=76
          local.set 1
        end
        local.get 0
        local.get 1
        i32.const 1
        i32.add
        i32.store offset=76
      end
      local.get 0
      local.get 0
      i32.load offset=68
      i32.const 1
      i32.add
      i32.store offset=68
    end)
  ;; Function 713
  ;; Public source: icu::UnicodeString::getChar32At(int) const | third_party/externals/icu/source/common/unistr.cpp | match: likely
  ;; Initial table slot: 3772
  (func $fn_713 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 65535
    local.set 2
    block  ;; label = @1
      local.get 1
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
      local.tee 4
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 6
      i32.add
      local.get 0
      i32.load offset=16
      local.get 3
      i32.const 2
      i32.and
      select
      local.tee 0
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      local.tee 3
      i32.load16_u
      local.tee 2
      i32.const 63488
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 1024
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 4
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 0
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        i32.const 10
        i32.shl
        local.get 0
        i32.add
        i32.const 56613888
        i32.sub
        return
      end
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 2
      i32.sub
      i32.load16_u
      local.tee 0
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.const 10
      i32.shl
      i32.add
      i32.const 56613888
      i32.sub
      local.set 2
    end
    local.get 2)
  ;; Function 714
  ;; Public source: SkBitmap::installPixels(SkImageInfo const&, void*, unsigned long, void (*)(void*, void*), void*) | src/core/SkBitmap.cpp | match: likely
  (func $fn_714 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 3
      call $fn_960
      local.tee 9
      i32.eqz
      if  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 2
          local.get 5
          local.get 4
          call_indirect (type 2)
        end
        local.get 0
        i32.load
        local.set 1
        local.get 0
        i32.const 0
        i32.store
        block  ;; label = @3
          local.get 1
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
        i32.const 4
        i32.add
        call $fn_762
        br 1 (;@1;)
      end
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.get 5
        local.get 4
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=24
      local.set 7
      local.get 0
      i32.load offset=28
      local.set 8
      block  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          i32.const 88
          call $allocate_or_abort_207
          call $fn_3623
          local.tee 1
          i32.const 0
          i32.store offset=48
          local.get 1
          local.get 3
          i32.store offset=44
          local.get 1
          local.get 2
          i32.store offset=40
          local.get 1
          local.get 8
          i32.store offset=36
          local.get 1
          local.get 7
          i32.store offset=32
          local.get 1
          i32.const 943004
          i32.store
          local.get 1
          i32.const 52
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
          local.get 1
          i32.const 0
          i32.store8 offset=84
          local.get 1
          i32.const 0
          i32.atomic.store offset=48
          local.get 1
          i32.const 0
          i32.store8 offset=85
          local.get 6
          local.get 1
          i32.store offset=12
          br 1 (;@2;)
        end
        i32.const 96
        call $allocate_or_abort_207
        call $fn_3623
        local.tee 1
        i32.const 0
        i32.store offset=48
        local.get 1
        local.get 3
        i32.store offset=44
        local.get 1
        local.get 2
        i32.store offset=40
        local.get 1
        local.get 8
        i32.store offset=36
        local.get 1
        local.get 7
        i32.store offset=32
        local.get 1
        i32.const 943004
        i32.store
        local.get 1
        i32.const 52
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
        local.get 1
        i32.const 0
        i32.store8 offset=84
        local.get 1
        i32.const 0
        i32.atomic.store offset=48
        local.get 1
        local.get 5
        i32.store offset=92
        local.get 1
        local.get 4
        i32.store offset=88
        local.get 1
        i32.const 943028
        i32.store
        local.get 1
        i32.const 0
        i32.store8 offset=85
        local.get 6
        local.get 1
        i32.store offset=12
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=12
        local.set 4
        local.get 6
        i32.const 0
        i32.store offset=12
      end
      local.get 0
      i32.load
      local.set 1
      local.get 0
      local.get 4
      i32.store
      i32.const 0
      local.set 2
      local.get 0
      i32.const 12
      i32.add
      local.set 3
      local.get 1
      if  ;; label = @2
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
        local.get 0
        i32.load
        local.set 4
      end
      block  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        i32.load offset=44
        local.set 5
        local.get 4
        i32.load offset=40
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=4
        local.tee 2
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 2
        i32.const 2
        i32.shl
        i32.const 129996
        i32.add
        i32.load
        drop
        local.get 1
        local.set 2
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      local.get 2
      local.get 5
      call $fn_628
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
    global.set 0
    local.get 9)
  ;; Function 715
  ;; Public source: SkCanvas::internalQuickReject(SkRect const&, SkPaint const&, SkMatrix const*) | src/core/SkCanvas.cpp | match: exact
  (func $fn_715 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    i32.const 1
    local.set 10
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 4
      local.get 4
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
      local.tee 4
      local.get 4
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      i32.load8_u offset=28
      i32.const 8
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        call $fn_1498
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 10
      local.get 2
      call $via_picture_recorder_finish_581
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 9
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=8
          local.get 3
          local.get 9
          local.get 1
          call $fn_259
          drop
          br 1 (;@2;)
        end
        local.get 9
        local.get 1
        v128.load align=4
        v128.store align=8
      end
      local.get 2
      local.get 9
      local.get 9
      call $via_picture_recorder_finish_580
      local.set 1
      local.get 9
      i32.const 16
      i32.add
      local.get 0
      i32.load offset=2596
      i32.const 12
      i32.add
      local.get 1
      call $fn_699
      local.get 9
      f32.load offset=16
      local.tee 4
      local.get 4
      f32.sub
      local.get 9
      f32.load offset=20
      local.tee 6
      f32.mul
      local.get 9
      f32.load offset=24
      local.tee 7
      f32.mul
      local.get 9
      f32.load offset=28
      local.tee 8
      f32.mul
      local.tee 5
      local.get 5
      f32.ne
      if  ;; label = @2
        i32.const 1
        local.set 10
        br 1 (;@1;)
      end
      local.get 0
      f32.load offset=2652
      local.tee 5
      local.get 4
      local.get 4
      local.get 5
      f32.lt
      select
      local.get 0
      f32.load offset=2660
      local.tee 4
      local.get 7
      local.get 4
      local.get 7
      f32.lt
      select
      f32.lt
      i32.eqz
      local.get 0
      f32.load offset=2656
      local.tee 4
      local.get 6
      local.get 4
      local.get 6
      f32.gt
      select
      local.get 0
      f32.load offset=2664
      local.tee 4
      local.get 8
      local.get 4
      local.get 8
      f32.lt
      select
      f32.lt
      i32.eqz
      i32.or
      local.set 10
    end
    local.get 9
    i32.const 32
    i32.add
    global.set 0
    local.get 10)
  ;; Function 716
  ;; Public source: SkImageFilter_Base::getChildOutput(int, skif::Context const&) const | src/core/SkImageFilter.cpp | match: likely
  (func $fn_716 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=24
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        call $fn_3321
        return
      end
      local.get 3
      i32.load offset=212
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 1
      i32.store
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 216
      i32.add
      i32.const 72
      memory.copy
      local.get 3
      i32.load offset=288
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 1
      i32.store offset=76
      local.get 0
      local.get 3
      v128.load offset=292 align=4
      v128.store offset=80 align=4
      return
    end
    unreachable)
  ;; Function 717
  ;; Direct callers in the API: pencil_color_filter_make_luma
  (func $fn_717 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      i32.const 1853332
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853332
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 20
      call $allocate_or_abort_207
      local.tee 1
      i32.const 1
      i32.store
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4 align=4
      i32.const 1853328
      local.get 1
      i32.store
      i32.const 1853332
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853328
    i32.load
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
  ;; Function 718
  ;; Public source: GrShape::bounds() const | src/gpu/ganesh/geometry/GrShape.cpp | match: exact
  (func $fn_718 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 v128)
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
                      i32.load8_u offset=52
                      br_table 7 (;@2;) 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 5 (;@4;) 6 (;@3;)
                    end
                    local.get 0
                    local.get 1
                    f32.load
                    local.tee 2
                    f32.store
                    local.get 0
                    local.get 1
                    f32.load offset=4
                    local.tee 3
                    f32.store offset=12
                    local.get 0
                    local.get 2
                    f32.store offset=8
                    local.get 0
                    local.get 3
                    f32.store offset=4
                    return
                  end
                  local.get 1
                  f32.load
                  local.set 2
                  local.get 1
                  f32.load offset=8
                  local.set 3
                  local.get 0
                  local.get 1
                  f32.load offset=12
                  local.tee 4
                  local.get 1
                  f32.load offset=4
                  local.tee 5
                  local.get 4
                  local.get 5
                  f32.gt
                  select
                  f32.store offset=12
                  local.get 0
                  local.get 3
                  local.get 2
                  local.get 2
                  local.get 3
                  f32.lt
                  select
                  f32.store offset=8
                  local.get 0
                  local.get 4
                  local.get 5
                  local.get 4
                  local.get 5
                  f32.lt
                  select
                  f32.store offset=4
                  local.get 0
                  local.get 3
                  local.get 2
                  local.get 2
                  local.get 3
                  f32.gt
                  select
                  f32.store
                  return
                end
                local.get 0
                local.get 1
                v128.load align=4
                v128.store align=4
                return
              end
              local.get 0
              local.get 1
              i32.load
              i32.const 60
              i32.add
              v128.load align=4
              v128.store align=4
              return
            end
            local.get 0
            local.get 1
            v128.load align=4
            v128.store align=4
            return
          end
          local.get 0
          local.get 1
          v128.load align=4
          local.tee 6
          v128.store align=4
          local.get 6
          f32x4.extract_lane 0
          local.tee 2
          local.get 6
          f32x4.extract_lane 2
          local.tee 3
          f32.gt
          if  ;; label = @4
            local.get 0
            local.get 2
            f32.store offset=8
            local.get 0
            local.get 3
            f32.store
          end
          local.get 6
          f32x4.extract_lane 1
          local.tee 2
          local.get 6
          f32x4.extract_lane 3
          local.tee 3
          f32.gt
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          f32.store offset=12
          local.get 0
          local.get 3
          f32.store offset=4
          return
        end
        unreachable
      end
      local.get 0
      i32.const 361360
      v128.load align=4
      v128.store align=4
    end)
  ;; Function 719
  ;; Public source: SkRuntimeEffect::findChild(std::__2::basic_string_view<char, std::__2::char_traits<char>>) const | src/core/SkRuntimeEffect.cpp | match: exact
  (func $fn_719 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      local.tee 2
      local.get 0
      i32.load offset=52
      local.tee 0
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i64.load align=4
      local.tee 4
      i64.const 32
      i64.shr_u
      local.tee 5
      i32.wrap_i64
      local.set 1
      local.get 4
      i32.wrap_i64
      local.set 3
      loop  ;; label = @2
        local.get 5
        local.get 2
        i64.load align=4
        local.tee 4
        i64.const 32
        i64.shr_u
        i64.eq
        if  ;; label = @3
          local.get 4
          i32.wrap_i64
          local.get 3
          local.get 1
          call $fn_219
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 2
        i32.const 16
        i32.add
        local.tee 2
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 0
    local.get 0
    local.get 2
    i32.ne
    select)
  ;; Function 720
  ;; Public source: SkRuntimeEffect::MakeForColorFilter(SkString, SkRuntimeEffect::Options const&) | src/core/SkRuntimeEffect.cpp | match: exact
  ;; Initial table slot: 2731
  ;; Direct callers in the API: pencil_runtime_effect_make_for_color_filter
  (func $fn_720 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load8_u offset=12
    local.set 4
    local.get 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    call $fn_234
    local.tee 0
    local.get 2
    i32.const 8
    i32.const 5
    local.get 4
    select
    call $fn_3366
    local.get 0
    call $fn_209
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 721
  ;; Public source: SkSL::Type::MakeMatrixType(std::__2::basic_string_view<char, std::__2::char_traits<char>>, char const*, SkSL::Type const&, int, signed char) | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_721 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    i32.const 40
    call $fn_245
    local.tee 5
    local.get 0
    i64.load align=4
    i64.store offset=12 align=4
    local.get 5
    i64.const 42966450175
    i64.store offset=4 align=4
    local.get 5
    i32.const 4
    i32.store8 offset=28
    local.get 5
    i64.const 0
    i64.store offset=20 align=4
    local.get 5
    i32.const 931760
    i32.store
    local.get 5
    i32.const 24
    i32.add
    local.get 1
    call $fn_443
    drop
    local.get 5
    local.get 4
    i32.store8 offset=37
    local.get 5
    local.get 3
    i32.store8 offset=36
    local.get 5
    local.get 2
    i32.store offset=32
    local.get 5
    i32.const 932600
    i32.store
    local.get 5)
  ;; Function 722
  ;; Public source: SkSL::Operator::tightOperatorName() const | src/sksl/SkSLOperator.cpp | match: exact
  (func $fn_722 (type 2) (param i32 i32)
    (local i64 i32)
    local.get 1
    i32.load8_u
    local.tee 1
    i32.const 35
    i32.lt_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.const 930984
      i32.add
      i32.load
      local.tee 1
      i32.store
      local.get 0
      local.get 1
      call $fn_218
      local.tee 1
      i32.store offset=4
      block  ;; label = @2
        local.get 0
        i64.load align=4
        local.tee 2
        i64.const 4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.wrap_i64
        local.tee 3
        i32.load8_u
        i32.const 32
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 0
          local.get 3
          i32.const 1
          i32.add
          i32.store
          local.get 0
          i64.load align=4
          local.tee 2
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 2
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 1
        local.get 2
        i32.wrap_i64
        i32.add
        i32.const 1
        i32.sub
        i32.load8_u
        i32.const 32
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        i32.store offset=4
      end
      return
    end
    unreachable)
  ;; Function 723
  ;; Public source: SkRegion::setRect(SkIRect const&) | src/core/SkRegion.cpp | match: likely
  (func $fn_723 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i64 i64)
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 1
    i64.load32_s offset=12
    local.tee 4
    i64.const 2147483647
    i64.ne
    local.get 1
    i64.load32_s offset=8
    local.tee 5
    i64.const 2147483647
    i64.ne
    local.get 5
    local.get 1
    i64.load32_s
    i64.sub
    local.tee 5
    i64.const 0
    i64.gt_s
    local.get 4
    local.get 1
    i64.load32_s offset=4
    i64.sub
    local.tee 4
    i64.const 0
    i64.gt_s
    i32.and
    local.get 4
    local.get 5
    i64.or
    i64.const 2147483648
    i64.lt_u
    i32.and
    i32.and
    i32.and
    local.tee 3
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.add
        i32.const 2
        i32.lt_u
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
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const -1
      i32.store offset=16
      local.get 3
      return
    end
    block  ;; label = @1
      local.get 2
      i32.const 1
      i32.add
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 3)
  ;; Function 724
  (func $fn_724 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 32
    i32.add
    local.tee 7
    local.tee 4
    i32.const 196
    local.get 4
    local.get 4
    i32.const 196
    i32.const 0
    i32.const 113549
    call $fn_974
    local.tee 4
    i32.const 79
    i32.add
    local.get 4
    local.get 1
    call $fn_974
    i32.const 115619
    call $fn_974
    local.set 6
    local.get 7
    i32.const 196
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 24
          i32.shr_u
          local.tee 4
          i32.const 32
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          i32.const 58
          i32.sub
          i32.const -11
          i32.gt_u
          br_if 0 (;@3;)
          local.get 4
          i32.const 91
          i32.sub
          i32.const -27
          i32.gt_u
          br_if 0 (;@3;)
          local.get 4
          i32.const 123
          i32.sub
          i32.const -26
          i32.lt_u
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 16
          i32.shr_u
          local.tee 8
          i32.const 255
          i32.and
          local.tee 1
          i32.const 32
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 58
          i32.sub
          i32.const -11
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 91
          i32.sub
          i32.const -27
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 123
          i32.sub
          i32.const -26
          i32.lt_u
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 8
          i32.shr_u
          local.tee 9
          i32.const 255
          i32.and
          local.tee 1
          i32.const 32
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 58
          i32.sub
          i32.const -11
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 91
          i32.sub
          i32.const -27
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 123
          i32.sub
          i32.const -26
          i32.lt_u
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 255
          i32.and
          local.tee 1
          i32.const 32
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 58
          i32.sub
          i32.const -11
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 91
          i32.sub
          i32.const -27
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 123
          i32.sub
          i32.const -26
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 32
        i32.add
        local.get 6
        i32.add
        local.tee 1
        i32.const 14887
        i32.store16 offset=5 align=1
        local.get 1
        local.get 2
        i32.store8 offset=4
        local.get 1
        local.get 9
        i32.store8 offset=3
        local.get 1
        local.get 8
        i32.store8 offset=2
        local.get 1
        local.get 4
        i32.store8 offset=1
        local.get 1
        i32.const 39
        i32.store8
        local.get 1
        i32.const 32
        i32.store8 offset=7
        local.get 6
        i32.const 8
        i32.add
        br 1 (;@1;)
      end
      local.get 5
      i32.const 32
      i32.add
      local.tee 1
      i32.const 196
      local.get 1
      i32.const 196
      local.get 6
      i32.const 0
      local.set 4
      local.get 5
      i32.const 23
      i32.add
      local.tee 1
      i32.const 0
      i32.store8
      block  ;; label = @2
        local.get 1
        local.get 5
        i32.le_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          i32.eqz
          local.get 4
          i32.const 0
          i32.gt_s
          i32.and
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.sub
          local.tee 1
          local.get 2
          i32.const 15
          i32.and
          i32.const 302784
          i32.add
          i32.load8_u
          i32.store8
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 2
          i32.const 4
          i32.shr_u
          local.set 2
          local.get 1
          local.get 5
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 1
      call $fn_974
      i32.const 115525
      call $fn_974
    end
    local.get 3
    call $fn_974
    drop
    local.get 0
    local.get 7
    call $fn_356
    local.get 5
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 725
  ;; Direct callers in the API: pencil_path_builder_close, pencil_path_make_as_winding, pencil_path_make_from_svg
  (func $fn_725 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=304
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.const 300
      i32.add
      local.tee 3
      i32.load
      i32.add
      i32.const 1
      i32.sub
      i32.load8_u
      i32.const 5
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $fn_398
      local.get 1
      i32.const 5
      i32.store8 offset=15
      local.get 3
      local.get 1
      i32.const 15
      i32.add
      call $fn_333
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 726
  ;; Public source: FT_Stream_ExtractFrame | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_726 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 4
            if  ;; label = @5
              i32.const 85
              local.set 5
              local.get 1
              local.get 3
              i32.gt_u
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=28
              local.set 5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 5
                    local.get 1
                    local.get 5
                    i32.load offset=4
                    call_indirect (type 3)
                    local.tee 3
                    br_if 2 (;@6;)
                    i32.const 64
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.eqz
                  br_if 3 (;@4;)
                  i32.const 6
                end
                local.get 0
                i32.const 0
                i32.store
                return
              end
              local.get 0
              i32.load offset=20
              local.set 4
              br 2 (;@3;)
            end
            i32.const 85
            local.set 5
            local.get 3
            local.get 0
            i32.load offset=8
            local.tee 4
            i32.le_u
            br_if 3 (;@1;)
            local.get 3
            local.get 4
            i32.sub
            local.get 1
            i32.lt_u
            br_if 3 (;@1;)
            local.get 0
            local.get 1
            local.get 4
            i32.add
            i32.store offset=8
            local.get 0
            i32.load
            local.get 4
            i32.add
            local.set 3
            br 2 (;@2;)
          end
          i32.const 0
          local.set 3
        end
        local.get 0
        local.get 3
        i32.store
        local.get 0
        local.get 0
        i32.load offset=8
        local.get 3
        local.get 1
        local.get 4
        call_indirect (type 8)
        local.set 4
        local.get 0
        i32.load
        local.set 3
        local.get 1
        local.get 4
        i32.le_u
        if (result i32)  ;; label = @3
          i32.const 0
        else
          local.get 3
          if  ;; label = @4
            local.get 5
            local.get 3
            local.get 5
            i32.load offset=8
            call_indirect (type 2)
          end
          i32.const 0
          local.set 3
          local.get 0
          i32.const 0
          i32.store
          i32.const 85
        end
        local.set 5
        local.get 0
        local.get 3
        i32.store offset=32
        local.get 0
        local.get 1
        local.get 3
        i32.add
        i32.const 0
        local.get 3
        select
        i32.store offset=36
        local.get 0
        local.get 0
        i32.load offset=8
        local.get 4
        i32.add
        i32.store offset=8
        local.get 1
        local.get 4
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 3
      i32.store
      local.get 0
      i64.const 0
      i64.store offset=32 align=4
      i32.const 0
      local.set 5
    end
    local.get 5)
  ;; Function 727
  ;; Public source: FT_GlyphLoader_CheckPoints | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_727 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    i32.load
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 4
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 4
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=40
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.shl
            local.tee 3
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              i32.const 6
              local.set 3
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 3
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 3
                br 1 (;@5;)
              end
              local.get 3
              i32.const 268435455
              i32.gt_u
              if  ;; label = @6
                i32.const 10
                local.set 3
                br 3 (;@3;)
              end
              local.get 6
              local.get 4
              i32.const 4
              i32.shl
              local.tee 4
              local.get 6
              i32.load offset=4
              call_indirect (type 3)
              local.tee 3
              i32.eqz
              if  ;; label = @6
                i32.const 64
                local.set 3
                br 3 (;@3;)
              end
              local.get 4
              if  ;; label = @6
                local.get 3
                i32.const 0
                local.get 4
                memory.fill
              end
              local.get 0
              i32.load offset=4
              local.set 4
            end
            local.get 0
            i32.const 1
            i32.store8 offset=16
            local.get 0
            local.get 3
            i32.store offset=40
            local.get 0
            local.get 3
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            local.tee 9
            i32.store offset=44
            local.get 0
            local.get 0
            i32.load offset=24
            local.tee 10
            if (result i32)  ;; label = @5
              local.get 10
              local.get 0
              i32.load16_u offset=22
              i32.const 3
              i32.shl
              i32.add
            else
              i32.const 0
            end
            i32.store offset=60
            local.get 0
            local.get 0
            i32.load offset=28
            local.tee 5
            if (result i32)  ;; label = @5
              local.get 5
              local.get 0
              i32.load16_u offset=22
              i32.add
            else
              i32.const 0
            end
            i32.store offset=64
            local.get 0
            local.get 0
            i32.load offset=32
            local.tee 5
            if (result i32)  ;; label = @5
              local.get 5
              local.get 0
              i32.load16_u offset=20
              i32.const 1
              i32.shl
              i32.add
            else
              i32.const 0
            end
            i32.store offset=68
            local.get 0
            local.get 9
            local.get 0
            i32.load16_u offset=22
            i32.const 3
            i32.shl
            local.tee 5
            i32.add
            i32.store offset=80
            local.get 0
            local.get 3
            local.get 5
            i32.add
            i32.store offset=76
          end
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=58
            local.get 1
            local.get 0
            i32.load16_u offset=22
            i32.add
            i32.add
            local.tee 1
            local.get 4
            i32.le_u
            local.tee 9
            if  ;; label = @5
              local.get 4
              local.set 1
              br 1 (;@4;)
            end
            local.get 1
            i32.const 65535
            i32.gt_u
            if  ;; label = @5
              i32.const 10
              local.set 3
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=24
            local.set 5
            i32.const 65535
            local.get 1
            local.get 4
            i32.const 1
            i32.shr_u
            local.get 4
            i32.add
            local.tee 3
            local.get 1
            local.get 3
            i32.gt_u
            select
            i32.const 7
            i32.add
            local.tee 1
            i32.const -8
            i32.and
            local.get 1
            i32.const 65535
            i32.gt_u
            select
            local.tee 1
            local.get 4
            i32.or
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              i32.const 6
              local.set 3
              local.get 0
              local.get 5
              i32.store offset=24
              br 3 (;@2;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    if  ;; label = @9
                      local.get 6
                      local.get 5
                      local.get 6
                      i32.load offset=8
                      call_indirect (type 2)
                    end
                    i32.const 0
                    local.set 5
                    local.get 0
                    i32.const 0
                    i32.store offset=24
                    local.get 0
                    i32.const 28
                    i32.add
                    local.set 7
                    local.get 0
                    i32.load offset=28
                    local.tee 3
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 6
                    local.get 3
                    local.get 6
                    i32.load offset=8
                    call_indirect (type 2)
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 268435455
                  i32.gt_s
                  if  ;; label = @8
                    i32.const 10
                    local.set 3
                    local.get 0
                    local.get 5
                    i32.store offset=24
                    br 6 (;@2;)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      i32.const 64
                      local.get 6
                      local.get 1
                      i32.const 3
                      i32.shl
                      local.get 6
                      i32.load offset=4
                      call_indirect (type 3)
                      local.tee 5
                      select
                      local.set 3
                      br 1 (;@8;)
                    end
                    i32.const 0
                    i32.const 64
                    local.get 6
                    local.get 4
                    i32.const 3
                    i32.shl
                    local.get 1
                    i32.const 3
                    i32.shl
                    local.get 5
                    local.get 6
                    i32.load offset=12
                    call_indirect (type 8)
                    local.tee 7
                    select
                    local.set 3
                    local.get 7
                    local.get 5
                    local.get 7
                    select
                    local.set 5
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        local.get 4
                        i32.le_s
                        local.tee 10
                        br_if 0 (;@10;)
                        local.get 3
                        br_if 0 (;@10;)
                        local.get 5
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      local.get 5
                      i32.store offset=24
                      local.get 3
                      br_if 7 (;@2;)
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 4
                    i32.sub
                    i32.const 3
                    i32.shl
                    local.tee 3
                    if  ;; label = @9
                      local.get 5
                      local.get 4
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.const 0
                      local.get 3
                      memory.fill
                    end
                    local.get 0
                    local.get 5
                    i32.store offset=24
                  end
                  local.get 0
                  i32.const 28
                  i32.add
                  local.set 7
                  block  ;; label = @8
                    local.get 4
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      i32.const 64
                      local.get 6
                      local.get 1
                      local.get 6
                      i32.load offset=4
                      call_indirect (type 3)
                      local.tee 5
                      select
                      local.set 3
                      br 1 (;@8;)
                    end
                    i32.const 0
                    i32.const 64
                    local.get 6
                    local.get 4
                    local.get 1
                    local.get 0
                    i32.load offset=28
                    local.tee 11
                    local.get 6
                    i32.load offset=12
                    call_indirect (type 8)
                    local.tee 5
                    select
                    local.set 3
                    local.get 5
                    local.get 11
                    local.get 5
                    select
                    local.set 5
                  end
                  local.get 10
                  br_if 1 (;@6;)
                  local.get 3
                  br_if 1 (;@6;)
                  local.get 5
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 4
                  i32.sub
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 5
                  i32.add
                  i32.const 0
                  local.get 3
                  memory.fill
                end
                local.get 8
                i32.const 0
                i32.store offset=12
                local.get 7
                local.get 5
                i32.store
                br 1 (;@5;)
              end
              local.get 8
              local.get 3
              i32.store offset=12
              local.get 0
              local.get 5
              i32.store offset=28
              local.get 3
              br_if 3 (;@2;)
            end
            local.get 0
            i32.load8_u offset=16
            if  ;; label = @5
              local.get 0
              local.get 6
              i32.const 8
              local.get 4
              i32.const 1
              i32.shl
              local.get 1
              i32.const 1
              i32.shl
              local.get 0
              i32.load offset=40
              local.get 8
              i32.const 12
              i32.add
              call $fn_365
              local.tee 5
              i32.store offset=40
              local.get 8
              i32.load offset=12
              local.tee 3
              br_if 3 (;@2;)
              local.get 1
              i32.const 3
              i32.shl
              local.set 3
              local.get 4
              i32.const 3
              i32.shl
              local.tee 4
              if  ;; label = @6
                local.get 3
                local.get 5
                i32.add
                local.get 4
                local.get 5
                i32.add
                local.get 4
                memory.copy
              end
              local.get 0
              local.get 0
              i32.load offset=40
              local.get 3
              i32.add
              i32.store offset=44
            end
            local.get 0
            local.get 1
            i32.store offset=4
          end
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=40
            br_if 0 (;@4;)
            local.get 1
            i32.const 1
            i32.shl
            local.tee 4
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              i32.const 6
              local.set 3
              local.get 0
              i32.const 0
              i32.store offset=40
              br 3 (;@2;)
            end
            block  ;; label = @5
              local.get 4
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 4
                br 1 (;@5;)
              end
              local.get 4
              i32.const 268435455
              i32.gt_u
              if  ;; label = @6
                i32.const 10
                local.set 3
                local.get 0
                i32.const 0
                i32.store offset=40
                br 4 (;@2;)
              end
              local.get 0
              i32.load
              local.tee 4
              local.get 1
              i32.const 4
              i32.shl
              local.tee 1
              local.get 4
              i32.load offset=4
              call_indirect (type 3)
              local.tee 4
              i32.eqz
              if  ;; label = @6
                i32.const 64
                local.set 3
                local.get 0
                i32.const 0
                i32.store offset=40
                br 4 (;@2;)
              end
              local.get 1
              if  ;; label = @6
                local.get 4
                i32.const 0
                local.get 1
                memory.fill
              end
              local.get 0
              i32.load offset=4
              local.set 1
            end
            local.get 0
            i32.const 1
            i32.store8 offset=16
            local.get 0
            local.get 4
            i32.store offset=40
            local.get 0
            local.get 4
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.tee 5
            i32.store offset=44
            i32.const 0
            local.set 1
            i32.const 0
            local.set 3
            local.get 0
            local.get 0
            i32.load offset=24
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 7
              local.get 0
              i32.load16_u offset=22
              i32.const 3
              i32.shl
              i32.add
            else
              i32.const 0
            end
            i32.store offset=60
            local.get 0
            local.get 0
            i32.load offset=28
            local.tee 3
            if (result i32)  ;; label = @5
              local.get 3
              local.get 0
              i32.load16_u offset=22
              i32.add
            else
              i32.const 0
            end
            i32.store offset=64
            local.get 0
            local.get 0
            i32.load offset=32
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              local.get 0
              i32.load16_u offset=20
              i32.const 1
              i32.shl
              i32.add
            else
              i32.const 0
            end
            i32.store offset=68
            local.get 0
            local.get 5
            local.get 0
            i32.load16_u offset=22
            i32.const 3
            i32.shl
            local.tee 1
            i32.add
            i32.store offset=80
            local.get 0
            local.get 1
            local.get 4
            i32.add
            i32.store offset=76
          end
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=56
            local.get 2
            local.get 0
            i32.load16_u offset=20
            i32.add
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=8
            local.tee 2
            i32.gt_u
            if  ;; label = @5
              local.get 1
              i32.const 65535
              i32.gt_u
              if  ;; label = @6
                i32.const 10
                local.set 3
                br 4 (;@2;)
              end
              local.get 0
              local.get 6
              i32.const 2
              local.get 2
              i32.const 65535
              local.get 1
              local.get 2
              i32.const 1
              i32.shr_u
              local.get 2
              i32.add
              local.tee 2
              local.get 1
              local.get 2
              i32.gt_u
              select
              i32.const 3
              i32.add
              local.tee 1
              i32.const -4
              i32.and
              local.get 1
              i32.const 65535
              i32.gt_u
              select
              local.tee 1
              local.get 0
              i32.load offset=32
              local.get 8
              i32.const 12
              i32.add
              call $fn_365
              i32.store offset=32
              local.get 8
              i32.load offset=12
              local.tee 3
              br_if 3 (;@2;)
              local.get 0
              local.get 1
              i32.store offset=8
              br 1 (;@4;)
            end
            i32.const 0
            local.set 3
            local.get 9
            br_if 3 (;@1;)
          end
          i32.const 0
          local.set 4
          i32.const 0
          local.set 1
          local.get 0
          local.get 0
          i32.load offset=24
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
            local.get 0
            i32.load16_u offset=22
            i32.const 3
            i32.shl
            i32.add
          else
            i32.const 0
          end
          i32.store offset=60
          local.get 0
          local.get 0
          i32.load offset=28
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 1
            local.get 0
            i32.load16_u offset=22
            i32.add
          else
            i32.const 0
          end
          i32.store offset=64
          i32.const 0
          local.set 3
          local.get 0
          local.get 0
          i32.load offset=32
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 1
            local.get 0
            i32.load16_u offset=20
            i32.const 1
            i32.shl
            i32.add
          else
            i32.const 0
          end
          i32.store offset=68
          local.get 0
          i32.load8_u offset=16
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 0
          i32.load16_u offset=22
          i32.const 3
          i32.shl
          local.tee 1
          local.get 0
          i32.load offset=40
          i32.add
          i32.store offset=76
          local.get 0
          local.get 0
          i32.load offset=44
          local.get 1
          i32.add
          i32.store offset=80
          br 2 (;@1;)
        end
        local.get 0
        i32.const 0
        i32.store offset=40
      end
      local.get 0
      i32.load
      local.set 1
      local.get 0
      i32.load offset=24
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      i32.load offset=28
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i32.load offset=32
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=32
      local.get 0
      i32.load offset=40
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 0
      i32.load offset=52
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=44
      local.get 0
      i64.const 0
      i64.store offset=48 align=4
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      i32.const 0
      i32.store offset=36
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load offset=52
      i32.store offset=88
      local.get 0
      local.get 0
      v128.load offset=36 align=4
      v128.store offset=72 align=4
      local.get 0
      local.get 0
      v128.load offset=20 align=4
      v128.store offset=56 align=4
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 728
  ;; Public source: skcpu::Draw::Draw() | src/core/SkDraw.cpp | match: likely
  (func $fn_728 (type 1) (param i32) (result i32)
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 916276
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0
    i64.const 0
    i64.store offset=36 align=4
    local.get 0
    i32.const 1391
    i32.store offset=32
    local.get 0)
  ;; Function 729
  ;; Public source: SkPath::PeekErrorSingleton() | src/core/SkPath.cpp | match: likely
  ;; Direct callers in the API: pencil_path_make_oval
  (func $fn_729 (type 19) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      i32.const 1853324
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853324
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8 offset=80
      local.get 0
      local.get 0
      i32.load offset=80
      i32.store offset=24
      local.get 0
      i32.const 0
      i32.store8 offset=64
      local.get 0
      i32.const 0
      i32.store8 offset=60
      local.get 0
      i32.const 0
      i32.store8 offset=56
      local.get 0
      i64.const 0
      i64.store offset=100 align=4
      local.get 0
      i64.const 0
      i64.store offset=92 align=4
      local.get 0
      i64.const 0
      i64.store offset=84 align=4
      local.get 0
      i64.const 0
      i64.store offset=48
      local.get 0
      i64.const 0
      i64.store offset=40
      local.get 0
      i64.const 0
      i64.store offset=32
      local.get 0
      local.get 0
      v128.load offset=64 align=4
      v128.store offset=8 align=8
      local.get 0
      local.get 0
      i64.load offset=56 align=4
      i64.store
      local.get 0
      i32.const 108
      i32.add
      local.tee 1
      local.get 0
      i32.const 48
      i32.add
      local.get 0
      i32.const 40
      i32.add
      local.get 0
      i32.const 32
      i32.add
      local.get 0
      i32.const 8
      i32.add
      local.get 0
      call $fn_2122
      local.get 0
      i32.load offset=108
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=108
      local.get 1
      call $fn_217
      drop
      i32.const 1853320
      local.get 2
      i32.store
      i32.const 1853324
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853320
    i32.load
    local.get 0
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 730
  ;; Public source: SkPath::isFinite() const | src/core/SkPath.cpp | match: exact
  ;; Direct callers in the API: pencil_path_make_as_winding
  (func $fn_730 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    call $fn_729
    i32.ne)
  ;; Function 731
  (func $fn_731 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      i32.load
      local.set 2
      local.get 0
      local.get 3
      i32.store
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
      call $fn_566
      call $free
    end
    local.get 0
    local.get 1
    i32.load16_u offset=4
    i32.store16 offset=4)
  ;; Function 732
  ;; Public source: SkGlyph::rowBytes() const | src/core/SkGlyph.cpp | match: exact
  (func $fn_732 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load16_u
    local.set 1
    i32.const 1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=28
              br_table 0 (;@5;) 4 (;@1;) 4 (;@1;) 3 (;@2;) 1 (;@4;) 4 (;@1;) 2 (;@3;)
            end
            local.get 1
            i32.const 7
            i32.add
            i32.const 3
            i32.shr_u
            return
          end
          local.get 1
          i32.const 1
          i32.shl
          return
        end
        unreachable
      end
      i32.const 4
      local.set 2
    end
    local.get 1
    local.get 2
    i32.mul)
  ;; Function 733
  (func $fn_733 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          call $fn_269
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 2
              local.get 0
              i32.load offset=4
              i32.le_s
              br_if 1 (;@4;)
            end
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
          br_if 0 (;@3;)
          local.get 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=4
          i32.gt_s
          br_if 2 (;@1;)
          local.get 0
          i32.load
          local.get 2
          i32.const 52
          i32.mul
          i32.add
          i32.const 52
          i32.sub
          local.tee 0
          br_if 1 (;@2;)
        end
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
        block  ;; label = @3
          i32.const 1853416
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1853416
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 52
          call $allocate_or_abort_207
          local.tee 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 0
          i32.store offset=48
          local.get 0
          i64.const 4647714815446351872
          i64.store offset=40 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 0
          i64.const 4575657221408423936
          i64.store offset=32 align=4
          i32.const 1853412
          local.get 0
          i32.store
          i32.const 1853416
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1853412
        i32.load
        local.set 0
      end
      local.get 0
      return
    end
    unreachable)
  ;; Function 734
  ;; Public source: SkBinaryWriteBuffer::writeBool(bool) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1226, 1229, 1231, 1234
  (func $fn_734 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=48
    local.tee 3
    i32.const 4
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
    i32.store)
  ;; Function 735
  ;; Public source: SkWBuffer::writeNoSizeCheck(void const*, unsigned long) | src/core/SkBuffer.cpp | match: exact
  ;; Direct call path from pencil_path_write_to_memory
  (func $via_path_write_to_memory_735 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      local.tee 3
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      local.get 2
      memory.copy
    end
    local.get 0
    local.get 0
    i32.load offset=4
    local.get 2
    i32.add
    i32.store offset=4)
  ;; Function 736
  (func $fn_736 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      local.get 1
      i32.sub
      i32.const 5
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 6
      local.get 0
      i32.load8_s offset=11
      local.tee 4
      local.get 4
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.ne
      if  ;; label = @2
        local.get 1
        local.set 5
        local.get 2
        local.set 4
        loop  ;; label = @3
          local.get 5
          local.get 4
          i32.const 4
          i32.sub
          local.tee 4
          i32.ge_u
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.load
            local.set 6
            local.get 5
            local.get 4
            i32.load
            i32.store
            local.get 4
            local.get 6
            i32.store
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.load offset=4
        local.set 6
        local.get 0
        i32.load8_u offset=11
        local.set 4
      end
      local.get 0
      i32.load
      local.get 0
      local.get 4
      i32.extend8_s
      i32.const 0
      i32.lt_s
      local.tee 0
      select
      local.tee 5
      local.get 6
      local.get 4
      local.get 0
      select
      i32.add
      local.set 6
      local.get 2
      i32.const 4
      i32.sub
      local.set 0
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load8_u
            local.tee 2
            i32.const 1
            i32.sub
            local.set 4
            local.get 0
            local.get 1
            i32.le_u
            br_if 0 (;@4;)
            local.get 4
            i32.const 255
            i32.and
            i32.const 125
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.load
              local.get 2
              i32.ne
              br_if 3 (;@2;)
            end
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 5
            local.get 6
            local.get 5
            i32.sub
            i32.const 1
            i32.gt_s
            i32.add
            local.set 5
            br 1 (;@3;)
          end
        end
        local.get 4
        i32.const 255
        i32.and
        i32.const 125
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        i32.load
        i32.const 1
        i32.sub
        local.get 2
        i32.lt_u
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 4
      i32.store
    end)
  ;; Function 737
  ;; Public source: pad | match: close
  (func $fn_737 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 73728
      i32.and
      br_if 0 (;@1;)
      local.get 5
      local.get 1
      local.get 2
      local.get 3
      i32.sub
      local.tee 3
      i32.const 256
      local.get 3
      i32.const 256
      i32.lt_u
      local.tee 1
      select
      call $fn_1404
      local.get 1
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.const 256
          call $fn_703
          local.get 3
          i32.const 256
          i32.sub
          local.tee 3
          i32.const 255
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 5
      local.get 3
      call $fn_703
    end
    local.get 5
    i32.const 256
    i32.add
    global.set 0)
  ;; Function 738
  ;; Public source: sinf | match: exact
  ;; Inferred from instructions and callers
  (func $sin_f32_738 (type 52) (param $radians f32) (result f32)
    (local f64 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get $radians
      i32.reinterpret_f32
      local.tee 3
      i32.const 2147483647
      i32.and
      local.tee 2
      i32.const 1061752794
      i32.le_u
      if  ;; label = @2
        local.get 2
        i32.const 964689920
        i32.lt_u
        br_if 1 (;@1;)
        local.get $radians
        f64.promote_f32
        call $fn_1060
        local.set $radians
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1081824209
      i32.le_u
      if  ;; label = @2
        local.get $radians
        f64.promote_f32
        local.set 1
        local.get 2
        i32.const 1075235811
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 1
            f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
            f64.add
            call $fn_1061
            f32.neg
            local.set $radians
            br 3 (;@1;)
          end
          local.get 1
          f64.const -0x1.921fb54442d18p+0 (;=-1.5708;)
          f64.add
          call $fn_1061
          local.set $radians
          br 2 (;@1;)
        end
        f64.const -0x1.921fb54442d18p+1 (;=-3.14159;)
        f64.const 0x1.921fb54442d18p+1 (;=3.14159;)
        local.get 3
        i32.const 0
        i32.ge_s
        select
        local.get 1
        f64.add
        f64.neg
        call $fn_1060
        local.set $radians
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1088565717
      i32.le_u
      if  ;; label = @2
        local.get 2
        i32.const 1085271519
        i32.le_u
        if  ;; label = @3
          local.get $radians
          f64.promote_f32
          local.set 1
          local.get 3
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 1
            f64.const 0x1.2d97c7f3321d2p+2 (;=4.71239;)
            f64.add
            call $fn_1061
            local.set $radians
            br 3 (;@1;)
          end
          local.get 1
          f64.const -0x1.2d97c7f3321d2p+2 (;=-4.71239;)
          f64.add
          call $fn_1061
          f32.neg
          local.set $radians
          br 2 (;@1;)
        end
        f64.const 0x1.921fb54442d18p+2 (;=6.28319;)
        f64.const -0x1.921fb54442d18p+2 (;=-6.28319;)
        local.get 3
        i32.const 0
        i32.lt_s
        select
        local.get $radians
        f64.promote_f32
        f64.add
        call $fn_1060
        local.set $radians
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2139095040
      i32.ge_u
      if  ;; label = @2
        local.get $radians
        local.get $radians
        f32.sub
        local.set $radians
        br 1 (;@1;)
      end
      local.get $radians
      local.get 4
      i32.const 8
      i32.add
      call $fn_3663
      local.set 2
      local.get 4
      f64.load offset=8
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 3
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 3 (;@2;) 0 (;@5;)
            end
            local.get 1
            call $fn_1060
            local.set $radians
            br 3 (;@1;)
          end
          local.get 1
          call $fn_1061
          local.set $radians
          br 2 (;@1;)
        end
        local.get 1
        f64.neg
        call $fn_1060
        local.set $radians
        br 1 (;@1;)
      end
      local.get 1
      call $fn_1061
      f32.neg
      local.set $radians
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get $radians)
  ;; Function 739
  ;; Public source: __ashlti3 | match: exact
  (func $fn_739 (type 103) (param i32 i64 i64 i32)
    (local i64)
    block  ;; label = @1
      local.get 3
      i32.const 64
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const -64
        i32.add
        i64.extend_i32_u
        i64.shl
        local.set 2
        i64.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i64.extend_i32_u
      local.tee 4
      i64.shl
      local.get 1
      i32.const 64
      local.get 3
      i32.sub
      i64.extend_i32_u
      i64.shr_u
      i64.or
      local.set 2
      local.get 1
      local.get 4
      i64.shl
      local.set 1
    end
    local.get 0
    local.get 1
    i64.store
    local.get 0
    local.get 2
    i64.store offset=8)
  ;; Function 740
  ;; Public source: SkPaintToGrPaint(skgpu::ganesh::SurfaceDrawContext*, SkPaint const&, SkMatrix const&, GrPaint*) | src/gpu/ganesh/SkGr.cpp | match: exact
  (func $fn_740 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store8 offset=12
    local.get 4
    i32.const 0
    i32.store8 offset=8
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    i32.const 8
    i32.add
    i32.const 0
    local.get 3
    call $fn_3719
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 741
  ;; Public source: GrProgramInfo::GrProgramInfo(GrCaps const&, GrSurfaceProxyView const&, bool, GrPipeline const*, GrUserStencilSettings const*, GrGeometryProcessor const*, GrPrimitiveType, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/GrProgramInfo.cpp | match: exact
  (func $fn_741 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 2
    i32.load
    local.tee 10
    if (result i32)  ;; label = @1
      local.get 10
      local.get 10
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_u offset=5
    i32.const 0
    i32.ne
    i32.store8 offset=4
    local.get 0
    i32.const 8
    i32.add
    local.get 2
    i32.load
    i32.const 16
    i32.add
    call $fn_841
    local.set 11
    local.get 0
    local.get 2
    i32.load offset=4
    i32.store offset=112
    local.get 0
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 2
      i32.load
      local.tee 10
      if (result i32)  ;; label = @2
        local.get 10
        local.get 10
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.tee 10
      local.get 10
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load8_u offset=12
      i32.const 16
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 2
      i32.load
      local.tee 10
      if (result i32)  ;; label = @2
        local.get 10
        local.get 10
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      i32.load8_s offset=4
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        i32.const 1
        local.get 2
        i32.load
        local.tee 10
        if (result i32)  ;; label = @3
          local.get 10
          local.get 10
          i32.load
          i32.load offset=12
          call_indirect (type 1)
        else
          i32.const 0
        end
        br_if 1 (;@1;)
        drop
      end
      local.get 2
      i32.load
      local.tee 10
      if (result i32)  ;; label = @2
        local.get 10
        local.get 10
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      i32.load8_u offset=4
      i32.const 1
      i32.eq
    end
    i32.store8 offset=116
    local.get 2
    i32.load
    local.tee 2
    if (result i32)  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 2
    local.get 0
    local.get 9
    i32.store offset=144
    local.get 0
    local.get 8
    i32.store offset=140
    local.get 0
    local.get 7
    i32.store8 offset=136
    local.get 0
    local.get 6
    i32.store offset=132
    local.get 0
    local.get 5
    i32.store offset=128
    local.get 0
    local.get 4
    i32.store offset=124
    local.get 0
    local.get 2
    i32.store offset=120
    local.get 0
    local.get 2
    i32.store
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 11
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 3)
      local.tee 2
      local.get 1
      i32.load offset=60
      local.tee 1
      local.get 1
      local.get 2
      i32.gt_s
      select
      i32.store
    end
    local.get 0)
  ;; Function 742
  ;; Public source: GrPixmapBase<void, GrPixmap>::GrPixmapBase(GrImageInfo, void*, unsigned long) | src/gpu/ganesh/Device.cpp (shared by several files) | match: close
  (func $fn_742 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    call $fn_347
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.load offset=16
    local.tee 3
    i32.const 37
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 0
          i32.load offset=24
          local.get 3
          i32.const 2
          i32.shl
          i32.const 860092
          i32.add
          i32.load
          i32.mul
          i32.ge_u
          br_if 1 (;@2;)
        end
        local.get 4
        i32.const 0
        i32.store offset=40
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=24 align=8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 4
        i32.const 16
        i32.add
        local.tee 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 4
        i32.const 0
        i32.store offset=40
        local.get 0
        local.get 4
        i64.load offset=8
        i64.store align=4
        local.get 1
        local.get 2
        call $fn_1422
        local.get 4
        i32.load offset=40
        local.set 3
        local.get 4
        i32.const 0
        i32.store offset=40
        local.get 0
        i32.load offset=32
        local.set 1
        local.get 0
        local.get 3
        i32.store offset=32
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 3
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=8
              local.get 3
              call_indirect (type 2)
            end
            local.get 1
            call $free
          end
          local.get 4
          i32.load offset=40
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
          i32.load offset=4
          local.tee 3
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 3
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 2
        call $fn_251
      end
      local.get 4
      i32.const 48
      i32.add
      global.set 0
      local.get 0
      return
    end
    unreachable)
  ;; Function 743
  ;; Public source: GrColorSpaceXformEffect::onMakeProgramImpl() const::Impl::~Impl() | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  ;; Initial table slot: 7072, 7082, 7092, 7101, 7110, 7119, 7138, 7158, 7168, 7760, 7769, 7779, 7933, 8029, 8039, 8555, 8564
  (func $fn_743 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 2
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
    i32.load8_u offset=16
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_209
    drop
    local.get 0
    call $free)
  ;; Function 744
  ;; Public source: GrSurface::RefCntedReleaseProc::~RefCntedReleaseProc() | src/gpu/ganesh/GrSurface.cpp | match: likely
  (func $fn_744 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    local.get 1
    i32.load offset=72
    i32.const 1
    i32.add
    i32.store offset=72
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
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
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load offset=24
          local.get 1
          i32.load8_u offset=28
          local.get 1
          i32.const 32
          i32.add
          local.get 2
          call_indirect (type 4)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load offset=24
          local.get 1
          i32.const 32
          i32.add
          local.get 2
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load offset=24
          local.get 1
          i32.load8_u offset=28
          local.get 2
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        local.get 2
        call_indirect (type 0)
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=8
    local.tee 1
    local.get 1
    i32.load offset=72
    i32.const 1
    i32.sub
    i32.store offset=72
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
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load offset=24
          local.get 1
          i32.load8_u offset=28
          local.get 1
          i32.const 32
          i32.add
          local.get 2
          call_indirect (type 4)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load offset=24
          local.get 1
          i32.const 32
          i32.add
          local.get 2
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load offset=24
          local.get 1
          i32.load8_u offset=28
          local.get 2
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        local.get 2
        call_indirect (type 0)
      end
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 745
  ;; Public source: SkPDFUtils::ColorToDecimalF(float, char (&) [6]) | src/pdf/SkPDFUtils.cpp | match: exact
  (func $fn_745 (type 82) (param f32 i32) (result i32)
    (local i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      f32.const 0x1.388p+13 (;=10000;)
      f32.mul
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 0
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 0
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 0
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 0
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 2
      i32.const 10000
      i32.sub
      i32.const -10000
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 49
        i32.const 48
        local.get 2
        i32.const 0
        i32.gt_s
        select
        i32.store8
        i32.const 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 46
      i32.store8
      local.get 1
      local.get 2
      i32.const 65535
      i32.and
      local.tee 2
      i32.const 10
      i32.rem_u
      local.tee 3
      i32.const 48
      i32.or
      i32.store8 offset=4
      local.get 1
      local.get 2
      i32.const 1000
      i32.div_u
      i32.const 48
      i32.or
      i32.store8 offset=1
      local.get 1
      local.get 2
      i32.const 10
      i32.div_u
      i32.const 10
      i32.rem_u
      local.tee 4
      i32.const 48
      i32.or
      i32.store8 offset=3
      local.get 1
      local.get 2
      i32.const 100
      i32.div_u
      i32.const 255
      i32.and
      i32.const 10
      i32.rem_u
      local.tee 2
      i32.const 48
      i32.or
      i32.store8 offset=2
      i32.const 5
      local.get 3
      br_if 0 (;@1;)
      drop
      i32.const 4
      local.get 4
      br_if 0 (;@1;)
      drop
      i32.const 3
      i32.const 2
      local.get 2
      select
    end
    local.tee 2
    local.get 1
    i32.add
    i32.const 0
    i32.store8
    local.get 2)
  ;; Function 746
  ;; Public source: SkDQuad::RootsValidT(double, double, double, double*) | src/pathops/SkPathOpsQuad.cpp | match: exact
  (func $fn_746 (type 104) (param f64 f64 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 f64 f64)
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
              local.get 0
              f64.const 0x0p+0 (;=0;)
              f64.eq
              if  ;; label = @6
                local.get 1
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                i32.eqz
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 2
              local.get 0
              f64.div
              local.set 9
              local.get 1
              local.get 0
              local.get 0
              f64.add
              f64.div
              local.set 10
              local.get 0
              f64.abs
              f64.const 0x1p-23 (;=1.19209e-07;)
              f64.lt
              i32.eqz
              br_if 1 (;@4;)
              local.get 10
              f64.abs
              f64.const 0x1p+23 (;=8.38861e+06;)
              f64.gt
              local.get 9
              f64.abs
              f64.const 0x1p+23 (;=8.38861e+06;)
              f64.gt
              i32.or
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              f64.abs
              f64.const 0x1p-23 (;=1.19209e-07;)
              f64.lt
              br_if 2 (;@3;)
            end
            local.get 5
            local.get 2
            f64.neg
            local.get 1
            f64.div
            f64.store
            i32.const 1
            local.set 6
            br 2 (;@2;)
          end
          local.get 10
          local.get 10
          f64.mul
          local.tee 0
          local.get 9
          call $fn_946
          local.set 4
          block  ;; label = @4
            local.get 0
            local.get 9
            f64.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            br_if 0 (;@4;)
            i32.const 0
            local.set 4
            br 3 (;@1;)
          end
          local.get 5
          local.get 0
          local.get 9
          f64.sub
          f64.sqrt
          f64.const 0x0p+0 (;=0;)
          local.get 0
          local.get 9
          f64.gt
          select
          local.tee 0
          local.get 10
          f64.sub
          local.tee 1
          f64.store
          local.get 5
          local.get 0
          f64.neg
          local.get 10
          f64.sub
          local.tee 0
          f64.store offset=8
          i32.const 1
          i32.const 2
          local.get 1
          local.get 0
          call $fn_946
          select
          local.set 6
          br 1 (;@2;)
        end
        local.get 5
        i64.const 0
        i64.store
        i32.const 1
        local.set 6
        local.get 2
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.tee 0
          f64.const -0x1p-23 (;=-1.19209e-07;)
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          f64.const 0x1.000002p+0 (;=1;)
          f64.lt
          i32.eqz
          br_if 0 (;@3;)
          f64.const 0x0p+0 (;=0;)
          f64.const 0x1p+0 (;=1;)
          local.get 0
          local.get 0
          f64.const 0x1.fffffcp-1 (;=1;)
          f64.gt
          select
          local.get 0
          f64.const 0x1p-23 (;=1.19209e-07;)
          f64.lt
          select
          local.set 0
          i32.const 0
          local.set 8
          local.get 4
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.get 8
              i32.const 3
              i32.shl
              i32.add
              f64.load
              local.get 0
              f64.sub
              f64.abs
              f64.const 0x1p-23 (;=1.19209e-07;)
              f64.lt
              br_if 2 (;@3;)
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.get 0
          f64.store
          local.get 4
          i32.const 1
          i32.add
          local.set 4
        end
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 747
  ;; Public source: SkDLine::nearPoint(SkDPoint const&, bool*) const | src/pathops/SkPathOpsLine.cpp | match: exact
  (func $fn_747 (type 122) (param i32 i32 i32) (result f64)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f32 f32)
    block  ;; label = @1
      local.get 0
      f64.load
      local.tee 6
      local.get 0
      f64.load offset=16
      f64.ne
      br_if 0 (;@1;)
      local.get 1
      f64.load
      f32.demote_f64
      local.get 6
      f32.demote_f64
      call $fn_809
      br_if 0 (;@1;)
      f64.const -0x1p+0 (;=-1;)
      return
    end
    local.get 0
    f64.load offset=8
    local.tee 7
    local.get 0
    f64.load offset=24
    local.tee 4
    f64.eq
    if  ;; label = @1
      local.get 1
      f64.load offset=8
      f32.demote_f64
      local.get 7
      f32.demote_f64
      call $fn_809
      i32.eqz
      if  ;; label = @2
        f64.const -0x1p+0 (;=-1;)
        return
      end
      local.get 0
      f64.load offset=8
      local.set 7
      local.get 0
      f64.load offset=24
      local.set 4
    end
    f64.const -0x1p+0 (;=-1;)
    local.set 14
    block  ;; label = @1
      f64.const 0x0p+0 (;=0;)
      local.get 0
      f64.load offset=16
      local.tee 3
      local.get 0
      f64.load
      local.tee 10
      f64.sub
      local.tee 12
      local.get 1
      f64.load
      local.tee 15
      local.get 10
      f64.sub
      f64.mul
      local.get 4
      local.get 7
      f64.sub
      local.tee 13
      local.get 1
      f64.load offset=8
      local.tee 16
      local.get 7
      f64.sub
      f64.mul
      f64.add
      local.tee 11
      f64.sub
      local.get 12
      local.get 12
      f64.mul
      local.get 13
      local.get 13
      f64.mul
      f64.add
      local.tee 8
      local.get 11
      f64.sub
      f64.mul
      f64.const 0x0p+0 (;=0;)
      f64.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.set 9
      block (result f64)  ;; label = @2
        local.get 10
        local.get 11
        local.get 8
        f64.div
        f64.const 0x0p+0 (;=0;)
        local.get 8
        f64.const 0x0p+0 (;=0;)
        f64.ne
        select
        local.tee 5
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 0 (;@2;)
        drop
        local.get 4
        local.set 9
        local.get 3
        local.get 5
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 0 (;@2;)
        drop
        local.get 7
        f64.const 0x1p+0 (;=1;)
        local.get 5
        f64.sub
        local.tee 6
        f64.mul
        local.get 5
        local.get 4
        f64.mul
        f64.add
        local.set 9
        local.get 3
        local.get 5
        f64.mul
        local.get 10
        local.get 6
        f64.mul
        f64.add
      end
      local.set 6
      local.get 13
      f64.abs
      local.tee 11
      local.get 12
      f64.abs
      local.tee 8
      local.get 8
      local.get 11
      f64.lt
      select
      f64.const 0x1.0624dd2f1a9fcp-10 (;=0.001;)
      f64.mul
      local.tee 8
      local.get 4
      f64.abs
      local.tee 4
      local.get 3
      f64.abs
      local.tee 3
      local.get 3
      local.get 4
      f64.lt
      select
      local.get 5
      f64.mul
      local.get 7
      f64.abs
      local.tee 4
      local.get 10
      f64.abs
      local.tee 3
      local.get 3
      local.get 4
      f64.lt
      select
      f64.const 0x1p+0 (;=1;)
      local.get 5
      f64.sub
      f64.mul
      f64.add
      local.tee 3
      local.get 3
      local.get 8
      f64.lt
      select
      local.tee 3
      f32.demote_f64
      local.tee 17
      local.get 3
      local.get 9
      local.get 16
      f64.sub
      local.tee 9
      local.get 9
      f64.mul
      local.get 6
      local.get 15
      f64.sub
      local.tee 6
      local.get 6
      f64.mul
      f64.add
      f64.sqrt
      f64.add
      f32.demote_f64
      local.tee 18
      call $fn_1658
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 17
        local.get 18
        f32.ne
        i32.store8
      end
      f64.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 5
      local.get 5
      f64.const 0x1.ffffffffffff8p-1 (;=1;)
      f64.gt
      select
      local.get 5
      f64.const 0x1p-50 (;=8.88178e-16;)
      f64.lt
      select
      local.set 14
    end
    local.get 14)
  ;; Function 748
  ;; Public source: SkTDPQueue<(anonymous namespace)::RunIteratorQueue::Entry, &(anonymous namespace)::RunIteratorQueue::CompareEntry((anonymous namespace)::RunIteratorQueue::Entry const&, (anonymous namespace)::RunIteratorQueue::Entry const&), (int* (*)((anonymous namespace)::RunIteratorQueue::Entry const&))0>::insert((anonymous namespace)::RunIteratorQueue::Entry) | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  (func $fn_748 (type 41) (param i32 i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.set 5
    local.get 0
    call $fn_238
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load offset=12
    i32.const 3
    i32.shl
    i32.add
    i32.const 8
    i32.sub
    local.get 1
    i64.store align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.ge_s
        br_if 1 (;@1;)
        local.get 5
        i32.const 1
        i32.sub
        i32.const 1
        i32.shr_s
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 4
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.tee 3
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.tee 7
        i32.load
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 6
        local.get 3
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        i32.load
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 2
        i32.ge_u
        if  ;; label = @3
          local.get 2
          local.get 6
          i32.ne
          br_if 1 (;@2;)
          local.get 7
          i32.load offset=4
          local.get 3
          i32.load offset=4
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        local.get 4
        i32.le_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.tee 3
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        local.tee 2
        i64.load align=4
        local.set 1
        local.get 2
        local.get 3
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 2
        i64.load align=4
        i64.store align=4
        local.get 2
        local.get 1
        i64.store align=4
        local.get 5
        i32.const 3
        i32.lt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          local.get 0
          i32.load offset=12
          local.tee 3
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          i32.const 1
          i32.sub
          local.tee 8
          i32.const 1
          i32.shr_s
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 3
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          local.tee 6
          local.get 4
          i32.const 3
          i32.shl
          local.tee 9
          i32.add
          local.tee 10
          i32.load
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 5
          local.get 6
          local.get 2
          i32.const 3
          i32.shl
          local.tee 7
          i32.add
          local.tee 6
          i32.load
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 3
          i32.ge_u
          if  ;; label = @4
            local.get 3
            local.get 5
            i32.ne
            br_if 2 (;@2;)
            local.get 10
            i32.load offset=4
            local.get 6
            i32.load offset=4
            i32.ge_s
            br_if 2 (;@2;)
          end
          local.get 4
          local.get 0
          i32.load offset=12
          local.tee 3
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          local.get 3
          i32.ge_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          local.tee 3
          local.get 9
          i32.add
          local.tee 4
          i64.load align=4
          local.set 1
          local.get 4
          local.get 3
          local.get 7
          i32.add
          local.tee 4
          i64.load align=4
          i64.store align=4
          local.get 4
          local.get 1
          i64.store align=4
          local.get 2
          local.set 4
          local.get 8
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      return
    end
    unreachable)
  ;; Function 749
  ;; Public source: hb_bit_set_t::set(hb_bit_set_t const&, bool) | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: exact
  (func $fn_749 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 24
      i32.add
      local.set 3
      local.get 1
      i32.load offset=28
      local.tee 2
      local.get 0
      i32.load offset=28
      i32.gt_u
      if  ;; label = @2
        local.get 2
        i32.const 3
        i32.lt_u
        local.get 3
        i32.load
        local.get 2
        i32.lt_u
        i32.and
        local.set 4
      end
      block  ;; label = @2
        local.get 3
        local.get 2
        i32.const 0
        local.get 2
        i32.const 0
        i32.gt_s
        select
        local.tee 5
        local.get 4
        call $fn_1187
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.store offset=28
          local.get 0
          i32.const 12
          i32.add
          local.tee 2
          local.get 5
          i32.const 0
          call $fn_388
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.const 0
        local.get 1
        i32.const 0
        i32.gt_s
        select
        local.tee 1
        local.get 4
        call $fn_1187
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=28
        end
        local.get 0
        i32.const 0
        i32.store8
        return
      end
      local.get 0
      local.get 5
      i32.store offset=16
      local.get 0
      local.get 1
      i32.load offset=4
      i32.store offset=4
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.const -1
        i32.xor
        i32.store
      end
      local.get 2
      i32.const 0
      i32.const 0
      call $fn_388
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=16
      end
      local.get 2
      local.get 1
      i32.load offset=16
      i32.const 1
      call $fn_388
      drop
      local.get 2
      i32.load
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=16
        local.get 0
        local.get 1
        i32.load offset=16
        local.tee 4
        i32.const 3
        i32.shl
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 0
            i32.load offset=20
            local.get 1
            i32.load offset=20
            local.get 2
            memory.copy
          end
          local.get 0
          i32.load offset=16
        else
          i32.const 0
        end
        local.get 4
        i32.add
        i32.store offset=16
      end
      local.get 3
      i32.load
      local.tee 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.const -1
        i32.xor
        i32.store
      end
      local.get 3
      i32.const 0
      i32.const 0
      call $fn_1187
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=28
      end
      local.get 3
      local.get 1
      i32.load offset=28
      i32.const 1
      call $fn_1187
      drop
      local.get 3
      i32.load
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      local.get 1
      i32.load offset=28
      local.tee 2
      i32.const 72
      i32.mul
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.get 1
          i32.load offset=32
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load offset=28
      else
        i32.const 0
      end
      local.get 2
      i32.add
      i32.store offset=28
    end)
  ;; Function 750
  ;; Public source: utext_current32 | third_party/externals/icu/source/common/utext.cpp | match: close
  (func $fn_750 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 0
    i32.load offset=40
    local.tee 1
    local.get 0
    i32.load offset=44
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i64.load offset=16
      i32.const 1
      local.get 0
      i32.load offset=52
      i32.load offset=24
      call_indirect (type 35)
      i32.eqz
      if  ;; label = @2
        i32.const -1
        return
      end
      local.get 0
      i32.load offset=40
      local.set 1
    end
    local.get 0
    i32.load offset=48
    local.tee 2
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
    if  ;; label = @1
      local.get 3
      return
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=44
        i32.lt_s
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.set 1
          br 1 (;@2;)
        end
        i32.const 0
        local.set 1
        local.get 0
        local.get 0
        i64.load offset=16
        local.tee 4
        i32.const 1
        local.get 0
        i32.load offset=52
        i32.load offset=24
        call_indirect (type 35)
        if  ;; label = @3
          local.get 0
          i32.load offset=48
          local.get 0
          i32.load offset=40
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.set 1
        end
        local.get 0
        local.get 4
        i32.const 0
        local.get 0
        i32.load offset=52
        i32.load offset=24
        call_indirect (type 35)
        local.set 2
        local.get 0
        local.get 0
        i32.load offset=44
        i32.const 1
        i32.sub
        i32.store offset=40
        i32.const -1
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 3
      i32.const 10
      i32.shl
      local.get 1
      i32.add
      i32.const 56613888
      i32.sub
      local.get 3
      local.get 1
      i32.const 64512
      i32.and
      i32.const 56320
      i32.eq
      select
    end)
  ;; Function 751
  ;; Public source: SkReadBuffer::readArray(void*, unsigned long, unsigned long) | src/core/SkReadBuffer.cpp | match: exact
  (func $fn_751 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load8_u offset=97
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 5
        i32.const 3
        i32.and
        i32.eqz
        local.get 0
        i32.load offset=4
        local.tee 7
        local.get 5
        i32.sub
        i32.const 3
        i32.gt_u
        i32.and
        local.tee 8
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 5
        i32.load
        local.set 6
        local.get 0
        local.get 5
        i32.const 4
        i32.add
        i32.store
        i32.const 0
        local.set 4
      end
      block  ;; label = @2
        local.get 2
        local.get 6
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      i32.const 0
      local.set 5
      block  ;; label = @2
        local.get 2
        local.get 6
        i32.ne
        local.get 4
        i32.or
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=97
        local.set 4
        block  ;; label = @3
          i32.const -1
          local.get 2
          i64.extend_i32_u
          local.get 3
          i64.extend_i32_u
          i64.mul
          local.tee 9
          i32.wrap_i64
          local.get 9
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          select
          local.tee 3
          local.get 3
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.tee 6
          i32.le_u
          br_if 0 (;@3;)
          local.get 4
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
          i32.const 0
          return
        end
        block  ;; label = @3
          local.get 0
          i32.load
          local.tee 2
          i32.const 3
          i32.and
          i32.eqz
          local.get 6
          local.get 0
          i32.load offset=4
          local.tee 7
          local.get 2
          i32.sub
          i32.le_u
          i32.and
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store8 offset=97
          local.get 0
          local.get 7
          i32.store
          i32.const 0
          return
        end
        local.get 4
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 6
        i32.add
        i32.store
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 5
        local.get 3
        i32.eqz
        local.tee 0
        br_if 0 (;@2;)
        local.get 0
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        local.get 3
        memory.copy
      end
      local.get 5
      return
    end
    local.get 0
    i32.const 1
    i32.store8 offset=97
    local.get 0
    local.get 7
    i32.store
    i32.const 0)
  ;; Function 752
  ;; Direct callers in the API: pencil_canvas_read_pixels, pencil_canvas_write_pixels, pencil_image_read_pixels
  (func $fn_752 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 5
    i32.load
    local.set 6
    local.get 5
    i32.const 0
    i32.store
    local.get 0
    local.get 6
    i32.store
    local.get 0
    local.get 1
    i64.extend_i32_u
    local.get 2
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=12 align=4
    local.get 0
    local.get 3
    i64.extend_i32_u
    local.get 4
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=4 align=4)
  ;; Function 753
  ;; Public source: SkPaint::setColorFilter(sk_sp<SkColorFilter>) | src/core/SkPaint.cpp | match: likely
  ;; Direct callers in the API: pencil_paint_set_color_filter
  (func $fn_753 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=12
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
    end)
  ;; Function 754
  ;; Public source: GrStyle::initPathEffect(sk_sp<SkPathEffect>) | src/gpu/ganesh/GrStyle.cpp | match: likely
  (func $fn_754 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      local.get 2
      i32.load
      i32.load offset=40
      call_indirect (type 2)
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=12
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          call $fn_263
          i32.const -3
          i32.and
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          i32.const 1
          i32.store offset=20
          local.get 0
          i32.load offset=28
          local.set 2
          local.get 3
          i32.load offset=4
          local.tee 4
          local.get 0
          i32.load offset=52
          i32.ne
          if (result i32)  ;; label = @4
            local.get 0
            i32.const 32
            i32.add
            local.tee 5
            local.get 2
            i32.ne
            if  ;; label = @5
              local.get 2
              call $free_if_nonzero_208
            end
            block (result i32)  ;; label = @5
              local.get 4
              i32.const 6
              i32.ge_s
              if  ;; label = @6
                local.get 4
                i32.const 4
                call $fn_277
                br 1 (;@5;)
              end
              local.get 5
              i32.const 0
              local.get 4
              i32.const 0
              i32.gt_s
              select
            end
            local.set 2
            local.get 0
            local.get 4
            i32.store offset=52
            local.get 0
            local.get 2
            i32.store offset=28
            local.get 3
            i32.load offset=4
          else
            local.get 4
          end
          i32.const 2
          i32.shl
          local.tee 4
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.load
            local.get 4
            memory.copy
          end
          local.get 0
          local.get 3
          f32.load offset=8
          f32.store offset=24
          local.get 1
          i32.load
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=16
          local.set 1
          local.get 0
          local.get 2
          i32.store offset=16
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 0
        i32.load offset=16
        local.set 1
        local.get 0
        local.get 2
        i32.store offset=16
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 755
  ;; Public source: SkKnownRuntimeEffects::GetKnownRuntimeEffect(SkKnownRuntimeEffects::StableKey) | src/core/SkKnownRuntimeEffects.cpp | match: likely
  ;; Direct callers in the API: pencil_color_filter_make_lerp, pencil_color_filter_make_luma
  (func $fn_755 (type 1) (param i32) (result i32)
    (local i32 i32)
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
                                                                  i32.const 500
                                                                  i32.sub
                                                                  br_table 28 (;@3;) 0 (;@31;) 1 (;@30;) 2 (;@29;) 3 (;@28;) 4 (;@27;) 5 (;@26;) 6 (;@25;) 7 (;@24;) 8 (;@23;) 9 (;@22;) 10 (;@21;) 11 (;@20;) 12 (;@19;) 17 (;@14;) 18 (;@13;) 19 (;@12;) 20 (;@11;) 21 (;@10;) 14 (;@17;) 15 (;@16;) 16 (;@15;) 22 (;@9;) 23 (;@8;) 24 (;@7;) 25 (;@6;) 13 (;@18;) 26 (;@5;) 27 (;@4;) 29 (;@2;)
                                                                end
                                                                block  ;; label = @31
                                                                  i32.const 1854204
                                                                  i32.atomic.load8_u
                                                                  i32.const 1
                                                                  i32.and
                                                                  br_if 0 (;@31;)
                                                                  i32.const 1854204
                                                                  call $fn_215
                                                                  i32.eqz
                                                                  br_if 0 (;@31;)
                                                                  i32.const 1854200
                                                                  i32.const 4
                                                                  i32.const 501
                                                                  call $fn_1751
                                                                  i32.store
                                                                  i32.const 1854204
                                                                  i32.const 257
                                                                  i32.store16 align=1
                                                                end
                                                                i32.const 1854200
                                                                i32.load
                                                                return
                                                              end
                                                              block  ;; label = @30
                                                                i32.const 1854212
                                                                i32.atomic.load8_u
                                                                i32.const 1
                                                                i32.and
                                                                br_if 0 (;@30;)
                                                                i32.const 1854212
                                                                call $fn_215
                                                                i32.eqz
                                                                br_if 0 (;@30;)
                                                                i32.const 1854208
                                                                i32.const 8
                                                                i32.const 502
                                                                call $fn_1751
                                                                i32.store
                                                                i32.const 1854212
                                                                i32.const 257
                                                                i32.store16 align=1
                                                              end
                                                              i32.const 1854208
                                                              i32.load
                                                              return
                                                            end
                                                            block  ;; label = @29
                                                              i32.const 1854220
                                                              i32.atomic.load8_u
                                                              i32.const 1
                                                              i32.and
                                                              br_if 0 (;@29;)
                                                              i32.const 1854220
                                                              call $fn_215
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              i32.const 1854216
                                                              i32.const 12
                                                              i32.const 503
                                                              call $fn_1751
                                                              i32.store
                                                              i32.const 1854220
                                                              i32.const 257
                                                              i32.store16 align=1
                                                            end
                                                            i32.const 1854216
                                                            i32.load
                                                            return
                                                          end
                                                          block  ;; label = @28
                                                            i32.const 1854228
                                                            i32.atomic.load8_u
                                                            i32.const 1
                                                            i32.and
                                                            br_if 0 (;@28;)
                                                            i32.const 1854228
                                                            call $fn_215
                                                            i32.eqz
                                                            br_if 0 (;@28;)
                                                            i32.const 1854224
                                                            i32.const 16
                                                            i32.const 504
                                                            call $fn_1751
                                                            i32.store
                                                            i32.const 1854228
                                                            i32.const 257
                                                            i32.store16 align=1
                                                          end
                                                          i32.const 1854224
                                                          i32.load
                                                          return
                                                        end
                                                        block  ;; label = @27
                                                          i32.const 1854236
                                                          i32.atomic.load8_u
                                                          i32.const 1
                                                          i32.and
                                                          br_if 0 (;@27;)
                                                          i32.const 1854236
                                                          call $fn_215
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          i32.const 1854232
                                                          i32.const 20
                                                          i32.const 505
                                                          call $fn_1751
                                                          i32.store
                                                          i32.const 1854236
                                                          i32.const 257
                                                          i32.store16 align=1
                                                        end
                                                        i32.const 1854232
                                                        i32.load
                                                        return
                                                      end
                                                      block  ;; label = @26
                                                        i32.const 1854244
                                                        i32.atomic.load8_u
                                                        i32.const 1
                                                        i32.and
                                                        br_if 0 (;@26;)
                                                        i32.const 1854244
                                                        call $fn_215
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        i32.const 1854240
                                                        i32.const 28
                                                        i32.const 506
                                                        call $fn_1751
                                                        i32.store
                                                        i32.const 1854244
                                                        i32.const 257
                                                        i32.store16 align=1
                                                      end
                                                      i32.const 1854240
                                                      i32.load
                                                      return
                                                    end
                                                    block  ;; label = @25
                                                      i32.const 1854252
                                                      i32.atomic.load8_u
                                                      i32.const 1
                                                      i32.and
                                                      br_if 0 (;@25;)
                                                      i32.const 1854252
                                                      call $fn_215
                                                      i32.eqz
                                                      br_if 0 (;@25;)
                                                      i32.const 1854248
                                                      i32.const 4
                                                      i32.const 507
                                                      call $fn_1750
                                                      i32.store
                                                      i32.const 1854252
                                                      i32.const 257
                                                      i32.store16 align=1
                                                    end
                                                    i32.const 1854248
                                                    i32.load
                                                    return
                                                  end
                                                  block  ;; label = @24
                                                    i32.const 1854260
                                                    i32.atomic.load8_u
                                                    i32.const 1
                                                    i32.and
                                                    br_if 0 (;@24;)
                                                    i32.const 1854260
                                                    call $fn_215
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    i32.const 1854256
                                                    i32.const 8
                                                    i32.const 508
                                                    call $fn_1750
                                                    i32.store
                                                    i32.const 1854260
                                                    i32.const 257
                                                    i32.store16 align=1
                                                  end
                                                  i32.const 1854256
                                                  i32.load
                                                  return
                                                end
                                                block  ;; label = @23
                                                  i32.const 1854268
                                                  i32.atomic.load8_u
                                                  i32.const 1
                                                  i32.and
                                                  br_if 0 (;@23;)
                                                  i32.const 1854268
                                                  call $fn_215
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  i32.const 1854264
                                                  i32.const 12
                                                  i32.const 509
                                                  call $fn_1750
                                                  i32.store
                                                  i32.const 1854268
                                                  i32.const 257
                                                  i32.store16 align=1
                                                end
                                                i32.const 1854264
                                                i32.load
                                                return
                                              end
                                              block  ;; label = @22
                                                i32.const 1854276
                                                i32.atomic.load8_u
                                                i32.const 1
                                                i32.and
                                                br_if 0 (;@22;)
                                                i32.const 1854276
                                                call $fn_215
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                i32.const 1854272
                                                i32.const 16
                                                i32.const 510
                                                call $fn_1750
                                                i32.store
                                                i32.const 1854276
                                                i32.const 257
                                                i32.store16 align=1
                                              end
                                              i32.const 1854272
                                              i32.load
                                              return
                                            end
                                            block  ;; label = @21
                                              i32.const 1854284
                                              i32.atomic.load8_u
                                              i32.const 1
                                              i32.and
                                              br_if 0 (;@21;)
                                              i32.const 1854284
                                              call $fn_215
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              i32.const 1854280
                                              i32.const 20
                                              i32.const 511
                                              call $fn_1750
                                              i32.store
                                              i32.const 1854284
                                              i32.const 257
                                              i32.store16 align=1
                                            end
                                            i32.const 1854280
                                            i32.load
                                            return
                                          end
                                          block  ;; label = @20
                                            i32.const 1854292
                                            i32.atomic.load8_u
                                            i32.const 1
                                            i32.and
                                            br_if 0 (;@20;)
                                            i32.const 1854292
                                            call $fn_215
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            i32.const 1854288
                                            i32.const 28
                                            i32.const 512
                                            call $fn_1750
                                            i32.store
                                            i32.const 1854292
                                            i32.const 257
                                            i32.store16 align=1
                                          end
                                          i32.const 1854288
                                          i32.load
                                          return
                                        end
                                        block  ;; label = @19
                                          i32.const 1854300
                                          i32.atomic.load8_u
                                          i32.const 1
                                          i32.and
                                          br_if 0 (;@19;)
                                          i32.const 1854300
                                          call $fn_215
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          i32.const 1854296
                                          block (result i32)  ;; label = @20
                                            global.get 0
                                            i32.const -64
                                            i32.add
                                            local.tee 0
                                            global.set 0
                                            local.get 0
                                            i64.const 513
                                            i64.store offset=40
                                            local.get 0
                                            i64.const 0
                                            i64.store offset=28 align=4
                                            local.get 0
                                            i32.const 0
                                            i32.store8 offset=24
                                            local.get 0
                                            i32.const 1
                                            i32.store8 offset=36
                                            local.get 0
                                            i32.const 56
                                            i32.add
                                            local.get 0
                                            i32.const 52
                                            i32.add
                                            i32.const 358992
                                            call $fn_236
                                            local.tee 1
                                            local.get 0
                                            i32.const 24
                                            i32.add
                                            call $fn_460
                                            local.get 1
                                            call $fn_209
                                            drop
                                            local.get 0
                                            i32.load offset=56
                                            local.tee 2
                                            if  ;; label = @21
                                              local.get 0
                                              i32.const 0
                                              i32.store offset=56
                                              local.get 0
                                              i32.const 60
                                              i32.add
                                              call $fn_209
                                              drop
                                              block  ;; label = @22
                                                local.get 0
                                                i32.load offset=56
                                                local.tee 1
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 1
                                                i32.const -1
                                                i32.atomic.rmw.add offset=4
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 1
                                                local.get 1
                                                i32.load
                                                i32.load offset=8
                                                call_indirect (type 0)
                                              end
                                              local.get 0
                                              i32.const -64
                                              i32.sub
                                              global.set 0
                                              local.get 2
                                              br 1 (;@20;)
                                            end
                                            br 19 (;@1;)
                                          end
                                          i32.store
                                          i32.const 1854300
                                          i32.const 257
                                          i32.store16 align=1
                                        end
                                        i32.const 1854296
                                        i32.load
                                        return
                                      end
                                      block  ;; label = @18
                                        i32.const 1854308
                                        i32.atomic.load8_u
                                        i32.const 1
                                        i32.and
                                        br_if 0 (;@18;)
                                        i32.const 1854308
                                        call $fn_215
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        i32.const 1854304
                                        block (result i32)  ;; label = @19
                                          global.get 0
                                          i32.const -64
                                          i32.add
                                          local.tee 0
                                          global.set 0
                                          local.get 0
                                          i64.const 526
                                          i64.store offset=40
                                          local.get 0
                                          i64.const 0
                                          i64.store offset=28 align=4
                                          local.get 0
                                          i32.const 0
                                          i32.store8 offset=24
                                          local.get 0
                                          i32.const 1
                                          i32.store8 offset=36
                                          local.get 0
                                          i32.const 56
                                          i32.add
                                          local.get 0
                                          i32.const 52
                                          i32.add
                                          i32.const 359104
                                          call $fn_236
                                          local.tee 1
                                          local.get 0
                                          i32.const 24
                                          i32.add
                                          call $fn_720
                                          local.get 1
                                          call $fn_209
                                          drop
                                          local.get 0
                                          i32.load offset=56
                                          local.tee 2
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 0
                                            i32.store offset=56
                                            local.get 0
                                            i32.const 60
                                            i32.add
                                            call $fn_209
                                            drop
                                            block  ;; label = @21
                                              local.get 0
                                              i32.load offset=56
                                              local.tee 1
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 1
                                              i32.const -1
                                              i32.atomic.rmw.add offset=4
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 1
                                              local.get 1
                                              i32.load
                                              i32.load offset=8
                                              call_indirect (type 0)
                                            end
                                            local.get 0
                                            i32.const -64
                                            i32.sub
                                            global.set 0
                                            local.get 2
                                            br 1 (;@19;)
                                          end
                                          br 18 (;@1;)
                                        end
                                        i32.store
                                        i32.const 1854308
                                        i32.const 257
                                        i32.store16 align=1
                                      end
                                      i32.const 1854304
                                      i32.load
                                      return
                                    end
                                    block  ;; label = @17
                                      i32.const 1854316
                                      i32.atomic.load8_u
                                      i32.const 1
                                      i32.and
                                      br_if 0 (;@17;)
                                      i32.const 1854316
                                      call $fn_215
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      i32.const 1854312
                                      i32.const 0
                                      i32.const 519
                                      call $fn_3371
                                      i32.store
                                      i32.const 1854316
                                      i32.const 257
                                      i32.store16 align=1
                                    end
                                    i32.const 1854312
                                    i32.load
                                    return
                                  end
                                  block  ;; label = @16
                                    i32.const 1854324
                                    i32.atomic.load8_u
                                    i32.const 1
                                    i32.and
                                    br_if 0 (;@16;)
                                    i32.const 1854324
                                    call $fn_215
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    i32.const 1854320
                                    i32.const 1
                                    i32.const 520
                                    call $fn_3371
                                    i32.store
                                    i32.const 1854324
                                    i32.const 257
                                    i32.store16 align=1
                                  end
                                  i32.const 1854320
                                  i32.load
                                  return
                                end
                                block  ;; label = @15
                                  i32.const 1854332
                                  i32.atomic.load8_u
                                  i32.const 1
                                  i32.and
                                  br_if 0 (;@15;)
                                  i32.const 1854332
                                  call $fn_215
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 1854328
                                  i32.const 2
                                  i32.const 521
                                  call $fn_3371
                                  i32.store
                                  i32.const 1854332
                                  i32.const 257
                                  i32.store16 align=1
                                end
                                i32.const 1854328
                                i32.load
                                return
                              end
                              block  ;; label = @14
                                i32.const 1854340
                                i32.atomic.load8_u
                                i32.const 1
                                i32.and
                                br_if 0 (;@14;)
                                i32.const 1854340
                                call $fn_215
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 1854336
                                block (result i32)  ;; label = @15
                                  global.get 0
                                  i32.const -64
                                  i32.add
                                  local.tee 0
                                  global.set 0
                                  local.get 0
                                  i64.const 514
                                  i64.store offset=40
                                  local.get 0
                                  i64.const 0
                                  i64.store offset=28 align=4
                                  local.get 0
                                  i32.const 0
                                  i32.store8 offset=24
                                  local.get 0
                                  i32.const 1
                                  i32.store8 offset=36
                                  local.get 0
                                  i32.const 56
                                  i32.add
                                  local.get 0
                                  i32.const 52
                                  i32.add
                                  i32.const 359264
                                  call $fn_236
                                  local.tee 1
                                  local.get 0
                                  i32.const 24
                                  i32.add
                                  call $fn_460
                                  local.get 1
                                  call $fn_209
                                  drop
                                  local.get 0
                                  i32.load offset=56
                                  local.tee 2
                                  if  ;; label = @16
                                    local.get 0
                                    i32.const 0
                                    i32.store offset=56
                                    local.get 0
                                    i32.const 60
                                    i32.add
                                    call $fn_209
                                    drop
                                    block  ;; label = @17
                                      local.get 0
                                      i32.load offset=56
                                      local.tee 1
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.const -1
                                      i32.atomic.rmw.add offset=4
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 1
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 0)
                                    end
                                    local.get 0
                                    i32.const -64
                                    i32.sub
                                    global.set 0
                                    local.get 2
                                    br 1 (;@15;)
                                  end
                                  br 14 (;@1;)
                                end
                                i32.store
                                i32.const 1854340
                                i32.const 257
                                i32.store16 align=1
                              end
                              i32.const 1854336
                              i32.load
                              return
                            end
                            block  ;; label = @13
                              i32.const 1854348
                              i32.atomic.load8_u
                              i32.const 1
                              i32.and
                              br_if 0 (;@13;)
                              i32.const 1854348
                              call $fn_215
                              i32.eqz
                              br_if 0 (;@13;)
                              i32.const 1854344
                              block (result i32)  ;; label = @14
                                global.get 0
                                i32.const -64
                                i32.add
                                local.tee 0
                                global.set 0
                                local.get 0
                                i64.const 515
                                i64.store offset=40
                                local.get 0
                                i64.const 0
                                i64.store offset=28 align=4
                                local.get 0
                                i32.const 0
                                i32.store8 offset=24
                                local.get 0
                                i32.const 1
                                i32.store8 offset=36
                                local.get 0
                                i32.const 56
                                i32.add
                                local.get 0
                                i32.const 52
                                i32.add
                                i32.const 359392
                                call $fn_236
                                local.tee 1
                                local.get 0
                                i32.const 24
                                i32.add
                                call $fn_460
                                local.get 1
                                call $fn_209
                                drop
                                local.get 0
                                i32.load offset=56
                                local.tee 2
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 0
                                  i32.store offset=56
                                  local.get 0
                                  i32.const 60
                                  i32.add
                                  call $fn_209
                                  drop
                                  block  ;; label = @16
                                    local.get 0
                                    i32.load offset=56
                                    local.tee 1
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 1
                                    i32.const -1
                                    i32.atomic.rmw.add offset=4
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 0)
                                  end
                                  local.get 0
                                  i32.const -64
                                  i32.sub
                                  global.set 0
                                  local.get 2
                                  br 1 (;@14;)
                                end
                                br 13 (;@1;)
                              end
                              i32.store
                              i32.const 1854348
                              i32.const 257
                              i32.store16 align=1
                            end
                            i32.const 1854344
                            i32.load
                            return
                          end
                          block  ;; label = @12
                            i32.const 1854356
                            i32.atomic.load8_u
                            i32.const 1
                            i32.and
                            br_if 0 (;@12;)
                            i32.const 1854356
                            call $fn_215
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1854352
                            block (result i32)  ;; label = @13
                              global.get 0
                              i32.const -64
                              i32.add
                              local.tee 0
                              global.set 0
                              local.get 0
                              i64.const 516
                              i64.store offset=40
                              local.get 0
                              i64.const 0
                              i64.store offset=28 align=4
                              local.get 0
                              i32.const 0
                              i32.store8 offset=24
                              local.get 0
                              i32.const 1
                              i32.store8 offset=36
                              local.get 0
                              i32.const 56
                              i32.add
                              local.get 0
                              i32.const 52
                              i32.add
                              i32.const 359616
                              call $fn_236
                              local.tee 1
                              local.get 0
                              i32.const 24
                              i32.add
                              call $fn_460
                              local.get 1
                              call $fn_209
                              drop
                              local.get 0
                              i32.load offset=56
                              local.tee 2
                              if  ;; label = @14
                                local.get 0
                                i32.const 0
                                i32.store offset=56
                                local.get 0
                                i32.const 60
                                i32.add
                                call $fn_209
                                drop
                                block  ;; label = @15
                                  local.get 0
                                  i32.load offset=56
                                  local.tee 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.const -1
                                  i32.atomic.rmw.add offset=4
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.get 1
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 0)
                                end
                                local.get 0
                                i32.const -64
                                i32.sub
                                global.set 0
                                local.get 2
                                br 1 (;@13;)
                              end
                              br 12 (;@1;)
                            end
                            i32.store
                            i32.const 1854356
                            i32.const 257
                            i32.store16 align=1
                          end
                          i32.const 1854352
                          i32.load
                          return
                        end
                        block  ;; label = @11
                          i32.const 1854364
                          i32.atomic.load8_u
                          i32.const 1
                          i32.and
                          br_if 0 (;@11;)
                          i32.const 1854364
                          call $fn_215
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1854360
                          block (result i32)  ;; label = @12
                            global.get 0
                            i32.const -64
                            i32.add
                            local.tee 0
                            global.set 0
                            local.get 0
                            i64.const 517
                            i64.store offset=40
                            local.get 0
                            i64.const 0
                            i64.store offset=28 align=4
                            local.get 0
                            i32.const 0
                            i32.store8 offset=24
                            local.get 0
                            i32.const 1
                            i32.store8 offset=36
                            local.get 0
                            i32.const 56
                            i32.add
                            local.get 0
                            i32.const 52
                            i32.add
                            i32.const 360048
                            call $fn_236
                            local.tee 1
                            local.get 0
                            i32.const 24
                            i32.add
                            call $fn_460
                            local.get 1
                            call $fn_209
                            drop
                            local.get 0
                            i32.load offset=56
                            local.tee 2
                            if  ;; label = @13
                              local.get 0
                              i32.const 0
                              i32.store offset=56
                              local.get 0
                              i32.const 60
                              i32.add
                              call $fn_209
                              drop
                              block  ;; label = @14
                                local.get 0
                                i32.load offset=56
                                local.tee 1
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 1
                                i32.const -1
                                i32.atomic.rmw.add offset=4
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 1
                                local.get 1
                                i32.load
                                i32.load offset=8
                                call_indirect (type 0)
                              end
                              local.get 0
                              i32.const -64
                              i32.sub
                              global.set 0
                              local.get 2
                              br 1 (;@12;)
                            end
                            br 11 (;@1;)
                          end
                          i32.store
                          i32.const 1854364
                          i32.const 257
                          i32.store16 align=1
                        end
                        i32.const 1854360
                        i32.load
                        return
                      end
                      block  ;; label = @10
                        i32.const 1854372
                        i32.atomic.load8_u
                        i32.const 1
                        i32.and
                        br_if 0 (;@10;)
                        i32.const 1854372
                        call $fn_215
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1854368
                        block (result i32)  ;; label = @11
                          global.get 0
                          i32.const -64
                          i32.add
                          local.tee 0
                          global.set 0
                          local.get 0
                          i64.const 518
                          i64.store offset=40
                          local.get 0
                          i64.const 0
                          i64.store offset=28 align=4
                          local.get 0
                          i32.const 0
                          i32.store8 offset=24
                          local.get 0
                          i32.const 1
                          i32.store8 offset=36
                          local.get 0
                          i32.const 56
                          i32.add
                          local.get 0
                          i32.const 52
                          i32.add
                          i32.const 360224
                          call $fn_236
                          local.tee 1
                          local.get 0
                          i32.const 24
                          i32.add
                          call $fn_460
                          local.get 1
                          call $fn_209
                          drop
                          local.get 0
                          i32.load offset=56
                          local.tee 2
                          if  ;; label = @12
                            local.get 0
                            i32.const 0
                            i32.store offset=56
                            local.get 0
                            i32.const 60
                            i32.add
                            call $fn_209
                            drop
                            block  ;; label = @13
                              local.get 0
                              i32.load offset=56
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
                            local.get 0
                            i32.const -64
                            i32.sub
                            global.set 0
                            local.get 2
                            br 1 (;@11;)
                          end
                          br 10 (;@1;)
                        end
                        i32.store
                        i32.const 1854372
                        i32.const 257
                        i32.store16 align=1
                      end
                      i32.const 1854368
                      i32.load
                      return
                    end
                    block  ;; label = @9
                      i32.const 1854380
                      i32.atomic.load8_u
                      i32.const 1
                      i32.and
                      br_if 0 (;@9;)
                      i32.const 1854380
                      call $fn_215
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1854376
                      block (result i32)  ;; label = @10
                        global.get 0
                        i32.const -64
                        i32.add
                        local.tee 0
                        global.set 0
                        local.get 0
                        i64.const 522
                        i64.store offset=40
                        local.get 0
                        i64.const 0
                        i64.store offset=28 align=4
                        local.get 0
                        i32.const 0
                        i32.store8 offset=24
                        local.get 0
                        i32.const 1
                        i32.store8 offset=36
                        local.get 0
                        i32.const 56
                        i32.add
                        local.get 0
                        i32.const 52
                        i32.add
                        i32.const 360416
                        call $fn_236
                        local.tee 1
                        local.get 0
                        i32.const 24
                        i32.add
                        call $fn_460
                        local.get 1
                        call $fn_209
                        drop
                        local.get 0
                        i32.load offset=56
                        local.tee 2
                        if  ;; label = @11
                          local.get 0
                          i32.const 0
                          i32.store offset=56
                          local.get 0
                          i32.const 60
                          i32.add
                          call $fn_209
                          drop
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=56
                            local.tee 1
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 1
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 0
                          i32.const -64
                          i32.sub
                          global.set 0
                          local.get 2
                          br 1 (;@10;)
                        end
                        br 9 (;@1;)
                      end
                      i32.store
                      i32.const 1854380
                      i32.const 257
                      i32.store16 align=1
                    end
                    i32.const 1854376
                    i32.load
                    return
                  end
                  block  ;; label = @8
                    i32.const 1854388
                    i32.atomic.load8_u
                    i32.const 1
                    i32.and
                    br_if 0 (;@8;)
                    i32.const 1854388
                    call $fn_215
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1854384
                    block (result i32)  ;; label = @9
                      global.get 0
                      i32.const -64
                      i32.add
                      local.tee 0
                      global.set 0
                      local.get 0
                      i64.const 523
                      i64.store offset=40
                      local.get 0
                      i64.const 0
                      i64.store offset=28 align=4
                      local.get 0
                      i32.const 0
                      i32.store8 offset=24
                      local.get 0
                      i32.const 1
                      i32.store8 offset=36
                      local.get 0
                      i32.const 56
                      i32.add
                      local.get 0
                      i32.const 52
                      i32.add
                      i32.const 360592
                      call $fn_236
                      local.tee 1
                      local.get 0
                      i32.const 24
                      i32.add
                      call $fn_460
                      local.get 1
                      call $fn_209
                      drop
                      local.get 0
                      i32.load offset=56
                      local.tee 2
                      if  ;; label = @10
                        local.get 0
                        i32.const 0
                        i32.store offset=56
                        local.get 0
                        i32.const 60
                        i32.add
                        call $fn_209
                        drop
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=56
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
                        local.get 0
                        i32.const -64
                        i32.sub
                        global.set 0
                        local.get 2
                        br 1 (;@9;)
                      end
                      br 8 (;@1;)
                    end
                    i32.store
                    i32.const 1854388
                    i32.const 257
                    i32.store16 align=1
                  end
                  i32.const 1854384
                  i32.load
                  return
                end
                block  ;; label = @7
                  i32.const 1854396
                  i32.atomic.load8_u
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  i32.const 1854396
                  call $fn_215
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1854392
                  block (result i32)  ;; label = @8
                    global.get 0
                    i32.const -64
                    i32.add
                    local.tee 0
                    global.set 0
                    local.get 0
                    i64.const 524
                    i64.store offset=40
                    local.get 0
                    i64.const 0
                    i64.store offset=28 align=4
                    local.get 0
                    i32.const 0
                    i32.store8 offset=24
                    local.get 0
                    i32.const 1
                    i32.store8 offset=36
                    local.get 0
                    i32.const 56
                    i32.add
                    local.get 0
                    i32.const 52
                    i32.add
                    i32.const 360736
                    call $fn_236
                    local.tee 1
                    local.get 0
                    i32.const 24
                    i32.add
                    call $fn_2526
                    local.get 1
                    call $fn_209
                    drop
                    local.get 0
                    i32.load offset=56
                    local.tee 2
                    if  ;; label = @9
                      local.get 0
                      i32.const 0
                      i32.store offset=56
                      local.get 0
                      i32.const 60
                      i32.add
                      call $fn_209
                      drop
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=56
                        local.tee 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 0
                      i32.const -64
                      i32.sub
                      global.set 0
                      local.get 2
                      br 1 (;@8;)
                    end
                    br 7 (;@1;)
                  end
                  i32.store
                  i32.const 1854396
                  i32.const 257
                  i32.store16 align=1
                end
                i32.const 1854392
                i32.load
                return
              end
              block  ;; label = @6
                i32.const 1854404
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1854404
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1854400
                block (result i32)  ;; label = @7
                  global.get 0
                  i32.const -64
                  i32.add
                  local.tee 0
                  global.set 0
                  local.get 0
                  i64.const 525
                  i64.store offset=40
                  local.get 0
                  i64.const 0
                  i64.store offset=28 align=4
                  local.get 0
                  i32.const 0
                  i32.store8 offset=24
                  local.get 0
                  i32.const 1
                  i32.store8 offset=36
                  local.get 0
                  i32.const 56
                  i32.add
                  local.get 0
                  i32.const 52
                  i32.add
                  i32.const 360864
                  call $fn_236
                  local.tee 1
                  local.get 0
                  i32.const 24
                  i32.add
                  call $fn_720
                  local.get 1
                  call $fn_209
                  drop
                  local.get 0
                  i32.load offset=56
                  local.tee 2
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.store offset=56
                    local.get 0
                    i32.const 60
                    i32.add
                    call $fn_209
                    drop
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=56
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
                    local.get 0
                    i32.const -64
                    i32.sub
                    global.set 0
                    local.get 2
                    br 1 (;@7;)
                  end
                  br 6 (;@1;)
                end
                i32.store
                i32.const 1854404
                i32.const 257
                i32.store16 align=1
              end
              i32.const 1854400
              i32.load
              return
            end
            block  ;; label = @5
              i32.const 1854412
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1854412
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1854408
              block (result i32)  ;; label = @6
                global.get 0
                i32.const -64
                i32.add
                local.tee 0
                global.set 0
                local.get 0
                i64.const 527
                i64.store offset=40
                local.get 0
                i64.const 0
                i64.store offset=28 align=4
                local.get 0
                i32.const 0
                i32.store8 offset=24
                local.get 0
                i32.const 1
                i32.store8 offset=36
                local.get 0
                i32.const 56
                i32.add
                local.get 0
                i32.const 52
                i32.add
                i32.const 361024
                call $fn_236
                local.tee 1
                local.get 0
                i32.const 24
                i32.add
                call $fn_720
                local.get 1
                call $fn_209
                drop
                local.get 0
                i32.load offset=56
                local.tee 2
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  i32.store offset=56
                  local.get 0
                  i32.const 60
                  i32.add
                  call $fn_209
                  drop
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=56
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 0
                  i32.const -64
                  i32.sub
                  global.set 0
                  local.get 2
                  br 1 (;@6;)
                end
                br 5 (;@1;)
              end
              i32.store
              i32.const 1854412
              i32.const 257
              i32.store16 align=1
            end
            i32.const 1854408
            i32.load
            return
          end
          block  ;; label = @4
            i32.const 1854420
            i32.atomic.load8_u
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            i32.const 1854420
            call $fn_215
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1854416
            block (result i32)  ;; label = @5
              global.get 0
              i32.const -64
              i32.add
              local.tee 0
              global.set 0
              local.get 0
              i64.const 528
              i64.store offset=40
              local.get 0
              i64.const 0
              i64.store offset=28 align=4
              local.get 0
              i32.const 0
              i32.store8 offset=24
              local.get 0
              i32.const 1
              i32.store8 offset=36
              local.get 0
              i32.const 56
              i32.add
              local.get 0
              i32.const 52
              i32.add
              i32.const 361088
              call $fn_236
              local.tee 1
              local.get 0
              i32.const 24
              i32.add
              call $fn_720
              local.get 1
              call $fn_209
              drop
              local.get 0
              i32.load offset=56
              local.tee 2
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store offset=56
                local.get 0
                i32.const 60
                i32.add
                call $fn_209
                drop
                block  ;; label = @7
                  local.get 0
                  i32.load offset=56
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
                local.get 0
                i32.const -64
                i32.sub
                global.set 0
                local.get 2
                br 1 (;@5;)
              end
              br 4 (;@1;)
            end
            i32.store
            i32.const 1854420
            i32.const 257
            i32.store16 align=1
          end
          i32.const 1854416
          i32.load
          local.set 1
        end
        local.get 1
        return
      end
      unreachable
    end
    local.get 0
    i32.const 219
    i32.store offset=4
    local.get 0
    i32.const 56062
    i32.store
    local.get 0
    local.get 0
    i32.load offset=60
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 756
  ;; Public source: SkTextBlob::~SkTextBlob() | src/core/SkTextBlob.cpp | match: close
  ;; Direct callers in the API: pencil_text_blob_dispose
  (func $fn_756 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.atomic.load offset=24
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=20
      local.get 1
      local.get 0
      i32.atomic.load offset=28
      call_indirect (type 2)
    end
    local.get 0
    i32.const 32
    i32.add
    local.set 1
    loop  ;; label = @1
      local.get 1
      local.set 2
      i32.const 0
      local.set 1
      local.get 2
      i32.load offset=32
      local.tee 3
      i32.const 4
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.load offset=20
        local.tee 1
        i32.const 1
        i32.shl
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.set 4
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 5
            local.get 1
            local.get 3
            i32.const 3
            i32.and
            i32.const 316432
            i32.add
            i32.load8_u
            i32.mul
            i32.const 2
            i32.shl
            br 1 (;@3;)
          end
          local.get 1
          i32.const 2
          i32.shl
          local.tee 6
          local.get 2
          local.get 4
          i32.add
          local.get 1
          local.get 3
          i32.const 3
          i32.and
          i32.const 316432
          i32.add
          i32.load8_u
          local.tee 3
          i32.mul
          i32.const 2
          i32.shl
          i32.add
          i32.load offset=36
          local.tee 1
          i32.add
          i32.const 4
          i32.add
          i32.const 0
          local.get 1
          select
          local.set 5
          local.get 3
          local.get 6
          i32.mul
        end
        local.set 1
        local.get 2
        local.get 1
        local.get 4
        i32.add
        local.get 5
        i32.add
        i32.const 39
        i32.add
        i32.const -4
        i32.and
        i32.add
        local.set 1
      end
      block  ;; label = @2
        local.get 2
        i32.load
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
      br_if 0 (;@1;)
    end
    local.get 0)
  ;; Function 757
  ;; Public source: SkMatrix::ScaleTranslate(float, float, float, float) | src/core/SkMatrix.cpp | match: exact
  (func $fn_757 (type 46) (param i32 f32 f32 f32 f32)
    local.get 0
    i32.const 1065353216
    i32.store offset=32
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    local.get 4
    f32.store offset=20
    local.get 0
    local.get 2
    f32.store offset=16
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 3
    f32.store offset=8
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 1
    f32.store
    local.get 0
    local.get 3
    f32.const 0x0p+0 (;=0;)
    f32.ne
    local.get 4
    f32.const 0x0p+0 (;=0;)
    f32.ne
    i32.or
    i32.const 2
    i32.const 2
    i32.const 0
    local.get 2
    f32.const 0x1p+0 (;=1;)
    f32.ne
    select
    local.get 1
    f32.const 0x1p+0 (;=1;)
    f32.ne
    select
    i32.or
    local.tee 0
    i32.const 16
    i32.or
    local.get 0
    local.get 2
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    local.get 0
    local.get 1
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    i32.store offset=36)
  ;; Function 758
  ;; Public source: png_chunk_error | third_party/externals/libpng/pngerror.c | match: exact
  (func $fn_758 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      local.get 1
      call $fn_284
      unreachable
    end
    local.get 0
    i32.load offset=380
    local.get 2
    local.get 1
    call $fn_2077
    local.get 0
    local.get 2
    call $fn_284
    unreachable)
  ;; Function 759
  ;; Public source: png_malloc_warn | third_party/externals/libpng/pngmem.c | match: exact
  ;; Initial table slot: 1747
  (func $fn_759 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=748
        local.tee 2
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call_indirect (type 3)
          br 1 (;@2;)
        end
        local.get 1
        call $malloc
      end
      local.tee 2
      br_if 0 (;@1;)
      local.get 0
      i32.const 24938
      call $via_image_encode_to_bytes_321
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 760
  ;; Public source: FT_Stream_Read | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_760 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 85
    local.set 3
    local.get 0
    i32.load offset=4
    local.tee 5
    local.get 0
    i32.load offset=8
    local.tee 4
    i32.gt_u
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 3
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 1
          local.get 2
          local.get 3
          call_indirect (type 8)
          local.set 3
          br 1 (;@2;)
        end
        local.get 5
        local.get 4
        i32.sub
        local.tee 3
        local.get 2
        local.get 2
        local.get 3
        i32.gt_u
        select
        local.set 3
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load
        local.get 4
        i32.add
        local.get 3
        memory.copy
      end
      local.get 0
      local.get 3
      local.get 4
      i32.add
      i32.store offset=8
      i32.const 85
      i32.const 0
      local.get 2
      local.get 3
      i32.gt_u
      select
    else
      i32.const 85
    end)
  ;; Function 761
  (func $fn_761 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    local.get 2
    call $fn_286
    local.tee 0
    i32.const 0
    i32.store offset=56
    local.get 0
    local.get 1
    i32.store offset=52
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      global.get 0
      i32.const 32
      i32.sub
      local.tee 5
      global.set 0
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 5
              i32.const 28
              i32.add
              local.get 1
              i32.load
              i32.load offset=32
              call_indirect (type 3)
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 1
                br 1 (;@5;)
              end
              local.get 1
              i32.load offset=24
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 1
                i32.load offset=8
                i32.load
                br_if 0 (;@6;)
                local.get 2
                local.get 5
                i32.load offset=28
                i32.const 361792
                i32.const 0
                i32.const 0
                call $fn_1026
                local.get 2
                f32.load offset=12
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                local.get 2
                f32.load
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                local.get 2
                f32.load offset=4
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                local.get 2
                f32.load offset=8
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                i32.const 1
                local.set 1
                br 1 (;@5;)
              end
              i32.const 0
              local.set 1
              local.get 5
              i32.load offset=28
              local.tee 6
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              local.get 6
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 2
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            br 1 (;@3;)
          end
          unreachable
        end
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=28
        local.set 2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.set 1
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 5
          local.get 1
          i32.store offset=20
          local.get 5
          i32.const 24
          i32.add
          local.get 2
          local.get 5
          i32.const 20
          i32.add
          call $fn_1386
          local.get 5
          i32.load offset=24
          local.set 1
          local.get 5
          i32.const 0
          i32.store offset=24
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 5
            i32.load offset=24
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
          local.get 5
          i32.load offset=20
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
        local.get 5
        local.get 1
        i32.store offset=16
        local.get 0
        local.get 5
        i32.const 16
        i32.add
        call $fn_753
        block  ;; label = @3
          local.get 5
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
        local.get 5
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 5
        i32.const 12
        i32.add
        call $fn_1029
        local.get 5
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
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      local.get 6
      br_if 0 (;@1;)
      global.get 0
      i32.const 128
      i32.sub
      local.tee 1
      global.set 0
      local.get 1
      i32.const 24
      i32.add
      local.tee 2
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
      local.get 1
      i32.const 20
      i32.add
      local.set 6
      local.get 0
      i32.load offset=16
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 6
      local.get 5
      i32.store
      local.get 2
      local.get 6
      call $fn_1029
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      i32.const 16
      i32.add
      local.set 6
      local.get 0
      i32.load offset=20
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 6
      local.get 5
      i32.store
      local.get 2
      local.get 6
      call $fn_1499
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 0
      local.get 1
      i32.const 12
      i32.add
      call $fn_1029
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 3
      call $fn_519
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=112 align=8
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        call $via_picture_recorder_finish_581
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        local.get 1
        i32.const 112
        i32.add
        call $via_picture_recorder_finish_580
        local.set 7
      end
      local.get 0
      i32.load offset=52
      local.tee 5
      local.get 5
      i32.load offset=2620
      i32.const 1
      i32.add
      i32.store offset=2620
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=92 align=4
      local.get 1
      i64.const 0
      i64.store offset=84 align=4
      local.get 1
      local.get 2
      i32.store offset=80
      local.get 1
      local.get 7
      i32.store offset=76
      local.get 1
      i32.const 1065353216
      i32.store offset=108
      local.get 5
      local.get 1
      i32.const 76
      i32.add
      i32.const 0
      i32.const 0
      call $fn_3308
      local.get 0
      local.get 0
      i32.load offset=56
      i32.const 1
      i32.add
      i32.store offset=56
      local.get 2
      call $fn_249
      drop
      local.get 1
      i32.const 128
      i32.add
      global.set 0
    end
    block  ;; label = @1
      local.get 4
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      call $fn_5799
    end
    local.get 0)
  ;; Function 762
  ;; Public source: SkPixmap::reset() | src/core/SkPixmap.cpp | match: close
  (func $fn_762 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 12
    i32.add
    local.tee 1
    i64.const 0
    i64.store offset=4 align=4
    local.get 1
    i32.const 0
    i32.store
    local.get 1
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    call $fn_390
    local.get 0
    local.get 2
    i64.load offset=24 align=4
    i64.store offset=20 align=4
    local.get 1
    call $fn_211
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 763
  ;; Public source: SkRasterPipeline::extend(SkRasterPipeline const&) | src/core/SkRasterPipeline.cpp | match: exact
  (func $fn_763 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          br_if 0 (;@3;)
          i32.const 0
          local.get 0
          i32.load
          local.tee 3
          i32.load offset=4
          local.tee 5
          i32.sub
          i32.const 3
          i32.and
          local.tee 7
          i32.const 520
          i32.or
          local.get 3
          i32.load offset=8
          local.get 5
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 3
            i32.const 520
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 3
            i32.load offset=4
            local.tee 5
            i32.sub
            i32.const 3
            i32.and
            local.set 7
          end
          local.get 3
          local.get 5
          local.get 7
          i32.add
          local.tee 3
          i32.const 520
          i32.add
          i32.store offset=4
          local.get 0
          local.get 3
          i32.store offset=4
        end
        local.get 1
        i32.load offset=16
        local.tee 2
        i32.const 357913942
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 0
        i32.load
        local.tee 4
        i32.load offset=4
        local.tee 7
        i32.sub
        i32.const 3
        i32.and
        local.tee 8
        local.get 2
        i32.const 12
        i32.mul
        local.tee 3
        i32.or
        local.get 4
        i32.load offset=8
        local.get 7
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 4
          local.get 3
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 4
          i32.load offset=4
          local.tee 7
          i32.sub
          i32.const 3
          i32.and
          local.set 8
          local.get 1
          i32.load offset=16
          local.set 2
        end
        local.get 4
        local.get 7
        local.get 8
        i32.add
        local.tee 9
        local.get 3
        i32.add
        i32.store offset=4
        local.get 1
        i32.load offset=8
        local.set 5
        local.get 2
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 9
          i32.const 24
          i32.sub
          local.set 7
          loop  ;; label = @4
            local.get 2
            local.tee 3
            i32.const 12
            i32.mul
            local.tee 2
            local.get 9
            i32.add
            i32.const 12
            i32.sub
            local.tee 4
            local.get 5
            i64.load align=4
            i64.store align=4
            local.get 4
            local.get 5
            i32.load offset=8
            i32.store offset=8
            local.get 4
            local.get 2
            local.get 7
            i32.add
            i32.store
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=4
                    local.tee 2
                    i32.const 236
                    i32.sub
                    br_table 1 (;@7;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 3 (;@5;) 2 (;@6;) 0 (;@8;)
                  end
                  local.get 2
                  i32.const 112
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 4
                  local.get 0
                  i32.load offset=4
                  i32.store offset=8
                  br 2 (;@5;)
                end
                local.get 4
                i32.load offset=8
                local.get 0
                i32.load offset=12
                local.tee 2
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 6
                  i32.load offset=8
                  local.get 6
                  i32.load offset=4
                  local.tee 2
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.const 1
                    call $fn_232
                    local.get 6
                    i32.load offset=4
                    local.set 2
                  end
                  local.get 6
                  local.get 2
                  i32.const 1
                  i32.add
                  i32.store offset=4
                  local.get 2
                  i32.const 255
                  i32.store8
                  local.get 0
                  local.get 2
                  i32.store offset=12
                end
                local.get 2
                i32.store
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=8
              local.get 0
              i32.load offset=12
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load
                local.tee 6
                i32.load offset=8
                local.get 6
                i32.load offset=4
                local.tee 2
                i32.eq
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.const 1
                  call $fn_232
                  local.get 6
                  i32.load offset=4
                  local.set 2
                end
                local.get 6
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=4
                local.get 2
                i32.const 255
                i32.store8
                local.get 0
                local.get 2
                i32.store offset=12
              end
              local.get 2
              i32.store offset=4
            end
            local.get 3
            i32.const 1
            i32.sub
            local.set 2
            local.get 5
            i32.load
            local.set 5
            local.get 3
            i32.const 2
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 9
        local.get 5
        i64.load align=4
        i64.store align=4
        local.get 9
        local.get 5
        i32.load offset=8
        i32.store offset=8
        local.get 9
        local.get 0
        i32.load offset=8
        i32.store
        local.get 0
        local.get 1
        i32.load offset=16
        local.tee 3
        local.get 0
        i32.load offset=16
        i32.add
        i32.store offset=16
        local.get 0
        local.get 9
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        i32.const 12
        i32.sub
        i32.store offset=8
        local.get 1
        i32.load offset=48
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=44
        local.tee 8
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        local.set 7
        local.get 0
        i32.const 44
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 0
          i32.load offset=44
          local.tee 2
          local.get 0
          i32.load offset=48
          local.tee 3
          i32.const 12
          i32.mul
          i32.add
          local.set 11
          local.get 8
          i32.load8_u offset=9
          local.set 5
          local.get 8
          i32.load8_u offset=8
          local.set 9
          local.get 8
          i32.load offset=4
          local.set 1
          local.get 8
          i32.load
          local.set 6
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 2
                  i32.load
                  local.get 6
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 12
                  i32.add
                  local.tee 2
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 2
              local.get 11
              i32.eq
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load8_u offset=8
              local.get 9
              i32.or
              i32.store8 offset=8
              local.get 2
              local.get 2
              i32.load8_u offset=9
              local.get 5
              i32.or
              i32.store8 offset=9
              br 1 (;@4;)
            end
            local.get 10
            local.get 5
            i32.store8 offset=13
            local.get 10
            local.get 9
            i32.store8 offset=12
            local.get 10
            local.get 1
            i32.store offset=8
            local.get 10
            local.get 6
            i32.store offset=4
            local.get 4
            local.get 10
            i32.const 4
            i32.add
            call $via_image_encode_to_bytes_3641
          end
          local.get 8
          i32.const 12
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 10
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
