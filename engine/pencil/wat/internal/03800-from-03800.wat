  ;; Function 3800
  ;; Public source: sktext::gpu::BagOfBytes::MinimumSizeWithOverhead(int, int, int, int)::'lambda'()::operator()() const | src/text/gpu/SlugImpl.cpp (shared by several files) | match: likely
  (func $fn_3800 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 81
    i32.store offset=4
    local.get 0
    i32.const 58208
    i32.store offset=8
    local.get 0
    i32.const 56360
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 3801
  ;; Public source: (anonymous namespace)::DirectMaskSubRun::~DirectMaskSubRun() | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7245, 7257, 7267
  (func $fn_3801 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1838708
    i32.store
    local.get 0
    i32.const 80
    i32.add
    call $fn_1851
    local.get 0
    i32.const 1838608
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 0
    call $free)
  ;; Function 3802
  ;; Public source: sktext::gpu::SubRunContainer::draw(SkCanvas*, SkPoint, SkPaint const&, SkRefCnt const*, std::__2::function<void (sktext::gpu::AtlasSubRun const*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, sktext::gpu::RendererData)> const&) const | src/text/gpu/SubRunContainer.cpp | match: likely
  (func $fn_3802 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i64.load align=4
      local.set 9
      local.get 4
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          i32.const 0
          i32.store offset=20
          local.get 6
          local.get 9
          i64.store offset=24
          local.get 0
          i32.load
          i32.load offset=8
          local.set 4
          local.get 6
          local.get 9
          i64.store
          local.get 0
          local.get 1
          local.get 6
          local.get 3
          local.get 6
          i32.const 20
          i32.add
          local.get 5
          local.get 4
          call_indirect (type 11)
          block  ;; label = @4
            local.get 6
            i32.load offset=20
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add offset=4
            local.get 2
            i64.load align=4
            local.set 9
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 0
          i32.load offset=4
          local.tee 0
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 6
        local.get 9
        i64.store offset=24
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 6
        local.get 4
        i32.store offset=20
        local.get 0
        i32.load
        i32.load offset=8
        local.set 7
        local.get 6
        local.get 6
        i64.load offset=24
        i64.store offset=8
        local.get 0
        local.get 1
        local.get 6
        i32.const 8
        i32.add
        local.get 3
        local.get 6
        i32.const 20
        i32.add
        local.get 5
        local.get 7
        call_indirect (type 11)
        block  ;; label = @3
          local.get 6
          i32.load offset=20
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const -1
          i32.atomic.rmw.add offset=4
          local.get 2
          i64.load align=4
          local.set 9
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 7
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=4
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3803
  ;; Public source: SkGenerateDistanceFieldFromA8Image(unsigned char*, unsigned char const*, int, int, unsigned long) | src/core/SkDistanceFieldGen.cpp | match: exact
  (func $fn_3803 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 10
      i32.add
      i64.extend_i32_u
      local.get 3
      i32.const 10
      i32.add
      i64.extend_i32_u
      i64.mul
      local.tee 13
      i32.wrap_i64
      local.tee 6
      i32.const 17
      i32.mul
      local.tee 7
      local.get 2
      i32.const 2
      i32.add
      local.tee 10
      i64.extend_i32_u
      local.get 3
      i32.const 2
      i32.add
      local.tee 11
      i64.extend_i32_u
      i64.mul
      local.tee 14
      i32.wrap_i64
      i32.add
      local.tee 9
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      local.get 9
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 6
      i32.const 4
      i32.shl
      i32.lt_u
      br_if 0 (;@1;)
      local.get 6
      i32.const 268435455
      i32.gt_u
      br_if 0 (;@1;)
      local.get 11
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 10
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 2147483637
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 2147483637
      i32.gt_u
      br_if 0 (;@1;)
      local.get 13
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 14
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 8
      local.get 9
      i32.const 1
      call $fn_313
      local.tee 7
      i32.store
      local.get 7
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 8
      local.get 7
      i32.store offset=4
      local.get 8
      local.get 7
      local.get 6
      i32.const 4
      i32.shl
      i32.add
      local.tee 5
      i32.store offset=8
      local.get 8
      local.get 5
      local.get 6
      i32.add
      local.tee 5
      i32.store offset=12
      local.get 2
      i32.const 2
      i32.add
      local.tee 6
      i32.eqz
      local.tee 10
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 0
        local.get 6
        memory.fill
      end
      local.get 5
      local.get 6
      i32.add
      local.set 5
      local.get 3
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const 2147483646
        i32.and
        local.set 11
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 5
          i32.const 0
          i32.store8
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 2
          i32.eqz
          local.tee 12
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 1
            local.get 2
            memory.copy
          end
          local.get 2
          local.get 5
          i32.add
          local.tee 5
          i32.const 0
          i32.store16 align=1
          local.get 1
          local.get 4
          i32.add
          local.set 1
          local.get 5
          i32.const 2
          i32.add
          local.set 5
          local.get 12
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 1
            local.get 2
            memory.copy
          end
          local.get 2
          local.get 5
          i32.add
          local.tee 5
          i32.const 0
          i32.store8
          local.get 1
          local.get 4
          i32.add
          local.set 1
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 9
          i32.const 2
          i32.add
          local.tee 9
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.store8
        local.get 5
        i32.const 1
        i32.add
        local.set 4
        local.get 2
        if  ;; label = @3
          local.get 4
          local.get 1
          local.get 2
          memory.copy
        end
        local.get 2
        local.get 4
        i32.add
        local.tee 1
        i32.const 0
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.set 5
      end
      local.get 10
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 0
        local.get 6
        memory.fill
      end
      local.get 0
      local.get 8
      local.get 2
      local.get 3
      call $fn_2797
      local.get 7
      call $free_if_nonzero_208
      i32.const 1
      local.set 5
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 3804
  ;; Public source: sktext::gpu::VertexFiller::viewDifference(SkMatrix const&) const | src/text/gpu/VertexFiller.cpp | match: close
  (func $fn_3804 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 52
    i32.add
    local.get 1
    i32.const 8
    i32.add
    call $fn_303
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=92
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i64.load offset=84 align=4
        i64.store offset=40
        local.get 3
        local.get 3
        v128.load offset=68 align=4
        v128.store offset=24 align=8
        local.get 3
        local.get 3
        v128.load offset=52 align=4
        v128.store offset=8 align=8
        local.get 0
        i64.const 69784829952
        i64.store offset=32 align=4
        local.get 0
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 0
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        local.get 2
        local.get 3
        i32.const 8
        i32.add
        call $fn_406
        br 1 (;@1;)
      end
      local.get 0
      i32.const 908636
      v128.load align=4
      v128.store align=4
      local.get 0
      i32.const 908668
      i64.load align=4
      i64.store offset=32 align=4
      local.get 0
      i32.const 908652
      v128.load align=4
      v128.store offset=16 align=4
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 3805
  ;; Public source: sktext::gpu::GlyphVector::flatten(SkWriteBuffer&) const | src/text/gpu/GlyphVector.cpp | match: exact
  (func $fn_3805 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 112
    i32.add
    local.get 1
    call $fn_3537
    local.get 1
    local.get 0
    i32.load offset=124
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=124
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=120
      local.tee 2
      local.set 3
      local.get 4
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=104
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.load offset=108
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 2
          i32.load
        end
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 2
        i32.const 4
        i32.add
        local.set 3
      end
      local.get 4
      i32.const 1073741823
      i32.and
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 1
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=104
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.load offset=108
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 3
          i32.load
        end
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 3
        i32.const 4
        i32.add
        local.set 2
        local.get 1
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=104
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.load offset=108
            call_indirect (type 1)
            br 1 (;@3;)
          end
          local.get 2
          i32.load
        end
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 3
        i32.const 8
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3806
  ;; Public source: sktext::gpu::SubRunAllocator::SubRunAllocator(char*, int, int) | src/text/gpu/SubRunAllocator.cpp | match: close
  (func $fn_3806 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        local.get 3
        local.get 2
        i32.const 1024
        local.get 2
        select
        local.get 3
        select
        local.tee 5
        i32.const 6
        i32.shl
        local.tee 6
        i32.store offset=8
        local.get 5
        i32.const 67108863
        i32.and
        if (result i32)  ;; label = @3
          local.get 6
        else
          call $fn_1974
          local.get 0
          i32.load offset=8
        end
        i32.const -64
        i32.ge_u
        if  ;; label = @3
          call $fn_1973
        end
        block  ;; label = @3
          local.get 2
          i32.const 2147479551
          i32.lt_u
          if  ;; label = @4
            local.get 3
            i32.const 2147479551
            i32.ge_u
            br_if 1 (;@3;)
            local.get 4
            local.get 2
            i32.store offset=8
            local.get 4
            local.get 1
            i32.store offset=4
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 4
                i32.load offset=8
                local.tee 5
                i32.const 8
                i32.lt_u
                br_if 0 (;@6;)
                drop
                i32.const 0
                local.get 4
                i32.load offset=4
                local.tee 7
                i32.const 15
                i32.add
                i32.const -16
                i32.and
                local.tee 6
                local.get 7
                i32.sub
                local.tee 7
                local.get 5
                i32.const 8
                i32.sub
                i32.gt_u
                br_if 0 (;@6;)
                drop
                local.get 4
                local.get 6
                i32.store offset=4
                local.get 4
                local.get 5
                local.get 7
                i32.sub
                i32.store offset=8
                local.get 6
              end
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              local.get 2
              i32.add
              i32.const 8
              i32.sub
              i32.const -16
              i32.and
              local.tee 5
              i32.store
              local.get 0
              local.get 5
              local.get 1
              i32.sub
              i32.store offset=4
              local.get 5
              i64.const 0
              i64.store
            end
            local.get 4
            i32.const 16
            i32.add
            global.set 0
            local.get 0
            br 2 (;@2;)
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 0
          global.set 0
          local.get 0
          i32.const 22
          i32.store offset=4
          local.get 0
          i32.const 58188
          i32.store offset=8
          br 2 (;@1;)
        end
        call $fn_3807
        unreachable
      end
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 0
            return
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 0
          global.set 0
          local.get 0
          i32.const 86
          i32.store offset=4
          local.get 0
          i32.const 109441
          i32.store offset=8
          br 1 (;@2;)
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 0
        i32.const 87
        i32.store offset=4
        local.get 0
        i32.const 109245
        i32.store offset=8
      end
    end
    local.get 0
    i32.const 43487
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 3807
  ;; Public source: sktext::gpu::BagOfBytes::BagOfBytes(char*, unsigned long, unsigned long)::$_1::operator()() const | src/text/gpu/SubRunAllocator.cpp | match: likely
  (func $fn_3807 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 23
    i32.store offset=4
    local.get 0
    i32.const 58153
    i32.store offset=8
    local.get 0
    i32.const 43487
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 3808
  ;; Public source: skgpu::ganesh::SmallPathAtlasMgr::evict(GrPlotLocator) | src/gpu/ganesh/ops/SmallPathAtlasMgr.cpp | match: close
  ;; Initial table slot: 7226
  (func $fn_3808 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    i32.load offset=32
    local.tee 5
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      local.set 6
      local.get 1
      i64.load32_u
      local.get 1
      i64.load16_u offset=4
      i64.const 32
      i64.shl
      i64.or
      local.set 7
      loop  ;; label = @2
        local.get 5
        local.tee 2
        i32.load offset=148
        local.set 5
        block  ;; label = @3
          local.get 7
          i64.const 281474976710655
          i64.and
          local.get 2
          i64.load offset=128
          local.tee 8
          i64.const 281474976710655
          i64.and
          i64.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load16_u offset=6
          local.get 8
          i64.const 48
          i64.shr_u
          i32.wrap_i64
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 2
          call $fn_2804
          local.get 2
          i32.load offset=148
          local.set 3
          block  ;; label = @4
            local.get 2
            i32.load offset=144
            local.tee 4
            if  ;; label = @5
              local.get 4
              local.get 3
              i32.store offset=148
              br 1 (;@4;)
            end
            local.get 0
            local.get 3
            i32.store offset=32
          end
          block  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.store offset=144
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i32.store offset=36
          end
          local.get 2
          i64.const 0
          i64.store offset=144
          local.get 2
          i32.load offset=152
          i32.const 1
          i32.atomic.store8 offset=8
          block  ;; label = @4
            local.get 2
            i32.load offset=152
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            local.get 1
            i64.load32_u
            local.get 1
            i64.load16_u offset=4
            i64.const 32
            i64.shl
            i64.or
            local.set 7
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=108
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load
            local.tee 4
            local.get 2
            i32.const 4
            i32.add
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            call $free_if_nonzero_208
          end
          local.get 2
          call $free
        end
        local.get 5
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3809
  ;; Public source: skia_private::THashTable<skgpu::ganesh::SmallPathShapeData*, skgpu::ganesh::SmallPathShapeDataKey, SkTDynamicHash<skgpu::ganesh::SmallPathShapeData, skgpu::ganesh::SmallPathShapeDataKey, skgpu::ganesh::SmallPathShapeData>::AdaptedTraits>::uncheckedSet(skgpu::ganesh::SmallPathShapeData*&&) | src/gpu/ganesh/ops/SmallPathAtlasMgr.cpp | match: exact
  (func $fn_3809 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 4
    i32.load
    local.get 4
    i32.load offset=108
    i32.const 2
    i32.shl
    i32.const 0
    call $fn_250
    local.set 2
    local.get 0
    i32.load offset=4
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 1
      local.get 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 6
      local.get 5
      i32.const 1
      i32.sub
      i32.and
      local.set 3
      local.get 0
      i32.load offset=8
      local.set 8
      loop  ;; label = @2
        local.get 8
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 2
        i32.load
        local.tee 7
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load
          local.set 1
          local.get 2
          local.get 6
          i32.store
          local.get 2
          local.get 1
          i32.store offset=4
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
          local.get 7
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=108
          local.tee 7
          local.get 2
          i32.load offset=4
          local.tee 9
          i32.load offset=108
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load
          local.get 9
          i32.load
          local.get 7
          i32.const 2
          i32.shl
          call $fn_219
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.set 0
          local.get 2
          local.get 6
          i32.store
          local.get 2
          local.get 0
          i32.store offset=4
          return
        end
        local.get 3
        local.get 5
        i32.const 0
        local.get 3
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 3
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3810
  ;; Public source: skia_private::THashTable<skgpu::ganesh::SmallPathShapeData*, skgpu::ganesh::SmallPathShapeDataKey, SkTDynamicHash<skgpu::ganesh::SmallPathShapeData, skgpu::ganesh::SmallPathShapeDataKey, skgpu::ganesh::SmallPathShapeData>::AdaptedTraits>::resize(int) | src/gpu/ganesh/ops/SmallPathAtlasMgr.cpp | match: exact
  (func $fn_3810 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 4
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 6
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
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 7
      i32.and
      local.tee 7
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 6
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
    i32.const 0
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            i32.load
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 4
              i32.add
              call $fn_3809
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 5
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
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 11
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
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
          local.set 12
          local.get 2
          i32.const 24
          i32.sub
          local.set 13
          local.get 2
          i32.const 16
          i32.sub
          local.set 5
          local.get 2
          i32.const 8
          i32.sub
          local.set 6
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 7
          i32.const 1073741820
          i32.and
          local.tee 9
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 12
            local.get 10
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 8
            local.get 13
            local.get 0
            i32.sub
            local.tee 3
            local.get 5
            local.get 0
            i32.sub
            local.tee 1
            local.get 6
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
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 9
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
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 11
      call $free
    end)
  ;; Function 3811
  (func $fn_3811 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load
    local.get 1
    i32.load offset=108
    i32.const 2
    i32.shl
    i32.const 0
    call $fn_250
    local.set 3
    local.get 0
    i32.const 20
    i32.add
    local.set 7
    local.get 1
    i32.load offset=108
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 8
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 2
          i32.shl
          local.set 10
          i32.const 1
          local.get 3
          local.get 3
          i32.const 1
          i32.le_u
          select
          local.tee 11
          local.get 8
          i32.const 1
          i32.sub
          i32.and
          local.set 5
          local.get 1
          i32.load
          local.set 12
          local.get 0
          i32.load offset=28
          local.set 13
          loop  ;; label = @4
            local.get 13
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.tee 14
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 11
                local.get 14
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 3
                i32.load offset=4
                local.tee 3
                i32.load offset=108
                i32.ne
                br_if 0 (;@6;)
                local.get 12
                local.get 3
                i32.load
                local.get 10
                call $fn_219
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 5
              local.get 8
              i32.const 0
              local.get 5
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.set 5
              local.get 15
              i32.const 1
              i32.add
              local.tee 15
              local.get 8
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 3
          i32.load offset=152
          i32.atomic.load8_u offset=9
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 7
          local.get 3
          call $fn_2804
          local.get 3
          i32.load offset=148
          local.set 4
          block  ;; label = @4
            local.get 3
            i32.load offset=144
            local.tee 5
            if  ;; label = @5
              local.get 5
              local.get 4
              i32.store offset=148
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i32.store offset=32
          end
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 4
              local.get 5
              i32.store offset=144
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            i32.store offset=36
          end
          local.get 3
          i64.const 0
          i64.store offset=144
          local.get 3
          i32.load offset=152
          i32.const 1
          i32.atomic.store8 offset=8
          block  ;; label = @4
            local.get 3
            i32.load offset=152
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
          block  ;; label = @4
            local.get 3
            i32.load offset=108
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load
            local.tee 4
            local.get 3
            i32.const 4
            i32.add
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            call $free_if_nonzero_208
          end
          local.get 3
          call $free
          local.get 1
          i32.load offset=108
          local.set 4
        end
        i32.const 160
        call $allocate_or_abort_207
        local.tee 3
        i32.const 0
        i32.store offset=108
        local.get 3
        i32.const 0
        i32.store
        block  ;; label = @3
          local.get 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 1 (;@3;)
          end
          i32.const 0
          call $free_if_nonzero_208
          block (result i32)  ;; label = @4
            local.get 4
            i32.const 27
            i32.ge_s
            if  ;; label = @5
              local.get 4
              i32.const 4
              call $fn_277
              br 1 (;@4;)
            end
            local.get 3
            i32.const 4
            i32.add
            i32.const 0
            local.get 4
            i32.const 0
            i32.gt_s
            select
          end
          local.set 5
          local.get 3
          local.get 4
          i32.store offset=108
          local.get 3
          local.get 5
          i32.store
          local.get 4
          i32.const 2
          i32.shl
          local.set 9
        end
        local.get 9
        if  ;; label = @3
          local.get 5
          local.get 1
          i32.load
          local.get 9
          memory.copy
        end
        local.get 3
        i64.const 0
        i64.store offset=144
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=128 align=8
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=112 align=8
        i32.const 12
        call $allocate_or_abort_207
        local.tee 1
        i32.const 0
        i32.store8 offset=8
        local.get 1
        i32.const 1
        i32.store offset=4
        local.get 1
        i32.const 908536
        i32.store
        local.get 1
        i32.const 0
        i32.store8 offset=9
        local.get 1
        i32.const 1838504
        i32.store
        local.get 3
        local.get 1
        i32.store offset=152
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 6
        local.get 1
        i32.store offset=8
        local.get 2
        local.get 6
        i32.const 8
        i32.add
        call $fn_2510
        block  ;; label = @3
          local.get 6
          i32.load offset=8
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
        local.get 6
        local.get 3
        i32.store offset=12
        local.get 0
        i32.load offset=24
        local.tee 1
        i32.const 3
        i32.mul
        local.get 0
        i32.load offset=20
        i32.const 2
        i32.shl
        i32.le_s
        if  ;; label = @3
          local.get 7
          i32.const 4
          local.get 1
          i32.const 1
          i32.shl
          local.get 1
          i32.const 0
          i32.le_s
          select
          call $fn_3810
        end
        local.get 7
        local.get 6
        i32.const 12
        i32.add
        call $fn_3809
        local.get 0
        i32.load offset=36
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=148
        local.get 3
        local.get 1
        i32.store offset=144
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.store offset=148
        end
        local.get 0
        local.get 3
        i32.store offset=36
        local.get 0
        i32.load offset=32
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.store offset=32
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i64.load offset=128
        local.tee 16
        i64.eqz
        br_if 0 (;@2;)
        local.get 16
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.const 255
        i32.and
        local.tee 1
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.load offset=128
        i32.ge_u
        br_if 0 (;@2;)
        local.get 16
        i64.const 56
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        local.get 0
        i32.load offset=284
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        i32.load offset=232
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i64.load offset=40
        local.get 16
        i64.const 281474976710655
        i64.and
        i64.eq
        br_if 1 (;@1;)
      end
      local.get 3
      i64.const 0
      i64.store offset=128
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 3812
  (func $fn_3812 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.const 20
    i32.add
    local.get 1
    call $fn_2804
    local.get 1
    i32.load offset=148
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=144
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.store offset=148
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=32
    end
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.store offset=144
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=36
    end
    local.get 1
    i64.const 0
    i64.store offset=144
    local.get 1
    i32.load offset=152
    i32.const 1
    i32.atomic.store8 offset=8
    block  ;; label = @1
      local.get 1
      i32.load offset=152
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
      local.get 1
      i32.load offset=108
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 0
      local.get 1
      i32.const 4
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 1
    call $free)
  ;; Function 3813
  ;; Public source: skgpu::ganesh::SmallPathAtlasMgr::~SmallPathAtlasMgr() | match: likely
  ;; Initial table slot: 7221
  (func $fn_3813 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    call $fn_1419
    local.get 0
    i32.load offset=28
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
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
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 14
            local.get 10
            local.get 3
            i32.sub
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
          i32.const 8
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
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end
    local.get 0
    call $free)
  ;; Function 3814
  ;; Public source: std::__2::__function::__func<GrDrawOpAtlas::updatePlot(GrDeferredUploadTarget*, GrAtlasLocator*, GrPlot*)::'lambda'(std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&), std::__2::allocator<GrDrawOpAtlas::updatePlot(GrDeferredUploadTarget*, GrAtlasLocator*, GrPlot*)::'lambda'(std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>, bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>::operator()(std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&) | src/gpu/ganesh/GrDrawOpAtlas.cpp | match: exact
  ;; Initial table slot: 7212, 7219
  (func $fn_3814 (type 3) (param i32 i32) (result i32)
    (local i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.set 8
      local.get 0
      i32.load offset=12
      local.set 11
      local.get 0
      i32.load offset=8
      local.set 6
      global.get 0
      i32.const -64
      i32.add
      local.tee 0
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load offset=56
            local.tee 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=128
            local.tee 7
            i64.extend_i32_s
            local.get 6
            i32.load offset=120
            local.tee 10
            i64.extend_i32_s
            i64.sub
            local.tee 2
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 6
            i64.load32_s offset=132
            local.tee 3
            local.get 6
            i32.load offset=124
            local.tee 14
            i64.extend_i32_s
            local.tee 5
            i64.sub
            local.tee 4
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 2
            local.get 4
            i64.or
            i64.const 2147483648
            i64.lt_u
            br_if 1 (;@3;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 0
          i32.const 0
          i32.store offset=32
          br 1 (;@2;)
        end
        local.get 6
        local.get 7
        i32.const 3
        local.get 6
        i32.load offset=116
        local.tee 9
        i32.div_u
        local.tee 13
        i32.add
        local.get 13
        i32.const -1
        i32.xor
        local.tee 7
        i32.and
        local.tee 13
        i32.store offset=128
        local.get 6
        local.get 7
        local.get 10
        i32.and
        local.tee 7
        i32.store offset=120
        local.get 6
        i64.load16_s offset=108
        local.set 2
        local.get 6
        i32.load offset=60
        local.set 10
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 3
        local.get 6
        i64.load16_s offset=110
        local.tee 4
        i64.add
        local.tee 3
        local.get 3
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 3
        local.get 3
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=32
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 4
        local.get 5
        i64.add
        local.tee 3
        local.get 3
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 3
        local.get 3
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=24
        local.get 0
        local.get 12
        local.get 9
        local.get 10
        i32.mul
        local.get 14
        i32.mul
        i32.add
        local.get 7
        local.get 9
        i32.mul
        i32.add
        i32.store offset=16
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 2
        local.get 13
        i64.extend_i32_s
        i64.add
        local.tee 3
        local.get 3
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 3
        local.get 3
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=28
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 2
        local.get 7
        i64.extend_i32_s
        i64.add
        local.tee 2
        local.get 2
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 2
        local.get 2
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=20
      end
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              v128.load offset=20 align=4
              local.tee 15
              i32x4.extract_lane 2
              i64.extend_i32_s
              local.get 15
              i32x4.extract_lane 0
              i64.extend_i32_s
              i64.sub
              local.tee 2
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 15
              i32x4.extract_lane 3
              i64.extend_i32_s
              local.get 15
              i32x4.extract_lane 1
              i64.extend_i32_s
              i64.sub
              local.tee 3
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 2
              local.get 3
              i64.or
              i64.const 2147483648
              i64.ge_u
              br_if 0 (;@5;)
              local.get 8
              i32.load offset=104
              local.tee 7
              i32.const 30
              i32.ge_u
              br_if 2 (;@3;)
              local.get 8
              i32.load offset=120
              local.set 12
              local.get 8
              i32.load offset=108
              local.set 10
              local.get 0
              local.get 15
              v128.store offset=16
              local.get 0
              local.get 11
              i32.store offset=60
              local.get 0
              local.get 7
              i32.const 2
              i32.shl
              i32.const 860416
              i32.add
              i32.load
              i32.store offset=56
              local.get 0
              local.get 9
              i32.store offset=52
              local.get 0
              local.get 10
              local.get 12
              i32.mul
              i32.store offset=48
              local.get 1
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 3 (;@2;)
              local.get 1
              local.get 0
              i32.const 60
              i32.add
              local.get 0
              i32.const 16
              i32.add
              local.get 0
              i32.const 56
              i32.add
              local.get 0
              i32.const 52
              i32.add
              local.get 0
              i32.const 48
              i32.add
              local.get 1
              i32.load
              i32.load offset=24
              call_indirect (type 12)
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.load offset=172
                local.tee 1
                local.get 8
                i32.load offset=176
                local.tee 7
                i32.ne
                if  ;; label = @7
                  local.get 6
                  i64.load offset=48
                  local.set 2
                  loop  ;; label = @8
                    local.get 1
                    i32.load
                    local.set 9
                    local.get 0
                    local.get 2
                    i64.store offset=16
                    local.get 9
                    i32.load
                    i32.load offset=8
                    local.set 11
                    local.get 0
                    local.get 2
                    i64.store offset=8
                    local.get 9
                    local.get 0
                    i32.const 8
                    i32.add
                    local.get 11
                    call_indirect (type 2)
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 8
                i32.load offset=144
                local.tee 1
                local.get 1
                i64.load
                local.tee 2
                i64.const 1
                i64.add
                i64.store
                local.get 8
                local.get 2
                i64.store offset=152
                local.get 6
                call $fn_1607
                i32.const 0
                br 2 (;@4;)
              end
            end
            local.get 6
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=120 align=8
            i32.const 1
          end
          local.get 0
          i32.const -64
          i32.sub
          global.set 0
          br 2 (;@1;)
        end
        unreachable
      end
      call $fn_237
      unreachable
    end)
  ;; Function 3815
  ;; Initial table slot: 7210, 7217
  (func $fn_3815 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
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
    end)
  ;; Function 3816
  ;; Public source: GrDrawOpAtlasConfig::atlasDimensions(skgpu::MaskFormat) const | src/gpu/ganesh/GrDrawOpAtlas.cpp | match: exact
  (func $fn_3816 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=8
      local.tee 2
      local.get 1
      i32.load
      i32.const 1
      i32.shl
      local.tee 3
      local.get 2
      local.get 3
      i32.lt_s
      select
      i32.store
      local.get 0
      local.get 2
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.shl
      local.tee 0
      local.get 0
      local.get 2
      i32.gt_s
      select
      i32.store offset=4
      return
    end
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4)
  ;; Function 3817
  ;; Public source: GrDrawOpAtlasConfig::GrDrawOpAtlasConfig(int, unsigned long) | src/gpu/ganesh/GrDrawOpAtlas.cpp | match: exact
  (func $fn_3817 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 2048
    local.get 1
    local.get 1
    i32.const 2048
    i32.ge_s
    select
    i32.store offset=8
    local.get 0
    local.get 1
    local.get 2
    i32.const 262144
    i32.ge_u
    if (result i32)  ;; label = @1
      i32.const 5
      i32.const 32
      local.get 2
      i32.const 19
      i32.shr_u
      i32.clz
      i32.sub
      local.tee 3
      local.get 3
      i32.const 5
      i32.ge_u
      select
      i32.const 0
      local.get 2
      i32.const 524288
      i32.ge_u
      select
    else
      i32.const 0
    end
    i32.const 3
    i32.shl
    i32.const 860368
    i32.add
    local.tee 2
    i32.load offset=4
    local.tee 3
    local.get 1
    local.get 3
    i32.lt_s
    select
    i32.store offset=4
    local.get 0
    local.get 1
    local.get 2
    i32.load
    local.tee 2
    local.get 1
    local.get 2
    i32.lt_s
    select
    i32.store
    local.get 0)
  ;; Function 3818
  (func $fn_3818 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=120
      i32.gt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      i32.load offset=124
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=284
        if  ;; label = @3
          local.get 0
          i32.const 236
          i32.add
          local.set 9
          loop  ;; label = @4
            block  ;; label = @5
              local.get 9
              local.get 8
              i32.const 12
              i32.mul
              i32.add
              i32.load
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 7
                local.get 3
                local.get 4
                local.get 5
                local.get 6
                call $fn_2196
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.load offset=12
                  local.tee 7
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 0
              local.get 2
              local.get 6
              local.get 7
              call $fn_2806
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1
              local.set 7
              br 4 (;@1;)
            end
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 0
            i32.load offset=284
            local.tee 7
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 0
          i32.load offset=280
          i32.ne
          br_if 1 (;@2;)
          local.get 7
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 7
            br 3 (;@1;)
          end
          local.get 0
          i32.const 240
          i32.add
          local.set 9
          i32.const 0
          local.set 7
          block  ;; label = @4
            loop  ;; label = @5
              local.get 9
              local.get 7
              i32.const 12
              i32.mul
              i32.add
              i32.load
              local.tee 1
              i64.load offset=24
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 1)
              i64.load offset=8
              i64.const 1
              i64.add
              i64.ge_u
              if  ;; label = @6
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 0
                i32.load offset=284
                local.tee 8
                i32.lt_u
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 0
            i32.load offset=172
            local.tee 7
            local.get 0
            i32.load offset=176
            local.tee 9
            i32.ne
            if  ;; label = @5
              local.get 1
              i64.load offset=48
              local.set 13
              loop  ;; label = @6
                local.get 7
                i32.load
                local.set 8
                local.get 10
                local.get 13
                i64.store offset=24
                local.get 8
                i32.load
                i32.load offset=8
                local.set 11
                local.get 10
                local.get 13
                i64.store offset=8
                local.get 8
                local.get 10
                i32.const 8
                i32.add
                local.get 11
                call_indirect (type 2)
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=144
            local.tee 7
            local.get 7
            i64.load
            local.tee 13
            i64.const 1
            i64.add
            i64.store
            local.get 0
            local.get 13
            i64.store offset=152
            local.get 1
            call $fn_1607
            local.get 1
            local.get 3
            local.get 4
            local.get 5
            local.get 6
            call $fn_2196
            drop
            local.get 0
            local.get 2
            local.get 6
            local.get 1
            call $fn_2806
            local.set 7
            br 3 (;@1;)
          end
          local.get 8
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 7
            br 3 (;@1;)
          end
          local.get 0
          i32.const 240
          i32.add
          local.set 7
          loop  ;; label = @4
            local.get 8
            i32.const 0
            i32.le_s
            if  ;; label = @5
              i32.const 2
              local.set 7
              br 4 (;@1;)
            end
            local.get 7
            local.get 8
            i32.const 1
            i32.sub
            local.tee 8
            i32.const 12
            i32.mul
            i32.add
            i32.load
            local.tee 1
            i64.load offset=24
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i64.load
            i64.const 1
            i64.add
            i64.eq
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=172
          local.tee 7
          local.get 0
          i32.load offset=176
          local.tee 9
          i32.ne
          if  ;; label = @4
            local.get 1
            i64.load offset=48
            local.set 13
            loop  ;; label = @5
              local.get 7
              i32.load
              local.set 8
              local.get 10
              local.get 13
              i64.store offset=24
              local.get 8
              i32.load
              i32.load offset=8
              local.set 11
              local.get 10
              local.get 13
              i64.store offset=16
              local.get 8
              local.get 10
              i32.const 16
              i32.add
              local.get 11
              call_indirect (type 2)
              local.get 7
              i32.const 4
              i32.add
              local.tee 7
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=144
          local.tee 7
          local.get 7
          i64.load
          local.tee 13
          i64.const 1
          i64.add
          i64.store
          local.get 0
          local.get 13
          i64.store offset=152
          local.get 0
          local.get 1
          i32.load8_u offset=55
          local.tee 11
          i32.const 12
          i32.mul
          i32.add
          local.set 7
          local.get 1
          i32.load offset=12
          local.set 8
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 9
            if  ;; label = @5
              local.get 9
              local.get 8
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 7
            local.get 8
            i32.store offset=236
          end
          block  ;; label = @4
            local.get 8
            if  ;; label = @5
              local.get 8
              local.get 9
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 7
            local.get 9
            i32.store offset=240
          end
          local.get 1
          i64.const 0
          i64.store offset=8
          local.get 1
          i32.load8_u offset=54
          local.set 8
          local.get 7
          i32.load offset=232
          i32.const 136
          call $allocate_or_abort_207
          local.get 1
          i64.load offset=48
          local.tee 13
          i64.const 56
          i64.shr_u
          i32.wrap_i64
          local.get 13
          i64.const 48
          i64.shr_u
          i32.wrap_i64
          i32.const 255
          i32.and
          local.get 1
          i32.load offset=36
          local.get 1
          i32.load offset=68
          local.get 1
          i32.load offset=72
          local.get 1
          i32.load offset=60
          local.get 1
          i32.load offset=64
          local.get 1
          i32.load offset=112
          local.get 1
          i32.load offset=116
          call $fn_3820
          local.set 12
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          local.tee 8
          i32.load
          local.set 1
          local.get 8
          local.get 12
          i32.store
          block  ;; label = @4
            local.get 1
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
          local.get 8
          i32.load
          local.tee 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 7
          i32.load offset=236
          local.tee 9
          i32.store offset=12
          local.get 9
          if  ;; label = @4
            local.get 9
            local.get 1
            i32.store offset=8
          end
          local.get 7
          local.get 1
          i32.store offset=236
          local.get 7
          i32.load offset=240
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 1
            i32.store offset=240
          end
          local.get 1
          local.get 3
          local.get 4
          local.get 5
          local.get 6
          call $fn_2196
          drop
          local.get 8
          i32.load
          local.tee 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          local.get 11
          i32.const 12
          i32.mul
          i32.add
          i32.load offset=184
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.set 5
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          i32.const 16
          local.set 4
          i32.const 16
          call $allocate_or_abort_207
          local.tee 3
          local.get 5
          i32.store offset=12
          local.get 3
          local.get 1
          i32.store offset=8
          local.get 3
          local.get 0
          i32.store offset=4
          local.get 3
          i32.const 1838412
          i32.store
          local.get 10
          local.get 3
          i32.store offset=40
          local.get 2
          local.get 10
          i32.const 24
          i32.add
          local.tee 3
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 58)
          local.set 13
          block  ;; label = @4
            local.get 3
            local.get 10
            i32.load offset=40
            local.tee 0
            i32.ne
            if  ;; label = @5
              i32.const 20
              local.set 4
              local.get 0
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load
            local.get 4
            i32.add
            i32.load
            call_indirect (type 0)
          end
          local.get 8
          i32.load
          local.tee 0
          local.get 13
          i64.store offset=16
          local.get 6
          local.get 0
          i64.load offset=48
          local.tee 13
          i64.store
          local.get 6
          local.get 13
          i64.const 43
          i64.shr_u
          i32.wrap_i64
          i32.const 2088960
          i32.and
          local.tee 0
          local.get 6
          i32.load16_u offset=8
          i32.const 8191
          i32.and
          i32.or
          i32.store16 offset=8
          local.get 6
          local.get 6
          i32.load16_u offset=12
          i32.const 8191
          i32.and
          local.get 0
          i32.or
          i32.store16 offset=12
          local.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 7
            br 3 (;@1;)
          end
          i32.const 1
          local.set 7
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=280
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 7
      i32.const 12
      i32.mul
      local.set 8
      i32.const 0
      local.set 7
      local.get 0
      local.get 8
      i32.add
      i32.load offset=184
      local.tee 8
      local.get 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 3)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=284
      local.tee 1
      i32.const 1
      i32.add
      i32.store offset=284
      local.get 0
      local.get 1
      i32.const 12
      i32.mul
      i32.add
      i32.load offset=236
      local.tee 7
      if  ;; label = @2
        loop  ;; label = @3
          local.get 7
          local.get 3
          local.get 4
          local.get 5
          local.get 6
          call $fn_2196
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 6
            local.get 7
            call $fn_2806
            i32.const 1
            i32.and
            local.set 7
            br 3 (;@1;)
          end
          local.get 7
          i32.load offset=12
          local.tee 7
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 7
    end
    local.get 10
    i32.const 48
    i32.add
    global.set 0
    local.get 7)
  ;; Function 3819
  ;; Public source: GrDrawOpAtlas::Make(GrProxyProvider*, GrBackendFormat const&, SkColorType, unsigned long, int, int, int, int, GrAtlasGenerationCounter*, GrDrawOpAtlas::AllowMultitexturing, GrPlotEvictionCallback*, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/gpu/ganesh/GrDrawOpAtlas.cpp | match: likely
  (func $fn_3819 (type 66) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=96
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          i32.const 288
          call $allocate_or_abort_207
          local.get 11
          i64.load align=4
          local.set 26
          local.get 1
          call $fn_841
          local.tee 12
          local.get 7
          i32.store offset=124
          local.get 12
          local.get 6
          i32.store offset=120
          local.get 12
          local.get 5
          i32.store offset=116
          local.get 12
          local.get 4
          i32.store offset=112
          local.get 12
          local.get 3
          i32.store offset=108
          local.get 12
          local.get 2
          i32.store offset=104
          local.get 26
          i64.const 9223372002495037440
          i64.ge_u
          br_if 1 (;@2;)
          local.get 26
          i64.const 32
          i64.shr_u
          local.tee 27
          i32.wrap_i64
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 26
              i64.const 47244640256
              i64.ge_u
              if  ;; label = @6
                local.get 1
                i32.const 7
                i32.or
                local.tee 2
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 11
                local.get 12
                local.get 2
                i32.const 2147483647
                i32.sub
                i32.store offset=140
                local.get 12
                local.get 11
                i32.store offset=132
                local.get 12
                local.get 1
                i32.store offset=136
                br 1 (;@5;)
              end
              local.get 12
              i32.const 132
              i32.add
              local.set 11
              local.get 12
              local.get 27
              i64.store8 offset=143
              local.get 26
              i64.const 4294967296
              i64.lt_u
              br_if 1 (;@4;)
            end
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            local.get 26
            i32.wrap_i64
            local.get 1
            memory.copy
          end
          local.get 1
          local.get 11
          i32.add
          i32.const 0
          i32.store8
          local.get 12
          local.get 8
          i32.store offset=144
          local.get 8
          local.get 8
          i64.load
          local.tee 26
          i64.const 1
          i64.add
          i64.store
          local.get 12
          local.get 26
          i64.store offset=152
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=160 align=8
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=176 align=8
          local.get 12
          i32.const 12816
          i32.store16 offset=228
          local.get 12
          i64.const 0
          i64.store offset=220 align=4
          local.get 12
          i32.const 12816
          i32.store16 offset=216
          local.get 12
          i64.const 0
          i64.store offset=208 align=4
          local.get 12
          i32.const 12816
          i32.store16 offset=204
          local.get 12
          i64.const 0
          i64.store offset=196 align=4
          local.get 12
          i32.const 12816
          i32.store16 offset=192
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=232 align=8
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=248 align=8
          local.get 12
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=264 align=8
          local.get 12
          i32.const 4
          i32.const 1
          local.get 9
          select
          i32.store offset=280
          local.get 12
          i32.const 0
          i32.store offset=284
          local.get 12
          local.get 5
          local.get 7
          i32.div_s
          local.get 4
          local.get 6
          i32.div_s
          i32.mul
          i32.store offset=128
          block  ;; label = @4
            block (result i32)  ;; label = @5
              i32.const 0
              local.set 11
              global.get 0
              i32.const 48
              i32.sub
              local.tee 6
              global.set 0
              local.get 12
              i32.load offset=116
              local.tee 19
              local.get 12
              i32.load offset=124
              i32.div_s
              local.set 3
              local.get 12
              i32.load offset=112
              local.tee 20
              local.get 12
              i32.load offset=120
              i32.div_s
              local.set 1
              local.get 12
              i32.load offset=104
              local.tee 2
              i32.const 30
              i32.lt_u
              if  ;; label = @6
                block  ;; label = @7
                  local.get 12
                  i32.load offset=280
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 5
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.const 860416
                  i32.add
                  i32.load
                  local.set 18
                  i32.const -1
                  i32.const -1
                  local.get 1
                  local.get 3
                  i32.mul
                  local.tee 15
                  i32.const 2
                  i32.shl
                  local.tee 16
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 2
                  local.get 16
                  i32.lt_u
                  select
                  local.get 15
                  i32.const 1073741823
                  i32.gt_u
                  select
                  local.set 21
                  local.get 12
                  i32.const 232
                  i32.add
                  local.set 22
                  local.get 12
                  i32.const 184
                  i32.add
                  local.set 23
                  local.get 12
                  i32.const 132
                  i32.add
                  local.set 24
                  loop  ;; label = @8
                    local.get 0
                    i32.load
                    i32.load offset=8
                    i32.load offset=120
                    local.set 2
                    local.get 12
                    i32.load8_u offset=96
                    i32.const 1
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 12
                      local.get 12
                      i32.load
                      i32.load offset=8
                      call_indirect (type 1)
                    else
                      i32.const 0
                    end
                    if (result i32)  ;; label = @9
                      i32.const 12816
                    else
                      local.get 2
                      local.get 12
                      local.get 18
                      local.get 2
                      i32.load
                      i32.load offset=120
                      call_indirect (type 5)
                    end
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 18
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 0 (;@10;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 0 (;@10;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 0 (;@10;) 0 (;@10;) 1 (;@9;)
                      end
                      local.get 7
                      i32.const 4
                      i32.shr_u
                      i32.const 3840
                      i32.and
                      local.get 7
                      i32.const 8
                      i32.shr_u
                      i32.const 240
                      i32.and
                      local.get 7
                      i32.const -4096
                      i32.and
                      local.get 7
                      i32.const 61440
                      i32.and
                      i32.const 12
                      i32.shr_u
                      i32.or
                      i32.or
                      i32.or
                      local.set 7
                    end
                    local.get 6
                    local.get 19
                    i32.store offset=40
                    local.get 6
                    local.get 20
                    i32.store offset=36
                    local.get 12
                    i32.load offset=132
                    local.set 2
                    local.get 6
                    local.get 12
                    i32.load offset=136
                    local.get 12
                    i32.load8_s offset=143
                    local.tee 4
                    local.get 4
                    i32.const 0
                    i32.lt_s
                    local.tee 4
                    select
                    i32.store offset=32
                    local.get 6
                    local.get 2
                    local.get 24
                    local.get 4
                    select
                    i32.store offset=28
                    local.get 6
                    local.get 6
                    i64.load offset=36 align=4
                    i64.store offset=16
                    local.get 6
                    local.get 6
                    i64.load offset=28 align=4
                    i64.store offset=8
                    local.get 6
                    i32.const 44
                    i32.add
                    local.get 0
                    local.get 12
                    local.get 6
                    i32.const 16
                    i32.add
                    i32.const 0
                    i32.const 1
                    i32.const 0
                    i32.const 1
                    i32.const 1
                    i32.const 0
                    local.get 6
                    i32.const 8
                    i32.add
                    i32.const 0
                    call $fn_1261
                    local.get 6
                    i32.load offset=44
                    local.set 4
                    local.get 6
                    i32.const 0
                    i32.store offset=44
                    local.get 4
                    if  ;; label = @9
                      local.get 23
                      local.get 11
                      i32.const 12
                      i32.mul
                      local.tee 9
                      i32.add
                      local.tee 5
                      i32.load
                      local.set 2
                      local.get 5
                      local.get 4
                      local.get 4
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      i32.add
                      i32.store
                      block  ;; label = @10
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 5
                      local.get 7
                      i32.store16 offset=8
                      local.get 5
                      i32.const 0
                      i32.store offset=4
                      local.get 21
                      call $allocate_or_abort_207
                      local.tee 2
                      local.get 15
                      i32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 4
                      block  ;; label = @10
                        local.get 15
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 16
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 0
                        local.get 16
                        memory.fill
                      end
                      local.get 9
                      local.get 22
                      i32.add
                      local.tee 9
                      i32.load
                      local.set 2
                      local.get 9
                      local.get 4
                      i32.store
                      local.get 2
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.const 4
                          i32.sub
                          local.tee 13
                          i32.load
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 4
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 5
                          block  ;; label = @12
                            local.get 4
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 5
                            i32.const 4
                            i32.sub
                            local.tee 5
                            i32.load
                            local.tee 7
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 7
                            local.get 7
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 4
                          i32.const 1073741823
                          i32.and
                          i32.const 1
                          i32.eq
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.const 4
                              i32.sub
                              i32.load
                              local.tee 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 4
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 4
                              local.get 4
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            block  ;; label = @13
                              local.get 5
                              i32.const 8
                              i32.sub
                              local.tee 5
                              i32.load
                              local.tee 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 4
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 4
                              local.get 4
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 2
                            local.get 5
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 13
                        call $free
                      end
                      block  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 9
                        i32.load
                        local.set 5
                        i32.const 0
                        local.set 17
                        local.get 3
                        local.set 2
                        loop  ;; label = @11
                          local.get 1
                          local.get 17
                          i32.mul
                          local.set 25
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.set 2
                          i32.const 0
                          local.set 7
                          local.get 1
                          local.set 4
                          loop  ;; label = @12
                            i32.const 136
                            call $allocate_or_abort_207
                            local.get 11
                            local.get 7
                            local.get 25
                            i32.add
                            local.get 8
                            local.get 4
                            i32.const 1
                            i32.sub
                            local.tee 4
                            local.get 2
                            local.get 12
                            i32.load offset=120
                            local.get 12
                            i32.load offset=124
                            local.get 12
                            i32.load offset=104
                            local.get 12
                            i32.load offset=108
                            call $fn_3820
                            local.set 14
                            local.get 5
                            i32.load
                            local.set 13
                            local.get 5
                            local.get 14
                            i32.store
                            block  ;; label = @13
                              local.get 13
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 13
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 13
                              local.get 13
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 5
                            i32.load
                            local.tee 13
                            i32.const 0
                            i32.store offset=8
                            local.get 13
                            local.get 9
                            i32.load offset=4
                            local.tee 14
                            i32.store offset=12
                            local.get 14
                            if  ;; label = @13
                              local.get 14
                              local.get 13
                              i32.store offset=8
                            end
                            local.get 9
                            local.get 13
                            i32.store offset=4
                            local.get 9
                            i32.load offset=8
                            i32.eqz
                            if  ;; label = @13
                              local.get 9
                              local.get 13
                              i32.store offset=8
                            end
                            local.get 5
                            i32.const 4
                            i32.add
                            local.set 5
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 7
                            local.get 1
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 17
                          i32.const 1
                          i32.add
                          local.tee 17
                          local.get 3
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const 1
                      local.set 5
                      local.get 11
                      i32.const 1
                      i32.add
                      local.tee 11
                      local.get 12
                      i32.load offset=280
                      i32.lt_u
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                  end
                  i32.const 0
                  local.set 5
                end
                local.get 6
                i32.const 48
                i32.add
                global.set 0
                local.get 5
                br 1 (;@5;)
              end
              unreachable
            end
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            i32.load offset=184
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            i32.eqz
            br_if 1 (;@3;)
            local.get 12
            i32.load offset=176
            local.tee 0
            local.get 12
            i32.load offset=180
            local.tee 3
            i32.lt_u
            if  ;; label = @5
              local.get 0
              local.get 10
              i32.store
              local.get 12
              local.get 0
              i32.const 4
              i32.add
              i32.store offset=176
              local.get 12
              return
            end
            local.get 0
            local.get 12
            i32.load offset=172
            local.tee 0
            i32.sub
            local.tee 1
            i32.const 2
            i32.shr_s
            local.tee 4
            i32.const 1
            i32.add
            local.tee 2
            i32.const 1073741824
            i32.ge_u
            br_if 2 (;@2;)
            local.get 1
            i32.const 1073741823
            local.get 3
            local.get 0
            i32.sub
            local.tee 3
            i32.const 1
            i32.shr_s
            local.tee 5
            local.get 2
            local.get 2
            local.get 5
            i32.lt_u
            select
            local.get 3
            i32.const 2147483644
            i32.ge_u
            select
            local.tee 2
            if (result i32)  ;; label = @5
              local.get 2
              i32.const 1073741824
              i32.ge_u
              br_if 4 (;@1;)
              local.get 2
              i32.const 2
              i32.shl
              call $allocate_or_abort_207
            else
              i32.const 0
            end
            local.tee 5
            i32.add
            local.tee 3
            local.get 10
            i32.store
            local.get 3
            local.get 4
            i32.const 2
            i32.shl
            i32.sub
            local.set 4
            local.get 1
            if  ;; label = @5
              local.get 4
              local.get 0
              local.get 1
              memory.copy
            end
            local.get 12
            local.get 5
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.store offset=180
            local.get 12
            local.get 3
            i32.const 4
            i32.add
            local.tee 1
            i32.store offset=176
            local.get 12
            local.get 4
            i32.store offset=172
            local.get 0
            if  ;; label = @5
              local.get 0
              call $free
            end
            local.get 12
            local.get 1
            i32.store offset=176
            local.get 12
            return
          end
          local.get 12
          call $fn_882
          call $free
          i32.const 0
          local.set 12
        end
        local.get 12
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 3820
  ;; Public source: GrPlot::GrPlot(int, int, GrAtlasGenerationCounter*, int, int, int, int, SkColorType, unsigned long) | src/gpu/ganesh/GrAtlasTypes.cpp | match: exact
  (func $fn_3820 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i64)
    local.get 0
    i64.const 0
    i64.store offset=8
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store offset=36
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1838356
    i32.store
    local.get 3
    local.get 3
    i64.load
    local.tee 10
    i64.const 1
    i64.add
    i64.store
    local.get 0
    local.get 10
    i64.const 32
    i64.shr_u
    i64.store16 offset=52
    local.get 0
    local.get 10
    i64.store32 offset=48
    local.get 0
    local.get 7
    i32.store offset=84
    local.get 0
    local.get 6
    i32.store offset=80
    local.get 0
    local.get 5
    i32.store offset=72
    local.get 0
    local.get 4
    i32.store offset=68
    local.get 0
    local.get 7
    i32.store offset=64
    local.get 0
    local.get 6
    i32.store offset=60
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    local.get 2
    i32.const 255
    i32.and
    local.get 1
    i32.const 8
    i32.shl
    i32.or
    i32.store16 offset=54
    local.get 0
    local.get 10
    i64.store offset=40
    local.get 0
    i32.const 1838328
    i32.store offset=76
    local.get 0
    i32.const 88
    i32.add
    local.tee 1
    i32.const 0
    i32.store offset=12
    local.get 1
    i64.const 0
    i64.store offset=4 align=4
    local.get 1
    i32.const 12
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=100 align=4
    local.get 0
    i32.load offset=80
    local.set 2
    local.get 1
    call $fn_238
    local.get 0
    i32.load offset=100
    local.tee 1
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=92
    local.get 1
    i32.const 12
    i32.mul
    i32.add
    local.tee 1
    i32.const 4
    i32.sub
    local.get 2
    i32.store
    local.get 1
    i32.const 12
    i32.sub
    i64.const 0
    i64.store align=4
    local.get 0
    local.get 9
    i32.store offset=116
    local.get 0
    local.get 8
    i32.store offset=112
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=120 align=8
    local.get 0
    local.get 0
    i32.load offset=64
    local.get 0
    i32.load offset=72
    i32.mul
    i32.store16 offset=110
    local.get 0
    local.get 0
    i32.load offset=60
    local.get 0
    i32.load offset=68
    i32.mul
    i32.store16 offset=108
    local.get 0)
  ;; Function 3821
  ;; Public source: skgpu::RectanizerSkyline::addRect(int, int, SkIPoint16*) | src/gpu/RectanizerSkyline.cpp | match: exact
  ;; Initial table slot: 7202
  (func $fn_3821 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 16
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 10
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 14
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 16
        i32.const 1
        i32.add
        local.set 15
        local.get 10
        i32.const 1
        i32.add
        local.set 11
        local.get 0
        i32.load offset=16
        local.set 17
        i32.const -1
        local.set 6
        block  ;; label = @3
          local.get 1
          i32.const 0
          i32.le_s
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 17
                local.get 4
                i32.const 12
                i32.mul
                i32.add
                local.tee 7
                i32.load
                local.tee 5
                local.get 1
                i32.add
                local.get 16
                i32.gt_s
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  local.get 11
                  local.get 7
                  i32.load offset=4
                  local.tee 8
                  i32.gt_s
                  if  ;; label = @8
                    local.get 7
                    i32.load offset=8
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 11
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 7
                  i32.load offset=8
                  local.tee 7
                  local.get 15
                  i32.ge_s
                  br_if 1 (;@6;)
                  local.get 7
                end
                local.set 15
                local.get 5
                local.set 18
                local.get 8
                local.set 11
                local.get 4
                local.set 6
              end
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 14
              i32.eq
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 17
                local.get 4
                i32.const 12
                i32.mul
                i32.add
                local.tee 19
                i32.load
                local.tee 5
                local.get 1
                i32.add
                local.get 16
                i32.gt_s
                br_if 0 (;@6;)
                local.get 19
                i32.load offset=4
                local.set 9
                local.get 4
                local.set 7
                local.get 1
                local.set 8
                loop  ;; label = @7
                  local.get 7
                  local.get 14
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 9
                  local.get 17
                  local.get 7
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 12
                  i32.load offset=4
                  local.tee 13
                  local.get 9
                  local.get 13
                  i32.gt_s
                  select
                  local.tee 9
                  local.get 2
                  i32.add
                  local.get 10
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 7
                  local.get 8
                  local.get 12
                  i32.load offset=8
                  i32.sub
                  local.tee 8
                  i32.const 0
                  i32.gt_s
                  br_if 0 (;@7;)
                end
                block (result i32)  ;; label = @7
                  local.get 9
                  local.get 11
                  i32.lt_s
                  if  ;; label = @8
                    local.get 19
                    i32.load offset=8
                    br 1 (;@7;)
                  end
                  local.get 9
                  local.get 11
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 19
                  i32.load offset=8
                  local.tee 8
                  local.get 15
                  i32.ge_s
                  br_if 1 (;@6;)
                  local.get 8
                end
                local.set 15
                local.get 5
                local.set 18
                local.get 9
                local.set 11
                local.get 4
                local.set 6
              end
              local.get 14
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          unreachable
        end
        local.get 6
        i32.const -1
        i32.eq
        local.tee 5
        br_if 0 (;@2;)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 10
        global.set 0
        local.get 10
        local.get 1
        i32.store offset=12
        local.get 10
        local.get 18
        i32.store offset=4
        local.get 10
        local.get 2
        local.get 11
        i32.add
        i32.store offset=8
        local.get 0
        local.tee 4
        i32.const 12
        i32.add
        local.tee 9
        local.get 6
        i32.const 1
        local.get 10
        i32.const 4
        i32.add
        call $fn_1581
        drop
        block  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
          local.tee 13
          local.get 4
          i32.load offset=24
          local.tee 12
          i32.ge_s
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.const -1
              i32.lt_s
              br_if 0 (;@5;)
              local.get 5
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=16
              local.tee 0
              local.get 13
              i32.const 12
              i32.mul
              local.tee 8
              i32.add
              local.tee 5
              i32.load
              local.tee 7
              local.get 0
              local.get 6
              i32.const 12
              i32.mul
              local.tee 6
              i32.add
              local.tee 0
              i32.load offset=8
              local.get 0
              i32.load
              i32.add
              local.tee 0
              i32.ge_s
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            unreachable
          end
          loop  ;; label = @4
            local.get 5
            local.get 0
            i32.store
            local.get 5
            local.get 5
            i32.load offset=8
            local.get 7
            local.get 0
            i32.sub
            i32.add
            local.tee 0
            i32.store offset=8
            local.get 0
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
            local.get 9
            local.get 13
            call $via_path_contains_2735
            local.get 13
            local.get 4
            i32.load offset=24
            local.tee 12
            i32.ge_s
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=16
            local.tee 0
            local.get 8
            i32.add
            local.tee 5
            i32.load
            local.tee 7
            local.get 0
            local.get 6
            i32.add
            local.tee 0
            i32.load offset=8
            local.get 0
            i32.load
            i32.add
            local.tee 0
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 12
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 5
            i32.const 1
            i32.add
            local.set 0
            block  ;; label = @5
              local.get 4
              i32.load offset=16
              local.get 5
              i32.const 12
              i32.mul
              i32.add
              local.tee 6
              i32.load offset=4
              local.get 6
              i32.load offset=16
              i32.ne
              if  ;; label = @6
                local.get 0
                local.set 5
                br 1 (;@5;)
              end
              local.get 6
              local.get 6
              i32.load offset=8
              local.get 6
              i32.load offset=20
              i32.add
              i32.store offset=8
              local.get 9
              local.get 0
              call $via_path_contains_2735
              local.get 4
              i32.load offset=24
              local.set 12
            end
            local.get 5
            local.get 12
            i32.const 1
            i32.sub
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 10
        i32.const 16
        i32.add
        global.set 0
        local.get 3
        local.get 11
        i32.store16 offset=2
        local.get 3
        local.get 18
        i32.store16
        local.get 4
        local.get 4
        i32.load offset=28
        local.get 1
        local.get 2
        i32.mul
        i32.add
        i32.store offset=28
        i32.const 1
        return
      end
      local.get 3
      i32.const 0
      i32.store align=2
    end
    i32.const 0)
  ;; Function 3822
  ;; Public source: GrOpsRenderPass::drawIndexPattern(int, int, int, int, int) | src/gpu/ganesh/GrOpsRenderPass.cpp | match: exact
  (func $fn_3822 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=24
          br_if 2 (;@1;)
          local.get 3
          local.get 2
          local.get 6
          i32.sub
          local.tee 7
          local.get 3
          local.get 7
          i32.lt_s
          select
          local.tee 7
          local.get 1
          i32.mul
          local.set 8
          local.get 0
          i32.load offset=28
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.tee 9
            local.get 0
            i32.load offset=8
            local.get 0
            i32.load offset=28
            local.get 9
            i32.load
            i32.load offset=128
            call_indirect (type 4)
          end
          local.get 0
          local.get 8
          i32.const 0
          i32.const 0
          local.get 4
          local.get 7
          i32.mul
          i32.const 1
          i32.sub
          i32.const 65535
          i32.and
          local.get 4
          local.get 6
          i32.mul
          local.get 5
          i32.add
          local.get 0
          i32.load
          i32.load offset=44
          call_indirect (type 11)
          local.get 6
          local.get 7
          i32.add
          local.tee 6
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    drop
    i32.const 0)
  ;; Function 3823
  ;; Public source: GrOpsRenderPass::drawIndexedInstanced(int, int, int, int, int) | src/gpu/ganesh/GrOpsRenderPass.cpp | match: exact
  (func $fn_3823 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 5
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=28
        local.get 5
        i32.load
        i32.load offset=128
        call_indirect (type 4)
      end
      local.get 0
      local.get 1
      i32.const 0
      local.get 2
      local.get 3
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 11)
      local.get 4
      i32.eqz
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    drop
    local.get 4
    i32.eqz)
  ;; Function 3824
  ;; Public source: GrOpsRenderPass::drawIndexed(int, int, unsigned short, unsigned short, int) | src/gpu/ganesh/GrOpsRenderPass.cpp | match: exact
  (func $fn_3824 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 6
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 7
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=28
        local.get 7
        i32.load
        i32.load offset=128
        call_indirect (type 4)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 11)
      local.get 6
      i32.eqz
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    drop
    local.get 6
    i32.eqz)
  ;; Function 3825
  ;; Public source: GrPipeline::GrPipeline(GrPipeline::InitArgs const&, sk_sp<GrXferProcessor const>, GrAppliedHardClip const&) | src/gpu/ganesh/GrPipeline.cpp | match: likely
  (func $fn_3825 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    i64.const 2305843009750564864
    i64.store offset=28 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0xe0000000 0xe0000000
    v128.store offset=12 align=4
    local.get 0
    i32.const 12816
    i32.store16 offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 8
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 0
      i32.load
      local.set 4
      local.get 0
      local.get 5
      i32.store
      local.get 4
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load16_u offset=16
    i32.store16 offset=8
    local.get 0
    local.get 1
    i64.load offset=20 align=4
    i64.store offset=12 align=4
    local.get 0
    local.get 1
    v128.load offset=28 align=4
    v128.store offset=20 align=4
    local.get 0
    local.get 1
    i32.load offset=44
    i32.store offset=36
    local.get 3
    i32.load8_u offset=24
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0
    local.get 4
    i32.store8 offset=40
    local.get 0
    local.get 3
    i32.load offset=28
    local.tee 4
    i32.store offset=44
    block  ;; label = @1
      local.get 4
      i32.const 1
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 3
        v128.load offset=32 align=4
        v128.store offset=48 align=4
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=32
      local.tee 4
      local.get 4
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 0
      local.get 4
      i32.store offset=48
    end
    local.get 2
    i32.load
    local.set 4
    local.get 2
    i32.const 0
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=92 align=4
    local.get 0
    i32.const 0
    i32.store offset=72
    local.get 0
    local.get 4
    i32.store offset=68
    local.get 0
    local.get 1
    i32.load16_u offset=48
    i32.store16 offset=100
    local.get 0
    local.get 1
    i32.load8_u
    local.tee 1
    i32.store8 offset=64
    local.get 3
    i32.load offset=48
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 16
      i32.or
      local.tee 1
      i32.store8 offset=64
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=12
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=16
        local.get 3
        i32.load
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=20
        local.get 3
        i32.load offset=4
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 32
      i32.or
      i32.store8 offset=64
    end
    local.get 0)
  ;; Function 3826
  ;; Public source: GrDrawIndirectBufferAllocPool::putBackIndexed(int) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3826 (type 2) (param i32 i32)
    (local i64)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i64.extend_i32_u
      i64.const 20
      i64.mul
      local.tee 2
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.wrap_i64
      call $fn_1609
    end)
  ;; Function 3827
  ;; Public source: GrDrawIndirectBufferAllocPool::makeIndexedSpace(int, sk_sp<GrBuffer const>*, unsigned long*) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3827 (type 9) (param i32 i32 i32 i32 i32)
    (local i64)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 2
      i64.extend_i32_u
      i64.const 20
      i64.mul
      local.tee 5
      i64.const 32
      i64.shr_u
      i64.const 0
      i64.ne
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 5
      i32.wrap_i64
      i32.const 4
      local.get 3
      local.get 4
      call $fn_2199
      i32.store
      return
    end
    local.get 3
    i32.load
    local.set 1
    local.get 3
    i32.const 0
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 4
    i32.const 0
    i32.store
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 3828
  ;; Public source: GrDrawIndirectBufferAllocPool::putBack(int) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3828 (type 2) (param i32 i32)
    local.get 1
    i32.const 1
    i32.sub
    i32.const 268435454
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 4
      i32.shl
      call $fn_1609
    end)
  ;; Function 3829
  ;; Public source: GrDrawIndirectBufferAllocPool::makeSpace(int, sk_sp<GrBuffer const>*, unsigned long*) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3829 (type 9) (param i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 2
      i32.const 268435456
      i32.ge_u
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      i32.const 4
      i32.shl
      i32.const 4
      local.get 3
      local.get 4
      call $fn_2199
      i32.store
      return
    end
    local.get 3
    i32.load
    local.set 1
    local.get 3
    i32.const 0
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 4
    i32.const 0
    i32.store
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 3830
  ;; Public source: GrIndexBufferAllocPool::makeSpaceAtLeast(int, int, sk_sp<GrBuffer const>*, int*, int*) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3830 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 3
    i32.load
    local.set 7
    local.get 3
    i32.const 0
    i32.store
    local.get 7
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 4
    i32.const 0
    i32.store
    local.get 5
    i32.const 0
    i32.store
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      local.get 2
      i32.const 1
      i32.shl
      i32.const 2
      local.get 3
      local.get 6
      i32.const 12
      i32.add
      local.get 6
      i32.const 8
      i32.add
      call $fn_3834
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 6
      i32.load offset=12
      i32.const 1
      i32.shr_u
      i32.store
      local.get 5
      local.get 6
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.store
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 3831
  ;; Public source: GrIndexBufferAllocPool::makeSpace(int, sk_sp<GrBuffer const>*, int*) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3831 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.load
    local.set 5
    local.get 2
    i32.const 0
    i32.store
    local.get 5
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 3
    i32.const 0
    i32.store
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.const 2
      local.get 2
      local.get 4
      i32.const 12
      i32.add
      call $fn_2199
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.load offset=12
      i32.const 1
      i32.shr_u
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 3832
  ;; Public source: GrVertexBufferAllocPool::makeSpaceAtLeast(unsigned long, int, int, sk_sp<GrBuffer const>*, int*, int*) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3832 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 4
    i32.load
    local.set 8
    local.get 4
    i32.const 0
    i32.store
    local.get 8
    if  ;; label = @1
      local.get 8
      local.get 8
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 5
    i32.const 0
    i32.store
    local.get 6
    i32.const 0
    i32.store
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      i64.extend_i32_u
      local.tee 10
      local.get 2
      i64.extend_i32_u
      i64.mul
      local.tee 11
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 10
      local.get 3
      i64.extend_i32_u
      i64.mul
      local.tee 10
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 0
      local.get 11
      i32.wrap_i64
      local.get 10
      i32.wrap_i64
      local.get 1
      local.get 4
      local.get 7
      i32.const 12
      i32.add
      local.get 7
      i32.const 8
      i32.add
      call $fn_3834
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 7
      i32.load offset=12
      local.get 1
      i32.div_u
      i32.store
      local.get 6
      local.get 7
      i32.load offset=8
      local.get 1
      i32.div_u
      i32.store
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 9)
  ;; Function 3833
  ;; Public source: GrVertexBufferAllocPool::makeSpace(unsigned long, int, sk_sp<GrBuffer const>*, int*) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3833 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i32.load
    local.set 6
    local.get 3
    i32.const 0
    i32.store
    local.get 6
    if  ;; label = @1
      local.get 6
      local.get 6
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 4
    i32.const 0
    i32.store
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i64.extend_i32_u
      local.get 2
      i64.extend_i32_u
      i64.mul
      local.tee 8
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 0
      local.get 8
      i32.wrap_i64
      local.get 1
      local.get 3
      local.get 5
      i32.const 12
      i32.add
      call $fn_2199
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i32.load offset=12
      local.get 1
      i32.div_u
      i32.store
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 3834
  ;; Public source: GrBufferAllocPool::makeSpaceAtLeast(unsigned long, unsigned long, unsigned long, sk_sp<GrBuffer const>*, unsigned long*, unsigned long*) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3834 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 4
    i32.load
    local.set 7
    local.get 4
    i32.const 0
    i32.store
    local.get 7
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 5
    i32.const 0
    i32.store
    local.get 6
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        local.get 2
        i32.ge_u
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        local.get 1
        local.get 3
        i32.rem_u
        i32.sub
        local.get 3
        i32.rem_u
        local.tee 1
        i32.add
        local.tee 7
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=36
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            i32.load offset=8
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            i32.const 4
            i32.sub
            i32.load
            local.tee 9
            local.get 9
            i32.load
            i32.load offset=16
            call_indirect (type 1)
            local.get 1
            i32.const 8
            i32.sub
            i32.load
            local.tee 10
            i32.sub
            local.tee 9
            local.get 3
            i32.rem_u
            i32.sub
            local.get 3
            i32.rem_u
            local.tee 1
            local.get 7
            i32.add
            local.tee 11
            local.get 1
            i32.lt_u
            br_if 2 (;@2;)
            local.get 1
            local.set 8
            local.get 10
            local.get 11
            i32.ge_u
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 8
          i32.const 0
          local.set 9
          local.get 0
          local.get 2
          local.get 7
          local.get 2
          local.get 7
          i32.gt_u
          select
          call $fn_3835
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 8
        if  ;; label = @3
          local.get 0
          i32.load offset=36
          local.get 9
          i32.add
          i32.const 0
          local.get 8
          memory.fill
        end
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.tee 1
        i32.const 8
        i32.sub
        local.tee 2
        local.get 2
        i32.load
        local.get 8
        i32.sub
        local.tee 7
        i32.store
        local.get 0
        local.get 0
        i32.load offset=4
        local.get 8
        i32.add
        i32.store offset=4
        local.get 5
        local.get 8
        local.get 9
        i32.add
        local.tee 5
        i32.store
        local.get 7
        local.get 3
        i32.rem_u
        local.set 3
        local.get 1
        i32.const 4
        i32.sub
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 4
        i32.load
        local.set 2
        local.get 4
        local.get 1
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 6
        local.get 7
        local.get 3
        i32.sub
        local.tee 1
        i32.store
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        local.tee 2
        local.get 2
        i32.load
        local.get 1
        i32.sub
        i32.store
        local.get 0
        local.get 0
        i32.load offset=4
        local.get 1
        i32.add
        i32.store offset=4
        local.get 0
        i32.load offset=36
        local.get 5
        i32.add
        local.set 8
      end
      local.get 8
      return
    end
    unreachable)
  ;; Function 3835
  ;; Public source: GrBufferAllocPool::createBlock(unsigned long) | src/gpu/ganesh/GrBufferAllocPool.cpp | match: likely
  (func $fn_3835 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 1610612736
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      i32.const 1
      call $fn_470
      local.tee 2
      i32.const 0
      i32.store offset=4
      i32.const 32768
      local.get 1
      local.get 1
      i32.const 32768
      i32.le_u
      select
      local.set 5
      global.get 0
      i32.const 16
      i32.sub
      local.tee 3
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          local.tee 4
          i32.load offset=8
          i32.load offset=16
          local.tee 1
          i32.const 131072
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.load offset=16
            i32.load offset=68
            local.set 7
            local.get 0
            i32.load offset=32
            local.set 4
            local.get 1
            i32.const 2048
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.const 2
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=20
          local.tee 4
          if  ;; label = @4
            local.get 3
            i32.const 12
            i32.add
            local.get 4
            local.get 5
            local.get 1
            i32.const 4194304
            i32.and
            i32.const 22
            i32.shr_u
            call $fn_3837
            local.get 6
            local.get 3
            i32.load offset=12
            i32.store offset=12
            br 2 (;@2;)
          end
          local.get 6
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 5
            i32.const 1
            i32.sub
            i32.const -18
            i32.gt_u
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.get 5
            i32.const 16
            i32.add
            i32.const 0
            call $fn_313
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 1
            local.get 5
            i32.store offset=12
            local.get 1
            i32.const 1
            i32.store offset=4
            local.get 1
            local.get 1
            i32.const 16
            i32.add
            i32.store offset=8
            local.get 1
            i32.const 1838292
            i32.store
            local.get 1
          end
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 3
        i32.const 8
        i32.add
        local.get 7
        local.get 5
        local.get 4
        i32.const 0
        call $fn_2203
        local.get 6
        local.get 3
        i32.load offset=8
        local.tee 1
        i32.const 140
        i32.add
        i32.const 0
        local.get 1
        select
        i32.store offset=12
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      i32.load offset=4
      local.set 3
      local.get 2
      local.get 6
      i32.load offset=12
      local.tee 1
      i32.store offset=4
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 0)
        local.get 2
        i32.load offset=4
        local.set 1
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=16
                call_indirect (type 1)
                local.get 5
                i32.lt_u
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=4
                local.tee 1
                local.get 1
                i32.load
                i32.load offset=16
                call_indirect (type 1)
                i32.const 0
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=12
              local.tee 1
              i32.eqz
              br_if 1 (;@4;)
              local.get 0
              local.get 0
              i32.load offset=8
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              i32.const 4
              i32.sub
              i32.load
              local.tee 2
              if (result i32)  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 0)
                local.get 0
                i32.load offset=12
              else
                local.get 1
              end
              i32.const 1
              i32.sub
              i32.store offset=12
              i32.const 0
              local.set 5
              br 4 (;@1;)
            end
            local.get 2
            local.get 2
            i32.load offset=4
            local.tee 1
            local.get 1
            i32.load
            i32.load offset=16
            call_indirect (type 1)
            i32.store
            local.get 0
            i32.load offset=36
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=12
            local.tee 1
            i32.const 1
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.tee 4
            i32.const 12
            i32.sub
            local.tee 1
            i32.load
            local.tee 3
            local.get 3
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            br_if 1 (;@3;)
            local.get 1
            i32.load
            local.set 1
            local.get 3
            i32.const 140
            i32.sub
            i32.load offset=144
            if  ;; label = @5
              local.get 1
              i32.const 140
              i32.sub
              local.tee 1
              i32.load offset=112
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load offset=156
                i32.const 4
                i32.ne
                local.get 1
                i32.load
                i32.load offset=64
                call_indirect (type 2)
                local.get 1
                i32.const 0
                i32.store offset=144
              end
              br 2 (;@3;)
            end
            block (result i32)  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=16
              call_indirect (type 1)
              local.get 4
              i32.const 16
              i32.sub
              local.tee 3
              i32.load
              i32.sub
              local.set 1
              local.get 3
              i32.load offset=4
              i32.const 140
              i32.sub
              local.set 4
              block  ;; label = @6
                local.get 0
                i32.load offset=28
                i32.load offset=8
                local.tee 7
                i32.load offset=32
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 7
                i32.load offset=36
                i32.le_u
                br_if 0 (;@6;)
                local.get 4
                call $fn_1279
                local.tee 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                if  ;; label = @7
                  local.get 7
                  local.get 0
                  i32.load offset=36
                  local.get 1
                  memory.copy
                end
                local.get 3
                i32.load offset=4
                i32.const 140
                i32.sub
                local.tee 1
                i32.load offset=112
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=156
                  i32.const 4
                  i32.ne
                  local.get 1
                  i32.load
                  i32.load offset=64
                  call_indirect (type 2)
                  local.get 1
                  i32.const 0
                  i32.store offset=144
                end
                i32.const 1
                br 1 (;@5;)
              end
              local.get 4
              local.get 0
              i32.load offset=36
              local.get 1
              call $fn_1076
            end
            br_if 1 (;@3;)
            i32.const 0
            local.set 5
            local.get 0
            i32.const 0
            i32.store offset=36
            local.get 0
            call $fn_3836
            br 3 (;@1;)
          end
          unreachable
        end
        local.get 0
        i32.const 0
        i32.store offset=36
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.load offset=4
          i32.load offset=8
          local.tee 1
          i32.store offset=36
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          i32.load offset=8
          local.tee 1
          i32.load offset=32
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 1
          i32.load offset=36
          i32.le_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.load offset=4
          i32.const 140
          i32.sub
          call $fn_1279
          local.tee 1
          i32.store offset=36
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=36
        local.set 1
      end
      i32.const 1
      local.set 5
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.set 1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 3
      global.set 0
      local.get 0
      i32.load offset=24
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=24
          i32.const 1
          local.set 4
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=4
          local.get 1
          br_if 1 (;@2;)
          local.get 2
          call $free_if_nonzero_208
          br 1 (;@2;)
        end
        local.get 2
        if  ;; label = @3
          i32.const 1
          local.set 4
          local.get 1
          local.get 2
          i32.load offset=12
          i32.le_u
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 2
            if  ;; label = @5
              local.get 3
              i32.const 12
              i32.add
              local.get 2
              local.get 1
              local.get 0
              i32.load offset=28
              i32.load offset=8
              i32.load offset=16
              i32.const 4194304
              i32.and
              i32.const 22
              i32.shr_u
              call $fn_3837
              local.get 3
              i32.load offset=12
              br 1 (;@4;)
            end
            i32.const 0
            local.get 1
            i32.const -17
            i32.gt_u
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.get 1
            i32.const 16
            i32.add
            i32.const 0
            call $fn_313
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 2
            local.get 1
            i32.store offset=12
            local.get 2
            i32.const 1
            i32.store offset=4
            local.get 2
            local.get 2
            i32.const 16
            i32.add
            i32.store offset=8
            local.get 2
            i32.const 1838292
            i32.store
            local.get 2
          end
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=24
          local.set 1
          local.get 0
          local.get 2
          i32.store offset=24
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 4
          i32.store offset=4
          local.get 4
          br_if 0 (;@3;)
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 2
        i32.const 0
        i32.ne
        local.set 4
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        call $fn_3836
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=24
      i32.load offset=8
      i32.store offset=36
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 3836
  ;; Public source: GrBufferAllocPool::destroyBlock() | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  (func $fn_3836 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
        local.get 0
        i32.load offset=12
        local.set 1
      end
      local.get 0
      i32.const 0
      i32.store offset=36
      local.get 0
      local.get 1
      i32.const 1
      i32.sub
      i32.store offset=12
      return
    end
    unreachable)
  ;; Function 3837
  (func $fn_3837 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 32768
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=8
                    local.tee 8
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=4
                    local.set 9
                    loop  ;; label = @9
                      local.get 9
                      local.get 5
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 7
                      i32.load
                      local.tee 10
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 7
                      local.get 4
                      local.get 10
                      i32.load offset=4
                      i32.const 1
                      i32.eq
                      select
                      local.set 4
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 8
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 4
                    br_if 5 (;@3;)
                  end
                  local.get 6
                  i32.const 0
                  i32.store8 offset=12
                  local.get 2
                  i32.const 1
                  i32.sub
                  i32.const -18
                  i32.gt_u
                  br_if 2 (;@5;)
                  local.get 2
                  i32.const 16
                  i32.add
                  i32.const 0
                  call $fn_313
                  local.tee 5
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 5
                  local.get 2
                  i32.store offset=12
                  local.get 5
                  i32.const 1
                  i32.store offset=4
                  local.get 5
                  local.get 5
                  i32.const 16
                  i32.add
                  i32.store offset=8
                  local.get 5
                  i32.const 1838292
                  i32.store
                  local.get 6
                  local.get 5
                  i32.store offset=8
                  local.get 6
                  i32.const 8
                  i32.add
                  local.set 4
                  br 5 (;@2;)
                end
                local.get 4
                i32.eqz
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              local.get 0
              i32.const 0
              i32.store
              br 4 (;@1;)
            end
            local.get 0
            i32.const 0
            i32.store
            br 3 (;@1;)
          end
          i32.const 32784
          i32.const 0
          call $fn_313
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 32768
            i32.store offset=12
            local.get 4
            i32.const 1
            i32.store offset=4
            local.get 4
            local.get 4
            i32.const 16
            i32.add
            i32.store offset=8
            local.get 4
            i32.const 1838292
            i32.store
          end
          local.get 1
          i32.load offset=4
          local.tee 8
          local.get 5
          i32.const 3
          i32.shl
          local.tee 5
          local.tee 9
          i32.add
          local.tee 7
          i32.load
          local.set 2
          local.get 7
          local.get 4
          i32.store
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load offset=4
            i32.const 1
            i32.sub
            local.tee 7
            i32.store offset=4
            local.get 7
            br_if 0 (;@4;)
            local.get 2
            call $free_if_nonzero_208
            local.get 5
            local.get 1
            i32.load offset=4
            local.tee 8
            i32.add
            i32.load
            local.set 4
          end
          local.get 4
          if  ;; label = @4
            local.get 8
            local.get 9
            i32.add
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        i32.const 0
        local.set 5
        local.get 6
        i32.const 0
        i32.store8 offset=12
        local.get 6
        i32.const 0
        i32.store offset=8
      end
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load8_u offset=4
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.store8 offset=4
        local.get 4
        i32.load
        local.tee 1
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 4
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 0
      local.get 1
      i32.store
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 0
      i32.store offset=4
      local.get 0
      br_if 0 (;@1;)
      local.get 5
      call $free_if_nonzero_208
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3838
  ;; Public source: GrRenderTask::isInstantiated() const | src/gpu/ganesh/GrRenderTask.cpp | match: exact
  (func $fn_3838 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=28
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=24
    local.tee 0
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.set 1
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=8
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=112
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1
      return
    end
    i32.const 0)
  ;; Function 3839
  ;; Public source: first_axis_intersection(double const*, bool, double, double*) | src/core/SkGeometry.cpp | match: exact
  (func $fn_3839 (type 113) (param i32 i32 f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64 f64 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 0
    i32.const 8
    i32.const 0
    local.get 1
    select
    i32.add
    local.tee 0
    v128.load64_splat offset=48
    local.set 18
    local.get 0
    v128.load64_zero offset=32
    local.set 19
    local.get 0
    f64.load offset=16
    local.set 10
    local.get 4
    local.get 0
    f64.load
    local.tee 11
    f64.store offset=56
    local.get 4
    local.get 10
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    local.tee 12
    local.get 11
    f64.const 0x1.8p+1 (;=3;)
    f64.mul
    local.tee 13
    f64.sub
    f64.store offset=48
    local.get 4
    local.get 18
    local.get 19
    local.get 10
    f64x2.replace_lane 1
    v128.const i32x4 0x00000000 0x40080000 0x00000000 0x40180000
    f64x2.mul
    local.tee 18
    i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
    local.get 12
    local.get 11
    f64.sub
    f64x2.splat
    local.get 13
    f64x2.replace_lane 1
    local.get 18
    f64x2.sub
    f64x2.add
    v128.store offset=32 align=8
    local.get 4
    local.get 4
    f64.load offset=56
    local.get 2
    f64.sub
    local.tee 2
    f64.store offset=56
    local.get 4
    i64.const 0
    i64.store offset=16
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    block (result i32)  ;; label = @1
      local.get 4
      f64.load offset=32
      local.get 4
      f64.load offset=40
      local.get 4
      f64.load offset=48
      i32.const 0
      local.set 0
      global.get 0
      i32.const 32
      i32.sub
      local.tee 1
      global.set 0
      local.get 1
      i64.const 0
      i64.store offset=16
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store
      local.get 2
      local.get 1
      call $fn_4953
      local.tee 7
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 5
                i32.const 3
                i32.shl
                i32.add
                f64.load
                local.tee 2
                f64.const 0x1.000346dc5d639p+0 (;=1.00005;)
                f64.le
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                f64.const 0x1p+0 (;=1;)
                f64.ge
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  f64.const 0x1p+0 (;=1;)
                  call $fn_1196
                  i32.eqz
                  br_if 1 (;@6;)
                end
                f64.const 0x1p+0 (;=1;)
                local.set 2
                local.get 0
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 4
                f64.load
                f64.const 0x1p+0 (;=1;)
                call $fn_1196
                br_if 2 (;@4;)
                local.get 0
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
                local.get 4
                f64.load offset=8
                f64.const 0x1p+0 (;=1;)
                call $fn_1196
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 2
                f64.const -0x1.a36e2eb1c432dp-15 (;=-5e-05;)
                f64.ge
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                f64.const 0x0p+0 (;=0;)
                f64.le
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  f64.const 0x0p+0 (;=0;)
                  f64.eq
                  local.get 2
                  f64.abs
                  f64.const 0x1p-23 (;=1.19209e-07;)
                  f64.lt
                  i32.or
                  i32.eqz
                  br_if 1 (;@6;)
                end
                f64.const 0x0p+0 (;=0;)
                local.set 2
                local.get 0
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                local.get 4
                f64.load
                local.tee 10
                f64.const 0x0p+0 (;=0;)
                f64.eq
                local.get 10
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                i32.or
                br_if 2 (;@4;)
                local.get 0
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
                local.get 4
                f64.load offset=8
                local.tee 10
                f64.const 0x0p+0 (;=0;)
                f64.eq
                local.get 10
                f64.abs
                f64.const 0x1p-23 (;=1.19209e-07;)
                f64.lt
                i32.or
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 2
              f64.const 0x0p+0 (;=0;)
              f64.gt
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              f64.const 0x1p+0 (;=1;)
              f64.lt
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 4
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.get 2
            f64.store
            local.get 0
            i32.const 1
            i32.add
            local.set 0
          end
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 32
      i32.add
      global.set 0
      i32.const 0
      local.get 0
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.set 1
      local.get 4
      f64.load offset=56
      local.set 16
      local.get 4
      f64.load offset=48
      local.set 15
      local.get 4
      f64.load offset=40
      local.set 13
      local.get 4
      f64.load offset=32
      local.set 14
      block  ;; label = @2
        local.get 0
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            f64.load
            local.tee 2
            local.get 2
            local.get 2
            local.get 14
            local.get 13
            call $fn_594
            local.get 15
            call $fn_594
            local.get 16
            call $fn_594
            f64.abs
            f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
            f64.lt
            br_if 2 (;@2;)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        block (result i32)  ;; label = @3
          i32.const 0
          local.set 0
          i32.const 0
          local.set 1
          global.get 0
          i32.const -64
          i32.add
          local.tee 5
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 14
              local.get 14
              f64.sub
              local.get 13
              f64.mul
              local.get 15
              f64.mul
              local.get 16
              f64.mul
              local.tee 2
              local.get 2
              f64.ne
              br_if 0 (;@5;)
              local.get 5
              i32.const 126328
              v128.load align=8
              v128.store offset=32 align=8
              local.get 5
              i32.const 126312
              v128.load align=8
              v128.store offset=16 align=8
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=48
              local.get 5
              i32.const 16
              i32.add
              block (result i32)  ;; label = @6
                local.get 14
                f64.const 0x1.8p+1 (;=3;)
                f64.mul
                local.get 13
                local.get 13
                f64.add
                local.get 15
                local.get 5
                i32.const 48
                i32.add
                call $fn_2439
                local.tee 0
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.const 48
                      i32.add
                      local.get 1
                      i32.const 3
                      i32.shl
                      i32.add
                      f64.load
                      local.tee 2
                      f64.const 0x0p+0 (;=0;)
                      f64.ge
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      f64.const 0x1p+0 (;=1;)
                      f64.le
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 2
                      i32.ge_u
                      br_if 5 (;@4;)
                      local.get 5
                      local.get 6
                      i32.const 3
                      i32.shl
                      i32.add
                      local.get 2
                      f64.store
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 6
                    end
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 0
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;)
                      end
                      local.get 5
                      local.get 5
                      f64.load
                      f64.store offset=32
                      i32.const 1
                      br 3 (;@6;)
                    end
                    local.get 5
                    local.get 5
                    f64.load offset=8
                    local.tee 2
                    local.get 5
                    f64.load
                    local.tee 10
                    local.get 2
                    local.get 10
                    f64.gt
                    select
                    f64.store offset=32
                    local.get 5
                    local.get 2
                    local.get 10
                    local.get 2
                    local.get 10
                    f64.lt
                    select
                    f64.store offset=24
                    i32.const 0
                    br 2 (;@6;)
                  end
                  i32.const 0
                  local.set 0
                  local.get 6
                  i32.const 0
                  i32.lt_s
                  br_if 2 (;@5;)
                  i32.const 2
                  local.get 6
                  i32.sub
                  br 1 (;@6;)
                end
                i32.const 2
              end
              local.tee 6
              i32.const 3
              i32.shl
              i32.add
              f64.load
              local.set 2
              i32.const 0
              local.set 0
              loop  ;; label = @6
                local.get 2
                local.tee 10
                local.get 2
                local.get 2
                local.get 14
                local.get 13
                call $fn_594
                local.get 15
                call $fn_594
                local.get 16
                call $fn_594
                local.set 11
                local.get 5
                i32.const 16
                i32.add
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                i32.const 3
                i32.shl
                i32.add
                f64.load
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    f64.abs
                    f64.const 0x1.5798ee2308c3ap-27 (;=1e-08;)
                    f64.lt
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 11
                    f64.sub
                    local.get 2
                    local.get 2
                    local.get 2
                    local.get 14
                    local.get 13
                    call $fn_594
                    local.get 15
                    call $fn_594
                    local.get 16
                    call $fn_594
                    local.tee 12
                    f64.mul
                    local.tee 17
                    local.get 17
                    f64.ne
                    br_if 1 (;@7;)
                    local.get 11
                    f64.const 0x0p+0 (;=0;)
                    f64.gt
                    local.tee 7
                    local.get 12
                    f64.const 0x0p+0 (;=0;)
                    f64.gt
                    i32.and
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 1
                    block  ;; label = @9
                      local.get 11
                      f64.const 0x0p+0 (;=0;)
                      f64.lt
                      local.tee 8
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.set 11
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.set 11
                      local.get 12
                      f64.const 0x0p+0 (;=0;)
                      f64.lt
                      br_if 2 (;@7;)
                    end
                    loop  ;; label = @9
                      local.get 10
                      local.get 11
                      f64.add
                      f64.const 0x1p-1 (;=0.5;)
                      f64.mul
                      local.tee 12
                      local.get 12
                      local.get 12
                      local.get 14
                      local.get 13
                      call $fn_594
                      local.get 15
                      call $fn_594
                      local.get 16
                      call $fn_594
                      local.tee 17
                      f64.abs
                      f64.const 0x1.5798ee2308c3ap-27 (;=1e-08;)
                      f64.lt
                      if  ;; label = @10
                        local.get 12
                        local.set 10
                        br 2 (;@8;)
                      end
                      local.get 12
                      local.get 10
                      local.get 8
                      local.get 17
                      f64.const 0x0p+0 (;=0;)
                      f64.lt
                      i32.and
                      local.get 7
                      local.get 17
                      f64.const 0x0p+0 (;=0;)
                      f64.gt
                      i32.and
                      i32.or
                      local.tee 9
                      select
                      local.set 10
                      local.get 11
                      local.get 12
                      local.get 9
                      select
                      local.set 11
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.const 1000
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 10
                  f64.const 0x0p+0 (;=0;)
                  f64.ge
                  i32.eqz
                  br_if 0 (;@7;)
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 4
                      f64.load
                      local.get 10
                      f64.sub
                      f64.abs
                      f64.const 0x1.5798ee2308c3ap-27 (;=1e-08;)
                      f64.lt
                      br_if 2 (;@7;)
                      i32.const 2
                      local.get 0
                      i32.const 1
                      i32.eq
                      br_if 1 (;@8;)
                      drop
                      local.get 4
                      f64.load offset=8
                      local.get 10
                      f64.sub
                      f64.abs
                      f64.const 0x1.5798ee2308c3ap-27 (;=1e-08;)
                      f64.lt
                      br_if 2 (;@7;)
                    end
                    local.get 0
                    i32.const 3
                    i32.ge_u
                    br_if 4 (;@4;)
                    local.get 0
                    i32.const 1
                    i32.add
                  end
                  local.get 4
                  local.get 0
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 10
                  f64.store
                  local.set 0
                end
                local.get 6
                i32.const 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.const -64
            i32.sub
            global.set 0
            local.get 0
            br 1 (;@3;)
          end
          unreachable
        end
        local.tee 0
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        drop
        i32.const 0
        local.set 1
        local.get 4
        f64.load offset=56
        local.set 10
        local.get 4
        f64.load offset=48
        local.set 11
        local.get 4
        f64.load offset=40
        local.set 12
        local.get 4
        f64.load offset=32
        local.set 13
        loop  ;; label = @3
          local.get 4
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.tee 2
          local.get 2
          local.get 2
          local.get 13
          local.get 12
          call $fn_594
          local.get 11
          call $fn_594
          local.get 10
          call $fn_594
          f64.abs
          f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
          f64.lt
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      f64.store
      i32.const 1
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3840
  ;; Initial table slot: 7172
  (func $fn_3840 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load8_u offset=188
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=180
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1838180
    i32.store
    local.get 0
    i32.load8_u offset=92
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=72
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=28
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=24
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
    i32.load8_u offset=32
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 3841
  (func $fn_3841 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 15
    global.set 0
    local.get 0
    i64.const 0
    i64.store offset=3632 align=4
    local.get 0
    i32.load offset=3640
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=3640
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 7
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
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
        local.set 6
        local.get 2
        i32.const 36
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 48
          i32.sub
          local.set 5
          local.get 1
          i32.const 36
          i32.sub
          local.set 9
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 12
          i32.sub
          local.set 10
          local.get 1
          local.get 6
          i32.const 1
          i32.add
          local.tee 12
          i32.const 1073741820
          i32.and
          local.tee 6
          i32.const -12
          i32.mul
          i32.add
          local.set 1
          loop  ;; label = @4
            local.get 5
            local.get 4
            i32.const -12
            i32.mul
            local.tee 2
            i32.add
            local.tee 11
            local.get 2
            local.get 9
            i32.add
            local.tee 16
            local.get 2
            local.get 8
            i32.add
            local.tee 14
            local.get 2
            local.get 10
            i32.add
            local.tee 2
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 19
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.store
            end
            local.get 19
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 19
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 16
              i32.const 0
              i32.store
            end
            local.get 19
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 11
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
          local.get 6
          local.get 12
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
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=3644
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.load offset=68
      local.set 16
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.load offset=12
        local.tee 1
        i32.store offset=3644
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=3648
        end
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 2
        i32.load offset=4
        call $fn_3844
        block  ;; label = @3
          local.get 0
          i32.load offset=3652
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.store offset=3652
            local.get 0
            local.get 2
            i32.store offset=3656
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
          local.tee 6
          local.get 1
          i32.load offset=8
          i32.le_u
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.store offset=12
            local.get 0
            local.get 2
            i32.store offset=3652
            br 1 (;@3;)
          end
          local.get 6
          local.get 0
          i32.load offset=3656
          local.tee 3
          i32.load offset=8
          i32.ge_u
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=12
            local.get 0
            local.get 2
            i32.store offset=3656
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 6
            local.get 1
            local.tee 3
            i32.load offset=12
            local.tee 1
            i32.load offset=8
            i32.gt_u
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 1
          i32.store offset=12
          local.get 3
          local.get 2
          i32.store offset=12
        end
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.load offset=8
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=160
          if  ;; label = @4
            local.get 1
            i32.load offset=120
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            local.get 15
            local.get 1
            i32.store offset=12
            local.get 15
            i32.const 12
            i32.add
            local.get 16
            call $fn_2169
            br_if 1 (;@3;)
            local.get 2
            i32.load
            local.get 0
            i32.const 1
            i32.store8 offset=3684
            i32.load8_u offset=170
            br_if 3 (;@1;)
            local.get 0
            i32.const 1
            i32.store8 offset=3685
            br 3 (;@1;)
          end
          local.get 2
          i32.const 0
          local.set 7
          global.get 0
          i32.const 112
          i32.sub
          local.tee 4
          global.set 0
          local.get 4
          local.get 1
          i32.store offset=96
          local.get 4
          local.get 0
          i32.load
          i32.load offset=68
          i32.store offset=92
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=28
              call_indirect (type 1)
              local.tee 5
              i32.load
              local.tee 3
              i32.load offset=4
              local.tee 6
              i32.const 65535
              i32.and
              if  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=3672
                  local.tee 2
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 8
                  i32.add
                  local.set 9
                  local.get 6
                  i32.const 14
                  i32.shr_u
                  i32.const 262140
                  i32.and
                  local.set 8
                  i32.const 1
                  local.get 3
                  i32.load
                  local.tee 1
                  local.get 1
                  i32.const 1
                  i32.le_u
                  select
                  local.tee 10
                  local.get 2
                  i32.const 1
                  i32.sub
                  i32.and
                  local.set 1
                  local.get 0
                  i32.load offset=3676
                  local.set 12
                  loop  ;; label = @8
                    local.get 12
                    local.get 1
                    i32.const 52
                    i32.mul
                    i32.add
                    local.tee 6
                    i32.load
                    local.tee 11
                    i32.eqz
                    br_if 1 (;@7;)
                    block  ;; label = @9
                      local.get 10
                      local.get 11
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i64.load align=1
                      local.get 6
                      i32.load offset=4
                      local.tee 11
                      i64.load align=1
                      i64.ne
                      br_if 0 (;@9;)
                      local.get 9
                      local.get 11
                      i32.const 8
                      i32.add
                      local.get 8
                      call $fn_219
                      i32.eqz
                      br_if 4 (;@5;)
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
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i64.const 0
                i64.store offset=60 align=4
                local.get 4
                local.get 4
                i32.const 60
                i32.add
                local.tee 1
                i32.store offset=56
                local.get 4
                local.get 4
                i32.const 92
                i32.add
                i32.store offset=108
                local.get 4
                local.get 4
                i32.const 56
                i32.add
                i32.store offset=104
                local.get 4
                local.get 4
                i32.const 96
                i32.add
                i32.store offset=100
                local.get 0
                i32.const 3588
                i32.add
                local.get 4
                i32.const 100
                i32.add
                call $fn_3846
                local.set 12
                local.get 1
                local.get 4
                i32.load offset=56
                local.tee 3
                i32.ne
                if  ;; label = @7
                  local.get 3
                  call $free_if_nonzero_208
                end
                local.get 4
                i32.const 0
                i32.store offset=48
                local.get 4
                i64.const 0
                i64.store offset=16 align=4
                local.get 4
                local.get 4
                i32.const 16
                i32.add
                local.tee 10
                i32.store offset=12
                local.get 4
                i32.const 12
                i32.add
                local.tee 1
                local.get 5
                call $fn_655
                global.get 0
                i32.const 48
                i32.sub
                local.tee 2
                global.set 0
                local.get 2
                i32.const 0
                i32.store offset=36
                local.get 2
                i64.const 0
                i64.store offset=4 align=4
                local.get 2
                local.get 2
                i32.const 4
                i32.add
                local.tee 11
                i32.store
                local.get 2
                local.get 1
                call $fn_655
                local.get 2
                local.get 12
                i32.store offset=44
                local.get 0
                i32.const 3668
                i32.add
                local.tee 6
                i32.load offset=4
                local.tee 1
                i32.const 3
                i32.mul
                local.get 6
                i32.load
                i32.const 2
                i32.shl
                i32.le_s
                if  ;; label = @7
                  i32.const 0
                  local.set 9
                  local.get 6
                  i32.const 0
                  i32.store
                  local.get 6
                  i32.load offset=4
                  local.set 8
                  local.get 6
                  i32.const 4
                  local.get 1
                  i32.const 1
                  i32.shl
                  local.get 1
                  i32.const 0
                  i32.le_s
                  select
                  local.tee 5
                  i32.store offset=4
                  local.get 6
                  i32.load offset=8
                  local.set 7
                  i32.const -1
                  i32.const -1
                  local.get 5
                  i64.extend_i32_u
                  i64.const 52
                  i64.mul
                  local.tee 18
                  i32.wrap_i64
                  local.tee 1
                  i32.const 4
                  i32.add
                  local.tee 3
                  local.get 1
                  local.get 3
                  i32.gt_u
                  select
                  local.get 18
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  select
                  call $allocate_or_abort_207
                  local.tee 1
                  local.get 5
                  i32.store
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 3
                  block  ;; label = @8
                    local.get 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    local.set 1
                    local.get 5
                    i32.const 52
                    i32.mul
                    local.tee 5
                    i32.const 52
                    i32.sub
                    local.tee 14
                    i32.const 52
                    i32.div_u
                    local.tee 13
                    i32.const 7
                    i32.and
                    i32.const 7
                    i32.ne
                    if  ;; label = @9
                      local.get 13
                      i32.const 1
                      i32.add
                      i32.const 7
                      i32.and
                      local.set 13
                      loop  ;; label = @10
                        local.get 1
                        i32.const 0
                        i32.store
                        local.get 1
                        i32.const 52
                        i32.add
                        local.set 1
                        local.get 9
                        i32.const 1
                        i32.add
                        local.tee 9
                        local.get 13
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 14
                    i32.const 364
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 5
                    i32.add
                    local.set 5
                    loop  ;; label = @9
                      local.get 1
                      i32.const 0
                      i32.store offset=364
                      local.get 1
                      i32.const 0
                      i32.store offset=312
                      local.get 1
                      i32.const 0
                      i32.store offset=260
                      local.get 1
                      i32.const 0
                      i32.store offset=208
                      local.get 1
                      i32.const 0
                      i32.store offset=156
                      local.get 1
                      i32.const 0
                      i32.store offset=104
                      local.get 1
                      i32.const 0
                      i32.store offset=52
                      local.get 1
                      i32.const 0
                      i32.store
                      local.get 1
                      i32.const 416
                      i32.add
                      local.tee 1
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 6
                  local.get 3
                  i32.store offset=8
                  i32.const 0
                  local.set 1
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 7
                          local.get 1
                          i32.const 52
                          i32.mul
                          i32.add
                          local.tee 3
                          i32.load
                          if  ;; label = @12
                            local.get 6
                            local.get 3
                            i32.const 4
                            i32.add
                            call $fn_3845
                          end
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 8
                          i32.ne
                          br_if 0 (;@11;)
                          br 2 (;@9;)
                        end
                        unreachable
                      end
                      local.get 7
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 7
                    i32.const 4
                    i32.sub
                    local.tee 9
                    i32.load
                    local.tee 1
                    if  ;; label = @9
                      local.get 7
                      local.get 1
                      i32.const 52
                      i32.mul
                      i32.add
                      local.set 1
                      loop  ;; label = @10
                        local.get 1
                        i32.const 52
                        i32.sub
                        local.tee 3
                        i32.load
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            i32.const 12
                            i32.sub
                            i32.load
                            local.tee 5
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 5
                            i32.const -1
                            i32.atomic.rmw.add
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 5
                            i32.load offset=4
                            local.tee 8
                            if  ;; label = @13
                              local.get 5
                              i32.load offset=12
                              local.get 5
                              i32.load offset=8
                              local.get 8
                              call_indirect (type 2)
                            end
                            local.get 5
                            call $free
                          end
                          local.get 1
                          i32.const 48
                          i32.sub
                          i32.load
                          local.tee 5
                          local.get 1
                          i32.const 44
                          i32.sub
                          i32.ne
                          if  ;; label = @12
                            local.get 5
                            call $free_if_nonzero_208
                          end
                          local.get 3
                          i32.const 0
                          i32.store
                        end
                        local.get 3
                        local.tee 1
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 9
                    call $free
                  end
                end
                local.get 6
                local.get 2
                call $fn_3845
                block  ;; label = @7
                  local.get 2
                  i32.load offset=36
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=4
                  local.tee 3
                  if  ;; label = @8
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
                local.get 11
                local.get 2
                i32.load
                local.tee 1
                i32.ne
                if  ;; label = @7
                  local.get 1
                  call $free_if_nonzero_208
                end
                local.get 2
                i32.const 48
                i32.add
                global.set 0
                block  ;; label = @7
                  local.get 4
                  i32.load offset=48
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=4
                  local.tee 3
                  if  ;; label = @8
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
                i32.load offset=12
                local.tee 1
                local.get 10
                i32.eq
                br_if 2 (;@4;)
                local.get 1
                call $free_if_nonzero_208
                br 2 (;@4;)
              end
              local.get 4
              i64.const 0
              i64.store offset=60 align=4
              local.get 4
              local.get 4
              i32.const 60
              i32.add
              local.tee 14
              i32.store offset=56
              local.get 0
              i32.load
              i32.load offset=8
              i32.load offset=120
              local.get 4
              i32.const 56
              i32.add
              local.set 5
              global.get 0
              i32.const 32
              i32.sub
              local.tee 3
              global.set 0
              local.get 1
              local.get 1
              i32.load
              i32.load offset=24
              call_indirect (type 1)
              local.tee 2
              if (result i32)  ;; label = @6
                local.get 2
                i32.load8_s offset=4
              else
                i32.const 1
              end
              local.set 9
              local.get 1
              local.get 1
              i32.load
              i32.load offset=16
              call_indirect (type 1)
              local.tee 8
              if (result i32)  ;; label = @6
                local.get 8
                call $fn_595
              else
                i32.const 0
              end
              local.set 8
              block  ;; label = @6
                local.get 1
                i32.load offset=8
                local.tee 10
                if  ;; label = @7
                  local.get 3
                  local.get 10
                  i64.load offset=140 align=4
                  i64.store offset=16
                  br 1 (;@6;)
                end
                local.get 1
                i64.load offset=120
                local.set 18
                local.get 1
                i32.load offset=128
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  local.get 18
                  i64.store offset=16
                  br 1 (;@6;)
                end
                local.get 3
                local.get 18
                i64.store offset=8
                local.get 3
                local.get 18
                i64.store offset=24
                local.get 3
                i32.const 16
                i32.add
                local.get 3
                i32.const 8
                i32.add
                call $fn_1427
              end
              local.get 1
              i32.load8_u offset=171
              local.set 10
              local.get 3
              local.get 3
              i64.load offset=16
              i64.store
              local.get 1
              i32.const 16
              i32.add
              local.get 3
              local.get 2
              i32.const 0
              i32.ne
              local.get 9
              local.get 8
              local.get 10
              local.get 5
              call $fn_2223
              local.get 3
              i32.const 32
              i32.add
              global.set 0
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=3620
                    local.tee 2
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 3616
                    i32.add
                    local.set 8
                    local.get 4
                    i32.load offset=56
                    local.tee 6
                    i32.const 8
                    i32.add
                    local.set 5
                    i32.const 1
                    local.get 6
                    i32.load
                    local.tee 1
                    local.get 1
                    i32.const 1
                    i32.le_u
                    select
                    local.tee 9
                    local.get 2
                    i32.const 1
                    i32.sub
                    i32.and
                    local.set 1
                    local.get 0
                    i32.load offset=3624
                    local.set 10
                    loop  ;; label = @9
                      local.get 10
                      local.get 1
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 3
                      i32.load
                      local.tee 12
                      i32.eqz
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 9
                        local.get 12
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i64.load align=1
                        local.get 3
                        i32.load offset=4
                        local.tee 3
                        i32.load
                        local.tee 12
                        i32.load offset=4
                        local.tee 11
                        i64.load align=1
                        i64.ne
                        br_if 0 (;@10;)
                        local.get 5
                        local.get 11
                        i32.const 8
                        i32.add
                        local.get 6
                        i32.load16_u offset=6
                        i32.const 2
                        i32.shl
                        call $fn_219
                        i32.eqz
                        br_if 3 (;@7;)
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
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  local.get 4
                  i32.const 92
                  i32.add
                  i32.store offset=108
                  local.get 4
                  local.get 4
                  i32.const 56
                  i32.add
                  i32.store offset=104
                  local.get 4
                  local.get 4
                  i32.const 96
                  i32.add
                  i32.store offset=100
                  local.get 0
                  i32.const 3588
                  i32.add
                  local.get 4
                  i32.const 100
                  i32.add
                  call $fn_3846
                  local.set 12
                  br 1 (;@6;)
                end
                local.get 3
                local.get 3
                i32.load offset=8
                i32.const 1
                i32.sub
                i32.store offset=8
                block  ;; label = @7
                  local.get 3
                  i32.load offset=4
                  local.tee 1
                  if  ;; label = @8
                    local.get 3
                    local.get 1
                    i32.load
                    i32.store
                    local.get 3
                    local.get 1
                    i32.load offset=4
                    i32.store offset=4
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 10
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=4
                    local.tee 5
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=56
                    local.tee 2
                    i32.const 8
                    i32.add
                    local.set 6
                    i32.const 1
                    local.get 2
                    i32.load
                    local.tee 1
                    local.get 1
                    i32.const 1
                    i32.le_u
                    select
                    local.tee 11
                    local.get 5
                    i32.const 1
                    i32.sub
                    i32.and
                    local.set 1
                    local.get 8
                    i32.load offset=8
                    local.set 9
                    loop  ;; label = @9
                      local.get 9
                      local.get 1
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 7
                      i32.load
                      local.tee 13
                      i32.eqz
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 11
                          local.get 13
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 2
                          i64.load align=1
                          local.get 7
                          i32.load offset=4
                          i32.load
                          i32.load offset=4
                          local.tee 13
                          i64.load align=1
                          i64.ne
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 13
                          i32.const 8
                          i32.add
                          local.get 2
                          i32.load16_u offset=6
                          i32.const 2
                          i32.shl
                          call $fn_219
                          br_if 0 (;@11;)
                          local.get 8
                          local.get 8
                          i32.load
                          i32.const 1
                          i32.sub
                          i32.store
                          local.get 9
                          local.get 1
                          local.get 5
                          i32.const 0
                          local.get 1
                          i32.const 0
                          i32.le_s
                          select
                          i32.add
                          i32.const 1
                          i32.sub
                          local.tee 6
                          i32.const 3
                          i32.shl
                          i32.add
                          local.set 11
                          loop  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 11
                                i32.load
                                local.tee 10
                                if  ;; label = @15
                                  local.get 1
                                  local.set 2
                                  local.get 5
                                  i32.const 1
                                  i32.sub
                                  local.set 13
                                  local.get 6
                                  local.set 1
                                  loop  ;; label = @16
                                    local.get 2
                                    local.get 10
                                    local.get 13
                                    i32.and
                                    local.tee 6
                                    i32.gt_s
                                    local.get 1
                                    local.get 6
                                    i32.le_s
                                    local.tee 17
                                    i32.and
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      local.get 2
                                      i32.le_s
                                      br_if 3 (;@14;)
                                      local.get 2
                                      local.get 6
                                      i32.gt_s
                                      local.get 17
                                      i32.or
                                      i32.eqz
                                      br_if 3 (;@14;)
                                    end
                                    local.get 9
                                    local.get 1
                                    local.get 5
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.le_s
                                    select
                                    i32.add
                                    i32.const 1
                                    i32.sub
                                    local.tee 1
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 11
                                    i32.load
                                    local.tee 10
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 7
                                i32.load
                                if  ;; label = @15
                                  local.get 7
                                  i32.const 0
                                  i32.store
                                end
                                local.get 5
                                i32.const 5
                                i32.ge_s
                                br_if 1 (;@13;)
                                br 6 (;@8;)
                              end
                              local.get 1
                              local.get 2
                              i32.ne
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 7
                                  i32.load
                                  if  ;; label = @16
                                    local.get 7
                                    local.get 11
                                    i32.load offset=4
                                    i32.store offset=4
                                    local.get 8
                                    i32.load offset=8
                                    local.set 9
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 11
                                  i32.load offset=4
                                  i32.store offset=4
                                end
                                local.get 7
                                local.get 10
                                i32.store
                                local.get 8
                                i32.load offset=4
                                local.set 5
                              end
                              local.get 9
                              local.get 1
                              i32.const 3
                              i32.shl
                              i32.add
                              local.set 7
                              local.get 9
                              local.get 1
                              local.get 5
                              i32.const 0
                              local.get 1
                              i32.const 0
                              i32.le_s
                              select
                              i32.add
                              i32.const 1
                              i32.sub
                              local.tee 6
                              i32.const 3
                              i32.shl
                              i32.add
                              local.set 11
                              br 1 (;@12;)
                            end
                          end
                          local.get 8
                          i32.load
                          i32.const 2
                          i32.shl
                          local.get 5
                          i32.gt_s
                          br_if 1 (;@10;)
                          local.get 8
                          local.get 5
                          i32.const 1
                          i32.shr_u
                          call $fn_3843
                          br 3 (;@8;)
                        end
                        local.get 1
                        local.get 5
                        i32.const 0
                        local.get 1
                        i32.const 0
                        i32.le_s
                        select
                        i32.add
                        i32.const 1
                        i32.sub
                        local.set 1
                        local.get 10
                        i32.const 1
                        i32.add
                        local.tee 10
                        local.get 5
                        i32.ne
                        br_if 1 (;@9;)
                      end
                    end
                  end
                  local.get 3
                  local.set 1
                end
                local.get 1
                call $free
                local.get 0
                local.get 0
                i32.load offset=3628
                i32.const 1
                i32.sub
                i32.store offset=3628
              end
              local.get 4
              i32.load offset=56
              local.tee 1
              local.get 14
              i32.eq
              br_if 1 (;@4;)
              local.get 1
              call $free_if_nonzero_208
              br 1 (;@4;)
            end
            local.get 6
            i32.load offset=48
            local.set 12
          end
          local.get 4
          i32.const 112
          i32.add
          global.set 0
          local.get 12
          i32.store offset=20
        end
        local.get 0
        i32.load offset=3644
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const -1
    call $fn_3844
    local.get 0
    i32.load8_u offset=3684
    local.get 15
    i32.const 16
    i32.add
    global.set 0
    i32.const -1
    i32.xor
    i32.const 1
    i32.and)
  ;; Function 3842
  ;; Public source: skia_private::THashTable<SkTMultiMap<GrResourceAllocator::Register, skgpu::ScratchKey, GrResourceAllocator::FreePoolTraits>::ValueList*, skgpu::ScratchKey, SkTDynamicHash<SkTMultiMap<GrResourceAllocator::Register, skgpu::ScratchKey, GrResourceAllocator::FreePoolTraits>::ValueList, skgpu::ScratchKey, SkTMultiMap<GrResourceAllocator::Register, skgpu::ScratchKey, GrResourceAllocator::FreePoolTraits>::ValueList>::AdaptedTraits>::uncheckedSet(SkTMultiMap<GrResourceAllocator::Register, skgpu::ScratchKey, GrResourceAllocator::FreePoolTraits>::ValueList*&&) | src/gpu/ganesh/GrResourceAllocator.cpp | match: exact
  (func $fn_3842 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    local.get 1
    i32.load
    local.tee 7
    i32.load
    i32.load offset=4
    local.tee 4
    i32.const 8
    i32.add
    local.set 8
    i32.const 1
    local.get 4
    i32.load
    local.tee 1
    local.get 1
    i32.const 1
    i32.le_u
    select
    local.tee 5
    local.get 3
    i32.const 1
    i32.sub
    i32.and
    local.set 1
    local.get 0
    i32.load offset=8
    local.set 9
    loop  ;; label = @1
      local.get 9
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 2
      i32.load
      local.tee 6
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 5
        i32.store
        local.get 2
        local.get 7
        i32.store offset=4
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        return
      end
      block  ;; label = @2
        local.get 5
        local.get 6
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i64.load align=1
        local.get 2
        i32.load offset=4
        i32.load
        i32.load offset=4
        local.tee 6
        i64.load align=1
        i64.ne
        br_if 0 (;@2;)
        local.get 8
        local.get 6
        i32.const 8
        i32.add
        local.get 4
        i32.load16_u offset=6
        i32.const 2
        i32.shl
        call $fn_219
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        i32.store
        local.get 2
        local.get 7
        i32.store offset=4
        return
      end
      local.get 1
      local.get 3
      i32.const 0
      local.get 1
      i32.const 0
      i32.le_s
      select
      i32.add
      i32.const 1
      i32.sub
      local.set 1
      local.get 10
      i32.const 1
      i32.add
      local.tee 10
      local.get 3
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 3843
  ;; Public source: skia_private::THashTable<SkTMultiMap<GrResourceAllocator::Register, skgpu::ScratchKey, GrResourceAllocator::FreePoolTraits>::ValueList*, skgpu::ScratchKey, SkTDynamicHash<SkTMultiMap<GrResourceAllocator::Register, skgpu::ScratchKey, GrResourceAllocator::FreePoolTraits>::ValueList, skgpu::ScratchKey, SkTMultiMap<GrResourceAllocator::Register, skgpu::ScratchKey, GrResourceAllocator::FreePoolTraits>::ValueList>::AdaptedTraits>::resize(int) | src/gpu/ganesh/GrResourceAllocator.cpp | match: exact
  (func $fn_3843 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 4
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 6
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
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 7
      i32.and
      local.tee 7
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 6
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
    i32.const 0
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            i32.load
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 4
              i32.add
              call $fn_3842
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 5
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
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 11
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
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
          local.set 12
          local.get 2
          i32.const 24
          i32.sub
          local.set 13
          local.get 2
          i32.const 16
          i32.sub
          local.set 5
          local.get 2
          i32.const 8
          i32.sub
          local.set 6
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 7
          i32.const 1073741820
          i32.and
          local.tee 9
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 12
            local.get 10
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 8
            local.get 13
            local.get 0
            i32.sub
            local.tee 3
            local.get 5
            local.get 0
            i32.sub
            local.tee 1
            local.get 6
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
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 9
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
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 11
      call $free
    end)
  ;; Function 3844
  (func $fn_3844 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=3652
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 3616
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 3
        i32.load offset=8
        local.get 1
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.load offset=12
        local.tee 4
        i32.store offset=3652
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=3656
        end
        local.get 3
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 3
          i32.load offset=20
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load
          i32.load offset=8
          i32.load offset=120
          local.get 3
          i32.load8_u offset=24
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=16
          local.set 5
          local.get 3
          i32.load
          local.set 8
          i32.load8_u offset=16
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.get 8
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          i32.load offset=4
          i32.load16_u offset=4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=28
          call_indirect (type 1)
          i32.load
          i32.load16_u offset=4
          br_if 0 (;@3;)
          local.get 8
          i32.atomic.load offset=4
          local.get 5
          i32.gt_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 13
          global.get 0
          i32.const 16
          i32.sub
          local.tee 11
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load offset=4
                local.tee 7
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=4
                local.tee 12
                i32.const 8
                i32.add
                local.set 14
                i32.const 1
                local.get 12
                i32.load
                local.tee 2
                local.get 2
                i32.const 1
                i32.le_u
                select
                local.tee 15
                local.get 7
                i32.const 1
                i32.sub
                i32.and
                local.set 10
                local.get 6
                i32.load offset=8
                local.set 8
                loop  ;; label = @7
                  local.get 8
                  local.get 10
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 5
                  i32.load
                  local.tee 2
                  i32.eqz
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 2
                    local.get 15
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 12
                    i64.load align=1
                    local.get 5
                    i32.load offset=4
                    local.tee 9
                    i32.load
                    local.tee 5
                    i32.load offset=4
                    local.tee 2
                    i64.load align=1
                    i64.ne
                    br_if 0 (;@8;)
                    local.get 14
                    local.get 2
                    i32.const 8
                    i32.add
                    local.get 12
                    i32.load16_u offset=6
                    i32.const 2
                    i32.shl
                    call $fn_219
                    i32.eqz
                    br_if 3 (;@5;)
                  end
                  local.get 10
                  local.get 7
                  i32.const 0
                  local.get 10
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 10
                  local.get 13
                  i32.const 1
                  i32.add
                  local.tee 13
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              i32.const 12
              call $allocate_or_abort_207
              local.tee 2
              i64.const 4294967296
              i64.store offset=4 align=4
              local.get 2
              local.get 4
              i32.store
              local.get 11
              local.get 2
              i32.store offset=12
              local.get 7
              i32.const 3
              i32.mul
              local.get 6
              i32.load
              i32.const 2
              i32.shl
              i32.le_s
              if  ;; label = @6
                local.get 6
                i32.const 4
                local.get 7
                i32.const 1
                i32.shl
                local.get 7
                i32.const 0
                i32.le_s
                select
                call $fn_3843
              end
              local.get 6
              local.get 11
              i32.const 12
              i32.add
              call $fn_3842
              br 1 (;@4;)
            end
            i32.const 12
            call $allocate_or_abort_207
            local.tee 2
            i32.const 1
            i32.store offset=8
            local.get 2
            local.get 5
            i32.store
            local.get 2
            local.get 9
            i32.load offset=4
            i32.store offset=4
            local.get 9
            local.get 4
            i32.store
            local.get 9
            local.get 2
            i32.store offset=4
            local.get 9
            local.get 9
            i32.load offset=8
            i32.const 1
            i32.add
            i32.store offset=8
          end
          local.get 6
          local.get 6
          i32.load offset=12
          i32.const 1
          i32.add
          i32.store offset=12
          local.get 11
          i32.const 16
          i32.add
          global.set 0
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=3660
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store offset=3660
            local.get 0
            local.get 3
            i32.store offset=3664
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=4
          local.tee 5
          local.get 2
          i32.load offset=4
          i32.le_u
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=12
            local.get 0
            local.get 3
            i32.store offset=3660
            br 1 (;@3;)
          end
          local.get 5
          local.get 0
          i32.load offset=3664
          local.tee 4
          i32.load offset=4
          i32.ge_u
          if  ;; label = @4
            local.get 4
            local.get 3
            i32.store offset=12
            local.get 0
            local.get 3
            i32.store offset=3664
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 5
            local.get 2
            local.tee 4
            i32.load offset=12
            local.tee 2
            i32.load offset=4
            i32.gt_u
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 2
          i32.store offset=12
          local.get 4
          local.get 3
          i32.store offset=12
        end
        local.get 0
        i32.load offset=3652
        local.tee 3
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3845
  (func $fn_3845 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    local.get 1
    i32.load
    local.tee 5
    i32.const 8
    i32.add
    local.set 8
    i32.const 1
    local.get 5
    i32.load
    local.tee 2
    local.get 2
    i32.const 1
    i32.le_u
    select
    local.tee 6
    local.get 4
    i32.const 1
    i32.sub
    i32.and
    local.set 3
    local.get 0
    i32.load offset=8
    local.set 9
    loop  ;; label = @1
      local.get 9
      local.get 3
      i32.const 52
      i32.mul
      i32.add
      local.tee 2
      i32.load
      local.tee 7
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i64.const 0
        i64.store offset=8 align=4
        local.get 2
        local.get 2
        i32.const 8
        i32.add
        i32.store offset=4
        local.get 2
        i32.const 4
        i32.add
        local.get 1
        call $fn_655
        local.get 1
        i32.load offset=44
        local.set 1
        local.get 2
        local.get 6
        i32.store
        local.get 2
        local.get 1
        i32.store offset=48
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        return
      end
      block  ;; label = @2
        local.get 6
        local.get 7
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i64.load align=1
        local.get 2
        i32.load offset=4
        local.tee 7
        i64.load align=1
        i64.ne
        br_if 0 (;@2;)
        local.get 8
        local.get 7
        i32.const 8
        i32.add
        local.get 5
        i32.load16_u offset=6
        i32.const 2
        i32.shl
        call $fn_219
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.load offset=40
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
          local.tee 3
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=8
            local.get 3
            call_indirect (type 2)
          end
          local.get 0
          call $free
        end
        local.get 2
        i32.load offset=4
        local.tee 0
        local.get 2
        i32.const 8
        i32.add
        local.tee 3
        i32.ne
        if  ;; label = @3
          local.get 0
          call $free_if_nonzero_208
        end
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i64.const 0
        i64.store offset=8 align=4
        local.get 2
        local.get 3
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const 4
        i32.add
        local.get 1
        call $fn_655
        local.get 1
        i32.load offset=44
        local.set 0
        local.get 2
        local.get 6
        i32.store
        local.get 2
        local.get 0
        i32.store offset=48
        return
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
      local.get 10
      i32.const 1
      i32.add
      local.tee 10
      local.get 4
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 3846
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<GrResourceAllocator::Register* SkArenaAlloc::make<GrResourceAllocator::Register, GrSurfaceProxy*&, skgpu::ScratchKey, GrResourceProvider*&>(GrSurfaceProxy*&, skgpu::ScratchKey&&, GrResourceProvider*&)::'lambda'(void*)>(GrResourceAllocator::Register&&) | src/gpu/ganesh/GrResourceAllocator.cpp | match: likely
  (func $fn_3846 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.const 53
    i32.const 4
    call $fn_261
    local.set 2
    local.get 0
    i32.load offset=4
    local.set 8
    local.get 0
    local.get 2
    i32.const 48
    i32.add
    i32.store offset=4
    local.get 0
    i32.const 7171
    local.get 2
    local.get 8
    i32.sub
    call $fn_262
    local.get 1
    i32.load
    i32.load
    local.set 8
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 5
    i64.const 0
    i64.store offset=16 align=4
    local.get 5
    local.get 5
    i32.const 16
    i32.add
    local.tee 10
    i32.store offset=12
    block  ;; label = @1
      local.get 4
      local.get 5
      i32.const 12
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.load
      local.tee 6
      i32.load offset=4
      local.tee 0
      i32.const 65535
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 14
      i32.shr_u
      i32.const 262140
      i32.and
      local.tee 9
      i32.const 8
      i32.add
      local.set 7
      local.get 10
      local.set 0
      local.get 9
      i32.const 25
      i32.ge_u
      if  ;; label = @2
        local.get 7
        i32.const 2
        i32.shr_u
        i32.const 4
        call $fn_277
        local.set 0
        local.get 4
        i32.load
        local.set 6
      end
      local.get 5
      local.get 0
      i32.store offset=12
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      local.get 7
      memory.copy
    end
    local.get 1
    i32.load offset=8
    i32.load
    local.set 7
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=8 align=4
    local.get 2
    local.get 8
    i32.store
    local.get 2
    local.get 2
    i32.const 8
    i32.add
    local.tee 4
    i32.store offset=4
    block  ;; label = @1
      local.get 5
      i32.const 12
      i32.add
      local.tee 1
      local.get 2
      i32.const 4
      i32.add
      local.tee 6
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.load offset=4
      local.tee 0
      i32.const 65535
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 14
      i32.shr_u
      i32.const 262140
      i32.and
      local.tee 0
      i32.const 8
      i32.add
      local.set 9
      local.get 0
      i32.const 25
      i32.ge_u
      if  ;; label = @2
        local.get 9
        i32.const 2
        i32.shr_u
        i32.const 4
        call $fn_277
        local.set 4
      end
      local.get 6
      local.get 4
      i32.store
      local.get 9
      if  ;; label = @2
        local.get 4
        local.get 1
        i32.load
        local.get 9
        memory.copy
      end
      local.get 6
      i32.load
      local.set 4
    end
    local.get 2
    i32.const 0
    i32.store8 offset=44
    local.get 2
    i32.const 0
    i32.store offset=40
    block  ;; label = @1
      local.get 4
      i32.load16_u offset=4
      if  ;; label = @2
        local.get 7
        i32.load offset=8
        i32.load8_u offset=16
        i32.const 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 8
          local.get 8
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 3
        i32.const 25
        i32.store offset=24
        local.get 3
        i32.const 39854
        i32.store offset=20
        local.get 3
        local.get 3
        i64.load offset=20 align=4
        i64.store offset=8
        block  ;; label = @3
          local.get 7
          i32.load
          local.get 6
          call $fn_2165
          local.tee 0
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.store offset=28
            br 1 (;@3;)
          end
          local.get 0
          i32.const 128
          i32.add
          local.get 3
          i64.load offset=8 align=4
          local.tee 11
          i32.wrap_i64
          local.get 11
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          call $fn_1392
          local.get 0
          local.get 0
          i32.load
          i32.load offset=40
          call_indirect (type 0)
          local.get 3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          i32.store offset=28
        end
        local.get 3
        i32.load offset=28
        local.set 1
        i32.const 0
        local.set 0
        local.get 3
        i32.const 0
        i32.store offset=28
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.set 0
        end
        local.get 2
        i32.load offset=40
        local.set 1
        local.get 2
        local.get 0
        i32.store offset=40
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
          call $fn_241
        end
        local.get 3
        i32.load offset=28
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.const 4
        i32.add
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $fn_241
        br 1 (;@1;)
      end
      local.get 3
      i32.const 28
      i32.add
      local.get 7
      local.get 2
      i32.load
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      call $fn_883
      local.get 2
      i32.load offset=40
      local.set 0
      local.get 2
      local.get 3
      i32.load offset=28
      i32.store offset=40
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $fn_241
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 2
    local.get 10
    local.get 5
    i32.load offset=12
    local.tee 0
    i32.ne
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3847
  ;; Public source: SkTMultiMap<GrResourceAllocator::Register, skgpu::ScratchKey, GrResourceAllocator::FreePoolTraits>::~SkTMultiMap() | src/gpu/ganesh/GrResourceAllocator.cpp | match: exact
  (func $fn_3847 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 5
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.get 1
            call $free
            local.tee 1
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=4
          local.set 5
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 5
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.load offset=8
    local.set 6
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 6
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=12
      return
    end
    block  ;; label = @1
      local.get 6
      i32.const 4
      i32.sub
      local.tee 7
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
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
      if  ;; label = @2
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
        local.tee 4
        i32.const 3
        i32.shl
        i32.sub
        local.set 1
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 8
          local.get 3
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
          local.tee 5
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
          local.tee 15
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 15
          i32x4.extract_lane 1
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store
          end
          local.get 15
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 14
            i32.const 0
            i32.store
          end
          local.get 15
          i32x4.extract_lane 3
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 13
            i32.const 0
            i32.store
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 12
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        i32.const 8
        i32.sub
        local.tee 1
        i32.load
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store
        end
        local.get 1
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7
    call $free
    local.get 0
    i32.load offset=8
    local.set 4
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 8
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 9
          local.get 1
          i32.const 24
          i32.sub
          local.set 10
          local.get 1
          i32.const 16
          i32.sub
          local.set 11
          local.get 1
          i32.const 8
          i32.sub
          local.set 12
          local.get 1
          local.get 0
          i32.const 1
          i32.add
          local.tee 13
          i32.const 1073741820
          i32.and
          local.tee 7
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 9
            local.get 3
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 14
            local.get 10
            local.get 0
            i32.sub
            local.tee 5
            local.get 11
            local.get 0
            i32.sub
            local.tee 2
            local.get 12
            local.get 0
            i32.sub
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
              local.get 2
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 13
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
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
      local.get 8
      call $free
    end)
  ;; Function 3848
  (func $fn_3848 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i64.const 0
    i64.store offset=3644 align=4
    local.get 0
    i64.const 0
    i64.store offset=3660 align=4
    local.get 0
    i64.const 0
    i64.store offset=3632 align=4
    local.get 0
    i32.load offset=3640
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=3640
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
        local.set 5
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
          local.get 5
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
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const -12
            i32.mul
            local.tee 2
            i32.add
            local.tee 12
            local.get 2
            local.get 8
            i32.add
            local.tee 13
            local.get 2
            local.get 9
            i32.add
            local.tee 14
            local.get 2
            local.get 10
            i32.add
            local.tee 2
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
              local.get 2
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
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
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
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 3
    i64.const 0
    i64.store
    local.get 0
    i32.const 3668
    i32.add
    local.tee 1
    local.get 3
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.load
      i32.store
      local.get 1
      local.get 3
      i32.load offset=4
      i32.store offset=4
      local.get 3
      i32.load offset=8
      local.set 4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.load offset=8
      local.set 5
      local.get 1
      local.get 4
      i32.store offset=8
      local.get 5
      if  ;; label = @2
        local.get 5
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 5
          local.get 1
          i32.const 52
          i32.mul
          i32.add
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.const 52
            i32.sub
            local.tee 4
            i32.load
            if  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 12
                i32.sub
                i32.load
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=4
                local.tee 7
                if  ;; label = @7
                  local.get 2
                  i32.load offset=12
                  local.get 2
                  i32.load offset=8
                  local.get 7
                  call_indirect (type 2)
                end
                local.get 2
                call $free
              end
              local.get 1
              i32.const 48
              i32.sub
              i32.load
              local.tee 2
              local.get 1
              i32.const 44
              i32.sub
              i32.ne
              if  ;; label = @6
                local.get 2
                call $free_if_nonzero_208
              end
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 4
            local.tee 1
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $free
      end
      local.get 3
      i64.const 0
      i64.store align=4
    end
    local.get 3
    i32.load offset=8
    local.set 5
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 5
    if  ;; label = @1
      local.get 5
      i32.const 4
      i32.sub
      local.tee 6
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 5
        local.get 1
        i32.const 52
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 52
          i32.sub
          local.tee 4
          i32.load
          if  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 12
              i32.sub
              i32.load
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=4
              local.tee 7
              if  ;; label = @6
                local.get 2
                i32.load offset=12
                local.get 2
                i32.load offset=8
                local.get 7
                call_indirect (type 2)
              end
              local.get 2
              call $free
            end
            local.get 1
            i32.const 48
            i32.sub
            i32.load
            local.tee 2
            local.get 1
            i32.const 44
            i32.sub
            i32.ne
            if  ;; label = @5
              local.get 2
              call $free_if_nonzero_208
            end
            local.get 4
            i32.const 0
            i32.store
          end
          local.get 4
          local.tee 1
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.load offset=3620
    local.tee 4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=3624
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 1
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.get 1
            call $free
            local.tee 1
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=3620
          local.set 4
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i64.const 0
    i64.store offset=3616 align=4
    local.get 0
    i32.load offset=3624
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=3624
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 3
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 3
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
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
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const 3
            i32.shl
            local.tee 2
            i32.sub
            local.tee 12
            local.get 8
            local.get 2
            i32.sub
            local.tee 13
            local.get 9
            local.get 2
            i32.sub
            local.tee 14
            local.get 10
            local.get 2
            i32.sub
            local.tee 2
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
              local.get 2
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
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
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
          i32.const 8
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
    i32.const 0
    i32.store offset=3628
    local.get 0
    i32.const 3588
    i32.add
    call $fn_1972)
  ;; Function 3849
  ;; Public source: GrTextureEffect::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::$_3::operator()(GrTextureEffect::ShaderMode, char const*, char const*, char const*, char const*, char const*) const | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: close
  (func $fn_3849 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                br_table 0 (;@6;) 0 (;@6;) 1 (;@5;) 1 (;@5;) 2 (;@4;) 2 (;@4;) 3 (;@3;) 0 (;@6;) 0 (;@6;) 4 (;@2;)
              end
              local.get 0
              i32.load
              local.tee 0
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 1
              local.get 8
              local.get 3
              i32.store offset=4
              local.get 8
              local.get 3
              i32.store
              local.get 0
              local.get 1
              i32.add
              i32.const 83567
              local.get 8
              call $fn_213
              br 3 (;@2;)
            end
            local.get 0
            i32.load
            local.tee 2
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 6
            local.get 1
            i32.load
            local.set 0
            local.get 8
            local.get 4
            i32.store offset=52
            local.get 8
            local.get 0
            i32.store offset=48
            local.get 8
            local.get 4
            i32.store offset=44
            local.get 8
            local.get 0
            i32.store offset=40
            local.get 8
            local.get 5
            i32.store offset=36
            local.get 8
            local.get 0
            i32.store offset=32
            local.get 8
            local.get 4
            i32.store offset=28
            local.get 8
            local.get 0
            i32.store offset=24
            local.get 8
            local.get 3
            i32.store offset=20
            local.get 8
            local.get 3
            i32.store offset=16
            local.get 2
            local.get 6
            i32.add
            i32.const 83382
            local.get 8
            i32.const 16
            i32.add
            call $fn_213
            br 2 (;@2;)
          end
          local.get 0
          i32.load
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 9
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 9
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          i32.const 24235
          call $fn_224
          local.get 0
          i32.load
          local.tee 9
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 10
          local.get 1
          i32.load
          local.set 2
          local.get 8
          local.get 4
          i32.store offset=140
          local.get 8
          local.get 2
          i32.store offset=136
          local.get 8
          local.get 5
          i32.store offset=132
          local.get 8
          local.get 2
          i32.store offset=128
          local.get 9
          local.get 10
          i32.add
          i32.const 83279
          local.get 8
          i32.const 128
          i32.add
          call $fn_213
          local.get 0
          i32.load
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 82758
          i32.const 0
          call $fn_213
          local.get 0
          i32.load
          local.tee 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 5
          local.get 1
          i32.load
          local.set 9
          local.get 8
          local.get 4
          i32.store offset=120
          local.get 8
          local.get 9
          i32.store offset=116
          local.get 8
          local.get 3
          i32.store offset=112
          local.get 2
          local.get 5
          i32.add
          i32.const 83304
          local.get 8
          i32.const 112
          i32.add
          call $fn_213
          local.get 0
          i32.load
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 99441
          call $fn_224
          local.get 0
          i32.load
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 102917
          call $fn_224
          local.get 0
          i32.load
          local.tee 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 5
          local.get 1
          i32.load
          local.set 9
          local.get 8
          local.get 4
          i32.store offset=104
          local.get 8
          local.get 9
          i32.store offset=100
          local.get 8
          local.get 3
          i32.store offset=96
          local.get 2
          local.get 5
          i32.add
          i32.const 83334
          local.get 8
          i32.const 96
          i32.add
          call $fn_213
          local.get 0
          i32.load
          local.tee 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 3
          local.get 1
          i32.load
          local.set 1
          local.get 8
          local.get 4
          i32.store offset=88
          local.get 8
          local.get 1
          i32.store offset=84
          local.get 8
          local.get 6
          i32.store offset=80
          local.get 2
          local.get 3
          i32.add
          i32.const 83362
          local.get 8
          i32.const 80
          i32.add
          call $fn_213
          local.get 0
          i32.load
          local.tee 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 1
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 89893
          call $fn_224
          local.get 0
          i32.load
          local.tee 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 1
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 99375
          call $fn_224
          local.get 0
          i32.load
          local.tee 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 2
          local.get 8
          local.get 7
          i32.store offset=64
          local.get 1
          local.get 2
          i32.add
          i32.const 103544
          local.get 8
          i32.const -64
          i32.sub
          call $fn_213
          local.get 0
          i32.load
          local.tee 0
          local.get 0
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.load offset=300
          local.tee 1
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 23794
          call $fn_224
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 6
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 6
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        i32.const 24235
        call $fn_224
        local.get 0
        i32.load
        local.tee 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 7
        local.get 1
        i32.load
        local.set 2
        local.get 8
        local.get 4
        i32.store offset=188
        local.get 8
        local.get 2
        i32.store offset=184
        local.get 8
        local.get 5
        i32.store offset=180
        local.get 8
        local.get 2
        i32.store offset=176
        local.get 6
        local.get 7
        i32.add
        i32.const 83279
        local.get 8
        i32.const 176
        i32.add
        call $fn_213
        local.get 0
        i32.load
        local.tee 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 82758
        i32.const 0
        call $fn_213
        local.get 0
        i32.load
        local.tee 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 5
        local.get 1
        i32.load
        local.set 6
        local.get 8
        local.get 4
        i32.store offset=168
        local.get 8
        local.get 6
        i32.store offset=164
        local.get 8
        local.get 3
        i32.store offset=160
        local.get 2
        local.get 5
        i32.add
        i32.const 99402
        local.get 8
        i32.const 160
        i32.add
        call $fn_213
        local.get 0
        i32.load
        local.tee 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 5
        local.get 1
        i32.load
        local.set 1
        local.get 8
        local.get 4
        i32.store offset=152
        local.get 8
        local.get 1
        i32.store offset=148
        local.get 8
        local.get 3
        i32.store offset=144
        local.get 2
        local.get 5
        i32.add
        i32.const 83514
        local.get 8
        i32.const 144
        i32.add
        call $fn_213
        local.get 0
        i32.load
        local.tee 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 23794
        call $fn_224
      end
      local.get 8
      i32.const 192
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3850
  ;; Public source: GrTextureEffect::Sampling::Sampling(GrSurfaceProxy const&, GrSamplerState, SkRect const&, SkRect const*, SkSpan<float const, 4ul>, bool, GrCaps const&, SkPoint)::$_1::operator()(int, GrSamplerState::WrapMode, GrTextureEffect::Sampling::Sampling(GrSurfaceProxy const&, GrSamplerState, SkRect const&, SkRect const*, SkSpan<float const, 4ul>, bool, GrCaps const&, SkPoint)::Span, GrTextureEffect::Sampling::Sampling(GrSurfaceProxy const&, GrSamplerState, SkRect const&, SkRect const*, SkSpan<float const, 4ul>, bool, GrCaps const&, SkPoint)::Span, float) const | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: exact
  (func $fn_3850 (type 215) (param i32 i32 i32 i32 i32 i64 f32)
    (local f32 f32 f32 i32 i32 i32 i64)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=20
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 11
      i32.load
      i32.load8_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 3
          i32.eq
          if  ;; label = @4
            local.get 11
            i32.load offset=4
            i32.load offset=16
            local.tee 12
            i32.const 134217728
            i32.and
            i32.eqz
            br_if 3 (;@1;)
            local.get 11
            i32.load offset=8
            i32.load
            local.tee 10
            f32.load
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 3 (;@1;)
            local.get 10
            f32.load offset=4
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 3 (;@1;)
            local.get 10
            f32.load offset=8
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 3 (;@1;)
            local.get 10
            f32.load offset=12
            f32.const 0x0p+0 (;=0;)
            f32.eq
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 3
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 10
            br 2 (;@2;)
          end
          local.get 11
          i32.load offset=4
          i32.load offset=16
          local.set 12
        end
        i32.const 0
        local.set 10
        local.get 12
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.popcnt
        i32.const 1
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 10
      local.get 11
      i32.load offset=12
      i32.load
      i32.const 1
      i32.eq
      i32.or
      local.get 3
      i32.const 3
      i32.eq
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      f32.load
      f32.const 0x0p+0 (;=0;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      f32.load offset=4
      local.get 2
      f32.convert_i32_u
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      local.get 3
      i32.store8 offset=20
      local.get 0
      i32.const 0
      i32.store16
      local.get 0
      local.get 0
      i64.load offset=12 align=4
      i64.store offset=4 align=4
      return
    end
    local.get 0
    local.get 4
    i64.load align=4
    local.tee 13
    i64.store offset=4 align=4
    local.get 13
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    local.set 7
    local.get 13
    i32.wrap_i64
    f32.reinterpret_i32
    local.set 8
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      i32.load
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 8
        f32.floor
        f32.const 0x1.01p-1 (;=0.501953;)
        f32.add
        local.tee 8
        local.get 7
        f32.ceil
        f32.const -0x1.01p-1 (;=-0.501953;)
        f32.add
        local.tee 6
        f32.add
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.tee 7
        local.get 6
        local.get 6
        local.get 8
        f32.lt
        local.tee 4
        select
        local.set 6
        local.get 7
        local.get 8
        local.get 4
        select
        local.set 7
        br 1 (;@1;)
      end
      local.get 6
      f32.const 0x1p-9 (;=0.00195312;)
      f32.add
      local.tee 9
      local.get 8
      f32.add
      local.tee 6
      local.get 7
      local.get 9
      f32.sub
      local.tee 8
      f32.add
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.tee 9
      local.get 6
      local.get 6
      local.get 8
      f32.gt
      local.tee 4
      select
      local.set 7
      local.get 9
      local.get 8
      local.get 4
      select
      local.set 6
    end
    local.get 0
    local.get 7
    f32.store offset=12
    local.get 0
    local.get 6
    f32.store offset=16
    block  ;; label = @1
      local.get 7
      local.get 5
      i32.wrap_i64
      f32.reinterpret_i32
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 5
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store16
      local.get 0
      i32.const 0
      i32.store8 offset=20
      local.get 0
      i64.const 0
      i64.store offset=12 align=4
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      return
    end
    i32.const 6
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              br_table 3 (;@2;) 0 (;@5;) 4 (;@1;) 1 (;@4;) 2 (;@3;)
            end
            local.get 1
            i32.load offset=12
            i32.load
            local.tee 1
            i32.const 1
            i32.sub
            i32.const 2
            i32.ge_u
            if  ;; label = @5
              local.get 1
              br_if 2 (;@3;)
              i32.const 2
              local.set 4
              block  ;; label = @6
                local.get 2
                br_table 5 (;@1;) 0 (;@6;) 3 (;@3;)
              end
              local.get 0
              i32.const 3
              i32.store16
              return
            end
            i32.const 5
            local.set 4
            block  ;; label = @5
              local.get 2
              br_table 4 (;@1;) 0 (;@5;) 2 (;@3;)
            end
            local.get 0
            i32.const 4
            i32.store16
            return
          end
          local.get 0
          i32.const 8
          i32.const 7
          local.get 2
          select
          i32.store16
          return
        end
        unreachable
      end
      i32.const 1
      local.set 4
    end
    local.get 0
    local.get 4
    i32.store16)
  ;; Function 3851
  ;; Public source: GrAuditTrail::opsCombined(GrOp const*, GrOp const*) | src/gpu/ganesh/GrAuditTrail.cpp | match: likely
  (func $fn_3851 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              i32.const 1837932
              i32.const 1
              i32.atomic.rmw.add
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              local.get 4
              i32.store offset=16
            end
            i32.const 1
            local.get 4
            i32.const 16
            i32.shr_u
            local.get 4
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
            local.tee 7
            local.get 0
            i32.load offset=16
            local.tee 8
            i32.const 1
            i32.sub
            local.tee 10
            i32.and
            local.set 3
            local.get 0
            i32.load offset=20
            local.set 9
            loop  ;; label = @5
              block  ;; label = @6
                local.get 9
                local.get 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 6
                i32.load
                local.get 7
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.get 6
                  i32.load offset=4
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 3
                local.get 8
                i32.const 0
                local.get 3
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 3
                br 1 (;@5;)
              end
            end
            local.get 6
            i32.load offset=8
            local.tee 6
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 6
            local.get 0
            i32.load offset=40
            local.tee 11
            i32.ge_s
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=36
            local.tee 12
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 7
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              i32.const 1837932
              i32.const 1
              i32.atomic.rmw.add
              local.tee 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              local.get 4
              i32.store offset=16
            end
            i32.const 1
            local.get 4
            i32.const 16
            i32.shr_u
            local.get 4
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
            local.tee 13
            local.get 10
            i32.and
            local.set 3
            loop  ;; label = @5
              block  ;; label = @6
                local.get 9
                local.get 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 10
                i32.load
                local.get 13
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.get 10
                  i32.load offset=4
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 3
                local.get 8
                i32.const 0
                local.get 3
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 3
                br 1 (;@5;)
              end
            end
            local.get 10
            i32.load offset=8
            local.tee 4
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 4
            local.get 11
            i32.ge_s
            br_if 1 (;@3;)
            local.get 12
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 8
            i32.load offset=20
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 7
              i32.const 16
              i32.add
              local.set 10
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 5
                local.get 8
                i32.load offset=16
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 9
                i32.store offset=44
                local.get 9
                local.get 6
                i32.store offset=36
                local.get 9
                local.get 7
                i32.load offset=20
                i32.store offset=40
                local.get 10
                local.get 5
                i32.const 44
                i32.add
                call $fn_403
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 8
                i32.load offset=20
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 7
            local.get 1
            v128.load offset=20 align=4
            v128.store align=4
            local.get 4
            local.get 0
            i32.load offset=40
            i32.ge_s
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=36
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.set 1
            local.get 3
            i32.const 0
            i32.store
            local.get 1
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=24
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 1
                i32.load offset=16
                call $free_if_nonzero_208
              end
              local.get 1
              call $free
            end
            local.get 2
            i32.load offset=16
            local.tee 3
            i32.eqz
            if  ;; label = @5
              i32.const 1837932
              i32.const 1
              i32.atomic.rmw.add
              local.tee 3
              i32.eqz
              br_if 4 (;@1;)
              local.get 2
              local.get 3
              i32.store offset=16
            end
            local.get 5
            local.get 3
            i32.store offset=44
            i32.const 0
            local.set 6
            block  ;; label = @5
              local.get 0
              i32.const 12
              i32.add
              local.tee 4
              i32.load offset=4
              local.tee 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 1
              local.get 5
              i32.load offset=44
              local.tee 1
              i32.const 16
              i32.shr_u
              local.get 1
              i32.xor
              i32.const -2048144789
              i32.mul
              local.tee 0
              i32.const 13
              i32.shr_u
              local.get 0
              i32.xor
              i32.const -1028477387
              i32.mul
              local.tee 0
              i32.const 16
              i32.shr_u
              local.get 0
              i32.xor
              local.tee 0
              local.get 0
              i32.const 1
              i32.le_u
              select
              local.tee 2
              local.get 3
              i32.const 1
              i32.sub
              i32.and
              local.set 0
              local.get 4
              i32.load offset=8
              local.set 7
              loop  ;; label = @6
                local.get 7
                local.get 0
                i32.const 12
                i32.mul
                i32.add
                local.tee 8
                i32.load
                local.tee 9
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 8
                    i32.load offset=4
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 4
                    i32.load
                    i32.const 1
                    i32.sub
                    i32.store
                    local.get 7
                    local.get 0
                    local.get 3
                    i32.const 0
                    local.get 0
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.tee 2
                    i32.const 12
                    i32.mul
                    i32.add
                    local.set 9
                    loop  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 9
                          i32.load
                          local.tee 6
                          if  ;; label = @12
                            local.get 0
                            local.set 1
                            local.get 3
                            i32.const 1
                            i32.sub
                            local.set 10
                            local.get 2
                            local.set 0
                            loop  ;; label = @13
                              local.get 1
                              local.get 6
                              local.get 10
                              i32.and
                              local.tee 2
                              i32.gt_s
                              local.get 0
                              local.get 2
                              i32.le_s
                              local.tee 11
                              i32.and
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                i32.le_s
                                br_if 3 (;@11;)
                                local.get 1
                                local.get 2
                                i32.gt_s
                                local.get 11
                                i32.or
                                i32.eqz
                                br_if 3 (;@11;)
                              end
                              local.get 7
                              local.get 0
                              local.get 3
                              i32.const 0
                              local.get 0
                              i32.const 0
                              i32.le_s
                              select
                              i32.add
                              i32.const 1
                              i32.sub
                              local.tee 0
                              i32.const 12
                              i32.mul
                              i32.add
                              local.tee 9
                              i32.load
                              local.tee 6
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 8
                          i32.load
                          if  ;; label = @12
                            local.get 8
                            i32.const 0
                            i32.store
                          end
                          local.get 3
                          i32.const 5
                          i32.ge_s
                          br_if 1 (;@10;)
                          br 6 (;@5;)
                        end
                        local.get 0
                        local.get 1
                        i32.ne
                        if  ;; label = @11
                          local.get 9
                          i64.load offset=4 align=4
                          local.set 14
                          local.get 8
                          local.get 6
                          i32.store
                          local.get 8
                          local.get 14
                          i64.store offset=4 align=4
                          local.get 4
                          i32.load offset=8
                          local.set 7
                          local.get 4
                          i32.load offset=4
                          local.set 3
                        end
                        local.get 7
                        local.get 0
                        i32.const 12
                        i32.mul
                        i32.add
                        local.set 8
                        local.get 7
                        local.get 0
                        local.get 3
                        i32.const 0
                        local.get 0
                        i32.const 0
                        i32.le_s
                        select
                        i32.add
                        i32.const 1
                        i32.sub
                        local.tee 2
                        i32.const 12
                        i32.mul
                        i32.add
                        local.set 9
                        br 1 (;@9;)
                      end
                    end
                    local.get 4
                    i32.load
                    i32.const 2
                    i32.shl
                    local.get 3
                    i32.gt_s
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 3
                    i32.const 1
                    i32.shr_u
                    call $fn_2012
                    br 3 (;@5;)
                  end
                  local.get 0
                  local.get 3
                  i32.const 0
                  local.get 0
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 0
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 3
                  i32.ne
                  br_if 1 (;@6;)
                end
              end
            end
            local.get 5
            i32.const 48
            i32.add
            global.set 0
            return
          end
          local.get 5
          i32.const 333
          i32.store offset=4
          local.get 5
          i32.const 56592
          i32.store
          i32.const 124136
          local.get 5
          call $fn_231
          unreachable
        end
        unreachable
      end
      local.get 5
      i32.const 333
      i32.store offset=20
      local.get 5
      i32.const 56592
      i32.store offset=16
      i32.const 124136
      local.get 5
      i32.const 16
      i32.add
      call $fn_231
      unreachable
    end
    local.get 5
    i32.const 333
    i32.store offset=36
    local.get 5
    i32.const 56592
    i32.store offset=32
    i32.const 124136
    local.get 5
    i32.const 32
    i32.add
    call $fn_231
    unreachable)
  ;; Function 3852
  ;; Public source: GrOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7150, 7724
  (func $fn_3852 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 2)
  ;; Function 3853
  ;; Public source: GrOp::combineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/GrOp.cpp | match: exact
  (func $fn_3853 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 v128 v128)
    i32.const 2
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=12
      local.get 1
      i32.load16_u offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 8)
      local.tee 4
      br_if 0 (;@1;)
      local.get 1
      i32.load16_u offset=14
      local.tee 4
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        local.get 0
        i32.load16_u offset=14
        i32.const 1
        i32.or
        i32.store16 offset=14
        local.get 1
        i32.load16_u offset=14
      else
        local.get 4
      end
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load16_u offset=14
        i32.const 2
        i32.or
        i32.store16 offset=14
      end
      local.get 0
      local.get 1
      v128.load offset=20 align=4
      local.tee 5
      local.get 0
      v128.load offset=20 align=4
      local.tee 6
      local.get 5
      local.get 6
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.get 6
      local.get 5
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      f32x4.lt
      v128.bitselect
      v128.store offset=20 align=4
      i32.const 0
      local.set 4
    end
    local.get 4)
  ;; Function 3854
  ;; Initial table slot: 7146, 8596
  (func $fn_3854 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.atomic.load8_u offset=136)
  ;; Function 3855
  ;; Initial table slot: 7145
  (func $fn_3855 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=136
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=124
      local.tee 1
      i32.const 1
      i32.atomic.rmw8.xchg_u
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        call $fn_435
      end
      local.get 1
      i64.const 0
      i64.store offset=12 align=4
      local.get 1
      i32.load offset=20
      local.set 3
      local.get 1
      i32.const 0
      i32.store offset=20
      local.get 3
      if  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 7
        i32.load
        local.tee 0
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.const 5
          i32.shl
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 0
            i32.const 32
            i32.sub
            local.tee 5
            i32.load
            if  ;; label = @5
              local.get 0
              i32.const 12
              i32.sub
              local.set 6
              local.get 0
              i32.const 8
              i32.sub
              i32.load
              local.tee 2
              if  ;; label = @6
                local.get 6
                i32.load
                local.tee 4
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                local.set 8
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load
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
                  local.get 4
                  i32.const 4
                  i32.add
                  local.tee 4
                  local.get 8
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.const 4
              i32.sub
              i32.load8_u
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 6
                i32.load
                call $free_if_nonzero_208
              end
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 5
            local.tee 0
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        call $free
      end
      local.get 1
      i32.const 0
      i32.store offset=28
      local.get 1
      i64.const 0
      i64.store offset=4 align=4
      local.get 1
      i32.const 0
      i32.atomic.store8
    end)
  ;; Function 3856
  (func $fn_3856 (type 51) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.get 2
      local.get 3
      local.get 5
      local.get 6
      local.get 7
      local.get 4
      call $fn_1280
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 11
      local.get 2
      i64.load align=4
      local.tee 12
      i64.store offset=64
      local.get 11
      local.get 10
      i64.load align=4
      local.tee 13
      i64.store offset=56
      local.get 11
      local.get 12
      i64.store offset=32
      local.get 11
      local.get 13
      i64.store offset=24
      local.get 11
      i32.const 76
      i32.add
      local.get 1
      local.get 11
      i32.const 32
      i32.add
      local.get 3
      local.get 5
      local.get 6
      local.get 8
      local.get 7
      local.get 9
      local.get 11
      i32.const 24
      i32.add
      call $fn_3860
      local.get 11
      i32.load offset=76
      local.tee 10
      if  ;; label = @2
        local.get 0
        local.get 10
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.set 1
      local.get 2
      i64.load align=4
      local.set 12
      local.get 11
      local.get 13
      i64.store offset=40
      local.get 11
      local.get 12
      i64.store offset=48
      local.get 11
      local.get 12
      i64.store offset=16
      local.get 11
      local.get 13
      i64.store offset=8
      local.get 0
      local.get 1
      local.get 11
      i32.const 16
      i32.add
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 7
      local.get 8
      local.get 9
      local.get 11
      i32.const 8
      i32.add
      call $fn_3921
    end
    local.get 11
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 3857
  (func $fn_3857 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.get 2
      local.get 3
      local.get 5
      local.get 6
      i32.const 0
      local.get 4
      call $fn_1280
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 9
      local.get 2
      i64.load align=4
      local.tee 11
      i64.store offset=24
      local.get 9
      local.get 11
      i64.store offset=48
      local.get 9
      i32.const 56
      i32.add
      local.get 9
      i32.const 24
      i32.add
      call $fn_1427
      local.get 8
      i64.load align=4
      local.set 12
      local.get 9
      i64.load offset=56
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.load offset=8
            i32.load offset=16
            i32.const 8
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 9
          i64.const 0
          i64.store offset=80 align=4
          local.get 9
          local.get 9
          i32.const 80
          i32.add
          local.tee 10
          i32.store offset=76
          local.get 1
          i32.load offset=8
          local.get 9
          local.get 11
          i64.store offset=16
          local.get 9
          local.get 11
          i64.store offset=64
          i32.const 0
          local.set 8
          local.get 3
          local.get 9
          i32.const 16
          i32.add
          local.get 5
          local.get 6
          i32.const 0
          local.get 7
          local.get 9
          i32.const 76
          i32.add
          local.tee 2
          call $fn_2223
          local.get 1
          i32.load
          local.get 2
          call $fn_2165
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 128
            i32.add
            local.get 12
            i32.wrap_i64
            local.get 12
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            call $fn_1392
            local.get 2
            local.get 2
            i32.load
            i32.load offset=40
            call_indirect (type 0)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            local.set 8
          end
          local.get 0
          local.get 8
          i32.store
          local.get 10
          local.get 9
          i32.load offset=76
          local.tee 2
          i32.ne
          if  ;; label = @4
            local.get 2
            call $free_if_nonzero_208
          end
          local.get 8
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=4
          local.set 2
          local.get 9
          i64.load offset=56
          local.set 11
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
      end
      local.get 9
      local.get 12
      i64.store offset=32
      local.get 9
      local.get 11
      i64.store offset=40
      local.get 9
      local.get 11
      i64.store offset=8
      local.get 9
      local.get 12
      i64.store
      local.get 0
      local.get 2
      local.get 9
      i32.const 8
      i32.add
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      i32.const 0
      i32.const 1
      local.get 7
      local.get 9
      call $fn_3921
    end
    local.get 9
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 3858
  (func $fn_3858 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 92
    i32.add
    local.get 0
    i32.load offset=8
    local.tee 8
    local.get 2
    local.get 1
    local.get 2
    local.get 8
    i32.load
    i32.load offset=44
    call_indirect (type 9)
    block  ;; label = @1
      block  ;; label = @2
        local.get 9
        i32.load offset=92
        local.tee 13
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        i32.load offset=20
        local.get 6
        i32.load
        local.set 0
        local.get 6
        i32.load offset=172
        local.tee 1
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.set 1
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 4
              i32.sub
              i32.load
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
              i32.load offset=4
              local.tee 10
              if  ;; label = @6
                local.get 8
                i32.load offset=12
                local.get 8
                i32.load offset=8
                local.get 10
                call_indirect (type 2)
              end
              local.get 8
              call $free
            end
            local.get 1
            i32.const 12
            i32.sub
            local.tee 1
            local.get 0
            i32.gt_u
            br_if 0 (;@4;)
          end
          local.get 6
          i32.load offset=172
          local.set 1
          local.get 6
          i32.load
          local.set 0
        end
        local.get 1
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 6
          i32.const 4
          i32.add
          local.tee 1
          local.get 0
          i32.ne
          if  ;; label = @4
            local.get 0
            call $free_if_nonzero_208
          end
          block (result i32)  ;; label = @4
            local.get 5
            i32.const 15
            i32.ge_s
            if  ;; label = @5
              local.get 5
              i32.const 12
              call $fn_277
              br 1 (;@4;)
            end
            local.get 1
            i32.const 0
            local.get 5
            i32.const 0
            i32.gt_s
            select
          end
          local.set 0
          local.get 6
          local.get 5
          i32.store offset=172
          local.get 6
          local.get 0
          i32.store
        end
        block  ;; label = @3
          local.get 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 5
          i32.const 12
          i32.mul
          local.get 0
          i32.add
          local.tee 1
          local.get 0
          i32.const 12
          i32.add
          local.tee 8
          local.get 1
          local.get 8
          i32.gt_u
          select
          i32.const 12
          i32.sub
          local.tee 1
          local.get 0
          local.get 0
          local.get 1
          i32.ne
          local.tee 1
          i32.add
          i32.sub
          i32.const 12
          i32.div_u
          local.get 1
          i32.add
          i32.const 12
          i32.mul
          i32.const 12
          i32.add
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          local.get 1
          memory.fill
        end
        local.get 7
        i32.load
        local.set 8
        local.get 7
        i32.load offset=64
        local.tee 0
        i32.const 0
        i32.gt_s
        if (result i32)  ;; label = @3
          local.get 8
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 0
            i32.const 4
            i32.sub
            local.tee 0
            i32.load
            local.set 1
            local.get 0
            i32.const 0
            i32.store
            local.get 1
            if  ;; label = @5
              local.get 1
              call $free
            end
            local.get 0
            local.get 8
            i32.gt_u
            br_if 0 (;@4;)
          end
          local.get 7
          i32.load
          local.set 8
          local.get 7
          i32.load offset=64
        else
          local.get 0
        end
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 7
          i32.const 4
          i32.add
          local.tee 0
          local.get 8
          i32.ne
          if  ;; label = @4
            local.get 8
            call $free_if_nonzero_208
          end
          block (result i32)  ;; label = @4
            local.get 5
            i32.const 16
            i32.ge_s
            if  ;; label = @5
              local.get 5
              i32.const 4
              call $fn_277
              br 1 (;@4;)
            end
            local.get 0
            i32.const 0
            local.get 5
            i32.const 0
            i32.gt_s
            select
          end
          local.set 8
          local.get 7
          local.get 5
          i32.store offset=64
          local.get 7
          local.get 8
          i32.store
        end
        local.get 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        i32.const 0
        local.set 0
        local.get 8
        i32.const -1
        i32.xor
        local.get 5
        i32.const 2
        i32.shl
        local.get 8
        i32.add
        local.tee 1
        local.get 8
        i32.const 4
        i32.add
        local.tee 10
        local.get 1
        local.get 10
        i32.gt_u
        select
        i32.add
        i32.const -4
        i32.and
        i32.const 4
        i32.add
        local.tee 1
        if  ;; label = @3
          local.get 8
          i32.const 0
          local.get 1
          memory.fill
        end
        local.get 2
        i32.const 2
        i32.shl
        i32.const 860092
        i32.add
        local.set 18
        local.get 13
        i32.const 2
        i32.shl
        i32.const 859944
        i32.add
        local.set 19
        local.get 9
        i32.const 100
        i32.add
        local.set 20
        local.get 9
        i32.const 40
        i32.add
        local.set 21
        local.get 3
        i32.load
        local.set 1
        local.get 3
        i32.load offset=4
        local.set 8
        local.get 2
        i32.const 37
        i32.lt_u
        local.set 22
        i32.const 8
        i32.and
        i32.const 0
        i32.ne
        local.set 23
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 6
              i32.load offset=172
              i32.ge_s
              br_if 0 (;@5;)
              local.get 0
              local.get 7
              i32.load offset=64
              i32.ge_s
              br_if 0 (;@5;)
              local.get 0
              i32.const 12
              i32.mul
              local.tee 11
              local.get 6
              i32.load
              i32.add
              local.set 3
              local.get 7
              i32.load
              local.get 9
              local.get 8
              i32.store offset=4
              local.get 9
              local.get 1
              i32.store
              local.get 4
              local.get 11
              i32.add
              local.tee 14
              i32.load
              local.tee 15
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.const 0
                i64.store align=4
                br 2 (;@4;)
              end
              local.get 22
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              i32.load offset=4
              local.tee 11
              local.get 18
              i32.load
              local.get 1
              i32.mul
              local.tee 10
              local.get 11
              select
              local.tee 11
              local.get 10
              i32.lt_u
              br_if 3 (;@2;)
              block  ;; label = @6
                local.get 2
                local.get 13
                i32.ne
                br_if 0 (;@6;)
                local.get 23
                local.get 10
                local.get 11
                i32.eq
                i32.or
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 15
                i32.store
                local.get 3
                local.get 11
                i32.store offset=4
                br 2 (;@4;)
              end
              local.get 13
              i32.const 37
              i32.ge_u
              br_if 0 (;@5;)
              local.get 19
              i32.load
              local.get 1
              i32.mul
              local.tee 15
              local.get 8
              i32.mul
              call $allocate_or_abort_207
              local.set 10
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.tee 12
              i32.load
              local.set 16
              local.get 12
              local.get 10
              i32.store
              local.get 16
              if  ;; label = @6
                local.get 16
                call $free
                local.get 12
                i32.load
                local.set 10
              end
              local.get 3
              local.get 15
              i32.store offset=4
              local.get 3
              local.get 10
              i32.store
              local.get 9
              i32.const 0
              i32.store offset=156
              local.get 9
              i32.const 160
              i32.add
              local.get 2
              i32.const 3
              local.get 9
              i32.const 156
              i32.add
              local.get 9
              call $fn_938
              local.set 10
              block  ;; label = @6
                local.get 9
                i32.load offset=156
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                call $free
              end
              local.get 9
              i32.const 0
              i32.store offset=128
              local.get 9
              i32.const 132
              i32.add
              local.get 13
              i32.const 3
              local.get 9
              i32.const 128
              i32.add
              local.get 9
              call $fn_938
              local.set 16
              block  ;; label = @6
                local.get 9
                i32.load offset=128
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                call $free
              end
              local.get 9
              i32.const 68
              i32.add
              local.get 16
              call $fn_347
              local.set 17
              local.get 12
              i32.load
              local.set 3
              local.get 9
              i32.const 92
              i32.add
              local.get 9
              i32.const 32
              i32.add
              local.tee 24
              local.get 17
              call $fn_347
              local.tee 12
              local.get 3
              local.get 15
              call $fn_742
              local.get 12
              call $fn_251
              local.get 9
              i32.const 8
              i32.add
              local.get 10
              call $fn_347
              local.set 12
              local.get 14
              i32.load
              local.set 14
              local.get 24
              local.get 9
              i32.const 184
              i32.add
              local.get 12
              call $fn_347
              local.tee 15
              local.get 14
              local.get 11
              call $fn_742
              local.get 15
              call $fn_251
              i32.const 0
              call $fn_1421
              block  ;; label = @6
                local.get 9
                i32.load offset=64
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=4
                local.tee 14
                if  ;; label = @7
                  local.get 3
                  i32.load offset=12
                  local.get 3
                  i32.load offset=8
                  local.get 14
                  call_indirect (type 2)
                end
                local.get 3
                call $free
              end
              local.get 21
              call $fn_251
              local.get 12
              call $fn_251
              block  ;; label = @6
                local.get 9
                i32.load offset=124
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=4
                local.tee 12
                if  ;; label = @7
                  local.get 3
                  i32.load offset=12
                  local.get 3
                  i32.load offset=8
                  local.get 12
                  call_indirect (type 2)
                end
                local.get 3
                call $free
              end
              local.get 20
              call $fn_251
              local.get 17
              call $fn_251
              local.get 16
              call $fn_251
              local.get 10
              call $fn_251
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            unreachable
          end
          i32.const 1
          local.get 8
          i32.const 2
          i32.div_s
          local.tee 3
          local.get 3
          i32.const 1
          i32.le_s
          select
          local.set 8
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
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 0
      local.set 13
    end
    local.get 9
    i32.const 208
    i32.add
    global.set 0
    local.get 13)
  ;; Function 3859
  (func $fn_3859 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 400
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 0
    i32.store offset=396
    local.get 7
    i32.const 0
    i32.store offset=224
    local.get 7
    i32.const 0
    i32.store offset=220
    local.get 7
    i32.const 0
    i32.store offset=156
    local.get 7
    i32.const 48
    i32.add
    local.tee 8
    local.get 2
    i32.load
    local.tee 9
    local.get 9
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 9
    local.get 9
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 7
    local.get 4
    i64.load align=4
    local.tee 11
    i64.store offset=16
    local.get 7
    local.get 11
    i64.store offset=40
    local.get 1
    local.get 8
    local.get 3
    local.get 7
    i32.const 16
    i32.add
    local.get 5
    local.get 6
    local.get 7
    i32.const 224
    i32.add
    local.get 7
    i32.const 156
    i32.add
    call $fn_3858
    local.set 4
    local.get 8
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 8
      local.get 8
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 8
    i32.const 0
    i32.store8 offset=80
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.const 0
      local.set 1
      local.get 2
      i32.load
      local.tee 5
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.set 1
      end
      local.get 7
      local.get 11
      i64.store32 offset=32
      local.get 7
      local.get 11
      i64.const 32
      i64.shr_u
      i64.store32 offset=36
      local.get 7
      local.get 7
      i64.load offset=32 align=4
      i64.store offset=8
      local.get 7
      i64.const 0
      i64.store offset=24 align=4
      local.get 7
      i64.const 0
      i64.store
      local.get 1
      local.get 7
      local.get 3
      local.get 4
      local.get 7
      i32.load offset=224
      local.get 6
      i32.const 0
      call $fn_2219
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.set 10
      local.get 2
      i32.const 0
      i32.store
    end
    local.get 0
    local.get 10
    i32.store
    local.get 7
    i32.load offset=156
    local.set 6
    block  ;; label = @1
      local.get 7
      i32.load offset=220
      local.tee 0
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 6
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 4
          i32.sub
          local.tee 2
          i32.load
          local.set 0
          local.get 2
          i32.const 0
          i32.store
          local.get 0
          if  ;; label = @4
            local.get 0
            call $free
          end
          local.get 2
          local.get 6
          i32.gt_u
          br_if 0 (;@3;)
        end
        local.get 7
        i32.load offset=156
        local.set 6
        local.get 7
        i32.load offset=220
      else
        local.get 0
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 7
      i32.const 160
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      call $free_if_nonzero_208
    end
    local.get 7
    i32.load offset=224
    local.set 6
    block  ;; label = @1
      local.get 7
      i32.load offset=396
      local.tee 0
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get 6
        local.get 0
        i32.const 12
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 4
            i32.sub
            i32.load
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
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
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
          i32.const 12
          i32.sub
          local.tee 2
          local.get 6
          i32.gt_u
          br_if 0 (;@3;)
        end
        local.get 7
        i32.load offset=224
        local.set 6
        local.get 7
        i32.load offset=396
      else
        local.get 0
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 7
      i32.const 228
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      call $free_if_nonzero_208
    end
    local.get 7
    i32.const 400
    i32.add
    global.set 0)
  ;; Function 3860
  (func $fn_3860 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 10
    global.set 0
    local.get 9
    i64.load align=4
    local.set 11
    local.get 2
    i64.load align=4
    local.set 12
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          i32.load offset=8
          i32.load offset=16
          i32.const 8
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 10
        i64.const 0
        i64.store offset=32 align=4
        local.get 10
        local.get 10
        i32.const 32
        i32.add
        local.tee 2
        i32.store offset=28
        local.get 1
        i32.load offset=8
        local.get 10
        local.get 12
        i64.store offset=8
        local.get 10
        local.get 12
        i64.store offset=16
        local.get 3
        local.get 10
        i32.const 8
        i32.add
        local.get 4
        local.get 5
        local.get 7
        local.get 8
        local.get 10
        i32.const 28
        i32.add
        local.tee 3
        call $fn_2223
        local.get 0
        local.get 1
        i32.load
        local.get 3
        call $fn_2165
        local.tee 0
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 128
          i32.add
          local.get 11
          i32.wrap_i64
          local.get 11
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          call $fn_1392
          local.get 0
          local.get 0
          i32.load
          i32.load offset=40
          call_indirect (type 0)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=48
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 0
        i32.store
        local.get 2
        local.get 10
        i32.load offset=28
        local.tee 1
        i32.ne
        if  ;; label = @3
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 6
        br_if 1 (;@1;)
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.load offset=112
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=120
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=68
          i32.load16_u offset=4
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store8 offset=120
          local.get 1
          i32.load offset=16
          i32.load offset=64
          local.get 0
          call $fn_6109
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 10
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3861
  (func $fn_3861 (type 79) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64 i64 v128 v128)
    global.get 0
    i32.const 368
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 1
      local.set 16
      local.get 9
      if  ;; label = @2
        local.get 2
        i64.load align=4
        local.tee 17
        i32.wrap_i64
        local.get 17
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        call $fn_1024
        i32.const 1
        i32.add
        local.set 16
      end
      local.get 1
      i32.load offset=8
      local.get 2
      local.get 3
      local.get 6
      local.get 7
      local.get 9
      local.get 4
      call $fn_1280
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 11
      i32.load
      local.set 15
      local.get 13
      local.get 2
      i64.load align=4
      local.tee 17
      i64.store offset=352
      local.get 13
      local.get 12
      i64.load align=4
      local.tee 18
      i64.store offset=344
      local.get 13
      local.get 17
      i64.store offset=48
      local.get 13
      local.get 18
      i64.store offset=40
      local.get 13
      i32.const 364
      i32.add
      local.get 1
      local.get 13
      i32.const 48
      i32.add
      local.get 3
      local.get 6
      local.get 7
      local.get 8
      local.get 9
      local.get 10
      local.get 13
      i32.const 40
      i32.add
      call $fn_3860
      block  ;; label = @2
        local.get 13
        i32.load offset=364
        local.tee 9
        if  ;; label = @3
          local.get 15
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 9
            i32.store
            br 3 (;@1;)
          end
          local.get 13
          local.get 9
          i32.store offset=340
          local.get 13
          i32.const 0
          i32.store offset=364
          local.get 13
          local.get 2
          i64.load align=4
          local.tee 17
          i64.store offset=32
          local.get 13
          local.get 17
          i64.store offset=328
          local.get 0
          local.get 1
          local.get 13
          i32.const 340
          i32.add
          local.get 5
          local.get 13
          i32.const 32
          i32.add
          local.get 11
          local.get 16
          call $fn_3859
          local.get 13
          i32.load offset=340
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.const 4
          i32.add
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          call $fn_241
          br 1 (;@2;)
        end
        i32.const 0
        local.set 9
        local.get 13
        i32.const 0
        i32.store offset=324
        local.get 13
        i32.const 0
        i32.store offset=152
        local.get 13
        i32.const 0
        i32.store offset=148
        local.get 13
        i32.const 0
        i32.store offset=84
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 15
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 11
                br 1 (;@5;)
              end
              local.get 13
              local.get 2
              i64.load align=4
              local.tee 17
              i64.store offset=24
              local.get 13
              local.get 17
              i64.store offset=72
              local.get 1
              local.get 3
              local.get 5
              local.get 13
              i32.const 24
              i32.add
              local.get 11
              local.get 16
              local.get 13
              i32.const 152
              i32.add
              local.get 13
              i32.const 84
              i32.add
              call $fn_3858
              local.tee 11
              i32.eqz
              br_if 1 (;@4;)
              local.get 13
              i32.load offset=152
              local.set 9
            end
            local.get 1
            i32.load offset=4
            local.set 1
            local.get 2
            i64.load align=4
            local.set 17
            local.get 13
            local.get 18
            i64.store offset=56
            local.get 13
            local.get 17
            i64.store offset=64
            local.get 13
            local.get 17
            i64.store offset=16
            local.get 13
            local.get 18
            i64.store offset=8
            global.get 0
            i32.const 80
            i32.sub
            local.tee 14
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 16
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=8
                  local.set 15
                  br 1 (;@6;)
                end
                local.get 13
                i64.load offset=16 align=4
                local.tee 17
                i32.wrap_i64
                local.get 17
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.get 11
                local.get 9
                local.get 16
                local.get 1
                i32.load offset=8
                local.tee 15
                call $fn_3920
                br_if 0 (;@6;)
                local.get 0
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              local.get 15
              i32.load offset=16
              i32.const 16777216
              i32.and
              local.tee 2
              i32.const 24
              i32.shr_u
              local.set 12
              block  ;; label = @6
                local.get 16
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 12
                local.get 9
                i32.load
                br_if 0 (;@6;)
                i32.const 1
                local.get 16
                local.get 16
                i32.const 1
                i32.le_s
                select
                local.set 2
                i32.const 0
                local.set 15
                local.get 16
                i32.const 4
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  i32.const 2147483644
                  i32.and
                  local.set 15
                  v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                  local.set 20
                  loop  ;; label = @8
                    i32.const 1
                    local.get 20
                    i32x4.extract_lane 0
                    i32.shl
                    i32x4.splat
                    i32.const 1
                    local.get 20
                    i32x4.extract_lane 1
                    i32.shl
                    i32x4.replace_lane 1
                    i32.const 1
                    local.get 20
                    i32x4.extract_lane 2
                    i32.shl
                    i32x4.replace_lane 2
                    i32.const 1
                    local.get 20
                    i32x4.extract_lane 3
                    i32.shl
                    i32x4.replace_lane 3
                    local.get 19
                    v128.or
                    local.set 19
                    local.get 20
                    v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                    i32x4.add
                    local.set 20
                    local.get 12
                    i32.const 4
                    i32.add
                    local.tee 12
                    local.get 15
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 19
                  local.get 19
                  local.get 20
                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                  v128.or
                  local.tee 19
                  local.get 19
                  local.get 19
                  i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                  v128.or
                  i32x4.extract_lane 0
                  local.set 12
                  local.get 2
                  local.get 15
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  i32.const 1
                  local.get 15
                  i32.shl
                  local.get 12
                  i32.or
                  local.set 12
                  local.get 15
                  i32.const 1
                  i32.add
                  local.tee 15
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 14
              local.get 13
              i64.load offset=16 align=4
              local.tee 18
              i64.store offset=64
              local.get 14
              local.get 13
              i64.load offset=8 align=4
              local.tee 17
              i64.store offset=56
              local.get 14
              local.get 18
              i64.store offset=32
              local.get 14
              local.get 17
              i64.store offset=24
              local.get 14
              i32.const 76
              i32.add
              local.get 1
              local.get 14
              i32.const 32
              i32.add
              local.get 3
              local.get 4
              local.get 6
              local.get 7
              local.get 8
              local.get 10
              local.get 16
              local.get 12
              local.get 14
              i32.const 24
              i32.add
              call $fn_3922
              block  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  i32.load offset=76
                  local.tee 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 16
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 9
                    i32.load
                    if  ;; label = @9
                      local.get 15
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      local.set 2
                      local.get 14
                      local.get 18
                      i64.store32 offset=48
                      local.get 14
                      local.get 18
                      i64.const 32
                      i64.shr_u
                      i64.store32 offset=52
                      local.get 14
                      i64.const 0
                      i64.store offset=40 align=4
                      local.get 14
                      local.get 14
                      v128.load offset=40 align=4
                      v128.store offset=8 align=8
                      local.get 1
                      local.get 2
                      local.get 15
                      i32.add
                      local.get 14
                      i32.const 8
                      i32.add
                      local.get 5
                      local.get 11
                      local.get 9
                      local.get 16
                      i32.const 0
                      call $fn_2219
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 16
                      i32.const 2
                      i32.lt_s
                      br_if 2 (;@7;)
                      local.get 12
                      br_if 2 (;@7;)
                      local.get 9
                      i32.load offset=12
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 14
                      i32.load offset=76
                      local.set 15
                      br 1 (;@8;)
                    end
                    local.get 16
                    i32.const 2
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 12
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 15
                  i32.const 2
                  i32.store offset=8
                end
                local.get 0
                local.get 14
                i32.load offset=76
                i32.store
                br 1 (;@5;)
              end
              local.get 0
              i32.const 0
              i32.store
              local.get 14
              i32.load offset=76
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 0
              i32.const 4
              i32.add
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              call $fn_241
            end
            local.get 14
            i32.const 80
            i32.add
            global.set 0
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store
        end
        local.get 13
        i32.load offset=84
        local.set 2
        block  ;; label = @3
          local.get 13
          i32.load offset=148
          local.tee 0
          i32.const 0
          i32.gt_s
          if (result i32)  ;; label = @4
            local.get 2
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.set 1
            loop  ;; label = @5
              local.get 1
              i32.const 4
              i32.sub
              local.tee 1
              i32.load
              local.set 0
              local.get 1
              i32.const 0
              i32.store
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
              end
              local.get 1
              local.get 2
              i32.gt_u
              br_if 0 (;@5;)
            end
            local.get 13
            i32.load offset=84
            local.set 2
            local.get 13
            i32.load offset=148
          else
            local.get 0
          end
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 13
          i32.const 88
          i32.add
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          call $free_if_nonzero_208
        end
        local.get 13
        i32.load offset=152
        local.set 2
        local.get 13
        i32.load offset=324
        local.tee 0
        i32.const 0
        i32.gt_s
        if (result i32)  ;; label = @3
          local.get 2
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.set 1
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 4
              i32.sub
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=4
              local.tee 0
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                local.get 3
                i32.load offset=8
                local.get 0
                call_indirect (type 2)
              end
              local.get 3
              call $free
            end
            local.get 1
            i32.const 12
            i32.sub
            local.tee 1
            local.get 2
            i32.gt_u
            br_if 0 (;@4;)
          end
          local.get 13
          i32.load offset=152
          local.set 2
          local.get 13
          i32.load offset=324
        else
          local.get 0
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 13
        i32.const 156
        i32.add
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        call $free_if_nonzero_208
      end
      local.get 13
      i32.load offset=364
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.const 4
      i32.add
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $fn_241
    end
    local.get 13
    i32.const 368
    i32.add
    global.set 0)
  ;; Function 3862
  (func $fn_3862 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.load
    local.tee 4
    i32.store
    local.get 0
    local.get 4
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 1
    i32.load offset=4
    i32.store
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 3
    i32.load
    local.set 4
    local.get 3
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 1
          local.get 0
          local.get 4
          i32.store offset=8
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
        local.get 0
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 4
        i32.store offset=4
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
      call $fn_241
    end
    local.get 0)
  ;; Function 3863
  (func $fn_3863 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i64 i64 i32 i32 i32)
    block  ;; label = @1
      i32.const 1868544
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868544
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868540
      call $fn_2224
      i32.store16
      i32.const 1868544
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1868540
    i32.load16_u
    local.set 10
    local.get 7
    i32.load
    local.tee 11
    local.get 7
    i32.const 4
    i32.add
    local.tee 12
    i32.ne
    if  ;; label = @1
      local.get 11
      call $free_if_nonzero_208
    end
    local.get 7
    local.get 12
    i32.store
    local.get 7
    local.get 10
    i32.const 327680
    i32.or
    i32.store offset=8
    local.get 2
    i64.load align=4
    local.set 8
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 58)
    local.set 9
    local.get 7
    i32.load
    local.tee 0
    i32.const 2
    i32.const 0
    local.get 6
    select
    local.get 5
    i32.or
    local.get 3
    i32.const 2
    i32.shl
    i32.or
    local.get 4
    i32.const 10
    i32.shl
    i32.or
    i32.store offset=24
    local.get 0
    local.get 9
    i64.const 32
    i64.shr_u
    i64.store32 offset=20
    local.get 0
    local.get 9
    i64.store32 offset=16
    local.get 0
    local.get 8
    i64.const 32
    i64.shr_u
    i64.store32 offset=12
    local.get 0
    local.get 8
    i64.store32 offset=8
    local.get 0
    local.get 0
    i32.const 4
    i32.add
    local.get 0
    i32.load16_u offset=6
    i32.const 2
    i32.shl
    i32.const 4
    i32.add
    i32.const 0
    call $fn_250
    i32.store)
  ;; Function 3864
  (func $fn_3864 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i64 i64 i32 i32 i32)
    block  ;; label = @1
      i32.const 1868536
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868536
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868532
      call $fn_514
      i32.store16
      i32.const 1868536
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1868532
    i32.load16_u
    local.set 9
    local.get 6
    i32.load
    local.tee 10
    local.get 6
    i32.const 4
    i32.add
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 10
      call $free_if_nonzero_208
    end
    local.get 6
    i32.const 0
    i32.store offset=40
    local.get 6
    local.get 11
    i32.store
    local.get 6
    local.get 9
    i32.const 327680
    i32.or
    i32.store offset=8
    local.get 2
    i64.load align=4
    local.set 7
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 58)
    local.set 8
    local.get 6
    i32.load
    local.tee 0
    local.get 5
    local.get 3
    i32.const 2
    i32.shl
    i32.or
    local.get 4
    i32.const 10
    i32.shl
    i32.or
    i32.store offset=24
    local.get 0
    local.get 8
    i64.const 32
    i64.shr_u
    i64.store32 offset=20
    local.get 0
    local.get 8
    i64.store32 offset=16
    local.get 0
    local.get 7
    i64.const 32
    i64.shr_u
    i64.store32 offset=12
    local.get 0
    local.get 7
    i64.store32 offset=8
    local.get 0
    local.get 0
    i32.const 4
    i32.add
    local.get 0
    i32.load16_u offset=6
    i32.const 2
    i32.shl
    i32.const 4
    i32.add
    i32.const 0
    call $fn_250
    i32.store)
  ;; Function 3865
  (func $fn_3865 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    call $fn_347
    local.set 5
    local.get 2
    i32.load
    local.set 1
    local.get 2
    i32.const 0
    i32.store
    local.get 0
    local.get 4
    i32.const 24
    i32.add
    local.get 5
    call $fn_347
    local.tee 0
    local.get 1
    i32.load offset=12
    local.get 3
    call $fn_742
    local.set 2
    local.get 0
    call $fn_251
    local.get 2
    i32.load offset=32
    local.set 3
    local.get 2
    local.get 1
    i32.store offset=32
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=12
        local.get 3
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 3
      call $free
    end
    local.get 5
    call $fn_251
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3866
  ;; Public source: GrCPixmap::GrCPixmap(GrPixmap const&) | src/gpu/ganesh/GrDataUtils.cpp (shared by several files) | match: likely
  (func $fn_3866 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.tee 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 2
    local.set 5
    local.get 0
    i32.const 0
    i32.store offset=32
    block  ;; label = @1
      local.get 1
      i32.load offset=32
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
        local.get 3
        i32.const 40
        i32.add
        local.get 1
        i32.const 8
        i32.add
        call $fn_347
        local.set 6
        local.get 3
        local.get 2
        i32.store offset=36
        local.get 0
        local.get 3
        i32.const -64
        i32.sub
        local.get 6
        local.get 3
        i32.const 36
        i32.add
        local.get 1
        i32.load offset=4
        call $fn_3865
        local.tee 2
        i64.load
        i64.store align=4
        local.get 5
        local.get 2
        i32.const 8
        i32.add
        local.tee 5
        call $fn_1422
        local.get 2
        i32.load offset=32
        local.set 4
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 0
        i32.load offset=32
        local.set 1
        local.get 0
        local.get 4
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
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 1
            call $free
          end
          local.get 2
          i32.load offset=32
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
          local.tee 2
          if  ;; label = @4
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
        local.get 5
        call $fn_251
        block  ;; label = @3
          local.get 3
          i32.load offset=36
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
          local.tee 2
          if  ;; label = @4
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
        br 1 (;@1;)
      end
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_347
      local.set 6
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.load
      local.set 1
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.const 104
      i32.add
      local.get 6
      call $fn_347
      local.tee 4
      local.get 1
      local.get 2
      call $fn_742
      local.set 2
      local.get 4
      call $fn_251
      local.get 0
      local.get 2
      i64.load
      i64.store align=4
      local.get 5
      local.get 2
      i32.const 8
      i32.add
      local.tee 5
      call $fn_1422
      local.get 2
      i32.load offset=32
      local.set 4
      local.get 2
      i32.const 0
      i32.store offset=32
      local.get 0
      i32.load offset=32
      local.set 1
      local.get 0
      local.get 4
      i32.store offset=32
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 4
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 4
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 2
        i32.load offset=32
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
        i32.load offset=4
        local.tee 2
        if  ;; label = @3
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
      local.get 5
      call $fn_251
    end
    local.get 6
    call $fn_251
    local.get 3
    i32.const 128
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3867
  (func $fn_3867 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 4
    local.get 1
    i32.load offset=8
    local.set 5
    local.get 1
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    i32.load offset=8
    local.set 1
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 5
    local.get 4
    local.get 3
    i32.const 12
    i32.add
    call $fn_765
    block  ;; label = @1
      local.get 3
      i32.load offset=12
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
    local.get 2
    i64.load align=4
    i64.store offset=16 align=4
    block  ;; label = @1
      local.get 3
      i32.load offset=8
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3868
  (func $fn_3868 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 3
    i32.load
    local.set 7
    local.get 3
    i32.const 0
    i32.store
    local.get 6
    local.get 7
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    local.get 6
    i32.const 12
    i32.add
    call $fn_765
    local.set 0
    block  ;; label = @1
      local.get 6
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
      call $free
    end
    local.get 0
    local.get 5
    i32.store offset=20
    local.get 0
    local.get 4
    i32.store offset=16
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3869
  ;; Public source: GrColorInfo::isLinearlyBlended() const | src/gpu/ganesh/GrColorInfo.cpp | match: exact
  (func $fn_3869 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    call $fn_2026)
  ;; Function 3870
  (func $fn_3870 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 4
    local.get 1
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store
    local.get 3
    i32.const 12
    i32.add
    call $fn_508
    i32.const 3
    local.get 1
    i32.const 3
    call $fn_2206
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store offset=4
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3871
  ;; Public source: GrFragmentProcessor::~GrFragmentProcessor() | src/gpu/ganesh/GrColorSpaceXform.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7063, 7772
  (func $fn_3871 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837784
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 3872
  ;; Public source: SkRGBA4f<(SkAlphaType)3> skgpu::Swizzle::applyTo<(SkAlphaType)3>(SkRGBA4f<(SkAlphaType)3>) const | src/gpu/ganesh/GrDirectContext.cpp | match: close
  (func $fn_3872 (type 4) (param i32 i32 i32)
    (local i32 v128 f32 f32 f32 f32)
    local.get 1
    i32.load16_u
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    local.get 2
    v128.load align=4
    local.tee 4
    v128.store
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 15
            i32.and
            local.tee 2
            i32.const 3
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              f32.load
              local.set 5
              br 1 (;@4;)
            end
            f32.const 0x1p+0 (;=1;)
            local.set 5
            block  ;; label = @5
              local.get 2
              i32.const 4
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            f32.const 0x0p+0 (;=0;)
            local.set 5
          end
          local.get 1
          local.get 4
          v128.store
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.shr_u
            i32.const 15
            i32.and
            local.tee 2
            i32.const 3
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              f32.load
              local.set 6
              br 1 (;@4;)
            end
            f32.const 0x1p+0 (;=1;)
            local.set 6
            block  ;; label = @5
              local.get 2
              i32.const 4
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            f32.const 0x0p+0 (;=0;)
            local.set 6
          end
          local.get 1
          local.get 4
          v128.store
          block  ;; label = @4
            local.get 3
            i32.const 8
            i32.shr_u
            i32.const 15
            i32.and
            local.tee 2
            i32.const 3
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              f32.load
              local.set 7
              br 1 (;@4;)
            end
            f32.const 0x1p+0 (;=1;)
            local.set 7
            block  ;; label = @5
              local.get 2
              i32.const 4
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            f32.const 0x0p+0 (;=0;)
            local.set 7
          end
          local.get 1
          local.get 4
          v128.store
          local.get 3
          i32.const 12
          i32.shr_u
          local.set 2
          local.get 3
          i32.const 16383
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            f32.load
            local.set 8
            br 3 (;@1;)
          end
          f32.const 0x1p+0 (;=1;)
          local.set 8
          local.get 2
          i32.const 4
          i32.sub
          br_table 1 (;@2;) 2 (;@1;) 0 (;@3;)
        end
        unreachable
      end
      f32.const 0x0p+0 (;=0;)
      local.set 8
    end
    local.get 0
    local.get 8
    f32.store offset=12
    local.get 0
    local.get 7
    f32.store offset=8
    local.get 0
    local.get 6
    f32.store offset=4
    local.get 0
    local.get 5
    f32.store)
  ;; Function 3873
  ;; Public source: GrFragmentProcessor::Compose(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::ComposeProcessor::Make(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  (func $fn_3873 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 44
    call $fn_357
    local.set 2
    local.get 1
    i32.load offset=32
    local.set 4
    local.get 0
    i32.load offset=32
    local.set 5
    local.get 2
    local.get 2
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 2
    i32.const 55
    i32.store offset=4
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i32.const 0
    i32.store offset=36
    local.get 2
    i32.const 0
    i32.store offset=28
    local.get 2
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 2
    i32.const 1837452
    i32.store
    local.get 2
    local.get 4
    local.get 5
    i32.and
    i32.const 7
    i32.and
    local.tee 4
    i32.store offset=32
    local.get 3
    local.get 0
    i32.store offset=8
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    i32.const 1
    i32.store offset=36
    local.get 0
    i32.load offset=32
    local.tee 5
    i32.const 64
    i32.and
    if (result i32)  ;; label = @1
      local.get 2
      local.get 4
      i32.const 64
      i32.or
      local.tee 4
      i32.store offset=32
      local.get 0
      i32.load offset=32
    else
      local.get 5
    end
    i32.const 24
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 4
      i32.const 8
      i32.or
      i32.store offset=32
    end
    local.get 0
    local.get 2
    i32.store offset=28
    local.get 2
    i32.const 16
    i32.add
    local.tee 4
    local.get 3
    i32.const 8
    i32.add
    call $fn_311
    drop
    local.get 3
    i32.load offset=8
    local.set 0
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 1
    i32.const 0
    i32.store8 offset=40
    local.get 1
    i32.const 1
    i32.store offset=36
    local.get 1
    i32.load offset=32
    local.tee 0
    i32.const 64
    i32.and
    if (result i32)  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=32
      i32.const 64
      i32.or
      i32.store offset=32
      local.get 1
      i32.load offset=32
    else
      local.get 0
    end
    i32.const 24
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=32
      i32.const 8
      i32.or
      i32.store offset=32
    end
    local.get 1
    local.get 2
    i32.store offset=28
    local.get 4
    local.get 3
    i32.const 12
    i32.add
    call $fn_311
    drop
    local.get 3
    i32.load offset=12
    local.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3874
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::Make(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  (func $fn_3874 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 48
    call $fn_357
    local.set 2
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=32
      i32.const 7
      i32.and
    else
      i32.const 7
    end
    local.set 4
    local.get 2
    i32.const 58
    i32.store offset=4
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i32.const 0
    i32.store offset=36
    local.get 2
    local.get 4
    i32.store offset=32
    local.get 2
    i32.const 0
    i32.store offset=28
    local.get 2
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 2
    local.get 2
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 2
    i32.const 1837388
    i32.store
    local.get 2
    local.get 1
    i32.load16_u
    i32.store16 offset=44
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 2
    i32.const 16
    i32.add
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 1
        local.get 3
        i32.const 8
        i32.add
        call $fn_311
        drop
        local.get 3
        i32.load offset=8
        local.set 0
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=40
      local.get 0
      i32.const 1
      i32.store offset=36
      local.get 0
      i32.load offset=32
      local.tee 5
      i32.const 64
      i32.and
      if (result i32)  ;; label = @2
        local.get 2
        local.get 4
        i32.const 64
        i32.or
        local.tee 4
        i32.store offset=32
        local.get 0
        i32.load offset=32
      else
        local.get 5
      end
      i32.const 24
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.const 8
        i32.or
        i32.store offset=32
      end
      local.get 0
      local.get 2
      i32.store offset=28
      local.get 1
      local.get 3
      i32.const 12
      i32.add
      call $fn_311
      drop
      local.get 3
      i32.load offset=12
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3875
  ;; Public source: GrFragmentProcessor::ClampOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: likely
  (func $fn_3875 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        i32.const 1868472
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868472
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.store8 offset=14
        local.get 1
        i32.const 0
        i32.store8 offset=23
        local.get 1
        i32.const 0
        i32.store16 offset=12
        local.get 1
        i32.const 0
        i32.store8 offset=39
        local.get 1
        i64.const 0
        i64.store offset=15 align=1
        local.get 1
        local.get 1
        i32.load offset=19 align=1
        i32.store offset=32 align=1
        local.get 1
        i32.const 0
        i32.store16 offset=37 align=1
        local.get 1
        i32.const 0
        i32.store8 offset=24
        local.get 1
        local.get 1
        i64.load offset=12 align=2
        i64.store offset=25 align=1
        local.get 1
        i64.const 0
        i64.store offset=40
        local.get 1
        i32.const 1
        i32.store8 offset=36
        local.get 1
        i32.const 56
        i32.add
        local.get 1
        i32.const 52
        i32.add
        i32.const 13790
        call $fn_236
        local.tee 2
        local.get 1
        i32.const 24
        i32.add
        call $fn_720
        local.get 2
        call $fn_209
        drop
        local.get 1
        i32.load offset=56
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 0
        i32.store offset=56
        local.get 1
        i32.const 60
        i32.add
        call $fn_209
        drop
        block  ;; label = @3
          local.get 1
          i32.load offset=56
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
        i32.const 1868468
        local.get 3
        i32.store
        i32.const 1868472
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1868468
      i32.load
      local.tee 2
      call $fn_361
      local.get 2
      i32.load offset=40
      local.get 2
      i32.load offset=36
      i32.sub
      i32.const 24
      i32.div_s
      i32.add
      call $fn_432
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 1
      local.get 2
      i32.store offset=24
      local.get 1
      i32.const 24
      i32.add
      i32.const 45412
      i32.const 2
      call $fn_447
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.load offset=24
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
      local.get 0
      if  ;; label = @2
        local.get 3
        local.get 0
        call $fn_1164
      end
      local.get 1
      i32.const -64
      i32.sub
      global.set 0
      local.get 3
      return
    end
    local.get 1
    i32.const 219
    i32.store offset=4
    local.get 1
    i32.const 56062
    i32.store
    local.get 1
    local.get 1
    i32.load offset=60
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 1
    call $fn_231
    unreachable)
  ;; Function 3876
  ;; Public source: GrColorFragmentProcessorAnalysis::GrColorFragmentProcessorAnalysis(GrProcessorAnalysisColor const&, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>> const*, int) | src/gpu/ganesh/GrProcessorAnalysis.cpp | match: exact
  (func $fn_3876 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.const 1
    i32.store8 offset=1
    local.get 1
    i32.load
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 0
    i32.store16 offset=2
    local.get 0
    local.get 4
    i32.const 254
    i32.and
    i32.const 1
    i32.shr_u
    local.tee 7
    i32.const 1
    i32.and
    i32.store8
    local.get 4
    i32.const 1
    i32.and
    local.tee 4
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=4 align=4
      v128.store offset=12 align=4
    end
    local.get 0
    local.get 4
    i32.store8 offset=4
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 1
      i32.const 1
      local.set 4
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              local.get 0
              v128.load offset=12 align=4
              v128.store align=8
              local.get 5
              i32.load8_u offset=32
              i32.const 4
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.const 16
              i32.add
              local.get 5
              local.get 6
              local.get 5
              i32.load
              i32.load offset=16
              call_indirect (type 4)
              local.get 0
              local.get 6
              v128.load offset=16 align=4
              v128.store offset=12 align=4
              i32.const 1
              local.set 8
              local.get 0
              i32.const 1
              i32.store16 offset=1 align=1
              local.get 0
              local.get 0
              i32.load offset=8
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 0
              local.get 0
              f32.load offset=24
              f32.const 0x1p+0 (;=1;)
              f32.eq
              local.tee 7
              i32.store8
              i32.const 0
              local.set 4
              br 1 (;@4;)
            end
            i32.const 0
            local.set 8
            local.get 0
            i32.const 0
            i32.store8 offset=4
            local.get 7
            i32.const 1
            i32.and
            local.set 7
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              drop
              i32.const 1
              local.get 5
              i32.load8_u offset=32
              i32.const 2
              i32.and
              br_if 0 (;@5;)
              drop
              local.get 0
              i32.const 0
              i32.store8
              i32.const 0
            end
            local.set 7
            local.get 5
            i32.load offset=32
            local.set 5
            block  ;; label = @5
              local.get 4
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1
              local.set 8
              local.get 5
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 0
              local.set 8
              local.get 0
              i32.const 0
              i32.store8 offset=1
            end
            local.get 5
            i32.const 24
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=2
            end
            i32.const 1
            local.set 4
            local.get 5
            i32.const 64
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.store8 offset=3
        end
        local.get 8
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3877
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::defineStruct(char const*) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: close
  ;; Initial table slot: 7055, 7056
  (func $fn_3877 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=8
    i32.load
    local.tee 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.load offset=88
    i32.const 1
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=84
    i32.const 4
    i32.add
    local.get 1
    call $fn_224)
  ;; Function 3878
  (func $fn_3878 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 2
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        local.get 0
        i32.load
        i32.load offset=120
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 1
        local.get 0
        i32.load
        i32.load offset=96
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 2
        local.get 1
        local.get 0
        i32.load
        i32.load offset=100
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 3
        local.get 1
        local.get 0
        i32.load
        i32.load offset=104
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 4
        local.get 1
        local.get 0
        i32.load
        i32.load offset=108
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 5
        local.get 1
        local.get 0
        i32.load
        i32.load offset=64
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 6
        local.get 1
        local.get 0
        i32.load
        i32.load offset=68
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 7
        local.get 1
        local.get 0
        i32.load
        i32.load offset=72
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 8
        local.get 1
        local.get 0
        i32.load
        i32.load offset=76
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 9
        local.get 1
        local.get 0
        i32.load
        i32.load offset=80
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 10
        local.get 1
        local.get 0
        i32.load
        i32.load offset=84
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 11
        local.get 1
        local.get 0
        i32.load
        i32.load offset=88
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 12
        local.get 1
        local.get 0
        i32.load
        i32.load offset=92
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 13
        local.get 1
        local.get 0
        i32.load
        i32.load
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 14
        local.get 1
        local.get 0
        i32.load
        i32.load offset=4
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 15
        local.get 1
        local.get 0
        i32.load
        i32.load offset=8
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 16
        local.get 1
        local.get 0
        i32.load
        i32.load offset=12
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 17
        local.get 1
        local.get 0
        i32.load
        i32.load offset=132
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 18
        local.get 1
        local.get 0
        i32.load
        i32.load offset=148
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 19
        local.get 1
        local.get 0
        i32.load
        i32.load offset=164
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 20
        local.get 1
        local.get 0
        i32.load
        i32.load offset=16
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 21
        local.get 1
        local.get 0
        i32.load
        i32.load offset=20
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 22
        local.get 1
        local.get 0
        i32.load
        i32.load offset=24
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 23
        local.get 1
        local.get 0
        i32.load
        i32.load offset=28
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 24
        local.get 1
        local.get 0
        i32.load
        i32.load offset=168
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 25
        local.get 1
        local.get 0
        i32.load
        i32.load offset=184
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 26
        local.get 1
        local.get 0
        i32.load
        i32.load offset=200
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 27
        local.get 1
        local.get 0
        i32.load
        i32.load offset=32
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 28
        local.get 1
        local.get 0
        i32.load
        i32.load offset=36
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 29
        local.get 1
        local.get 0
        i32.load
        i32.load offset=40
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 30
        local.get 1
        local.get 0
        i32.load
        i32.load offset=44
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 31
        local.get 1
        local.get 0
        i32.load
        i32.load offset=48
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 32
        local.get 1
        local.get 0
        i32.load
        i32.load offset=52
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        i32.const 33
        local.get 1
        local.get 0
        i32.load
        i32.load offset=56
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        br_if 0 (;@2;)
        drop
        local.get 1
        local.get 0
        i32.load
        i32.load offset=60
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        i32.eqz
        br_if 1 (;@1;)
        i32.const 34
      end
      i32.store8
    end)
  ;; Function 3879
  ;; Public source: std::__2::default_delete<skia_private::THashTable<skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair, SkSL::FunctionDeclaration const*, skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair>::Slot []>::_EnableIfConvertible<skia_private::THashTable<skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair, SkSL::FunctionDeclaration const*, skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair>::Slot>::type std::__2::default_delete<skia_private::THashTable<skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair, SkSL::FunctionDeclaration const*, skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair>::Slot []>::operator()[abi:nn190106]<skia_private::THashTable<skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair, SkSL::FunctionDeclaration const*, skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair>::Slot>(skia_private::THashTable<skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair, SkSL::FunctionDeclaration const*, skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair>::Slot*) const | src/sksl/analysis/SkSLSpecialization.cpp (shared by several files) | match: exact
  (func $fn_3879 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.const 4
      i32.sub
      local.tee 10
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 20
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 20
          i32.sub
          local.tee 7
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 12
            i32.sub
            local.set 8
            local.get 2
            i32.const 8
            i32.sub
            i32.load
            local.tee 1
            if  ;; label = @5
              local.get 8
              i32.load
              local.tee 5
              local.get 1
              i32.const 12
              i32.mul
              i32.add
              local.set 11
              loop  ;; label = @6
                local.get 5
                i32.load offset=8
                local.set 6
                local.get 5
                i32.const 0
                i32.store offset=8
                local.get 6
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.const 4
                    i32.sub
                    local.tee 12
                    i32.load
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 1
                    i32.const 12
                    i32.mul
                    local.tee 3
                    i32.add
                    local.set 1
                    local.get 3
                    i32.const 12
                    i32.sub
                    local.tee 3
                    i32.const 12
                    i32.div_u
                    local.set 4
                    local.get 3
                    i32.const 36
                    i32.ge_u
                    if  ;; label = @9
                      local.get 1
                      i32.const 48
                      i32.sub
                      local.set 13
                      local.get 1
                      i32.const 36
                      i32.sub
                      local.set 14
                      local.get 1
                      i32.const 24
                      i32.sub
                      local.set 15
                      local.get 1
                      i32.const 12
                      i32.sub
                      local.set 16
                      local.get 1
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 17
                      i32.const 1073741820
                      i32.and
                      local.tee 9
                      i32.const -12
                      i32.mul
                      i32.add
                      local.set 1
                      i32.const 0
                      local.set 3
                      loop  ;; label = @10
                        local.get 13
                        local.get 3
                        i32.const -12
                        i32.mul
                        local.tee 4
                        i32.add
                        local.tee 18
                        local.get 4
                        local.get 14
                        i32.add
                        local.tee 19
                        local.get 4
                        local.get 15
                        i32.add
                        local.tee 20
                        local.get 4
                        local.get 16
                        i32.add
                        local.tee 4
                        v128.load32_zero
                        v128.load32_lane 1
                        v128.load32_lane 2
                        v128.load32_lane 3
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        i32x4.ne
                        local.tee 21
                        i32x4.extract_lane 0
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          i32.const 0
                          i32.store
                        end
                        local.get 21
                        i32x4.extract_lane 1
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 20
                          i32.const 0
                          i32.store
                        end
                        local.get 21
                        i32x4.extract_lane 2
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 19
                          i32.const 0
                          i32.store
                        end
                        local.get 21
                        i32x4.extract_lane 3
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 18
                          i32.const 0
                          i32.store
                        end
                        local.get 3
                        i32.const 4
                        i32.add
                        local.tee 3
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 9
                      local.get 17
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 1
                      i32.const 12
                      i32.sub
                      local.tee 1
                      i32.load
                      if  ;; label = @10
                        local.get 1
                        i32.const 0
                        i32.store
                      end
                      local.get 1
                      local.get 6
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 12
                  call $free
                end
                local.get 5
                i32.const 12
                i32.add
                local.tee 5
                local.get 11
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const 4
            i32.sub
            i32.load8_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.load
              call $free_if_nonzero_208
            end
            local.get 7
            i32.const 0
            i32.store
          end
          local.get 7
          local.tee 2
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 10
      call $free
    end)
  ;; Function 3880
  ;; Public source: SkSL::PipelineStage::PipelineStageCodeGenerator::isNameTaken(std::__2::basic_string_view<char, std::__2::char_traits<char>>) const | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  (func $fn_3880 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i64.load align=4
    local.tee 8
    i64.store
    local.get 6
    local.get 8
    i64.store offset=8
    block  ;; label = @1
      local.get 0
      local.get 6
      call $fn_3881
      if  ;; label = @2
        i32.const 1
        local.set 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=16
        local.tee 4
        i32.load offset=28
        local.tee 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=32
        local.set 5
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 5
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 1
        local.get 3
        i32.ge_s
        br_if 0 (;@2;)
        local.get 8
        i64.const 32
        i64.shr_u
        local.tee 9
        i32.wrap_i64
        local.set 5
        local.get 8
        i32.wrap_i64
        local.set 7
        local.get 4
        i32.load offset=32
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 2
            i32.load offset=8
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            i64.load offset=12 align=4
            local.tee 10
            i64.const 32
            i64.shr_u
            local.get 9
            i64.ne
            br_if 0 (;@4;)
            local.get 10
            i32.wrap_i64
            local.get 7
            local.get 5
            call $fn_219
            br_if 0 (;@4;)
            i32.const 1
            local.set 0
            br 3 (;@1;)
          end
          local.get 3
          local.get 1
          i32.const 1
          i32.add
          local.tee 2
          local.get 2
          local.get 3
          i32.lt_s
          select
          i32.const 1
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 1
            local.get 2
            i32.eq
            br_if 2 (;@2;)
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
            br_if 0 (;@4;)
          end
          local.get 1
          local.get 3
          i32.lt_s
          local.set 2
          local.get 1
          local.get 3
          local.get 2
          select
          local.set 1
          local.get 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=56
      local.tee 3
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=60
      local.set 4
      i32.const 0
      local.set 1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          i32.load
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.ge_s
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 8
      i32.wrap_i64
      local.set 7
      local.get 8
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 4
      local.get 0
      i32.load offset=60
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.load offset=12
          local.get 0
          i32.load8_s offset=19
          local.tee 2
          local.get 2
          i32.const 0
          i32.lt_s
          local.tee 2
          select
          local.get 4
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 0
          i32.const 8
          i32.add
          local.tee 0
          i32.load
          local.get 0
          local.get 2
          select
          local.get 4
          call $fn_219
          br_if 0 (;@3;)
          i32.const 1
          local.set 0
          br 2 (;@1;)
        end
        local.get 3
        local.get 1
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        local.get 3
        i32.lt_s
        select
        i32.const 1
        i32.sub
        local.set 2
        loop  ;; label = @3
          i32.const 0
          local.set 0
          local.get 1
          local.get 2
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 20
          i32.mul
          i32.add
          i32.load
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 3
        i32.lt_s
        local.set 2
        local.get 1
        local.get 3
        local.get 2
        select
        local.set 1
        local.get 2
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3881
  ;; Public source: SkSL::PipelineStage::PipelineStageCodeGenerator::findMainParameter(std::__2::basic_string_view<char, std::__2::char_traits<char>>) const | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  (func $fn_3881 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 1
    i64.load align=4
    local.tee 5
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.set 2
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.load offset=8
    local.set 3
    local.get 5
    i32.wrap_i64
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        call $fn_218
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        local.get 2
        call $fn_219
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        call $fn_218
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        local.tee 0
        local.get 2
        call $fn_219
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        call $fn_218
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        local.tee 0
        local.get 2
        call $fn_219
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 0
    end
    local.get 0)
  ;; Function 3882
  ;; Public source: SkSL::PipelineStage::PipelineStageCodeGenerator::functionDeclaration(SkSL::FunctionDeclaration const&) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: close
  (func $fn_3882 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load offset=48
    local.set 4
    local.get 3
    i32.const 72
    i32.add
    local.tee 6
    local.get 1
    local.get 2
    i32.load offset=44
    call $fn_2213
    local.get 3
    i32.load offset=72
    local.set 5
    local.get 3
    i32.load8_s offset=83
    local.set 8
    local.get 3
    i32.const 48
    i32.add
    local.tee 7
    local.get 1
    local.get 2
    local.get 1
    i32.load offset=44
    call $fn_3885
    local.get 3
    i32.const 114724
    i32.const 126303
    local.get 4
    i32.const 131072
    i32.and
    select
    i32.store offset=16
    local.get 3
    i32.const 114722
    i32.const 126303
    local.get 4
    i32.const 262144
    i32.and
    select
    i32.store offset=20
    local.get 3
    local.get 5
    local.get 6
    local.get 8
    i32.const 0
    i32.lt_s
    select
    i32.store offset=24
    local.get 3
    local.get 3
    i32.load offset=48
    local.get 7
    local.get 3
    i32.load8_s offset=59
    i32.const 0
    i32.lt_s
    select
    i32.store offset=28
    local.get 3
    i32.const 60
    i32.add
    i32.const 111368
    local.get 3
    i32.const 16
    i32.add
    call $fn_421
    local.get 3
    i32.load8_s offset=59
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=56
      drop
      local.get 3
      i32.load offset=48
      call $free
    end
    local.get 3
    i32.load8_s offset=83
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.load offset=80
      drop
      local.get 3
      i32.load offset=72
      call $free
    end
    block  ;; label = @1
      i32.const 1853644
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853644
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store offset=80
      local.get 3
      i64.const 0
      i64.store offset=72
      local.get 3
      i32.const 84
      i32.add
      i32.const 115773
      call $fn_862
      drop
      local.get 3
      i32.const 72
      i32.add
      local.tee 4
      call $fn_919
      local.get 4
      call $fn_918
      i32.const 1853644
      i32.const 257
      i32.store16 align=1
    end
    local.get 3
    i32.const 1
    i32.store8 offset=48
    local.get 2
    i32.load offset=36
    local.tee 4
    if  ;; label = @1
      local.get 2
      i32.load offset=32
      local.tee 6
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 9
      local.get 3
      i32.load8_u offset=48
      local.set 8
      loop  ;; label = @2
        local.get 6
        i32.load
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=48
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.load offset=4
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.get 4
            i32.const 16
            i32.shr_u
            local.get 4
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
            local.get 5
            i32.const 1
            i32.sub
            i32.and
            local.set 2
            local.get 7
            i32.load offset=8
            local.set 11
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 11
              local.get 2
              i32.const 12
              i32.mul
              i32.add
              local.tee 12
              i32.load
              local.tee 13
              i32.eqz
              br_if 1 (;@4;)
              local.get 10
              local.get 13
              i32.eq
              if  ;; label = @6
                local.get 12
                i32.load offset=4
                local.get 4
                i32.eq
                br_if 3 (;@3;)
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
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 60
          i32.add
          i32.const 1853620
          i32.const 1853632
          local.get 8
          i32.const 1
          i32.and
          local.tee 2
          select
          i32.load
          i32.const 1853620
          i32.const 1853632
          local.get 2
          select
          i32.const 1853631
          i32.const 1853643
          local.get 2
          select
          i32.load8_s
          local.tee 5
          i32.const 0
          i32.lt_s
          local.tee 8
          select
          i32.const 1853624
          i32.const 1853636
          local.get 2
          select
          i32.load
          local.get 5
          local.get 8
          select
          call $fn_212
          drop
          local.get 4
          i32.load offset=28
          local.set 2
          local.get 3
          i32.const 0
          i32.store offset=80
          local.get 3
          i64.const 0
          i64.store offset=72
          local.get 2
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 3
            i32.const 72
            i32.add
            i32.const 114161
            i32.const 6
            call $fn_212
            drop
          end
          local.get 2
          i32.const 32
          i32.and
          local.set 5
          block  ;; label = @4
            local.get 2
            i32.const 16
            i32.and
            if  ;; label = @5
              local.get 5
              if  ;; label = @6
                local.get 3
                i32.const 72
                i32.add
                i32.const 114154
                i32.const 6
                call $fn_212
                drop
                br 2 (;@4;)
              end
              local.get 3
              i32.const 72
              i32.add
              i32.const 114497
              i32.const 3
              call $fn_212
              drop
              br 1 (;@4;)
            end
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 72
            i32.add
            i32.const 114156
            i32.const 4
            call $fn_212
            drop
          end
          local.get 3
          i32.const 60
          i32.add
          local.get 3
          i32.load offset=72
          local.get 3
          i32.const 72
          i32.add
          local.get 3
          i32.load8_s offset=83
          local.tee 2
          i32.const 0
          i32.lt_s
          local.tee 5
          select
          local.get 3
          i32.load offset=76
          local.get 2
          local.get 5
          select
          call $fn_212
          drop
          local.get 3
          i32.load8_s offset=83
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=80
            drop
            local.get 3
            i32.load offset=72
            call $free
          end
          local.get 4
          i32.load offset=20
          local.set 2
          local.get 3
          local.get 4
          i64.load offset=12 align=4
          local.tee 14
          i64.store offset=8
          local.get 3
          local.get 14
          i64.store offset=40
          local.get 3
          i32.const 72
          i32.add
          local.tee 4
          local.get 1
          local.get 2
          local.get 3
          i32.const 8
          i32.add
          call $fn_2212
          local.get 3
          i32.const 60
          i32.add
          local.get 3
          i32.load offset=72
          local.get 4
          local.get 3
          i32.load8_s offset=83
          i32.const 0
          i32.lt_s
          select
          local.tee 2
          local.get 2
          call $fn_218
          call $fn_212
          drop
          local.get 3
          i32.load8_s offset=83
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=80
            drop
            local.get 3
            i32.load offset=72
            call $free
          end
          i32.const 0
          local.set 8
        end
        local.get 6
        i32.const 4
        i32.add
        local.tee 6
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load offset=64
    local.get 3
    i32.load8_s offset=71
    local.tee 6
    local.get 6
    i32.const 0
    i32.lt_s
    select
    local.tee 2
    i32.const 1
    i32.add
    local.tee 4
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 7
            i32.or
            local.tee 5
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 4
            i32.store offset=4
            local.get 0
            local.get 1
            i32.store
            local.get 0
            local.get 5
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 1
            local.set 0
            br 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          local.get 4
          i32.store8 offset=11
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.load offset=60
        local.get 3
        i32.const 60
        i32.add
        local.get 6
        i32.const 0
        i32.lt_s
        select
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 41
      i32.store16 align=1
      local.get 6
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=68
        drop
        local.get 3
        i32.load offset=60
        call $free
      end
      local.get 3
      i32.const 96
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3883
  ;; Public source: SkSL::PipelineStage::PipelineStageCodeGenerator::forEachSpecialization(SkSL::FunctionDeclaration const&, std::__2::function<void ()> const&) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  (func $fn_3883 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=48
    local.set 7
    local.get 0
    i32.load offset=44
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=24
              local.tee 5
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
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
              local.tee 9
              local.get 5
              i32.const 1
              i32.sub
              i32.and
              local.set 3
              local.get 0
              i32.load offset=28
              local.set 10
              loop  ;; label = @6
                local.get 10
                local.get 3
                i32.const 20
                i32.mul
                i32.add
                local.tee 4
                i32.load
                local.tee 11
                i32.eqz
                br_if 1 (;@5;)
                local.get 9
                local.get 11
                i32.eq
                if  ;; label = @7
                  local.get 4
                  i32.load offset=4
                  local.get 1
                  i32.eq
                  br_if 3 (;@4;)
                end
                local.get 3
                local.get 5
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
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i64.const 4294967295
            i64.store offset=44 align=4
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 0)
            br 1 (;@3;)
          end
          i32.const 0
          local.set 3
          local.get 0
          i32.const 0
          i32.store offset=44
          local.get 4
          i32.load offset=12
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 3
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            local.get 4
            i32.load offset=8
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            i32.store offset=48
            local.get 2
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 0)
            local.get 0
            local.get 0
            i32.load offset=44
            i32.const 1
            i32.add
            local.tee 3
            i32.store offset=44
            local.get 3
            local.get 4
            i32.load offset=12
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 7
        i32.store offset=48
        local.get 0
        local.get 8
        i32.store offset=44
        return
      end
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 3884
  ;; Public source: skia_private::THashTable<skia_private::THashMap<SkSL::Analysis::SpecializedFunctionKey, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, SkSL::Analysis::SpecializedFunctionKey::Hash>::Pair, SkSL::Analysis::SpecializedFunctionKey, skia_private::THashMap<SkSL::Analysis::SpecializedFunctionKey, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, SkSL::Analysis::SpecializedFunctionKey::Hash>::Pair>::uncheckedSet(skia_private::THashMap<SkSL::Analysis::SpecializedFunctionKey, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, SkSL::Analysis::SpecializedFunctionKey::Hash>::Pair&&) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  (func $fn_3884 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 6
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    i32.const 1
    local.get 1
    i32.load offset=4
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
    local.get 1
    i32.load
    local.tee 4
    i32.const 16
    i32.shr_u
    local.get 4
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
    i32.xor
    local.tee 2
    local.get 2
    i32.const 16
    i32.shr_u
    i32.xor
    local.tee 2
    local.get 2
    i32.const 1
    i32.le_u
    select
    local.tee 7
    local.get 6
    i32.const 1
    i32.sub
    i32.and
    local.set 5
    local.get 0
    i32.load offset=8
    local.set 8
    loop  ;; label = @1
      local.get 8
      local.get 5
      i32.const 24
      i32.mul
      i32.add
      local.tee 2
      i32.load
      local.tee 9
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.store offset=4
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        local.get 3
        i32.store offset=8
        local.get 2
        local.get 1
        i32.load offset=16
        i32.store offset=20
        local.get 2
        local.get 1
        i64.load offset=8 align=4
        i64.store offset=12 align=4
        local.get 1
        i32.const 0
        i32.store offset=16
        local.get 1
        i64.const 0
        i64.store offset=8 align=4
        local.get 2
        local.get 7
        i32.store
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        return
      end
      block  ;; label = @2
        local.get 7
        local.get 9
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.load offset=8
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load8_s offset=23
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=20
          drop
          local.get 2
          i32.load offset=12
          call $free
          local.get 1
          i32.load
          local.set 4
          local.get 1
          i32.load offset=4
          local.set 3
        end
        local.get 2
        local.get 4
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.store
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        local.get 3
        i32.store offset=8
        local.get 2
        local.get 1
        i32.load offset=16
        i32.store offset=20
        local.get 2
        local.get 1
        i64.load offset=8 align=4
        i64.store offset=12 align=4
        local.get 1
        i32.const 0
        i32.store offset=16
        local.get 1
        i64.const 0
        i64.store offset=8 align=4
        local.get 2
        local.get 7
        i32.store
        return
      end
      local.get 5
      local.get 6
      i32.const 0
      local.get 5
      i32.const 0
      i32.le_s
      select
      i32.add
      i32.const 1
      i32.sub
      local.set 5
      local.get 10
      i32.const 1
      i32.add
      local.tee 10
      local.get 6
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 3885
  ;; Public source: SkSL::PipelineStage::PipelineStageCodeGenerator::functionName(SkSL::FunctionDeclaration const&, int) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: likely
  (func $fn_3885 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=54
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=16
          local.tee 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=52
          i32.const 255
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load8_u offset=53
            i32.const 2
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 2
          i64.load offset=12 align=4
          local.tee 20
          i64.const 9223372002495037440
          i64.ge_u
          br_if 2 (;@1;)
          local.get 20
          i64.const 32
          i64.shr_u
          local.tee 21
          i32.wrap_i64
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 20
              i64.const 47244640256
              i64.ge_u
              if  ;; label = @6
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
                br 1 (;@5;)
              end
              local.get 0
              local.get 21
              i64.store8 offset=11
              local.get 20
              i64.const 4294967296
              i64.lt_u
              br_if 1 (;@4;)
            end
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 20
            i32.wrap_i64
            local.get 2
            memory.copy
          end
          local.get 0
          local.get 2
          i32.add
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=80
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 3
                  i32.const 16
                  i32.shr_u
                  local.get 3
                  i32.xor
                  i32.const -2048144789
                  i32.mul
                  local.tee 4
                  i32.const 13
                  i32.shr_u
                  local.get 4
                  i32.xor
                  i32.const -1028477387
                  i32.mul
                  local.get 2
                  i32.const 16
                  i32.shr_u
                  local.get 2
                  i32.xor
                  i32.const -2048144789
                  i32.mul
                  local.tee 4
                  i32.const 13
                  i32.shr_u
                  local.get 4
                  i32.xor
                  i32.const -1028477387
                  i32.mul
                  i32.xor
                  local.tee 4
                  local.get 4
                  i32.const 16
                  i32.shr_u
                  i32.xor
                  local.tee 4
                  local.get 4
                  i32.const 1
                  i32.le_u
                  select
                  local.tee 9
                  local.get 7
                  i32.const 1
                  i32.sub
                  i32.and
                  local.set 4
                  local.get 1
                  i32.load offset=84
                  local.set 8
                  loop  ;; label = @8
                    local.get 8
                    local.get 4
                    i32.const 24
                    i32.mul
                    i32.add
                    local.tee 6
                    i32.load
                    local.tee 10
                    i32.eqz
                    br_if 1 (;@7;)
                    block  ;; label = @9
                      local.get 9
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 6
                      i32.load offset=4
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 6
                      i32.load offset=8
                      i32.eq
                      br_if 3 (;@6;)
                    end
                    local.get 4
                    local.get 7
                    i32.const 0
                    local.get 4
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.set 4
                    local.get 11
                    i32.const 1
                    i32.add
                    local.tee 11
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i64.load offset=12 align=4
                local.tee 20
                i64.const 9223372002495037440
                i64.ge_u
                br_if 5 (;@1;)
                local.get 20
                i64.const 32
                i64.shr_u
                local.tee 21
                i32.wrap_i64
                local.set 4
                local.get 20
                i64.const 47244640256
                i64.lt_u
                br_if 1 (;@5;)
                local.get 4
                i32.const 7
                i32.or
                local.tee 7
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 6
                local.get 5
                local.get 7
                i32.const 2147483647
                i32.sub
                i32.store offset=60
                local.get 5
                local.get 6
                i32.store offset=52
                local.get 5
                local.get 4
                i32.store offset=56
                br 2 (;@4;)
              end
              local.get 6
              i32.load8_s offset=23
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 0
                local.get 6
                i64.load offset=12 align=4
                i64.store align=4
                local.get 0
                local.get 6
                i32.load offset=20
                i32.store offset=8
                br 4 (;@2;)
              end
              local.get 0
              local.get 6
              i32.load offset=12
              local.get 6
              i32.load offset=16
              call $fn_612
              br 3 (;@2;)
            end
            local.get 5
            local.get 21
            i64.store8 offset=63
            local.get 5
            i32.const 52
            i32.add
            local.set 6
            local.get 20
            i64.const 4294967296
            i64.lt_u
            br_if 1 (;@3;)
          end
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 20
          i32.wrap_i64
          local.get 4
          memory.copy
        end
        local.get 4
        local.get 6
        i32.add
        i32.const 0
        i32.store8
        local.get 5
        i32.const 1837016
        i32.store offset=24
        i32.const 20
        local.set 6
        local.get 5
        local.get 5
        i32.const 24
        i32.add
        local.tee 14
        i32.store offset=40
        local.get 5
        local.get 5
        i32.const 52
        i32.add
        i32.store offset=28
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const -1
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=24
                local.tee 8
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 1
                local.get 2
                i32.const 16
                i32.shr_u
                local.get 2
                i32.xor
                i32.const -2048144789
                i32.mul
                local.tee 4
                i32.const 13
                i32.shr_u
                local.get 4
                i32.xor
                i32.const -1028477387
                i32.mul
                local.tee 4
                i32.const 16
                i32.shr_u
                local.get 4
                i32.xor
                local.tee 4
                local.get 4
                i32.const 1
                i32.le_u
                select
                local.tee 11
                local.get 8
                i32.const 1
                i32.sub
                i32.and
                local.set 4
                local.get 1
                i32.load offset=28
                local.set 12
                i32.const 0
                local.set 9
                loop  ;; label = @7
                  local.get 12
                  local.get 4
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 10
                  i32.load
                  local.tee 13
                  i32.eqz
                  br_if 1 (;@6;)
                  block  ;; label = @8
                    local.get 11
                    local.get 13
                    i32.eq
                    if  ;; label = @9
                      local.get 10
                      i32.load offset=4
                      local.get 2
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    local.get 8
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
                    local.get 8
                    i32.ne
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 3
                i32.const 0
                i32.lt_s
                br_if 1 (;@5;)
                local.get 3
                local.get 10
                i32.load offset=12
                i32.ge_s
                br_if 1 (;@5;)
                local.get 2
                i32.load offset=36
                local.tee 15
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.load offset=8
                local.get 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 12
                i32.load offset=4
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=32
                local.set 16
                i32.const 0
                local.set 8
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 12
                    i32.load offset=4
                    local.tee 10
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 1
                    local.get 16
                    local.get 8
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 11
                    i32.const 16
                    i32.shr_u
                    local.get 11
                    i32.xor
                    i32.const -2048144789
                    i32.mul
                    local.tee 4
                    i32.const 13
                    i32.shr_u
                    local.get 4
                    i32.xor
                    i32.const -1028477387
                    i32.mul
                    local.tee 4
                    i32.const 16
                    i32.shr_u
                    local.get 4
                    i32.xor
                    local.tee 4
                    local.get 4
                    i32.const 1
                    i32.le_u
                    select
                    local.tee 17
                    local.get 10
                    i32.const 1
                    i32.sub
                    i32.and
                    local.set 4
                    local.get 12
                    i32.load offset=8
                    local.set 18
                    i32.const 0
                    local.set 9
                    loop  ;; label = @9
                      local.get 18
                      local.get 4
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 13
                      i32.load
                      local.tee 19
                      i32.eqz
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 17
                        local.get 19
                        i32.eq
                        if  ;; label = @11
                          local.get 13
                          i32.load offset=4
                          local.get 11
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        local.get 10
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
                        local.get 10
                        i32.ne
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    local.get 13
                    i32.load offset=8
                    local.set 4
                    local.get 7
                    local.get 8
                    i32.store offset=12
                    local.get 7
                    local.get 11
                    i32.store offset=8
                    local.get 7
                    local.get 4
                    i32.store offset=4
                    local.get 14
                    i32.load offset=16
                    local.tee 4
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 4
                    local.get 7
                    i32.const 12
                    i32.add
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 7
                    i32.const 4
                    i32.add
                    local.get 4
                    i32.load
                    i32.load offset=24
                    call_indirect (type 6)
                  end
                  local.get 8
                  i32.const 1
                  i32.add
                  local.tee 8
                  local.get 15
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.const 16
              i32.add
              global.set 0
              br 2 (;@3;)
            end
            unreachable
          end
          call $fn_237
          unreachable
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 14
            local.get 5
            i32.load offset=40
            local.tee 4
            i32.eq
            if  ;; label = @5
              i32.const 16
              local.set 6
              br 1 (;@4;)
            end
            local.get 4
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          local.get 6
          i32.add
          i32.load
          call_indirect (type 0)
        end
        local.get 0
        local.get 1
        i32.load offset=16
        local.tee 4
        local.get 5
        i32.load offset=52
        local.get 5
        i32.const 52
        i32.add
        local.get 5
        i32.load8_s offset=63
        i32.const 0
        i32.lt_s
        select
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        block  ;; label = @3
          local.get 0
          i32.load8_s offset=11
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 5
            local.get 0
            i32.load offset=8
            i32.store offset=16
            local.get 5
            local.get 0
            i64.load align=4
            i64.store offset=8
            br 1 (;@3;)
          end
          local.get 5
          i32.const 8
          i32.add
          local.get 0
          i32.load
          local.get 0
          i32.load offset=4
          call $fn_612
        end
        local.get 1
        i32.const 76
        i32.add
        local.set 4
        local.get 5
        i32.load offset=16
        local.set 0
        local.get 5
        i32.const 0
        i32.store offset=16
        local.get 5
        local.get 0
        i32.store offset=40
        local.get 5
        local.get 3
        i32.store offset=28
        local.get 5
        local.get 2
        i32.store offset=24
        local.get 5
        i64.load offset=8
        local.set 20
        local.get 5
        i64.const 0
        i64.store offset=8
        local.get 5
        local.get 20
        i64.store offset=32 align=4
        local.get 1
        i32.load offset=80
        local.tee 0
        i32.const 3
        i32.mul
        local.get 1
        i32.load offset=76
        i32.const 2
        i32.shl
        i32.le_s
        if  ;; label = @3
          i32.const 0
          local.set 1
          local.get 4
          i32.const 0
          i32.store
          local.get 4
          i32.load offset=4
          local.set 7
          local.get 4
          i32.const 4
          local.get 0
          i32.const 1
          i32.shl
          local.get 0
          i32.const 0
          i32.le_s
          select
          local.tee 6
          i32.store offset=4
          local.get 4
          i32.load offset=8
          local.set 3
          i32.const -1
          local.get 6
          i64.extend_i32_u
          i64.const 24
          i64.mul
          local.tee 20
          i32.wrap_i64
          i32.const 4
          i32.or
          local.get 20
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          select
          call $allocate_or_abort_207
          local.tee 0
          local.get 6
          i32.store
          local.get 0
          i32.const 4
          i32.add
          local.set 2
          block  ;; label = @4
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.set 0
            local.get 6
            i32.const 24
            i32.mul
            local.tee 6
            i32.const 24
            i32.sub
            local.tee 9
            i32.const 24
            i32.div_u
            local.tee 8
            i32.const 7
            i32.and
            i32.const 7
            i32.ne
            if  ;; label = @5
              local.get 8
              i32.const 1
              i32.add
              i32.const 7
              i32.and
              local.set 8
              loop  ;; label = @6
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                i32.const 24
                i32.add
                local.set 0
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 9
            i32.const 168
            i32.lt_u
            br_if 0 (;@4;)
            local.get 2
            local.get 6
            i32.add
            local.set 1
            loop  ;; label = @5
              local.get 0
              i32.const 0
              i32.store offset=168
              local.get 0
              i32.const 0
              i32.store offset=144
              local.get 0
              i32.const 0
              i32.store offset=120
              local.get 0
              i32.const 0
              i32.store offset=96
              local.get 0
              i32.const 0
              i32.store offset=72
              local.get 0
              i32.const 0
              i32.store offset=48
              local.get 0
              i32.const 0
              i32.store offset=24
              local.get 0
              i32.const 0
              i32.store
              local.get 0
              i32.const 192
              i32.add
              local.tee 0
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          local.get 2
          i32.store offset=8
          i32.const 0
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 3
                  local.get 0
                  i32.const 24
                  i32.mul
                  i32.add
                  local.tee 1
                  i32.load
                  if  ;; label = @8
                    local.get 4
                    local.get 1
                    i32.const 4
                    i32.add
                    call $fn_3884
                  end
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              local.get 3
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 3
            i32.const 4
            i32.sub
            local.tee 2
            i32.load
            local.tee 0
            if  ;; label = @5
              local.get 3
              local.get 0
              i32.const 24
              i32.mul
              i32.add
              local.set 1
              loop  ;; label = @6
                local.get 1
                i32.const 24
                i32.sub
                local.tee 0
                i32.load
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.sub
                  i32.load8_s
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 1
                    i32.const 4
                    i32.sub
                    i32.load
                    drop
                    local.get 1
                    i32.const 12
                    i32.sub
                    i32.load
                    call $free
                  end
                  local.get 0
                  i32.const 0
                  i32.store
                end
                local.get 0
                local.tee 1
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            call $free
          end
        end
        local.get 4
        local.get 5
        i32.const 24
        i32.add
        call $fn_3884
        local.get 5
        i32.load8_s offset=43
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 5
          i32.load offset=40
          drop
          local.get 5
          i32.load offset=32
          call $free
        end
        local.get 5
        i32.load8_s offset=19
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 5
          i32.load offset=16
          drop
          local.get 5
          i32.load offset=8
          call $free
        end
        local.get 5
        i32.load8_s offset=63
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=60
        drop
        local.get 5
        i32.load offset=52
        call $free
      end
      local.get 5
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3886
  ;; Public source: skia_private::THashTable<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>::Pair, SkSL::Variable const*, skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>::Pair>::operator=(skia_private::THashTable<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>::Pair, SkSL::Variable const*, skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>::Pair> const&) | src/sksl/analysis/SkSLSpecialization.cpp | match: exact
  (func $fn_3886 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load
      i32.store
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.store offset=4
      i32.const -1
      i32.const -1
      local.get 5
      i64.extend_i32_u
      i64.const 12
      i64.mul
      local.tee 17
      i32.wrap_i64
      local.tee 2
      i32.const 4
      i32.add
      local.tee 3
      local.get 2
      local.get 3
      i32.gt_u
      select
      local.get 17
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      select
      call $allocate_or_abort_207
      local.tee 3
      local.get 5
      i32.store
      local.get 3
      i32.const 4
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.set 2
        local.get 5
        i32.const 12
        i32.mul
        local.tee 6
        i32.const 12
        i32.sub
        local.tee 7
        i32.const 12
        i32.div_u
        local.tee 4
        i32.const 7
        i32.and
        i32.const 7
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
          i32.const 7
          i32.and
          local.set 4
          loop  ;; label = @4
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
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 84
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 6
        i32.add
        local.set 4
        loop  ;; label = @3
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
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=8
      local.set 9
      local.get 0
      local.get 3
      i32.store offset=8
      local.get 9
      if  ;; label = @2
        block  ;; label = @3
          local.get 9
          i32.const 4
          i32.sub
          local.tee 12
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          local.get 3
          i32.const 12
          i32.mul
          local.tee 3
          i32.add
          local.set 2
          local.get 3
          i32.const 12
          i32.sub
          local.tee 4
          i32.const 12
          i32.div_u
          local.set 3
          local.get 4
          i32.const 36
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 48
            i32.sub
            local.set 13
            local.get 2
            i32.const 36
            i32.sub
            local.set 14
            local.get 2
            i32.const 24
            i32.sub
            local.set 15
            local.get 2
            i32.const 12
            i32.sub
            local.set 5
            local.get 2
            local.get 3
            i32.const 1
            i32.add
            local.tee 10
            i32.const 1073741820
            i32.and
            local.tee 11
            i32.const -12
            i32.mul
            i32.add
            local.set 2
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 13
              local.get 8
              i32.const -12
              i32.mul
              local.tee 3
              i32.add
              local.tee 6
              local.get 3
              local.get 14
              i32.add
              local.tee 7
              local.get 3
              local.get 15
              i32.add
              local.tee 4
              local.get 3
              local.get 5
              i32.add
              local.tee 3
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
                local.get 3
                i32.const 0
                i32.store
              end
              local.get 16
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.const 0
                i32.store
              end
              local.get 16
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 7
                i32.const 0
                i32.store
              end
              local.get 16
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 6
                i32.const 0
                i32.store
              end
              local.get 8
              i32.const 4
              i32.add
              local.tee 8
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.get 11
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 2
            i32.const 12
            i32.sub
            local.tee 2
            i32.load
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.store
            end
            local.get 2
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 12
        call $free
        local.get 0
        i32.load offset=4
        local.set 5
      end
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.eq
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 7
          local.get 1
          i32.load offset=8
          local.tee 4
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 2
          i32.const 12
          i32.mul
          local.tee 3
          i32.add
          local.tee 10
          i32.load
          local.set 6
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 7
              i32.add
              local.tee 4
              i32.load
              if  ;; label = @6
                i32.const 0
                local.get 6
                i32.eqz
                br_if 2 (;@4;)
                drop
                br 1 (;@5;)
              end
              local.get 6
              i32.eqz
              br_if 2 (;@3;)
            end
            local.get 4
            local.get 10
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 10
            i32.load
          end
          local.set 3
          local.get 4
          local.get 3
          i32.store
          local.get 0
          i32.load offset=4
          local.set 5
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 5
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3887
  ;; Public source: skia_private::THashTable<skia_private::THashMap<SkSL::Analysis::SpecializedCallKey, int, SkSL::Analysis::SpecializedCallKey::Hash>::Pair, SkSL::Analysis::SpecializedCallKey, skia_private::THashMap<SkSL::Analysis::SpecializedCallKey, int, SkSL::Analysis::SpecializedCallKey::Hash>::Pair>::set(skia_private::THashMap<SkSL::Analysis::SpecializedCallKey, int, SkSL::Analysis::SpecializedCallKey::Hash>::Pair) | src/sksl/analysis/SkSLSpecialization.cpp | match: likely
  (func $fn_3887 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.const 3
    i32.mul
    local.get 0
    i32.load
    i32.const 2
    i32.shl
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      i32.load offset=4
      local.set 5
      local.get 0
      i32.const 4
      local.get 4
      i32.const 1
      i32.shl
      local.get 4
      i32.const 0
      i32.le_s
      select
      local.tee 4
      i32.store offset=4
      local.get 0
      i32.load offset=8
      local.set 13
      i32.const -1
      local.get 4
      i32.const 4
      i32.shl
      local.tee 7
      i32.const 4
      i32.or
      local.get 4
      i32.const 268435455
      i32.gt_u
      select
      call $allocate_or_abort_207
      local.tee 2
      local.get 4
      i32.store
      local.get 2
      i32.const 4
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.set 3
        local.get 4
        i32.const 7
        i32.and
        local.tee 9
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            i32.const 0
            i32.store
            local.get 3
            i32.const 16
            i32.add
            local.set 3
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 1
        i32.sub
        i32.const 268435455
        i32.and
        i32.const 7
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 7
        i32.add
        local.set 8
        loop  ;; label = @3
          local.get 3
          i32.const 0
          i32.store offset=112
          local.get 3
          i32.const 0
          i32.store offset=96
          local.get 3
          i32.const 0
          i32.store offset=80
          local.get 3
          i32.const 0
          i32.store offset=64
          local.get 3
          i32.const 0
          i32.store offset=48
          local.get 3
          i32.const 0
          i32.store offset=32
          local.get 3
          i32.const 0
          i32.store offset=16
          local.get 3
          i32.const 0
          i32.store
          local.get 3
          i32.const 128
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 13
            local.get 10
            i32.const 4
            i32.shl
            i32.add
            local.tee 11
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 14
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.get 11
            i32.load offset=4
            local.tee 7
            i32.const 16
            i32.shr_u
            local.get 7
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
            local.tee 3
            local.get 3
            local.get 11
            i32.load offset=8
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
            i32.xor
            i32.const 16
            i32.shr_u
            i32.xor
            local.get 2
            i32.xor
            local.tee 2
            local.get 2
            i32.const 1
            i32.le_u
            select
            local.tee 4
            local.get 14
            i32.const 1
            i32.sub
            i32.and
            local.set 3
            local.get 0
            i32.load offset=8
            local.set 8
            i32.const 0
            local.set 12
            loop  ;; label = @5
              local.get 8
              local.get 3
              i32.const 4
              i32.shl
              i32.add
              local.tee 6
              i32.load
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 6
                local.get 11
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 6
                local.get 11
                i32.load offset=12
                i32.store offset=12
                local.get 6
                local.get 4
                i32.store
                local.get 0
                local.get 0
                i32.load
                i32.const 1
                i32.add
                i32.store
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 2
                local.get 4
                i32.ne
                br_if 0 (;@6;)
                local.get 7
                local.get 6
                i32.load offset=4
                i32.ne
                br_if 0 (;@6;)
                local.get 9
                local.get 6
                i32.load offset=8
                i32.ne
                br_if 0 (;@6;)
                local.get 6
                i32.const 0
                i32.store
                local.get 6
                local.get 11
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 6
                local.get 11
                i32.load offset=12
                i32.store offset=12
                local.get 6
                local.get 4
                i32.store
                br 2 (;@4;)
              end
              local.get 3
              local.get 14
              i32.const 0
              local.get 3
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.set 3
              local.get 12
              i32.const 1
              i32.add
              local.tee 12
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 10
          i32.const 1
          i32.add
          local.tee 10
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 13
      if  ;; label = @2
        block  ;; label = @3
          local.get 13
          i32.const 4
          i32.sub
          local.tee 6
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          local.get 2
          i32.const 4
          i32.shl
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.sub
          i32.const 268435455
          i32.and
          local.tee 2
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const -64
            i32.add
            local.set 10
            local.get 3
            i32.const 48
            i32.sub
            local.set 11
            local.get 3
            i32.const 32
            i32.sub
            local.set 14
            local.get 3
            i32.const 16
            i32.sub
            local.set 4
            local.get 3
            local.get 2
            i32.const 1
            i32.add
            local.tee 5
            i32.const 536870908
            i32.and
            local.tee 15
            i32.const 4
            i32.shl
            i32.sub
            local.set 3
            i32.const 0
            local.set 12
            loop  ;; label = @5
              local.get 10
              local.get 12
              i32.const 4
              i32.shl
              local.tee 2
              i32.sub
              local.tee 7
              local.get 11
              local.get 2
              i32.sub
              local.tee 9
              local.get 14
              local.get 2
              i32.sub
              local.tee 8
              local.get 4
              local.get 2
              i32.sub
              local.tee 2
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i32x4.ne
              local.tee 17
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store
              end
              local.get 17
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 8
                i32.const 0
                i32.store
              end
              local.get 17
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 9
                i32.const 0
                i32.store
              end
              local.get 17
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 7
                i32.const 0
                i32.store
              end
              local.get 12
              i32.const 4
              i32.add
              local.tee 12
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            local.get 15
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 3
            i32.const 16
            i32.sub
            local.tee 3
            i32.load
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 3
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $free
      end
      local.get 0
      i32.load offset=4
      local.set 4
    end
    local.get 4
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 1
    local.get 1
    i32.load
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
    local.tee 3
    local.get 3
    local.get 1
    i32.load offset=4
    local.tee 8
    i32.const 16
    i32.shr_u
    local.get 8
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
    i32.xor
    i32.const 16
    i32.shr_u
    i32.xor
    local.get 2
    i32.xor
    local.tee 2
    local.get 2
    i32.const 1
    i32.le_u
    select
    local.tee 7
    local.get 4
    i32.const 1
    i32.sub
    i32.and
    local.set 10
    local.get 0
    i32.load offset=8
    local.set 3
    loop  ;; label = @1
      local.get 3
      local.get 10
      i32.const 4
      i32.shl
      i32.add
      local.tee 5
      i32.load
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 5
        local.get 1
        i64.load align=4
        i64.store offset=4 align=4
        local.get 5
        local.get 1
        i32.load offset=8
        i32.store offset=12
        local.get 5
        local.get 7
        i32.store
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 5
        i32.const 4
        i32.add
        return
      end
      block  ;; label = @2
        local.get 2
        local.get 7
        i32.ne
        br_if 0 (;@2;)
        local.get 9
        local.get 5
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        local.get 5
        i32.load offset=8
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        i64.load align=4
        i64.store offset=4 align=4
        local.get 5
        local.get 1
        i32.load offset=8
        i32.store offset=12
        local.get 5
        local.get 7
        i32.store
        local.get 5
        i32.const 4
        i32.add
        return
      end
      local.get 10
      local.get 4
      i32.const 0
      local.get 10
      i32.const 0
      i32.le_s
      select
      i32.add
      i32.const 1
      i32.sub
      local.set 10
      local.get 16
      i32.const 1
      i32.add
      local.tee 16
      local.get 4
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 0)
  ;; Function 3888
  ;; Public source: skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::operator[](SkSL::FunctionDeclaration const* const&) | src/sksl/analysis/SkSLSpecialization.cpp | match: exact
  (func $fn_3888 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 1
    i32.load
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 3
          i32.const 16
          i32.shr_u
          local.get 3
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
          local.tee 7
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 1
          local.get 0
          i32.load offset=8
          local.set 6
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 5
            i32.load
            local.tee 8
            i32.eqz
            br_if 1 (;@3;)
            local.get 7
            local.get 8
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.load offset=4
              local.get 3
              i32.eq
              br_if 3 (;@2;)
            end
            local.get 1
            local.get 4
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 1
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        i32.const 1
        i32.store offset=12
        local.get 10
        i64.const 0
        i64.store offset=4 align=4
        global.get 0
        i32.const 48
        i32.sub
        local.tee 4
        global.set 0
        local.get 4
        local.get 3
        i32.store offset=8
        block  ;; label = @3
          local.get 10
          i32.const 4
          i32.add
          local.tee 1
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.set 2
            local.get 4
            local.get 1
            i32.load
            i32.store offset=12
            local.get 4
            local.get 2
            i32.const 1
            i32.shl
            i32.const 1
            i32.or
            i32.store offset=20
            local.get 1
            i32.const 1
            i32.store offset=8
            local.get 1
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=4
          local.set 2
          local.get 4
          i64.const 357913941
          i64.store offset=40
          local.get 4
          i32.const 12
          i32.store offset=32
          local.get 4
          i32.const 24
          i32.add
          local.get 4
          i32.const 32
          i32.add
          local.get 2
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 4
          local.get 4
          i32.load offset=24
          local.tee 2
          i32.store offset=12
          local.get 4
          local.get 4
          i32.load offset=28
          i32.const 12
          i32.div_u
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=20
          local.get 1
          local.get 2
          call $fn_2825
          local.get 1
          i32.load offset=4
          local.set 2
        end
        local.get 4
        local.get 2
        i32.store offset=16
        local.get 1
        i32.const 0
        i32.store offset=4
        block (result i32)  ;; label = @3
          i32.const 0
          local.set 6
          i32.const 0
          local.set 5
          local.get 0
          local.tee 1
          i32.load offset=4
          local.tee 0
          i32.const 3
          i32.mul
          local.get 1
          i32.load
          i32.const 2
          i32.shl
          i32.le_s
          if  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 8
            global.set 0
            local.get 1
            i32.const 0
            i32.store
            local.get 1
            i32.load offset=4
            local.set 11
            local.get 1
            i32.const 4
            local.get 0
            i32.const 1
            i32.shl
            local.get 0
            i32.const 0
            i32.le_s
            select
            local.tee 3
            i32.store offset=4
            local.get 1
            i32.load offset=8
            local.set 7
            i32.const -1
            i32.const -1
            local.get 3
            i64.extend_i32_u
            i64.const 20
            i64.mul
            local.tee 20
            i32.wrap_i64
            local.tee 0
            i32.const 4
            i32.add
            local.tee 2
            local.get 0
            local.get 2
            i32.gt_u
            select
            local.get 20
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            select
            call $allocate_or_abort_207
            local.tee 0
            local.get 3
            i32.store
            local.get 0
            i32.const 4
            i32.add
            local.set 2
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.set 0
              local.get 3
              i32.const 20
              i32.mul
              local.tee 3
              i32.const 20
              i32.sub
              local.tee 12
              i32.const 20
              i32.div_u
              local.tee 9
              i32.const 7
              i32.and
              i32.const 7
              i32.ne
              if  ;; label = @6
                local.get 9
                i32.const 1
                i32.add
                i32.const 7
                i32.and
                local.set 9
                loop  ;; label = @7
                  local.get 0
                  i32.const 0
                  i32.store
                  local.get 0
                  i32.const 20
                  i32.add
                  local.set 0
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 12
              i32.const 140
              i32.lt_u
              br_if 0 (;@5;)
              local.get 2
              local.get 3
              i32.add
              local.set 3
              loop  ;; label = @6
                local.get 0
                i32.const 0
                i32.store offset=140
                local.get 0
                i32.const 0
                i32.store offset=120
                local.get 0
                i32.const 0
                i32.store offset=100
                local.get 0
                i32.const 0
                i32.store offset=80
                local.get 0
                i32.const 0
                i32.store offset=60
                local.get 0
                i32.const 0
                i32.store offset=40
                local.get 0
                i32.const 0
                i32.store offset=20
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                i32.const 160
                i32.add
                local.tee 0
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.get 2
            i32.store offset=8
            local.get 11
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 5
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 0
                  i32.load
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=4
                  local.tee 2
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 12
                  i32.const 1
                  local.get 0
                  i32.load offset=4
                  local.tee 9
                  i32.const 16
                  i32.shr_u
                  local.get 9
                  i32.xor
                  i32.const -2048144789
                  i32.mul
                  local.tee 0
                  i32.const 13
                  i32.shr_u
                  local.get 0
                  i32.xor
                  i32.const -1028477387
                  i32.mul
                  local.tee 0
                  i32.const 16
                  i32.shr_u
                  local.get 0
                  i32.xor
                  local.tee 0
                  local.get 0
                  i32.const 1
                  i32.le_u
                  select
                  local.tee 3
                  local.get 2
                  i32.const 1
                  i32.sub
                  i32.and
                  local.set 0
                  local.get 1
                  i32.load offset=8
                  local.set 14
                  i32.const 0
                  local.set 13
                  loop  ;; label = @8
                    local.get 14
                    local.get 0
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 6
                    i32.load
                    local.tee 15
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      local.get 12
                      local.get 3
                      call $fn_2214
                      local.get 1
                      local.get 1
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                      br 2 (;@7;)
                    end
                    block  ;; label = @9
                      local.get 3
                      local.get 15
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 6
                      i32.load offset=4
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 12
                      local.get 3
                      call $fn_2214
                      br 2 (;@7;)
                    end
                    local.get 0
                    local.get 2
                    i32.const 0
                    local.get 0
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.set 0
                    local.get 13
                    i32.const 1
                    i32.add
                    local.tee 13
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.const 0
            i32.store offset=12
            local.get 7
            if  ;; label = @5
              local.get 7
              call $fn_3879
            end
            local.get 8
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            i32.load offset=4
            local.set 0
          end
          i32.const 0
          local.get 0
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          drop
          i32.const 1
          local.get 4
          i32.const 8
          i32.add
          local.tee 7
          i32.load
          local.tee 6
          i32.const 16
          i32.shr_u
          local.get 6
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
          local.tee 5
          local.get 0
          i32.const 1
          i32.sub
          i32.and
          local.set 3
          local.get 1
          i32.load offset=8
          local.set 8
          loop  ;; label = @4
            local.get 8
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            local.tee 2
            i32.load
            local.tee 11
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 7
              local.get 5
              call $fn_2214
              local.get 1
              local.get 1
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 2
              i32.const 4
              i32.add
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 5
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=4
              local.get 6
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 7
              local.get 5
              call $fn_2214
              local.get 2
              i32.const 4
              i32.add
              br 2 (;@3;)
            end
            local.get 3
            local.get 0
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 3
            local.get 16
            i32.const 1
            i32.add
            local.tee 16
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 0
        end
        local.get 4
        i32.load offset=16
        local.tee 0
        if  ;; label = @3
          local.get 4
          i32.load offset=12
          local.tee 2
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.set 8
          loop  ;; label = @4
            local.get 2
            i32.load offset=8
            local.set 1
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 1
            if  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 4
                i32.sub
                local.tee 11
                i32.load
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 0
                i32.const 12
                i32.mul
                local.tee 3
                i32.add
                local.set 0
                local.get 3
                i32.const 12
                i32.sub
                local.tee 3
                i32.const 12
                i32.div_u
                local.set 5
                local.get 3
                i32.const 36
                i32.ge_u
                if  ;; label = @7
                  local.get 0
                  i32.const 48
                  i32.sub
                  local.set 12
                  local.get 0
                  i32.const 36
                  i32.sub
                  local.set 9
                  local.get 0
                  i32.const 24
                  i32.sub
                  local.set 13
                  local.get 0
                  i32.const 12
                  i32.sub
                  local.set 14
                  local.get 0
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 15
                  i32.const 1073741820
                  i32.and
                  local.tee 7
                  i32.const -12
                  i32.mul
                  i32.add
                  local.set 0
                  i32.const 0
                  local.set 3
                  loop  ;; label = @8
                    local.get 12
                    local.get 3
                    i32.const -12
                    i32.mul
                    local.tee 5
                    i32.add
                    local.tee 16
                    local.get 5
                    local.get 9
                    i32.add
                    local.tee 17
                    local.get 5
                    local.get 13
                    i32.add
                    local.tee 18
                    local.get 5
                    local.get 14
                    i32.add
                    local.tee 5
                    v128.load32_zero
                    v128.load32_lane 1
                    v128.load32_lane 2
                    v128.load32_lane 3
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    i32x4.ne
                    local.tee 19
                    i32x4.extract_lane 0
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 5
                      i32.const 0
                      i32.store
                    end
                    local.get 19
                    i32x4.extract_lane 1
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 18
                      i32.const 0
                      i32.store
                    end
                    local.get 19
                    i32x4.extract_lane 2
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 17
                      i32.const 0
                      i32.store
                    end
                    local.get 19
                    i32x4.extract_lane 3
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 16
                      i32.const 0
                      i32.store
                    end
                    local.get 3
                    i32.const 4
                    i32.add
                    local.tee 3
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 7
                  local.get 15
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 0
                  i32.const 12
                  i32.sub
                  local.tee 0
                  i32.load
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.store
                  end
                  local.get 0
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 11
              call $free
            end
            local.get 2
            i32.const 12
            i32.add
            local.tee 2
            local.get 8
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.load8_u offset=20
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          i32.load offset=12
          call $free_if_nonzero_208
        end
        local.get 4
        i32.const 48
        i32.add
        global.set 0
        i32.const 4
        i32.add
        local.set 5
        local.get 10
        i32.load offset=8
        local.tee 1
        if  ;; label = @3
          local.get 10
          i32.load offset=4
          local.tee 0
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 0
            i32.load offset=8
            local.set 4
            local.get 0
            i32.const 0
            i32.store offset=8
            local.get 4
            if  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 4
                i32.sub
                local.tee 8
                i32.load
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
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
                if  ;; label = @7
                  local.get 1
                  i32.const 48
                  i32.sub
                  local.set 11
                  local.get 1
                  i32.const 36
                  i32.sub
                  local.set 12
                  local.get 1
                  i32.const 24
                  i32.sub
                  local.set 9
                  local.get 1
                  i32.const 12
                  i32.sub
                  local.set 13
                  local.get 1
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 14
                  i32.const 1073741820
                  i32.and
                  local.tee 7
                  i32.const -12
                  i32.mul
                  i32.add
                  local.set 1
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 11
                    local.get 2
                    i32.const -12
                    i32.mul
                    local.tee 3
                    i32.add
                    local.tee 15
                    local.get 3
                    local.get 12
                    i32.add
                    local.tee 16
                    local.get 3
                    local.get 9
                    i32.add
                    local.tee 17
                    local.get 3
                    local.get 13
                    i32.add
                    local.tee 3
                    v128.load32_zero
                    v128.load32_lane 1
                    v128.load32_lane 2
                    v128.load32_lane 3
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    i32x4.ne
                    local.tee 19
                    i32x4.extract_lane 0
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 3
                      i32.const 0
                      i32.store
                    end
                    local.get 19
                    i32x4.extract_lane 1
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 17
                      i32.const 0
                      i32.store
                    end
                    local.get 19
                    i32x4.extract_lane 2
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 16
                      i32.const 0
                      i32.store
                    end
                    local.get 19
                    i32x4.extract_lane 3
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 15
                      i32.const 0
                      i32.store
                    end
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 7
                  local.get 14
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 1
                  i32.const 12
                  i32.sub
                  local.tee 1
                  i32.load
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.store
                  end
                  local.get 1
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 8
              call $free
            end
            local.get 0
            i32.const 12
            i32.add
            local.tee 0
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 10
        i32.load8_u offset=12
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 10
        i32.load offset=4
        call $free_if_nonzero_208
        br 1 (;@1;)
      end
      local.get 5
      i32.const 8
      i32.add
      local.set 5
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 3889
  (func $fn_3889 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.tee 2
        i32.load offset=272
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=88
          i32.const 3
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=84
          local.get 3
          local.get 2
          i32.load offset=268
          i32.load
          i32.const 8
          i32.add
          i32.store offset=80
          i32.const 12
          i32.add
          i32.const 37972
          local.get 3
          i32.const 80
          i32.add
          call $fn_291
          i32.const 1
          local.set 0
          local.get 2
          i32.load offset=272
          i32.const 1
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              i32.load offset=88
              i32.const 3
              i32.le_s
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=84
              local.get 3
              local.get 2
              i32.load offset=268
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const 8
              i32.add
              i32.store offset=64
              i32.const 12
              i32.add
              i32.const 38129
              local.get 3
              i32.const -64
              i32.sub
              call $fn_291
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 2
              i32.load offset=272
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.load offset=88
          i32.const 3
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=84
          local.get 3
          i32.const 49342
          i32.store offset=48
          i32.const 12
          i32.add
          i32.const 119377
          local.get 3
          i32.const 48
          i32.add
          call $fn_291
        end
        local.get 2
        i32.load offset=292
        local.tee 4
        if  ;; label = @3
          local.get 2
          i32.load offset=88
          i32.const 4
          i32.lt_s
          br_if 1 (;@2;)
          i32.const 1
          local.set 0
          local.get 4
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=84
          local.get 3
          local.get 2
          i32.load offset=288
          i32.load
          i32.const 8
          i32.add
          i32.store offset=32
          i32.const 12
          i32.add
          i32.const 37972
          local.get 3
          i32.const 32
          i32.add
          call $fn_291
          local.get 2
          i32.load offset=292
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              i32.load offset=88
              i32.const 4
              i32.lt_s
              br_if 3 (;@2;)
              local.get 2
              i32.load offset=84
              local.get 3
              local.get 2
              i32.load offset=288
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const 8
              i32.add
              i32.store offset=16
              i32.const 12
              i32.add
              i32.const 38129
              local.get 3
              i32.const 16
              i32.add
              call $fn_291
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 2
              i32.load offset=292
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.load offset=88
          i32.const 4
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=84
          local.get 3
          i32.const 28728
          i32.store
          i32.const 12
          i32.add
          i32.const 119377
          local.get 3
          call $fn_291
        end
        local.get 3
        i32.const 96
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=88
      i32.const 4
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      i32.const 16
      i32.add
      local.set 0
      local.get 2
      i32.load offset=4
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.tee 3
      local.get 1
      local.get 0
      local.get 3
      i32.load
      i32.load offset=56
      call_indirect (type 4)
      local.get 2
      i32.load offset=88
      i32.const 5
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.set 1
      local.get 2
      i32.load offset=144
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=160
          local.tee 4
          if  ;; label = @4
            local.get 2
            i32.const 144
            i32.add
            local.set 0
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.set 0
          loop  ;; label = @4
            local.get 0
            i32.load
            local.set 3
            local.get 0
            i32.load offset=16
            local.tee 4
            br_if 1 (;@3;)
            local.get 3
            local.tee 0
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        i32.const 20
        i32.add
        local.set 5
        loop  ;; label = @3
          i32.const 24
          local.set 1
          loop  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 6
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.load offset=12
            drop
            local.get 0
            local.get 1
            i32.add
            local.get 5
            call $fn_598
            local.get 5
            i32.const 120322
            call $fn_224
            local.get 1
            i32.const 24
            i32.add
            local.tee 1
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 3
            local.tee 0
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            i32.load
            local.set 3
            local.get 0
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
          end
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 2
      i32.load offset=88
      i32.const 6
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.set 1
      local.get 2
      i32.load offset=208
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=224
          local.tee 4
          if  ;; label = @4
            local.get 2
            i32.const 208
            i32.add
            local.set 0
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.set 0
          loop  ;; label = @4
            local.get 0
            i32.load
            local.set 3
            local.get 0
            i32.load offset=16
            local.tee 4
            br_if 1 (;@3;)
            local.get 3
            local.tee 0
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        i32.const 24
        i32.add
        local.set 5
        loop  ;; label = @3
          i32.const 24
          local.set 1
          loop  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 6
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.load offset=12
            drop
            local.get 0
            local.get 1
            i32.add
            local.get 5
            call $fn_598
            local.get 5
            i32.const 120322
            call $fn_224
            local.get 1
            i32.const 24
            i32.add
            local.tee 1
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 3
            local.tee 0
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            i32.load
            local.set 3
            local.get 0
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
          end
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
      local.get 2
      i32.load offset=300
      local.tee 0
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      i32.const 0
      local.set 1
      local.get 2
      i32.load offset=300
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        i32.const 8
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          i32.load offset=84
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.const 8
          i32.add
          local.get 3
          i32.load
          call $fn_212
          drop
          local.get 1
          local.get 2
          i32.load offset=300
          i32.lt_s
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.store8 offset=304
      return
    end
    unreachable)
  ;; Function 3890
  ;; Public source: GrGLSLShaderBuilder::addLayoutQualifier(char const*, GrGLSLShaderBuilder::InterfaceQualifier) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: likely
  (func $fn_3890 (type 0) (param i32)
    local.get 0
    i32.const 288
    i32.add
    i32.const 1
    call $fn_408
    local.tee 0
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 34337
    call $fn_382)
  ;; Function 3891
  ;; Public source: GrGLSLShaderBuilder::appendColorGamutXform(SkString*, char const*, GrGLSLColorSpaceXformHelper*)::$_1::operator()(char const*, GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>) const | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: exact
  (func $fn_3891 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 72
    i32.add
    i32.const 39168
    call $fn_236
    local.set 6
    local.get 5
    i64.const 0
    i64.store offset=52 align=4
    local.get 5
    i32.const 15
    i32.store8 offset=48
    local.get 5
    i32.const 48
    i32.add
    local.tee 7
    i32.const 12
    i32.or
    local.tee 8
    local.get 6
    call $fn_234
    drop
    local.get 5
    i32.const -64
    i32.sub
    local.tee 9
    i32.const 1853300
    i32.store
    local.get 5
    i32.const 68
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 6
    call $fn_209
    drop
    local.get 2
    i32.load
    local.tee 2
    local.get 4
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 3)
    local.set 4
    local.get 5
    i32.const 44
    i32.add
    local.tee 2
    i32.const 1853300
    i32.store
    local.get 5
    local.get 4
    i32.store offset=32
    local.get 2
    i32.const 97644
    local.get 5
    i32.const 32
    i32.add
    call $fn_291
    local.get 5
    local.get 4
    i32.store offset=16
    local.get 2
    i32.const 97960
    local.get 5
    i32.const 16
    i32.add
    call $fn_291
    local.get 0
    local.get 1
    i32.load offset=4
    i32.const 0
    local.get 3
    i32.const 1
    call $fn_995
    local.get 2
    i32.load
    local.set 3
    local.get 0
    i32.load
    local.set 0
    local.get 5
    i32.const 1
    i32.store offset=76
    local.get 5
    local.get 7
    i32.store offset=72
    local.get 5
    local.get 5
    i64.load offset=72 align=4
    i64.store offset=8
    local.get 1
    i32.const 15
    local.get 0
    i32.const 8
    i32.add
    local.get 5
    i32.const 8
    i32.add
    call $fn_1860
    local.get 1
    i32.load offset=88
    i32.const 7
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 1
    i32.load offset=84
    local.get 5
    local.get 3
    i32.const 8
    i32.add
    i32.store
    i32.const 28
    i32.add
    i32.const 126292
    local.get 5
    call $fn_291
    local.get 2
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    local.get 9
    call $fn_209
    drop
    local.get 8
    call $fn_209
    drop
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 3892
  ;; Public source: GrGLSLShaderBuilder::appendColorGamutXform(SkString*, char const*, GrGLSLColorSpaceXformHelper*)::$_0::operator()(char const*, GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>, skcms_TFType) const | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: close
  (func $fn_3892 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 152
    i32.add
    i32.const 26541
    call $fn_236
    local.set 7
    local.get 6
    i64.const 0
    i64.store offset=132 align=4
    local.get 6
    i32.const 13
    i32.store8 offset=128
    local.get 6
    i32.const 128
    i32.add
    i32.const 12
    i32.or
    local.get 7
    call $fn_234
    drop
    local.get 6
    i32.const 144
    i32.add
    i32.const 1853300
    i32.store
    local.get 6
    i32.const 148
    i32.add
    i32.const 1853300
    i32.store
    local.get 7
    call $fn_209
    drop
    local.get 2
    i32.load
    local.tee 2
    local.get 4
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 3)
    local.set 4
    local.get 6
    i32.const 124
    i32.add
    local.tee 2
    i32.const 1853300
    i32.store
    local.get 6
    local.get 4
    i32.store offset=112
    local.get 2
    i32.const 87189
    local.get 6
    i32.const 112
    i32.add
    call $fn_291
    local.get 6
    local.get 4
    i32.store offset=96
    local.get 2
    i32.const 87145
    local.get 6
    i32.const 96
    i32.add
    call $fn_291
    local.get 6
    local.get 4
    i32.store offset=80
    local.get 2
    i32.const 87101
    local.get 6
    i32.const 80
    i32.add
    call $fn_291
    local.get 6
    local.get 4
    i32.store offset=64
    local.get 2
    i32.const 87057
    local.get 6
    i32.const -64
    i32.sub
    call $fn_291
    local.get 6
    local.get 4
    i32.store offset=48
    local.get 2
    i32.const 86902
    local.get 6
    i32.const 48
    i32.add
    call $fn_291
    local.get 6
    local.get 4
    i32.store offset=32
    local.get 2
    i32.const 86838
    local.get 6
    i32.const 32
    i32.add
    call $fn_291
    local.get 6
    local.get 4
    i32.store offset=16
    local.get 2
    i32.const 86794
    local.get 6
    i32.const 16
    i32.add
    call $fn_291
    local.get 2
    i32.const 93677
    call $fn_224
    local.get 2
    i32.const 93665
    call $fn_224
    local.get 5
    i32.const 1
    i32.sub
    local.tee 4
    i32.const 3
    i32.le_u
    if  ;; label = @1
      local.get 2
      local.get 4
      i32.const 2
      i32.shl
      i32.const 1836924
      i32.add
      i32.load
      call $fn_224
    end
    local.get 2
    i32.const 82312
    call $fn_224
    local.get 0
    local.get 1
    i32.load offset=4
    i32.const 0
    local.get 3
    i32.const 1
    call $fn_995
    local.get 2
    i32.load
    local.set 3
    local.get 0
    i32.load
    local.set 0
    local.get 6
    i32.const 1
    i32.store offset=156
    local.get 6
    local.get 6
    i32.const 128
    i32.add
    i32.store offset=152
    local.get 6
    local.get 6
    i64.load offset=152 align=4
    i64.store offset=8
    local.get 1
    i32.const 13
    local.get 0
    i32.const 8
    i32.add
    local.get 6
    i32.const 8
    i32.add
    call $fn_1860
    local.get 1
    i32.load offset=88
    i32.const 7
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 1
    i32.load offset=84
    local.get 6
    local.get 3
    i32.const 8
    i32.add
    i32.store
    i32.const 28
    i32.add
    i32.const 126292
    local.get 6
    call $fn_291
    local.get 2
    call $fn_209
    drop
    local.get 6
    i32.const 148
    i32.add
    call $fn_209
    drop
    local.get 6
    i32.const 144
    i32.add
    call $fn_209
    drop
    local.get 6
    i32.const 128
    i32.add
    i32.const 12
    i32.or
    call $fn_209
    drop
    local.get 6
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 3893
  ;; Public source: GrGLSLShaderBuilder::appendTextureLookupAndBlend(char const*, SkBlendMode, GrResourceHandle<GrGLSLUniformHandler::SamplerHandleKind>, char const*, GrGLSLColorSpaceXformHelper*) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: close
  (func $fn_3893 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 24
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    local.get 5
    i32.const 1835948
    i32.load
    i32.store offset=16
    local.get 0
    i32.const 111384
    local.get 5
    i32.const 16
    i32.add
    call $fn_213
    local.get 0
    local.get 6
    local.get 2
    local.get 3
    call $fn_840
    local.get 6
    i32.load
    local.set 3
    local.get 5
    i32.const 28
    i32.add
    local.tee 2
    i32.const 1853300
    i32.store
    local.get 0
    local.get 2
    local.get 3
    i32.const 8
    i32.add
    local.get 4
    call $fn_1859
    block  ;; label = @1
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=88
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    i32.load offset=84
    local.get 3
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    i32.load
    i32.const 8
    i32.add
    call $fn_224
    local.get 2
    call $fn_209
    drop
    local.get 5
    local.get 1
    i32.const 110494
    local.get 1
    select
    i32.store
    local.get 0
    i32.const 109170
    local.get 5
    call $fn_213
    local.get 6
    call $fn_209
    drop
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3894
  ;; Public source: GrGLSLShaderBuilder::emitFunctionPrototype(char const*) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: exact
  (func $fn_3894 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=88
    i32.const 7
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=84
    local.get 2
    local.get 1
    i32.store
    i32.const 28
    i32.add
    i32.const 116820
    local.get 2
    call $fn_291
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3895
  ;; Public source: GrGLSLShaderBuilder::emitFunction(char const*, char const*) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: exact
  (func $fn_3895 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=88
    i32.const 7
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=84
    local.get 3
    local.get 2
    i32.store offset=4
    local.get 3
    local.get 1
    i32.store
    i32.const 28
    i32.add
    i32.const 126290
    local.get 3
    call $fn_291
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3896
  ;; Public source: GrGLSLShaderBuilder::GrGLSLShaderBuilder(GrGLSLProgramBuilder*) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: close
  (func $fn_3896 (type 3) (param i32 i32) (result i32)
    local.get 0
    i64.const 0
    i64.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i64.const 137438953472
    i64.store offset=88
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    local.get 0
    i32.const 20
    i32.add
    i32.store offset=84
    local.get 0
    i32.const 1836912
    i32.store
    local.get 0
    i32.const 96
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 100
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 104
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    local.get 0
    i32.const 108
    i32.add
    i32.store offset=116
    local.get 0
    i64.const 17179869184
    i64.store offset=120
    local.get 0
    i32.const 128
    i32.add
    i32.const 0
    i32.const 859452
    i32.load
    i32.const 24
    i32.mul
    i32.const 24
    i32.add
    local.tee 1
    i32.const 24
    call $fn_825
    drop
    local.get 0
    i32.const 192
    i32.add
    i32.const 0
    local.get 1
    i32.const 24
    call $fn_825
    drop
    local.get 0
    local.get 0
    i32.const 260
    i32.add
    i32.store offset=268
    local.get 0
    i32.const 0
    i32.store offset=256
    local.get 0
    local.get 0
    i32.const 280
    i32.add
    i32.store offset=288
    local.get 0
    i64.const 17179869184
    i64.store offset=272
    local.get 0
    i32.const 0
    i32.store offset=308
    local.get 0
    i32.const 0
    i32.store8 offset=304
    local.get 0
    i32.const 9
    i32.store offset=300
    local.get 0
    i64.const 17179869184
    i64.store offset=292 align=4
    local.get 0
    i32.const 84
    i32.add
    local.tee 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 1
    i32.const 1
    call $fn_408
    i32.const 1853300
    i32.store
    local.get 0
    i32.load offset=88
    i32.const 8
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=84
    i32.const 32
    i32.add
    i32.const 24223
    call $fn_382
    local.get 0)
  ;; Function 3897
  ;; Public source: GrGLSLProgramBuilder::~GrGLSLProgramBuilder() | src/gpu/ganesh/glsl/GrGLSLProgramBuilder.cpp | match: exact
  ;; Initial table slot: 6985
  (func $fn_3897 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1836840
    i32.store
    local.get 0
    i32.load8_u offset=764
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=756
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 748
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 744
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 740
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.load offset=716
    local.tee 2
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.load
        local.get 2
        i32.const 32
        i32.add
        call $fn_209
        drop
        local.get 2
        i32.const 28
        i32.add
        call $fn_209
        drop
        local.get 2
        i32.const 24
        i32.add
        call $fn_209
        drop
        local.get 2
        call $free
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=708
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=708
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.load offset=712
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=684
    local.tee 3
    if  ;; label = @1
      local.get 3
      local.tee 1
      local.get 0
      i32.load offset=688
      local.tee 2
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 4
          i32.sub
          local.tee 2
          i32.load
          local.set 1
          local.get 2
          i32.const 0
          i32.store
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=684
        local.set 1
      end
      local.get 0
      local.get 3
      i32.store offset=688
      local.get 0
      i32.load offset=692
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=680
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=680
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=676
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=676
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 344
    i32.add
    call $fn_1075
    drop
    local.get 0
    i32.const 8
    i32.add
    call $fn_1075
    drop
    local.get 0)
  ;; Function 3898
  ;; Public source: append_color_output(PorterDuffXferProcessor const&, GrGLSLXPFragmentBuilder*, skgpu::BlendFormula::OutputType, char const*, char const*, char const*) | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: close
  (func $fn_3898 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 112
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
                  block  ;; label = @8
                    local.get 1
                    br_table 6 (;@2;) 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 0
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  local.set 1
                  local.get 5
                  local.get 4
                  i32.store offset=36
                  local.get 5
                  local.get 2
                  i32.store offset=32
                  local.get 0
                  local.get 1
                  i32.add
                  i32.const 83820
                  local.get 5
                  i32.const 32
                  i32.add
                  call $fn_213
                  br 6 (;@1;)
                end
                local.get 0
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.set 1
                local.get 5
                local.get 4
                i32.store offset=56
                local.get 5
                local.get 3
                i32.store offset=52
                local.get 5
                local.get 2
                i32.store offset=48
                local.get 0
                local.get 1
                i32.add
                i32.const 84207
                local.get 5
                i32.const 48
                i32.add
                call $fn_213
                br 5 (;@1;)
              end
              local.get 0
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 1
              local.get 5
              local.get 4
              i32.store offset=72
              local.get 5
              local.get 3
              i32.store offset=68
              local.get 5
              local.get 2
              i32.store offset=64
              local.get 0
              local.get 1
              i32.add
              i32.const 84502
              local.get 5
              i32.const -64
              i32.sub
              call $fn_213
              br 4 (;@1;)
            end
            local.get 0
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 1
            local.get 5
            local.get 4
            i32.store offset=88
            local.get 5
            local.get 3
            i32.store offset=84
            local.get 5
            local.get 2
            i32.store offset=80
            local.get 0
            local.get 1
            i32.add
            i32.const 84586
            local.get 5
            i32.const 80
            i32.add
            call $fn_213
            br 3 (;@1;)
          end
          local.get 0
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 1
          local.get 5
          local.get 4
          i32.store offset=104
          local.get 5
          local.get 3
          i32.store offset=100
          local.get 5
          local.get 2
          i32.store offset=96
          local.get 0
          local.get 1
          i32.add
          i32.const 84518
          local.get 5
          i32.const 96
          i32.add
          call $fn_213
          br 2 (;@1;)
        end
        local.get 5
        i32.const 99
        i32.store offset=4
        local.get 5
        i32.const 43526
        i32.store
        i32.const 124765
        local.get 5
        call $fn_231
        unreachable
      end
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 1
      local.get 5
      local.get 2
      i32.store offset=16
      local.get 0
      local.get 1
      i32.add
      i32.const 100905
      local.get 5
      i32.const 16
      i32.add
      call $fn_213
    end
    local.get 5
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 3899
  ;; Public source: PorterDuffXferProcessor::onIsEqual(GrXferProcessor const&) const | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: exact
  ;; Initial table slot: 6968, 6973
  (func $fn_3899 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=16
    local.get 1
    i32.load offset=16
    i32.eq)
