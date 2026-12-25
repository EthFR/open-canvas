  ;; Function 11647
  ;; Public source: portable::lowp::scale_565(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 784
  (func $fn_11647 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    i32.add
    v128.load align=2
    local.tee 11
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x00f800f8 0x00f800f8 0x00f800f8 0x00f800f8
    v128.and
    local.get 11
    i32.const 13
    i16x8.shr_u
    v128.or
    local.tee 12
    local.get 3
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    i32.const 5
    i16x8.shr_u
    v128.const i32x4 0x003f003f 0x003f003f 0x003f003f 0x003f003f
    v128.and
    local.tee 3
    i32.const 2
    i16x8.shl
    local.get 3
    i32.const 4
    i16x8.shr_u
    v128.or
    local.tee 3
    local.get 4
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    v128.const i32x4 0x001f001f 0x001f001f 0x001f001f 0x001f001f
    v128.and
    local.tee 4
    i32.const 3
    i16x8.shl
    local.get 4
    i32.const 2
    i16x8.shr_u
    v128.or
    local.tee 4
    local.get 5
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 12
    local.get 3
    local.get 4
    i16x8.min_u
    i16x8.min_u
    local.get 12
    local.get 3
    local.get 4
    i16x8.max_u
    i16x8.max_u
    local.get 6
    local.get 10
    i16x8.lt_u
    v128.bitselect
    local.get 6
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11648
  ;; Public source: portable::lowp::scale_u8(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 783
  (func $fn_11648 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 1
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.get 1
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    i32.add
    v128.load8x8_u align=1
    local.tee 3
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 4
    local.get 3
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 5
    local.get 3
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 6
    local.get 3
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11649
  ;; Public source: portable::lowp::store_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 782
  (func $fn_11649 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 11
    local.get 10
    v128.store offset=48 align=2
    local.get 11
    local.get 9
    v128.store offset=32 align=2
    local.get 11
    local.get 8
    v128.store offset=16 align=2
    local.get 11
    local.get 7
    v128.store align=2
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11650
  ;; Initial table slot: 9008
  (func $fn_11650 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1852892
    i32.store
    local.get 0
    i32.const 24
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 20
    i32.add
    call $fn_209
    drop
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
          i32.load offset=8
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
    call $free)
  ;; Function 11651
  ;; Initial table slot: 9007
  (func $fn_11651 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1852892
    i32.store
    local.get 0
    i32.const 24
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 20
    i32.add
    call $fn_209
    drop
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
          i32.load offset=8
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
    local.get 0)
  ;; Function 11652
  ;; Public source: portable::lowp::load_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 781
  (func $fn_11652 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load align=1
    local.get 1
    v128.load offset=16 align=1
    local.get 1
    v128.load offset=32 align=1
    local.get 1
    v128.load offset=48 align=1
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11653
  ;; Initial table slot: 9014
  (func $fn_11653 (type 0) (param i32)
    local.get 0
    call $fn_6039
    call $free)
  ;; Function 11654
  ;; Initial table slot: 9010
  (func $fn_11654 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=12
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store
      end
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.const 20
        i32.add
        call $fn_550
      end
      return
    end
    unreachable)
  ;; Function 11655
  ;; Initial table slot: 9025
  (func $fn_11655 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 4
        i32.const 12
        i32.add
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 6)
        local.get 0
        i32.load
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 2
      global.set 0
      local.get 2
      i32.const 12
      i32.add
      local.get 1
      i32.const 0
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 4)
      local.get 2
      i32.load offset=12
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 8
        call $allocate_or_abort_207
        local.tee 1
        i32.const 1
        i32.store offset=4
        local.get 1
        i32.const 916528
        i32.store
      end
      local.get 4
      local.get 1
      i32.store offset=8
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      local.get 4
      i32.load offset=8
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 4
      i32.const 12
      i32.add
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 4)
      local.get 4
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11656
  ;; Initial table slot: 9019
  (func $fn_11656 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.get 1
    local.get 2
    call $fn_3535
    block  ;; label = @1
      local.get 4
      i32.load offset=12
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 3
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 4)
      local.get 4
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11657
  ;; Initial table slot: 9017
  (func $fn_11657 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=32
      i32.ge_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        local.get 1
        i32.load offset=28
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        call $fn_6041
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 1
        local.set 3
      end
      local.get 0
      local.get 3
      i32.store
      return
    end
    unreachable)
  ;; Function 11658
  ;; Initial table slot: 9018
  (func $fn_11658 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    call $fn_218
    local.tee 4
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.const 8
      i32.add
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 7
            i32.or
            local.tee 6
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 3
            local.get 6
            i32.const 2147483647
            i32.sub
            i32.store offset=12
            local.get 3
            local.get 1
            i32.store offset=4
            local.get 3
            local.get 4
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.store8 offset=15
          local.get 3
          i32.const 4
          i32.add
          local.set 1
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        local.get 4
        memory.copy
      end
      i32.const 0
      local.set 2
      local.get 1
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      i32.const 4
      i32.add
      call $fn_6041
      local.set 1
      local.get 3
      i32.load8_s offset=15
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=12
        drop
        local.get 3
        i32.load offset=4
        call $free
      end
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 1
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 11659
  ;; Public source: skia::textlayout::TypefaceFontProvider::onGetFamilyName(int, SkString*) const | modules/skparagraph/src/TypefaceFontProvider.cpp | match: exact
  ;; Initial table slot: 9016
  (func $fn_11659 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=32
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 2
    local.get 0
    i32.load offset=28
    local.get 1
    i32.const 12
    i32.mul
    i32.add
    local.tee 0
    i32.load
    local.get 0
    local.get 0
    i32.load8_s offset=11
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    select
    call $fn_925)
  ;; Function 11660
  ;; Public source: portable::lowp::store_src_a(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 780
  (func $fn_11660 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.load offset=4
    local.get 6
    v128.store align=2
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11661
  ;; Initial table slot: 9006
  (func $fn_11661 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.load offset=8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 12
        call $allocate_or_abort_207
        local.set 6
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 9
        local.get 5
        i32.store offset=12
        local.get 6
        local.get 9
        i32.const 12
        i32.add
        call $fn_3394
        local.set 5
        block  ;; label = @3
          local.get 9
          i32.load offset=12
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=4
          local.tee 13
          if  ;; label = @4
            local.get 6
            i32.load offset=12
            local.get 6
            i32.load offset=8
            local.get 13
            call_indirect (type 2)
          end
          local.get 6
          call $free
        end
        local.get 3
        local.set 6
        i32.const 0
        local.set 10
        global.get 0
        i32.const 80
        i32.sub
        local.tee 4
        global.set 0
        block  ;; label = @3
          local.get 1
          local.get 5
          local.get 4
          i32.const 72
          i32.add
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          if  ;; label = @4
            local.get 4
            i32.load offset=72
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 5
                local.get 10
                local.get 4
                i32.const 68
                i32.add
                local.get 1
                i32.load
                i32.load offset=12
                call_indirect (type 8)
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  local.get 4
                  i32.load offset=68
                  i32.const 0
                  i32.lt_s
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    local.get 4
                    i32.const 60
                    i32.add
                    local.tee 12
                    i32.const 1853300
                    i32.store
                    local.get 4
                    i32.const 328080
                    i32.store offset=56
                    local.get 1
                    local.get 5
                    local.get 10
                    local.get 3
                    local.tee 13
                    local.get 12
                    local.get 4
                    i32.const 56
                    i32.add
                    local.get 4
                    i32.const 67
                    i32.add
                    i32.const 0
                    i32.const 0
                    local.get 1
                    i32.load
                    i32.load offset=16
                    call_indirect (type 33)
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      local.get 3
                      i32.store offset=8
                      local.get 4
                      local.get 10
                      i32.store offset=4
                      local.get 4
                      local.get 6
                      i32.store
                      i32.const 118199
                      local.get 4
                      call $fn_423
                      local.get 12
                      call $fn_209
                      drop
                      br 6 (;@3;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=4
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 12
                        i32.load
                        i32.const 8
                        i32.add
                        local.set 14
                        i32.const 0
                        local.set 3
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            i32.const 76
                            i32.add
                            local.set 7
                            block  ;; label = @13
                              local.get 3
                              i32.const 2
                              i32.shl
                              local.tee 11
                              local.get 2
                              i32.load
                              i32.add
                              i32.load
                              i32.load offset=20
                              local.tee 8
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 8
                              i32.const 1853300
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 8
                              i32.const 1
                              i32.atomic.rmw.add offset=4
                              drop
                            end
                            local.get 7
                            local.get 8
                            i32.store
                            local.get 7
                            local.get 14
                            call $fn_3503
                            local.get 7
                            call $fn_209
                            drop
                            if  ;; label = @13
                              local.get 3
                              local.get 2
                              i32.load offset=4
                              i32.lt_s
                              br_if 1 (;@12;)
                              unreachable
                            end
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 2
                            i32.load offset=4
                            i32.lt_s
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        local.get 2
                        i32.load
                        local.get 11
                        i32.add
                        i32.load
                        local.tee 8
                        br_if 1 (;@9;)
                      end
                      i32.const 24
                      call $allocate_or_abort_207
                      local.get 4
                      i32.const 52
                      i32.add
                      local.set 3
                      block  ;; label = @10
                        local.get 12
                        i32.load
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const 1853300
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 3
                      local.get 7
                      i32.store
                      local.get 3
                      call $fn_3087
                      local.set 8
                      local.get 3
                      call $fn_209
                      drop
                      local.get 2
                      i32.const 1
                      call $fn_408
                      local.get 8
                      i32.store
                    end
                    local.get 5
                    local.get 5
                    i32.load
                    i32.load offset=56
                    call_indirect (type 1)
                    local.set 3
                    i32.const 76
                    call $allocate_or_abort_207
                    local.tee 7
                    i32.const 0
                    i32.store offset=40
                    local.get 7
                    local.get 13
                    i32.const 16
                    i32.shl
                    local.get 10
                    i32.add
                    i32.store offset=4
                    local.get 7
                    local.get 3
                    i32.store
                    local.get 7
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=8 align=4
                    i32.const 128
                    call $allocate_or_abort_207
                    local.get 4
                    i32.const 76
                    i32.add
                    local.set 14
                    block  ;; label = @9
                      local.get 12
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 1853300
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 14
                    local.get 3
                    i32.store
                    local.get 4
                    i32.const 56
                    i32.add
                    local.get 4
                    i32.load8_u offset=67
                    call $fn_2575
                    local.tee 3
                    i32.const 0
                    i32.store offset=40
                    local.get 3
                    i32.const 0
                    i32.store8 offset=38
                    local.get 3
                    i32.const 927952
                    i32.store
                    local.get 3
                    i64.const 0
                    i64.store offset=44 align=4
                    local.get 3
                    i32.const 0
                    i32.store offset=68
                    local.get 3
                    i64.const 0
                    i64.store offset=56 align=4
                    local.get 3
                    i32.const 0
                    i32.store8 offset=52
                    local.get 3
                    i32.const 0
                    i32.store8 offset=64
                    local.get 3
                    i32.const 72
                    i32.add
                    call $fn_2577
                    local.get 3
                    i32.const 928100
                    i32.store
                    local.get 3
                    i32.const 0
                    i32.store8 offset=112
                    block  ;; label = @9
                      local.get 14
                      i32.load
                      local.tee 11
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      i32.const 1853300
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 11
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 3
                    local.get 11
                    i32.store offset=116
                    local.get 3
                    local.get 7
                    i32.store offset=120
                    local.get 14
                    call $fn_209
                    drop
                    local.get 4
                    local.get 3
                    i32.store offset=48
                    local.get 8
                    local.get 4
                    i32.const 48
                    i32.add
                    call $fn_3086
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=48
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 12
                    call $fn_209
                    drop
                    local.get 13
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 13
                    local.get 4
                    i32.load offset=68
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 4
                local.get 10
                i32.store offset=20
                local.get 4
                local.get 6
                i32.store offset=16
                i32.const 118250
                local.get 4
                i32.const 16
                i32.add
                call $fn_423
              end
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 4
              i32.load offset=72
              i32.lt_s
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 4
          local.get 6
          i32.store offset=32
          i32.const 116374
          local.get 4
          i32.const 32
          i32.add
          call $fn_423
        end
        local.get 5
        if  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.const 80
        i32.add
        global.set 0
        local.get 6
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      br_if 0 (;@1;)
      i32.const 24
      call $allocate_or_abort_207
      local.get 9
      i32.const 8
      i32.add
      local.tee 0
      i32.const 1853300
      i32.store
      local.get 0
      call $fn_3087
      local.set 1
      local.get 0
      call $fn_209
      drop
      local.get 2
      i32.const 1
      call $fn_408
      local.get 1
      i32.store
      local.get 9
      i32.const 128
      call $allocate_or_abort_207
      call $fn_4573
      i32.store offset=4
      local.get 1
      local.get 9
      i32.const 4
      i32.add
      call $fn_3086
      local.get 9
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
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11662
  ;; Public source: std::__2::__function::__func<GrGLGpu::createRenderTargetObjects(GrGLTexture::Desc const&, int, GrGLRenderTarget::IDs*)::$_0, std::__2::allocator<GrGLGpu::createRenderTargetObjects(GrGLTexture::Desc const&, int, GrGLRenderTarget::IDs*)::$_0>, void ()>::operator()() | src/gpu/ganesh/gl/GrGLGpu.cpp | match: likely
  ;; Initial table slot: 8998
  (func $fn_11662 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.set 3
    local.get 0
    i32.load offset=4
    i32.load
    local.tee 2
    i32.load offset=12
    if  ;; label = @1
      local.get 3
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 812
      i32.add
      i32.const 1
      local.get 2
      i32.const 12
      i32.add
      local.get 1
      i32.load offset=808
      call_indirect (type 4)
      local.get 0
      i32.load offset=4
      i32.load
      local.set 2
    end
    local.get 2
    i32.load
    local.tee 1
    local.get 2
    i32.load offset=8
    i32.ne
    if  ;; label = @1
      local.get 3
      local.get 1
      call $fn_933
      local.get 0
      i32.load offset=4
      i32.load
      i32.load offset=8
      local.set 1
    end
    local.get 1
    if  ;; label = @1
      local.get 3
      local.get 1
      call $fn_933
    end)
  ;; Function 11663
  ;; Initial table slot: 8995
  (func $fn_11663 (type 2) (param i32 i32)
    local.get 1
    i32.const 1852800
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 11664
  ;; Initial table slot: 8994
  (func $fn_11664 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1852800
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 11665
  ;; Public source: GrGLGpu::getPreferredStencilFormat(GrBackendFormat const&) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: exact
  ;; Initial table slot: 8965
  (func $fn_11665 (type 4) (param i32 i32 i32)
    local.get 1
    local.get 2
    call $fn_485
    call $fn_6044
    local.tee 2
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store8 offset=96
      local.get 0
      i64.const 5
      i64.store offset=88
      local.get 0
      i32.const 0
      i32.store8 offset=80
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 1
      i32.load offset=72
      i32.load offset=84
      local.tee 1
      i32.load offset=104
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=100
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 1
      i32.const 28
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.const 879140
      i32.add
      i32.load
      i32.const 0
      call $fn_1154
      return
    end
    unreachable)
  ;; Function 11666
  ;; Initial table slot: 8963
  (func $fn_11666 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=76
    local.set 7
    local.get 0
    i32.load offset=16
    local.set 10
    global.get 0
    i32.const 176
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=148
    local.get 5
    i64.const 292057776128
    i64.store offset=140 align=4
    local.get 5
    local.get 5
    i32.store offset=136
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 9
      i32.const -2147483645
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.set 6
      local.get 9
      i32.const 2
      i32.shr_u
      local.set 12
      local.get 5
      local.set 0
      local.get 9
      i32.const 137
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i64.const 1073741823
        i64.store offset=168
        local.get 0
        i32.const 4
        i32.store offset=160
        local.get 0
        i32.const 152
        i32.add
        local.get 0
        i32.const 160
        i32.add
        local.get 12
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 0
        i32.load offset=156
        local.set 1
        local.get 0
        i32.load offset=152
        local.set 0
        block  ;; label = @3
          local.get 5
          i32.load offset=140
          i32.const 2
          i32.shl
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.load offset=136
          local.get 4
          memory.copy
        end
        local.get 5
        i32.load8_u offset=144
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 5
          i32.load offset=136
          call $free_if_nonzero_208
        end
        local.get 5
        local.get 0
        i32.store offset=136
        local.get 5
        local.get 1
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.or
        i32.store offset=144
      end
      local.get 5
      local.get 12
      i32.store offset=140
      local.get 9
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 9
        memory.copy
      end
      local.get 7
      i32.const 16
      i32.add
      local.get 5
      call $fn_3686
      local.tee 0
      if  ;; label = @2
        i32.const 1
        local.set 11
        local.get 0
        i32.load
        local.tee 4
        local.get 7
        i32.load offset=28
        local.tee 0
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=160
        local.tee 6
        local.set 1
        local.get 4
        i32.load offset=156
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 6
          i32.store offset=160
          local.get 0
          local.set 1
        end
        block  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 6
            local.get 2
            i32.store offset=156
            br 1 (;@3;)
          end
          local.get 7
          local.get 2
          i32.store offset=32
        end
        local.get 4
        local.get 1
        i32.store offset=160
        local.get 4
        i32.const 0
        i32.store offset=156
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 4
          i32.store offset=156
        end
        local.get 7
        local.get 4
        i32.store offset=28
        local.get 7
        i32.load offset=32
        br_if 1 (;@1;)
        local.get 7
        local.get 4
        i32.store offset=32
        br 1 (;@1;)
      end
      local.get 5
      i64.const 0
      i64.store offset=160
      global.get 0
      i32.const 288
      i32.sub
      local.tee 3
      global.set 0
      local.get 2
      i32.load offset=16
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 0
      local.get 3
      i32.const 188
      i32.add
      local.tee 4
      i32.const 0
      i32.const 80
      memory.fill
      local.get 3
      i32.const 1
      i32.store16 offset=284
      local.get 3
      i32.const 100
      i32.store offset=280
      local.get 3
      i64.const 0
      i64.store offset=272 align=4
      local.get 3
      i32.const 1
      i32.store8 offset=268
      local.get 4
      local.get 0
      local.get 1
      call $fn_3278
      block  ;; label = @2
        local.get 4
        call $fn_6074
        i32.const 1397445452
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 10
        i32.load offset=60
        local.tee 0
        i32.store offset=184
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.set 6
        local.get 3
        local.get 10
        i32.store offset=48
        local.get 3
        local.get 3
        i32.const 48
        i32.add
        local.tee 2
        i32.load
        i32.load offset=8
        i32.load offset=28
        local.tee 0
        if (result i32)  ;; label = @3
          local.get 0
        else
          i32.const 1835116
        end
        i32.store offset=180
        local.get 3
        i32.const 1
        i32.store8 offset=168
        local.get 3
        i32.const 0
        i32.store offset=164
        local.get 3
        i64.const 281474976710706
        i64.store offset=156 align=4
        local.get 3
        i32.const 1
        i32.store8 offset=154
        local.get 3
        i32.const 257
        i32.store16 offset=152
        local.get 3
        i64.const 0
        i64.store offset=144
        local.get 3
        v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
        v128.store offset=128
        local.get 3
        local.get 10
        i32.load offset=8
        i32.load8_u offset=103
        i32.store8 offset=130
        local.get 3
        i32.const 0
        i32.store offset=124
        local.get 3
        i32.const 0
        i32.store8 offset=120
        local.get 3
        i32.const 1
        i32.store offset=116
        local.get 3
        i64.const 0
        i64.store offset=108 align=4
        local.get 3
        local.get 3
        i32.const 128
        i32.add
        local.tee 1
        i32.store offset=104
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=80
        local.get 3
        i32.const -64
        i32.sub
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=48
        local.get 3
        i32.const 0
        i32.store offset=44
        block  ;; label = @3
          local.get 4
          local.get 2
          local.get 3
          i32.const 44
          i32.add
          local.get 3
          i32.const 104
          i32.add
          call $fn_3694
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 6
          i32.const 652
          i32.add
          local.get 6
          i32.load offset=648
          call_indirect (type 1)
          local.tee 0
          i32.store offset=40
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 24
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
          local.get 3
          local.get 4
          i32.store offset=20
          local.get 3
          local.get 3
          i32.const 40
          i32.add
          i32.store offset=16
          local.get 3
          local.get 3
          i32.const 180
          i32.add
          i32.store offset=12
          local.get 3
          local.get 1
          i32.store offset=8
          local.get 3
          local.get 3
          i32.const 184
          i32.add
          i32.store offset=4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 4
                  i32.add
                  local.tee 0
                  i32.const 0
                  local.get 3
                  i32.const 72
                  i32.add
                  i32.const 35632
                  call $fn_6065
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 1
                  local.get 2
                  i32.const 35633
                  call $fn_6065
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 1
                  local.get 3
                  i32.load offset=112
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 3
                      i32.load offset=184
                      i32.load offset=72
                      i32.load offset=4
                      local.tee 0
                      i32.const 92
                      i32.add
                      local.get 3
                      i32.load offset=40
                      local.get 1
                      local.get 3
                      i32.load offset=108
                      local.get 1
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 2
                      i32.load
                      local.get 2
                      local.get 2
                      i32.load8_s offset=11
                      i32.const 0
                      i32.lt_s
                      select
                      local.get 0
                      i32.load offset=88
                      call_indirect (type 6)
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 3
                      i32.load offset=112
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=184
                    local.tee 1
                    i32.load offset=72
                    local.tee 0
                    i32.load offset=84
                    i32.load8_u offset=169
                    i32.const 4
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=4
                    local.tee 0
                    i32.const 132
                    i32.add
                    local.get 3
                    i32.load offset=40
                    i32.const 0
                    i32.const 39387
                    local.get 0
                    i32.load offset=128
                    call_indirect (type 6)
                    local.get 3
                    i32.load offset=184
                    local.set 1
                    local.get 3
                    i32.load8_u offset=120
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 0
                    i32.const 152
                    i32.add
                    local.get 3
                    i32.load offset=40
                    i32.const 0
                    i32.const 1
                    i32.const 28740
                    local.get 0
                    i32.load offset=148
                    call_indirect (type 9)
                    local.get 3
                    i32.load offset=184
                    local.set 1
                  end
                  local.get 1
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 2152
                  i32.add
                  local.get 3
                  i32.load offset=40
                  local.get 0
                  i32.load offset=2148
                  call_indirect (type 2)
                  local.get 3
                  i32.const 0
                  i32.store
                  local.get 3
                  i32.load offset=184
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 1712
                  i32.add
                  local.get 3
                  i32.load offset=40
                  i32.const 35714
                  local.get 3
                  local.get 0
                  i32.load offset=1708
                  call_indirect (type 6)
                  local.get 3
                  i32.load
                  local.tee 6
                  br_if 1 (;@6;)
                  local.get 3
                  i32.load offset=184
                  local.tee 1
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 772
                  i32.add
                  local.get 3
                  i32.load offset=40
                  local.get 0
                  i32.load offset=768
                  call_indirect (type 2)
                  local.get 4
                  i32.load offset=12
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 1
                      i32.load offset=72
                      i32.load offset=4
                      local.tee 0
                      i32.const 852
                      i32.add
                      local.get 4
                      i32.load offset=4
                      local.get 8
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 0
                      i32.load offset=848
                      call_indirect (type 2)
                      local.get 8
                      i32.const 1
                      i32.add
                      local.tee 8
                      local.get 4
                      i32.load offset=12
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  br 2 (;@5;)
                end
                local.get 3
                i32.load offset=184
                local.tee 2
                i32.load offset=72
                i32.load offset=4
                local.tee 0
                i32.const 772
                i32.add
                local.get 3
                i32.load offset=40
                local.get 0
                i32.load offset=768
                call_indirect (type 2)
                local.get 4
                i32.load offset=12
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 852
                  i32.add
                  local.get 4
                  i32.load offset=4
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 0
                  i32.load offset=848
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 4
                  i32.load offset=12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 4
              i32.load offset=12
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                i32.const 0
                local.set 1
                local.get 3
                i32.load offset=184
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 0
                  i32.const 852
                  i32.add
                  local.get 4
                  i32.load offset=4
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 0
                  i32.load offset=848
                  call_indirect (type 2)
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 4
                  i32.load offset=12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 3
              i32.load offset=40
              i32.store offset=160
              local.get 5
              local.get 3
              i32.load offset=44
              i32.store offset=164
            end
            local.get 6
            i32.const 0
            i32.ne
            local.set 11
          end
          local.get 4
          call $fn_264
          drop
        end
        local.get 3
        i32.load offset=84
        local.tee 0
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.store offset=88
          local.get 3
          i32.load offset=92
          drop
          local.get 0
          call $free
        end
        local.get 3
        i32.load8_s offset=83
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=80
          drop
          local.get 3
          i32.load offset=72
          call $free
        end
        local.get 3
        i32.load offset=60
        local.tee 0
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.store offset=64
          local.get 3
          i32.load offset=68
          drop
          local.get 0
          call $free
        end
        local.get 3
        i32.load8_s offset=59
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=56
          drop
          local.get 3
          i32.load offset=48
          call $free
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=124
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
          local.tee 0
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 0
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 3
        i32.load offset=112
        local.tee 0
        if  ;; label = @3
          local.get 3
          i32.load offset=108
          local.tee 1
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 1
            i32.load8_s offset=11
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 1
              i32.load offset=8
              drop
              local.get 1
              i32.load
              call $free
            end
            local.get 1
            i32.const 12
            i32.add
            local.tee 1
            local.get 0
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.load8_u offset=116
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=108
        call $free_if_nonzero_208
      end
      local.get 3
      i32.load offset=208
      local.set 13
      local.get 3
      i32.const 0
      i32.store offset=208
      local.get 13
      if  ;; label = @2
        block  ;; label = @3
          local.get 13
          i32.const 4
          i32.sub
          local.tee 15
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          local.get 0
          i32.const 12
          i32.mul
          local.tee 0
          i32.add
          local.set 1
          local.get 0
          i32.const 12
          i32.sub
          local.tee 2
          i32.const 12
          i32.div_u
          local.set 0
          local.get 2
          i32.const 36
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 48
            i32.sub
            local.set 16
            local.get 1
            i32.const 36
            i32.sub
            local.set 17
            local.get 1
            i32.const 24
            i32.sub
            local.set 9
            local.get 1
            i32.const 12
            i32.sub
            local.set 10
            local.get 1
            local.get 0
            i32.const 1
            i32.add
            local.tee 12
            i32.const 1073741820
            i32.and
            local.tee 14
            i32.const -12
            i32.mul
            i32.add
            local.set 1
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 16
              local.get 8
              i32.const -12
              i32.mul
              local.tee 0
              i32.add
              local.tee 4
              local.get 0
              local.get 17
              i32.add
              local.tee 6
              local.get 0
              local.get 9
              i32.add
              local.tee 2
              local.get 0
              local.get 10
              i32.add
              local.tee 0
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i32x4.ne
              local.tee 18
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 6
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.const 0
                i32.store
              end
              local.get 8
              i32.const 4
              i32.add
              local.tee 8
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 12
            local.get 14
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 1
            i32.const 12
            i32.sub
            local.tee 1
            i32.load
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 1
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 15
        call $free
      end
      local.get 3
      i32.const 288
      i32.add
      global.set 0
      local.get 11
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store
      local.get 0
      local.get 5
      i64.load offset=160
      i64.store offset=4 align=4
      local.get 5
      local.get 0
      i32.store offset=152
      local.get 7
      i32.const 12
      i32.add
      local.get 5
      local.get 5
      i32.const 152
      i32.add
      call $fn_6059
      drop
      local.get 5
      i32.load offset=152
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=152
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 1
      call $free
    end
    local.get 5
    i32.load8_u offset=144
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 5
      i32.load offset=136
      call $free_if_nonzero_208
    end
    local.get 5
    i32.const 176
    i32.add
    global.set 0
    local.get 11)
  ;; Function 11667
  ;; Initial table slot: 8946
  (func $fn_11667 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=976)
  ;; Function 11668
  ;; Initial table slot: 8961
  (func $fn_11668 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 16
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1
    i32.store8 offset=12
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 1852528
    i32.store
    local.get 1
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 2
    i32.const 3812
    i32.add
    i32.const 37143
    i32.const 0
    local.get 2
    i32.load offset=3808
    call_indirect (type 5)
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=996
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 2
    i32.const 1252
    i32.add
    local.get 2
    i32.load offset=1248
    call_indirect (type 0)
    local.get 0
    i32.const 0
    i32.store8 offset=996
    local.get 1)
  ;; Function 11669
  ;; Initial table slot: 8959
  (func $fn_11669 (type 0) (param i32)
    local.get 0
    i32.const 980
    i32.add
    call $fn_6057)
  ;; Function 11670
  ;; Public source: portable::lowp::store_src(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 779
  (func $fn_11670 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 11
    local.get 6
    v128.store offset=48 align=2
    local.get 11
    local.get 5
    v128.store offset=32 align=2
    local.get 11
    local.get 4
    v128.store offset=16 align=2
    local.get 11
    local.get 3
    v128.store align=2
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11671
  ;; Initial table slot: 8957
  (func $fn_11671 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 1
    i32.const 1192
    i32.add
    i32.const 35007
    local.get 1
    i32.load offset=1188
    call_indirect (type 2)
    local.get 0
    i32.const 1
    i32.store8 offset=997)
  ;; Function 11672
  ;; Initial table slot: 8956
  (func $fn_11672 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=72
      local.tee 2
      i32.load offset=84
      i32.load offset=156
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=4
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=4
      local.tee 2
      i32.const 1452
      i32.add
      i32.const 1
      local.get 3
      i32.const 12
      i32.add
      local.get 2
      i32.load offset=1448
      call_indirect (type 4)
      local.get 0
      block (result i32)  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8
          i32.const 0
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=72
        local.tee 4
        i32.load offset=84
        i32.load offset=156
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store offset=8
          local.get 4
          i32.load offset=4
          local.tee 2
          i32.const 1632
          i32.add
          i32.const 36795
          local.get 3
          i32.const 8
          i32.add
          local.get 2
          i32.load offset=1628
          call_indirect (type 4)
          local.get 1
          i32.load offset=72
          local.set 4
          local.get 3
          i32.load offset=12
          local.set 2
        end
        local.get 4
        i32.load offset=4
        local.tee 4
        i32.const 72
        i32.add
        i32.const 35007
        local.get 2
        local.get 4
        i32.load offset=68
        call_indirect (type 4)
        local.get 1
        i32.const 1
        i32.store8 offset=997
        local.get 0
        local.get 3
        i32.load offset=12
        i32.store
        i32.const 1
      end
      i32.store8 offset=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11673
  ;; Initial table slot: 8953
  (func $fn_11673 (type 8) (param i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 4513
    i32.store offset=4
    local.get 0
    i32.const 43103
    i32.store
    i32.const 123331
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 11674
  ;; Initial table slot: 8951
  (func $fn_11674 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=972
    i32.const 0
    i32.store offset=8)
  ;; Function 11675
  ;; Initial table slot: 8950
  (func $fn_11675 (type 0) (param i32)
    local.get 0
    i32.load offset=976
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_3925
    end)
  ;; Function 11676
  ;; Initial table slot: 8960
  (func $fn_11676 (type 0) (param i32)
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 0
    i32.const 1212
    i32.add
    local.get 0
    i32.load offset=1208
    call_indirect (type 0))
  ;; Function 11677
  ;; Initial table slot: 8992
  (func $fn_11677 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=992
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=72
          local.tee 1
          i32.load offset=84
          i32.load8_u offset=170
          i32.const 64
          i32.and
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.tee 1
        i32.const 1212
        i32.add
        local.get 1
        i32.load offset=1208
        call_indirect (type 0)
        local.get 0
        i32.const 980
        i32.add
        i32.const 1
        call $fn_2721
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=996
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 1
        i32.const 1252
        i32.add
        local.get 1
        i32.load offset=1248
        call_indirect (type 0)
        local.get 0
        i32.const 0
        i32.store8 offset=996
      end
      local.get 0
      i32.const 980
      i32.add
      call $fn_6057
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 1
      i32.load offset=84
      i32.load8_u offset=171
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 1
        i32.const 1572
        i32.add
        local.get 1
        i32.load offset=1568
        call_indirect (type 1)
        local.tee 1
        i32.const 1285
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
        else
          local.get 0
          i32.const 1
          i32.store8 offset=64
        end
        local.get 0
        i32.load offset=72
        local.set 1
        br 0 (;@2;)
      end
      unreachable
    end
    i32.const 1)
  ;; Function 11678
  ;; Initial table slot: 8991
  (func $fn_11678 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 1
      i32.load
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=12
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      local.tee 1
      i32.load offset=84
      i32.load8_u offset=173
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=104
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 1
        i32.const 172
        i32.add
        i32.const 36009
        local.get 2
        local.get 1
        i32.load offset=168
        call_indirect (type 4)
        local.get 0
        i32.load offset=72
      else
        local.get 1
      end
      i32.load offset=4
      local.tee 1
      i32.const 172
      i32.add
      i32.const 36009
      i32.const 0
      local.get 1
      i32.load offset=168
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store offset=844
      local.get 0
      i32.load8_u offset=997
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.load8_u offset=88
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 1
          i32.load offset=84
          i32.load offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 1
          i32.const 3812
          i32.add
          i32.const 37143
          i32.const 0
          local.get 1
          i32.load offset=3808
          call_indirect (type 5)
          local.set 2
          local.get 0
          i32.load offset=72
          local.set 1
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 1
          i32.const 3852
          i32.add
          local.get 2
          i32.const 1
          i32.const 0
          i32.const 0
          local.get 1
          i32.load offset=3848
          call_indirect (type 10)
          drop
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 1
          i32.const 3892
          i32.add
          local.get 2
          local.get 1
          i32.load offset=3888
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.tee 1
        i32.const 1212
        i32.add
        local.get 1
        i32.load offset=1208
        call_indirect (type 0)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=997
    end)
  ;; Function 11679
  ;; Initial table slot: 8958
  (func $fn_11679 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load
    local.get 2
    i32.load8_u offset=4
    local.set 2
    local.get 3
    local.get 1
    i32.load offset=16
    i32.store offset=16
    local.get 3
    local.get 1
    v128.load align=8
    v128.store
    local.get 3
    local.get 1
    i32.load8_u offset=20
    i32.store8 offset=20
    local.get 3
    local.get 1
    v128.load offset=24 align=8
    v128.store offset=24 align=8
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    i32.const 0
    local.get 2
    select
    local.set 7
    i32.const 0
    local.set 2
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i32.load offset=16
    local.set 8
    local.get 3
    i32.load8_u offset=20
    local.set 9
    local.get 4
    local.get 3
    v128.load offset=24 align=8
    v128.store offset=32 align=8
    local.get 3
    v128.load align=8
    local.set 10
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 980
    i32.add
    local.tee 1
    i32.load
    local.set 5
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load offset=72
            local.tee 6
            i32.load offset=84
            i32.load offset=152
            br_table 3 (;@1;) 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          local.get 0
          i32.const 0
          i32.store offset=12
          local.get 6
          i32.load offset=4
          local.tee 2
          i32.const 1392
          i32.add
          i32.const 1
          local.get 0
          i32.const 12
          i32.add
          local.get 2
          i32.load offset=1388
          call_indirect (type 4)
          local.get 5
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 2792
          i32.add
          local.get 0
          i32.load offset=12
          i32.const 34034
          local.get 2
          i32.load offset=2788
          call_indirect (type 4)
          local.get 0
          i32.load offset=12
          local.set 2
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=4
        local.tee 2
        i32.const 3812
        i32.add
        i32.const 37143
        i32.const 0
        local.get 2
        i32.load offset=3808
        call_indirect (type 5)
        local.set 2
      end
      local.get 5
      i32.const 1
      i32.store8 offset=996
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i32.const 56
    call $allocate_or_abort_207
    local.tee 0
    local.get 9
    i32.store8 offset=28
    local.get 0
    local.get 10
    v128.store offset=8 align=8
    local.get 0
    local.get 8
    i32.store offset=24
    local.get 4
    v128.load offset=32 align=8
    local.set 10
    local.get 0
    local.get 7
    i32.store offset=52
    local.get 0
    local.get 2
    i32.store offset=48
    local.get 0
    local.get 1
    i32.const 4
    i32.add
    i32.store offset=4
    local.get 0
    local.get 10
    v128.store offset=32 align=8
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 2
    i32.store
    local.get 2
    local.get 0
    i32.store offset=4
    local.get 1
    local.get 0
    i32.store offset=4
    local.get 1
    local.get 1
    i32.load offset=12
    i32.const 1
    i32.add
    i32.store offset=12
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 3
    i32.const 24
    i32.add
    local.set 0
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 1
      if  ;; label = @2
        local.get 3
        i32.load offset=16
        local.get 3
        i32.load8_u offset=20
        local.get 0
        local.get 1
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 3
        i32.load offset=16
        local.get 0
        local.get 1
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=8
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=16
        local.get 3
        i32.load8_u offset=20
        local.get 0
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=16
      local.get 0
      call_indirect (type 0)
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 11680
  ;; Public source: portable::lowp::load_src(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 778
  (func $fn_11680 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load align=1
    local.get 1
    v128.load offset=16 align=1
    local.get 1
    v128.load offset=32 align=1
    local.get 1
    v128.load offset=48 align=1
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11681
  ;; Initial table slot: 8962
  (func $fn_11681 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=76
    local.get 0
    i32.load offset=16
    local.get 1
    local.get 2
    local.get 3
    i32.const 12
    i32.add
    call $fn_6060
    local.get 3
    i32.load offset=12
    local.set 1
    block  ;; label = @1
      local.get 3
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.const 0
    i32.ne
    local.get 1
    i32.const 0
    i32.ne
    i32.and)
  ;; Function 11682
  ;; Public source: GrGLGpu::onDeleteBackendTexture(GrBackendTexture const&) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: exact
  ;; Initial table slot: 8970
  (func $fn_11682 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=12
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 1
    i32.load8_u
    local.get 1
    i32.load offset=28
    i32.eqz
    i32.and
    local.tee 3
    if  ;; label = @1
      local.get 2
      local.get 1
      i64.load offset=44 align=4
      i64.store align=4
      local.get 2
      local.get 1
      i64.load offset=49 align=1
      i64.store offset=5 align=1
    end
    local.get 3
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 872
      i32.add
      i32.const 1
      local.get 2
      i32.const 4
      i32.add
      local.get 0
      i32.load offset=868
      call_indirect (type 4)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11683
  ;; Initial table slot: 8971
  (func $fn_11683 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=12
    local.tee 4
    if  ;; label = @1
      local.get 0
      local.get 4
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=12
    end
    local.get 2
    i32.const 0
    i32.store8 offset=92
    local.get 2
    i32.const 0
    i32.store offset=88
    local.get 1
    i32.load8_u
    local.get 1
    i32.load offset=28
    i32.eqz
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 1
      i64.load offset=44 align=4
      i64.store offset=80 align=4
      local.get 2
      local.get 1
      i64.load offset=49 align=1
      i64.store offset=85 align=1
    end
    i32.const 1
    local.set 6
    local.get 1
    i32.load8_u offset=24
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.get 1
      i32.load offset=8
      call $fn_1024
      i32.const 1
      i32.add
      local.set 6
    end
    local.get 2
    i32.load offset=88
    call $fn_1153
    local.set 8
    local.get 2
    i32.load offset=84
    local.set 7
    local.get 2
    i32.load offset=80
    local.set 4
    local.get 0
    i32.load offset=8
    i32.load offset=12
    i32.load offset=100
    local.tee 9
    i32.const 1
    i32.sub
    local.tee 5
    local.get 0
    i32.load offset=80
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 10
      i32.const 32
      i32.add
      local.get 9
      i32.const 33983
      i32.add
      local.get 10
      i32.load offset=28
      call_indirect (type 2)
      local.get 0
      local.get 5
      i32.store offset=80
    end
    block  ;; label = @1
      local.get 5
      local.get 0
      i32.load offset=824
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=820
      local.get 5
      i32.const 24
      i32.mul
      i32.add
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 4
        i32.const 3553
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 4
        i32.const 36197
        i32.ne
        if  ;; label = @3
          i32.const 1
          local.get 4
          i32.const 34037
          i32.eq
          br_if 1 (;@2;)
          drop
          local.get 2
          i32.const 191
          i32.store offset=4
          local.get 2
          i32.const 43103
          i32.store
          i32.const 124004
          local.get 2
          call $fn_231
          unreachable
        end
        i32.const 2
      end
      i32.const 3
      i32.shl
      i32.add
      local.tee 5
      i32.const 1
      i32.store8 offset=4
      local.get 5
      i32.const 0
      i32.store
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 5
      i32.const 232
      i32.add
      local.get 4
      local.get 7
      local.get 5
      i32.load offset=228
      call_indirect (type 4)
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        i32.load offset=84
        i32.load8_u offset=169
        i32.const 32
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=60
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        local.get 4
        i32.load offset=44
        i32.store offset=72
        local.get 2
        local.get 4
        i64.load offset=36 align=4
        i64.store offset=64
        local.get 4
        i32.load offset=36
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 5
          i32.const 3072
          i32.add
          local.get 2
          i32.load offset=80
          i32.const 33084
          i32.const 0
          local.get 5
          i32.load offset=3068
          call_indirect (type 6)
          local.get 2
          i32.const 0
          i32.store offset=64
        end
        local.get 6
        i32.const 1
        i32.sub
        local.tee 5
        local.get 4
        i32.load offset=40
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 7
          i32.const 3072
          i32.add
          local.get 2
          i32.load offset=80
          i32.const 33085
          local.get 5
          local.get 7
          i32.load offset=3068
          call_indirect (type 6)
          local.get 2
          local.get 5
          i32.store offset=64
        end
        local.get 4
        i32.const 0
        local.get 2
        i32.const -64
        i32.sub
        local.get 0
        i64.load offset=960
        call $fn_1259
        local.get 4
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        call $free
      end
      local.get 2
      local.get 1
      i32.load offset=4
      i32.store offset=56
      local.get 2
      local.get 1
      i32.load offset=8
      i32.store offset=60
      local.get 2
      local.get 2
      i64.load offset=56 align=4
      i64.store offset=48
      local.get 2
      local.get 3
      v128.load align=4
      v128.store offset=32 align=8
      local.get 0
      local.get 8
      local.get 2
      i32.const 48
      i32.add
      local.get 2
      i32.load offset=80
      local.get 2
      i32.const 32
      i32.add
      i32.const -1
      local.get 6
      i32.shl
      i32.const -1
      i32.xor
      call $fn_6049
      local.get 2
      i32.load offset=80
      local.set 1
      local.get 0
      i32.load offset=8
      i32.load offset=12
      i32.load offset=100
      local.tee 6
      i32.const 1
      i32.sub
      local.tee 3
      local.get 0
      i32.load offset=80
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 5
        i32.const 32
        i32.add
        local.get 6
        i32.const 33983
        i32.add
        local.get 5
        i32.load offset=28
        call_indirect (type 2)
        local.get 0
        local.get 3
        i32.store offset=80
      end
      local.get 3
      local.get 0
      i32.load offset=824
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=820
      local.get 3
      i32.const 24
      i32.mul
      i32.add
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        i32.const 3553
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 36197
        i32.ne
        if  ;; label = @3
          i32.const 1
          local.get 1
          i32.const 34037
          i32.eq
          br_if 1 (;@2;)
          drop
          local.get 2
          i32.const 191
          i32.store offset=20
          local.get 2
          i32.const 43103
          i32.store offset=16
          i32.const 124004
          local.get 2
          i32.const 16
          i32.add
          call $fn_231
          unreachable
        end
        i32.const 2
      end
      i32.const 3
      i32.shl
      i32.add
      local.tee 3
      i32.const 1
      i32.store8 offset=4
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 232
      i32.add
      local.get 1
      i32.const 0
      local.get 0
      i32.load offset=228
      call_indirect (type 4)
      local.get 2
      i32.const 96
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 11684
  ;; Initial table slot: 8968
  (func $fn_11684 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 8
    global.set 0
    local.get 1
    i32.load offset=12
    local.tee 9
    if  ;; label = @1
      local.get 1
      local.get 9
      local.get 1
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=72
        i32.load offset=84
        i32.load8_u offset=22
        i32.const 128
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i64.const 0
        i64.store offset=12 align=4
        local.get 0
        i32.const 0
        i32.store8
        local.get 0
        i32.const 0
        i32.store8 offset=216
        local.get 0
        i32.const 5
        i32.store offset=28
        local.get 0
        i32.const 0
        i32.store offset=20
        br 1 (;@1;)
      end
      local.get 3
      call $fn_485
      local.tee 11
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.const 0
        i64.store offset=12 align=4
        local.get 0
        i32.const 0
        i32.store8
        local.get 0
        i32.const 0
        i32.store8 offset=216
        local.get 0
        i32.const 5
        i32.store offset=28
        local.get 0
        i32.const 0
        i32.store offset=20
        br 1 (;@1;)
      end
      i32.const 1
      local.set 12
      local.get 5
      if  ;; label = @2
        local.get 2
        i64.load align=4
        local.tee 13
        i32.wrap_i64
        local.get 13
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        call $fn_1024
        i32.const 1
        i32.add
        local.set 12
      end
      local.get 8
      i32.const 80
      i32.add
      local.tee 9
      i32.const 0
      i32.store8 offset=28
      local.get 9
      i32.const 1065353216
      i32.store offset=24
      local.get 9
      i64.const 4934256345034129408
      i64.store offset=16 align=4
      local.get 9
      v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
      v128.store align=4
      i32.const 3553
      local.set 10
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=92
                    br_table 0 (;@8;) 2 (;@6;) 1 (;@7;) 0 (;@8;) 3 (;@5;)
                  end
                  local.get 0
                  i64.const 0
                  i64.store offset=12 align=4
                  local.get 0
                  i32.const 0
                  i32.store8
                  local.get 0
                  i32.const 0
                  i32.store8 offset=216
                  local.get 0
                  i32.const 5
                  i32.store offset=28
                  local.get 0
                  i32.const 0
                  i32.store offset=20
                  br 6 (;@1;)
                end
                local.get 5
                br_if 2 (;@4;)
                local.get 1
                i32.load offset=72
                i32.load offset=84
                i32.load offset=168
                i32.const 4096
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                i32.const 34037
                local.set 10
              end
              local.get 8
              local.get 10
              i32.store offset=112
            end
            i32.const 1
            local.set 3
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=84
              i32.load8_u offset=168
              i32.const 64
              i32.and
              i32.const 6
              i32.shr_u
              local.set 3
            end
            local.get 8
            local.get 3
            i32.store8 offset=124
            local.get 11
            i32.const 28
            i32.ge_u
            br_if 1 (;@3;)
            local.get 8
            local.get 11
            i32.const 2
            i32.shl
            i32.const 879028
            i32.add
            i32.load
            i32.store offset=120
            local.get 8
            local.get 2
            i64.load align=4
            local.tee 13
            i64.store offset=72
            local.get 8
            local.get 7
            i64.load align=4
            local.tee 14
            i64.store offset=64
            local.get 8
            local.get 13
            i64.store offset=32
            local.get 8
            local.get 14
            i64.store offset=24
            local.get 8
            local.get 1
            local.get 8
            i32.const 32
            i32.add
            local.get 11
            local.get 10
            local.get 4
            local.get 9
            local.get 12
            local.get 3
            local.get 8
            i32.const 24
            i32.add
            call $fn_3679
            local.tee 2
            i32.store offset=116
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 0
              i64.const 0
              i64.store offset=12 align=4
              local.get 0
              i32.const 0
              i32.store8
              local.get 0
              i32.const 0
              i32.store8 offset=216
              local.get 0
              i32.const 5
              i32.store offset=28
              local.get 0
              i32.const 0
              i32.store offset=20
              br 4 (;@1;)
            end
            local.get 1
            i32.load offset=8
            i32.load offset=12
            i32.load offset=100
            local.tee 3
            i32.const 1
            i32.sub
            local.tee 2
            local.get 1
            i32.load offset=80
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 32
              i32.add
              local.get 3
              i32.const 33983
              i32.add
              local.get 4
              i32.load offset=28
              call_indirect (type 2)
              local.get 1
              local.get 2
              i32.store offset=80
            end
            local.get 2
            local.get 1
            i32.load offset=824
            i32.ge_u
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=820
            local.get 2
            i32.const 24
            i32.mul
            i32.add
            local.get 10
            i32.const 3553
            i32.ne
            if (result i32)  ;; label = @5
              local.get 10
              i32.const 34037
              i32.ne
              br_if 3 (;@2;)
              i32.const 1
            else
              i32.const 0
            end
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.const 1
            i32.store8 offset=4
            local.get 2
            i32.const 0
            i32.store
            local.get 1
            i32.load offset=72
            i32.load offset=4
            local.tee 2
            i32.const 232
            i32.add
            local.get 10
            i32.const 0
            local.get 2
            i32.load offset=228
            call_indirect (type 4)
            i32.const 56
            call $allocate_or_abort_207
            local.tee 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            local.get 2
            i64.const 0
            i64.store offset=48
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=32 align=8
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=8
            local.get 2
            i32.const 1
            i32.store
            local.get 2
            i32.const 0
            i32.store8 offset=32
            local.get 2
            i32.const 1065353216
            i32.store offset=28
            local.get 2
            i64.const 4934256345034129408
            i64.store offset=20 align=4
            local.get 2
            v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
            v128.store offset=4 align=4
            local.get 2
            i32.const 1
            i32.store8 offset=44
            local.get 2
            i64.const 4294967296000
            i64.store offset=36 align=4
            local.get 2
            i64.const 0
            i64.store offset=48
            local.get 8
            i32.const 52
            i32.add
            local.tee 3
            i32.const 1
            i32.store8 offset=8
            local.get 3
            i64.const 4294967296000
            i64.store align=4
            local.get 2
            local.get 9
            local.get 3
            local.get 1
            i64.load offset=960
            call $fn_1259
            local.get 8
            local.get 2
            i32.store offset=48
            local.get 8
            local.get 14
            i64.store offset=40
            local.get 8
            local.get 14
            i64.store offset=16
            local.get 0
            local.get 13
            i32.wrap_i64
            local.get 13
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.get 5
            local.get 8
            i32.const 112
            i32.add
            local.get 8
            i32.const 48
            i32.add
            local.get 8
            i32.const 16
            i32.add
            call $fn_3696
            local.get 8
            i32.load offset=48
            local.tee 0
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 0
            call $free
            br 3 (;@1;)
          end
          local.get 0
          i64.const 0
          i64.store offset=12 align=4
          local.get 0
          i32.const 0
          i32.store8
          local.get 0
          i32.const 0
          i32.store8 offset=216
          local.get 0
          i32.const 5
          i32.store offset=28
          local.get 0
          i32.const 0
          i32.store offset=20
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 8
      i32.const 191
      i32.store offset=4
      local.get 8
      i32.const 43103
      i32.store
      i32.const 124004
      local.get 8
      call $fn_231
      unreachable
    end
    local.get 8
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 11685
  ;; Initial table slot: 8967
  (func $fn_11685 (type 4) (param i32 i32 i32)
    (local i32 i32)
    i32.const 272
    local.set 3
    i32.const 268
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load8_u offset=148
        i32.const 4
        i32.and
        br_if 1 (;@1;)
        i32.const 3152
        local.set 3
        i32.const 3148
        local.set 4
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      local.get 3
      i32.add
      local.get 0
      local.get 4
      i32.add
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 11686
  ;; Initial table slot: 8954
  (func $fn_11686 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 1
    i32.const 3812
    i32.add
    i32.const 37143
    i32.const 0
    local.get 1
    i32.load offset=3808
    call_indirect (type 5)
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=996)
  ;; Function 11687
  ;; Public source: GrGLGpu::makeSemaphore(bool) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: exact
  ;; Initial table slot: 8952
  (func $fn_11687 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 16
    call $allocate_or_abort_207
    local.tee 2
    local.get 1
    i32.store8 offset=12
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 1852528
    i32.store
    local.get 2)
  ;; Function 11688
  ;; Initial table slot: 8955
  (func $fn_11688 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 0
    i32.const 3872
    i32.add
    local.get 1
    i32.load offset=8
    i32.const 0
    i32.const -1
    i32.const -1
    local.get 0
    i32.load offset=3868
    call_indirect (type 9))
  ;; Function 11689
  ;; Initial table slot: 8988
  (func $fn_11689 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 1
      call $fn_568
      i32.const 3553
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=72
              i32.load offset=84
              local.tee 4
              i32.load8_u offset=171
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 4
                local.get 1
                i32.load offset=24
                call $fn_2724
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
              end
              local.get 1
              call $fn_568
              local.set 4
              local.get 1
              i32.load offset=20
              local.set 2
              local.get 0
              i32.load offset=8
              i32.load offset=12
              i32.load offset=100
              local.tee 7
              i32.const 1
              i32.sub
              local.tee 6
              local.get 0
              i32.load offset=80
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.load offset=72
                i32.load offset=4
                local.tee 3
                i32.const 32
                i32.add
                local.get 7
                i32.const 33983
                i32.add
                local.get 3
                i32.load offset=28
                call_indirect (type 2)
                local.get 0
                local.get 6
                i32.store offset=80
              end
              local.get 6
              local.get 0
              i32.load offset=824
              i32.ge_u
              br_if 1 (;@4;)
              i32.const 1
              local.set 7
              local.get 0
              i32.load offset=820
              local.get 6
              i32.const 24
              i32.mul
              i32.add
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 4
                i32.const 3553
                i32.eq
                br_if 0 (;@6;)
                drop
                local.get 4
                i32.const 36197
                i32.ne
                if  ;; label = @7
                  i32.const 1
                  local.get 4
                  i32.const 34037
                  i32.eq
                  br_if 1 (;@6;)
                  drop
                  local.get 8
                  i32.const 191
                  i32.store offset=4
                  local.get 8
                  i32.const 43103
                  i32.store
                  i32.const 124004
                  local.get 8
                  call $fn_231
                  unreachable
                end
                i32.const 2
              end
              i32.const 3
              i32.shl
              i32.add
              local.tee 6
              i32.const 1
              i32.store8 offset=4
              local.get 6
              i32.const 0
              i32.store
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 6
              i32.const 232
              i32.add
              local.get 4
              local.get 2
              local.get 6
              i32.load offset=228
              call_indirect (type 4)
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 1432
              i32.add
              local.get 1
              call $fn_568
              local.get 0
              i32.load offset=1428
              call_indirect (type 2)
              br 4 (;@1;)
            end
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 4
            i32.load offset=140
            local.get 4
            i32.load offset=144
            call $fn_1024
            local.set 16
            local.get 0
            i32.load offset=96
            local.tee 7
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 1412
              i32.add
              i32.const 1
              local.get 0
              i32.const 96
              i32.add
              local.get 4
              i32.load offset=1408
              call_indirect (type 4)
              local.get 0
              i32.load offset=96
              local.set 7
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=104
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 7
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 6
              i32.const 172
              i32.add
              i32.const 36160
              local.get 4
              local.get 6
              i32.load offset=168
              call_indirect (type 4)
            end
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 4
            i32.const 172
            i32.add
            i32.const 36160
            local.get 7
            local.get 4
            i32.load offset=168
            call_indirect (type 4)
            local.get 0
            local.get 7
            i32.store offset=844
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=997
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=8
              i32.load8_u offset=88
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=72
                  local.tee 7
                  i32.load offset=84
                  i32.load offset=152
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 7
                  i32.load offset=4
                  local.tee 4
                  i32.const 3812
                  i32.add
                  i32.const 37143
                  i32.const 0
                  local.get 4
                  i32.load offset=3808
                  call_indirect (type 5)
                  local.set 4
                  local.get 0
                  i32.load offset=72
                  local.set 7
                  local.get 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.load offset=4
                  local.tee 7
                  i32.const 3852
                  i32.add
                  local.get 4
                  i32.const 1
                  i32.const 0
                  i32.const 0
                  local.get 7
                  i32.load offset=3848
                  call_indirect (type 10)
                  drop
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 7
                  i32.const 3892
                  i32.add
                  local.get 4
                  local.get 7
                  i32.load offset=3888
                  call_indirect (type 2)
                  br 1 (;@6;)
                end
                local.get 7
                i32.load offset=4
                local.tee 4
                i32.const 1212
                i32.add
                local.get 4
                i32.load offset=1208
                call_indirect (type 0)
              end
              local.get 0
              i32.const 0
              i32.store8 offset=997
            end
            local.get 0
            i32.const 0
            i32.store offset=808
            local.get 0
            i32.load offset=80
            if  ;; label = @5
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 32
              i32.add
              i32.const 33984
              local.get 4
              i32.load offset=28
              call_indirect (type 2)
              local.get 0
              i32.const 0
              i32.store offset=80
            end
            local.get 8
            i32.const 1
            i32.store offset=76
            local.get 8
            i64.const 1
            i64.store offset=68 align=4
            local.get 8
            i32.const 0
            i32.store16 offset=64
            local.get 8
            local.get 8
            v128.load offset=64 align=4
            v128.store offset=16 align=8
            local.get 0
            i32.const 0
            local.get 8
            i32.const 16
            i32.add
            local.get 1
            call $fn_2158
            block  ;; label = @5
              local.get 0
              i32.load offset=948
              br_if 0 (;@5;)
              local.get 8
              i32.const 40
              i32.add
              local.get 0
              i32.const 32
              i32.const 0
              i32.const 1
              call $fn_3683
              local.get 8
              i32.load offset=40
              local.set 11
              local.get 8
              i32.const 0
              i32.store offset=40
              local.get 0
              i32.load offset=948
              local.set 4
              local.get 0
              local.get 11
              i32.store offset=948
              local.get 4
              if  ;; label = @6
                local.get 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  call $fn_241
                end
                block  ;; label = @7
                  local.get 8
                  i32.load offset=40
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  call $fn_241
                end
                local.get 0
                i32.load offset=948
                local.set 11
              end
              local.get 11
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 7
                local.get 0
                i32.const 0
                i32.store offset=948
                br 5 (;@1;)
              end
              i32.const 0
              local.set 7
              local.get 11
              i32.const 878784
              i32.const 32
              call $fn_1076
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=948
              local.set 1
              local.get 0
              i32.const 0
              i32.store offset=948
              local.get 1
              i32.eqz
              br_if 4 (;@1;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 4 (;@1;)
              local.get 1
              call $fn_241
              br 4 (;@1;)
            end
            local.get 0
            i32.const 184
            i32.add
            block  ;; label = @5
              local.get 0
              i32.load offset=72
              local.tee 7
              i32.load offset=84
              i32.load8_u offset=168
              i32.const 8
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=188
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.load offset=184
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 7
              i32.load offset=4
              local.tee 7
              i32.const 252
              i32.add
              i32.const 0
              local.get 7
              i32.load offset=248
              call_indirect (type 2)
              local.get 0
              i32.const 0
              i32.store offset=184
              local.get 0
              i32.const 1
              i32.store8 offset=188
            end
            local.get 0
            i32.const 0
            call $fn_3675
            local.tee 4
            local.get 0
            i32.const 1
            i32.const 0
            call $fn_3685
            local.get 4
            local.get 0
            i32.const 0
            local.get 0
            i32.load offset=948
            local.tee 4
            i32.const 140
            i32.add
            i32.const 0
            local.get 4
            select
            i32.const 1
            i32.const 14
            i32.const 8
            i32.const 0
            i32.const 0
            call $fn_1150
            local.get 8
            i64.const 0
            i64.store offset=56
            local.get 8
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=40 align=8
            local.get 8
            i64.const 0
            i64.store offset=52 align=4
            local.get 8
            i64.const 0
            i64.store offset=44 align=4
            local.get 8
            i32.const 1
            i32.store8 offset=41
            local.get 8
            i32.const 1
            i32.store8 offset=60
            local.get 8
            i32.const 12816
            i32.store16 offset=38
            local.get 0
            local.get 8
            i32.const 40
            i32.add
            local.get 8
            i32.const 38
            i32.add
            call $fn_2718
            local.get 0
            i32.load offset=112
            if  ;; label = @5
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 932
              i32.add
              i32.const 3089
              local.get 4
              i32.load offset=928
              call_indirect (type 2)
              local.get 0
              i32.const 0
              i32.store offset=112
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              i32.load offset=56
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 0
                i32.load offset=132
                i32.const -1
                i32.eq
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=144
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=148
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 4072
              i32.add
              i32.const 36625
              i32.const 0
              i32.const 0
              local.get 4
              i32.load offset=4068
              call_indirect (type 6)
              local.get 0
              i32.const 0
              i32.store8 offset=144
              local.get 0
              i32.const 0
              i32.store offset=132
              block  ;; label = @6
                local.get 0
                i32.load offset=148
                i32.const 2
                i32.lt_s
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=152
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load
                i32.const 1
                i32.sub
                local.tee 7
                i32.store
                local.get 7
                br_if 0 (;@6;)
                local.get 4
                call $free
              end
              local.get 0
              i32.const 0
              i32.store offset=148
            end
            local.get 0
            i32.load offset=800
            if  ;; label = @5
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 932
              i32.add
              i32.const 2960
              local.get 4
              i32.load offset=928
              call_indirect (type 2)
              local.get 0
              i32.const 0
              i32.store offset=800
              local.get 0
              local.get 0
              i32.load offset=772
              i32.const 32
              i32.or
              i32.store offset=772
            end
            i32.const 0
            local.set 4
            local.get 16
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 0
              i32.const 168
              i32.add
              local.set 21
              local.get 0
              i32.const 900
              i32.add
              local.set 22
              local.get 1
              local.get 1
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 4
              i32.load offset=140
              local.set 11
              local.get 4
              i32.load offset=144
              local.set 15
              i32.const 1
              local.set 7
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 22
                i32.const 2
                local.get 15
                local.get 15
                i32.const 2
                i32.le_s
                select
                i32.const 1
                i32.and
                local.get 11
                i32.const 1
                i32.shl
                i32.const 2
                i32.and
                i32.const 0
                local.get 11
                i32.const 1
                i32.gt_s
                select
                i32.or
                local.tee 6
                i32.const 12
                i32.mul
                i32.add
                local.tee 17
                i32.load
                local.tee 2
                i32.eqz
                if  ;; label = @7
                  block (result i32)  ;; label = @8
                    global.get 0
                    i32.const 480
                    i32.sub
                    local.tee 2
                    global.set 0
                    local.get 0
                    i32.load offset=8
                    i32.load offset=12
                    local.set 13
                    local.get 0
                    local.get 6
                    i32.const 12
                    i32.mul
                    i32.add
                    local.tee 10
                    local.get 0
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 3
                    i32.const 652
                    i32.add
                    local.get 3
                    i32.load offset=648
                    call_indirect (type 1)
                    local.tee 3
                    i32.store offset=900
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 6
                          br 1 (;@10;)
                        end
                        local.get 6
                        i32.const 2
                        i32.and
                        local.tee 12
                        i32.const 1
                        i32.shr_u
                        local.set 9
                        local.get 6
                        i32.const 1
                        i32.and
                        local.tee 14
                        i32.const 1
                        i32.add
                        local.get 2
                        i32.const 312
                        i32.add
                        local.tee 3
                        i32.const 25950
                        call $fn_236
                        local.set 5
                        local.get 2
                        i64.const 2
                        i64.store offset=460 align=4
                        local.get 2
                        i32.const 21
                        i32.store8 offset=456
                        local.get 2
                        i32.const 468
                        i32.add
                        local.get 5
                        call $fn_234
                        local.set 24
                        local.get 2
                        i32.const 472
                        i32.add
                        local.tee 25
                        i32.const 1853300
                        i32.store
                        local.get 2
                        i32.const 476
                        i32.add
                        local.tee 26
                        i32.const 1853300
                        i32.store
                        local.get 5
                        call $fn_209
                        drop
                        local.get 3
                        i32.const 50014
                        call $fn_236
                        local.set 5
                        local.get 2
                        i64.const 4
                        i64.store offset=436 align=4
                        local.get 2
                        i32.const 23
                        i32.store8 offset=432
                        local.get 2
                        i32.const 444
                        i32.add
                        local.get 5
                        call $fn_234
                        local.set 27
                        local.get 2
                        i32.const 448
                        i32.add
                        local.tee 28
                        i32.const 1853300
                        i32.store
                        local.get 2
                        i32.const 452
                        i32.add
                        local.tee 29
                        i32.const 1853300
                        i32.store
                        local.get 5
                        call $fn_209
                        drop
                        local.get 3
                        i32.const 59240
                        call $fn_236
                        local.set 5
                        local.get 2
                        i64.const 0
                        i64.store offset=412 align=4
                        local.get 2
                        i32.const 35
                        i32.store8 offset=408
                        local.get 2
                        i32.const 420
                        i32.add
                        local.get 5
                        call $fn_234
                        local.set 30
                        local.get 2
                        i32.const 424
                        i32.add
                        local.tee 31
                        i32.const 1853300
                        i32.store
                        local.get 2
                        i32.const 428
                        i32.add
                        local.tee 32
                        i32.const 1853300
                        i32.store
                        local.get 5
                        call $fn_209
                        drop
                        local.get 3
                        i32.const 106525
                        call $fn_236
                        local.set 5
                        local.get 2
                        i64.const 1
                        i64.store offset=212 align=4
                        local.get 2
                        i32.const 21
                        i32.store8 offset=208
                        local.get 2
                        i32.const 220
                        i32.add
                        local.tee 18
                        local.get 5
                        call $fn_234
                        drop
                        local.get 2
                        i32.const 224
                        i32.add
                        local.tee 19
                        i32.const 1853300
                        i32.store
                        local.get 2
                        i32.const 228
                        i32.add
                        local.tee 20
                        i32.const 1853300
                        i32.store
                        local.get 5
                        call $fn_209
                        drop
                        local.get 3
                        i32.const 106336
                        call $fn_236
                        local.set 5
                        local.get 2
                        i64.const 1
                        i64.store offset=236 align=4
                        local.get 2
                        i32.const 21
                        i32.store8 offset=232
                        local.get 2
                        i32.const 244
                        i32.add
                        local.tee 33
                        local.get 5
                        call $fn_234
                        drop
                        local.get 2
                        i32.const 248
                        i32.add
                        local.tee 34
                        i32.const 1853300
                        i32.store
                        local.get 2
                        i32.const 252
                        i32.add
                        local.tee 35
                        i32.const 1853300
                        i32.store
                        local.get 5
                        call $fn_209
                        drop
                        local.get 3
                        i32.const 106164
                        call $fn_236
                        local.set 5
                        local.get 2
                        i64.const 1
                        i64.store offset=260 align=4
                        local.get 2
                        i32.const 21
                        i32.store8 offset=256
                        local.get 2
                        i32.const 268
                        i32.add
                        local.tee 36
                        local.get 5
                        call $fn_234
                        drop
                        local.get 2
                        i32.const 272
                        i32.add
                        local.tee 37
                        i32.const 1853300
                        i32.store
                        local.get 2
                        i32.const 276
                        i32.add
                        local.tee 38
                        i32.const 1853300
                        i32.store
                        local.get 5
                        call $fn_209
                        drop
                        local.get 3
                        i32.const 105894
                        call $fn_236
                        local.set 5
                        local.get 2
                        i64.const 1
                        i64.store offset=284 align=4
                        local.get 2
                        i32.const 21
                        i32.store8 offset=280
                        local.get 2
                        i32.const 292
                        i32.add
                        local.tee 39
                        local.get 5
                        call $fn_234
                        drop
                        local.get 2
                        i32.const 296
                        i32.add
                        local.tee 40
                        i32.const 1853300
                        i32.store
                        local.get 2
                        i32.const 300
                        i32.add
                        local.tee 41
                        i32.const 1853300
                        i32.store
                        local.get 5
                        call $fn_209
                        drop
                        local.get 3
                        local.get 2
                        i32.const 208
                        i32.add
                        local.tee 5
                        i64.load align=4
                        i64.store align=4
                        local.get 3
                        local.get 5
                        i32.load offset=8
                        i32.store offset=8
                        local.get 3
                        i32.const 12
                        i32.add
                        local.get 5
                        i32.const 12
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        i32.const 16
                        i32.add
                        local.get 5
                        i32.const 16
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        i32.const 20
                        i32.add
                        local.get 5
                        i32.const 20
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        local.get 5
                        i32.load offset=32
                        i32.store offset=32
                        local.get 3
                        local.get 5
                        i64.load offset=24 align=4
                        i64.store offset=24 align=4
                        local.get 3
                        i32.const 36
                        i32.add
                        local.get 5
                        i32.const 36
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        i32.const 40
                        i32.add
                        local.get 5
                        i32.const 40
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        i32.const 44
                        i32.add
                        local.get 5
                        i32.const 44
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        local.get 5
                        i32.load offset=56
                        i32.store offset=56
                        local.get 3
                        local.get 5
                        i64.load offset=48 align=4
                        i64.store offset=48 align=4
                        local.get 3
                        i32.const 60
                        i32.add
                        local.get 5
                        i32.const 60
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        i32.const -64
                        i32.sub
                        local.get 5
                        i32.const -64
                        i32.sub
                        call $fn_234
                        drop
                        local.get 3
                        i32.const 68
                        i32.add
                        local.get 5
                        i32.const 68
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        local.get 5
                        i32.load offset=80
                        i32.store offset=80
                        local.get 3
                        local.get 5
                        i64.load offset=72 align=4
                        i64.store offset=72 align=4
                        local.get 3
                        i32.const 84
                        i32.add
                        local.get 5
                        i32.const 84
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        i32.const 88
                        i32.add
                        local.get 5
                        i32.const 88
                        i32.add
                        call $fn_234
                        drop
                        local.get 3
                        i32.const 92
                        i32.add
                        local.get 5
                        i32.const 92
                        i32.add
                        call $fn_234
                        drop
                        local.get 41
                        call $fn_209
                        drop
                        local.get 40
                        call $fn_209
                        drop
                        local.get 39
                        call $fn_209
                        drop
                        local.get 38
                        call $fn_209
                        drop
                        local.get 37
                        call $fn_209
                        drop
                        local.get 36
                        call $fn_209
                        drop
                        local.get 35
                        call $fn_209
                        drop
                        local.get 34
                        call $fn_209
                        drop
                        local.get 33
                        call $fn_209
                        drop
                        local.get 20
                        call $fn_209
                        drop
                        local.get 19
                        call $fn_209
                        drop
                        local.get 18
                        call $fn_209
                        drop
                        local.get 5
                        i32.const 39322
                        call $fn_236
                        local.set 3
                        local.get 2
                        i64.const 1
                        i64.store offset=188 align=4
                        local.get 2
                        i32.const 23
                        i32.store8 offset=184
                        local.get 2
                        i32.const 196
                        i32.add
                        local.get 3
                        call $fn_234
                        local.set 18
                        local.get 2
                        i32.const 200
                        i32.add
                        local.tee 19
                        i32.const 1853300
                        i32.store
                        local.get 2
                        i32.const 204
                        i32.add
                        local.tee 20
                        i32.const 1853300
                        i32.store
                        local.get 3
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 180
                        i32.add
                        local.tee 5
                        i32.const 1853300
                        i32.store
                        block  ;; label = @11
                          local.get 13
                          i32.load8_u offset=18
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 13
                          i32.load offset=88
                          local.tee 3
                          if  ;; label = @12
                            local.get 2
                            local.get 3
                            i32.store offset=80
                            local.get 5
                            i32.const 118050
                            local.get 2
                            i32.const 80
                            i32.add
                            call $fn_291
                          end
                          local.get 2
                          i32.const 332
                          i32.add
                          local.set 3
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=332
                            i32.load
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 58495
                              call $fn_382
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.const 58495
                            i32.store offset=64
                            local.get 3
                            i32.const 38166
                            local.get 2
                            i32.const -64
                            i32.sub
                            call $fn_291
                          end
                          local.get 2
                          i32.const 356
                          i32.add
                          local.set 3
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=356
                            i32.load
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 58495
                              call $fn_382
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.const 58495
                            i32.store offset=48
                            local.get 3
                            i32.const 38166
                            local.get 2
                            i32.const 48
                            i32.add
                            call $fn_291
                          end
                          local.get 2
                          i32.const 380
                          i32.add
                          local.set 3
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=380
                            i32.load
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 58495
                              call $fn_382
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.const 58495
                            i32.store offset=32
                            local.get 3
                            i32.const 38166
                            local.get 2
                            i32.const 32
                            i32.add
                            call $fn_291
                          end
                          local.get 2
                          i32.const 404
                          i32.add
                          local.set 3
                          local.get 2
                          i32.load offset=404
                          i32.load
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            i32.const 58495
                            call $fn_382
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 58495
                          i32.store offset=16
                          local.get 3
                          i32.const 38166
                          local.get 2
                          i32.const 16
                          i32.add
                          call $fn_291
                        end
                        local.get 9
                        i32.shl
                        local.set 9
                        local.get 2
                        i32.const 456
                        i32.add
                        local.get 5
                        call $fn_598
                        local.get 5
                        i32.const 104767
                        call $fn_224
                        local.get 2
                        i32.const 432
                        i32.add
                        local.get 5
                        call $fn_598
                        local.get 5
                        i32.const 104767
                        call $fn_224
                        i32.const 0
                        local.set 3
                        loop  ;; label = @11
                          local.get 2
                          i32.const 312
                          i32.add
                          local.get 3
                          i32.const 24
                          i32.mul
                          i32.add
                          local.get 5
                          call $fn_598
                          local.get 5
                          i32.const 104767
                          call $fn_224
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 3
                          local.get 9
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 5
                        i32.const 100132
                        call $fn_224
                        local.get 5
                        i32.const 80468
                        i32.const 101694
                        i32.const 91660
                        i32.const 81313
                        local.get 14
                        select
                        local.get 12
                        select
                        local.get 6
                        i32.const 3
                        i32.and
                        local.tee 6
                        i32.const 3
                        i32.eq
                        select
                        call $fn_224
                        local.get 5
                        i32.const 23794
                        call $fn_224
                        local.get 2
                        i32.const 176
                        i32.add
                        local.tee 12
                        i32.const 1853300
                        i32.store
                        block  ;; label = @11
                          local.get 13
                          i32.load8_u offset=18
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 13
                          i32.load offset=88
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 3
                          i32.store
                          local.get 12
                          i32.const 118050
                          local.get 2
                          call $fn_291
                        end
                        i32.const 0
                        local.set 3
                        loop  ;; label = @11
                          local.get 2
                          i32.const 312
                          i32.add
                          local.get 3
                          i32.const 24
                          i32.mul
                          i32.add
                          local.tee 14
                          i32.const 2
                          i32.store offset=4
                          local.get 14
                          local.get 12
                          call $fn_598
                          local.get 12
                          i32.const 104767
                          call $fn_224
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 3
                          local.get 9
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 2
                        i32.const 408
                        i32.add
                        local.get 12
                        call $fn_598
                        local.get 12
                        i32.const 104767
                        call $fn_224
                        local.get 12
                        i32.const 24223
                        call $fn_224
                        local.get 12
                        i32.const 89019
                        i32.const 89371
                        i32.const 100257
                        local.get 6
                        select
                        local.get 6
                        i32.const 3
                        i32.eq
                        select
                        call $fn_224
                        local.get 12
                        i32.const 23794
                        call $fn_224
                        local.get 5
                        i32.load
                        local.tee 9
                        i32.load
                        local.tee 3
                        i32.const 2147483639
                        i32.gt_u
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.const 11
                            i32.ge_u
                            if  ;; label = @13
                              local.get 3
                              i32.const 7
                              i32.or
                              local.tee 14
                              i32.const 1
                              i32.add
                              call $allocate_or_abort_207
                              local.set 6
                              local.get 2
                              local.get 14
                              i32.const 2147483647
                              i32.sub
                              i32.store offset=172
                              local.get 2
                              local.get 6
                              i32.store offset=164
                              local.get 2
                              local.get 3
                              i32.store offset=168
                              br 1 (;@12;)
                            end
                            local.get 2
                            local.get 3
                            i32.store8 offset=175
                            local.get 2
                            i32.const 164
                            i32.add
                            local.set 6
                            local.get 3
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 9
                          i32.const 8
                          i32.add
                          local.get 3
                          memory.copy
                        end
                        local.get 3
                        local.get 6
                        i32.add
                        i32.const 0
                        i32.store8
                        local.get 12
                        i32.load
                        local.tee 6
                        i32.load
                        local.tee 3
                        i32.const 2147483640
                        i32.ge_u
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.const 11
                            i32.ge_u
                            if  ;; label = @13
                              local.get 3
                              i32.const 7
                              i32.or
                              local.tee 14
                              i32.const 1
                              i32.add
                              call $allocate_or_abort_207
                              local.set 9
                              local.get 2
                              local.get 14
                              i32.const 2147483647
                              i32.sub
                              i32.store offset=160
                              local.get 2
                              local.get 9
                              i32.store offset=152
                              local.get 2
                              local.get 3
                              i32.store offset=156
                              br 1 (;@12;)
                            end
                            local.get 2
                            local.get 3
                            i32.store8 offset=163
                            local.get 2
                            i32.const 152
                            i32.add
                            local.set 9
                            local.get 3
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 9
                          local.get 6
                          i32.const 8
                          i32.add
                          local.get 3
                          memory.copy
                        end
                        i32.const 0
                        local.set 6
                        local.get 3
                        local.get 9
                        i32.add
                        i32.const 0
                        i32.store8
                        local.get 2
                        local.get 0
                        i32.load offset=16
                        i32.store offset=208
                        local.get 2
                        i32.const 208
                        i32.add
                        local.tee 9
                        i32.load
                        i32.load offset=8
                        i32.load offset=28
                        local.tee 3
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1835116
                          local.set 3
                        end
                        local.get 2
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=240
                        local.get 2
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=224
                        local.get 2
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=208
                        local.get 2
                        i32.const 1
                        i32.store8 offset=136
                        local.get 2
                        i32.const 0
                        i32.store offset=132
                        local.get 2
                        i64.const 281474976710706
                        i64.store offset=124 align=4
                        local.get 2
                        i32.const 1
                        i32.store8 offset=122
                        local.get 2
                        i32.const 257
                        i32.store16 offset=120
                        local.get 2
                        i64.const 0
                        i64.store offset=112
                        local.get 2
                        v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
                        v128.store offset=96
                        local.get 2
                        i32.const 0
                        i32.store offset=92
                        local.get 13
                        local.get 2
                        i32.const 164
                        i32.add
                        i32.const 1
                        local.get 2
                        i32.const 96
                        i32.add
                        local.get 9
                        local.get 2
                        i32.const 92
                        i32.add
                        local.get 3
                        call $fn_1584
                        drop
                        local.get 0
                        i32.load offset=76
                        drop
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=72
                          local.get 10
                          i32.load offset=900
                          i32.const 35633
                          local.get 9
                          i32.const 0
                          local.get 3
                          call $fn_1585
                          local.tee 9
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=72
                            i32.load offset=4
                            local.tee 3
                            i32.const 772
                            i32.add
                            local.get 10
                            i32.load offset=900
                            local.get 3
                            i32.load offset=768
                            call_indirect (type 2)
                            local.get 10
                            i32.const 0
                            i32.store offset=900
                            br 1 (;@11;)
                          end
                          local.get 13
                          local.get 2
                          i32.const 152
                          i32.add
                          i32.const 0
                          local.get 2
                          i32.const 96
                          i32.add
                          local.get 2
                          i32.const 232
                          i32.add
                          local.tee 6
                          local.get 2
                          i32.const 92
                          i32.add
                          local.get 3
                          call $fn_1584
                          drop
                          local.get 0
                          i32.load offset=76
                          drop
                          local.get 0
                          i32.load offset=72
                          local.get 10
                          i32.load offset=900
                          i32.const 35632
                          local.get 6
                          i32.const 0
                          local.get 3
                          call $fn_1585
                          local.tee 14
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=72
                            i32.load offset=4
                            local.tee 3
                            i32.const 772
                            i32.add
                            local.get 10
                            i32.load offset=900
                            local.get 3
                            i32.load offset=768
                            call_indirect (type 2)
                            i32.const 0
                            local.set 6
                            local.get 10
                            i32.const 0
                            i32.store offset=900
                            local.get 3
                            i32.const 852
                            i32.add
                            local.get 9
                            local.get 3
                            i32.load offset=848
                            call_indirect (type 2)
                            br 1 (;@11;)
                          end
                          local.get 2
                          local.get 2
                          i32.const 152
                          i32.add
                          i32.store offset=88
                          local.get 2
                          local.get 2
                          i32.const 164
                          i32.add
                          i32.store offset=84
                          local.get 0
                          i32.load offset=72
                          i32.load offset=4
                          local.tee 6
                          i32.const 2152
                          i32.add
                          local.get 10
                          i32.load offset=900
                          local.get 6
                          i32.load offset=2148
                          call_indirect (type 2)
                          local.get 0
                          local.get 10
                          i32.load offset=900
                          i32.const 0
                          local.get 3
                          local.get 2
                          i32.const 84
                          i32.add
                          local.get 2
                          i32.const 208
                          i32.add
                          call $fn_2723
                          local.set 6
                          local.get 0
                          i32.load offset=72
                          i32.load offset=4
                          local.set 3
                          local.get 10
                          i32.load offset=900
                          local.set 13
                          block  ;; label = @12
                            local.get 6
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 772
                              i32.add
                              local.get 13
                              local.get 3
                              i32.load offset=768
                              call_indirect (type 2)
                              local.get 10
                              i32.const 0
                              i32.store offset=900
                              br 1 (;@12;)
                            end
                            local.get 10
                            local.get 3
                            i32.const 1952
                            i32.add
                            local.get 13
                            i32.const 59240
                            local.get 3
                            i32.load offset=1948
                            call_indirect (type 5)
                            i32.store offset=904
                            local.get 10
                            local.get 0
                            i32.load offset=72
                            i32.load offset=4
                            local.tee 3
                            i32.const 1952
                            i32.add
                            local.get 10
                            i32.load offset=900
                            i32.const 50014
                            local.get 3
                            i32.load offset=1948
                            call_indirect (type 5)
                            i32.store offset=908
                            local.get 0
                            i32.load offset=72
                            i32.load offset=4
                            local.tee 3
                            i32.const 92
                            i32.add
                            local.get 10
                            i32.load offset=900
                            i32.const 0
                            i32.const 25950
                            local.get 3
                            i32.load offset=88
                            call_indirect (type 6)
                            local.get 0
                            i32.load offset=72
                            i32.load offset=4
                            local.set 3
                          end
                          local.get 3
                          i32.const 852
                          i32.add
                          local.tee 10
                          local.get 9
                          local.get 3
                          i32.load offset=848
                          call_indirect (type 2)
                          local.get 10
                          local.get 14
                          local.get 3
                          i32.load offset=848
                          call_indirect (type 2)
                        end
                        local.get 2
                        i32.load offset=244
                        local.tee 3
                        if  ;; label = @11
                          local.get 2
                          local.get 3
                          i32.store offset=248
                          local.get 2
                          i32.load offset=252
                          drop
                          local.get 3
                          call $free
                        end
                        local.get 2
                        i32.load8_s offset=243
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=240
                          drop
                          local.get 2
                          i32.load offset=232
                          call $free
                        end
                        local.get 2
                        i32.load offset=220
                        local.tee 3
                        if  ;; label = @11
                          local.get 2
                          local.get 3
                          i32.store offset=224
                          local.get 2
                          i32.load offset=228
                          drop
                          local.get 3
                          call $free
                        end
                        local.get 2
                        i32.load8_s offset=219
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=216
                          drop
                          local.get 2
                          i32.load offset=208
                          call $free
                        end
                        local.get 2
                        i32.load8_s offset=163
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=160
                          drop
                          local.get 2
                          i32.load offset=152
                          call $free
                        end
                        local.get 2
                        i32.load8_s offset=175
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=172
                          drop
                          local.get 2
                          i32.load offset=164
                          call $free
                        end
                        local.get 12
                        call $fn_209
                        drop
                        local.get 5
                        call $fn_209
                        drop
                        local.get 20
                        call $fn_209
                        drop
                        local.get 19
                        call $fn_209
                        drop
                        local.get 18
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 404
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 400
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 396
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 380
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 376
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 372
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 356
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 352
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 348
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 332
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 328
                        i32.add
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 324
                        i32.add
                        call $fn_209
                        drop
                        local.get 32
                        call $fn_209
                        drop
                        local.get 31
                        call $fn_209
                        drop
                        local.get 30
                        call $fn_209
                        drop
                        local.get 29
                        call $fn_209
                        drop
                        local.get 28
                        call $fn_209
                        drop
                        local.get 27
                        call $fn_209
                        drop
                        local.get 26
                        call $fn_209
                        drop
                        local.get 25
                        call $fn_209
                        drop
                        local.get 24
                        call $fn_209
                        drop
                      end
                      local.get 2
                      i32.const 480
                      i32.add
                      global.set 0
                      local.get 6
                      br 1 (;@8;)
                    end
                    call $fn_225
                    unreachable
                  end
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 17
                  i32.load
                  local.set 2
                end
                local.get 2
                local.get 0
                i32.load offset=84
                i32.ne
                if  ;; label = @7
                  local.get 0
                  i32.load offset=88
                  local.set 6
                  local.get 0
                  i32.const 0
                  i32.store offset=88
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 6
                  i32.const 3632
                  i32.add
                  local.get 2
                  local.get 6
                  i32.load offset=3628
                  call_indirect (type 2)
                  local.get 0
                  local.get 2
                  i32.store offset=84
                end
                local.get 7
                local.set 6
                block (result i32)  ;; label = @7
                  local.get 4
                  local.get 0
                  i32.load offset=72
                  local.tee 2
                  i32.load offset=84
                  i32.load offset=164
                  i32.const 2
                  i32.ne
                  br_if 0 (;@7;)
                  drop
                  local.get 4
                  local.get 6
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 2
                  i32.load offset=4
                  local.tee 7
                  i32.const 3872
                  i32.add
                  local.get 4
                  i32.load offset=8
                  i32.const 0
                  i32.const -1
                  i32.const -1
                  local.get 7
                  i32.load offset=3868
                  call_indirect (type 9)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                  local.get 0
                  i32.load offset=72
                  local.set 2
                  i32.const 0
                end
                local.set 7
                local.get 2
                i32.load offset=4
                local.tee 4
                i32.const 3432
                i32.add
                local.get 17
                i32.load offset=8
                f32.const 0x1p+0 (;=1;)
                local.get 11
                f32.convert_i32_s
                f32.div
                local.tee 42
                local.get 42
                local.get 11
                i32.const 1
                i32.sub
                f32.convert_i32_s
                f32.mul
                f32.const 0x1p+0 (;=1;)
                local.get 15
                f32.convert_i32_s
                f32.div
                local.tee 42
                local.get 42
                local.get 15
                i32.const 1
                i32.sub
                f32.convert_i32_s
                f32.mul
                local.get 4
                i32.load offset=3428
                call_indirect (type 43)
                local.get 0
                i32.load offset=72
                i32.load offset=4
                local.tee 4
                i32.const 3212
                i32.add
                local.get 17
                i32.load offset=4
                i32.const 0
                local.get 4
                i32.load offset=3208
                call_indirect (type 4)
                local.get 0
                i32.load offset=72
                i32.load offset=4
                local.tee 4
                i32.const 3072
                i32.add
                i32.const 3553
                i32.const 33084
                local.get 6
                i32.const 1
                i32.sub
                local.tee 2
                local.get 4
                i32.load offset=3068
                call_indirect (type 6)
                local.get 0
                i32.load offset=72
                local.tee 4
                i32.load offset=84
                i32.load offset=164
                i32.const 1
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 4
                  i32.load offset=4
                  local.tee 4
                  i32.const 3072
                  i32.add
                  i32.const 3553
                  i32.const 33085
                  local.get 2
                  local.get 4
                  i32.load offset=3068
                  call_indirect (type 6)
                  local.get 0
                  i32.load offset=72
                else
                  local.get 4
                end
                i32.load offset=4
                local.tee 4
                i32.const 1312
                i32.add
                i32.const 36160
                i32.const 36064
                i32.const 3553
                local.get 1
                i32.load offset=20
                local.get 6
                local.get 4
                i32.load offset=1308
                call_indirect (type 11)
                local.get 8
                i32.const 1
                local.get 11
                i32.const 2
                i32.div_s
                local.tee 4
                local.get 4
                i32.const 1
                i32.le_s
                select
                local.tee 11
                i32.store offset=48
                local.get 8
                i64.const 0
                i64.store offset=40 align=4
                local.get 8
                i32.const 1
                local.get 15
                i32.const 2
                i32.div_s
                local.tee 4
                local.get 4
                i32.const 1
                i32.le_s
                select
                local.tee 15
                i32.store offset=52
                local.get 21
                local.get 8
                i32.const 40
                i32.add
                i32.const 16
                call $fn_219
                if  ;; label = @7
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 4
                  i32.const 3792
                  i32.add
                  i32.const 0
                  i32.const 0
                  local.get 11
                  local.get 15
                  local.get 4
                  i32.load offset=3788
                  call_indirect (type 9)
                  local.get 21
                  local.get 8
                  v128.load offset=40 align=4
                  v128.store align=4
                end
                local.get 0
                i32.load offset=72
                i32.load offset=4
                local.tee 4
                i32.const 972
                i32.add
                i32.const 5
                i32.const 0
                i32.const 4
                local.get 4
                i32.load offset=968
                call_indirect (type 6)
                block  ;; label = @7
                  local.get 6
                  local.get 16
                  i32.ge_s
                  if  ;; label = @8
                    local.get 7
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=72
                  i32.load offset=84
                  i32.load offset=164
                  i32.const 2
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    local.set 4
                    br 1 (;@7;)
                  end
                  i32.const 16
                  call $allocate_or_abort_207
                  local.tee 4
                  i32.const 1
                  i32.store8 offset=12
                  local.get 4
                  i32.const 0
                  i32.store offset=8
                  local.get 4
                  local.get 0
                  i32.store offset=4
                  local.get 4
                  i32.const 1852528
                  i32.store
                  local.get 7
                  if  ;; label = @8
                    local.get 7
                    local.get 7
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 4
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 7
                  i32.const 3812
                  i32.add
                  i32.const 37143
                  i32.const 0
                  local.get 7
                  i32.load offset=3808
                  call_indirect (type 5)
                  i32.store offset=8
                  local.get 0
                  i32.const 1
                  i32.store8 offset=996
                end
                local.get 6
                i32.const 1
                i32.add
                local.set 7
                local.get 6
                local.get 16
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 7
            i32.const 1312
            i32.add
            i32.const 36160
            i32.const 36064
            i32.const 3553
            i32.const 0
            i32.const 0
            local.get 7
            i32.load offset=1308
            call_indirect (type 11)
            local.get 8
            local.get 1
            i32.load offset=16
            local.tee 1
            i32.load offset=44
            i32.store offset=48
            local.get 8
            local.get 1
            i64.load offset=36 align=4
            i64.store offset=40
            local.get 8
            local.get 16
            i32.const 1
            i32.sub
            local.tee 6
            i32.store offset=40
            i32.const 1
            local.set 7
            local.get 0
            i32.load offset=72
            i32.load offset=84
            i32.load offset=164
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 8
              local.get 6
              i32.store offset=44
            end
            local.get 1
            i32.const 0
            local.get 8
            i32.const 40
            i32.add
            local.get 0
            i64.load offset=960
            call $fn_1259
            br 2 (;@2;)
          end
          unreachable
        end
        i32.const 0
        local.set 7
        i32.const 120591
        i32.const 0
        call $fn_423
        local.get 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 4
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 8
    i32.const 80
    i32.add
    global.set 0
    local.get 7)
  ;; Function 11690
  ;; Public source: portable::lowp::bilerp_clamp_8888_uniform_y(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: close
  ;; Initial table slot: 777
  (func $fn_11690 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load
    local.tee 26
    local.get 2
    i32.load offset=4
    local.tee 27
    local.get 5
    f32x4.extract_lane 0
    f32.const 0x1p+16 (;=65536;)
    f32.mul
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    local.tee 44
    i32.trunc_sat_f32_s
    local.tee 1
    local.get 44
    local.get 1
    f32.convert_i32_s
    f32.lt
    i32.sub
    i32.const 32768
    i32.sub
    local.tee 28
    i32.const 16
    i32.shr_s
    local.tee 24
    i32.const 0
    local.get 24
    i32.const 0
    i32.gt_s
    select
    local.tee 1
    local.get 2
    f32.load offset=12
    f32.const -0x1p+0 (;=-1;)
    f32.add
    i32.trunc_sat_f32_s
    local.tee 25
    local.get 1
    local.get 25
    i32.lt_s
    select
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.tee 1
    local.get 3
    v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 3
    i32x4.trunc_sat_f32x4_s
    f32x4.convert_i32x4_s
    local.tee 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 5
    f32x4.lt
    v128.bitselect
    f32x4.sub
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0xffff8000 0xffff8000 0xffff8000 0xffff8000
    i32x4.add
    local.tee 17
    i32.const 16
    i32x4.shr_s
    local.tee 14
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.max_s
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    i32x4.add
    local.get 2
    f32.load offset=8
    f32.const -0x1p+0 (;=-1;)
    f32.add
    i32.trunc_sat_f32_s
    i32x4.splat
    local.tee 3
    i32x4.min_s
    local.tee 5
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    local.tee 2
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    local.tee 29
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    local.tee 30
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    local.tee 31
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 5
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 4
    v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 4
    i32x4.trunc_sat_f32x4_s
    f32x4.convert_i32x4_s
    local.tee 6
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    local.get 6
    f32x4.lt
    v128.bitselect
    f32x4.sub
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0xffff8000 0xffff8000 0xffff8000 0xffff8000
    i32x4.add
    local.tee 18
    i32.const 16
    i32x4.shr_s
    local.tee 16
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.max_s
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    i32x4.add
    local.get 3
    i32x4.min_s
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    local.tee 32
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    local.tee 33
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    local.tee 34
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    local.tee 35
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 6
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 11
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 19
    local.get 1
    local.get 14
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.max_s
    local.get 3
    i32x4.min_s
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    local.tee 36
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    local.tee 37
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    local.tee 38
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    local.tee 39
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 14
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.max_s
    local.get 3
    i32x4.min_s
    local.tee 3
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    local.tee 40
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    local.tee 41
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    local.tee 42
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    local.tee 43
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 16
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 12
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 4
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 20
    local.get 17
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 18
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x80008000 0x80008000 0x80008000 0x80008000
    v128.xor
    local.tee 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 20
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 19
    local.get 4
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 4
    local.get 26
    i32.const -1
    local.get 24
    local.get 24
    i32.const 0
    i32.lt_s
    select
    i32.const 1
    i32.add
    local.tee 1
    local.get 25
    local.get 1
    local.get 25
    i32.lt_s
    select
    local.get 27
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.tee 1
    local.get 2
    i32.add
    local.get 1
    local.get 29
    i32.add
    local.get 1
    local.get 30
    i32.add
    local.get 1
    local.get 31
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 17
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 32
    i32.add
    local.get 1
    local.get 33
    i32.add
    local.get 1
    local.get 34
    i32.add
    local.get 1
    local.get 35
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 18
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 15
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 13
    local.get 1
    local.get 36
    i32.add
    local.get 1
    local.get 37
    i32.add
    local.get 1
    local.get 38
    i32.add
    local.get 1
    local.get 39
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 19
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 40
    i32.add
    local.get 1
    local.get 41
    i32.add
    local.get 1
    local.get 42
    i32.add
    local.get 1
    local.get 43
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 20
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 21
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 22
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 23
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 23
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 13
    local.get 22
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 13
    i16x8.add
    local.get 13
    local.get 4
    i16x8.sub
    local.tee 13
    i32x4.extend_low_i16x8_s
    local.get 28
    i32.const 32768
    i32.xor
    i32.extend16_s
    i32x4.splat
    local.tee 4
    i32x4.mul
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 13
    i32x4.extend_high_i16x8_s
    local.get 4
    i32x4.mul
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    i16x8.add
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 11
    i32.const 8
    i16x8.shr_u
    local.tee 11
    local.get 12
    i32.const 8
    i16x8.shr_u
    local.tee 12
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 13
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 13
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 11
    local.get 12
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 11
    local.get 15
    i32.const 8
    i16x8.shr_u
    local.tee 12
    local.get 21
    i32.const 8
    i16x8.shr_u
    local.tee 15
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 13
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 13
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 12
    local.get 15
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 12
    i16x8.add
    local.get 12
    local.get 11
    i16x8.sub
    local.tee 11
    i32x4.extend_low_i16x8_s
    local.get 4
    i32x4.mul
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 11
    i32x4.extend_high_i16x8_s
    local.get 4
    i32x4.mul
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    i16x8.add
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 5
    i32.const 16
    i32x4.shr_u
    local.get 6
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 11
    local.get 14
    i32.const 16
    i32x4.shr_u
    local.get 16
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 12
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 15
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 15
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 11
    local.get 12
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 11
    local.get 17
    i32.const 16
    i32x4.shr_u
    local.get 18
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 12
    local.get 19
    i32.const 16
    i32x4.shr_u
    local.get 20
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 15
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 13
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 13
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 12
    local.get 15
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 12
    i16x8.add
    local.get 12
    local.get 11
    i16x8.sub
    local.tee 11
    i32x4.extend_low_i16x8_s
    local.get 4
    i32x4.mul
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 11
    i32x4.extend_high_i16x8_s
    local.get 4
    i32x4.mul
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    i16x8.add
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 5
    i32.const 24
    i32x4.shr_u
    local.get 6
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 5
    local.get 14
    i32.const 24
    i32x4.shr_u
    local.get 16
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 6
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 14
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 14
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 5
    local.get 6
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 5
    local.get 17
    i32.const 24
    i32x4.shr_u
    local.get 18
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 6
    local.get 19
    i32.const 24
    i32x4.shr_u
    local.get 20
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 14
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 16
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 16
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 6
    local.get 14
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 3
    i16x8.add
    local.get 3
    local.get 5
    i16x8.sub
    local.tee 3
    i32x4.extend_low_i16x8_s
    local.get 4
    i32x4.mul
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 3
    i32x4.extend_high_i16x8_s
    local.get 4
    i32x4.mul
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    i16x8.add
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11691
  ;; Initial table slot: 8989
  (func $fn_11691 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128 v128 v128 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=56
    call_indirect (type 1)
    local.set 15
    local.get 2
    v128.load64_zero align=4
    local.set 23
    local.get 2
    v128.load64_zero offset=8 align=4
    local.get 4
    v128.load64_zero align=4
    local.set 25
    local.get 4
    v128.load64_zero offset=8 align=4
    local.set 22
    local.get 7
    i32.const 8
    i32.add
    local.tee 6
    local.get 1
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 23
    i32x4.sub
    local.get 22
    local.get 25
    i32x4.sub
    i32x4.ne
    local.tee 22
    i64x2.extract_lane 0
    local.get 22
    i64x2.extend_low_i32x4_s
    i64x2.extract_lane 1
    i64.or
    i32.wrap_i64
    local.set 20
    local.get 6
    call $fn_485
    local.set 18
    local.get 6
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 6
      local.get 6
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 6
    i32.const 0
    i32.store8 offset=80
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 15
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        i32.load offset=84
        local.get 18
        local.get 3
        local.get 3
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        i32.const 0
        i32.ne
        local.get 20
        i32.const 1
        i32.and
        call $fn_6082
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 1
        local.get 1
        i32.load
        i32.load offset=56
        call_indirect (type 1)
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 6
          i32.load offset=12
          i32.const 1
          i32.gt_s
        else
          i32.const 0
        end
        local.get 3
        local.get 4
        local.get 2
        local.get 5
        call $fn_3676
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 20
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        i32.load offset=84
        local.set 19
        local.get 1
        local.get 1
        i32.load
        i32.load offset=60
        call_indirect (type 1)
        local.set 11
        local.get 3
        local.get 3
        i32.load
        i32.load offset=60
        call_indirect (type 1)
        local.set 8
        local.get 1
        local.get 1
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        local.set 10
        local.get 3
        local.get 3
        i32.load
        i32.load offset=52
        call_indirect (type 1)
        local.set 9
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 11
          i32.eqz
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 11
          i32.load offset=12
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          drop
          local.get 19
          i32.load offset=132
          local.tee 6
          i32.const 4
          i32.le_u
          if  ;; label = @4
            i32.const 0
            i32.const 1
            local.get 6
            i32.shl
            i32.const 25
            i32.and
            br_if 1 (;@3;)
            drop
          end
          local.get 11
          i32.load offset=20
          i32.const 0
          i32.ne
        end
        local.set 11
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=12
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 19
          i32.load offset=132
          local.tee 6
          i32.const 4
          i32.le_u
          i32.const 0
          i32.const 1
          local.get 6
          i32.shl
          i32.const 25
          i32.and
          select
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=20
          i32.const 0
          i32.ne
          local.set 16
        end
        local.get 7
        i32.const 8
        i32.add
        local.tee 6
        local.get 1
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 6
        call $fn_485
        local.set 13
        local.get 6
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 6
        i32.const 0
        i32.store8 offset=80
        local.get 6
        local.get 3
        local.get 3
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 6
        call $fn_485
        local.set 12
        local.get 6
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 6
        i32.const 0
        i32.store8 offset=80
        block (result i32)  ;; label = @3
          local.get 10
          if (result i32)  ;; label = @4
            local.get 7
            local.get 10
            i32.load offset=4
            i32.store offset=8
            local.get 6
          else
            i32.const 0
          end
          local.set 8
          local.get 9
          if (result i32)  ;; label = @4
            local.get 7
            local.get 9
            i32.load offset=4
            i32.store offset=4
            local.get 7
            i32.const 4
            i32.add
          else
            i32.const 0
          end
          local.set 10
          block  ;; label = @4
            block  ;; label = @5
              local.get 19
              i32.const 208
              i32.add
              local.tee 9
              local.get 13
              i32.const 6
              i32.shl
              i32.add
              i32.load
              local.get 9
              local.get 12
              i32.const 6
              i32.shl
              local.tee 6
              i32.add
              i32.load
              i32.ne
              br_if 0 (;@5;)
              local.get 13
              i32.const 28
              i32.ge_u
              br_if 1 (;@4;)
              local.get 12
              i32.const 28
              i32.ge_u
              br_if 1 (;@4;)
              local.get 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              br_if 0 (;@5;)
              local.get 16
              br_if 0 (;@5;)
              i32.const 32768
              local.get 13
              i32.shr_u
              i32.const 32768
              local.get 12
              i32.shr_u
              i32.xor
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 6
              local.get 19
              i32.add
              i32.load8_u offset=184
              i32.const 2
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              if  ;; label = @6
                local.get 10
                i32.load
                i32.const 3
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 8
              i32.load
              i32.const 3
              i32.ne
              local.set 14
            end
            local.get 14
            br 1 (;@3;)
          end
          unreachable
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 2
        i32.load
        i32.store offset=8
        local.get 7
        local.get 2
        i32.load offset=4
        i32.store offset=12
        global.get 0
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        local.get 0
        local.get 3
        i32.const 0
        i32.const 36160
        i32.const 0
        call $fn_1582
        local.get 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.set 11
        local.get 0
        i32.const 0
        i32.store offset=808
        local.get 11
        call $fn_568
        local.set 10
        local.get 11
        i32.load offset=20
        local.set 6
        local.get 0
        i32.load offset=8
        i32.load offset=12
        i32.load offset=100
        local.tee 5
        i32.const 1
        i32.sub
        local.tee 9
        local.get 0
        i32.load offset=80
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 32
          i32.add
          local.get 5
          i32.const 33983
          i32.add
          local.get 2
          i32.load offset=28
          call_indirect (type 2)
          local.get 0
          local.get 9
          i32.store offset=80
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=824
          local.get 9
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.load offset=820
            local.get 9
            i32.const 24
            i32.mul
            i32.add
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 10
              i32.const 3553
              i32.eq
              br_if 0 (;@5;)
              drop
              local.get 10
              i32.const 36197
              i32.ne
              if  ;; label = @6
                i32.const 1
                local.get 10
                i32.const 34037
                i32.eq
                br_if 1 (;@5;)
                drop
                local.get 8
                i32.const 191
                i32.store offset=4
                local.get 8
                i32.const 43103
                i32.store
                i32.const 124004
                local.get 8
                call $fn_231
                unreachable
              end
              i32.const 2
            end
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.const 1
            i32.store8 offset=4
            local.get 2
            i32.const 0
            i32.store
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 2
            i32.const 232
            i32.add
            local.get 10
            local.get 6
            local.get 2
            i32.load offset=228
            call_indirect (type 4)
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 6
            i32.const 632
            i32.add
            local.get 11
            call $fn_568
            i32.const 0
            local.get 7
            i32.load offset=8
            local.get 7
            i32.load offset=12
            local.get 4
            i32.load
            local.tee 5
            local.get 4
            i32.load offset=4
            local.tee 2
            local.get 4
            i32.load offset=8
            local.get 5
            i32.sub
            local.get 4
            i32.load offset=12
            local.get 2
            i32.sub
            local.get 6
            i32.load offset=628
            call_indirect (type 21)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=56
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              call $fn_568
              local.set 2
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 1312
              i32.add
              i32.const 36160
              i32.const 36064
              local.get 2
              i32.const 0
              i32.const 0
              local.get 0
              i32.load offset=1308
              call_indirect (type 11)
            end
            local.get 4
            i32.load
            local.set 6
            local.get 4
            i32.load offset=8
            local.set 5
            local.get 4
            i32.load offset=4
            local.set 3
            local.get 4
            i32.load offset=12
            local.set 2
            local.get 7
            i32.load offset=8
            local.set 4
            local.get 8
            local.get 7
            i32.load offset=12
            local.tee 0
            i32.store offset=20
            local.get 8
            local.get 4
            i32.store offset=16
            local.get 8
            i64.const -2147483647
            i64.const 2147483647
            local.get 2
            local.get 3
            i32.sub
            i64.extend_i32_s
            local.get 0
            i64.extend_i32_s
            i64.add
            local.tee 21
            local.get 21
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 21
            local.get 21
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=28
            local.get 8
            i64.const -2147483647
            i64.const 2147483647
            local.get 5
            local.get 6
            i32.sub
            i64.extend_i32_s
            local.get 4
            i64.extend_i32_s
            i64.add
            local.tee 21
            local.get 21
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 21
            local.get 21
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=24
            local.get 1
            local.get 8
            i32.const 16
            i32.add
            call $fn_1618
            local.get 8
            i32.const 32
            i32.add
            global.set 0
            br 1 (;@3;)
          end
          unreachable
        end
        i32.const 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=72
      i32.load offset=84
      i32.const 0
      local.set 14
      local.get 1
      local.get 1
      i32.load
      i32.load offset=60
      call_indirect (type 1)
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.load offset=12
        local.set 17
      end
      local.get 3
      local.get 3
      i32.load
      i32.load offset=60
      call_indirect (type 1)
      local.tee 6
      if  ;; label = @2
        local.get 6
        i32.load offset=12
        local.set 14
      end
      local.get 7
      i32.const 8
      i32.add
      local.tee 6
      local.get 1
      local.get 1
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 6
      call $fn_485
      local.get 6
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 6
      i32.const 0
      i32.store8 offset=80
      local.get 6
      local.get 3
      local.get 3
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 6
      call $fn_485
      local.set 9
      local.get 6
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 6
      i32.const 0
      i32.store8 offset=80
      local.get 1
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      local.set 12
      local.get 3
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      local.set 8
      i32.const 0
      local.set 6
      i32.const 0
      local.set 16
      local.get 12
      if  ;; label = @2
        local.get 7
        local.get 12
        i32.load offset=4
        i32.store offset=4
        local.get 7
        i32.const 4
        i32.add
        local.set 16
      end
      local.get 8
      if  ;; label = @2
        local.get 7
        local.get 8
        i32.load offset=4
        i32.store
        local.get 7
        local.set 6
      end
      local.get 3
      i64.load offset=140 align=4
      local.set 21
      local.get 7
      i64.const 0
      i64.store offset=8 align=4
      local.get 7
      local.get 21
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=16
      local.get 7
      local.get 21
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=20
      local.get 17
      local.get 16
      local.get 9
      local.get 14
      local.get 6
      local.get 7
      i32.const 8
      i32.add
      i32.const 1
      local.get 4
      local.get 2
      call $fn_6083
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 13
        global.set 0
        block (result i32)  ;; label = @3
          local.get 1
          local.get 3
          i32.eq
          if  ;; label = @4
            local.get 13
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            i32.const 0
            local.get 13
            local.get 2
            local.get 4
            call $fn_248
            br_if 1 (;@3;)
            drop
          end
          local.get 0
          local.get 1
          i32.const 0
          i32.const 36009
          i32.const 1
          call $fn_1582
          local.get 0
          local.get 3
          i32.const 0
          i32.const 36008
          i32.const 0
          call $fn_1582
          local.get 0
          i32.const 0
          i32.store offset=808
          local.get 0
          i32.load offset=112
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 6
            i32.const 932
            i32.add
            i32.const 3089
            local.get 6
            i32.load offset=928
            call_indirect (type 2)
            local.get 0
            i32.const 0
            i32.store offset=112
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            i32.load offset=56
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 0
              i32.load offset=132
              i32.const -1
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=144
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=148
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 6
            i32.const 4072
            i32.add
            i32.const 36625
            i32.const 0
            i32.const 0
            local.get 6
            i32.load offset=4068
            call_indirect (type 6)
            local.get 0
            i32.const 0
            i32.store8 offset=144
            local.get 0
            i32.const 0
            i32.store offset=132
            block  ;; label = @5
              local.get 0
              i32.load offset=148
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=152
              local.tee 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 9
              i32.load
              i32.const 1
              i32.sub
              local.tee 6
              i32.store
              local.get 6
              br_if 0 (;@5;)
              local.get 9
              call $free
            end
            local.get 0
            i32.const 0
            i32.store offset=148
          end
          local.get 2
          i32.load offset=12
          local.set 18
          local.get 2
          i32.load offset=8
          local.set 12
          local.get 2
          i32.load offset=4
          local.set 8
          local.get 2
          i32.load
          local.set 10
          local.get 4
          i32.load offset=12
          local.set 11
          local.get 4
          i32.load offset=8
          local.set 9
          local.get 4
          i32.load offset=4
          local.set 6
          local.get 4
          i32.load
          local.set 4
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.set 15
          i32.const 9728
          local.set 17
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                br_table 2 (;@4;) 1 (;@5;) 0 (;@6;)
              end
              unreachable
            end
            i32.const 9729
            local.set 17
          end
          local.get 15
          i32.const 352
          i32.add
          local.get 4
          local.get 6
          local.get 9
          local.get 11
          local.get 10
          local.get 8
          local.get 12
          local.get 18
          i32.const 16384
          local.get 17
          local.get 15
          i32.load offset=348
          call_indirect (type 51)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            call $fn_568
            local.set 5
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 4
            i32.const 1312
            i32.add
            i32.const 36009
            i32.const 36064
            local.get 5
            i32.const 0
            i32.const 0
            local.get 4
            i32.load offset=1308
            call_indirect (type 11)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            call $fn_568
            local.set 3
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 0
            i32.const 1312
            i32.add
            i32.const 36008
            i32.const 36064
            local.get 3
            i32.const 0
            i32.const 0
            local.get 0
            i32.load offset=1308
            call_indirect (type 11)
          end
          local.get 1
          local.get 2
          call $fn_1618
          i32.const 1
        end
        local.get 13
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 15
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        i32.load offset=84
        local.get 18
        local.get 3
        local.get 3
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        i32.const 0
        i32.ne
        local.get 20
        i32.const 1
        i32.and
        call $fn_6082
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 1
        local.get 1
        i32.load
        i32.load offset=56
        call_indirect (type 1)
        local.tee 0
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.const 1
          i32.gt_s
        else
          i32.const 0
        end
        local.get 3
        local.get 4
        local.get 2
        local.get 5
        call $fn_3676
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        br 1 (;@1;)
      end
      i32.const 0
    end
    local.get 7
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 11692
  ;; Initial table slot: 8974
  (func $fn_11692 (type 0) (param i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.load offset=12
      i32.load offset=100
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=80
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 1
            i32.const 32
            i32.add
            local.get 2
            i32.const 33984
            i32.add
            local.get 1
            i32.load offset=28
            call_indirect (type 2)
            local.get 0
            local.get 2
            i32.store offset=80
          end
          local.get 2
          local.get 0
          i32.load offset=824
          local.tee 1
          i32.ge_u
          br_if 2 (;@1;)
          local.get 2
          i32.const 24
          i32.mul
          local.tee 3
          local.get 0
          i32.load offset=820
          i32.add
          i32.load8_u offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 1
            i32.const 232
            i32.add
            i32.const 3553
            i32.const 0
            local.get 1
            i32.load offset=228
            call_indirect (type 4)
            local.get 0
            i32.load offset=824
            local.set 1
          end
          local.get 1
          local.get 2
          i32.le_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=820
          local.get 3
          i32.add
          i32.load8_u offset=12
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 1
            i32.const 232
            i32.add
            i32.const 34037
            i32.const 0
            local.get 1
            i32.load offset=228
            call_indirect (type 4)
            local.get 0
            i32.load offset=824
            local.set 1
          end
          local.get 1
          local.get 2
          i32.le_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=820
          local.get 3
          i32.add
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 1
            i32.const 232
            i32.add
            i32.const 36197
            i32.const 0
            local.get 1
            i32.load offset=228
            call_indirect (type 4)
            local.get 0
            i32.load offset=824
          else
            local.get 1
          end
          local.get 2
          i32.le_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=820
          local.get 3
          i32.add
          local.tee 1
          i32.const 0
          i32.store8 offset=20
          local.get 1
          i32.const 0
          i32.store offset=16
          local.get 1
          i32.const 0
          i32.store8 offset=12
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          i32.const 0
          i32.store8 offset=4
          local.get 1
          i32.const 0
          i32.store
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=8
          i32.load offset=12
          i32.load offset=100
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      return
    end
    unreachable)
  ;; Function 11693
  ;; Public source: GrGLGpu::onResolveRenderTarget(GrRenderTarget*, SkIRect const&) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: exact
  ;; Initial table slot: 8987
  (func $fn_11693 (type 4) (param i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        i32.load offset=84
        local.tee 4
        i32.load offset=132
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 4
          i32.load offset=180
          i32.const 4
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i64.load offset=140 align=4
        local.tee 5
        i64.store32 offset=8
        local.get 3
        i64.const 0
        i64.store align=4
        local.get 3
        local.get 5
        i64.const 32
        i64.shr_u
        i64.store32 offset=12
        local.get 0
        local.get 1
        local.get 3
        i32.const 1
        i32.const 0
        call $fn_2717
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      i32.const 1
      i32.const 0
      call $fn_2717
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11694
  ;; Initial table slot: 8990
  (func $fn_11694 (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=972
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 112
      call $allocate_or_abort_207
      local.tee 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4 align=4
      local.get 3
      local.get 0
      i32.store offset=32
      local.get 3
      i32.const 1852444
      i32.store
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=40 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=92 align=4
      local.get 3
      i64.const 4294967296
      i64.store offset=20 align=4
      local.get 3
      i32.const 0
      i32.store offset=108
      local.get 0
      local.get 3
      i32.store offset=972
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        global.get 0
        i32.const 128
        i32.sub
        local.tee 3
        global.set 0
        i32.const 1
        local.set 8
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=112
          local.tee 8
          if (result i32)  ;; label = @4
            local.get 8
            i32.load offset=16
          else
            i32.const 0
          end
          i32.load offset=68
          local.set 9
          local.get 1
          local.get 1
          i32.load
          local.tee 14
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=112
          i32.load offset=8
          local.set 10
          local.get 3
          i32.const 24
          i32.add
          local.tee 8
          local.get 1
          local.get 14
          i32.load offset=40
          call_indirect (type 2)
          local.get 10
          local.get 8
          local.get 10
          i32.load
          i32.load offset=24
          call_indirect (type 3)
          local.set 14
          local.get 10
          i32.load offset=60
          local.set 10
          local.get 8
          i32.load8_u offset=80
          i32.const 1
          i32.eq
          if  ;; label = @4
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
          i32.const 0
          local.set 8
          local.get 14
          local.get 10
          local.get 10
          local.get 14
          i32.gt_s
          select
          local.tee 14
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.load offset=8
              i32.load8_u offset=17
              i32.const 64
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 10
              local.get 10
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load offset=24
              i32.store offset=20
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=112
            i32.load offset=72
            i32.load offset=4
            local.tee 10
            i32.const 1412
            i32.add
            i32.const 1
            local.get 1
            i32.const 20
            i32.add
            local.get 10
            i32.load offset=1408
            call_indirect (type 4)
            local.get 1
            i32.load offset=20
            local.tee 10
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=112
            i32.const 36160
            local.get 10
            call $fn_3680
            local.get 3
            local.get 1
            local.get 1
            i32.load
            local.tee 8
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i64.load offset=140 align=4
            i64.store offset=8
            local.get 3
            i32.const 24
            i32.add
            local.tee 10
            local.get 1
            local.get 8
            i32.load offset=40
            call_indirect (type 2)
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load8_u offset=152
            local.set 16
            local.get 3
            local.get 3
            i64.load offset=8
            i64.store
            i32.const 0
            local.set 8
            global.get 0
            i32.const 80
            i32.sub
            local.tee 11
            global.set 0
            block  ;; label = @5
              local.get 9
              i32.load
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 0
                i32.store offset=20
                br 1 (;@5;)
              end
              local.get 9
              i32.load offset=8
              local.get 3
              local.get 10
              i32.const 1
              local.get 14
              i32.const 0
              i32.const 0
              call $fn_1280
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 0
                i32.store offset=20
                br 1 (;@5;)
              end
              local.get 11
              i64.const 0
              i64.store offset=68 align=4
              local.get 11
              i64.const 0
              i64.store offset=36 align=4
              local.get 11
              local.get 11
              i32.const 36
              i32.add
              local.tee 19
              i32.store offset=32
              local.get 9
              i32.load offset=8
              local.get 11
              local.get 3
              i64.load align=4
              local.tee 21
              i64.store offset=8
              local.get 11
              local.get 21
              i64.store offset=24
              local.get 10
              local.get 11
              i32.const 8
              i32.add
              i32.const 2
              local.get 14
              local.get 16
              local.get 11
              i32.const 32
              i32.add
              local.tee 18
              call $fn_3864
              local.get 11
              i32.const 76
              i32.add
              local.tee 15
              local.get 9
              local.get 18
              call $fn_883
              local.get 3
              local.get 11
              i32.load offset=76
              local.tee 12
              i32.store offset=20
              block  ;; label = @6
                local.get 12
                br_if 0 (;@6;)
                local.get 11
                local.get 3
                i64.load align=4
                local.tee 21
                i64.store
                local.get 11
                local.get 21
                i64.store offset=16
                global.get 0
                i32.const 80
                i32.sub
                local.tee 12
                global.set 0
                block  ;; label = @7
                  local.get 9
                  i32.load
                  i32.eqz
                  if  ;; label = @8
                    local.get 15
                    i32.const 0
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.load offset=8
                  local.get 11
                  local.get 10
                  i32.const 1
                  local.get 14
                  i32.const 0
                  i32.const 0
                  call $fn_1280
                  i32.eqz
                  if  ;; label = @8
                    local.get 15
                    i32.const 0
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 11
                  i64.load align=4
                  local.set 21
                  local.get 12
                  i64.const 0
                  i64.store offset=48 align=4
                  local.get 12
                  local.get 12
                  i32.const 48
                  i32.add
                  local.tee 17
                  i32.store offset=44
                  local.get 9
                  i32.load offset=8
                  local.get 12
                  local.get 21
                  i64.store offset=16
                  local.get 12
                  local.get 21
                  i64.store offset=32
                  local.get 10
                  local.get 12
                  i32.const 16
                  i32.add
                  i32.const 2
                  local.get 14
                  local.get 16
                  i32.const 0
                  local.get 12
                  i32.const 44
                  i32.add
                  local.tee 13
                  call $fn_3863
                  local.get 9
                  i32.load
                  local.get 13
                  call $fn_2165
                  local.tee 13
                  if  ;; label = @8
                    local.get 13
                    i32.const 128
                    i32.add
                    i32.const 29833
                    i32.const 18
                    call $fn_1392
                    local.get 13
                    local.get 13
                    i32.load
                    i32.load offset=40
                    call_indirect (type 0)
                  end
                  local.get 17
                  local.get 12
                  i32.load offset=44
                  local.tee 20
                  i32.ne
                  if  ;; label = @8
                    local.get 20
                    call $free_if_nonzero_208
                  end
                  local.get 13
                  if  ;; label = @8
                    local.get 15
                    local.get 13
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.load offset=4
                  local.set 13
                  local.get 12
                  local.get 11
                  i64.load align=4
                  local.tee 21
                  i64.store offset=24
                  local.get 13
                  i32.load
                  i32.load offset=112
                  local.set 17
                  local.get 12
                  local.get 21
                  i64.store offset=8
                  local.get 15
                  local.get 13
                  local.get 12
                  i32.const 8
                  i32.add
                  local.get 10
                  local.get 14
                  local.get 16
                  i32.const 0
                  local.get 17
                  call_indirect (type 13)
                end
                local.get 12
                i32.const 80
                i32.add
                global.set 0
                local.get 3
                local.get 11
                i32.load offset=76
                local.tee 10
                i32.store offset=20
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i32.load
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                local.get 18
                call $fn_1586
              end
              block  ;; label = @6
                local.get 11
                i32.load offset=68
                local.tee 9
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 9
                i32.load offset=4
                local.tee 10
                if  ;; label = @7
                  local.get 9
                  i32.load offset=12
                  local.get 9
                  i32.load offset=8
                  local.get 10
                  call_indirect (type 2)
                end
                local.get 9
                call $free
              end
              local.get 11
              i32.load offset=32
              local.tee 9
              local.get 19
              i32.eq
              br_if 0 (;@5;)
              local.get 9
              call $free_if_nonzero_208
            end
            local.get 11
            i32.const 80
            i32.add
            global.set 0
            local.get 3
            i32.load offset=20
            local.set 10
            local.get 3
            i32.const 0
            i32.store offset=20
            local.get 1
            i32.load offset=16
            local.set 9
            local.get 1
            local.get 10
            i32.store offset=16
            block  ;; label = @5
              local.get 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 9
                call $fn_241
              end
              local.get 3
              i32.load offset=20
              local.tee 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 9
              call $fn_241
            end
            local.get 3
            i32.const 24
            i32.add
            local.tee 9
            i32.load8_u offset=80
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 9
              local.get 9
              i32.load
              i32.load
              call_indirect (type 1)
              drop
            end
            local.get 9
            i32.const 0
            i32.store8 offset=80
            local.get 1
            i32.load offset=16
            local.tee 9
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=112
            i32.load offset=72
            i32.load offset=4
            local.tee 8
            i32.const 1292
            i32.add
            i32.const 36160
            i32.const 36064
            i32.const 36161
            local.get 9
            i32.load offset=196
            local.get 8
            i32.load offset=1288
            call_indirect (type 9)
          end
          i32.const 1
          local.set 8
        end
        local.get 3
        i32.const 128
        i32.add
        global.set 0
        local.get 8
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=972
        local.set 3
      end
      local.get 3
      local.get 2
      i32.store8 offset=36
      local.get 3
      local.get 4
      i32.store offset=4
      local.get 3
      local.get 1
      i32.store offset=8
      local.get 3
      local.get 5
      v128.load align=4
      v128.store offset=40 align=4
      local.get 3
      i32.const -64
      i32.sub
      local.get 6
      v128.load offset=8 align=4
      v128.store align=4
      local.get 3
      local.get 6
      i64.load align=4
      i64.store offset=56 align=4
      local.get 3
      local.get 7
      i64.load align=4
      i64.store offset=80 align=4
      local.get 0
      i32.load offset=972
      return
    end
    i32.const 107981
    i32.const 0
    call $fn_423
    i32.const 0)
  ;; Function 11695
  ;; Public source: GrGLGpu::onReadPixels(GrSurface*, SkIRect, GrColorType, GrColorType, void*, unsigned long) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: exact
  ;; Initial table slot: 8982
  (func $fn_11695 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 4
    i32.const 37
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load
      i32.sub
      local.tee 8
      local.get 4
      i32.const 2
      i32.shl
      i32.const 878848
      i32.add
      i32.load
      local.tee 9
      i32.mul
      local.get 6
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 9
        i32.div_u
        local.set 8
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 6
        i32.load offset=84
        i32.load offset=148
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=720
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=4
        local.tee 6
        i32.const 112
        i32.add
        local.get 0
        i32.load offset=712
        i32.const 0
        local.get 6
        i32.load offset=108
        call_indirect (type 4)
        local.get 0
        i32.const 1
        i32.store8 offset=720
        local.get 0
        i32.const 0
        i32.store offset=716
      end
      local.get 7
      local.get 2
      v128.load align=4
      v128.store align=8
      local.get 0
      local.get 1
      local.get 7
      local.get 3
      local.get 4
      local.get 5
      local.get 8
      call $fn_6050
      local.get 7
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 11696
  ;; Public source: portable::lowp::bilerp_clamp_8888(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 776
  (func $fn_11696 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load
    local.tee 1
    local.get 5
    v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 5
    i32x4.trunc_sat_f32x4_s
    f32x4.convert_i32x4_s
    local.tee 15
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    local.get 15
    f32x4.lt
    v128.bitselect
    f32x4.sub
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0xffff8000 0xffff8000 0xffff8000 0xffff8000
    i32x4.add
    local.tee 12
    i32.const 16
    i32x4.shr_s
    local.tee 20
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.max_s
    local.get 2
    f32.load offset=12
    f32.const -0x1p+0 (;=-1;)
    f32.add
    i32.trunc_sat_f32_s
    i32x4.splat
    local.tee 5
    i32x4.min_s
    local.get 2
    v128.load32_splat offset=4
    local.tee 15
    i32x4.mul
    local.tee 18
    local.get 3
    v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 3
    i32x4.trunc_sat_f32x4_s
    f32x4.convert_i32x4_s
    local.tee 13
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 3
    local.get 13
    f32x4.lt
    v128.bitselect
    f32x4.sub
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0xffff8000 0xffff8000 0xffff8000 0xffff8000
    i32x4.add
    local.tee 19
    i32.const 16
    i32x4.shr_s
    local.tee 21
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.max_s
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    i32x4.add
    local.get 2
    f32.load offset=8
    f32.const -0x1p+0 (;=-1;)
    f32.add
    i32.trunc_sat_f32_s
    i32x4.splat
    local.tee 3
    i32x4.min_s
    local.tee 11
    i32x4.add
    local.tee 13
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 13
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 13
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 13
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 13
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 6
    v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 6
    i32x4.trunc_sat_f32x4_s
    f32x4.convert_i32x4_s
    local.tee 14
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    local.get 14
    f32x4.lt
    v128.bitselect
    f32x4.sub
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0xffff8000 0xffff8000 0xffff8000 0xffff8000
    i32x4.add
    local.tee 14
    i32.const 16
    i32x4.shr_s
    local.tee 17
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.max_s
    local.get 5
    i32x4.min_s
    local.get 15
    i32x4.mul
    local.tee 16
    local.get 4
    v128.const i32x4 0x47800000 0x47800000 0x47800000 0x47800000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    local.tee 4
    i32x4.trunc_sat_f32x4_s
    f32x4.convert_i32x4_s
    local.tee 6
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    local.get 6
    f32x4.lt
    v128.bitselect
    f32x4.sub
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0xffff8000 0xffff8000 0xffff8000 0xffff8000
    i32x4.add
    local.tee 22
    i32.const 16
    i32x4.shr_s
    local.tee 23
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.max_s
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    i32x4.add
    local.get 3
    i32x4.min_s
    local.tee 24
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 6
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 25
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 26
    local.get 1
    local.get 18
    local.get 21
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.max_s
    local.get 3
    i32x4.min_s
    local.tee 27
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 18
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 16
    local.get 23
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.max_s
    local.get 3
    i32x4.min_s
    local.tee 16
    i32x4.add
    local.tee 3
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 21
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 23
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 4
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 28
    local.get 19
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 22
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x80008000 0x80008000 0x80008000 0x80008000
    v128.xor
    local.tee 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 28
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 26
    local.get 4
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 22
    local.get 1
    local.get 20
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.max_s
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    i32x4.add
    local.get 5
    i32x4.min_s
    local.get 15
    i32x4.mul
    local.tee 19
    local.get 11
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 20
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 17
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.max_s
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    i32x4.add
    local.get 5
    i32x4.min_s
    local.get 15
    i32x4.mul
    local.tee 11
    local.get 24
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 5
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 17
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 24
    local.get 1
    local.get 19
    local.get 27
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 15
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 11
    local.get 16
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 19
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 11
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 4
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 16
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 16
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 24
    local.get 4
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 4
    i16x8.add
    local.get 4
    local.get 22
    i16x8.sub
    local.tee 16
    local.get 12
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 14
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x80008000 0x80008000 0x80008000 0x80008000
    v128.xor
    local.tee 4
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 16
    local.get 4
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    i16x8.add
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 25
    i32.const 8
    i16x8.shr_u
    local.tee 12
    local.get 23
    i32.const 8
    i16x8.shr_u
    local.tee 14
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 16
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 16
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 12
    local.get 14
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 12
    local.get 17
    i32.const 8
    i16x8.shr_u
    local.tee 14
    local.get 11
    i32.const 8
    i16x8.shr_u
    local.tee 11
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 17
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 17
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 14
    local.get 11
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 11
    i16x8.add
    local.get 11
    local.get 12
    i16x8.sub
    local.tee 12
    local.get 4
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 12
    local.get 4
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    i16x8.add
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 13
    i32.const 16
    i32x4.shr_u
    local.get 6
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 12
    local.get 18
    i32.const 16
    i32x4.shr_u
    local.get 21
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 11
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 14
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 14
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 12
    local.get 11
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 12
    local.get 20
    i32.const 16
    i32x4.shr_u
    local.get 5
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 11
    local.get 15
    i32.const 16
    i32x4.shr_u
    local.get 19
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.tee 14
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 17
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 17
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 11
    local.get 14
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 11
    i16x8.add
    local.get 11
    local.get 12
    i16x8.sub
    local.tee 12
    local.get 4
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 12
    local.get 4
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    i16x8.add
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 13
    i32.const 24
    i32x4.shr_u
    local.get 6
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 6
    local.get 18
    i32.const 24
    i32x4.shr_u
    local.get 21
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 13
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 18
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 18
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 6
    local.get 13
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 6
    local.get 20
    i32.const 24
    i32x4.shr_u
    local.get 5
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 5
    local.get 15
    i32.const 24
    i32x4.shr_u
    local.get 19
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.tee 15
    i16x8.sub
    i32.const 7
    i16x8.shl
    local.tee 13
    local.get 3
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 13
    local.get 3
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.get 5
    local.get 15
    i16x8.add
    i32.const 7
    i16x8.shl
    i16x8.add
    v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
    i16x8.add
    i32.const 1
    i16x8.shr_u
    local.tee 3
    i16x8.add
    local.get 3
    local.get 6
    i16x8.sub
    local.tee 3
    local.get 4
    i32x4.extmul_low_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 3
    local.get 4
    i32x4.extmul_high_i16x8_s
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    i32.const 15
    i32x4.shr_u
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    i16x8.add
    v128.const i32x4 0x00800080 0x00800080 0x00800080 0x00800080
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11697
  ;; Initial table slot: 8981
  (func $fn_11697 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 12
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_3683
    local.get 0
    local.get 5
    i32.load offset=12
    i32.store
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11698
  ;; Initial table slot: 8966
  (func $fn_11698 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    i64.load align=4
    i64.store offset=16
    local.get 3
    call $fn_485
    local.set 2
    local.get 5
    local.get 5
    i64.load offset=16
    i64.store offset=8
    i32.const 0
    local.set 3
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 0
    i32.store offset=20
    local.get 1
    i32.load offset=72
    i32.load offset=4
    local.tee 7
    i32.const 1472
    i32.add
    i32.const 1
    local.get 6
    i32.const 20
    i32.add
    local.tee 8
    local.get 7
    i32.load offset=1468
    call_indirect (type 4)
    block  ;; label = @1
      local.get 6
      i32.load offset=20
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=72
      i32.load offset=4
      local.tee 9
      i32.const 192
      i32.add
      i32.const 36161
      local.get 7
      local.get 9
      i32.load offset=188
      call_indirect (type 4)
      local.get 1
      local.get 4
      local.get 1
      i32.load offset=72
      i32.load offset=84
      local.get 2
      i32.const 6
      i32.shl
      i32.add
      i32.load offset=200
      local.get 5
      i32.load offset=8
      local.get 5
      i32.load offset=12
      call $fn_6056
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=72
        i32.load offset=4
        local.tee 1
        i32.const 812
        i32.add
        i32.const 1
        local.get 8
        local.get 1
        i32.load offset=808
        call_indirect (type 4)
        br 1 (;@1;)
      end
      i32.const 200
      call $allocate_or_abort_207
      local.get 5
      i64.load offset=8 align=4
      local.set 10
      local.get 6
      i32.load offset=20
      local.set 7
      local.get 6
      i32.const 20
      i32.store offset=28
      local.get 6
      i32.const 79996
      i32.store offset=24
      local.get 6
      local.get 6
      i64.load offset=24 align=4
      i64.store offset=8
      local.get 1
      local.get 6
      i32.const 8
      i32.add
      call $fn_1260
      local.tee 3
      i32.const 0
      i32.store offset=156
      local.get 3
      i32.const 0
      i32.store8 offset=152
      local.get 3
      i32.const 0
      i32.store offset=148
      local.get 3
      local.get 10
      i64.store offset=140 align=4
      local.get 3
      i32.const 0
      i32.store8 offset=168
      local.get 3
      local.get 4
      i32.store offset=164
      local.get 3
      i32.const 2
      i32.store8 offset=160
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=172 align=4
      local.get 3
      i32.const 0
      i32.store8 offset=188
      local.get 3
      local.get 7
      i32.store offset=196
      local.get 3
      local.get 2
      i32.store offset=192
      local.get 3
      i32.const 1850716
      i32.store
      local.get 3
      i32.const 1
      call $fn_1830
    end
    local.get 5
    local.get 3
    i32.store offset=28
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    local.get 5
    i32.load offset=28
    i32.store
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 11699
  ;; Initial table slot: 8964
  (func $fn_11699 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 2
        call $fn_485
        call $fn_6044
        local.tee 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.load offset=72
        i32.load offset=84
        local.tee 5
        i32.load offset=104
        i32.ge_s
        br_if 1 (;@1;)
        local.get 5
        i32.load offset=100
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 2
        local.get 7
        local.get 3
        i64.load align=4
        local.tee 10
        i64.store offset=8
        local.get 7
        local.get 10
        i64.store offset=16
        i32.const 0
        local.set 3
        global.get 0
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
        local.get 5
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.load offset=72
        i32.load offset=4
        local.tee 6
        i32.const 1472
        i32.add
        i32.const 1
        local.get 5
        i32.const 20
        i32.add
        local.tee 8
        local.get 6
        i32.load offset=1468
        call_indirect (type 4)
        block  ;; label = @3
          local.get 5
          i32.load offset=20
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=72
          i32.load offset=4
          local.tee 9
          i32.const 192
          i32.add
          i32.const 36161
          local.get 6
          local.get 9
          i32.load offset=188
          call_indirect (type 4)
          block  ;; label = @4
            local.get 2
            i32.const 28
            i32.lt_u
            if  ;; label = @5
              local.get 2
              i32.const 2
              i32.shl
              i32.const 878348
              i32.add
              i32.load
              local.set 6
              local.get 4
              i32.const 2
              i32.ge_s
              if  ;; label = @6
                local.get 1
                local.get 4
                local.get 6
                local.get 7
                i32.load offset=8
                local.get 7
                i32.load offset=12
                call $fn_6056
                br_if 2 (;@4;)
                local.get 1
                i32.load offset=72
                i32.load offset=4
                local.tee 1
                i32.const 812
                i32.add
                i32.const 1
                local.get 8
                local.get 1
                i32.load offset=808
                call_indirect (type 4)
                br 3 (;@3;)
              end
              local.get 1
              i32.load offset=72
              local.tee 8
              i32.load offset=84
              i32.load8_u offset=171
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 8
                i32.load offset=4
                local.tee 3
                i32.const 2592
                i32.add
                i32.const 36161
                local.get 6
                local.get 7
                i32.load offset=8
                local.get 7
                i32.load offset=12
                local.get 3
                i32.load offset=2588
                call_indirect (type 9)
                br 2 (;@4;)
              end
              local.get 1
              call $fn_1583
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 8
              i32.const 2592
              i32.add
              i32.const 36161
              local.get 6
              local.get 7
              i32.load offset=8
              local.get 7
              i32.load offset=12
              local.get 8
              i32.load offset=2588
              call_indirect (type 9)
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 6
              i32.const 1572
              i32.add
              local.get 6
              i32.load offset=1568
              call_indirect (type 1)
              local.tee 6
              i32.const 1285
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.store8 offset=64
              end
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 1
              i32.const 812
              i32.add
              i32.const 1
              local.get 5
              i32.const 20
              i32.add
              local.get 1
              i32.load offset=808
              call_indirect (type 4)
              br 2 (;@3;)
            end
            unreachable
          end
          i32.const 200
          call $allocate_or_abort_207
          local.get 7
          i64.load offset=8 align=4
          local.set 10
          local.get 5
          i32.load offset=20
          local.set 6
          local.get 5
          i32.const 23
          i32.store offset=28
          local.get 5
          i32.const 51857
          i32.store offset=24
          local.get 5
          local.get 5
          i64.load offset=24 align=4
          i64.store offset=8
          local.get 1
          local.get 5
          i32.const 8
          i32.add
          call $fn_1260
          local.tee 3
          i32.const 0
          i32.store offset=156
          local.get 3
          i32.const 0
          i32.store8 offset=152
          local.get 3
          i32.const 0
          i32.store offset=148
          local.get 3
          local.get 10
          i64.store offset=140 align=4
          local.get 3
          i32.const 0
          i32.store8 offset=168
          local.get 3
          local.get 4
          i32.store offset=164
          local.get 3
          i32.const 1
          i32.store8 offset=160
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=172 align=4
          local.get 3
          i32.const 0
          i32.store8 offset=188
          local.get 3
          local.get 6
          i32.store offset=196
          local.get 3
          local.get 2
          i32.store offset=192
          local.get 3
          i32.const 1850716
          i32.store
          local.get 3
          i32.const 1
          call $fn_1830
        end
        local.get 7
        local.get 3
        i32.store offset=28
        local.get 5
        i32.const 32
        i32.add
        global.set 0
        local.get 0
        local.get 7
        i32.load offset=28
        i32.store
      end
      local.get 7
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
