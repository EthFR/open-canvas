  ;; Function 9200
  ;; Public source: SkRuntimeImageFilter::~SkRuntimeImageFilter() | match: likely
  ;; Initial table slot: 3552
  (func $fn_9200 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=76
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_209
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=80
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 44
    i32.add
    call $fn_5159
    local.get 0
    call $fn_1113
    call $free)
  ;; Function 9201
  ;; Public source: SkRuntimeImageFilter::~SkRuntimeImageFilter() | src/effects/imagefilters/SkRuntimeImageFilter.cpp | match: exact
  ;; Initial table slot: 3551
  (func $fn_9201 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=76
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_209
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=80
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 44
    i32.add
    call $fn_5159
    local.get 0
    call $fn_1113)
  ;; Function 9202
  ;; Public source: SkRuntimeImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkRuntimeImageFilter.cpp | match: exact
  ;; Initial table slot: 3556
  (func $fn_9202 (type 4) (param i32 i32 i32)
    (local f32)
    local.get 1
    i32.load8_u offset=88
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_3323
      local.get 0
      local.get 0
      f32.load
      local.get 1
      f32.load offset=84
      local.tee 3
      f32.sub
      f32.store
      local.get 0
      local.get 0
      f32.load offset=4
      local.get 3
      f32.sub
      f32.store offset=4
      local.get 0
      local.get 3
      local.get 0
      f32.load offset=8
      f32.add
      f32.store offset=8
      local.get 0
      local.get 3
      local.get 0
      f32.load offset=12
      f32.add
      f32.store offset=12
      return
    end
    local.get 0
    v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
    v128.store align=4)
  ;; Function 9203
  ;; Public source: SkRuntimeImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkRuntimeImageFilter.cpp | match: exact
  ;; Initial table slot: 3561
  (func $fn_9203 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=88
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        block (result i64)  ;; label = @3
          local.get 1
          i32.load offset=24
          local.tee 6
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=48 align=8
            i64.const 0
            br 1 (;@3;)
          end
          local.get 4
          local.get 3
          i32.load offset=16
          i32.store offset=40
          local.get 4
          local.get 3
          v128.load align=4
          v128.store offset=24 align=8
          local.get 4
          i32.const 88
          i32.add
          local.get 1
          i32.const 0
          local.get 2
          local.get 4
          i32.const 24
          i32.add
          call $fn_665
          block  ;; label = @4
            local.get 4
            i32.load8_u offset=104
            local.tee 5
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 4
              v128.load offset=88 align=4
              v128.store offset=48 align=8
              br 1 (;@4;)
            end
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=48 align=8
          end
          local.get 5
          i32.const 1
          i32.xor
          local.set 7
          local.get 6
          i32.const 1
          i32.ne
          if  ;; label = @4
            i32.const 1
            local.set 5
            loop  ;; label = @5
              local.get 4
              local.get 3
              i32.load offset=16
              i32.store offset=16
              local.get 4
              local.get 3
              v128.load align=4
              v128.store align=8
              local.get 4
              i32.const 88
              i32.add
              local.get 1
              local.get 5
              local.get 2
              local.get 4
              call $fn_665
              block  ;; label = @6
                local.get 4
                i32.load8_u offset=104
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  v128.load offset=88 align=4
                  v128.store offset=64 align=8
                  br 1 (;@6;)
                end
                local.get 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=64 align=8
                i32.const 1
                local.set 7
              end
              local.get 4
              i32.const 48
              i32.add
              local.get 4
              i32.const -64
              i32.sub
              call $fn_576
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          local.get 4
          i64.load32_s offset=56
          local.set 8
          local.get 4
          i64.load32_s offset=52
          local.set 10
          local.get 4
          i64.load32_s offset=48
          local.set 12
          local.get 4
          i64.load32_s offset=60
        end
        local.set 11
        local.get 4
        local.get 1
        i32.load offset=84
        local.tee 1
        i32.store offset=84
        local.get 4
        local.get 1
        i32.store offset=80
        local.get 2
        f32.load offset=64
        local.set 13
        local.get 2
        f32.load offset=80
        local.set 14
        local.get 2
        f32.load offset=112
        local.set 15
        local.get 2
        f32.load offset=68
        local.set 16
        local.get 2
        f32.load offset=84
        local.set 17
        local.get 2
        f32.load offset=116
        local.set 18
        local.get 2
        f32.load offset=76
        local.set 19
        local.get 2
        f32.load offset=92
        local.set 20
        local.get 2
        f32.load offset=124
        local.set 21
        local.get 4
        i32.const 128
        i32.store offset=124
        local.get 4
        local.get 21
        f32.store offset=120
        local.get 4
        local.get 20
        f32.store offset=116
        local.get 4
        local.get 19
        f32.store offset=112
        local.get 4
        local.get 18
        f32.store offset=108
        local.get 4
        local.get 17
        f32.store offset=104
        local.get 4
        local.get 16
        f32.store offset=100
        local.get 4
        local.get 15
        f32.store offset=96
        local.get 4
        local.get 14
        f32.store offset=92
        local.get 4
        local.get 13
        f32.store offset=88
        local.get 4
        i32.const -64
        i32.sub
        local.tee 1
        local.get 4
        i32.const 80
        i32.add
        local.get 4
        i32.const 88
        i32.add
        local.tee 2
        call $fn_667
        local.get 2
        local.get 1
        call $fn_963
        local.get 4
        i32.load offset=88
        local.set 1
        local.get 4
        i32.load offset=92
        local.set 2
        local.get 0
        i32.const 1
        i32.store8 offset=16
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 11
        i32.const 0
        local.get 2
        i32.sub
        i64.extend_i32_s
        local.tee 11
        i64.sub
        local.tee 9
        local.get 9
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 9
        local.get 9
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=12
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 8
        i32.const 0
        local.get 1
        i32.sub
        i64.extend_i32_s
        local.tee 8
        i64.sub
        local.tee 9
        local.get 9
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 9
        local.get 9
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=8
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 10
        local.get 11
        i64.add
        local.tee 10
        local.get 10
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 10
        local.get 10
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=4
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 8
        local.get 12
        i64.add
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
        i64.store32
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=16
      local.get 0
      i32.const 0
      i32.store8
    end
    local.get 4
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9204
  ;; Public source: SkRuntimeImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkRuntimeImageFilter.cpp | match: exact
  ;; Initial table slot: 3560
  (func $fn_9204 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      local.tee 7
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 3
      i64.load32_s
      local.set 9
      local.get 3
      i64.load32_s offset=4
      local.set 10
      local.get 3
      i64.load32_s offset=8
      local.set 11
      local.get 3
      i64.load32_s offset=12
      local.set 12
      local.get 5
      local.get 1
      i32.load offset=84
      local.tee 3
      i32.store offset=76
      local.get 5
      local.get 3
      i32.store offset=72
      local.get 2
      f32.load offset=64
      local.set 13
      local.get 2
      f32.load offset=80
      local.set 14
      local.get 2
      f32.load offset=112
      local.set 15
      local.get 2
      f32.load offset=68
      local.set 16
      local.get 2
      f32.load offset=84
      local.set 17
      local.get 2
      f32.load offset=116
      local.set 18
      local.get 2
      f32.load offset=76
      local.set 19
      local.get 2
      f32.load offset=92
      local.set 20
      local.get 2
      f32.load offset=124
      local.set 21
      local.get 5
      i32.const 128
      i32.store offset=124
      local.get 5
      local.get 21
      f32.store offset=120
      local.get 5
      local.get 20
      f32.store offset=116
      local.get 5
      local.get 19
      f32.store offset=112
      local.get 5
      local.get 18
      f32.store offset=108
      local.get 5
      local.get 17
      f32.store offset=104
      local.get 5
      local.get 16
      f32.store offset=100
      local.get 5
      local.get 15
      f32.store offset=96
      local.get 5
      local.get 14
      f32.store offset=92
      local.get 5
      local.get 13
      f32.store offset=88
      local.get 5
      i32.const 80
      i32.add
      local.tee 3
      local.get 5
      i32.const 72
      i32.add
      local.get 5
      i32.const 88
      i32.add
      local.tee 6
      call $fn_667
      local.get 6
      local.get 3
      call $fn_963
      local.get 5
      i64.const -2147483647
      i64.const 2147483647
      local.get 12
      i32.const 0
      local.get 5
      i32.load offset=92
      i32.sub
      i64.extend_i32_s
      local.tee 12
      i64.sub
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
      i64.store32 offset=68
      local.get 5
      i64.const -2147483647
      i64.const 2147483647
      local.get 11
      i32.const 0
      local.get 5
      i32.load offset=88
      i32.sub
      i64.extend_i32_s
      local.tee 11
      i64.sub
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
      i64.store32 offset=64
      local.get 5
      i64.const -2147483647
      i64.const 2147483647
      local.get 10
      local.get 12
      i64.add
      local.tee 10
      local.get 10
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 10
      local.get 10
      i64.const -2147483647
      i64.le_s
      select
      i64.store32 offset=60
      local.get 5
      i64.const -2147483647
      i64.const 2147483647
      local.get 9
      local.get 11
      i64.add
      local.tee 9
      local.get 9
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 9
      local.get 9
      i64.const -2147483647
      i64.le_s
      select
      i64.store32 offset=56
      local.get 5
      local.get 4
      i32.load offset=16
      i32.store offset=48
      local.get 5
      local.get 4
      v128.load align=4
      v128.store offset=32 align=8
      local.get 0
      local.get 1
      i32.const 0
      local.get 2
      local.get 5
      i32.const 56
      i32.add
      local.get 5
      i32.const 32
      i32.add
      call $fn_666
      i32.const 1
      local.set 3
      local.get 7
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        local.get 4
        i32.load offset=16
        i32.store offset=24
        local.get 5
        local.get 4
        v128.load align=4
        v128.store offset=8 align=8
        local.get 5
        i32.const 88
        i32.add
        local.tee 6
        local.get 1
        local.get 3
        local.get 2
        local.get 5
        i32.const 56
        i32.add
        local.get 5
        i32.const 8
        i32.add
        call $fn_666
        local.get 0
        local.get 6
        call $fn_576
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9205
  ;; Initial table slot: 3559
  (func $fn_9205 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 832
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=24
    local.set 8
    local.get 2
    i64.load32_s offset=196
    local.set 16
    local.get 2
    i64.load32_s offset=200
    local.set 15
    local.get 2
    i64.load32_s offset=204
    local.get 2
    i64.load32_s offset=208
    local.get 3
    local.get 1
    i32.load offset=84
    local.tee 4
    i32.store offset=660
    local.get 3
    local.get 4
    i32.store offset=656
    local.get 2
    f32.load offset=68
    local.set 19
    local.get 2
    f32.load offset=84
    local.set 20
    local.get 2
    f32.load offset=116
    local.set 21
    local.get 2
    f32.load offset=72
    local.set 22
    local.get 2
    f32.load offset=88
    local.set 23
    local.get 2
    f32.load offset=120
    local.set 24
    local.get 2
    f32.load offset=80
    local.set 25
    local.get 2
    f32.load offset=96
    local.set 26
    local.get 2
    f32.load offset=128
    local.set 27
    local.get 3
    i32.const 128
    i32.store offset=376
    local.get 3
    local.get 27
    f32.store offset=372
    local.get 3
    local.get 26
    f32.store offset=368
    local.get 3
    local.get 25
    f32.store offset=364
    local.get 3
    local.get 24
    f32.store offset=360
    local.get 3
    local.get 23
    f32.store offset=356
    local.get 3
    local.get 22
    f32.store offset=352
    local.get 3
    local.get 21
    f32.store offset=348
    local.get 3
    local.get 20
    f32.store offset=344
    local.get 3
    local.get 19
    f32.store offset=340
    local.get 3
    i32.const 160
    i32.add
    local.tee 4
    local.get 3
    i32.const 656
    i32.add
    local.get 3
    i32.const 340
    i32.add
    local.tee 5
    call $fn_667
    local.get 5
    local.get 4
    call $fn_963
    i32.const 0
    local.get 3
    i32.load offset=344
    i32.sub
    i64.extend_i32_s
    local.tee 17
    i64.sub
    local.set 14
    i32.const 0
    local.get 3
    i32.load offset=340
    i32.sub
    i64.extend_i32_s
    local.tee 18
    i64.sub
    local.set 13
    local.get 2
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=340
    local.get 3
    i32.const 344
    i32.add
    local.get 2
    i32.const 4
    i32.add
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=552
    local.get 3
    i32.const 556
    i32.add
    local.get 2
    i32.const 216
    i32.add
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    i64.const -2147483647
    i64.const 2147483647
    local.get 13
    local.get 13
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 13
    local.get 13
    i64.const -2147483647
    i64.le_s
    select
    i32.wrap_i64
    local.set 4
    i64.const -2147483647
    i64.const 2147483647
    local.get 16
    local.get 18
    i64.add
    local.tee 13
    local.get 13
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 13
    local.get 13
    i64.const -2147483647
    i64.le_s
    select
    i32.wrap_i64
    local.set 7
    local.get 3
    local.get 5
    i32.store offset=628
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=632 align=4
    local.get 2
    i32.load offset=308
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 5
    i32.store offset=648
    local.get 2
    i32.load offset=312
    local.set 5
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 14
    local.get 14
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 14
    local.get 14
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=548
    local.get 3
    local.get 4
    i32.store offset=544
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 15
    local.get 17
    i64.add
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
    i64.store32 offset=540
    local.get 3
    local.get 7
    i32.store offset=536
    local.get 3
    local.get 5
    i32.store offset=652
    local.get 3
    i32.const 160
    i32.add
    local.get 2
    call $fn_1214
    local.set 9
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=144 align=8
    local.get 8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 536
      i32.add
      local.set 7
      local.get 9
      i32.const 148
      i32.add
      local.set 10
      local.get 3
      i32.const 776
      i32.add
      local.set 4
      local.get 3
      i32.const 52
      i32.add
      local.set 12
      local.get 3
      i32.const 660
      i32.add
      local.set 11
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 3
        i32.const 48
        i32.add
        local.get 1
        local.get 5
        local.get 3
        i32.const 340
        i32.add
        call $fn_716
        local.get 3
        local.get 3
        v128.load offset=128 align=4
        v128.store offset=656 align=8
        local.get 3
        i32.const 144
        i32.add
        local.get 3
        i32.const 656
        i32.add
        call $fn_576
        local.get 3
        local.get 3
        v128.load offset=536 align=4
        v128.store offset=816 align=8
        local.get 3
        i32.load offset=48
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 6
        i32.store offset=656
        local.get 11
        local.get 12
        i32.const 72
        memory.copy
        local.get 3
        i32.load offset=124
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 6
        i32.store offset=732
        local.get 3
        local.get 3
        v128.load offset=128 align=4
        v128.store offset=736 align=4
        local.get 3
        local.get 3
        v128.load offset=816 align=8
        v128.store offset=752 align=4
        local.get 3
        i32.const 2
        i32.store offset=772
        local.get 3
        i32.const 1
        i32.store8 offset=768
        local.get 3
        i32.const 362388
        v128.load align=4
        v128.store offset=776 align=4
        local.get 3
        i32.const 362404
        i64.load align=4
        i64.store offset=792 align=4
        local.get 10
        local.get 3
        i32.const 656
        i32.add
        call $fn_1032
        block  ;; label = @3
          local.get 3
          i32.load offset=732
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=656
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=124
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=48
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block (result i32)  ;; label = @1
      local.get 1
      i32.load8_u offset=88
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 6
        i32.const 0
        br 1 (;@1;)
      end
      local.get 3
      i64.load32_s offset=148
      local.set 14
      local.get 3
      i64.load32_s offset=152
      local.set 13
      local.get 3
      i64.load32_s offset=156
      local.set 16
      local.get 3
      i64.load32_s offset=144
      local.set 15
      local.get 3
      local.get 1
      i32.load offset=84
      local.tee 4
      i32.store offset=820
      local.get 3
      local.get 4
      i32.store offset=816
      local.get 2
      f32.load offset=68
      local.set 19
      local.get 2
      f32.load offset=84
      local.set 20
      local.get 2
      f32.load offset=116
      local.set 21
      local.get 2
      f32.load offset=72
      local.set 22
      local.get 2
      f32.load offset=88
      local.set 23
      local.get 2
      f32.load offset=120
      local.set 24
      local.get 2
      f32.load offset=80
      local.set 25
      local.get 2
      f32.load offset=96
      local.set 26
      local.get 2
      f32.load offset=128
      local.set 27
      local.get 3
      i32.const 128
      i32.store offset=692
      local.get 3
      local.get 27
      f32.store offset=688
      local.get 3
      local.get 26
      f32.store offset=684
      local.get 3
      local.get 25
      f32.store offset=680
      local.get 3
      local.get 24
      f32.store offset=676
      local.get 3
      local.get 23
      f32.store offset=672
      local.get 3
      local.get 22
      f32.store offset=668
      local.get 3
      local.get 21
      f32.store offset=664
      local.get 3
      local.get 20
      f32.store offset=660
      local.get 3
      local.get 19
      f32.store offset=656
      local.get 3
      i32.const 48
      i32.add
      local.tee 2
      local.get 3
      i32.const 816
      i32.add
      local.get 3
      i32.const 656
      i32.add
      local.tee 4
      call $fn_667
      local.get 4
      local.get 2
      call $fn_963
      i64.const -2147483647
      i64.const 2147483647
      local.get 15
      i32.const 0
      local.get 3
      i32.load offset=656
      i32.sub
      i64.extend_i32_s
      local.tee 17
      i64.add
      local.tee 15
      local.get 15
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 15
      local.get 15
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.tee 6
      i32.const 8
      i32.shr_u
      local.set 5
      i64.const -2147483647
      i64.const 2147483647
      local.get 16
      i32.const 0
      local.get 3
      i32.load offset=660
      i32.sub
      i64.extend_i32_s
      local.tee 16
      i64.sub
      local.tee 15
      local.get 15
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 15
      local.get 15
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.set 7
      i64.const -2147483647
      i64.const 2147483647
      local.get 13
      local.get 17
      i64.sub
      local.tee 13
      local.get 13
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 13
      local.get 13
      i64.const -2147483647
      i64.le_s
      select
      i32.wrap_i64
      local.set 2
      i64.const -2147483647
      i64.const 2147483647
      local.get 14
      local.get 16
      i64.add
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
      local.set 4
      i32.const 1
    end
    local.set 10
    local.get 3
    local.get 2
    i32.store offset=56
    local.get 3
    i32.const -64
    i32.sub
    local.tee 2
    local.get 10
    i32.store8
    local.get 3
    local.get 7
    i32.store offset=60
    local.get 3
    local.get 3
    i64.load offset=56
    i64.store offset=32
    local.get 3
    local.get 2
    i32.load
    i32.store offset=40
    local.get 3
    local.get 4
    i32.store offset=52
    local.get 3
    local.get 6
    i32.store8 offset=48
    local.get 3
    local.get 5
    i32.store16 offset=49 align=1
    local.get 3
    local.get 5
    i32.const 16
    i32.shr_u
    i32.store8 offset=51
    local.get 3
    local.get 3
    i64.load offset=48
    i64.store offset=24
    local.get 3
    i32.const 816
    i32.add
    local.get 9
    local.get 3
    i32.const 24
    i32.add
    call $fn_1504
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=824
          local.get 3
          i32.load offset=816
          i32.gt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=828
            local.get 3
            i32.load offset=820
            i32.gt_s
            br_if 1 (;@3;)
          end
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 3
          i32.store offset=32
          local.get 0
          i32.const 362388
          i64.load align=4
          i64.store offset=8 align=4
          local.get 0
          i32.const 362396
          v128.load align=4
          v128.store offset=16 align=4
          local.get 3
          i64.const 69784829952
          i64.store offset=688
          local.get 3
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=672
          local.get 3
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=656
          local.get 3
          i32.const 656
          i32.add
          local.tee 1
          f32.const 0x0p+0 (;=0;)
          f32.const 0x0p+0 (;=0;)
          call $fn_292
          local.get 0
          local.get 3
          i64.load offset=688
          i64.store offset=68 align=4
          local.get 0
          local.get 3
          v128.load offset=672
          v128.store offset=52 align=4
          local.get 0
          local.get 3
          v128.load offset=656
          v128.store offset=36 align=4
          local.get 0
          i32.const 0
          i32.store offset=76
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=656 align=8
          local.get 0
          i32.const 80
          i32.add
          local.get 0
          i32.const 36
          i32.add
          local.get 1
          call $fn_583
          br 1 (;@2;)
        end
        local.get 3
        i32.const 808
        i32.add
        local.get 9
        local.get 3
        i32.const 816
        i32.add
        i32.const 1
        call $fn_1505
        local.get 1
        i32.const 40
        i32.add
        local.set 7
        local.get 3
        i32.load offset=812
        local.set 6
        local.get 3
        i32.load offset=808
        local.set 10
        local.get 1
        i32.const 1
        i32.atomic.rmw8.xchg_u offset=40
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 7
          call $fn_435
        end
        i32.const 0
        local.set 5
        block  ;; label = @3
          local.get 8
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 3
            i32.const 804
            i32.add
            local.get 1
            i32.const 44
            i32.add
            call $fn_965
            br 1 (;@3;)
          end
          local.get 1
          i32.const 44
          i32.add
          local.set 12
          loop  ;; label = @4
            local.get 5
            local.get 6
            i32.eq
            br_if 3 (;@1;)
            local.get 10
            local.get 5
            i32.const 2
            i32.shl
            local.tee 4
            i32.add
            i32.load
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 5
            local.get 1
            i32.load offset=76
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=44
            local.set 11
            local.get 3
            local.get 1
            i32.load offset=72
            local.get 4
            i32.add
            i32.load
            i32.const 8
            i32.add
            local.tee 4
            call $fn_218
            i32.store offset=660
            local.get 3
            local.get 4
            i32.store offset=656
            local.get 3
            local.get 3
            i64.load offset=656 align=4
            i64.store offset=16
            block  ;; label = @5
              block  ;; label = @6
                local.get 11
                local.get 3
                i32.const 16
                i32.add
                call $fn_719
                local.tee 4
                if  ;; label = @7
                  local.get 1
                  i32.load offset=52
                  local.get 4
                  i32.load offset=12
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 11
                  i32.load
                  local.set 4
                  local.get 11
                  local.get 2
                  i32.store
                  local.get 4
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                local.tee 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
              end
              local.get 4
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          i32.const 804
          i32.add
          local.get 12
          call $fn_965
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 5
            local.get 1
            i32.load offset=76
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=44
            local.set 2
            local.get 3
            local.get 1
            i32.load offset=72
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 8
            i32.add
            local.tee 4
            call $fn_218
            i32.store offset=660
            local.get 3
            local.get 4
            i32.store offset=656
            local.get 3
            local.get 3
            i64.load offset=656 align=4
            i64.store offset=8
            block  ;; label = @5
              local.get 2
              local.get 3
              i32.const 8
              i32.add
              call $fn_719
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=52
              local.get 2
              i32.load offset=12
              i32.const 2
              i32.shl
              i32.add
              local.tee 4
              i32.load
              local.set 2
              local.get 4
              i32.const 0
              i32.store
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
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
        local.get 7
        i32.const 0
        i32.atomic.store8
        local.get 0
        local.get 9
        local.get 3
        i32.const 804
        i32.add
        local.get 3
        i32.const 816
        i32.add
        i32.const 1
        call $fn_1503
        local.get 3
        i32.load offset=804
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
      local.get 9
      call $fn_1213
      block  ;; label = @2
        local.get 3
        i32.load offset=648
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
        call $free
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=628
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
      block  ;; label = @2
        local.get 3
        i32.load offset=552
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
      block  ;; label = @2
        local.get 3
        i32.load offset=340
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
      local.get 3
      i32.const 832
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9206
  ;; Initial table slot: 3555
  (func $fn_9206 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    call $fn_859
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=40
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 40
      i32.add
      call $fn_435
    end
    local.get 3
    local.get 0
    i32.load offset=44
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
    i32.store offset=24
    local.get 3
    local.get 2
    call $fn_218
    i32.store offset=28
    local.get 1
    i32.load
    i32.load offset=40
    local.set 2
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    local.get 2
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
      local.get 1
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=16
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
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
    i32.load offset=76
    local.tee 4
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 2
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.load
        i32.const 8
        i32.add
        local.tee 5
        i32.store offset=16
        local.get 3
        local.get 5
        call $fn_218
        i32.store offset=20
        local.get 1
        i32.load
        i32.load offset=40
        local.set 5
        local.get 3
        local.get 3
        i64.load offset=16 align=4
        i64.store
        local.get 1
        local.get 3
        local.get 5
        call_indirect (type 2)
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=52
    local.tee 4
    local.get 0
    i32.load offset=56
    i32.ne
    if  ;; label = @1
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 4
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=56
        local.get 0
        i32.load offset=52
        local.tee 4
        i32.sub
        i32.const 2
        i32.shr_s
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.atomic.store8 offset=40
    local.get 1
    local.get 0
    f32.load offset=84
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load8_u offset=88
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9207
  ;; Initial table slot: 3550
  (func $fn_9207 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f32 v128)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store8 offset=192
    local.get 3
    i32.const 0
    i32.store8 offset=176
    local.get 3
    i64.const 17179869184
    i64.store offset=208 align=4
    local.get 3
    local.get 3
    i32.const 196
    i32.add
    i32.store offset=204
    block  ;; label = @1
      local.get 3
      i32.const 176
      i32.add
      local.get 1
      i32.const -1
      call $fn_644
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.load8_u offset=192
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=96
      i32.eqz
      if  ;; label = @2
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
      end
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
      local.get 3
      i32.const 172
      i32.add
      local.tee 2
      i32.const 1853300
      i32.store
      local.get 1
      local.get 2
      local.tee 11
      call $fn_1726
      local.get 3
      i32.const 168
      i32.add
      i32.const 2754
      local.get 3
      i32.const 164
      i32.add
      local.get 2
      call $fn_234
      local.tee 2
      call $fn_2525
      local.get 2
      call $fn_209
      drop
      local.get 3
      i32.load offset=168
      i32.eqz
      if  ;; label = @2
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
        local.get 3
        i32.const 160
        i32.add
        local.get 1
        call $fn_905
        local.get 3
        i32.load offset=160
        i32.load offset=16
        local.get 3
        i32.load offset=168
        call $fn_361
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
        end
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i64.const 34359738368
          i64.store offset=152 align=4
          local.get 3
          local.get 3
          i32.const 116
          i32.add
          i32.store offset=148
          local.get 3
          i64.const 34359738368
          i64.store offset=108 align=4
          local.get 3
          local.get 3
          i32.const 88
          i32.add
          i32.store offset=104
          local.get 3
          i32.load offset=208
          local.set 6
          global.get 0
          i32.const 32
          i32.sub
          local.tee 7
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 148
                i32.add
                local.tee 2
                i32.load offset=4
                local.tee 4
                local.get 6
                i32.lt_s
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 4
                    local.get 2
                    i32.load offset=8
                    i32.const 1
                    i32.shr_u
                    local.get 6
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const 536870912
                    i32.ge_u
                    if  ;; label = @9
                      call $fn_230
                      local.get 2
                      i32.load offset=4
                      local.set 4
                    end
                    local.get 7
                    i64.const 536870911
                    i64.store offset=24
                    local.get 7
                    i32.const 8
                    i32.store offset=16
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 7
                    i32.const 16
                    i32.add
                    local.get 4
                    local.get 6
                    i32.add
                    f64.const 0x1p+0 (;=1;)
                    call $fn_220
                    local.get 7
                    i32.load offset=12
                    local.set 10
                    local.get 7
                    i32.load offset=8
                    local.set 4
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=4
                      i32.const 3
                      i32.shl
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 2
                      i32.load
                      local.get 8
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
                    local.get 4
                    i32.store
                    local.get 2
                    local.get 10
                    i32.const 2
                    i32.shr_u
                    i32.const 1
                    i32.or
                    i32.store offset=8
                    local.get 2
                    i32.load offset=4
                    local.set 4
                  end
                  local.get 2
                  local.get 6
                  local.get 4
                  i32.sub
                  local.tee 2
                  call $fn_470
                  local.get 2
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 3
                  i32.shl
                  local.tee 2
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 0
                  local.get 2
                  memory.fill
                  br 1 (;@6;)
                end
                local.get 4
                local.get 6
                i32.le_s
                br_if 0 (;@6;)
                local.get 4
                local.get 6
                i32.const -1
                i32.xor
                i32.add
                local.get 4
                local.get 4
                i32.const 31
                i32.shr_s
                i32.const -1
                i32.xor
                i32.and
                i32.ge_u
                br_if 1 (;@5;)
                local.get 2
                local.get 6
                i32.store offset=4
              end
              local.get 7
              i32.const 32
              i32.add
              global.set 0
              br 1 (;@4;)
            end
            unreachable
          end
          local.get 3
          i32.load offset=208
          local.set 4
          global.get 0
          i32.const 32
          i32.sub
          local.tee 7
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 104
                i32.add
                local.tee 6
                i32.load offset=4
                local.tee 2
                local.get 4
                i32.lt_s
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 2
                    local.get 6
                    i32.load offset=8
                    i32.const 1
                    i32.shr_u
                    local.get 4
                    i32.ge_s
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const 1073741824
                    i32.ge_u
                    if  ;; label = @9
                      call $fn_230
                      local.get 6
                      i32.load offset=4
                      local.set 2
                    end
                    local.get 7
                    i64.const 1073741823
                    i64.store offset=24
                    local.get 7
                    i32.const 4
                    i32.store offset=16
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 7
                    i32.const 16
                    i32.add
                    local.get 2
                    local.get 4
                    i32.add
                    f64.const 0x1p+0 (;=1;)
                    call $fn_220
                    local.get 7
                    i32.load offset=12
                    local.set 10
                    local.get 7
                    i32.load offset=8
                    local.set 2
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=4
                      i32.const 2
                      i32.shl
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 6
                      i32.load
                      local.get 8
                      memory.copy
                    end
                    local.get 6
                    i32.load8_u offset=8
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 6
                      i32.load
                      call $free_if_nonzero_208
                    end
                    local.get 6
                    local.get 2
                    i32.store
                    local.get 6
                    local.get 10
                    i32.const 1
                    i32.shr_u
                    i32.const 1
                    i32.or
                    i32.store offset=8
                    local.get 6
                    i32.load offset=4
                    local.set 2
                  end
                  local.get 6
                  local.get 4
                  local.get 2
                  i32.sub
                  local.tee 2
                  call $fn_408
                  local.set 6
                  local.get 2
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 4
                  loop  ;; label = @8
                    local.get 6
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 1853300
                    i32.store
                    local.get 4
                    i32.const 1
                    i32.add
                    local.tee 4
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 2
                local.get 4
                i32.le_s
                br_if 0 (;@6;)
                local.get 4
                local.get 2
                i32.sub
                local.set 8
                local.get 2
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  i32.const 0
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 2
                  local.get 4
                  i32.lt_s
                  br_if 2 (;@5;)
                  local.get 6
                  i32.load
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.tee 4
                  i32.const 2
                  i32.shl
                  i32.add
                  call $fn_209
                  drop
                  local.get 4
                  local.get 8
                  local.get 6
                  i32.load offset=4
                  local.tee 2
                  i32.add
                  local.tee 10
                  i32.gt_s
                  br_if 0 (;@7;)
                end
                local.get 6
                local.get 10
                i32.store offset=4
              end
              local.get 7
              i32.const 32
              i32.add
              global.set 0
              br 1 (;@4;)
            end
            unreachable
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=208
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 3
                i32.load offset=108
                i32.ge_s
                br_if 2 (;@4;)
                local.get 1
                local.get 5
                i32.const 2
                i32.shl
                local.tee 2
                local.get 3
                i32.load offset=104
                i32.add
                call $fn_1726
                local.get 5
                local.get 3
                i32.load offset=108
                i32.ge_s
                br_if 2 (;@4;)
                local.get 5
                local.get 3
                i32.load offset=152
                i32.ge_s
                br_if 2 (;@4;)
                local.get 3
                i32.load offset=148
                local.get 5
                i32.const 3
                i32.shl
                i32.add
                local.tee 4
                local.get 3
                i32.load offset=104
                local.get 2
                i32.add
                i32.load
                i32.const 8
                i32.add
                local.tee 2
                call $fn_218
                i32.store offset=4
                local.get 4
                local.get 2
                i32.store
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 3
                i32.load offset=208
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.load offset=168
            local.set 2
            local.get 3
            i32.const 0
            i32.store offset=168
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 2
            i32x4.replace_lane 0
            v128.load32_lane offset=160 1
            local.set 15
            local.get 3
            i32.const 0
            i32.store offset=160
            local.get 2
            i32.load offset=52
            local.set 4
            local.get 2
            i32.load offset=48
            local.set 5
            local.get 3
            i32.const 0
            i32.store offset=80
            local.get 3
            local.get 15
            v128.store offset=64
            block  ;; label = @5
              local.get 4
              local.get 5
              i32.eq
              br_if 0 (;@5;)
              local.get 4
              local.get 5
              i32.sub
              local.tee 4
              i32.const 4
              i32.shr_s
              local.tee 6
              i32.const 1073741824
              i32.lt_u
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.const 2
                i32.shr_s
                local.tee 4
                call $allocate_or_abort_207
                local.tee 5
                i32.store offset=72
                local.get 3
                local.get 5
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=80
                local.get 4
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  local.get 4
                  memory.fill
                end
                local.get 3
                local.get 4
                local.get 5
                i32.add
                i32.store offset=76
                local.get 2
                i32.load offset=48
                local.tee 5
                local.get 2
                i32.load offset=52
                local.tee 6
                i32.eq
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 5
                  i64.load align=4
                  local.set 12
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 5
                            i32.load offset=8
                            br_table 2 (;@10;) 1 (;@11;) 0 (;@12;) 4 (;@8;)
                          end
                          local.get 1
                          i32.const 1
                          call $fn_459
                          local.set 4
                          local.get 3
                          local.get 12
                          i64.store offset=24
                          local.get 3
                          local.get 12
                          i64.store offset=216
                          local.get 3
                          i32.load offset=64
                          local.get 3
                          i32.const 24
                          i32.add
                          call $fn_719
                          local.tee 2
                          if  ;; label = @12
                            local.get 3
                            i32.load offset=72
                            local.get 2
                            i32.load offset=12
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 7
                            i32.load
                            local.set 2
                            local.get 7
                            local.get 4
                            i32.store
                            local.get 2
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 2
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.eq
                            br_if 3 (;@9;)
                            br 4 (;@8;)
                          end
                          local.get 4
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 4
                          local.tee 2
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.eq
                          br_if 2 (;@9;)
                          br 3 (;@8;)
                        end
                        local.get 1
                        i32.const 0
                        call $fn_459
                        local.set 4
                        local.get 3
                        local.get 12
                        i64.store offset=32
                        local.get 3
                        local.get 12
                        i64.store offset=216
                        local.get 3
                        i32.load offset=64
                        local.get 3
                        i32.const 32
                        i32.add
                        call $fn_719
                        local.tee 2
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=72
                          local.get 2
                          i32.load offset=12
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 7
                          i32.load
                          local.set 2
                          local.get 7
                          local.get 4
                          i32.store
                          local.get 2
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 2
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.eq
                          br_if 2 (;@9;)
                          br 3 (;@8;)
                        end
                        local.get 4
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 4
                        local.tee 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.eq
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 1
                      i32.const 7
                      call $fn_459
                      local.set 4
                      local.get 3
                      local.get 12
                      i64.store offset=40
                      local.get 3
                      local.get 12
                      i64.store offset=216
                      local.get 3
                      i32.load offset=64
                      local.get 3
                      i32.const 40
                      i32.add
                      call $fn_719
                      local.tee 2
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=72
                        local.get 2
                        i32.load offset=12
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 7
                        i32.load
                        local.set 2
                        local.get 7
                        local.get 4
                        i32.store
                        local.get 2
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.eq
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 4
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 4
                      local.tee 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 6
                  local.get 5
                  i32.const 16
                  i32.add
                  local.tee 5
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              call $fn_225
              unreachable
            end
            block  ;; label = @5
              local.get 1
              i32.load offset=24
              i32.const 1
              i32.sub
              i32.const 96
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              call $fn_293
              local.set 14
              local.get 1
              i32.load offset=24
              i32.const 1
              i32.sub
              i32.const 109
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              call $fn_541
              local.set 9
            end
            local.get 0
            local.get 1
            i32.load8_u offset=97
            if (result i32)  ;; label = @5
              i32.const 0
            else
              local.get 3
              local.get 3
              i64.load offset=148 align=4
              local.tee 12
              i64.store offset=56 align=4
              local.get 3
              local.get 3
              i64.load offset=204 align=4
              local.tee 13
              i64.store offset=48 align=4
              local.get 3
              local.get 12
              i64.store offset=16
              local.get 3
              local.get 13
              i64.store offset=8
              local.get 3
              i32.const -64
              i32.sub
              local.set 2
              i32.const 0
              local.set 5
              i32.const 0
              local.set 1
              global.get 0
              i32.const 48
              i32.sub
              local.tee 4
              global.set 0
              block  ;; label = @6
                local.get 14
                f32.const 0x0p+0 (;=0;)
                f32.lt
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=20
                local.tee 6
                local.get 3
                i32.load offset=12
                i32.ne
                br_if 0 (;@6;)
                local.get 6
                if  ;; label = @7
                  local.get 3
                  i32.load offset=16
                  local.set 7
                  loop  ;; label = @8
                    local.get 7
                    local.get 5
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load align=4
                    local.tee 12
                    i64.const 4294967296
                    i64.lt_u
                    br_if 2 (;@6;)
                    local.get 2
                    i32.load
                    local.get 4
                    local.get 12
                    i64.store offset=16
                    local.get 4
                    local.get 12
                    i64.store offset=40
                    local.get 4
                    i32.const 16
                    i32.add
                    call $fn_719
                    local.tee 0
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 0
                    i32.load offset=8
                    br_if 2 (;@6;)
                    local.get 5
                    if  ;; label = @9
                      local.get 12
                      i64.const 32
                      i64.shr_u
                      local.tee 13
                      i32.wrap_i64
                      local.set 8
                      local.get 12
                      i32.wrap_i64
                      local.set 10
                      i32.const 0
                      local.set 0
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 13
                          local.get 7
                          local.get 0
                          i32.const 3
                          i32.shl
                          i32.add
                          i64.load align=4
                          local.tee 12
                          i64.const 32
                          i64.shr_u
                          i64.ne
                          br_if 0 (;@11;)
                          local.get 10
                          local.get 12
                          i32.wrap_i64
                          local.get 8
                          call $fn_219
                          br_if 0 (;@11;)
                          br 5 (;@6;)
                        end
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.const 96
                call $allocate_or_abort_207
                local.set 0
                local.get 4
                local.get 3
                i64.load offset=16 align=4
                local.tee 12
                i64.store offset=32
                local.get 4
                local.get 3
                i64.load offset=8 align=4
                local.tee 13
                i64.store offset=24
                local.get 4
                local.get 12
                i64.store offset=8
                local.get 4
                local.get 13
                i64.store
                block (result i32)  ;; label = @7
                  global.get 0
                  i32.const 80
                  i32.sub
                  local.tee 1
                  global.set 0
                  local.get 1
                  local.get 4
                  i64.load align=4
                  local.tee 12
                  i64.store offset=48
                  local.get 1
                  i32.const 0
                  i32.store16 offset=46 align=1
                  local.get 1
                  local.get 12
                  i64.store offset=24
                  local.get 1
                  i32.const 0
                  i32.store16 offset=22
                  local.get 0
                  local.get 1
                  i32.const 24
                  i32.add
                  local.get 1
                  i32.const 22
                  i32.add
                  call $fn_5190
                  local.tee 0
                  i32.const 0
                  i32.store8 offset=40
                  local.get 0
                  i32.const 942112
                  i32.store
                  local.get 2
                  i32.load
                  local.tee 5
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 0
                  local.get 5
                  i32.store offset=44
                  local.get 2
                  i32.load offset=4
                  local.tee 5
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 5
                  i32x4.replace_lane 0
                  v128.store offset=48 align=8
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=12
                    local.tee 6
                    local.get 2
                    i32.load offset=8
                    local.tee 5
                    i32.ne
                    if  ;; label = @9
                      local.get 6
                      local.get 5
                      i32.sub
                      local.tee 7
                      i32.const 0
                      i32.lt_s
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 7
                      call $allocate_or_abort_207
                      local.tee 2
                      i32.store offset=56
                      local.get 0
                      local.get 2
                      i32.store offset=52
                      local.get 0
                      local.get 2
                      local.get 7
                      i32.add
                      i32.store offset=60
                      loop  ;; label = @10
                        local.get 5
                        i32.load
                        local.tee 7
                        if  ;; label = @11
                          local.get 7
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                        end
                        local.get 2
                        local.get 7
                        i32.store
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                        local.get 5
                        i32.const 4
                        i32.add
                        local.tee 5
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 0
                      local.get 2
                      i32.store offset=56
                    end
                    local.get 0
                    local.get 9
                    i32.store8 offset=88
                    local.get 0
                    local.get 14
                    f32.store offset=84
                    local.get 0
                    i64.const 17179869184
                    i64.store offset=76 align=4
                    local.get 0
                    local.get 0
                    i32.const -64
                    i32.sub
                    i32.store offset=72
                    local.get 0
                    i32.const 72
                    i32.add
                    local.set 5
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=12
                        local.tee 9
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 9
                          i32.const 3
                          i32.lt_u
                          br_if 1 (;@10;)
                          i32.const 0
                          local.set 2
                          local.get 9
                          i32.const 1073741824
                          i32.ge_u
                          if  ;; label = @12
                            call $fn_230
                            local.get 0
                            i32.load offset=76
                            local.set 2
                          end
                          local.get 1
                          i64.const 1073741823
                          i64.store offset=72
                          local.get 1
                          i32.const 4
                          i32.store offset=64
                          local.get 1
                          i32.const 56
                          i32.add
                          local.get 1
                          i32.const -64
                          i32.sub
                          local.get 2
                          local.get 9
                          i32.add
                          f64.const 0x1p+0 (;=1;)
                          call $fn_220
                          local.get 1
                          i32.load offset=60
                          local.set 7
                          local.get 1
                          i32.load offset=56
                          local.set 2
                          block  ;; label = @12
                            local.get 0
                            i32.load offset=76
                            i32.const 2
                            i32.shl
                            local.tee 6
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 6
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            local.get 5
                            i32.load
                            local.get 6
                            memory.copy
                          end
                          local.get 0
                          i32.load8_u offset=80
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 5
                            i32.load
                            call $free_if_nonzero_208
                          end
                          local.get 0
                          local.get 2
                          i32.store offset=72
                          local.get 0
                          local.get 7
                          i32.const 1
                          i32.shr_u
                          i32.const 1
                          i32.or
                          i32.store offset=80
                          br 1 (;@10;)
                        end
                        local.get 9
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      i32.load offset=8
                      local.tee 2
                      local.get 9
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 9
                      loop  ;; label = @10
                        local.get 1
                        local.get 2
                        i64.load align=4
                        local.tee 12
                        i64.store offset=32
                        local.get 1
                        local.get 12
                        i64.store offset=8
                        local.get 5
                        local.get 1
                        i32.const -64
                        i32.sub
                        local.get 1
                        i32.const 8
                        i32.add
                        call $fn_2635
                        local.tee 6
                        call $fn_352
                        local.get 6
                        call $fn_209
                        drop
                        local.get 2
                        i32.const 8
                        i32.add
                        local.tee 2
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 1
                    i32.const 80
                    i32.add
                    global.set 0
                    local.get 0
                    br 1 (;@7;)
                  end
                  call $fn_225
                  unreachable
                end
                local.set 1
              end
              local.get 3
              local.get 1
              i32.store offset=216
              local.get 4
              i32.const 48
              i32.add
              global.set 0
              local.get 3
              i32.load offset=216
            end
            i32.store
            local.get 3
            i32.load offset=72
            local.tee 0
            if  ;; label = @5
              local.get 0
              local.tee 1
              local.get 3
              i32.load offset=76
              local.tee 5
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.const 4
                    i32.sub
                    local.tee 5
                    i32.load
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
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.load offset=72
                local.set 1
              end
              local.get 3
              local.get 0
              i32.store offset=76
              local.get 3
              i32.load offset=80
              drop
              local.get 1
              call $free
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=68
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
              i32.load offset=4
              local.tee 1
              if  ;; label = @6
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
            block  ;; label = @5
              local.get 3
              i32.load offset=64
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
            local.get 3
            i32.load offset=108
            local.tee 0
            if  ;; label = @5
              local.get 3
              i32.load offset=104
              local.tee 5
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 5
                call $fn_209
                i32.const 4
                i32.add
                local.tee 5
                local.get 0
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.load8_u offset=112
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.load offset=104
              call $free_if_nonzero_208
            end
            local.get 3
            i32.load8_u offset=156
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=148
            call $free_if_nonzero_208
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 3
        i32.load offset=160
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
      block  ;; label = @2
        local.get 3
        i32.load offset=168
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
      local.get 11
      call $fn_209
      drop
    end
    local.get 3
    i32.load offset=208
    local.tee 0
    if  ;; label = @1
      local.get 3
      i32.load offset=204
      local.tee 5
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.load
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
        i32.const 4
        i32.add
        local.tee 5
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load8_u offset=212
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      i32.load offset=204
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 9208
  ;; Public source: (anonymous namespace)::SkPictureImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkPictureImageFilter.cpp | match: exact
  ;; Initial table slot: 3549
  (func $fn_9208 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    f32.load offset=64
    local.set 4
    local.get 2
    f32.load offset=80
    local.set 5
    local.get 2
    f32.load offset=112
    local.set 6
    local.get 2
    f32.load offset=68
    local.set 7
    local.get 2
    f32.load offset=84
    local.set 8
    local.get 2
    f32.load offset=116
    local.set 9
    local.get 2
    f32.load offset=76
    local.set 10
    local.get 2
    f32.load offset=92
    local.set 11
    local.get 2
    f32.load offset=124
    local.set 12
    local.get 3
    i32.const 128
    i32.store offset=76
    local.get 3
    local.get 12
    f32.store offset=72
    local.get 3
    local.get 11
    f32.store offset=68
    local.get 3
    local.get 10
    f32.store offset=64
    local.get 3
    local.get 9
    f32.store offset=60
    local.get 3
    local.get 8
    f32.store offset=56
    local.get 3
    local.get 7
    f32.store offset=52
    local.get 3
    local.get 6
    f32.store offset=48
    local.get 3
    local.get 5
    f32.store offset=44
    local.get 3
    local.get 4
    f32.store offset=40
    local.get 3
    i32.const 24
    i32.add
    local.get 1
    i32.const 44
    i32.add
    local.get 3
    i32.const 40
    i32.add
    call $fn_1114
    local.get 3
    local.get 3
    v128.load offset=24 align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 3
    i32.const 8
    i32.add
    call $fn_913
    local.get 0
    i32.const 1
    i32.store8 offset=16
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9209
  ;; Initial table slot: 3547
  (func $fn_9209 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 14
    global.set 0
    local.get 1
    i32.load offset=40
    local.tee 12
    if  ;; label = @1
      local.get 12
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 14
    local.get 12
    i32.store offset=28
    local.get 14
    local.get 1
    v128.load offset=44 align=4
    v128.store offset=8 align=8
    global.get 0
    i32.const 2768
    i32.sub
    local.tee 1
    global.set 0
    local.get 2
    f32.load offset=68
    local.set 3
    local.get 2
    f32.load offset=84
    local.set 4
    local.get 2
    f32.load offset=116
    local.set 5
    local.get 2
    f32.load offset=72
    local.set 6
    local.get 2
    f32.load offset=88
    local.set 7
    local.get 2
    f32.load offset=120
    local.set 8
    local.get 2
    f32.load offset=80
    local.set 9
    local.get 2
    f32.load offset=96
    local.set 10
    local.get 2
    f32.load offset=128
    local.set 11
    local.get 1
    i32.const 128
    i32.store offset=52
    local.get 1
    local.get 11
    f32.store offset=48
    local.get 1
    local.get 10
    f32.store offset=44
    local.get 1
    local.get 9
    f32.store offset=40
    local.get 1
    local.get 8
    f32.store offset=36
    local.get 1
    local.get 7
    f32.store offset=32
    local.get 1
    local.get 6
    f32.store offset=28
    local.get 1
    local.get 5
    f32.store offset=24
    local.get 1
    local.get 4
    f32.store offset=20
    local.get 1
    local.get 3
    f32.store offset=16
    local.get 14
    i32.const 8
    i32.add
    local.tee 12
    f32.load offset=12
    local.set 3
    local.get 12
    f32.load offset=4
    local.set 4
    local.get 12
    f32.load offset=8
    local.set 5
    local.get 12
    f32.load
    local.set 6
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=2752
    v128.const i32x4 0x3a83126f 0x3a83126f 0xba83126f 0xba83126f
    local.set 16
    block  ;; label = @1
      local.get 5
      local.get 6
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 16
      i32.add
      local.get 1
      i32.const 2752
      i32.add
      local.get 12
      call $fn_259
      drop
      local.get 1
      v128.load offset=2752
      v128.const i32x4 0x3a83126f 0x3a83126f 0xba83126f 0xba83126f
      f32x4.add
      local.set 16
    end
    local.get 1
    local.get 16
    f32x4.extract_lane 3
    f32.ceil
    local.tee 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=2748
    local.get 1
    local.get 16
    f32x4.extract_lane 2
    f32.ceil
    local.tee 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=2744
    local.get 1
    local.get 16
    f32x4.extract_lane 1
    f32.floor
    local.tee 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=2740
    local.get 1
    local.get 16
    f32x4.extract_lane 0
    f32.floor
    local.tee 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 3
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 3
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=2736
    block  ;; label = @1
      local.get 1
      i32.const 2736
      i32.add
      local.tee 13
      local.get 13
      local.get 2
      i32.const 196
      i32.add
      call $fn_248
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 3
        i32.store offset=32
        local.get 0
        i32.const 362388
        i64.load align=4
        i64.store offset=8 align=4
        local.get 0
        i32.const 362396
        v128.load align=4
        v128.store offset=16 align=4
        local.get 1
        i64.const 69784829952
        i64.store offset=48
        local.get 1
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 1
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 1
        i32.const 16
        i32.add
        f32.const 0x0p+0 (;=0;)
        f32.const 0x0p+0 (;=0;)
        call $fn_292
        local.get 0
        local.get 1
        i64.load offset=48
        i64.store offset=68 align=4
        local.get 0
        local.get 1
        v128.load offset=32
        v128.store offset=52 align=4
        local.get 0
        local.get 1
        v128.load offset=16
        v128.store offset=36 align=4
        i32.const 0
        local.set 12
        local.get 0
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.set 13
        local.get 1
        local.get 0
        i32.load
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          i32.load offset=16
          local.get 2
          i32.load offset=8
          i32.sub
          local.set 13
          local.get 2
          i32.load offset=20
          local.get 2
          i32.load offset=12
          i32.sub
        else
          i32.const 0
        end
        i32.store offset=28
        local.get 1
        local.get 13
        i32.store offset=24
        local.get 1
        i64.const 0
        i64.store offset=16 align=4
        local.get 0
        i32.const 80
        i32.add
        local.get 1
        i32.const 16
        i32.add
        local.get 0
        i32.const 36
        i32.add
        call $fn_415
        br 1 (;@1;)
      end
      local.get 1
      i32.const 16
      i32.add
      local.get 2
      local.get 1
      i32.const 2736
      i32.add
      i32.const 0
      i32.const 1
      local.get 2
      i32.load
      local.tee 13
      i32.load offset=12
      local.set 15
      local.get 13
      f32.load offset=20
      local.set 3
      local.get 1
      i32.const 2752
      i32.add
      local.tee 2
      local.get 13
      f32.load offset=24
      f32.store offset=12
      local.get 2
      local.get 3
      f32.store offset=8
      local.get 2
      i32.const 0
      i32.store offset=4
      local.get 2
      local.get 15
      i32.store
      local.get 2
      call $fn_1347
      local.tee 2
      i32.load8_u offset=2692
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 12
        v128.load align=4
        v128.store align=8
        local.get 2
        local.get 1
        i32.const 1
        i32.const 0
        call $fn_1342
        local.get 2
        local.get 14
        i32.load offset=28
        i32.const 0
        i32.const 0
        call $fn_1112
      end
      local.get 0
      local.get 2
      call $fn_1346
      local.get 2
      i32.load8_u offset=2692
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $fn_542
      drop
    end
    local.get 1
    i32.const 2768
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 14
      i32.load offset=28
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
    local.get 14
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9210
  ;; Initial table slot: 3545
  (func $fn_9210 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    v128.load offset=44 align=4
    v128.store align=4)
  ;; Function 9211
  ;; Initial table slot: 3544
  (func $fn_9211 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 0
    i32.load offset=40
    i32.const 0
    i32.ne
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 2
      local.get 3
      i32.store offset=28
      local.get 2
      i32.const 28
      i32.add
      local.get 1
      call $fn_3567
      local.get 2
      i32.load offset=28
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
    local.get 2
    local.get 0
    v128.load offset=44 align=4
    v128.store offset=8 align=8
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9212
  ;; Public source: (anonymous namespace)::SkPictureImageFilter::getTypeName() const | src/effects/imagefilters/SkPictureImageFilter.cpp | match: exact
  ;; Initial table slot: 3543
  (func $fn_9212 (type 1) (param i32) (result i32)
    i32.const 40667)
  ;; Function 9213
  ;; Initial table slot: 3542
  (func $fn_9213 (type 1) (param i32) (result i32)
    i32.const 3539)
  ;; Function 9214
  ;; Initial table slot: 3539
  (func $fn_9214 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    call $fn_541
    if  ;; label = @1
      local.get 2
      i32.const 24
      i32.add
      local.get 1
      call $fn_2114
      local.get 2
      i32.load offset=24
      local.set 3
    end
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    local.tee 1
    call $fn_518
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 2
          local.get 3
          v128.load offset=12 align=4
          v128.store offset=24 align=8
          local.get 2
          i32.const 24
          i32.add
          local.tee 4
          local.get 1
          call $fn_329
          br_if 1 (;@2;)
          local.get 4
          call $fn_1350
          local.get 2
          i32.load offset=24
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=24
          local.get 0
          local.get 1
          i32.store
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 2 (;@1;)
        end
        local.get 2
        i32.const 24
        i32.add
        call $fn_1350
        local.get 2
        i32.load offset=24
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      i32.const 64
      call $allocate_or_abort_207
      local.get 2
      i32.const 0
      i32.store16 offset=6
      local.get 2
      i32.const 0
      i32.store16 offset=46 align=1
      i32.const 0
      i32.const 0
      local.get 2
      i32.const 6
      i32.add
      call $fn_582
      local.tee 1
      local.get 3
      i32.store offset=40
      local.get 1
      i32.const 942044
      i32.store
      local.get 1
      local.get 2
      v128.load offset=24 align=8
      v128.store offset=44 align=4
      local.get 0
      local.get 1
      i32.store
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9215
  ;; Public source: (anonymous namespace)::SkMorphologyImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMorphologyImageFilter.cpp | match: exact
  ;; Initial table slot: 3538
  (func $fn_9215 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store offset=24
    local.get 4
    local.get 3
    v128.load align=4
    v128.store offset=8 align=8
    local.get 4
    i32.const 28
    i32.add
    local.get 1
    i32.const 0
    local.get 2
    local.get 4
    i32.const 8
    i32.add
    call $fn_665
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=44
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i64.load32_s offset=28
        local.set 7
        local.get 4
        i64.load32_s offset=32
        local.set 8
        local.get 4
        i64.load32_s offset=36
        local.set 9
        local.get 4
        i64.load32_s offset=40
        local.set 10
        local.get 2
        f32.load offset=64
        local.set 11
        local.get 2
        f32.load offset=80
        local.set 12
        local.get 2
        f32.load offset=112
        local.set 13
        local.get 2
        f32.load offset=68
        local.set 14
        local.get 2
        f32.load offset=84
        local.set 15
        local.get 2
        f32.load offset=116
        local.set 16
        local.get 2
        f32.load offset=76
        local.set 17
        local.get 2
        f32.load offset=92
        local.set 18
        local.get 2
        f32.load offset=124
        local.set 19
        local.get 4
        i32.const 128
        i32.store offset=92
        local.get 4
        local.get 19
        f32.store offset=88
        local.get 4
        local.get 18
        f32.store offset=84
        local.get 4
        local.get 17
        f32.store offset=80
        local.get 4
        local.get 16
        f32.store offset=76
        local.get 4
        local.get 15
        f32.store offset=72
        local.get 4
        local.get 14
        f32.store offset=68
        local.get 4
        local.get 13
        f32.store offset=64
        local.get 4
        local.get 12
        f32.store offset=60
        local.get 4
        local.get 11
        f32.store offset=56
        local.get 4
        i32.const 48
        i32.add
        local.tee 2
        local.get 1
        i32.const 44
        i32.add
        local.get 4
        i32.const 56
        i32.add
        local.tee 5
        call $fn_667
        local.get 5
        local.get 2
        call $fn_2033
        local.get 4
        i32.load offset=56
        local.set 2
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 10
        i32.const 0
        i32.const 256
        local.get 4
        i32.load offset=60
        local.tee 5
        local.get 5
        i32.const 256
        i32.ge_s
        select
        local.tee 5
        i32.sub
        local.get 5
        local.get 1
        i32.load offset=40
        i32.const 1
        i32.eq
        local.tee 1
        select
        i64.extend_i32_s
        local.tee 10
        i64.sub
        local.tee 6
        local.get 6
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 6
        local.get 6
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=12
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 9
        i32.const 0
        i32.const 256
        local.get 2
        local.get 2
        i32.const 256
        i32.ge_s
        select
        local.tee 2
        i32.sub
        local.get 2
        local.get 1
        select
        i64.extend_i32_s
        local.tee 9
        i64.sub
        local.tee 6
        local.get 6
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 6
        local.get 6
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=8
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 8
        local.get 10
        i64.add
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
        i64.store32 offset=4
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 7
        local.get 9
        i64.add
        local.tee 7
        local.get 7
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 7
        local.get 7
        i64.const -2147483647
        i64.le_s
        select
        i64.store32
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8
      i32.const 0
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store8 offset=16
    local.get 4
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9216
  ;; Public source: (anonymous namespace)::SkMorphologyImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMorphologyImageFilter.cpp | match: exact
  ;; Initial table slot: 3537
  (func $fn_9216 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 v128 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    f32.load offset=64
    local.set 10
    local.get 2
    f32.load offset=80
    local.set 11
    local.get 2
    f32.load offset=112
    local.set 12
    local.get 2
    f32.load offset=68
    local.set 13
    local.get 2
    f32.load offset=84
    local.set 14
    local.get 2
    f32.load offset=116
    local.set 15
    local.get 2
    f32.load offset=76
    local.set 16
    local.get 2
    f32.load offset=92
    local.set 17
    local.get 2
    f32.load offset=124
    local.set 18
    local.get 5
    i32.const 128
    i32.store offset=84
    local.get 5
    local.get 18
    f32.store offset=80
    local.get 5
    local.get 17
    f32.store offset=76
    local.get 5
    local.get 16
    f32.store offset=72
    local.get 5
    local.get 15
    f32.store offset=68
    local.get 5
    local.get 14
    f32.store offset=64
    local.get 5
    local.get 13
    f32.store offset=60
    local.get 5
    local.get 12
    f32.store offset=56
    local.get 5
    local.get 11
    f32.store offset=52
    local.get 5
    local.get 10
    f32.store offset=48
    local.get 3
    v128.load align=4
    local.set 7
    local.get 5
    i32.const 32
    i32.add
    local.tee 3
    local.get 1
    i32.const 44
    i32.add
    local.get 5
    i32.const 48
    i32.add
    local.tee 6
    call $fn_667
    local.get 5
    i32.const 40
    i32.add
    local.get 3
    call $fn_2033
    local.get 5
    local.get 5
    v128.load64_zero offset=40
    v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
    i32x4.min_s
    i32x4.neg
    i64x2.extend_low_i32x4_s
    local.tee 9
    local.get 7
    i64x2.extend_low_i32x4_s
    i64x2.add
    local.tee 8
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 8
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 8
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 8
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    local.get 7
    i64x2.extend_high_i32x4_s
    local.get 9
    i64x2.sub
    local.tee 7
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 7
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 7
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 7
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
    v128.store offset=48
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=24
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 2
    local.get 6
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 5
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9217
  ;; Initial table slot: 4881
  (func $fn_9217 (type 1) (param i32) (result i32)
    local.get 0
    i32.load)
  ;; Function 9218
  ;; Initial table slot: 3536
  (func $fn_9218 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 v128 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 528
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    f32.load offset=68
    local.set 23
    local.get 2
    f32.load offset=84
    local.set 24
    local.get 2
    f32.load offset=116
    local.set 25
    local.get 2
    f32.load offset=72
    local.set 26
    local.get 2
    f32.load offset=88
    local.set 27
    local.get 2
    f32.load offset=120
    local.set 28
    local.get 2
    f32.load offset=80
    local.set 29
    local.get 2
    f32.load offset=96
    local.set 30
    local.get 2
    f32.load offset=128
    local.set 31
    local.get 3
    i32.const 128
    i32.store offset=148
    local.get 3
    local.get 31
    f32.store offset=144
    local.get 3
    local.get 30
    f32.store offset=140
    local.get 3
    local.get 29
    f32.store offset=136
    local.get 3
    local.get 28
    f32.store offset=132
    local.get 3
    local.get 27
    f32.store offset=128
    local.get 3
    local.get 26
    f32.store offset=124
    local.get 3
    local.get 25
    f32.store offset=120
    local.get 3
    local.get 24
    f32.store offset=116
    local.get 3
    local.get 23
    f32.store offset=112
    local.get 2
    v128.load offset=196 align=4
    local.set 20
    local.get 3
    i32.const 432
    i32.add
    local.tee 4
    local.get 1
    i32.const 44
    i32.add
    local.tee 7
    local.get 3
    i32.const 112
    i32.add
    local.tee 6
    call $fn_667
    local.get 6
    local.get 4
    call $fn_2033
    local.get 20
    i64x2.extend_high_i32x4_s
    local.get 3
    v128.load64_zero offset=112
    v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
    i32x4.min_s
    i32x4.neg
    i64x2.extend_low_i32x4_s
    local.tee 22
    i64x2.sub
    local.set 21
    local.get 2
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=112
    local.get 3
    i32.const 116
    i32.add
    local.get 2
    i32.const 4
    i32.add
    local.tee 10
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=324
    local.get 3
    i32.const 328
    i32.add
    local.get 2
    i32.const 216
    i32.add
    local.tee 11
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=400
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=404 align=4
    local.get 2
    i32.load offset=308
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=420
    local.get 2
    i32.load offset=312
    local.set 4
    local.get 3
    local.get 22
    local.get 20
    i64x2.extend_low_i32x4_s
    i64x2.add
    local.tee 20
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 20
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 20
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 20
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    local.get 21
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 21
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 20
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 20
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
    v128.store offset=308 align=4
    local.get 3
    local.get 4
    i32.store offset=424
    local.get 3
    i32.const 432
    i32.add
    local.get 1
    i32.const 0
    local.get 3
    i32.const 112
    i32.add
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=420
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
    block  ;; label = @1
      local.get 3
      i32.load offset=400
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
    block  ;; label = @1
      local.get 3
      i32.load offset=324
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
    local.get 2
    i32.const 196
    i32.add
    local.set 8
    block  ;; label = @1
      local.get 3
      i32.load offset=112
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
    local.get 3
    i64.load32_s offset=512
    local.set 15
    local.get 3
    i64.load32_s offset=516
    local.set 16
    local.get 3
    i64.load32_s offset=520
    local.set 18
    local.get 3
    i64.load32_s offset=524
    local.set 19
    local.get 2
    f32.load offset=68
    local.set 23
    local.get 2
    f32.load offset=84
    local.set 24
    local.get 2
    f32.load offset=116
    local.set 25
    local.get 2
    f32.load offset=72
    local.set 26
    local.get 2
    f32.load offset=88
    local.set 27
    local.get 2
    f32.load offset=120
    local.set 28
    local.get 2
    f32.load offset=80
    local.set 29
    local.get 2
    f32.load offset=96
    local.set 30
    local.get 2
    f32.load offset=128
    local.set 31
    local.get 3
    i32.const 128
    i32.store offset=148
    local.get 3
    local.get 31
    f32.store offset=144
    local.get 3
    local.get 30
    f32.store offset=140
    local.get 3
    local.get 29
    f32.store offset=136
    local.get 3
    local.get 28
    f32.store offset=132
    local.get 3
    local.get 27
    f32.store offset=128
    local.get 3
    local.get 26
    f32.store offset=124
    local.get 3
    local.get 25
    f32.store offset=120
    local.get 3
    local.get 24
    f32.store offset=116
    local.get 3
    local.get 23
    f32.store offset=112
    local.get 3
    local.get 7
    local.get 3
    i32.const 112
    i32.add
    local.tee 4
    call $fn_667
    local.get 4
    local.get 3
    call $fn_2033
    local.get 3
    i32.load offset=112
    local.set 6
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 19
    i32.const 0
    i32.const 256
    local.get 3
    i32.load offset=116
    local.tee 5
    local.get 5
    i32.const 256
    i32.ge_s
    select
    local.tee 5
    i32.sub
    local.get 5
    local.get 1
    i32.load offset=40
    i32.const 1
    i32.eq
    local.tee 5
    select
    i64.extend_i32_s
    local.tee 19
    i64.sub
    local.tee 17
    local.get 17
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 17
    local.get 17
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=108
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 18
    i32.const 0
    i32.const 256
    local.get 6
    local.get 6
    i32.const 256
    i32.ge_s
    select
    local.tee 6
    i32.sub
    local.get 6
    local.get 5
    select
    i64.extend_i32_s
    local.tee 18
    i64.sub
    local.tee 17
    local.get 17
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 17
    local.get 17
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=104
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 16
    local.get 19
    i64.add
    local.tee 16
    local.get 16
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 16
    local.get 16
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=100
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 15
    local.get 18
    i64.add
    local.tee 15
    local.get 15
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 15
    local.get 15
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=96
    block  ;; label = @1
      local.get 3
      i32.const 96
      i32.add
      local.tee 6
      local.get 6
      local.get 8
      call $fn_248
      if  ;; label = @2
        local.get 2
        f32.load offset=68
        local.set 23
        local.get 2
        f32.load offset=84
        local.set 24
        local.get 2
        f32.load offset=116
        local.set 25
        local.get 2
        f32.load offset=72
        local.set 26
        local.get 2
        f32.load offset=88
        local.set 27
        local.get 2
        f32.load offset=120
        local.set 28
        local.get 2
        f32.load offset=80
        local.set 29
        local.get 2
        f32.load offset=96
        local.set 30
        local.get 2
        f32.load offset=128
        local.set 31
        local.get 3
        i32.const 128
        i32.store offset=148
        local.get 3
        local.get 31
        f32.store offset=144
        local.get 3
        local.get 30
        f32.store offset=140
        local.get 3
        local.get 29
        f32.store offset=136
        local.get 3
        local.get 28
        f32.store offset=132
        local.get 3
        local.get 27
        f32.store offset=128
        local.get 3
        local.get 26
        f32.store offset=124
        local.get 3
        local.get 25
        f32.store offset=120
        local.get 3
        local.get 24
        f32.store offset=116
        local.get 3
        local.get 23
        f32.store offset=112
        local.get 3
        local.get 7
        local.get 4
        call $fn_667
        local.get 4
        local.get 3
        call $fn_2033
        local.get 3
        i64.load32_s offset=108
        i32.const 0
        i32.const 256
        local.get 3
        i32.load offset=116
        local.tee 4
        local.get 4
        i32.const 256
        i32.ge_s
        select
        local.tee 13
        i32.sub
        i64.extend_i32_s
        local.tee 16
        i64.sub
        local.set 15
        local.get 3
        i64.load32_s offset=100
        local.get 16
        i64.add
        local.set 16
        local.get 3
        i32.load offset=104
        local.set 5
        local.get 3
        i32.load offset=96
        local.set 9
        local.get 3
        i32.load offset=112
        local.set 12
        local.get 2
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=112
        local.get 3
        i32.const 116
        i32.add
        local.get 10
        i32.const 192
        memory.copy
        local.get 2
        i32.load offset=212
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 7
        i32.store offset=324
        local.get 3
        i32.const 328
        i32.add
        local.get 11
        i32.const 72
        memory.copy
        local.get 2
        i32.load offset=288
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 6
        i32.store offset=400
        local.get 3
        local.get 2
        v128.load offset=292 align=4
        v128.store offset=404 align=4
        local.get 2
        i32.load offset=308
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 8
        i32.store offset=420
        local.get 2
        i32.load offset=312
        local.set 14
        local.get 3
        i64.const -2147483647
        i64.const 2147483647
        local.get 15
        local.get 15
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 15
        local.get 15
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=320
        local.get 3
        i32.const -2147483647
        local.get 5
        local.get 5
        i32.const -2147483647
        i32.le_s
        select
        i32.store offset=316
        local.get 3
        i64.const -2147483647
        i64.const 2147483647
        local.get 16
        local.get 16
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 15
        local.get 15
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=312
        local.get 3
        i32.const -2147483647
        local.get 9
        local.get 9
        i32.const -2147483647
        i32.le_s
        select
        i32.store offset=308
        local.get 3
        local.get 14
        i32.store offset=424
        local.get 3
        local.get 3
        i32.const 112
        i32.add
        local.get 3
        i32.const 432
        i32.add
        local.get 1
        i32.load offset=40
        i32.const 0
        i32.const 256
        local.get 12
        local.get 12
        i32.const 256
        i32.ge_s
        select
        call $fn_5160
        local.get 3
        i32.load
        local.set 9
        local.get 3
        i32.const 0
        i32.store
        local.get 3
        i32.load offset=432
        local.set 5
        local.get 3
        local.get 9
        i32.store offset=432
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 3
        local.get 3
        v128.load offset=24 align=4
        v128.store offset=456 align=4
        local.get 3
        local.get 3
        v128.load offset=40 align=4
        v128.store offset=472 align=4
        local.get 3
        local.get 3
        v128.load offset=56 align=4
        v128.store offset=488 align=4
        local.get 3
        i32.load offset=508
        local.set 5
        local.get 3
        local.get 3
        i64.load offset=72 align=4
        i64.store offset=504 align=4
        local.get 3
        local.get 3
        i32.load offset=4
        i32.store offset=436
        local.get 3
        local.get 3
        v128.load offset=8 align=4
        v128.store offset=440 align=4
        local.get 3
        i32.const 0
        i32.store offset=76
        block  ;; label = @3
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 3
            v128.load offset=80 align=4
            v128.store offset=512 align=4
            br 1 (;@3;)
          end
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
          local.get 3
          i32.load offset=76
          local.set 5
          local.get 3
          local.get 3
          v128.load offset=80 align=4
          v128.store offset=512 align=4
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 3
          i32.load
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          call $free
        end
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 7
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 4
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
        local.get 2
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=112
        local.get 3
        i32.const 116
        i32.add
        local.get 10
        i32.const 192
        memory.copy
        local.get 2
        i32.load offset=212
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 7
        i32.store offset=324
        local.get 3
        i32.const 328
        i32.add
        local.get 11
        i32.const 72
        memory.copy
        local.get 2
        i32.load offset=288
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 6
        i32.store offset=400
        local.get 3
        local.get 2
        v128.load offset=292 align=4
        v128.store offset=404 align=4
        local.get 2
        i32.load offset=308
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 8
        i32.store offset=420
        local.get 3
        local.get 2
        i32.load offset=312
        i32.store offset=424
        local.get 3
        local.get 3
        v128.load offset=96 align=4
        v128.store offset=308 align=4
        local.get 3
        local.get 3
        i32.const 112
        i32.add
        local.get 3
        i32.const 432
        i32.add
        local.get 1
        i32.load offset=40
        i32.const 1
        local.get 13
        call $fn_5160
        local.get 3
        i32.load
        local.set 2
        local.get 3
        i32.const 0
        i32.store
        local.get 3
        i32.load offset=432
        local.set 1
        local.get 3
        local.get 2
        i32.store offset=432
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
        local.get 3
        local.get 3
        i32.load offset=4
        i32.store offset=436
        local.get 3
        local.get 3
        v128.load offset=8 align=4
        v128.store offset=440 align=4
        local.get 3
        local.get 3
        i64.load offset=24 align=4
        i64.store offset=456 align=4
        local.get 3
        local.get 3
        i32.load offset=72
        i32.store offset=504
        local.get 3
        local.get 3
        i32.const -64
        i32.sub
        i64.load align=4
        i64.store offset=496 align=4
        local.get 3
        local.get 3
        v128.load offset=48 align=4
        v128.store offset=480 align=4
        local.get 3
        local.get 3
        v128.load offset=32 align=4
        v128.store offset=464 align=4
        local.get 3
        i32.load offset=76
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=76
        local.get 3
        i32.load offset=508
        local.set 1
        local.get 3
        local.get 2
        i32.store offset=508
        block  ;; label = @3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 3
            v128.load offset=80 align=4
            v128.store offset=512 align=4
            br 1 (;@3;)
          end
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          i32.load offset=76
          local.set 1
          local.get 3
          local.get 3
          v128.load offset=80 align=4
          v128.store offset=512 align=4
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
        block  ;; label = @3
          local.get 3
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
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          call $free
        end
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 7
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 4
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
        i32.load offset=432
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=432
        local.get 0
        local.get 1
        i32.store
        local.get 0
        i32.const 4
        i32.add
        local.get 3
        i32.const 436
        i32.add
        i32.const 72
        memory.copy
        local.get 3
        i32.load offset=508
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=508
        local.get 0
        local.get 1
        i32.store offset=76
        local.get 0
        local.get 3
        v128.load offset=512 align=4
        v128.store offset=80 align=4
        br 1 (;@1;)
      end
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 0
      i32.const 3
      i32.store offset=32
      local.get 0
      i32.const 362388
      i64.load align=4
      i64.store offset=8 align=4
      local.get 0
      i32.const 362396
      v128.load align=4
      v128.store offset=16 align=4
      local.get 3
      i64.const 69784829952
      i64.store offset=144
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=128
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=112
      local.get 3
      i32.const 112
      i32.add
      local.tee 1
      f32.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
      call $fn_292
      local.get 0
      local.get 3
      i64.load offset=144
      i64.store offset=68 align=4
      local.get 0
      local.get 3
      v128.load offset=128
      v128.store offset=52 align=4
      local.get 0
      local.get 3
      v128.load offset=112
      v128.store offset=36 align=4
      local.get 0
      i32.const 0
      i32.store offset=76
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=112 align=8
      local.get 0
      i32.const 80
      i32.add
      local.get 0
      i32.const 36
      i32.add
      local.get 1
      call $fn_583
      local.get 3
      i32.load offset=508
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
      local.get 3
      i32.load offset=432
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
    i32.const 528
    i32.add
    global.set 0)
  ;; Function 9219
  ;; Public source: (anonymous namespace)::SkMorphologyImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkMorphologyImageFilter.cpp | match: exact
  ;; Initial table slot: 3535
  (func $fn_9219 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 i32)
    local.get 1
    i32.load offset=24
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 0
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        local.get 0
        local.get 1
        i32.load offset=8
        i32.load
        local.tee 6
        local.get 2
        local.get 6
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      v128.load align=4
      v128.store align=4
    end
    local.get 0
    f32.load
    local.set 5
    local.get 1
    f32.load offset=48
    local.set 3
    local.get 1
    f32.load offset=44
    local.set 4
    local.get 1
    i32.load offset=40
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 5
      local.get 4
      f32.sub
      f32.store
      local.get 0
      local.get 0
      f32.load offset=4
      local.get 3
      f32.sub
      f32.store offset=4
      local.get 0
      local.get 4
      local.get 0
      f32.load offset=8
      f32.add
      f32.store offset=8
      local.get 0
      local.get 3
      local.get 0
      f32.load offset=12
      f32.add
      f32.store offset=12
      return
    end
    local.get 0
    local.get 4
    local.get 5
    f32.add
    f32.store
    local.get 0
    local.get 3
    local.get 0
    f32.load offset=4
    f32.add
    f32.store offset=4
    local.get 0
    local.get 0
    f32.load offset=8
    local.get 4
    f32.sub
    f32.store offset=8
    local.get 0
    local.get 0
    f32.load offset=12
    local.get 3
    f32.sub
    f32.store offset=12)
  ;; Function 9220
  ;; Public source: (anonymous namespace)::SkMorphologyImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkMorphologyImageFilter.cpp | match: exact
  ;; Initial table slot: 3534
  (func $fn_9220 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_859
    local.get 1
    local.get 0
    f32.load offset=44
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=48
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2))
  ;; Function 9221
  ;; Public source: (anonymous namespace)::SkMorphologyImageFilter::getTypeName() const | src/effects/imagefilters/SkMorphologyImageFilter.cpp | match: exact
  ;; Initial table slot: 3533
  (func $fn_9221 (type 1) (param i32) (result i32)
    i32.const 40240)
  ;; Function 9222
  ;; Initial table slot: 3532
  (func $fn_9222 (type 1) (param i32) (result i32)
    i32.const 3530)
  ;; Function 9223
  ;; Initial table slot: 3530
  (func $fn_9223 (type 2) (param i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=60
    local.get 2
    i32.const 0
    i32.store8 offset=44
    local.get 2
    i64.const 17179869184
    i64.store offset=76 align=4
    local.get 2
    local.get 2
    i32.const -64
    i32.sub
    i32.store offset=72
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 44
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        call $fn_293
        local.set 4
        local.get 1
        call $fn_293
        local.set 5
        local.get 1
        call $fn_269
        local.tee 3
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 0
              local.get 3
              local.get 1
              i32.load8_u offset=97
              select
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 2
            i32.load offset=76
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 2
            i32.load offset=72
            i32.load
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 2
            local.get 2
            i32.load8_u offset=60
            i32.store8 offset=32
            local.get 2
            local.get 2
            v128.load offset=44 align=4
            v128.store offset=16 align=8
            local.get 2
            local.get 5
            f32.store offset=92
            local.get 2
            local.get 4
            f32.store offset=88
            local.get 2
            local.get 1
            i32.store offset=84
            local.get 2
            local.get 2
            i64.load offset=88 align=4
            i64.store
            local.get 2
            i32.const 40
            i32.add
            i32.const 1
            local.get 2
            local.get 2
            i32.const 84
            i32.add
            local.get 2
            i32.const 16
            i32.add
            call $fn_2479
            block  ;; label = @5
              local.get 2
              i32.load offset=84
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 0
            local.get 2
            i32.load offset=40
            i32.store
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=76
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=72
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 2
          i32.load8_u offset=60
          i32.store8 offset=32
          local.get 2
          local.get 2
          v128.load offset=44 align=4
          v128.store offset=16 align=8
          local.get 2
          local.get 5
          f32.store offset=92
          local.get 2
          local.get 4
          f32.store offset=88
          local.get 2
          local.get 1
          i32.store offset=84
          local.get 2
          local.get 2
          i64.load offset=88 align=4
          i64.store offset=8
          local.get 2
          i32.const 40
          i32.add
          i32.const 0
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 84
          i32.add
          local.get 2
          i32.const 16
          i32.add
          call $fn_2479
          block  ;; label = @4
            local.get 2
            i32.load offset=84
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
          local.get 2
          i32.load offset=40
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
      end
      local.get 2
      i32.load offset=76
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=72
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=80
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=72
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 96
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9224
  ;; Public source: (anonymous namespace)::SkMergeImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMergeImageFilter.cpp | match: exact
  ;; Initial table slot: 3529
  (func $fn_9224 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=24
        local.tee 6
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=56 align=8
          br 1 (;@2;)
        end
        local.get 4
        local.get 3
        i32.load offset=16
        i32.store offset=48
        local.get 4
        local.get 3
        v128.load align=4
        v128.store offset=32 align=8
        local.get 4
        i32.const 92
        i32.add
        local.get 1
        i32.const 0
        local.get 2
        local.get 4
        i32.const 32
        i32.add
        call $fn_665
        block  ;; label = @3
          local.get 4
          i32.load8_u offset=108
          local.tee 5
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 4
            v128.load offset=92 align=4
            v128.store offset=56 align=8
            br 1 (;@3;)
          end
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=56 align=8
        end
        local.get 5
        i32.const 1
        i32.xor
        local.set 7
        local.get 6
        i32.const 1
        i32.ne
        if  ;; label = @3
          i32.const 1
          local.set 5
          loop  ;; label = @4
            local.get 4
            local.get 3
            i32.load offset=16
            i32.store offset=24
            local.get 4
            local.get 3
            v128.load align=4
            v128.store offset=8 align=8
            local.get 4
            i32.const 92
            i32.add
            local.get 1
            local.get 5
            local.get 2
            local.get 4
            i32.const 8
            i32.add
            call $fn_665
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=108
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 4
                local.get 4
                v128.load offset=92 align=4
                v128.store offset=72 align=8
                br 1 (;@5;)
              end
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=72 align=8
              i32.const 1
              local.set 7
            end
            local.get 4
            i32.const 56
            i32.add
            local.get 4
            i32.const 72
            i32.add
            call $fn_576
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store8
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      v128.load offset=56 align=8
      v128.store align=4
      i32.const 1
    end
    i32.store8 offset=16
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 9225
  ;; Public source: (anonymous namespace)::SkMergeImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMergeImageFilter.cpp | match: exact
  ;; Initial table slot: 3528
  (func $fn_9225 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      local.tee 7
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 5
      local.get 4
      i32.load offset=16
      i32.store offset=40
      local.get 5
      local.get 4
      v128.load align=4
      v128.store offset=24 align=8
      local.get 0
      local.get 1
      i32.const 0
      local.get 2
      local.get 3
      local.get 5
      i32.const 24
      i32.add
      call $fn_666
      i32.const 1
      local.set 6
      local.get 7
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        local.get 4
        i32.load offset=16
        i32.store offset=16
        local.get 5
        local.get 4
        v128.load align=4
        v128.store align=8
        local.get 5
        i32.const 48
        i32.add
        local.tee 8
        local.get 1
        local.get 6
        local.get 2
        local.get 3
        local.get 5
        call $fn_666
        local.get 0
        local.get 8
        call $fn_576
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9226
  ;; Initial table slot: 3527
  (func $fn_9226 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=24
    local.set 8
    local.get 3
    i32.const 108
    i32.add
    local.get 2
    call $fn_1214
    local.set 6
    local.get 8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 6
      i32.const 148
      i32.add
      local.set 10
      local.get 3
      i32.const 16
      i32.add
      local.set 5
      local.get 3
      i32.const 292
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 3
        i32.const 12
        i32.add
        local.get 1
        local.get 9
        local.get 2
        call $fn_716
        local.get 3
        i32.load offset=12
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=288
        local.get 7
        local.get 5
        i32.const 72
        memory.copy
        local.get 3
        i32.load offset=88
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=364
        local.get 3
        local.get 3
        v128.load offset=92 align=4
        v128.store offset=368 align=4
        local.get 3
        i32.const 0
        i32.store offset=404
        local.get 3
        i32.const 0
        i32.store8 offset=400
        local.get 3
        i32.const 0
        i32.store8 offset=384
        local.get 3
        i32.const 362404
        i64.load align=4
        i64.store offset=424 align=4
        local.get 3
        i32.const 362388
        v128.load align=4
        v128.store offset=408 align=4
        local.get 10
        local.get 3
        i32.const 288
        i32.add
        call $fn_1032
        block  ;; label = @3
          local.get 3
          i32.load offset=364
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
        block  ;; label = @3
          local.get 3
          i32.load offset=288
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
        block  ;; label = @3
          local.get 3
          i32.load offset=88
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
        block  ;; label = @3
          local.get 3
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
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end
    global.get 0
    i32.const 2768
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=152
          local.tee 1
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.load offset=148
            local.tee 2
            i32.load
            local.tee 1
            if  ;; label = @5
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
            local.get 2
            i32.const 4
            i32.add
            i32.const 72
            memory.copy
            local.get 2
            i32.load offset=76
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 0
            local.get 1
            i32.store offset=76
            local.get 0
            local.get 2
            v128.load offset=80 align=4
            v128.store offset=80 align=4
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=2736 align=8
              br 1 (;@4;)
            end
            local.get 5
            local.get 6
            i32.load offset=148
            v128.load offset=80 align=4
            v128.store offset=2736 align=8
            i32.const 1
            local.set 7
            loop  ;; label = @5
              local.get 7
              local.get 6
              i32.load offset=152
              i32.ge_s
              br_if 3 (;@2;)
              local.get 5
              local.get 6
              i32.load offset=148
              local.get 7
              i32.const 144
              i32.mul
              i32.add
              v128.load offset=80 align=4
              v128.store align=8
              local.get 5
              i32.const 2736
              i32.add
              local.get 5
              call $fn_576
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 5
          v128.load offset=2736 align=8
          v128.store align=8
          local.get 5
          i32.const 1
          i32.store8 offset=16
          local.get 5
          local.get 6
          i32.load
          v128.load offset=196 align=4
          v128.store offset=2752 align=8
          block  ;; label = @4
            local.get 5
            i32.const 2752
            i32.add
            local.tee 1
            local.get 1
            local.get 5
            call $fn_248
            i32.eqz
            if  ;; label = @5
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=2720 align=8
              br 1 (;@4;)
            end
            local.get 5
            local.get 5
            v128.load offset=2752 align=8
            v128.store offset=2720 align=8
          end
          block  ;; label = @4
            local.get 5
            local.get 6
            i32.load
            local.get 5
            i32.const 2720
            i32.add
            i32.const 1
            i32.const 0
            i32.const 0
            call $fn_1347
            local.tee 2
            i32.load8_u offset=2692
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=152
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=148
            local.tee 7
            local.get 1
            i32.const 144
            i32.mul
            i32.add
            local.set 1
            loop  ;; label = @5
              local.get 7
              local.get 6
              i32.load
              local.get 2
              i32.load offset=2596
              i32.load offset=4
              i32.const 1
              i32.const 0
              call $fn_2492
              local.get 7
              i32.const 144
              i32.add
              local.tee 7
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 2
          call $fn_1346
          local.get 2
          i32.load8_u offset=2692
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          call $fn_542
          drop
        end
        local.get 5
        i32.const 2768
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 6
    call $fn_1213
    local.get 3
    i32.const 432
    i32.add
    global.set 0)
  ;; Function 9227
  ;; Initial table slot: 3525
  (func $fn_9227 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_3323)
  ;; Function 9228
  ;; Public source: (anonymous namespace)::SkMergeImageFilter::getTypeName() const | src/effects/imagefilters/SkMergeImageFilter.cpp | match: exact
  ;; Initial table slot: 3524
  (func $fn_9228 (type 1) (param i32) (result i32)
    i32.const 40727)
  ;; Function 9229
  ;; Initial table slot: 3523
  (func $fn_9229 (type 1) (param i32) (result i32)
    i32.const 3521)
  ;; Function 9230
  ;; Initial table slot: 3521
  (func $fn_9230 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i32.const 0
    i32.store8 offset=24
    local.get 2
    i64.const 17179869184
    i64.store offset=56 align=4
    local.get 2
    local.get 2
    i32.const 44
    i32.add
    i32.store offset=52
    block  ;; label = @1
      local.get 2
      i32.const 24
      i32.add
      local.get 1
      i32.const -1
      call $fn_644
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=97
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=52
      local.set 1
      local.get 2
      i32.load offset=56
      local.set 3
      local.get 2
      local.get 2
      i32.load8_u offset=40
      i32.store8 offset=16
      local.get 2
      local.get 2
      v128.load offset=24 align=4
      v128.store align=8
      local.get 2
      i32.const 20
      i32.add
      local.get 1
      local.get 3
      local.get 2
      call $fn_5161
      local.get 2
      i32.load offset=20
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store
    local.get 2
    i32.load offset=56
    local.tee 0
    if  ;; label = @1
      local.get 2
      i32.load offset=52
      local.tee 1
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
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
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load8_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=52
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9231
  ;; Public source: (anonymous namespace)::SkMatrixTransformImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMatrixTransformImageFilter.cpp | match: exact
  ;; Initial table slot: 3520
  (func $fn_9231 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store offset=24
    local.get 4
    local.get 3
    v128.load align=4
    v128.store offset=8 align=8
    local.get 4
    i32.const 68
    i32.add
    local.tee 5
    local.get 1
    i32.const 0
    local.get 2
    local.get 4
    i32.const 8
    i32.add
    call $fn_665
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=84
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        f32.load offset=64
        local.set 6
        local.get 2
        f32.load offset=80
        local.set 7
        local.get 2
        f32.load offset=112
        local.set 8
        local.get 2
        f32.load offset=68
        local.set 9
        local.get 2
        f32.load offset=84
        local.set 10
        local.get 2
        f32.load offset=116
        local.set 11
        local.get 2
        f32.load offset=76
        local.set 12
        local.get 2
        f32.load offset=92
        local.set 13
        local.get 2
        f32.load offset=124
        local.set 14
        local.get 4
        i32.const 128
        i32.store offset=124
        local.get 4
        local.get 14
        f32.store offset=120
        local.get 4
        local.get 13
        f32.store offset=116
        local.get 4
        local.get 12
        f32.store offset=112
        local.get 4
        local.get 11
        f32.store offset=108
        local.get 4
        local.get 10
        f32.store offset=104
        local.get 4
        local.get 9
        f32.store offset=100
        local.get 4
        local.get 8
        f32.store offset=96
        local.get 4
        local.get 7
        f32.store offset=92
        local.get 4
        local.get 6
        f32.store offset=88
        local.get 4
        i32.const 28
        i32.add
        local.tee 2
        local.get 1
        i32.const 40
        i32.add
        local.get 4
        i32.const 88
        i32.add
        call $fn_3328
        local.get 0
        local.get 2
        local.get 5
        call $fn_583
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8
      i32.const 0
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store8 offset=16
    local.get 4
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9232
  ;; Public source: (anonymous namespace)::SkMatrixTransformImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMatrixTransformImageFilter.cpp | match: exact
  ;; Initial table slot: 3519
  (func $fn_9232 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 32
    i32.add
    local.tee 6
    local.get 1
    local.get 2
    local.get 3
    call $fn_5162
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=24
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 2
    local.get 6
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9233
  ;; Initial table slot: 3518
  (func $fn_9233 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 480
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 464
    i32.add
    local.get 1
    local.get 2
    i32.const 4
    i32.add
    local.tee 5
    local.get 2
    i32.const 196
    i32.add
    call $fn_5162
    local.get 2
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=52
    local.get 3
    i32.const 56
    i32.add
    local.get 5
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=264
    local.get 3
    i32.const 268
    i32.add
    local.get 2
    i32.const 216
    i32.add
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=340
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=344 align=4
    local.get 2
    i32.load offset=308
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=360
    local.get 3
    local.get 2
    i32.load offset=312
    i32.store offset=364
    local.get 3
    local.get 3
    v128.load offset=464 align=4
    v128.store offset=248 align=4
    local.get 3
    i32.const 368
    i32.add
    local.get 1
    i32.const 0
    local.get 3
    i32.const 52
    i32.add
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=360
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
    block  ;; label = @1
      local.get 3
      i32.load offset=340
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
    block  ;; label = @1
      local.get 3
      i32.load offset=264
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
    block  ;; label = @1
      local.get 3
      i32.load offset=52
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
    local.get 2
    f32.load offset=68
    local.set 6
    local.get 2
    f32.load offset=84
    local.set 7
    local.get 2
    f32.load offset=116
    local.set 8
    local.get 2
    f32.load offset=72
    local.set 9
    local.get 2
    f32.load offset=88
    local.set 10
    local.get 2
    f32.load offset=120
    local.set 11
    local.get 2
    f32.load offset=80
    local.set 12
    local.get 2
    f32.load offset=96
    local.set 13
    local.get 2
    f32.load offset=128
    local.set 14
    local.get 3
    i32.const 128
    i32.store offset=88
    local.get 3
    local.get 14
    f32.store offset=84
    local.get 3
    local.get 13
    f32.store offset=80
    local.get 3
    local.get 12
    f32.store offset=76
    local.get 3
    local.get 11
    f32.store offset=72
    local.get 3
    local.get 10
    f32.store offset=68
    local.get 3
    local.get 9
    f32.store offset=64
    local.get 3
    local.get 8
    f32.store offset=60
    local.get 3
    local.get 7
    f32.store offset=56
    local.get 3
    local.get 6
    f32.store offset=52
    local.get 3
    i32.const 12
    i32.add
    local.tee 4
    local.get 1
    i32.const 40
    i32.add
    local.get 3
    i32.const 52
    i32.add
    call $fn_3328
    local.get 0
    local.get 3
    i32.const 368
    i32.add
    local.get 2
    local.get 4
    local.get 1
    i32.const 80
    i32.add
    call $fn_1740
    block  ;; label = @1
      local.get 3
      i32.load offset=444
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
      local.get 3
      i32.load offset=368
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
    i32.const 480
    i32.add
    global.set 0)
  ;; Function 9234
  ;; Public source: (anonymous namespace)::SkMatrixTransformImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkMatrixTransformImageFilter.cpp | match: exact
  ;; Initial table slot: 3516
  (func $fn_9234 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=24
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 0
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        local.get 3
        local.get 1
        i32.load offset=8
        i32.load
        local.tee 4
        local.get 2
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      v128.load align=4
      v128.store align=8
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 1
    i32.const 40
    i32.add
    local.get 0
    local.get 3
    call $fn_259
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9235
  ;; Public source: (anonymous namespace)::SkMatrixTransformImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkMatrixTransformImageFilter.cpp | match: exact
  ;; Initial table slot: 3515
  (func $fn_9235 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    call $fn_859
    local.get 2
    local.get 0
    i64.load offset=72 align=4
    i64.store offset=40
    local.get 2
    local.get 0
    v128.load offset=56 align=4
    v128.store offset=24 align=8
    local.get 2
    local.get 0
    v128.load offset=40 align=4
    v128.store offset=8 align=8
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 80
    i32.add
    local.get 1
    i32.load
    i32.load offset=96
    call_indirect (type 2)
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9236
  ;; Public source: (anonymous namespace)::SkMatrixTransformImageFilter::getTypeName() const | src/effects/imagefilters/SkMatrixTransformImageFilter.cpp | match: exact
  ;; Initial table slot: 3514
  (func $fn_9236 (type 1) (param i32) (result i32)
    i32.const 40536)
  ;; Function 9237
  ;; Initial table slot: 3513
  (func $fn_9237 (type 1) (param i32) (result i32)
    i32.const 3510)
  ;; Function 9238
  ;; Initial table slot: 3511
  (func $fn_9238 (type 2) (param i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=56
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i64.const 17179869184
    i64.store offset=72 align=4
    local.get 2
    local.get 2
    i32.const 60
    i32.add
    i32.store offset=68
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 40
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.const 32
        i32.add
        call $fn_1109
        local.get 2
        i32.load offset=72
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        f32.load offset=36
        local.set 4
        local.get 2
        f32.load offset=32
        local.set 5
        local.get 2
        i32.load offset=68
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store offset=24
        local.get 2
        local.get 2
        i32.load8_u offset=56
        i32.store8 offset=16
        local.get 2
        local.get 2
        v128.load offset=40 align=4
        v128.store align=8
        local.get 2
        i32.const 28
        i32.add
        local.get 5
        local.get 4
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        call $via_image_filter_make_offset_5163
        local.get 2
        i32.load offset=28
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load offset=24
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
      local.get 2
      i32.load offset=72
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=76
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9239
  ;; Initial table slot: 3510
  (func $fn_9239 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=88
    local.get 2
    i32.const 0
    i32.store8 offset=72
    local.get 2
    i64.const 17179869184
    i64.store offset=104 align=4
    local.get 2
    local.get 2
    i32.const 92
    i32.add
    i32.store offset=100
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 72
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i64.const 69784829952
        i64.store offset=64
        local.get 2
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=48
        local.get 2
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 1
        local.get 2
        i32.const 32
        i32.add
        call $fn_822
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.sub
          i32.const 81
          i32.le_u
          if  ;; label = @4
            local.get 1
            call $fn_269
            local.tee 3
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=97
              i32.eqz
              if  ;; label = @6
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
            local.set 1
            local.get 2
            i32.const 0
            i32.store offset=8
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    i32.const 0
                    local.get 3
                    local.get 1
                    select
                    i32.const 1
                    i32.sub
                    br_table 2 (;@6;) 1 (;@7;) 0 (;@8;) 3 (;@5;)
                  end
                  local.get 2
                  v128.const i32x4 0x3eaaaaab 0x3eaaaaab 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 2
                  i32.const 1
                  i32.store8 offset=12
                  br 4 (;@3;)
                end
                local.get 2
                i64.const 8589934593
                i64.store offset=24 align=4
                local.get 2
                i64.const 0
                i64.store offset=16 align=4
                local.get 2
                i32.const 0
                i32.store8 offset=12
                br 3 (;@3;)
              end
              local.get 2
              i64.const 1
              i64.store offset=24 align=4
              local.get 2
              i64.const 0
              i64.store offset=16 align=4
              local.get 2
              i32.const 0
              i32.store8 offset=12
              br 2 (;@3;)
            end
            local.get 2
            i32.const 0
            i32.store8 offset=12
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            br 1 (;@3;)
          end
          local.get 2
          i32.const 8
          i32.add
          local.get 1
          call $fn_1339
        end
        local.get 2
        i32.load offset=104
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=100
            i32.load
            local.tee 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 116
              i32.add
              local.get 2
              i32.const 32
              i32.add
              call $fn_303
              local.get 2
              i32.load8_u offset=156
              br_if 1 (;@4;)
              local.get 0
              i32.const 0
              i32.store
              br 3 (;@2;)
            end
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 2
            i32.const 116
            i32.add
            local.get 2
            i32.const 32
            i32.add
            call $fn_303
            local.get 2
            i32.load8_u offset=156
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          i32.const 104
          call $allocate_or_abort_207
          local.get 2
          local.get 1
          i32.store offset=112
          local.get 2
          i32.const 0
          i32.store16 offset=6
          local.get 2
          i32.const 0
          i32.store16 offset=116 align=1
          local.get 2
          i32.const 112
          i32.add
          i32.const 1
          local.get 2
          i32.const 6
          i32.add
          call $fn_582
          local.tee 1
          i32.const 941840
          i32.store
          local.get 1
          local.get 2
          i64.load offset=32
          i64.store offset=40
          local.get 1
          local.get 2
          v128.load offset=40 align=8
          v128.store offset=48 align=8
          local.get 1
          i32.const -64
          i32.sub
          local.get 2
          v128.load offset=56 align=8
          v128.store align=8
          local.get 1
          local.get 2
          v128.load offset=16 align=4
          v128.store offset=88 align=4
          local.get 1
          local.get 2
          i64.load offset=8 align=4
          i64.store offset=80 align=4
          local.get 1
          i32.load8_u offset=76
          i32.const 128
          i32.and
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.const 40
            i32.add
            call $fn_252
            i32.store offset=76
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=112
            local.tee 3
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
          local.get 0
          local.get 1
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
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
      i32.load offset=104
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=100
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=108
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=100
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 160
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9240
  ;; Public source: (anonymous namespace)::SkMatrixConvolutionImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMatrixConvolutionImageFilter.cpp | match: exact
  ;; Initial table slot: 3509
  (func $fn_9240 (type 6) (param i32 i32 i32 i32)
    (local i32 v128 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=76
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load offset=72
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store8 offset=16
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 4
      local.get 3
      i32.load offset=16
      i32.store offset=24
      local.get 4
      local.get 3
      v128.load align=4
      v128.store offset=8 align=8
      i32.const 0
      local.set 3
      local.get 4
      i32.const 32
      i32.add
      local.get 1
      i32.const 0
      local.get 2
      local.get 4
      i32.const 8
      i32.add
      call $fn_665
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=48
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 4
          v128.load offset=32
          local.tee 5
          i64x2.extend_low_i32x4_s
          local.get 1
          v128.load64_zero offset=60 align=4
          local.tee 7
          local.get 1
          v128.load64_zero offset=52 align=4
          i32x4.sub
          v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
          i32x4.add
          i64x2.extend_low_i32x4_s
          i64x2.add
          local.tee 6
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          local.get 6
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i64x2.lt_s
          v128.bitselect
          local.tee 6
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          local.get 6
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          i64x2.gt_s
          v128.bitselect
          local.get 5
          i64x2.extend_high_i32x4_s
          local.get 7
          i64x2.extend_low_i32x4_s
          i64x2.add
          local.tee 5
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          local.get 5
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i64x2.lt_s
          v128.bitselect
          local.tee 5
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          local.get 5
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          i64x2.gt_s
          v128.bitselect
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store align=4
          i32.const 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8
      end
      local.get 0
      local.get 3
      i32.store8 offset=16
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9241
  ;; Public source: (anonymous namespace)::SkMatrixConvolutionImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMatrixConvolutionImageFilter.cpp | match: exact
  ;; Initial table slot: 3508
  (func $fn_9241 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 v128 v128 v128 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    v128.load align=4
    local.tee 8
    i64x2.extend_low_i32x4_s
    local.get 1
    v128.load offset=52 align=4
    local.tee 6
    i32x4.neg
    local.tee 9
    i64x2.extend_high_i32x4_s
    i64x2.add
    local.tee 7
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 7
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 7
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 7
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    local.get 8
    i64x2.extend_high_i32x4_s
    local.get 9
    local.get 6
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
    v128.not
    local.get 6
    i32x4.add
    i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
    i64x2.extend_high_i32x4_s
    i64x2.add
    local.tee 6
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 6
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 6
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 6
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
    v128.store offset=32
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=24
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 2
    local.get 5
    i32.const 32
    i32.add
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9242
  ;; Public source: (anonymous namespace)::SkMatrixConvolutionImageFilter::onFilterImage(skif::Context const&) const | src/effects/imagefilters/SkMatrixConvolutionImageFilter.cpp | match: likely
  ;; Initial table slot: 3507
  (func $fn_9242 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 i64 f32)
    global.get 0
    i32.const 752
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    v128.load offset=196 align=4
    local.tee 13
    i64x2.extend_low_i32x4_s
    local.get 1
    v128.load offset=52 align=4
    local.tee 11
    i32x4.neg
    local.tee 14
    i64x2.extend_high_i32x4_s
    i64x2.add
    local.set 12
    local.get 2
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=112
    local.get 3
    i32.const 116
    i32.add
    local.get 2
    i32.const 4
    i32.add
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=324
    local.get 3
    i32.const 328
    i32.add
    local.get 2
    i32.const 216
    i32.add
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=400
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=404 align=4
    local.get 2
    i32.load offset=308
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=420
    local.get 2
    i32.load offset=312
    local.set 4
    local.get 3
    local.get 12
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 12
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 12
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 12
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    local.get 13
    i64x2.extend_high_i32x4_s
    local.get 14
    local.get 11
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
    v128.not
    local.get 11
    i32x4.add
    i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
    i64x2.extend_high_i32x4_s
    i64x2.add
    local.tee 11
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 11
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 11
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 11
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
    v128.store offset=308 align=4
    local.get 3
    local.get 4
    i32.store offset=424
    local.get 3
    i32.const 432
    i32.add
    local.get 1
    i32.const 0
    local.get 3
    i32.const 112
    i32.add
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=420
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
    block  ;; label = @1
      local.get 3
      i32.load offset=400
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
    block  ;; label = @1
      local.get 3
      i32.load offset=324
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
    block  ;; label = @1
      local.get 3
      i32.load offset=112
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
    local.get 2
    i32.const 196
    i32.add
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=76
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              f32.load offset=72
              f32.const 0x0p+0 (;=0;)
              f32.eq
              br_if 0 (;@5;)
              local.get 3
              local.get 4
              v128.load align=4
              v128.store offset=96
              br 1 (;@4;)
            end
            local.get 3
            local.get 1
            v128.load64_zero offset=60 align=4
            local.tee 11
            local.get 1
            v128.load64_zero offset=52 align=4
            i32x4.sub
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            i32x4.add
            i64x2.extend_low_i32x4_s
            local.get 3
            v128.load offset=512 align=4
            local.tee 12
            i64x2.extend_low_i32x4_s
            i64x2.add
            local.tee 13
            v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
            local.get 13
            v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
            i64x2.lt_s
            v128.bitselect
            local.tee 13
            v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
            local.get 13
            v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
            i64x2.gt_s
            v128.bitselect
            local.get 11
            i64x2.extend_low_i32x4_s
            local.get 12
            i64x2.extend_high_i32x4_s
            i64x2.add
            local.tee 11
            v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
            local.get 11
            v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
            i64x2.lt_s
            v128.bitselect
            local.tee 11
            v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
            local.get 11
            v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
            i64x2.gt_s
            v128.bitselect
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            v128.store offset=96
            local.get 3
            i32.const 96
            i32.add
            local.tee 5
            local.get 5
            local.get 4
            call $fn_248
            br_if 0 (;@4;)
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 3
            i32.store offset=32
            local.get 0
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 0
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 3
            i64.const 69784829952
            i64.store offset=144
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=128
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=112
            local.get 3
            i32.const 112
            i32.add
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_292
            local.get 0
            local.get 3
            i64.load offset=144
            i64.store offset=68 align=4
            local.get 0
            local.get 3
            v128.load offset=128
            v128.store offset=52 align=4
            local.get 0
            local.get 3
            v128.load offset=112
            v128.store offset=36 align=4
            local.get 0
            i32.const 0
            i32.store offset=76
            i32.const 0
            local.set 2
            local.get 3
            local.get 0
            i32.load
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=16
              local.get 1
              i32.load offset=8
              i32.sub
              local.set 2
              local.get 1
              i32.load offset=20
              local.get 1
              i32.load offset=12
              i32.sub
            else
              i32.const 0
            end
            i32.store offset=124
            local.get 3
            local.get 2
            i32.store offset=120
            local.get 3
            i64.const 0
            i64.store offset=112 align=4
            local.get 0
            i32.const 80
            i32.add
            local.get 0
            i32.const 36
            i32.add
            local.get 3
            i32.const 112
            i32.add
            call $fn_583
            br 1 (;@3;)
          end
          local.get 3
          i32.const 112
          i32.add
          local.get 2
          call $fn_1214
          local.set 7
          local.get 3
          v128.load offset=96
          local.tee 12
          i64x2.extend_low_i32x4_s
          local.get 1
          v128.load offset=52 align=4
          local.tee 11
          i32x4.neg
          local.tee 13
          i64x2.extend_high_i32x4_s
          i64x2.add
          local.tee 14
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          local.get 14
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i64x2.lt_s
          v128.bitselect
          local.tee 14
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          i64x2.gt_s
          local.set 15
          local.get 12
          i64x2.extend_high_i32x4_s
          local.get 13
          local.get 11
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          v128.not
          local.get 11
          i32x4.add
          i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
          i64x2.extend_high_i32x4_s
          i64x2.add
          local.tee 11
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          local.get 11
          v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
          i64x2.lt_s
          v128.bitselect
          local.tee 11
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          i64x2.gt_s
          local.set 12
          local.get 3
          i32.load offset=432
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 4
          i32.store offset=528
          local.get 3
          i32.const 532
          i32.add
          local.get 3
          i32.const 436
          i32.add
          i32.const 72
          memory.copy
          local.get 3
          i32.load offset=508
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          i32.const 362396
          v128.load align=4
          v128.store offset=656 align=4
          local.get 3
          local.get 4
          i32.store offset=604
          local.get 3
          local.get 3
          v128.load offset=512 align=4
          v128.store offset=608 align=4
          local.get 3
          i32.const 1
          i32.store offset=644
          local.get 3
          i32.const 1
          i32.store8 offset=640
          local.get 3
          local.get 14
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          local.get 15
          v128.bitselect
          local.get 11
          v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
          local.get 12
          v128.bitselect
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.store offset=624 align=4
          local.get 3
          i32.const 362388
          i64.load align=4
          i64.store offset=648 align=4
          local.get 7
          i32.const 148
          i32.add
          local.get 3
          i32.const 528
          i32.add
          call $fn_1032
          block  ;; label = @4
            local.get 3
            i32.load offset=604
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
            i32.load offset=528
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
          local.get 3
          i32.const 1
          i32.store8 offset=688
          local.get 3
          local.get 3
          i64.load offset=104
          local.tee 16
          i64.store offset=680
          local.get 3
          local.get 16
          i64.store offset=80
          local.get 3
          local.get 3
          i32.load offset=688
          i32.store offset=88
          local.get 3
          local.get 3
          i64.load offset=96
          local.tee 16
          i64.store offset=672
          local.get 3
          local.get 16
          i64.store offset=72
          local.get 3
          i32.const 700
          i32.add
          local.get 7
          local.get 3
          i32.const 72
          i32.add
          call $fn_1504
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=708
              local.get 3
              i32.load offset=700
              i32.gt_s
              if  ;; label = @6
                local.get 3
                i32.load offset=712
                local.get 3
                i32.load offset=704
                i32.gt_s
                br_if 1 (;@5;)
              end
              local.get 0
              i64.const 0
              i64.store align=4
              local.get 0
              i32.const 3
              i32.store offset=32
              local.get 0
              i32.const 362388
              i64.load align=4
              i64.store offset=8 align=4
              local.get 0
              i32.const 362396
              v128.load align=4
              v128.store offset=16 align=4
              local.get 3
              i64.const 69784829952
              i64.store offset=560
              local.get 3
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=544
              local.get 3
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=528
              local.get 3
              i32.const 528
              i32.add
              local.tee 1
              f32.const 0x0p+0 (;=0;)
              f32.const 0x0p+0 (;=0;)
              call $fn_292
              local.get 0
              local.get 3
              i64.load offset=560
              i64.store offset=68 align=4
              local.get 0
              local.get 3
              v128.load offset=544
              v128.store offset=52 align=4
              local.get 0
              local.get 3
              v128.load offset=528
              v128.store offset=36 align=4
              local.get 0
              i32.const 0
              i32.store offset=76
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=528 align=8
              local.get 0
              i32.const 80
              i32.add
              local.get 0
              i32.const 36
              i32.add
              local.get 1
              call $fn_583
              br 1 (;@4;)
            end
            local.get 3
            i32.const 692
            i32.add
            local.get 7
            local.get 3
            i32.const 700
            i32.add
            i32.const 0
            call $fn_1505
            local.get 3
            i32.load offset=696
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            i32.load offset=692
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=56
                local.get 1
                i32.load offset=52
                i32.mul
                local.tee 8
                i32.const 28
                i32.lt_s
                local.tee 5
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=104
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 1
                  i32.load offset=108
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                end
                i32.const 519
                i32.const 520
                i32.const 521
                local.get 8
                i32.const 65
                i32.lt_u
                select
                local.get 5
                select
                call $fn_755
                local.tee 5
                if  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 3
                local.get 5
                i32.store offset=724
                local.get 3
                i32.const 728
                i32.add
                local.get 5
                call $fn_361
                call $fn_964
                local.get 3
                i32.load offset=724
                local.tee 9
                i32.load offset=52
                local.set 5
                local.get 9
                i32.load offset=48
                local.set 6
                local.get 3
                i32.const 0
                i32.store offset=740
                local.get 3
                i64.const 0
                i64.store offset=732 align=4
                local.get 5
                local.get 6
                i32.ne
                if  ;; label = @7
                  local.get 5
                  local.get 6
                  i32.sub
                  local.tee 5
                  i32.const 4
                  i32.shr_s
                  local.tee 10
                  i32.const 1073741824
                  i32.ge_u
                  br_if 6 (;@1;)
                  local.get 3
                  local.get 5
                  i32.const 2
                  i32.shr_s
                  local.tee 5
                  call $allocate_or_abort_207
                  local.tee 6
                  i32.store offset=732
                  local.get 3
                  local.get 6
                  local.get 10
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.store offset=740
                  local.get 5
                  if  ;; label = @8
                    local.get 6
                    i32.const 0
                    local.get 5
                    memory.fill
                  end
                  local.get 3
                  local.get 5
                  local.get 6
                  i32.add
                  i32.store offset=736
                end
                local.get 3
                i32.const 5
                i32.store offset=532
                local.get 3
                i32.const 64303
                i32.store offset=528
                local.get 3
                local.get 3
                i64.load offset=528 align=4
                i64.store offset=64
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    local.get 3
                    i32.const -64
                    i32.sub
                    call $fn_719
                    local.tee 5
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=732
                      local.get 5
                      i32.load offset=12
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 6
                      i32.load
                      local.set 5
                      local.get 6
                      local.get 4
                      i32.store
                      local.get 5
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 5
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.eq
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    local.tee 5
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 5
                  local.get 5
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.const 28
                    i32.ge_s
                    if  ;; label = @9
                      local.get 3
                      i32.const 720
                      i32.add
                      local.get 2
                      i32.load
                      local.tee 2
                      local.get 1
                      i32.const 80
                      i32.add
                      local.get 2
                      i32.load
                      i32.load offset=20
                      call_indirect (type 4)
                      local.get 3
                      i32.load offset=720
                      local.tee 4
                      if  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.store8 offset=532
                        local.get 3
                        i32.const 0
                        i32.store offset=528
                        local.get 3
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=536 align=4
                        global.get 0
                        i32.const 16
                        i32.sub
                        local.tee 2
                        global.set 0
                        local.get 4
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                        local.get 2
                        local.get 4
                        i32.store offset=12
                        local.get 3
                        i32.const 716
                        i32.add
                        local.get 2
                        i32.const 12
                        i32.add
                        i32.const 0
                        i32.const 0
                        local.get 3
                        i32.const 528
                        i32.add
                        i32.const 0
                        call $fn_5833
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=12
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 2
                        i32.const 16
                        i32.add
                        global.set 0
                        local.get 3
                        i32.const 6
                        i32.store offset=748
                        local.get 3
                        i32.const 52010
                        i32.store offset=744
                        local.get 3
                        local.get 3
                        i64.load offset=744 align=4
                        i64.store offset=56
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=724
                          local.get 3
                          i32.const 56
                          i32.add
                          call $fn_719
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load offset=716
                          local.set 4
                          local.get 3
                          i32.const 0
                          i32.store offset=716
                          local.get 3
                          i32.load offset=732
                          local.get 2
                          i32.load offset=12
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 5
                          i32.load
                          local.set 2
                          local.get 5
                          local.get 4
                          i32.store
                          local.get 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 2
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=716
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 2
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 1
                        i32.load offset=112
                        local.set 4
                        local.get 1
                        i32.load offset=116
                        local.set 5
                        local.get 3
                        i32.const 16
                        i32.store offset=532
                        local.get 3
                        i32.const 37512
                        i32.store offset=528
                        local.get 3
                        local.get 3
                        i64.load offset=528 align=4
                        i64.store offset=48
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=724
                          local.get 3
                          i32.const 48
                          i32.add
                          call $fn_529
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=12
                          local.tee 6
                          i32.const 11
                          i32.ge_u
                          if  ;; label = @12
                            unreachable
                          end
                          local.get 2
                          i32.load offset=16
                          local.get 6
                          i32.const 2
                          i32.shl
                          i32.const 361280
                          i32.add
                          i32.load
                          i32.mul
                          i32.const 8
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 3
                          i32.const 724
                          i32.add
                          call $fn_528
                          local.get 2
                          i32.load offset=8
                          i32.add
                          local.tee 2
                          local.get 4
                          i32.store offset=4 align=1
                          local.get 2
                          local.get 5
                          i32.store align=1
                        end
                        local.get 3
                        i32.load offset=720
                        local.tee 2
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 2 (;@8;)
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                        br 2 (;@8;)
                      end
                      local.get 3
                      i32.const 0
                      i32.store offset=528
                      br 2 (;@7;)
                    end
                    local.get 3
                    i32.const 528
                    i32.add
                    local.tee 2
                    i32.const 0
                    i32.const 112
                    memory.fill
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=44
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      i32.const 2
                      i32.shl
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 1
                      i32.load offset=40
                      local.get 4
                      memory.copy
                    end
                    local.get 3
                    i32.const 6
                    i32.store offset=748
                    local.get 3
                    i32.const 52010
                    i32.store offset=744
                    local.get 3
                    local.get 3
                    i64.load offset=744 align=4
                    i64.store offset=40
                    local.get 3
                    i32.load offset=724
                    local.get 3
                    i32.const 40
                    i32.add
                    call $fn_529
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=12
                    local.tee 4
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 2
                    i32.load offset=16
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.const 361280
                    i32.add
                    i32.load
                    i32.mul
                    i32.const 112
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 724
                    i32.add
                    call $fn_528
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 3
                    i32.const 528
                    i32.add
                    i32.const 112
                    memory.copy
                  end
                  local.get 1
                  i64.load offset=52 align=4
                  local.set 16
                  local.get 3
                  i32.const 4
                  i32.store offset=532
                  local.get 3
                  i32.const 58083
                  i32.store offset=528
                  local.get 3
                  local.get 3
                  i64.load offset=528 align=4
                  i64.store offset=32
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=724
                    local.get 3
                    i32.const 32
                    i32.add
                    call $fn_529
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=12
                    local.tee 4
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 2
                    i32.load offset=16
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.const 361280
                    i32.add
                    i32.load
                    i32.mul
                    i32.const 8
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 724
                    i32.add
                    call $fn_528
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 16
                    i64.store align=1
                  end
                  local.get 1
                  i64.load offset=60 align=4
                  local.set 16
                  local.get 3
                  i32.const 6
                  i32.store offset=532
                  local.get 3
                  i32.const 30894
                  i32.store offset=528
                  local.get 3
                  local.get 3
                  i64.load offset=528 align=4
                  i64.store offset=24
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=724
                    local.get 3
                    i32.const 24
                    i32.add
                    call $fn_529
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=12
                    local.tee 4
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 2
                    i32.load offset=16
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.const 361280
                    i32.add
                    i32.load
                    i32.mul
                    i32.const 8
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 724
                    i32.add
                    call $fn_528
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.get 16
                    i64.store align=1
                  end
                  local.get 1
                  i32.load offset=68
                  local.set 4
                  local.get 1
                  f32.load offset=72
                  local.set 17
                  local.get 3
                  i32.const 11
                  i32.store offset=532
                  local.get 3
                  i32.const 37500
                  i32.store offset=528
                  local.get 3
                  local.get 3
                  i64.load offset=528 align=4
                  i64.store offset=16
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=724
                    local.get 3
                    i32.const 16
                    i32.add
                    call $fn_529
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=12
                    local.tee 5
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 2
                    i32.load offset=16
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.const 361280
                    i32.add
                    i32.load
                    i32.mul
                    i32.const 8
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 724
                    i32.add
                    call $fn_528
                    local.get 2
                    i32.load offset=8
                    i32.add
                    local.tee 2
                    local.get 17
                    f32.const 0x1.fep+7 (;=255;)
                    f32.div
                    f32.store offset=4 align=1
                    local.get 2
                    local.get 4
                    i32.store align=1
                  end
                  local.get 1
                  i32.load8_u offset=76
                  local.set 2
                  local.get 3
                  i32.const 13
                  i32.store offset=532
                  local.get 3
                  i32.const 70057
                  i32.store offset=528
                  local.get 3
                  local.get 3
                  i64.load offset=528 align=4
                  i64.store offset=8
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=724
                    local.get 3
                    i32.const 8
                    i32.add
                    call $fn_529
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=12
                    local.tee 4
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 1
                    i32.load offset=16
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.const 361280
                    i32.add
                    i32.load
                    i32.mul
                    i32.const 4
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 724
                    i32.add
                    call $fn_528
                    local.get 1
                    i32.load offset=8
                    i32.add
                    local.get 2
                    i32.store align=1
                  end
                  local.get 3
                  i32.const 528
                  i32.add
                  local.get 3
                  i32.const 724
                  i32.add
                  call $fn_965
                end
                local.get 3
                i32.load offset=732
                local.tee 4
                if  ;; label = @7
                  local.get 4
                  local.tee 1
                  local.get 3
                  i32.load offset=736
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 4
                        i32.sub
                        local.tee 2
                        i32.load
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
                      local.get 2
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i32.load offset=732
                    local.set 1
                  end
                  local.get 3
                  local.get 4
                  i32.store offset=736
                  local.get 3
                  i32.load offset=740
                  drop
                  local.get 1
                  call $free
                end
                block  ;; label = @7
                  local.get 3
                  i32.load offset=728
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
                  local.tee 2
                  if  ;; label = @8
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
                local.get 3
                i32.load offset=724
                local.tee 1
                i32.eqz
                br_if 1 (;@5;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                br 1 (;@5;)
              end
              local.get 3
              i32.const 0
              i32.store offset=528
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 0
            local.get 7
            local.get 3
            i32.const 528
            i32.add
            local.get 3
            i32.const 700
            i32.add
            i32.const 0
            call $fn_1503
            local.get 3
            i32.load offset=528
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
          local.get 7
          call $fn_1213
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=508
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
        block  ;; label = @3
          local.get 3
          i32.load offset=432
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
        local.get 3
        i32.const 752
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 9243
  ;; Initial table slot: 4895
  (func $fn_9243 (type 3) (param i32 i32) (result i32)
    (local i32)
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
    local.get 0)
  ;; Function 9244
  ;; Public source: (anonymous namespace)::SkMatrixConvolutionImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkMatrixConvolutionImageFilter.cpp | match: exact
  ;; Initial table slot: 3504
  (func $fn_9244 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    call $fn_859
    local.get 1
    local.get 0
    i32.load offset=52
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=56
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 2
    local.get 0
    i64.load offset=40
    local.tee 4
    i64.store offset=8 align=4
    local.get 1
    i32.load
    i32.load offset=24
    local.set 3
    local.get 2
    local.get 4
    i64.store
    local.get 1
    local.get 2
    local.get 3
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=68
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=72
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=60
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=64
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=76
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9245
  ;; Public source: (anonymous namespace)::SkMatrixConvolutionImageFilter::getTypeName() const | src/effects/imagefilters/SkMatrixConvolutionImageFilter.cpp | match: exact
  ;; Initial table slot: 3503
  (func $fn_9245 (type 1) (param i32) (result i32)
    i32.const 40505)
  ;; Function 9246
  ;; Initial table slot: 3502
  (func $fn_9246 (type 1) (param i32) (result i32)
    i32.const 3499)
  ;; Function 9247
  ;; Initial table slot: 3501
  (func $fn_9247 (type 0) (param i32)
    local.get 0
    i32.const 80
    i32.add
    call $fn_246
    local.get 0
    i32.load8_u offset=48
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=40
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_1113
    call $free)
  ;; Function 9248
  ;; Initial table slot: 3500
  (func $fn_9248 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 80
    i32.add
    call $fn_246
    local.get 0
    i32.load8_u offset=48
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=40
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_1113)
  ;; Function 9249
  ;; Initial table slot: 3499
  (func $fn_9249 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=152
    local.get 2
    i32.const 0
    i32.store8 offset=136
    local.get 2
    i64.const 17179869184
    i64.store offset=168 align=4
    local.get 2
    local.get 2
    i32.const 156
    i32.add
    i32.store offset=164
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 136
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        call $fn_269
        local.tee 4
        i32.store offset=128
        local.get 2
        local.get 1
        call $fn_269
        local.tee 8
        i32.store offset=132
        local.get 1
        call $fn_3276
        local.tee 5
        i64.extend_i32_s
        local.get 8
        i64.extend_i32_s
        local.get 4
        i64.extend_i32_s
        i64.mul
        i64.ne
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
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
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.get 1
            i32.load
            i32.sub
            i32.const 2
            i32.shr_u
            local.get 5
            i32.lt_u
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=97
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.store8 offset=97
                local.get 1
                local.get 1
                i32.load offset=4
                i32.store
              end
              local.get 1
              i32.load8_u offset=97
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store offset=124
                local.get 2
                i32.const 0
                i32.store offset=52
                br 2 (;@4;)
              end
              local.get 0
              i32.const 0
              i32.store
              br 3 (;@2;)
            end
            i32.const 0
            local.set 4
            local.get 2
            i32.const 0
            i32.store offset=124
            local.get 2
            i32.const 0
            i32.store offset=52
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          call $free_if_nonzero_208
          block (result i32)  ;; label = @4
            local.get 5
            i32.const 18
            i32.ge_s
            if  ;; label = @5
              local.get 5
              i32.const 4
              call $fn_277
              br 1 (;@4;)
            end
            local.get 2
            i32.const 56
            i32.add
            i32.const 0
            local.get 5
            i32.const 0
            i32.gt_s
            select
          end
          local.set 4
          local.get 2
          local.get 5
          i32.store offset=124
          local.get 2
          local.get 4
          i32.store offset=52
        end
        local.get 2
        local.get 5
        i32.store offset=48
        local.get 2
        local.get 4
        i32.store offset=44
        local.get 2
        local.get 2
        i64.load offset=44 align=4
        i64.store
        block  ;; label = @3
          local.get 1
          local.get 2
          call $fn_1725
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          call $fn_293
          local.set 18
          local.get 1
          call $fn_293
          local.set 17
          local.get 2
          local.get 1
          call $fn_269
          i32.store offset=36
          local.get 2
          local.get 1
          call $fn_269
          i32.store offset=40
          i32.const 3
          local.set 4
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.sub
          i32.const 100
          i32.le_u
          if  ;; label = @4
            local.get 1
            call $fn_269
            local.tee 5
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=97
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.store8 offset=97
                local.get 1
                local.get 1
                i32.load offset=4
                i32.store
              end
            end
            i32.const 0
            local.get 5
            local.get 1
            i32.load8_u offset=97
            select
            local.set 4
          end
          local.get 1
          call $fn_541
          local.set 8
          local.get 1
          i32.load8_u offset=97
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=168
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=52
          local.set 5
          local.get 2
          i32.load offset=164
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 1
          i32.store offset=28
          local.get 2
          local.get 2
          i32.load8_u offset=152
          i32.store8 offset=24
          local.get 2
          local.get 2
          v128.load offset=136 align=4
          v128.store offset=8 align=8
          local.get 2
          i32.const 32
          i32.add
          local.set 7
          local.get 2
          i32.const 8
          i32.add
          local.set 13
          global.get 0
          i32.const 96
          i32.sub
          local.tee 3
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=128
              local.tee 1
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 2
                i32.load offset=132
                local.tee 11
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            i32.const -1
            local.get 1
            i64.extend_i32_u
            local.get 11
            i64.extend_i32_u
            i64.mul
            local.tee 23
            i32.wrap_i64
            local.get 23
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            select
            i32.const 257
            i32.ge_u
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 5
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=36
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                local.get 2
                i32.load offset=128
                i32.ge_s
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=40
                local.tee 1
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                local.get 2
                i32.load offset=132
                i32.lt_s
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=28
            local.set 1
            local.get 2
            i32.const 0
            i32.store offset=28
            local.get 7
            local.get 1
            i32.store
            block  ;; label = @5
              local.get 4
              i32.const 3
              i32.eq
              br_if 0 (;@5;)
              local.get 13
              i32.load8_u offset=16
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.const 0
              i32.store
              local.get 3
              local.get 1
              i32.store offset=16
              local.get 3
              i32.const -64
              i32.sub
              local.get 13
              local.get 4
              local.get 3
              i32.const 16
              i32.add
              call $fn_784
              local.get 3
              i32.load offset=64
              local.set 4
              local.get 3
              i32.const 0
              i32.store offset=64
              local.get 7
              i32.load
              local.set 1
              local.get 7
              local.get 4
              i32.store
              block  ;; label = @6
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 3
                i32.load offset=64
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
              local.get 3
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            i32.const 120
            call $allocate_or_abort_207
            local.get 3
            i32.const 0
            i32.store16 offset=10
            local.get 3
            i32.const 0
            i32.store16 offset=54 align=1
            local.get 7
            i32.const 1
            local.get 3
            i32.const 10
            i32.add
            call $fn_582
            local.tee 6
            i32.const 941772
            i32.store
            local.get 2
            i32.load offset=132
            local.set 1
            local.get 2
            i32.load offset=128
            local.set 4
            local.get 6
            i64.const 0
            i64.store offset=40 align=4
            local.get 3
            i64.const 1073741823
            i64.store offset=72
            local.get 3
            i32.const 4
            i32.store offset=64
            local.get 3
            i32.const 20
            i32.add
            local.get 3
            i32.const -64
            i32.sub
            local.get 1
            local.get 4
            i32.mul
            local.tee 1
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 3
            i32.load offset=24
            local.set 4
            local.get 6
            local.get 3
            i32.load offset=20
            local.tee 11
            i32.store offset=40
            local.get 6
            local.get 1
            i32.store offset=44
            local.get 6
            local.get 4
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.or
            i32.store offset=48
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const 2
              i32.shl
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              local.get 5
              local.get 1
              memory.copy
            end
            local.get 6
            local.get 2
            i64.load offset=128 align=4
            i64.store offset=52 align=4
            local.get 2
            i64.load offset=36 align=4
            local.set 23
            local.get 6
            local.get 8
            i32.store8 offset=76
            local.get 6
            local.get 17
            f32.store offset=72
            local.get 6
            local.get 18
            f32.store offset=68
            local.get 6
            local.get 23
            i64.store offset=60 align=4
            local.get 6
            i32.const 80
            i32.add
            local.tee 1
            i32.const 0
            i32.store offset=8
            local.get 1
            i64.const 0
            i64.store align=4
            local.get 1
            i64.const 0
            i64.store offset=16 align=4
            local.get 1
            i32.const 0
            i32.store offset=12
            local.get 1
            i64.const 0
            i64.store offset=24 align=4
            local.get 1
            block  ;; label = @5
              local.get 2
              i32.load offset=132
              local.get 2
              i32.load offset=128
              i32.mul
              local.tee 8
              i32.const 27
              i32.le_s
              if  ;; label = @6
                local.get 6
                i64.const 4575657221408423936
                i64.store offset=112 align=4
                local.get 3
                i32.const 0
                i32.store offset=28
                local.get 3
                i64.const 0
                i64.store offset=20 align=4
                local.get 3
                i64.const 0
                i64.store offset=36 align=4
                local.get 3
                i32.const 0
                i32.store offset=32
                local.get 3
                i64.const 0
                i64.store offset=44 align=4
                br 1 (;@5;)
              end
              local.get 8
              i32.const 1
              i32.sub
              local.tee 1
              i32.const 3
              i32.and
              local.set 9
              local.get 5
              f32.load
              local.set 17
              block  ;; label = @6
                local.get 8
                i32.const 2
                i32.sub
                i32.const 3
                i32.lt_u
                if  ;; label = @7
                  i32.const 1
                  local.set 1
                  local.get 17
                  local.set 18
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 12
                i32.add
                local.set 12
                local.get 5
                i32.const 8
                i32.add
                local.set 14
                local.get 5
                i32.const 4
                i32.add
                local.set 15
                local.get 1
                i32.const -4
                i32.and
                local.set 16
                i32.const 0
                local.set 4
                i32.const 1
                local.set 1
                local.get 17
                local.set 18
                loop  ;; label = @7
                  local.get 12
                  local.get 1
                  i32.const 2
                  i32.shl
                  local.tee 10
                  i32.add
                  f32.load
                  local.tee 19
                  local.get 10
                  local.get 14
                  i32.add
                  f32.load
                  local.tee 20
                  local.get 10
                  local.get 15
                  i32.add
                  f32.load
                  local.tee 21
                  local.get 5
                  local.get 10
                  i32.add
                  f32.load
                  local.tee 22
                  local.get 17
                  local.get 17
                  local.get 22
                  f32.lt
                  select
                  local.tee 17
                  local.get 17
                  local.get 21
                  f32.lt
                  select
                  local.tee 17
                  local.get 17
                  local.get 20
                  f32.lt
                  select
                  local.tee 17
                  local.get 17
                  local.get 19
                  f32.lt
                  select
                  local.set 17
                  local.get 19
                  local.get 20
                  local.get 21
                  local.get 22
                  local.get 18
                  local.get 18
                  local.get 22
                  f32.gt
                  select
                  local.tee 18
                  local.get 18
                  local.get 21
                  f32.gt
                  select
                  local.tee 18
                  local.get 18
                  local.get 20
                  f32.gt
                  select
                  local.tee 18
                  local.get 18
                  local.get 19
                  f32.gt
                  select
                  local.set 18
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 4
                  i32.const 4
                  i32.add
                  local.tee 4
                  local.get 16
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              if  ;; label = @6
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  f32.load
                  local.tee 19
                  local.get 17
                  local.get 17
                  local.get 19
                  f32.lt
                  select
                  local.set 17
                  local.get 19
                  local.get 18
                  local.get 18
                  local.get 19
                  f32.gt
                  select
                  local.set 18
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 1
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              local.get 18
              f32.store offset=112
              local.get 6
              local.get 17
              local.get 18
              f32.sub
              local.tee 17
              f32.store offset=116
              local.get 17
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              if  ;; label = @6
                local.get 6
                i32.const 1065353216
                i32.store offset=116
              end
              local.get 3
              i32.const -64
              i32.sub
              local.tee 4
              i32.const 0
              i32.store offset=8
              local.get 4
              i64.const 0
              i64.store align=4
              local.get 4
              i64.const 0
              i64.store offset=16 align=4
              local.get 4
              i32.const 0
              i32.store offset=12
              local.get 4
              i64.const 0
              i64.store offset=24 align=4
              local.get 3
              i32.const 1
              i32.store offset=60
              local.get 3
              i32.const 256
              i32.const 64
              local.get 8
              i32.const 64
              i32.gt_u
              select
              local.tee 10
              i32.store offset=56
              local.get 3
              local.get 3
              i64.load offset=56 align=4
              i64.store
              local.get 3
              i32.const 20
              i32.add
              local.tee 9
              local.tee 1
              local.get 3
              i64.load align=4
              i64.store offset=12 align=4
              local.get 1
              i32.const 0
              i32.store
              local.get 1
              i64.const 8589934593
              i64.store offset=4 align=4
              i32.const 0
              local.set 1
              local.get 9
              i32.load offset=4
              local.tee 12
              i32.const 30
              i32.ge_u
              if  ;; label = @6
                unreachable
              end
              local.get 4
              local.get 9
              local.get 3
              i64.load32_s offset=32
              local.get 12
              i32.const 2
              i32.shl
              i32.const 129996
              i32.add
              i64.load32_s
              i64.mul
              local.tee 23
              i32.wrap_i64
              i32.const 0
              local.get 23
              i64.const 2147483648
              i64.lt_u
              select
              call $via_image_encode_to_bytes_623
              local.set 12
              local.get 9
              call $fn_211
              drop
              block  ;; label = @6
                local.get 12
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 4
                    i32.load offset=4
                    local.get 1
                    i32.add
                    local.get 5
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    f32.load
                    local.get 18
                    f32.sub
                    f32.const 0x1.fep+7 (;=255;)
                    f32.mul
                    local.get 6
                    f32.load offset=116
                    f32.div
                    f64.promote_f32
                    f64.const 0x1p-1 (;=0.5;)
                    f64.add
                    f64.floor
                    f32.demote_f64
                    local.tee 17
                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                    local.get 17
                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                    f32.lt
                    select
                    local.tee 17
                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                    local.get 17
                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                    f32.gt
                    select
                    i32.trunc_sat_f32_s
                    i32.store8
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  block  ;; label = @8
                    local.get 8
                    local.get 10
                    i32.ge_u
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 5
                    i32.const 0
                    local.get 8
                    local.tee 1
                    i32.sub
                    i32.const 3
                    i32.and
                    local.tee 9
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 4
                        i32.load offset=4
                        local.get 1
                        i32.add
                        i32.const 0
                        i32.store8
                        local.get 1
                        i32.const 1
                        i32.add
                        local.set 1
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 8
                    local.get 10
                    i32.sub
                    i32.const -4
                    i32.gt_u
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 4
                      i32.load offset=4
                      local.get 1
                      i32.add
                      i32.const 0
                      i32.store8
                      local.get 4
                      i32.load offset=4
                      local.get 1
                      i32.add
                      i32.const 0
                      i32.store8 offset=1
                      local.get 4
                      i32.load offset=4
                      local.get 1
                      i32.add
                      i32.const 0
                      i32.store8 offset=2
                      local.get 4
                      i32.load offset=4
                      local.get 1
                      i32.add
                      i32.const 0
                      i32.store8 offset=3
                      local.get 1
                      i32.const 4
                      i32.add
                      local.tee 1
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  i32.load
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    i32.const 2
                    i32.store8 offset=85
                  end
                  local.get 3
                  i32.const 20
                  i32.add
                  local.get 4
                  call $fn_1491
                  drop
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 0
                i32.store offset=28
                local.get 3
                i64.const 0
                i64.store offset=20 align=4
                local.get 3
                i64.const 0
                i64.store offset=36 align=4
                local.get 3
                i32.const 0
                i32.store offset=32
                local.get 3
                i64.const 0
                i64.store offset=44 align=4
              end
              local.get 4
              call $fn_246
            end
            local.get 3
            i32.const 20
            i32.add
            local.tee 1
            call $fn_2015
            local.get 1
            call $fn_246
            local.get 7
            i32.load
            local.set 1
            local.get 7
            local.get 6
            i32.store
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 13
            i32.load8_u offset=16
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i32.load
            local.set 1
            local.get 7
            i32.const 0
            i32.store
            local.get 3
            local.get 1
            i32.store offset=12
            local.get 3
            i32.const -64
            i32.sub
            local.get 13
            i32.const 3
            local.get 3
            i32.const 12
            i32.add
            call $fn_784
            local.get 3
            i32.load offset=64
            local.set 5
            local.get 3
            i32.const 0
            i32.store offset=64
            local.get 7
            i32.load
            local.set 1
            local.get 7
            local.get 5
            i32.store
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 3
              i32.load offset=64
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 3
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
          local.get 3
          i32.const 96
          i32.add
          global.set 0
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
        i32.load offset=124
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=52
        local.tee 0
        local.get 2
        i32.const 56
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 0
          call $free_if_nonzero_208
        end
        local.get 2
        i32.const 0
        i32.store offset=124
      end
      local.get 2
      i32.load offset=168
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=164
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=172
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=164
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 176
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9250
  ;; Public source: (anonymous namespace)::SkMagnifierImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMagnifierImageFilter.cpp | match: exact
  ;; Initial table slot: 3498
  (func $fn_9250 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store offset=32
    local.get 4
    local.get 3
    v128.load align=4
    v128.store offset=16 align=8
    local.get 4
    i32.const 52
    i32.add
    local.tee 3
    local.get 1
    i32.const 0
    local.get 2
    local.get 4
    i32.const 16
    i32.add
    call $fn_665
    local.get 2
    f32.load offset=64
    local.set 5
    local.get 2
    f32.load offset=80
    local.set 6
    local.get 2
    f32.load offset=112
    local.set 7
    local.get 2
    f32.load offset=68
    local.set 8
    local.get 2
    f32.load offset=84
    local.set 9
    local.get 2
    f32.load offset=116
    local.set 10
    local.get 2
    f32.load offset=76
    local.set 11
    local.get 2
    f32.load offset=92
    local.set 12
    local.get 2
    f32.load offset=124
    local.set 13
    local.get 4
    i32.const 128
    i32.store offset=108
    local.get 4
    local.get 13
    f32.store offset=104
    local.get 4
    local.get 12
    f32.store offset=100
    local.get 4
    local.get 11
    f32.store offset=96
    local.get 4
    local.get 10
    f32.store offset=92
    local.get 4
    local.get 9
    f32.store offset=88
    local.get 4
    local.get 8
    f32.store offset=84
    local.get 4
    local.get 7
    f32.store offset=80
    local.get 4
    local.get 6
    f32.store offset=76
    local.get 4
    local.get 5
    f32.store offset=72
    local.get 4
    i32.const 36
    i32.add
    local.get 1
    i32.const 40
    i32.add
    local.get 4
    i32.const 72
    i32.add
    local.tee 1
    call $fn_1114
    local.get 4
    local.get 4
    v128.load offset=36 align=4
    v128.store align=8
    local.get 1
    local.get 4
    call $fn_913
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=68
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          local.get 3
          call $fn_248
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 4
        v128.load offset=72 align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
    end
    local.get 0
    i32.const 1
    i32.store8 offset=16
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 9251
  ;; Public source: (anonymous namespace)::SkMagnifierImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkMagnifierImageFilter.cpp | match: exact
  ;; Initial table slot: 3497
  (func $fn_9251 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    f32.load offset=64
    local.set 6
    local.get 2
    f32.load offset=80
    local.set 7
    local.get 2
    f32.load offset=112
    local.set 8
    local.get 2
    f32.load offset=68
    local.set 9
    local.get 2
    f32.load offset=84
    local.set 10
    local.get 2
    f32.load offset=116
    local.set 11
    local.get 2
    f32.load offset=76
    local.set 12
    local.get 2
    f32.load offset=92
    local.set 13
    local.get 2
    f32.load offset=124
    local.set 14
    local.get 3
    i32.const 128
    i32.store offset=92
    local.get 3
    local.get 14
    f32.store offset=88
    local.get 3
    local.get 13
    f32.store offset=84
    local.get 3
    local.get 12
    f32.store offset=80
    local.get 3
    local.get 11
    f32.store offset=76
    local.get 3
    local.get 10
    f32.store offset=72
    local.get 3
    local.get 9
    f32.store offset=68
    local.get 3
    local.get 8
    f32.store offset=64
    local.get 3
    local.get 7
    f32.store offset=60
    local.get 3
    local.get 6
    f32.store offset=56
    local.get 3
    i32.const 40
    i32.add
    local.get 1
    i32.const 40
    i32.add
    local.get 3
    i32.const 56
    i32.add
    local.tee 5
    call $fn_1114
    local.get 3
    local.get 3
    v128.load offset=40 align=4
    v128.store offset=24 align=8
    local.get 5
    local.get 3
    i32.const 24
    i32.add
    call $fn_913
    local.get 3
    local.get 4
    i32.load offset=16
    i32.store offset=16
    local.get 3
    local.get 4
    v128.load align=4
    v128.store align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 2
    local.get 5
    local.get 3
    call $fn_666
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9252
  ;; Public source: (anonymous namespace)::SkMagnifierImageFilter::onFilterImage(skif::Context const&) const | src/effects/imagefilters/SkMagnifierImageFilter.cpp | match: likely
  ;; Initial table slot: 3496
  (func $fn_9252 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 i64 i64 i64)
    global.get 0
    i32.const 992
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    f32.load offset=68
    local.set 8
    local.get 2
    f32.load offset=84
    local.set 9
    local.get 2
    f32.load offset=116
    local.set 11
    local.get 2
    f32.load offset=72
    local.set 12
    local.get 2
    f32.load offset=88
    local.set 10
    local.get 2
    f32.load offset=120
    local.set 13
    local.get 2
    f32.load offset=80
    local.set 14
    local.get 2
    f32.load offset=96
    local.set 15
    local.get 2
    f32.load offset=128
    local.set 16
    local.get 3
    i32.const 128
    i32.store offset=484
    local.get 3
    local.get 16
    f32.store offset=480
    local.get 3
    local.get 15
    f32.store offset=476
    local.get 3
    local.get 14
    f32.store offset=472
    local.get 3
    local.get 13
    f32.store offset=468
    local.get 3
    local.get 10
    f32.store offset=464
    local.get 3
    local.get 12
    f32.store offset=460
    local.get 3
    local.get 11
    f32.store offset=456
    local.get 3
    local.get 9
    f32.store offset=452
    local.get 3
    local.get 8
    f32.store offset=448
    local.get 3
    i32.const 896
    i32.add
    local.tee 5
    local.get 1
    i32.const 40
    i32.add
    local.get 3
    i32.const 448
    i32.add
    local.tee 4
    call $fn_1114
    local.get 5
    i32.const 8
    i32.or
    v128.load64_zero
    local.set 18
    local.get 3
    v128.load64_zero offset=896
    local.set 19
    local.get 3
    local.get 3
    v128.load offset=896
    v128.store offset=880 align=8
    local.get 3
    local.get 2
    v128.load offset=196 align=4
    f32x4.convert_i32x4_s
    v128.store offset=448
    block  ;; label = @1
      local.get 3
      i32.const 880
      i32.add
      local.get 4
      call $fn_329
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 3
        i32.store offset=32
        local.get 0
        i32.const 362388
        i64.load align=4
        i64.store offset=8 align=4
        local.get 0
        i32.const 362396
        v128.load align=4
        v128.store offset=16 align=4
        local.get 3
        i64.const 69784829952
        i64.store offset=480
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=464
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=448
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.const 0x0p+0 (;=0;)
        call $fn_292
        local.get 0
        local.get 3
        i64.load offset=480
        i64.store offset=68 align=4
        local.get 0
        local.get 3
        v128.load offset=464
        v128.store offset=52 align=4
        local.get 0
        local.get 3
        v128.load offset=448
        v128.store offset=36 align=4
        local.get 0
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.set 4
        local.get 3
        local.get 0
        i32.load
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
          i32.load offset=16
          local.get 1
          i32.load offset=8
          i32.sub
          local.set 4
          local.get 1
          i32.load offset=20
          local.get 1
          i32.load offset=12
          i32.sub
        else
          i32.const 0
        end
        i32.store offset=460
        local.get 3
        local.get 4
        i32.store offset=456
        local.get 3
        i64.const 0
        i64.store offset=448 align=4
        local.get 0
        i32.const 80
        i32.add
        local.get 0
        i32.const 36
        i32.add
        local.get 3
        i32.const 448
        i32.add
        call $fn_583
        br 1 (;@1;)
      end
      local.get 19
      f64x2.promote_low_f32x4
      local.get 18
      f64x2.promote_low_f32x4
      f64x2.add
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.mul
      local.tee 18
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 18
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      local.set 21
      local.get 3
      local.get 3
      v128.load offset=896
      v128.store offset=864
      local.get 2
      i64.load offset=300 align=4
      local.set 22
      local.get 2
      i64.load offset=292 align=4
      local.set 23
      local.get 3
      i32.const 1
      i32.store8 offset=856
      local.get 3
      local.get 22
      i64.store offset=848
      local.get 3
      local.get 22
      i64.store offset=128
      local.get 3
      local.get 3
      i32.load offset=856
      i32.store offset=136
      local.get 3
      local.get 23
      i64.store offset=840
      local.get 3
      local.get 23
      i64.store offset=120
      local.get 3
      i32.const 448
      i32.add
      local.get 1
      i32.const 0
      local.get 2
      i32.const 4
      i32.add
      local.tee 6
      local.get 3
      i32.const 120
      i32.add
      call $fn_665
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=464
        i32.eqz
        if  ;; label = @3
          local.get 3
          v128.load offset=864
          local.set 18
          local.get 3
          v128.load64_zero offset=872
          local.set 19
          br 1 (;@2;)
        end
        local.get 3
        local.get 3
        v128.load64_zero offset=448
        f32x4.convert_i32x4_s
        local.tee 18
        local.get 3
        v128.load64_zero offset=456
        f32x4.convert_i32x4_s
        local.tee 19
        i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
        v128.store offset=864
      end
      local.get 3
      local.get 3
      v128.load offset=896
      local.tee 20
      f32.const 0x1p+0 (;=1;)
      local.get 20
      f32x4.extract_lane 3
      local.get 20
      f32x4.extract_lane 1
      f32.sub
      local.tee 8
      local.get 20
      f32x4.extract_lane 2
      local.get 20
      f32x4.extract_lane 0
      f32.sub
      local.tee 9
      local.get 8
      local.get 9
      f32.gt
      select
      local.tee 8
      f32.const 0x1p+0 (;=1;)
      local.get 8
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee 8
      local.get 8
      f32.add
      local.tee 8
      local.get 1
      f32.load offset=56
      local.tee 9
      local.get 8
      local.get 9
      f32.lt
      select
      f32.div
      local.tee 8
      f32x4.splat
      f32x4.mul
      local.get 18
      local.get 21
      local.get 19
      f32x4.pmin
      f32x4.pmax
      local.get 20
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      f32.const 0x1p+0 (;=1;)
      local.get 8
      f32.sub
      f32x4.splat
      f32x4.mul
      f32x4.add
      v128.store offset=816
      local.get 3
      local.get 3
      v128.load offset=896
      v128.store offset=264 align=8
      local.get 3
      local.get 3
      v128.load offset=816
      v128.store offset=160 align=8
      local.get 3
      i32.const 448
      i32.add
      local.tee 4
      local.get 3
      i32.const 264
      i32.add
      local.get 3
      i32.const 160
      i32.add
      call $via_image_filter_make_image_495
      local.get 3
      local.get 4
      i32.const 908636
      local.get 3
      i32.load8_u offset=488
      select
      local.tee 4
      v128.load offset=8 align=4
      v128.store offset=784 align=8
      local.get 3
      local.get 4
      v128.load offset=24 align=4
      v128.store offset=800 align=8
      local.get 3
      local.get 4
      i64.load align=4
      i64.store offset=776
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          f32.load offset=880
          local.tee 8
          local.get 3
          f32.load offset=888
          local.tee 9
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=884
          local.tee 11
          local.get 3
          f32.load offset=892
          local.tee 12
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          local.get 19
          f32x4.extract_lane 0
          local.tee 10
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          local.get 18
          f32x4.extract_lane 0
          local.tee 9
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 18
          f32x4.extract_lane 1
          local.tee 10
          local.get 19
          f32x4.extract_lane 1
          local.tee 13
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 9
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          local.get 11
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          local.get 13
          f32.le
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 776
        i32.add
        local.set 5
        global.get 0
        i32.const 32
        i32.sub
        local.tee 4
        global.set 0
        local.get 4
        local.get 3
        v128.load offset=880 align=4
        v128.store align=8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        block  ;; label = @3
          local.get 4
          f32.load
          local.get 4
          f32.load offset=8
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          f32.load offset=4
          local.get 4
          f32.load offset=12
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.const 16
          i32.add
          local.get 4
          call $fn_259
          drop
        end
        local.get 3
        local.get 4
        v128.load offset=16 align=8
        v128.store offset=816 align=4
        local.get 4
        i32.const 32
        i32.add
        global.set 0
        local.get 3
        f32.load offset=824
        local.tee 8
        local.get 3
        f32.load offset=816
        local.tee 16
        f32.sub
        local.tee 9
        local.get 19
        f32x4.extract_lane 0
        local.tee 11
        local.get 18
        f32x4.extract_lane 0
        local.tee 12
        f32.sub
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=828
        local.tee 10
        local.get 3
        f32.load offset=820
        local.tee 17
        f32.sub
        local.tee 13
        local.get 19
        f32x4.extract_lane 1
        local.tee 14
        local.get 18
        f32x4.extract_lane 1
        local.tee 15
        f32.sub
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 15
        local.get 14
        local.get 10
        local.get 10
        local.get 14
        f32.gt
        select
        local.get 13
        f32.sub
        local.get 15
        local.get 17
        f32.gt
        select
        local.tee 10
        f32.store offset=820
        local.get 3
        local.get 13
        local.get 10
        f32.add
        f32.store offset=828
        local.get 3
        local.get 12
        local.get 11
        local.get 8
        local.get 8
        local.get 11
        f32.gt
        select
        local.get 9
        f32.sub
        local.get 12
        local.get 16
        f32.gt
        select
        local.tee 8
        f32.store offset=816
        local.get 3
        local.get 9
        local.get 8
        f32.add
        f32.store offset=824
        local.get 3
        local.get 3
        v128.load offset=880 align=8
        v128.store offset=160 align=8
        local.get 3
        local.get 3
        v128.load offset=816
        v128.store offset=920 align=8
        local.get 3
        i32.const 448
        i32.add
        local.tee 4
        local.get 3
        i32.const 160
        i32.add
        local.get 3
        i32.const 920
        i32.add
        call $via_image_filter_make_image_495
        local.get 3
        local.get 4
        i32.const 908636
        local.get 3
        i32.load8_u offset=488
        select
        local.tee 4
        i64.load offset=32 align=4
        local.tee 23
        i64.store offset=296
        local.get 4
        i64.load align=4
        local.set 22
        local.get 4
        i64.load offset=8 align=4
        local.set 24
        local.get 4
        v128.load offset=16 align=4
        local.set 18
        local.get 3
        local.get 23
        i64.store offset=808
        local.get 3
        local.get 18
        v128.store offset=792 align=8
        local.get 3
        local.get 24
        i64.store offset=784
        local.get 3
        local.get 22
        i64.store offset=264
        local.get 3
        local.get 22
        i64.store offset=776
      end
      local.get 3
      local.get 1
      i32.load offset=60
      local.tee 4
      i32.store offset=268
      local.get 3
      local.get 4
      i32.store offset=264
      local.get 2
      f32.load offset=68
      local.set 8
      local.get 2
      f32.load offset=84
      local.set 9
      local.get 2
      f32.load offset=116
      local.set 11
      local.get 2
      f32.load offset=72
      local.set 12
      local.get 2
      f32.load offset=88
      local.set 10
      local.get 2
      f32.load offset=120
      local.set 13
      local.get 2
      f32.load offset=80
      local.set 14
      local.get 2
      f32.load offset=96
      local.set 15
      local.get 2
      f32.load offset=128
      local.set 16
      local.get 3
      i32.const 128
      i32.store offset=484
      local.get 3
      local.get 16
      f32.store offset=480
      local.get 3
      local.get 15
      f32.store offset=476
      local.get 3
      local.get 14
      f32.store offset=472
      local.get 3
      local.get 13
      f32.store offset=468
      local.get 3
      local.get 10
      f32.store offset=464
      local.get 3
      local.get 12
      f32.store offset=460
      local.get 3
      local.get 11
      f32.store offset=456
      local.get 3
      local.get 9
      f32.store offset=452
      local.get 3
      local.get 8
      f32.store offset=448
      local.get 3
      i32.const 768
      i32.add
      local.get 3
      i32.const 264
      i32.add
      local.get 3
      i32.const 448
      i32.add
      call $fn_667
      block  ;; label = @2
        local.get 3
        f32.load offset=768
        f32.const 0x0p+0 (;=0;)
        f32.le
        i32.eqz
        if  ;; label = @3
          local.get 3
          f32.load offset=772
          f32.const 0x0p+0 (;=0;)
          f32.le
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 4
        local.get 3
        i32.const 0
        i32.store offset=184
        local.get 3
        i64.const 1065353216
        i64.store offset=176
        local.get 3
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=160
        local.get 3
        i32.const 448
        i32.add
        local.tee 5
        local.get 3
        i32.const 776
        i32.add
        call $fn_303
        local.get 3
        i32.load8_u offset=488
        i32.eqz
        if  ;; label = @3
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 3
          i32.store offset=32
          local.get 0
          i32.const 362388
          i64.load align=4
          i64.store offset=8 align=4
          local.get 0
          i32.const 362396
          v128.load align=4
          v128.store offset=16 align=4
          local.get 3
          i64.const 69784829952
          i64.store offset=480
          local.get 3
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=464
          local.get 3
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=448
          local.get 5
          f32.const 0x0p+0 (;=0;)
          f32.const 0x0p+0 (;=0;)
          call $fn_292
          local.get 0
          local.get 3
          i64.load offset=480
          i64.store offset=68 align=4
          local.get 0
          local.get 3
          v128.load offset=464
          v128.store offset=52 align=4
          local.get 0
          local.get 3
          v128.load offset=448
          v128.store offset=36 align=4
          local.get 0
          i32.const 0
          i32.store offset=76
          i32.const 0
          local.set 1
          local.get 0
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.load offset=20
            local.get 2
            i32.load offset=12
            i32.sub
            local.set 4
            local.get 2
            i32.load offset=16
            local.get 2
            i32.load offset=8
            i32.sub
            local.set 1
          end
          local.get 3
          local.get 4
          i32.store offset=460
          local.get 3
          local.get 1
          i32.store offset=456
          local.get 3
          i64.const 0
          i64.store offset=448 align=4
          local.get 0
          i32.const 80
          i32.add
          local.get 0
          i32.const 36
          i32.add
          local.get 3
          i32.const 448
          i32.add
          call $fn_583
          br 2 (;@1;)
        end
        local.get 3
        local.get 3
        i64.load offset=480 align=4
        i64.store offset=192
        local.get 3
        local.get 3
        v128.load offset=464 align=4
        v128.store offset=176
        local.get 3
        local.get 3
        v128.load offset=448 align=4
        v128.store offset=160
        local.get 3
        local.get 3
        v128.load offset=816
        v128.store offset=104 align=8
        local.get 3
        i32.const 920
        i32.add
        local.get 3
        i32.const 104
        i32.add
        call $fn_913
        local.get 2
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=448
        local.get 3
        i32.const 452
        i32.add
        local.get 6
        i32.const 192
        memory.copy
        local.get 2
        i32.load offset=212
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=660
        local.get 3
        i32.const 664
        i32.add
        local.get 2
        i32.const 216
        i32.add
        i32.const 72
        memory.copy
        local.get 2
        i32.load offset=288
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=736
        local.get 3
        local.get 2
        v128.load offset=292 align=4
        v128.store offset=740 align=4
        local.get 2
        i32.load offset=308
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=756
        local.get 3
        local.get 2
        i32.load offset=312
        i32.store offset=760
        local.get 3
        local.get 3
        v128.load offset=920 align=4
        v128.store offset=644 align=4
        local.get 3
        i32.const 264
        i32.add
        local.get 1
        i32.const 0
        local.get 3
        i32.const 448
        i32.add
        call $fn_716
        block  ;; label = @3
          local.get 3
          i32.load offset=756
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          call $free
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=736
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
        block  ;; label = @3
          local.get 3
          i32.load offset=660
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
        block  ;; label = @3
          local.get 3
          i32.load offset=448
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
        i32.const 448
        i32.add
        local.tee 4
        local.get 3
        i32.const 264
        i32.add
        local.get 2
        local.get 3
        i32.const 160
        i32.add
        local.get 1
        i32.const -64
        i32.sub
        call $fn_1740
        local.get 3
        local.get 3
        v128.load offset=896
        v128.store offset=88 align=8
        local.get 3
        i32.const 920
        i32.add
        local.tee 1
        local.get 3
        i32.const 88
        i32.add
        call $fn_913
        local.get 0
        local.get 4
        local.get 2
        local.get 1
        i32.const 3
        call $fn_2030
        block  ;; label = @3
          local.get 3
          i32.load offset=524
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
        block  ;; label = @3
          local.get 3
          i32.load offset=448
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
        block  ;; label = @3
          local.get 3
          i32.load offset=340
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
        local.get 3
        i32.load offset=264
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
      local.get 3
      i32.const 264
      i32.add
      local.get 2
      call $fn_1214
      local.set 5
      local.get 3
      local.get 3
      v128.load offset=864
      v128.store offset=72 align=8
      local.get 3
      i32.const 920
      i32.add
      local.get 3
      i32.const 72
      i32.add
      call $fn_913
      local.get 2
      i32.load
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 4
      i32.store offset=448
      local.get 3
      i32.const 452
      i32.add
      local.get 6
      i32.const 192
      memory.copy
      local.get 2
      i32.load offset=212
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 4
      i32.store offset=660
      local.get 3
      i32.const 664
      i32.add
      local.get 2
      i32.const 216
      i32.add
      i32.const 72
      memory.copy
      local.get 2
      i32.load offset=288
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 4
      i32.store offset=736
      local.get 3
      local.get 2
      v128.load offset=292 align=4
      v128.store offset=740 align=4
      local.get 2
      i32.load offset=308
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 3
      local.get 4
      i32.store offset=756
      local.get 3
      local.get 2
      i32.load offset=312
      i32.store offset=760
      local.get 3
      local.get 3
      v128.load offset=920 align=4
      v128.store offset=644 align=4
      local.get 3
      i32.const 160
      i32.add
      local.get 1
      i32.const 0
      local.get 3
      i32.const 448
      i32.add
      call $fn_716
      block  ;; label = @2
        local.get 3
        i32.load offset=756
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=736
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
      block  ;; label = @2
        local.get 3
        i32.load offset=660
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
      block  ;; label = @2
        local.get 3
        i32.load offset=448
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
      local.get 3
      i32.load offset=160
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 2
      i32.store offset=448
      local.get 3
      i32.const 452
      i32.add
      local.get 3
      i32.const 164
      i32.add
      i32.const 72
      memory.copy
      local.get 3
      i32.load offset=236
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 2
      i32.store offset=524
      local.get 3
      local.get 3
      v128.load offset=240 align=4
      v128.store offset=528 align=4
      local.get 3
      i32.const 2
      i32.store offset=564
      local.get 3
      i32.const 0
      i32.store8 offset=560
      local.get 3
      i32.const 0
      i32.store8 offset=544
      local.get 3
      local.get 1
      i32.const -64
      i32.sub
      local.tee 1
      v128.load offset=8 align=4
      v128.store offset=576 align=4
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=568 align=4
      local.get 5
      i32.const 148
      i32.add
      local.get 3
      i32.const 448
      i32.add
      call $fn_1032
      block  ;; label = @2
        local.get 3
        i32.load offset=524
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
        local.get 3
        i32.load offset=448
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
      local.get 3
      v128.load offset=896
      v128.store offset=56 align=8
      local.get 3
      i32.const 144
      i32.add
      local.get 3
      i32.const 56
      i32.add
      call $fn_913
      local.get 3
      i32.const 1
      i32.store8 offset=936
      local.get 3
      local.get 3
      i64.load offset=152 align=4
      local.tee 22
      i64.store offset=928
      local.get 3
      local.get 22
      i64.store offset=40
      local.get 3
      local.get 3
      i32.load offset=936
      i32.store offset=48
      local.get 3
      local.get 3
      i64.load offset=144 align=4
      local.tee 22
      i64.store offset=920
      local.get 3
      local.get 22
      i64.store offset=32
      local.get 3
      i32.const 952
      i32.add
      local.get 5
      local.get 3
      i32.const 32
      i32.add
      call $fn_1504
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=960
          local.get 3
          i32.load offset=952
          i32.gt_s
          if  ;; label = @4
            local.get 3
            i32.load offset=964
            local.get 3
            i32.load offset=956
            i32.gt_s
            br_if 1 (;@3;)
          end
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 3
          i32.store offset=32
          local.get 0
          i32.const 362388
          i64.load align=4
          i64.store offset=8 align=4
          local.get 0
          i32.const 362396
          v128.load align=4
          v128.store offset=16 align=4
          local.get 3
          i64.const 69784829952
          i64.store offset=480
          local.get 3
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=464
          local.get 3
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=448
          local.get 3
          i32.const 448
          i32.add
          local.tee 1
          f32.const 0x0p+0 (;=0;)
          f32.const 0x0p+0 (;=0;)
          call $fn_292
          local.get 0
          local.get 3
          i64.load offset=480
          i64.store offset=68 align=4
          local.get 0
          local.get 3
          v128.load offset=464
          v128.store offset=52 align=4
          local.get 0
          local.get 3
          v128.load offset=448
          v128.store offset=36 align=4
          local.get 0
          i32.const 0
          i32.store offset=76
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=448 align=8
          local.get 0
          i32.const 80
          i32.add
          local.get 0
          i32.const 36
          i32.add
          local.get 1
          call $fn_583
          br 1 (;@2;)
        end
        local.get 3
        i32.const 944
        i32.add
        local.get 5
        local.get 3
        i32.const 952
        i32.add
        i32.const 0
        call $fn_1505
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=948
              if  ;; label = @6
                local.get 3
                i32.load offset=944
                i32.load
                local.tee 2
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
                i32.const 518
                call $fn_755
                local.tee 1
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 3
                local.get 1
                i32.store offset=448
                local.get 3
                i32.const 452
                i32.add
                local.get 1
                call $fn_361
                call $fn_964
                local.get 3
                i32.load offset=448
                local.tee 6
                i32.load offset=52
                local.set 1
                local.get 6
                i32.load offset=48
                local.set 4
                local.get 3
                i32.const 0
                i32.store offset=464
                local.get 3
                i64.const 0
                i64.store offset=456 align=4
                local.get 1
                local.get 4
                i32.ne
                if  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.sub
                  local.tee 1
                  i32.const 4
                  i32.shr_s
                  local.tee 7
                  i32.const 1073741824
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 1
                  i32.const 2
                  i32.shr_s
                  local.tee 1
                  call $allocate_or_abort_207
                  local.tee 4
                  i32.store offset=456
                  local.get 3
                  local.get 4
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.store offset=464
                  local.get 1
                  if  ;; label = @8
                    local.get 4
                    i32.const 0
                    local.get 1
                    memory.fill
                  end
                  local.get 3
                  local.get 1
                  local.get 4
                  i32.add
                  i32.store offset=460
                end
                local.get 3
                i32.const 3
                i32.store offset=972
                local.get 3
                i32.const 68543
                i32.store offset=968
                local.get 3
                local.get 3
                i64.load offset=968 align=4
                i64.store offset=24
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.const 24
                    i32.add
                    call $fn_719
                    local.tee 1
                    if  ;; label = @9
                      local.get 3
                      i32.load offset=456
                      local.get 1
                      i32.load offset=12
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 4
                      i32.load
                      local.set 1
                      local.get 4
                      local.get 2
                      i32.store
                      local.get 1
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.eq
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 2
                    local.tee 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 3
                local.get 3
                v128.load offset=896
                v128.store offset=968 align=8
                local.get 3
                i32.const 10
                i32.store offset=988
                local.get 3
                i32.const 37061
                i32.store offset=984
                local.get 3
                local.get 3
                i64.load offset=984 align=4
                i64.store offset=16
                block  ;; label = @7
                  local.get 3
                  i32.load offset=448
                  local.get 3
                  i32.const 16
                  i32.add
                  call $fn_529
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=12
                  local.tee 2
                  i32.const 11
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  local.get 1
                  i32.load offset=16
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.const 361280
                  i32.add
                  i32.load
                  i32.mul
                  i32.const 16
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 448
                  i32.add
                  call $fn_528
                  local.get 1
                  i32.load offset=8
                  i32.add
                  local.get 3
                  v128.load offset=968 align=8
                  v128.store align=1
                end
                local.get 3
                f32.load offset=784
                local.set 8
                local.get 3
                f32.load offset=796
                local.set 9
                local.get 3
                f32.load offset=776
                local.set 11
                local.get 3
                f32.load offset=792
                local.set 12
                local.get 3
                i32.const 9
                i32.store offset=972
                local.get 3
                i32.const 49972
                i32.store offset=968
                local.get 3
                local.get 3
                i64.load offset=968 align=4
                i64.store offset=8
                block  ;; label = @7
                  local.get 3
                  i32.load offset=448
                  local.get 3
                  i32.const 8
                  i32.add
                  call $fn_529
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=12
                  local.tee 2
                  i32.const 11
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  local.get 1
                  i32.load offset=16
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.const 361280
                  i32.add
                  i32.load
                  i32.mul
                  i32.const 16
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 448
                  i32.add
                  call $fn_528
                  local.get 1
                  i32.load offset=8
                  i32.add
                  local.tee 1
                  local.get 12
                  f32.store offset=12 align=1
                  local.get 1
                  local.get 11
                  f32.store offset=8 align=1
                  local.get 1
                  local.get 9
                  f32.store offset=4 align=1
                  local.get 1
                  local.get 8
                  f32.store align=1
                end
                local.get 3
                f32.load offset=768
                local.set 8
                local.get 3
                f32.load offset=772
                local.set 9
                local.get 3
                i32.const 8
                i32.store offset=972
                local.get 3
                i32.const 30885
                i32.store offset=968
                local.get 3
                local.get 3
                i64.load offset=968 align=4
                i64.store
                block  ;; label = @7
                  local.get 3
                  i32.load offset=448
                  local.get 3
                  call $fn_529
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=12
                  local.tee 2
                  i32.const 11
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  local.get 1
                  i32.load offset=16
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.const 361280
                  i32.add
                  i32.load
                  i32.mul
                  i32.const 8
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 448
                  i32.add
                  call $fn_528
                  local.get 1
                  i32.load offset=8
                  i32.add
                  local.tee 1
                  f32.const 0x1p+0 (;=1;)
                  local.get 9
                  f32.div
                  f32.store offset=4 align=1
                  local.get 1
                  f32.const 0x1p+0 (;=1;)
                  local.get 8
                  f32.div
                  f32.store align=1
                end
                local.get 3
                i32.const 968
                i32.add
                local.get 3
                i32.const 448
                i32.add
                call $fn_965
                local.get 3
                i32.load offset=456
                local.tee 4
                if  ;; label = @7
                  local.get 4
                  local.tee 1
                  local.get 3
                  i32.load offset=460
                  local.tee 2
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 4
                        i32.sub
                        local.tee 2
                        i32.load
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
                      local.get 2
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i32.load offset=456
                    local.set 1
                  end
                  local.get 3
                  local.get 4
                  i32.store offset=460
                  local.get 3
                  i32.load offset=464
                  drop
                  local.get 1
                  call $free
                end
                block  ;; label = @7
                  local.get 3
                  i32.load offset=452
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
                  local.tee 2
                  if  ;; label = @8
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
                local.get 3
                i32.load offset=448
                local.tee 1
                i32.eqz
                br_if 3 (;@3;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 3 (;@3;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                br 3 (;@3;)
              end
              unreachable
            end
            call $fn_225
            unreachable
          end
          local.get 3
          i32.const 0
          i32.store offset=968
        end
        local.get 0
        local.get 5
        local.get 3
        i32.const 968
        i32.add
        local.get 3
        i32.const 952
        i32.add
        i32.const 0
        call $fn_1503
        local.get 3
        i32.load offset=968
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
      block  ;; label = @2
        local.get 3
        i32.load offset=236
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
      block  ;; label = @2
        local.get 3
        i32.load offset=160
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
      local.get 5
      call $fn_1213
    end
    local.get 3
    i32.const 992
    i32.add
    global.set 0)
  ;; Function 9253
  ;; Public source: (anonymous namespace)::SkMagnifierImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkMagnifierImageFilter.cpp | match: exact
  ;; Initial table slot: 3495
  (func $fn_9253 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=24
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 0
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        local.get 3
        i32.const 16
        i32.add
        local.get 1
        i32.load offset=8
        i32.load
        local.tee 4
        local.get 2
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      v128.load align=4
      v128.store offset=16 align=8
    end
    local.get 3
    local.get 1
    v128.load offset=40 align=4
    v128.store align=8
    block  ;; label = @1
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      call $fn_329
      if  ;; label = @2
        local.get 0
        local.get 3
        v128.load offset=16 align=8
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9254
  ;; Public source: (anonymous namespace)::SkMagnifierImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkMagnifierImageFilter.cpp | match: exact
  ;; Initial table slot: 3494
  (func $fn_9254 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    call $fn_859
    local.get 2
    local.get 0
    v128.load offset=40 align=4
    v128.store align=8
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=56
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=60
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.const -64
    i32.sub
    local.get 1
    i32.load
    i32.load offset=96
    call_indirect (type 2)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9255
  ;; Public source: (anonymous namespace)::SkMagnifierImageFilter::getTypeName() const | src/effects/imagefilters/SkMagnifierImageFilter.cpp | match: exact
  ;; Initial table slot: 3493
  (func $fn_9255 (type 1) (param i32) (result i32)
    i32.const 40415)
  ;; Function 9256
  ;; Initial table slot: 3492
  (func $fn_9256 (type 1) (param i32) (result i32)
    i32.const 3490)
  ;; Function 9257
  ;; Initial table slot: 3490
  (func $fn_9257 (type 2) (param i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.const 94
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store8 offset=88
        local.get 2
        i32.const 0
        i32.store8 offset=72
        local.get 2
        i64.const 17179869184
        i64.store offset=104 align=4
        local.get 2
        local.get 2
        i32.const 92
        i32.add
        i32.store offset=100
        block  ;; label = @3
          local.get 2
          i32.const 72
          i32.add
          local.get 1
          i32.const 1
          call $fn_644
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=56 align=8
          local.get 1
          local.get 2
          i32.const 56
          i32.add
          call $fn_518
          local.get 1
          call $fn_293
          local.set 6
          local.get 1
          call $fn_293
          local.set 7
          local.get 2
          i32.const 32
          i32.add
          local.get 1
          call $fn_1339
          local.get 2
          i32.load offset=104
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=100
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 1
          i32.store offset=24
          local.get 2
          i32.const 0
          i32.store8 offset=20
          local.get 2
          i32.const 0
          i32.store8 offset=4
          local.get 2
          i32.const 4
          i32.add
          local.set 3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 1
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                f32.load offset=56
                local.tee 5
                local.get 2
                f32.load offset=64
                local.tee 8
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                f32.load offset=60
                local.tee 9
                local.get 2
                f32.load offset=68
                local.tee 10
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                f32.const 0x0p+0 (;=0;)
                f32.lt
                br_if 0 (;@6;)
                local.get 6
                f32.const 0x0p+0 (;=0;)
                f32.le
                br_if 0 (;@6;)
                local.get 10
                local.get 8
                local.get 5
                local.get 5
                f32.sub
                local.get 9
                f32.mul
                f32.mul
                f32.mul
                local.tee 5
                local.get 5
                f32.ne
                br_if 0 (;@6;)
                local.get 6
                local.get 6
                f32.sub
                local.get 7
                f32.mul
                local.tee 5
                local.get 5
                f32.eq
                br_if 1 (;@5;)
              end
              local.get 2
              i32.const 0
              i32.store offset=28
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 3
              i32.load8_u offset=16
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=24
              local.set 4
              local.get 2
              i32.const 0
              i32.store offset=24
              local.get 1
              local.get 4
              i32.store offset=12
              local.get 1
              i32.const 8
              i32.add
              local.get 3
              i32.const 3
              local.get 1
              i32.const 12
              i32.add
              call $fn_784
              block  ;; label = @6
                local.get 1
                i32.load offset=12
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=8
              local.set 4
              local.get 1
              i32.const 0
              i32.store offset=8
              local.get 2
              i32.load offset=24
              local.set 3
              local.get 2
              local.get 4
              i32.store offset=24
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=8
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 6
            f32.const 0x1p+0 (;=1;)
            f32.gt
            if  ;; label = @5
              i32.const 88
              call $allocate_or_abort_207
              local.get 2
              i32.load offset=24
              local.set 4
              local.get 2
              i32.const 0
              i32.store offset=24
              local.get 1
              local.get 4
              i32.store offset=4
              local.get 1
              i32.const 0
              i32.store16 offset=2
              local.get 1
              i32.const 0
              i32.store16 offset=12 align=1
              local.get 1
              i32.const 4
              i32.add
              i32.const 1
              local.get 1
              i32.const 2
              i32.add
              call $fn_582
              local.tee 3
              i32.const 941704
              i32.store
              local.get 2
              v128.load offset=56 align=4
              local.set 11
              local.get 3
              local.get 7
              f32.store offset=60
              local.get 3
              local.get 6
              f32.store offset=56
              local.get 3
              local.get 11
              v128.store offset=40 align=4
              local.get 3
              local.get 2
              i64.load offset=32 align=4
              i64.store offset=64 align=4
              local.get 3
              local.get 2
              v128.load offset=40 align=4
              v128.store offset=72 align=4
              local.get 2
              local.get 3
              i32.store offset=28
              local.get 1
              i32.load offset=4
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=24
            local.set 3
            local.get 2
            i32.const 0
            i32.store offset=24
            local.get 2
            local.get 3
            i32.store offset=28
          end
          local.get 1
          i32.const 16
          i32.add
          global.set 0
          local.get 2
          i32.load offset=28
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=28
          local.get 0
          local.get 1
          i32.store
          local.get 2
          i32.load offset=24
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
        i32.load offset=104
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=100
          local.tee 1
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.set 3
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
            local.get 3
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.load8_u offset=108
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=100
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 112
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9258
  ;; Public source: (anonymous namespace)::SkImageImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkImageImageFilter.cpp | match: exact
  ;; Initial table slot: 3489
  (func $fn_9258 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    f32.load offset=64
    local.set 4
    local.get 2
    f32.load offset=80
    local.set 5
    local.get 2
    f32.load offset=112
    local.set 6
    local.get 2
    f32.load offset=68
    local.set 7
    local.get 2
    f32.load offset=84
    local.set 8
    local.get 2
    f32.load offset=116
    local.set 9
    local.get 2
    f32.load offset=76
    local.set 10
    local.get 2
    f32.load offset=92
    local.set 11
    local.get 2
    f32.load offset=124
    local.set 12
    local.get 3
    i32.const 128
    i32.store offset=76
    local.get 3
    local.get 12
    f32.store offset=72
    local.get 3
    local.get 11
    f32.store offset=68
    local.get 3
    local.get 10
    f32.store offset=64
    local.get 3
    local.get 9
    f32.store offset=60
    local.get 3
    local.get 8
    f32.store offset=56
    local.get 3
    local.get 7
    f32.store offset=52
    local.get 3
    local.get 6
    f32.store offset=48
    local.get 3
    local.get 5
    f32.store offset=44
    local.get 3
    local.get 4
    f32.store offset=40
    local.get 3
    i32.const 24
    i32.add
    local.get 1
    i32.const 60
    i32.add
    local.get 3
    i32.const 40
    i32.add
    call $fn_1114
    local.get 3
    local.get 3
    v128.load offset=24 align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 3
    i32.const 8
    i32.add
    call $fn_913
    local.get 0
    i32.const 1
    i32.store8 offset=16
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9259
  ;; Initial table slot: 3487
  (func $fn_9259 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=40
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=44
    local.get 3
    local.get 1
    v128.load offset=44 align=4
    v128.store offset=24 align=8
    local.get 3
    local.get 1
    v128.load offset=60 align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 2
    local.get 3
    i32.const 44
    i32.add
    local.get 3
    i32.const 24
    i32.add
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    i32.const 76
    i32.add
    call $fn_5191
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
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9260
  ;; Initial table slot: 3485
  (func $fn_9260 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    v128.load offset=60 align=4
    v128.store align=4)
  ;; Function 9261
  ;; Public source: (anonymous namespace)::SkImageImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkImageImageFilter.cpp | match: exact
  ;; Initial table slot: 3484
  (func $fn_9261 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 0
    i32.const 76
    i32.add
    local.get 1
    i32.load
    i32.load offset=96
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 44
    i32.add
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    local.get 2
    local.get 0
    v128.load offset=60 align=4
    v128.store align=8
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 1
    i32.load
    i32.load offset=108
    call_indirect (type 2)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9262
  ;; Public source: (anonymous namespace)::SkImageImageFilter::getTypeName() const | src/effects/imagefilters/SkImageImageFilter.cpp | match: exact
  ;; Initial table slot: 3483
  (func $fn_9262 (type 1) (param i32) (result i32)
    i32.const 40746)
  ;; Function 9263
  ;; Initial table slot: 3482
  (func $fn_9263 (type 1) (param i32) (result i32)
    i32.const 3479)
  ;; Function 9264
  ;; Public source: SkColorTypeIsAlwaysOpaque(SkColorType) | src/core/SkImageInfo.cpp | match: exact
  ;; Initial table slot: 4867
  (func $fn_9264 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    i32.const 862604837
    local.get 0
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 9265
  ;; Initial table slot: 3479
  (func $fn_9265 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=60
    local.get 2
    i32.const 0
    i32.store offset=56
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=64 align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.sub
      i32.const 82
      i32.le_u
      if  ;; label = @2
        block (result f32)  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 4
            i32.const 3
            i32.and
            i32.eqz
            local.get 1
            i32.load offset=4
            local.tee 5
            local.get 4
            i32.sub
            i32.const 3
            i32.gt_u
            i32.and
            local.tee 6
            local.get 1
            i32.load8_u offset=97
            i32.const 1
            i32.and
            local.tee 7
            i32.or
            if  ;; label = @5
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 7
              br_if 1 (;@4;)
              local.get 4
              i32.load
              local.set 3
              local.get 1
              local.get 4
              i32.const 4
              i32.add
              i32.store
              local.get 3
              i32.const 4
              i32.lt_u
              br_if 1 (;@4;)
            end
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 5
            i32.store
            i32.const 0
            local.set 3
          end
          local.get 3
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 2
          i32.gt_u
          if  ;; label = @4
            i32.const 0
            local.set 3
            f32.const 0x0p+0 (;=0;)
            br 1 (;@3;)
          end
          local.get 3
          i32.const 2
          i32.shl
          local.tee 4
          i32.const 362308
          i32.add
          i32.load
          local.set 8
          local.get 4
          i32.const 362296
          i32.add
          i32.load
          local.set 9
          i32.const 65536
          local.get 3
          i32.const 3
          i32.shl
          i32.const 16777208
          i32.and
          i32.shr_u
          local.set 3
          local.get 4
          i32.const 362284
          i32.add
          f32.load
        end
        local.set 10
        local.get 2
        local.get 8
        i32.store offset=76
        local.get 2
        local.get 9
        i32.store offset=72
        local.get 2
        local.get 10
        f32.store offset=68
        local.get 2
        local.get 10
        f32.store offset=64
        local.get 2
        local.get 3
        i32.store8 offset=60
        local.get 2
        i32.const 0
        i32.store offset=56
        br 1 (;@1;)
      end
      local.get 2
      i32.const 56
      i32.add
      local.get 1
      call $fn_1339
    end
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8
    local.get 1
    local.get 2
    i32.const 40
    i32.add
    call $fn_518
    local.get 1
    local.get 2
    i32.const 24
    i32.add
    call $fn_518
    local.get 2
    i32.const 20
    i32.add
    local.get 1
    call $fn_3275
    block  ;; label = @1
      local.get 2
      i32.load offset=20
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store offset=20
      local.get 2
      local.get 1
      i32.store offset=12
      local.get 2
      i32.const 16
      i32.add
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.const 40
      i32.add
      local.get 2
      i32.const 24
      i32.add
      local.get 2
      i32.const 56
      i32.add
      call $via_image_filter_make_image_5164
      local.get 2
      i32.load offset=16
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=16
      local.get 0
      local.get 1
      i32.store
      block  ;; label = @2
        local.get 2
        i32.load offset=12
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
      local.get 2
      i32.load offset=20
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
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9266
  ;; Public source: (anonymous namespace)::SkDisplacementMapImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkDisplacementMapImageFilter.cpp | match: exact
  ;; Initial table slot: 3478
  (func $fn_9266 (type 6) (param i32 i32 i32 i32)
    (local i32 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store offset=16
    local.get 4
    local.get 3
    v128.load align=4
    v128.store align=8
    i32.const 1
    local.set 3
    local.get 4
    i32.const 20
    i32.add
    local.get 1
    i32.const 1
    local.get 2
    local.get 4
    call $fn_665
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=36
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i64.load32_s offset=20
        local.set 6
        local.get 4
        i64.load32_s offset=24
        local.set 7
        local.get 4
        i64.load32_s offset=28
        local.set 8
        local.get 4
        i64.load32_s offset=32
        local.set 9
        local.get 4
        local.get 1
        f32.load offset=48
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        local.tee 10
        f32.store offset=44
        local.get 4
        local.get 10
        f32.store offset=40
        local.get 2
        f32.load offset=64
        local.set 10
        local.get 2
        f32.load offset=80
        local.set 11
        local.get 2
        f32.load offset=112
        local.set 12
        local.get 2
        f32.load offset=68
        local.set 13
        local.get 2
        f32.load offset=84
        local.set 14
        local.get 2
        f32.load offset=116
        local.set 15
        local.get 2
        f32.load offset=76
        local.set 16
        local.get 2
        f32.load offset=92
        local.set 17
        local.get 2
        f32.load offset=124
        local.set 18
        local.get 4
        i32.const 128
        i32.store offset=92
        local.get 4
        local.get 18
        f32.store offset=88
        local.get 4
        local.get 17
        f32.store offset=84
        local.get 4
        local.get 16
        f32.store offset=80
        local.get 4
        local.get 15
        f32.store offset=76
        local.get 4
        local.get 14
        f32.store offset=72
        local.get 4
        local.get 13
        f32.store offset=68
        local.get 4
        local.get 12
        f32.store offset=64
        local.get 4
        local.get 11
        f32.store offset=60
        local.get 4
        local.get 10
        f32.store offset=56
        local.get 4
        i32.const 48
        i32.add
        local.tee 1
        local.get 4
        i32.const 40
        i32.add
        local.get 4
        i32.const 56
        i32.add
        local.tee 2
        call $fn_667
        local.get 2
        local.get 1
        call $fn_963
        local.get 4
        i32.load offset=56
        local.set 1
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 9
        i32.const 0
        local.get 4
        i32.load offset=60
        i32.sub
        i64.extend_i32_s
        local.tee 9
        i64.sub
        local.tee 5
        local.get 5
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 5
        local.get 5
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=12
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 8
        i32.const 0
        local.get 1
        i32.sub
        i64.extend_i32_s
        local.tee 8
        i64.sub
        local.tee 5
        local.get 5
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 5
        local.get 5
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=8
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 7
        local.get 9
        i64.add
        local.tee 7
        local.get 7
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 7
        local.get 7
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=4
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 6
        local.get 8
        i64.add
        local.tee 6
        local.get 6
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 6
        local.get 6
        i64.const -2147483647
        i64.le_s
        select
        i64.store32
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 0
      i32.const 0
      i32.store8
    end
    local.get 0
    local.get 3
    i32.store8 offset=16
    local.get 4
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9267
  ;; Public source: (anonymous namespace)::SkDisplacementMapImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkDisplacementMapImageFilter.cpp | match: exact
  ;; Initial table slot: 3477
  (func $fn_9267 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i64.load32_s
    local.set 9
    local.get 3
    i64.load32_s offset=4
    local.set 10
    local.get 3
    i64.load32_s offset=8
    local.set 11
    local.get 3
    i64.load32_s offset=12
    local.set 12
    local.get 5
    local.get 1
    f32.load offset=48
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 13
    f32.store offset=60
    local.get 5
    local.get 13
    f32.store offset=56
    local.get 2
    f32.load offset=64
    local.set 13
    local.get 2
    f32.load offset=80
    local.set 14
    local.get 2
    f32.load offset=112
    local.set 15
    local.get 2
    f32.load offset=68
    local.set 16
    local.get 2
    f32.load offset=84
    local.set 17
    local.get 2
    f32.load offset=116
    local.set 18
    local.get 2
    f32.load offset=76
    local.set 19
    local.get 2
    f32.load offset=92
    local.set 20
    local.get 2
    f32.load offset=124
    local.set 21
    local.get 5
    i32.const 128
    i32.store offset=108
    local.get 5
    local.get 21
    f32.store offset=104
    local.get 5
    local.get 20
    f32.store offset=100
    local.get 5
    local.get 19
    f32.store offset=96
    local.get 5
    local.get 18
    f32.store offset=92
    local.get 5
    local.get 17
    f32.store offset=88
    local.get 5
    local.get 16
    f32.store offset=84
    local.get 5
    local.get 15
    f32.store offset=80
    local.get 5
    local.get 14
    f32.store offset=76
    local.get 5
    local.get 13
    f32.store offset=72
    local.get 5
    i32.const -64
    i32.sub
    local.tee 7
    local.get 5
    i32.const 56
    i32.add
    local.get 5
    i32.const 72
    i32.add
    local.tee 6
    call $fn_667
    local.get 6
    local.get 7
    call $fn_963
    local.get 5
    i32.load offset=72
    local.set 7
    local.get 0
    i64.const -2147483647
    i64.const 2147483647
    local.get 12
    i32.const 0
    local.get 5
    i32.load offset=76
    i32.sub
    i64.extend_i32_s
    local.tee 12
    i64.sub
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
    i64.store32 offset=12
    local.get 0
    i64.const -2147483647
    i64.const 2147483647
    local.get 11
    i32.const 0
    local.get 7
    i32.sub
    i64.extend_i32_s
    local.tee 11
    i64.sub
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
    i64.store32 offset=8
    local.get 0
    i64.const -2147483647
    i64.const 2147483647
    local.get 10
    local.get 12
    i64.add
    local.tee 10
    local.get 10
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 10
    local.get 10
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=4
    local.get 0
    i64.const -2147483647
    i64.const 2147483647
    local.get 9
    local.get 11
    i64.add
    local.tee 9
    local.get 9
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 9
    local.get 9
    i64.const -2147483647
    i64.le_s
    select
    i64.store32
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=48
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=32 align=8
    local.get 6
    local.get 1
    i32.const 1
    local.get 2
    local.get 0
    local.get 5
    i32.const 32
    i32.add
    call $fn_666
    local.get 0
    local.get 5
    v128.load offset=72 align=4
    v128.store align=4
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=24
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 6
    local.get 1
    i32.const 0
    local.get 2
    local.get 3
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 0
    local.get 6
    call $fn_576
    local.get 5
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 9268
  ;; Public source: (anonymous namespace)::SkDisplacementMapImageFilter::onFilterImage(skif::Context const&) const | src/effects/imagefilters/SkDisplacementMapImageFilter.cpp | match: likely
  ;; Initial table slot: 3476
  (func $fn_9268 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 912
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i64.load32_s offset=196
    local.set 16
    local.get 2
    i64.load32_s offset=200
    local.set 17
    local.get 2
    i64.load32_s offset=204
    local.get 2
    i64.load32_s offset=208
    local.get 3
    local.get 1
    f32.load offset=48
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 19
    f32.store offset=788
    local.get 3
    local.get 19
    f32.store offset=784
    local.get 2
    f32.load offset=68
    local.set 19
    local.get 2
    f32.load offset=84
    local.set 20
    local.get 2
    f32.load offset=116
    local.set 21
    local.get 2
    f32.load offset=72
    local.set 22
    local.get 2
    f32.load offset=88
    local.set 23
    local.get 2
    f32.load offset=120
    local.set 24
    local.get 2
    f32.load offset=80
    local.set 25
    local.get 2
    f32.load offset=96
    local.set 26
    local.get 2
    f32.load offset=128
    local.set 27
    local.get 3
    i32.const 128
    i32.store offset=500
    local.get 3
    local.get 27
    f32.store offset=496
    local.get 3
    local.get 26
    f32.store offset=492
    local.get 3
    local.get 25
    f32.store offset=488
    local.get 3
    local.get 24
    f32.store offset=484
    local.get 3
    local.get 23
    f32.store offset=480
    local.get 3
    local.get 22
    f32.store offset=476
    local.get 3
    local.get 21
    f32.store offset=472
    local.get 3
    local.get 20
    f32.store offset=468
    local.get 3
    local.get 19
    f32.store offset=464
    local.get 3
    i32.const 144
    i32.add
    local.tee 4
    local.get 3
    i32.const 784
    i32.add
    local.get 3
    i32.const 464
    i32.add
    local.tee 5
    call $fn_667
    local.get 5
    local.get 4
    call $fn_963
    i32.const 0
    local.get 3
    i32.load offset=468
    i32.sub
    i64.extend_i32_s
    local.tee 15
    i64.sub
    local.set 13
    i32.const 0
    local.get 3
    i32.load offset=464
    i32.sub
    i64.extend_i32_s
    local.tee 18
    i64.sub
    local.set 14
    local.get 2
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=464
    local.get 3
    i32.const 468
    i32.add
    local.get 2
    i32.const 4
    i32.add
    local.tee 6
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=676
    local.get 3
    i32.const 680
    i32.add
    local.get 2
    i32.const 216
    i32.add
    local.tee 8
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=752
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=756 align=4
    local.get 2
    i32.load offset=308
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=772
    local.get 2
    i32.load offset=312
    local.set 4
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 13
    local.get 13
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 13
    local.get 13
    i64.const -2147483647
    i64.le_s
    select
    i32.wrap_i64
    local.tee 9
    i32.store offset=672
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 14
    local.get 14
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 13
    local.get 13
    i64.const -2147483647
    i64.le_s
    select
    i32.wrap_i64
    local.tee 10
    i32.store offset=668
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 15
    local.get 17
    i64.add
    local.tee 13
    local.get 13
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 13
    local.get 13
    i64.const -2147483647
    i64.le_s
    select
    i32.wrap_i64
    local.tee 11
    i32.store offset=664
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 16
    local.get 18
    i64.add
    local.tee 13
    local.get 13
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 13
    local.get 13
    i64.const -2147483647
    i64.le_s
    select
    i32.wrap_i64
    local.tee 12
    i32.store offset=660
    local.get 3
    local.get 4
    i32.store offset=776
    local.get 3
    i32.const 784
    i32.add
    local.get 1
    i32.const 1
    local.get 3
    i32.const 464
    i32.add
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=772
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
    block  ;; label = @1
      local.get 3
      i32.load offset=752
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
    block  ;; label = @1
      local.get 3
      i32.load offset=676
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
    block  ;; label = @1
      local.get 3
      i32.load offset=464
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
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=784
          i32.eqz
          if  ;; label = @4
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 3
            i32.store offset=32
            local.get 0
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 0
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 3
            i64.const 69784829952
            i64.store offset=496
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=480
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=464
            local.get 3
            i32.const 464
            i32.add
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_292
            local.get 0
            local.get 3
            i64.load offset=496
            i64.store offset=68 align=4
            local.get 0
            local.get 3
            v128.load offset=480
            v128.store offset=52 align=4
            local.get 0
            local.get 3
            v128.load offset=464
            v128.store offset=36 align=4
            local.get 0
            i32.const 0
            i32.store offset=76
            i32.const 0
            local.set 4
            local.get 3
            local.get 0
            i32.load
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=16
              local.get 1
              i32.load offset=8
              i32.sub
              local.set 4
              local.get 1
              i32.load offset=20
              local.get 1
              i32.load offset=12
              i32.sub
            else
              i32.const 0
            end
            i32.store offset=476
            local.get 3
            local.get 4
            i32.store offset=472
            local.get 3
            i64.const 0
            i64.store offset=464 align=4
            local.get 0
            i32.const 80
            i32.add
            local.get 0
            i32.const 36
            i32.add
            local.get 3
            i32.const 464
            i32.add
            call $fn_583
            br 1 (;@3;)
          end
          local.get 3
          i64.load32_s offset=864
          local.set 13
          local.get 3
          i64.load32_s offset=868
          local.set 14
          local.get 3
          i64.load32_s offset=872
          local.set 16
          local.get 3
          i64.load32_s offset=876
          local.set 17
          local.get 3
          local.get 1
          f32.load offset=48
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 19
          f32.store offset=356
          local.get 3
          local.get 19
          f32.store offset=352
          local.get 2
          f32.load offset=68
          local.set 19
          local.get 2
          f32.load offset=84
          local.set 20
          local.get 2
          f32.load offset=116
          local.set 21
          local.get 2
          f32.load offset=72
          local.set 22
          local.get 2
          f32.load offset=88
          local.set 23
          local.get 2
          f32.load offset=120
          local.set 24
          local.get 2
          f32.load offset=80
          local.set 25
          local.get 2
          f32.load offset=96
          local.set 26
          local.get 2
          f32.load offset=128
          local.set 27
          local.get 3
          i32.const 128
          i32.store offset=500
          local.get 3
          local.get 27
          f32.store offset=496
          local.get 3
          local.get 26
          f32.store offset=492
          local.get 3
          local.get 25
          f32.store offset=488
          local.get 3
          local.get 24
          f32.store offset=484
          local.get 3
          local.get 23
          f32.store offset=480
          local.get 3
          local.get 22
          f32.store offset=476
          local.get 3
          local.get 21
          f32.store offset=472
          local.get 3
          local.get 20
          f32.store offset=468
          local.get 3
          local.get 19
          f32.store offset=464
          local.get 3
          i32.const 144
          i32.add
          local.tee 4
          local.get 3
          i32.const 352
          i32.add
          local.get 3
          i32.const 464
          i32.add
          local.tee 5
          call $fn_667
          local.get 5
          local.get 4
          call $fn_963
          i32.const 0
          local.set 4
          local.get 3
          i64.const -2147483647
          i64.const 2147483647
          local.get 17
          i32.const 0
          local.get 3
          i32.load offset=468
          i32.sub
          i64.extend_i32_s
          local.tee 17
          i64.sub
          local.tee 15
          local.get 15
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 15
          local.get 15
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=460
          local.get 3
          i64.const -2147483647
          i64.const 2147483647
          local.get 16
          i32.const 0
          local.get 3
          i32.load offset=464
          i32.sub
          i64.extend_i32_s
          local.tee 16
          i64.sub
          local.tee 15
          local.get 15
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 15
          local.get 15
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=456
          local.get 3
          i64.const -2147483647
          i64.const 2147483647
          local.get 14
          local.get 17
          i64.add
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
          i64.store32 offset=452
          local.get 3
          i64.const -2147483647
          i64.const 2147483647
          local.get 13
          local.get 16
          i64.add
          local.tee 13
          local.get 13
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 13
          local.get 13
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=448
          local.get 3
          i32.const 448
          i32.add
          local.tee 7
          local.get 7
          local.get 2
          i32.const 196
          i32.add
          call $fn_248
          i32.eqz
          if  ;; label = @4
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 3
            i32.store offset=32
            local.get 0
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 0
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 3
            i64.const 69784829952
            i64.store offset=496
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=480
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=464
            local.get 5
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_292
            local.get 0
            local.get 3
            i64.load offset=496
            i64.store offset=68 align=4
            local.get 0
            local.get 3
            v128.load offset=480
            v128.store offset=52 align=4
            local.get 0
            local.get 3
            v128.load offset=464
            v128.store offset=36 align=4
            local.get 0
            i32.const 0
            i32.store offset=76
            i32.const 0
            local.set 1
            local.get 0
            i32.load
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.load offset=20
              local.get 2
              i32.load offset=12
              i32.sub
              local.set 4
              local.get 2
              i32.load offset=16
              local.get 2
              i32.load offset=8
              i32.sub
              local.set 1
            end
            local.get 3
            local.get 4
            i32.store offset=476
            local.get 3
            local.get 1
            i32.store offset=472
            local.get 3
            i64.const 0
            i64.store offset=464 align=4
            local.get 0
            i32.const 80
            i32.add
            local.get 0
            i32.const 36
            i32.add
            local.get 3
            i32.const 464
            i32.add
            call $fn_583
            br 1 (;@3;)
          end
          local.get 2
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          i32.const 144
          i32.add
          local.get 6
          i32.const 192
          memory.copy
          local.get 2
          i32.load offset=212
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          i32.const 72
          i32.add
          local.get 8
          i32.const 72
          memory.copy
          local.get 2
          i32.load offset=288
          local.tee 6
          if  ;; label = @4
            local.get 6
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 2
          v128.load offset=292 align=4
          v128.store offset=888 align=8
          local.get 2
          i32.load offset=308
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          i32.load offset=312
          local.set 7
          local.get 3
          local.get 3
          v128.load offset=448 align=4
          v128.store offset=336 align=8
          local.get 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 4
          i32.store offset=464
          local.get 3
          i32.const 468
          i32.add
          local.get 3
          i32.const 144
          i32.add
          i32.const 208
          memory.copy
          local.get 5
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 5
          i32.store offset=676
          local.get 3
          i32.const 680
          i32.add
          local.get 3
          i32.const 72
          i32.add
          i32.const 72
          memory.copy
          local.get 6
          if  ;; label = @4
            local.get 6
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 6
          i32.store offset=752
          local.get 3
          local.get 3
          v128.load offset=888 align=8
          v128.store offset=756 align=4
          block  ;; label = @4
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store offset=772
              local.get 3
              local.get 7
              i32.store offset=776
              br 1 (;@4;)
            end
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            drop
            local.get 3
            i32.const 0
            i32.store offset=772
            local.get 3
            local.get 7
            i32.store offset=776
            local.get 8
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 8
            call $free
          end
          local.get 3
          i32.const 352
          i32.add
          local.get 1
          i32.const 0
          local.get 3
          i32.const 464
          i32.add
          call $fn_716
          block  ;; label = @4
            local.get 3
            i32.load offset=772
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            call $free
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=752
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 7
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=676
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 7
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=464
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 7
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 8
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 8
            call $free
          end
          block  ;; label = @4
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 4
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
          local.get 3
          local.get 1
          i32.load offset=48
          local.tee 4
          i32.store offset=148
          local.get 3
          local.get 4
          i32.store offset=144
          local.get 2
          f32.load offset=68
          local.set 19
          local.get 2
          f32.load offset=84
          local.set 20
          local.get 2
          f32.load offset=116
          local.set 21
          local.get 2
          f32.load offset=72
          local.set 22
          local.get 2
          f32.load offset=88
          local.set 23
          local.get 2
          f32.load offset=120
          local.set 24
          local.get 2
          f32.load offset=80
          local.set 25
          local.get 2
          f32.load offset=96
          local.set 26
          local.get 2
          f32.load offset=128
          local.set 27
          local.get 3
          i32.const 128
          i32.store offset=500
          local.get 3
          local.get 27
          f32.store offset=496
          local.get 3
          local.get 26
          f32.store offset=492
          local.get 3
          local.get 25
          f32.store offset=488
          local.get 3
          local.get 24
          f32.store offset=484
          local.get 3
          local.get 23
          f32.store offset=480
          local.get 3
          local.get 22
          f32.store offset=476
          local.get 3
          local.get 21
          f32.store offset=472
          local.get 3
          local.get 20
          f32.store offset=468
          local.get 3
          local.get 19
          f32.store offset=464
          local.get 3
          i32.const -64
          i32.sub
          local.get 3
          i32.const 144
          i32.add
          local.tee 4
          local.get 3
          i32.const 464
          i32.add
          local.tee 5
          call $fn_2034
          block  ;; label = @4
            local.get 3
            i32.load offset=352
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.const 69784829952
              i64.store offset=176
              local.get 3
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=160
              local.get 3
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=144
              local.get 4
              local.get 3
              f32.load offset=64
              f32.const -0x1p-1 (;=-0.5;)
              f32.mul
              local.get 3
              f32.load offset=68
              f32.const -0x1p-1 (;=-0.5;)
              f32.mul
              call $fn_292
              local.get 3
              local.get 3
              i64.load offset=176
              i64.store offset=496
              local.get 3
              local.get 3
              v128.load offset=160
              v128.store offset=480 align=8
              local.get 3
              local.get 3
              v128.load offset=144
              v128.store offset=464 align=8
              local.get 0
              local.get 3
              i32.const 784
              i32.add
              local.get 2
              local.get 5
              i32.const 362260
              call $fn_1740
              br 1 (;@4;)
            end
            local.get 3
            i32.const 464
            i32.add
            local.get 2
            call $fn_1214
            local.set 5
            local.get 3
            local.get 3
            v128.load offset=448 align=4
            v128.store offset=72 align=8
            local.get 3
            i32.load offset=352
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 3
            local.get 2
            i32.store offset=144
            local.get 3
            i32.const 148
            i32.add
            local.get 3
            i32.const 356
            i32.add
            i32.const 72
            memory.copy
            local.get 3
            i32.load offset=428
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 3
            i32.const 362396
            v128.load align=4
            v128.store offset=272 align=4
            local.get 3
            local.get 2
            i32.store offset=220
            local.get 3
            local.get 3
            v128.load offset=432 align=4
            v128.store offset=224 align=4
            local.get 3
            local.get 3
            v128.load offset=72 align=8
            v128.store offset=240 align=4
            local.get 3
            i32.const 0
            i32.store offset=260
            local.get 3
            i32.const 1
            i32.store8 offset=256
            local.get 3
            i32.const 362388
            i64.load align=4
            i64.store offset=264 align=4
            local.get 5
            i32.const 148
            i32.add
            local.tee 4
            local.get 3
            i32.const 144
            i32.add
            call $fn_1032
            block  ;; label = @5
              local.get 3
              i32.load offset=220
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=144
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 3
            i32.load offset=784
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 3
            local.get 2
            i32.store offset=144
            local.get 3
            i32.const 148
            i32.add
            local.get 3
            i32.const 788
            i32.add
            i32.const 72
            memory.copy
            local.get 3
            i32.load offset=860
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 3
            local.get 2
            i32.store offset=220
            local.get 3
            v128.load offset=864 align=4
            local.set 28
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=272 align=4
            local.get 3
            i64.const 0
            i64.store offset=264 align=4
            local.get 3
            i32.const 2
            i32.store offset=260
            local.get 3
            i32.const 1
            i32.store8 offset=256
            local.get 3
            local.get 9
            i32.store offset=252
            local.get 3
            local.get 10
            i32.store offset=248
            local.get 3
            local.get 11
            i32.store offset=244
            local.get 3
            local.get 12
            i32.store offset=240
            local.get 3
            local.get 28
            v128.store offset=224 align=4
            local.get 4
            local.get 3
            i32.const 144
            i32.add
            call $fn_1032
            block  ;; label = @5
              local.get 3
              i32.load offset=220
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=144
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 3
            i32.const 1
            i32.store8 offset=88
            local.get 3
            local.get 3
            i64.load offset=456 align=4
            local.tee 13
            i64.store offset=80
            local.get 3
            local.get 13
            i64.store offset=48
            local.get 3
            local.get 3
            i32.load offset=88
            i32.store offset=56
            local.get 3
            local.get 3
            i64.load offset=448 align=4
            local.tee 13
            i64.store offset=72
            local.get 3
            local.get 13
            i64.store offset=40
            local.get 3
            i32.const 888
            i32.add
            local.get 5
            local.get 3
            i32.const 40
            i32.add
            call $fn_1504
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load offset=896
                local.get 3
                i32.load offset=888
                i32.gt_s
                if  ;; label = @7
                  local.get 3
                  i32.load offset=900
                  local.get 3
                  i32.load offset=892
                  i32.gt_s
                  br_if 1 (;@6;)
                end
                local.get 0
                i64.const 0
                i64.store align=4
                local.get 0
                i32.const 3
                i32.store offset=32
                local.get 0
                i32.const 362388
                i64.load align=4
                i64.store offset=8 align=4
                local.get 0
                i32.const 362396
                v128.load align=4
                v128.store offset=16 align=4
                local.get 3
                i64.const 69784829952
                i64.store offset=176
                local.get 3
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=160
                local.get 3
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=144
                local.get 3
                i32.const 144
                i32.add
                local.tee 1
                f32.const 0x0p+0 (;=0;)
                f32.const 0x0p+0 (;=0;)
                call $fn_292
                local.get 0
                local.get 3
                i64.load offset=176
                i64.store offset=68 align=4
                local.get 0
                local.get 3
                v128.load offset=160
                v128.store offset=52 align=4
                local.get 0
                local.get 3
                v128.load offset=144
                v128.store offset=36 align=4
                local.get 0
                i32.const 0
                i32.store offset=76
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=144 align=8
                local.get 0
                i32.const 80
                i32.add
                local.get 0
                i32.const 36
                i32.add
                local.get 1
                call $fn_583
                br 1 (;@5;)
              end
              local.get 3
              i32.const 880
              i32.add
              local.get 5
              local.get 3
              i32.const 888
              i32.add
              i32.const 0
              call $fn_1505
              local.get 3
              i32.load offset=884
              local.tee 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 3
              i32.load offset=880
              local.tee 6
              i32.load
              local.tee 2
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 4
              i32.const 1
              i32.eq
              br_if 3 (;@2;)
              block  ;; label = @6
                local.get 6
                i32.load offset=4
                local.tee 4
                if  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 1
                  i32.load offset=44
                  local.set 7
                  local.get 1
                  v128.load offset=40 align=8
                  local.set 28
                  local.get 3
                  f32.load offset=68
                  local.set 19
                  local.get 3
                  f32.load offset=64
                  local.set 20
                  local.get 2
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 144
                    i32.add
                    i32.const 0
                    call $via_shader_make_blend_1540
                    local.get 3
                    i32.load offset=144
                    local.set 2
                  end
                  i32.const 515
                  call $fn_755
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 3
                  local.get 1
                  i32.store offset=144
                  local.get 3
                  i32.const 148
                  i32.add
                  local.get 1
                  call $fn_361
                  call $fn_964
                  local.get 3
                  i32.load offset=144
                  local.tee 8
                  i32.load offset=52
                  local.set 1
                  local.get 8
                  i32.load offset=48
                  local.set 6
                  local.get 3
                  i32.const 0
                  i32.store offset=160
                  local.get 3
                  i64.const 0
                  i64.store offset=152 align=4
                  local.get 1
                  local.get 6
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.get 6
                    i32.sub
                    local.tee 1
                    i32.const 4
                    i32.shr_s
                    local.tee 9
                    i32.const 1073741824
                    i32.ge_u
                    br_if 7 (;@1;)
                    local.get 3
                    local.get 1
                    i32.const 2
                    i32.shr_s
                    local.tee 1
                    call $allocate_or_abort_207
                    local.tee 6
                    i32.store offset=152
                    local.get 3
                    local.get 6
                    local.get 9
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.store offset=160
                    local.get 1
                    if  ;; label = @9
                      local.get 6
                      i32.const 0
                      local.get 1
                      memory.fill
                    end
                    local.get 3
                    local.get 1
                    local.get 6
                    i32.add
                    i32.store offset=156
                  end
                  local.get 3
                  i32.const 8
                  i32.store offset=908
                  local.get 3
                  i32.const 45751
                  i32.store offset=904
                  local.get 3
                  local.get 3
                  i64.load offset=904 align=4
                  i64.store offset=32
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      local.get 3
                      i32.const 32
                      i32.add
                      call $fn_719
                      local.tee 1
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=152
                        local.get 1
                        i32.load offset=12
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 6
                        i32.load
                        local.set 1
                        local.get 6
                        local.get 2
                        i32.store
                        local.get 1
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 1
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.eq
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 2
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      local.tee 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.const 8
                  i32.store offset=908
                  local.get 3
                  i32.const 45727
                  i32.store offset=904
                  local.get 3
                  local.get 3
                  i64.load offset=904 align=4
                  i64.store offset=24
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=144
                      local.get 3
                      i32.const 24
                      i32.add
                      call $fn_719
                      local.tee 1
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=152
                        local.get 1
                        i32.load offset=12
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 1
                        i32.load
                        local.set 2
                        local.get 1
                        local.get 4
                        i32.store
                        local.get 2
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.eq
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 4
                      local.tee 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.const 5
                  i32.store offset=908
                  local.get 3
                  i32.const 61375
                  i32.store offset=904
                  local.get 3
                  local.get 3
                  i64.load offset=904 align=4
                  i64.store offset=16
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=144
                    local.get 3
                    i32.const 16
                    i32.add
                    call $fn_529
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=12
                    local.tee 2
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 1
                    i32.load offset=16
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.const 361280
                    i32.add
                    i32.load
                    i32.mul
                    i32.const 8
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 144
                    i32.add
                    call $fn_528
                    local.get 1
                    i32.load offset=8
                    i32.add
                    local.tee 1
                    local.get 19
                    f32.store offset=4 align=1
                    local.get 1
                    local.get 20
                    f32.store align=1
                  end
                  local.get 3
                  i32.const 7
                  i32.store offset=908
                  local.get 3
                  i32.const 31321
                  i32.store offset=904
                  local.get 3
                  local.get 3
                  i64.load offset=904 align=4
                  i64.store offset=8
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=144
                    local.get 3
                    i32.const 8
                    i32.add
                    call $fn_529
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=12
                    local.tee 2
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 1
                    i32.load offset=16
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.const 361280
                    i32.add
                    i32.load
                    i32.mul
                    i32.const 16
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 144
                    i32.add
                    call $fn_528
                    local.get 1
                    i32.load offset=8
                    i32.add
                    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.get 28
                    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                    i32x4.eq
                    v128.bitselect
                    v128.store align=1
                  end
                  local.get 3
                  i32.const 7
                  i32.store offset=908
                  local.get 3
                  i32.const 31313
                  i32.store offset=904
                  local.get 3
                  local.get 3
                  i64.load offset=904 align=4
                  i64.store
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=144
                    local.get 3
                    call $fn_529
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=12
                    local.tee 2
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    local.get 1
                    i32.load offset=16
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.const 361280
                    i32.add
                    i32.load
                    i32.mul
                    i32.const 16
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 144
                    i32.add
                    call $fn_528
                    local.get 1
                    i32.load offset=8
                    i32.add
                    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.get 7
                    i32x4.splat
                    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                    i32x4.eq
                    v128.bitselect
                    v128.store align=1
                  end
                  local.get 3
                  i32.const 904
                  i32.add
                  local.get 3
                  i32.const 144
                  i32.add
                  call $fn_965
                  local.get 3
                  i32.load offset=152
                  local.tee 4
                  if  ;; label = @8
                    local.get 4
                    local.tee 1
                    local.get 3
                    i32.load offset=156
                    local.tee 2
                    i32.ne
                    if  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.const 4
                          i32.sub
                          local.tee 2
                          i32.load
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
                        local.get 2
                        local.get 4
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 3
                      i32.load offset=152
                      local.set 1
                    end
                    local.get 3
                    local.get 4
                    i32.store offset=156
                    local.get 3
                    i32.load offset=160
                    drop
                    local.get 1
                    call $free
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=148
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=4
                    local.tee 2
                    if  ;; label = @9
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
                  local.get 3
                  i32.load offset=144
                  local.tee 1
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 0
                i32.store offset=904
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 0
              local.get 5
              local.get 3
              i32.const 904
              i32.add
              local.get 3
              i32.const 888
              i32.add
              i32.const 0
              call $fn_1503
              local.get 3
              i32.load offset=904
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
            local.get 5
            call $fn_1213
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=428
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
          local.get 3
          i32.load offset=352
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
        block  ;; label = @3
          local.get 3
          i32.load offset=860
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
        block  ;; label = @3
          local.get 3
          i32.load offset=784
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
        local.get 3
        i32.const 912
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 9269
  ;; Public source: (anonymous namespace)::SkDisplacementMapImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkDisplacementMapImageFilter.cpp | match: exact
  ;; Initial table slot: 3475
  (func $fn_9269 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=24
    i32.const 1
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load offset=4
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        local.get 3
        local.get 1
        i32.load offset=8
        i32.load offset=4
        local.tee 4
        local.get 2
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      v128.load align=4
      v128.store align=8
    end
    local.get 3
    f32.load
    local.set 6
    local.get 3
    f32.load offset=4
    local.set 7
    local.get 3
    f32.load offset=8
    local.set 8
    local.get 0
    local.get 1
    f32.load offset=48
    f32.abs
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 5
    local.get 3
    f32.load offset=12
    f32.add
    f32.store offset=12
    local.get 0
    local.get 5
    local.get 8
    f32.add
    f32.store offset=8
    local.get 0
    local.get 7
    local.get 5
    f32.sub
    f32.store offset=4
    local.get 0
    local.get 6
    local.get 5
    f32.sub
    f32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9270
  ;; Public source: (anonymous namespace)::SkDisplacementMapImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkDisplacementMapImageFilter.cpp | match: exact
  ;; Initial table slot: 3474
  (func $fn_9270 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_859
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=44
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=48
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20))
  ;; Function 9271
  ;; Public source: (anonymous namespace)::SkDisplacementMapImageFilter::getTypeName() const | src/effects/imagefilters/SkDisplacementMapImageFilter.cpp | match: exact
  ;; Initial table slot: 3473
  (func $fn_9271 (type 1) (param i32) (result i32)
    i32.const 40476)
  ;; Function 9272
  ;; Initial table slot: 3472
  (func $fn_9272 (type 1) (param i32) (result i32)
    i32.const 3470)
  ;; Function 9273
  ;; Initial table slot: 3470
  (func $fn_9273 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=56
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i64.const 17179869184
    i64.store offset=72 align=4
    local.get 2
    local.get 2
    i32.const 60
    i32.add
    i32.store offset=68
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 40
        i32.add
        local.get 1
        i32.const 2
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        call $fn_269
        local.tee 4
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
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
        local.set 5
        local.get 1
        call $fn_269
        local.tee 6
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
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
        local.set 7
        local.get 1
        call $fn_293
        local.set 8
        local.get 2
        i32.load offset=72
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=68
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 2
          i32.load offset=72
          local.set 1
        end
        local.get 2
        local.get 3
        i32.store offset=32
        local.get 1
        i32.const 1
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=68
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store offset=28
        local.get 2
        local.get 2
        i32.load8_u offset=56
        i32.store8 offset=24
        local.get 2
        local.get 2
        v128.load offset=40 align=4
        v128.store offset=8 align=8
        local.get 2
        i32.const 36
        i32.add
        i32.const 0
        local.get 4
        local.get 5
        select
        i32.const 0
        local.get 6
        local.get 7
        select
        local.get 8
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 28
        i32.add
        local.get 2
        i32.const 8
        i32.add
        call $via_image_filter_make_displacement_map_5165
        local.get 2
        i32.load offset=36
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=36
        local.get 0
        local.get 1
        i32.store
        block  ;; label = @3
          local.get 2
          i32.load offset=28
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
        i32.load offset=32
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
      local.get 2
      i32.load offset=72
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=76
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9274
  ;; Public source: SkColorTypeBytesPerPixel(SkColorType) | src/core/SkImageInfo.cpp | match: exact
  ;; Initial table slot: 5118
  (func $fn_9274 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.const 2
    i32.shl
    i32.const 129996
    i32.add
    i32.load)
  ;; Function 9275
  ;; Public source: (anonymous namespace)::SkComposeImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkComposeImageFilter.cpp | match: exact
  ;; Initial table slot: 3469
  (func $fn_9275 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store offset=40
    local.get 4
    local.get 3
    v128.load align=4
    v128.store offset=24 align=8
    local.get 4
    i32.const 44
    i32.add
    local.get 1
    i32.const 1
    local.get 2
    local.get 4
    i32.const 24
    i32.add
    call $fn_665
    local.get 4
    local.get 4
    i32.load offset=60
    i32.store offset=16
    local.get 4
    local.get 4
    v128.load offset=44 align=4
    v128.store align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 2
    local.get 4
    call $fn_665
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9276
  ;; Public source: (anonymous namespace)::SkComposeImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkComposeImageFilter.cpp | match: exact
  ;; Initial table slot: 3468
  (func $fn_9276 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i32.load8_u offset=16
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 4
      i64.load offset=8 align=4
      local.set 8
      local.get 4
      i64.load align=4
      local.set 9
      local.get 5
      i32.const 1
      i32.store8 offset=104
      local.get 5
      local.get 8
      i64.store offset=96
      local.get 5
      local.get 8
      i64.store offset=56
      local.get 5
      i32.const -64
      i32.sub
      local.get 5
      i32.load offset=104
      i32.store
      local.get 5
      local.get 9
      i64.store offset=88
      local.get 5
      local.get 9
      i64.store offset=48
      local.get 5
      i32.const 108
      i32.add
      local.get 1
      i32.const 1
      local.get 2
      local.get 5
      i32.const 48
      i32.add
      call $fn_665
      local.get 5
      local.get 5
      i64.load offset=109 align=1
      i64.store offset=128
      local.get 5
      local.get 5
      i64.load offset=116 align=1
      i64.store offset=135 align=1
      local.get 5
      i32.load8_u offset=108
      local.set 7
      local.get 5
      i32.load8_u offset=124
      local.set 6
    end
    local.get 5
    local.get 5
    i64.load offset=135 align=1
    i64.store offset=76 align=1
    local.get 5
    local.get 6
    i32.store8 offset=84
    local.get 5
    local.get 5
    i64.load offset=128
    i64.store offset=69 align=1
    local.get 5
    local.get 5
    i64.load offset=76 align=4
    i64.store offset=32
    local.get 5
    local.get 5
    i32.load offset=84
    i32.store offset=40
    local.get 5
    local.get 7
    i32.store8 offset=68
    local.get 5
    local.get 5
    i64.load offset=68 align=4
    i64.store offset=24
    local.get 5
    i32.const 108
    i32.add
    local.tee 6
    local.get 1
    i32.const 0
    local.get 2
    local.get 3
    local.get 5
    i32.const 24
    i32.add
    call $fn_666
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=16
    local.get 5
    local.get 4
    v128.load align=4
    v128.store align=8
    local.get 0
    local.get 1
    i32.const 1
    local.get 2
    local.get 6
    local.get 5
    call $fn_666
    local.get 5
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 9277
  ;; Initial table slot: 3467
  (func $fn_9277 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 512
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i64.load offset=300 align=4
    local.set 6
    local.get 2
    i64.load offset=292 align=4
    local.set 7
    local.get 3
    i32.const 1
    i32.store8 offset=488
    local.get 3
    local.get 6
    i64.store offset=480
    local.get 3
    local.get 6
    i64.store offset=32
    local.get 3
    local.get 3
    i32.load offset=488
    i32.store offset=40
    local.get 3
    local.get 7
    i64.store offset=472
    local.get 3
    local.get 7
    i64.store offset=24
    local.get 3
    i32.const 492
    i32.add
    local.get 1
    i32.const 1
    local.get 2
    i32.const 4
    i32.add
    local.tee 4
    local.get 3
    i32.const 24
    i32.add
    call $fn_665
    local.get 3
    local.get 3
    i32.load offset=508
    i32.store offset=16
    local.get 3
    local.get 3
    v128.load offset=492 align=4
    v128.store align=8
    local.get 3
    i32.const 456
    i32.add
    local.get 1
    i32.const 0
    local.get 4
    local.get 2
    i32.const 196
    i32.add
    local.get 3
    call $fn_666
    local.get 2
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 5
    i32.store offset=44
    local.get 3
    i32.const 48
    i32.add
    local.get 4
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=256
    local.get 3
    i32.const 260
    i32.add
    local.get 2
    i32.const 216
    i32.add
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=332
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=336 align=4
    local.get 2
    i32.load offset=308
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=352
    local.get 3
    local.get 2
    i32.load offset=312
    i32.store offset=356
    local.get 3
    local.get 3
    v128.load offset=456 align=4
    v128.store offset=240 align=4
    local.get 3
    i32.const 360
    i32.add
    local.get 1
    i32.const 1
    local.get 3
    i32.const 44
    i32.add
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=352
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
    block  ;; label = @1
      local.get 3
      i32.load offset=332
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
    block  ;; label = @1
      local.get 3
      i32.load offset=256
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
    block  ;; label = @1
      local.get 3
      i32.load offset=44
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
    local.get 3
    i32.const 44
    i32.add
    local.tee 4
    local.get 2
    local.get 3
    i32.const 360
    i32.add
    call $fn_5140
    local.get 0
    local.get 1
    i32.const 0
    local.get 4
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=352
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
    block  ;; label = @1
      local.get 3
      i32.load offset=332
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
      local.get 3
      i32.load offset=256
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
    block  ;; label = @1
      local.get 3
      i32.load offset=436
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
      local.get 3
      i32.load offset=360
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
    i32.const 512
    i32.add
    global.set 0)
  ;; Function 9278
  ;; Public source: (anonymous namespace)::SkComposeImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkComposeImageFilter.cpp | match: exact
  ;; Initial table slot: 3465
  (func $fn_9278 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=24
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 1
    i32.load offset=8
    i32.load
    local.set 4
    local.get 1
    i32.load offset=24
    i32.const 1
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 3
    local.get 1
    i32.load offset=8
    i32.load offset=4
    local.tee 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 0
    local.get 4
    local.get 3
    local.get 4
    i32.load
    i32.load offset=28
    call_indirect (type 4)
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9279
  ;; Public source: (anonymous namespace)::SkComposeImageFilter::getTypeName() const | src/effects/imagefilters/SkComposeImageFilter.cpp | match: exact
  ;; Initial table slot: 3464
  (func $fn_9279 (type 1) (param i32) (result i32)
    i32.const 40646)
  ;; Function 9280
  ;; Initial table slot: 3463
  (func $fn_9280 (type 1) (param i32) (result i32)
    i32.const 3461)
  ;; Function 9281
  ;; Initial table slot: 3461
  (func $fn_9281 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=28
    local.get 2
    i32.const 0
    i32.store8 offset=12
    local.get 2
    i64.const 17179869184
    i64.store offset=44 align=4
    local.get 2
    local.get 2
    i32.const 32
    i32.add
    i32.store offset=40
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.get 1
        i32.const 2
        call $fn_644
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=44
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=40
        i32.load
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 2
          i32.load offset=44
        else
          local.get 1
        end
        i32.const 1
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=40
        i32.load offset=4
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.store offset=52
        local.get 2
        local.get 1
        i32.store offset=56
        i32.const 40
        call $allocate_or_abort_207
        local.get 1
        i32.load8_u offset=28
        local.set 1
        local.get 2
        i32.const 1
        i32.store8 offset=63
        local.get 2
        local.get 1
        i32.store8 offset=62
        local.get 2
        local.get 2
        i32.load16_u offset=62 align=1
        i32.store16 offset=10
        local.get 2
        i32.const 52
        i32.add
        i32.const 2
        local.get 2
        i32.const 10
        i32.add
        call $fn_582
        local.tee 3
        i32.const 941500
        i32.store
        block  ;; label = @3
          local.get 2
          i32.load offset=56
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
        i32.load offset=52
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
      local.get 0
      local.get 3
      i32.store
      local.get 2
      i32.load offset=44
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=40
        local.tee 3
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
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
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 1
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=48
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=40
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 9282
  ;; Initial table slot: 3457
  (func $fn_9282 (type 1) (param i32) (result i32)
    i32.const 78316)
  ;; Function 9283
  ;; Initial table slot: 3456
  (func $fn_9283 (type 1) (param i32) (result i32)
    i32.const 3454)
  ;; Function 9284
  ;; Initial table slot: 3454
  (func $fn_9284 (type 2) (param i32 i32)
    (local f32 f32 f32 i32)
    local.get 1
    call $fn_293
    local.set 2
    local.get 1
    call $fn_293
    local.set 3
    local.get 1
    call $fn_269
    local.set 5
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 3
      local.get 2
      local.get 2
      f32.sub
      f32.mul
      local.tee 4
      local.get 4
      f32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.and
      local.set 5
      block  ;; label = @2
        local.get 2
        f32.const 0x0p+0 (;=0;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        f32.const 0x1p+0 (;=1;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 0
      f32.const 0x1p+0 (;=1;)
      local.get 3
      local.get 3
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee 3
      f32.const 0x0p+0 (;=0;)
      local.get 3
      f32.const 0x0p+0 (;=0;)
      f32.gt
      select
      local.tee 3
      f32.const 0x1p+0 (;=1;)
      local.get 2
      local.get 2
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.gt
      select
      local.tee 2
      f32.le
      select
      br_if 0 (;@1;)
      i32.const 20
      call $allocate_or_abort_207
      local.tee 1
      local.get 5
      i32.store offset=16
      local.get 1
      local.get 3
      f32.store offset=12
      local.get 1
      local.get 2
      f32.store offset=8
      local.get 1
      i32.const 1
      i32.store offset=4
      local.get 1
      i32.const 941444
      i32.store
    end
    local.get 0
    local.get 1
    i32.store)
  ;; Function 9285
  ;; Initial table slot: 3459
  (func $fn_9285 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    f32.load offset=8
    local.get 0
    f32.load offset=12
    f32.ge
    i32.eqz
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.const 0
      f32.const 0x1p+0 (;=1;)
      call $fn_1353
      local.set 4
      loop  ;; label = @2
        local.get 6
        local.get 4
        i32.load offset=4
        local.tee 3
        if (result f32)  ;; label = @3
          local.get 3
          f32.load offset=40
        else
          f32.const 0x0p+0 (;=0;)
        end
        f32.add
        local.set 6
        local.get 4
        call $fn_1513
        br_if 0 (;@2;)
      end
      local.get 6
      local.get 0
      f32.load offset=12
      f32.mul
      local.set 8
      local.get 6
      local.get 0
      f32.load offset=8
      f32.mul
      local.set 9
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.eqz
        if  ;; label = @3
          local.get 8
          local.get 9
          f32.gt
          i32.eqz
          br_if 1 (;@2;)
          f32.const 0x0p+0 (;=0;)
          local.set 6
          local.get 5
          i32.const 8
          i32.add
          local.get 2
          i32.const 0
          f32.const 0x1p+0 (;=1;)
          call $fn_1353
          local.set 0
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 0
              i32.load offset=4
              local.tee 2
              if (result f32)  ;; label = @6
                local.get 2
                f32.load offset=40
              else
                f32.const 0x0p+0 (;=0;)
              end
              f32.add
              local.tee 7
              local.get 9
              f32.gt
              if  ;; label = @6
                local.get 0
                local.get 9
                local.get 6
                f32.sub
                local.get 8
                local.get 6
                f32.sub
                local.get 1
                i32.const 1
                call $fn_1514
                local.get 7
                local.get 8
                f32.ge
                br_if 1 (;@5;)
              end
              local.get 7
              local.set 6
              local.get 0
              call $fn_1513
              br_if 1 (;@4;)
            end
          end
          local.get 0
          call $fn_1352
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          i32.const 1
          local.get 6
          local.get 8
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 5
          i32.const 8
          i32.add
          local.get 2
          i32.const 0
          f32.const 0x1p+0 (;=1;)
          call $fn_1353
          local.set 3
          i32.const 1
          local.set 0
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 3
              i32.load offset=4
              local.tee 11
              if (result f32)  ;; label = @6
                local.get 11
                f32.load offset=40
              else
                f32.const 0x0p+0 (;=0;)
              end
              f32.add
              local.tee 10
              local.get 8
              f32.gt
              if  ;; label = @6
                local.get 3
                local.get 8
                local.get 7
                f32.sub
                local.get 6
                local.get 7
                f32.sub
                local.get 1
                i32.const 1
                call $fn_1514
                local.get 6
                local.get 10
                f32.le
                br_if 1 (;@5;)
              end
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 10
              local.set 7
              local.get 3
              call $fn_1513
              br_if 1 (;@4;)
            end
          end
          local.get 3
          call $fn_1352
          i32.const 1
          local.get 0
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          drop
          local.get 2
          i32.load
          local.tee 0
          i32.load offset=56
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=52
            local.get 3
            i32.add
            i32.const 1
            i32.sub
            i32.load8_u
            i32.const 5
            i32.eq
          else
            i32.const 0
          end
          i32.const 1
          i32.xor
        end
        local.set 3
        local.get 9
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 8
        i32.add
        local.get 2
        i32.const 0
        f32.const 0x1p+0 (;=1;)
        call $fn_1353
        local.set 0
        f32.const 0x0p+0 (;=0;)
        local.set 6
        loop  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 0
            i32.load offset=4
            local.tee 2
            if (result f32)  ;; label = @5
              local.get 2
              f32.load offset=40
            else
              f32.const 0x0p+0 (;=0;)
            end
            f32.add
            local.tee 7
            f32.const 0x0p+0 (;=0;)
            f32.gt
            if  ;; label = @5
              local.get 0
              f32.const 0x0p+0 (;=0;)
              local.get 6
              f32.sub
              local.get 9
              local.get 6
              f32.sub
              local.get 1
              local.get 3
              call $fn_1514
              local.get 7
              local.get 9
              f32.ge
              br_if 1 (;@4;)
            end
            local.get 7
            local.set 6
            local.get 0
            call $fn_1513
            br_if 1 (;@3;)
          end
        end
        local.get 0
        call $fn_1352
      end
      local.get 4
      call $fn_1352
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 9286
  ;; Public source: SkPath1DPathEffectImpl::begin(float) const | src/effects/Sk1DPathEffect.cpp | match: exact
  ;; Initial table slot: 3452
  (func $fn_9286 (type 76) (param i32 f32) (result f32)
    local.get 0
    f32.load offset=20)
  ;; Function 9287
  ;; Public source: SkPath1DPathEffectImpl::onFilterPath(SkPathBuilder*, SkPath const&, SkStrokeRec*, SkRect const*, SkMatrix const&) const | src/effects/Sk1DPathEffect.cpp | match: close
  ;; Initial table slot: 3450
  (func $fn_9287 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i32.const -1082130432
    i32.store offset=4
    local.get 3
    local.get 3
    i32.load offset=12
    i32.const 2147483647
    i32.and
    i32.store offset=12
    local.get 4
    i32.const 8
    i32.add
    local.get 2
    i32.const 0
    f32.const 0x1p+0 (;=1;)
    call $fn_1353
    local.set 2
    block (result i32)  ;; label = @1
      loop  ;; label = @2
        i32.const 100000
        local.set 3
        local.get 0
        local.get 2
        i32.load offset=4
        local.tee 5
        if (result f32)  ;; label = @3
          local.get 5
          f32.load offset=40
        else
          f32.const 0x0p+0 (;=0;)
        end
        local.tee 8
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 76)
        local.set 6
        loop  ;; label = @3
          block  ;; label = @4
            local.get 6
            local.get 8
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.get 3
            i32.eqz
            br_if 3 (;@1;)
            drop
            local.get 0
            local.get 1
            local.get 6
            local.get 2
            local.get 0
            i32.load
            i32.load offset=52
            call_indirect (type 117)
            local.tee 7
            f32.const 0x0p+0 (;=0;)
            f32.le
            br_if 0 (;@4;)
            local.get 6
            local.get 7
            f32.add
            local.tee 6
            local.get 8
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.get 0
            local.get 1
            local.get 6
            local.get 2
            local.get 0
            i32.load
            i32.load offset=52
            call_indirect (type 117)
            local.tee 7
            f32.add
            local.set 6
            local.get 3
            i32.const 2
            i32.sub
            local.set 3
            local.get 7
            f32.const 0x0p+0 (;=0;)
            f32.le
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        local.get 2
        call $fn_1513
        br_if 0 (;@2;)
      end
      i32.const 1
    end
    local.get 2
    call $fn_1352
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9288
  ;; Public source: SkPath1DPathEffectImpl::flatten(SkWriteBuffer&) const | src/effects/Sk1DPathEffect.cpp | match: exact
  ;; Initial table slot: 3449
  (func $fn_9288 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    f32.load offset=16
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=100
    call_indirect (type 2)
    local.get 1
    local.get 0
    f32.load offset=20
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=24
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2))
  ;; Function 9289
  ;; Public source: SkPath1DPathEffectImpl::getTypeName() const | src/effects/Sk1DPathEffect.cpp | match: exact
  ;; Initial table slot: 3448
  (func $fn_9289 (type 1) (param i32) (result i32)
    i32.const 31566)
  ;; Function 9290
  ;; Public source: SkPath1DPathEffectImpl::getFactory() const | src/effects/Sk1DPathEffect.cpp | match: likely
  ;; Initial table slot: 3447
  (func $fn_9290 (type 1) (param i32) (result i32)
    i32.const 3444)
  ;; Function 9291
  ;; Public source: SkPath1DPathEffectImpl::~SkPath1DPathEffectImpl() | match: likely
  ;; Initial table slot: 3446
  (func $fn_9291 (type 0) (param i32)
    local.get 0
    i32.const 941380
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_217
    drop
    local.get 0
    call $free)
  ;; Function 9292
  ;; Public source: SkPath1DPathEffectImpl::~SkPath1DPathEffectImpl() | src/effects/Sk1DPathEffect.cpp | match: exact
  ;; Initial table slot: 3445
  (func $fn_9292 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 941380
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_217
    drop
    local.get 0)
  ;; Function 9293
  ;; Initial table slot: 3444
  (func $fn_9293 (type 2) (param i32 i32)
    (local f32 f32 f32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    call $fn_293
    local.set 3
    local.get 5
    i32.const 4
    i32.add
    local.get 1
    call $fn_3277
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_293
      local.set 2
      local.get 1
      call $fn_269
      local.tee 9
      i32.const 3
      i32.ge_u
      if  ;; label = @2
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
      end
      local.get 1
      i32.load8_u offset=97
      br_if 0 (;@1;)
      i32.const 0
      local.set 1
      block  ;; label = @2
        local.get 3
        f32.const 0x0p+0 (;=0;)
        f32.le
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        f32.sub
        local.get 2
        f32.mul
        local.tee 4
        local.get 4
        f32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 4
        i32.add
        local.tee 6
        i32.load
        i32.load offset=56
        i32.eqz
        br_if 0 (;@2;)
        i32.const 28
        call $allocate_or_abort_207
        local.tee 1
        i32.const 1
        i32.store offset=4
        local.get 1
        i32.const 941380
        i32.store
        local.get 1
        i32.const 8
        i32.add
        local.set 7
        local.get 6
        i32.load
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 7
        local.get 8
        i32.store
        local.get 7
        local.get 6
        i32.load16_u offset=4
        i32.store16 offset=4
        block  ;; label = @3
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.lt
          if  ;; label = @4
            local.get 3
            local.get 2
            f32.neg
            local.tee 2
            f32.lt
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 3
            call $fn_614
            local.set 2
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          local.get 3
          call $fn_614
          local.get 2
          local.get 2
          local.get 3
          f32.gt
          select
          f32.sub
          local.set 2
        end
        local.get 1
        local.get 9
        i32.store offset=24
        local.get 1
        local.get 3
        f32.store offset=16
        local.get 1
        f32.const 0x0p+0 (;=0;)
        local.get 2
        local.get 2
        local.get 3
        f32.ge
        select
        f32.store offset=20
      end
      local.get 0
      local.get 1
      i32.store
    end
    local.get 5
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 5
      i32.const 4
      i32.add
      call $fn_217
      drop
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9294
  ;; Public source: SkPath1DPathEffectImpl::next(SkPathBuilder*, float, SkPathMeasure&) const | src/effects/Sk1DPathEffect.cpp | match: likely
  ;; Initial table slot: 3453
  (func $fn_9294 (type 117) (param i32 i32 f32 i32) (result f32)
    (local i32 i32 i32 i32 i64 i64 i64 f32)
    global.get 0
    i32.const 304
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=24
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 3
            local.get 2
            local.get 4
            i32.const 224
            i32.add
            i32.const 0
            call $fn_2511
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            local.get 0
            i32.const 8
            i32.add
            local.get 4
            f32.load offset=224
            local.get 4
            f32.load offset=228
            call $fn_5586
            br 2 (;@2;)
          end
          local.get 4
          i64.const 69784829952
          i64.store offset=256
          local.get 4
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=240
          local.get 4
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=224
          block (result i32)  ;; label = @4
            local.get 4
            i32.const 224
            i32.add
            local.set 5
            i32.const 0
            local.get 3
            i32.load offset=4
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            drop
            global.get 0
            i32.const 16
            i32.sub
            local.tee 3
            global.set 0
            local.get 6
            local.get 2
            local.get 3
            i32.const 8
            i32.add
            local.get 3
            call $via_contour_measure_get_pos_tan_3350
            local.set 6
            block  ;; label = @5
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              local.get 3
              f32.load offset=4
              local.get 3
              f32.load
              f32.const 0x0p+0 (;=0;)
              f32.const 0x0p+0 (;=0;)
              call $via_shader_make_linear_gradient_2588
              local.get 5
              local.get 3
              f32.load offset=8
              local.get 3
              f32.load offset=12
              call $fn_397
            end
            local.get 3
            i32.const 16
            i32.add
            global.set 0
            local.get 6
          end
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.get 0
          i32.const 8
          i32.add
          local.get 5
          i32.const 0
          call $fn_927
          br 1 (;@2;)
        end
        local.get 4
        i32.const 140
        i32.add
        local.get 4
        i32.const 224
        i32.add
        local.get 0
        i32.const 8
        i32.add
        i32.const 0
        call $fn_651
        local.tee 7
        call $fn_392
        local.get 4
        i32.load8_u offset=156
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          i32.load offset=148
          local.set 5
          local.get 4
          i32.load offset=144
          local.set 6
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.load8_u offset=140
                          br_table 0 (;@11;) 1 (;@10;) 2 (;@9;) 4 (;@7;) 5 (;@6;) 6 (;@5;) 7 (;@4;)
                        end
                        local.get 4
                        i32.const 192
                        i32.add
                        local.get 6
                        local.get 5
                        local.get 3
                        local.get 2
                        call $fn_2480
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 4
                        local.get 4
                        i64.load offset=192
                        local.tee 8
                        i64.store offset=128
                        local.get 4
                        local.get 8
                        i64.store offset=8
                        local.get 1
                        local.get 4
                        i32.const 8
                        i32.add
                        call $fn_463
                        br 6 (;@4;)
                      end
                      local.get 5
                      i32.eqz
                      br_if 8 (;@1;)
                      local.get 4
                      local.get 6
                      i64.load align=4
                      local.tee 8
                      i64.store offset=160
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      local.get 6
                      f32.load offset=12
                      local.set 11
                      local.get 4
                      local.get 8
                      i32.wrap_i64
                      f32.reinterpret_i32
                      f64.promote_f32
                      local.get 6
                      f32.load offset=8
                      f64.promote_f32
                      f64.add
                      f64.const 0x1p-1 (;=0.5;)
                      f64.mul
                      f32.demote_f64
                      f32.store offset=168
                      local.get 4
                      local.get 8
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      f64.promote_f32
                      local.get 11
                      f64.promote_f32
                      f64.add
                      f64.const 0x1p-1 (;=0.5;)
                      f64.mul
                      f32.demote_f64
                      f32.store offset=172
                      local.get 4
                      local.get 6
                      i64.load offset=8 align=4
                      i64.store offset=176
                      local.get 4
                      i32.const 160
                      i32.add
                      local.set 6
                      i32.const 3
                      local.set 5
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.eqz
                    br_if 7 (;@1;)
                  end
                  local.get 4
                  i32.const 192
                  i32.add
                  local.get 6
                  i32.const 8
                  i32.add
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.get 3
                  local.get 2
                  call $fn_2480
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 4
                  local.get 4
                  i64.load offset=192
                  local.tee 8
                  i64.store offset=120
                  local.get 4
                  local.get 4
                  i64.load offset=200
                  local.tee 9
                  i64.store offset=112
                  local.get 4
                  local.get 8
                  i64.store offset=24
                  local.get 4
                  local.get 9
                  i64.store offset=16
                  local.get 1
                  local.get 4
                  i32.const 24
                  i32.add
                  local.get 4
                  i32.const 16
                  i32.add
                  call $fn_694
                  br 3 (;@4;)
                end
                local.get 5
                i32.eqz
                br_if 5 (;@1;)
                local.get 4
                i32.const 192
                i32.add
                local.get 6
                i32.const 8
                i32.add
                local.get 5
                i32.const 1
                i32.sub
                local.get 3
                local.get 2
                call $fn_2480
                i32.eqz
                br_if 2 (;@4;)
                local.get 4
                local.get 4
                i64.load offset=192
                local.tee 8
                i64.store offset=104
                local.get 4
                local.get 4
                i64.load offset=200
                local.tee 9
                i64.store offset=96
                local.get 4
                local.get 8
                i64.store offset=40
                local.get 4
                local.get 9
                i64.store offset=32
                local.get 1
                local.get 4
                i32.const 40
                i32.add
                local.get 4
                i32.const 32
                i32.add
                local.get 4
                f32.load offset=152
                call $fn_607
                br 2 (;@4;)
              end
              local.get 5
              i32.eqz
              br_if 4 (;@1;)
              local.get 4
              i32.const 192
              i32.add
              local.get 6
              i32.const 8
              i32.add
              local.get 5
              i32.const 1
              i32.sub
              local.get 3
              local.get 2
              call $fn_2480
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              local.get 4
              i64.load offset=192
              local.tee 8
              i64.store offset=88
              local.get 4
              local.get 4
              i64.load offset=200
              local.tee 9
              i64.store offset=80
              local.get 4
              local.get 4
              i64.load offset=208
              local.tee 10
              i64.store offset=72
              local.get 4
              local.get 8
              i64.store offset=64
              local.get 4
              local.get 9
              i64.store offset=56
              local.get 4
              local.get 10
              i64.store offset=48
              local.get 1
              local.get 4
              i32.const -64
              i32.sub
              local.get 4
              i32.const 56
              i32.add
              local.get 4
              i32.const 48
              i32.add
              call $fn_870
              br 1 (;@4;)
            end
            local.get 1
            call $fn_725
          end
          local.get 4
          i32.const 140
          i32.add
          local.get 7
          call $fn_392
          local.get 4
          i32.load8_u offset=156
          br_if 0 (;@3;)
        end
      end
      local.get 0
      f32.load offset=16
      local.get 4
      i32.const 304
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9295
  ;; Public source: SkPath2DPathEffectImpl::next(SkPoint const&, int, int, SkPathBuilder*) const | src/effects/Sk2DPathEffect.cpp | match: likely
  ;; Initial table slot: 3443
  (func $fn_9295 (type 9) (param i32 i32 i32 i32 i32)
    local.get 4
    local.get 0
    i32.const 92
    i32.add
    local.get 1
    f32.load
    local.get 1
    f32.load offset=4
    call $fn_5586)
  ;; Function 9296
  ;; Public source: SkPath2DPathEffectImpl::flatten(SkWriteBuffer&) const | src/effects/Sk2DPathEffect.cpp | match: exact
  ;; Initial table slot: 3442
  (func $fn_9296 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 92
    i32.add
    local.get 1
    i32.load
    i32.load offset=100
    call_indirect (type 2))
  ;; Function 9297
  ;; Public source: SkPath2DPathEffectImpl::getTypeName() const | src/effects/Sk2DPathEffect.cpp | match: exact
  ;; Initial table slot: 3441
  (func $fn_9297 (type 1) (param i32) (result i32)
    i32.const 31528)
  ;; Function 9298
  ;; Public source: SkPath2DPathEffectImpl::getFactory() const | src/effects/Sk2DPathEffect.cpp | match: likely
  ;; Initial table slot: 3440
  (func $fn_9298 (type 1) (param i32) (result i32)
    i32.const 3423)
  ;; Function 9299
  ;; Public source: SkPath2DPathEffectImpl::~SkPath2DPathEffectImpl() | match: likely
  ;; Initial table slot: 3439
  (func $fn_9299 (type 0) (param i32)
    local.get 0
    i32.const 941308
    i32.store
    local.get 0
    i32.const 92
    i32.add
    call $fn_217
    drop
    local.get 0
    call $free)
