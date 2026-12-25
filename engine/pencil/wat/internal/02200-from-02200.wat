  ;; Function 2200
  ;; Public source: GrBufferAllocPool::~GrBufferAllocPool() | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  ;; Initial table slot: 7190, 7191, 7192, 8278
  (func $fn_2200 (type 0) (param i32)
    local.get 0
    call $fn_1270
    call $free)
  ;; Function 2201
  (func $fn_2201 (type 4) (param i32 i32 i32)
    local.get 1
    local.get 2
    i32.load
    local.get 0
    call $fn_6159
    local.get 2
    i32.load
    local.tee 1
    local.get 1
    i32.load offset=172
    i32.const 1
    i32.add
    i32.store offset=172
    local.get 0
    i32.const 24
    i32.add
    local.get 2
    call $fn_311
    drop)
  ;; Function 2202
  ;; Public source: GrTextureEffect::Sampling::Sampling(GrSurfaceProxy const&, GrSamplerState, SkRect const&, SkRect const*, SkSpan<float const, 4ul>, bool, GrCaps const&, SkPoint) | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: exact
  (func $fn_2202 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    local.get 6
    i32.store8 offset=123
    local.get 9
    local.get 5
    i32.store offset=124
    local.get 0
    i32.const 1
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store16
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48 align=4
    local.get 0
    i32.const -64
    i32.sub
    i32.const 0
    i32.store
    local.get 9
    local.get 1
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    local.tee 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 5
    i32.add
    i32.load offset=108
    i32.store offset=116
    local.get 9
    local.get 2
    i32.load offset=4
    i32.store offset=112
    local.get 9
    local.get 2
    i32.load offset=8
    i32.store offset=108
    local.get 9
    local.get 7
    i32.store offset=96
    local.get 9
    local.get 9
    i32.const 116
    i32.add
    i32.store offset=104
    local.get 9
    local.get 9
    i32.const 124
    i32.add
    i32.store offset=100
    local.get 9
    local.get 9
    i32.const 123
    i32.add
    i32.store offset=92
    block  ;; label = @1
      local.get 1
      i32.load offset=120
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 9
        i64.const -1
        i64.store offset=84 align=4
        br 1 (;@1;)
      end
      local.get 9
      i32.const 84
      i32.add
      local.get 1
      call $fn_486
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=12
        local.tee 11
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 9
          i32.const 44
          i32.add
          local.get 1
          call $fn_486
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.load offset=44
              local.tee 6
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 9
              i32.load offset=48
              local.tee 5
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              f32.load offset=8
              local.tee 15
              local.get 6
              f32.convert_i32_u
              f32.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              f32.load
              local.tee 14
              f32.const 0x0p+0 (;=0;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              local.get 15
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              f32.load offset=4
              local.tee 15
              local.get 3
              f32.load offset=12
              local.tee 14
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              f32.const 0x0p+0 (;=0;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.get 14
              local.get 5
              f32.convert_i32_u
              f32.ge
              br_if 1 (;@4;)
              drop
            end
            i32.const 1
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 1
            local.get 4
            f32.load
            local.tee 16
            local.get 4
            f32.load offset=8
            local.tee 14
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 1
            local.get 4
            f32.load offset=4
            local.tee 17
            local.get 4
            f32.load offset=12
            local.tee 18
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 3
            f32.load offset=8
            local.tee 15
            local.get 14
            f32.ge
            i32.eqz
            local.get 3
            f32.load
            local.tee 14
            local.get 16
            f32.le
            i32.eqz
            local.get 14
            local.get 15
            f32.lt
            i32.eqz
            local.get 3
            f32.load offset=4
            local.tee 15
            local.get 3
            f32.load offset=12
            local.tee 14
            f32.lt
            i32.eqz
            i32.or
            i32.or
            local.get 15
            local.get 17
            f32.le
            i32.eqz
            i32.or
            i32.or
            local.get 14
            local.get 18
            f32.ge
            i32.eqz
            i32.or
          end
          local.set 13
          block  ;; label = @4
            local.get 9
            i32.load offset=92
            i32.load8_u
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=84
            local.set 7
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load8_u
                local.tee 6
                local.tee 5
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 9
                  i32.load offset=96
                  i32.load offset=16
                  local.tee 5
                  i32.const 134217728
                  i32.and
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 9
                  i32.load offset=100
                  i32.load
                  local.tee 10
                  f32.load
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 3 (;@4;)
                  local.get 10
                  f32.load offset=4
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 3 (;@4;)
                  local.get 10
                  f32.load offset=8
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 3 (;@4;)
                  local.get 10
                  f32.load offset=12
                  f32.const 0x0p+0 (;=0;)
                  f32.eq
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
                local.get 9
                i32.load offset=96
                i32.load offset=16
                local.set 5
              end
              local.get 5
              i32.const 1
              i32.and
              i32.eqz
              local.get 7
              i32.popcnt
              i32.const 1
              i32.gt_u
              i32.and
              br_if 1 (;@4;)
              local.get 6
              i32.const 255
              i32.and
              i32.const 3
              i32.eq
              br_if 0 (;@5;)
              local.get 9
              i32.load offset=104
              i32.load
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 9
            i32.load offset=88
            local.set 7
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load8_u offset=1
                local.tee 5
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 9
                  i32.load offset=96
                  i32.load offset=16
                  local.tee 12
                  i32.const 134217728
                  i32.and
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 9
                  i32.load offset=100
                  i32.load
                  local.tee 10
                  f32.load
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 3 (;@4;)
                  local.get 10
                  f32.load offset=4
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 3 (;@4;)
                  local.get 10
                  f32.load offset=8
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 3 (;@4;)
                  local.get 10
                  f32.load offset=12
                  f32.const 0x0p+0 (;=0;)
                  f32.eq
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 5
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 10
                  br 2 (;@5;)
                end
                local.get 9
                i32.load offset=96
                i32.load offset=16
                local.set 12
              end
              i32.const 1
              local.set 10
              local.get 12
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 7
              i32.popcnt
              i32.const 1
              i32.gt_u
              br_if 1 (;@4;)
            end
            i32.const 1
            local.set 7
            local.get 10
            local.get 9
            i32.load offset=104
            i32.load
            i32.const 1
            i32.ne
            i32.and
            local.get 5
            i32.const 3
            i32.ne
            i32.and
            local.get 13
            i32.or
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 1)
          call $fn_595
          drop
        end
        local.get 9
        local.get 9
        i32.const 108
        i32.add
        i32.store offset=80
        local.get 9
        local.get 9
        i32.const 123
        i32.add
        i32.store offset=76
        local.get 9
        local.get 9
        i32.const 112
        i32.add
        i32.store offset=72
        local.get 9
        local.get 9
        i32.const 92
        i32.add
        i32.store offset=68
        local.get 3
        f32.load offset=8
        local.set 19
        local.get 3
        f32.load
        local.set 14
        i64.const 9187343244122390528
        local.set 22
        i64.const 9187343244122390528
        local.set 23
        local.get 4
        if  ;; label = @3
          local.get 4
          i64.load32_u
          local.get 4
          i64.load32_u offset=8
          i64.const 32
          i64.shl
          i64.or
          local.set 23
        end
        local.get 2
        i32.load8_u
        local.set 1
        local.get 9
        local.get 19
        f32.store offset=40
        local.get 9
        local.get 14
        f32.store offset=36
        local.get 8
        f32.load
        local.set 14
        local.get 9
        local.get 9
        i64.load offset=36 align=4
        i64.store offset=16
        local.get 9
        i32.const 44
        i32.add
        local.get 9
        i32.const 68
        i32.add
        local.get 9
        i32.load offset=84
        local.get 1
        local.get 9
        i32.const 16
        i32.add
        local.get 23
        local.get 14
        call $fn_3850
        local.get 3
        f32.load offset=12
        local.set 15
        local.get 3
        f32.load offset=4
        local.set 14
        local.get 4
        if  ;; label = @3
          local.get 4
          i64.load32_u offset=4
          local.get 4
          i64.load32_u offset=12
          i64.const 32
          i64.shl
          i64.or
          local.set 22
        end
        local.get 9
        i32.load8_u offset=64
        local.set 6
        local.get 9
        f32.load offset=60
        local.set 20
        local.get 9
        f32.load offset=56
        local.set 21
        local.get 9
        f32.load offset=52
        local.set 19
        local.get 9
        f32.load offset=48
        local.set 16
        local.get 9
        i32.load16_u offset=44
        local.set 4
        local.get 2
        i32.load8_u offset=1
        local.set 1
        local.get 9
        local.get 15
        f32.store offset=32
        local.get 9
        local.get 14
        f32.store offset=28
        local.get 8
        f32.load offset=4
        local.set 14
        local.get 9
        local.get 9
        i64.load offset=28 align=4
        i64.store offset=8
        local.get 9
        i32.const 44
        i32.add
        local.get 9
        i32.const 68
        i32.add
        local.get 9
        i32.load offset=88
        local.get 1
        local.get 9
        i32.const 8
        i32.add
        local.get 22
        local.get 14
        call $fn_3850
        local.get 9
        i32.load8_u offset=64
        local.set 5
        local.get 9
        f32.load offset=60
        local.set 17
        local.get 9
        f32.load offset=56
        local.set 18
        local.get 9
        f32.load offset=52
        local.set 15
        local.get 9
        f32.load offset=48
        local.set 14
        local.get 9
        i32.load16_u offset=44
        local.set 3
        i32.const 1
        local.set 2
        local.get 9
        i32.load offset=112
        local.set 7
        local.get 9
        i32.load offset=108
        br 1 (;@1;)
      end
      i32.const 1024
      local.get 11
      local.get 11
      i32.const 1024
      i32.ge_u
      select
      local.set 2
      i32.const 0
      local.set 3
      f32.const 0x0p+0 (;=0;)
      local.set 16
      f32.const 0x0p+0 (;=0;)
      local.set 17
      f32.const 0x0p+0 (;=0;)
      local.set 18
      f32.const 0x0p+0 (;=0;)
      local.set 15
      f32.const 0x0p+0 (;=0;)
      local.set 14
      i32.const 0
      local.set 4
      i32.const 2
      i32.const 0
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      call $fn_595
      select
    end
    local.set 1
    local.get 0
    local.get 17
    f32.store offset=48
    local.get 0
    local.get 20
    f32.store offset=44
    local.get 0
    local.get 18
    f32.store offset=40
    local.get 0
    local.get 21
    f32.store offset=36
    local.get 0
    local.get 15
    f32.store offset=32
    local.get 0
    local.get 19
    f32.store offset=28
    local.get 0
    local.get 14
    f32.store offset=24
    local.get 0
    local.get 16
    f32.store offset=20
    local.get 0
    local.get 3
    i32.store16 offset=18
    local.get 0
    local.get 4
    i32.store16 offset=16
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0
    local.get 7
    i32.store offset=4
    local.get 0
    local.get 5
    i32.store8 offset=1
    local.get 0
    local.get 6
    i32.store8
    local.get 0
    local.get 9
    i32.load offset=124
    v128.load align=4
    v128.store offset=52 align=4
    local.get 9
    i32.const 128
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2203
  (func $fn_2203 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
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
      local.get 4
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.load offset=16
        drop
        local.get 5
        i32.const 12
        i32.add
        local.get 1
        i32.load offset=4
        local.get 2
        local.get 3
        local.get 4
        call $fn_1867
        local.get 0
        local.get 5
        i32.load offset=12
        i32.store
        br 1 (;@1;)
      end
      i32.const 128
      i32.const 4096
      local.get 3
      i32.const 5
      i32.eq
      select
      local.tee 4
      local.get 2
      local.get 2
      local.get 4
      i32.lt_u
      select
      local.tee 7
      local.set 4
      local.get 5
      i64.const 0
      i64.store offset=16 align=4
      local.get 5
      local.get 5
      i32.const 16
      i32.add
      local.tee 9
      i32.store offset=12
      local.get 7
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 7
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 1
        i32.shr_u
        local.get 2
        i32.or
        local.tee 2
        i32.const 2
        i32.shr_u
        local.get 2
        i32.or
        local.tee 2
        i32.const 4
        i32.shr_u
        local.get 2
        i32.or
        local.tee 2
        i32.const 8
        i32.shr_u
        local.get 2
        i32.or
        local.tee 2
        i32.const 16
        i32.shr_u
        local.get 2
        i32.or
        i32.const 1
        i32.add
        local.set 4
      end
      local.get 4
      local.get 4
      i32.const 1
      i32.shr_u
      local.get 4
      i32.const 2
      i32.shr_u
      i32.add
      local.tee 2
      local.get 2
      local.get 7
      i32.lt_u
      select
      local.set 8
      local.get 5
      i32.const 12
      i32.add
      local.set 6
      block  ;; label = @2
        i32.const 1868404
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868404
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1868400
        call $fn_2224
        i32.store16
        i32.const 1868404
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1868400
      i32.load16_u
      local.set 7
      local.get 6
      i32.load
      local.tee 4
      local.get 6
      i32.const 4
      i32.add
      local.tee 2
      i32.ne
      if  ;; label = @2
        local.get 4
        call $free_if_nonzero_208
      end
      local.get 6
      local.get 2
      i32.store
      local.get 6
      local.get 8
      i32.store offset=16
      local.get 6
      local.get 3
      i32.store offset=12
      local.get 6
      local.get 7
      i32.const 131072
      i32.or
      i32.store offset=8
      local.get 6
      local.get 6
      i32.const 8
      i32.add
      i32.const 12
      i32.const 0
      call $fn_250
      i32.store offset=4
      local.get 1
      i32.load
      local.get 6
      call $fn_2165
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.load offset=16
        drop
        local.get 5
        i32.const 8
        i32.add
        local.get 1
        i32.load offset=4
        local.get 8
        local.get 3
        i32.const 0
        call $fn_1867
        local.get 5
        i32.load offset=8
        local.set 4
      end
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 4
      i32.store
      local.get 5
      i32.load offset=12
      local.tee 0
      local.get 9
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2204
  ;; Public source: GrColorInfo::operator=(GrColorInfo const&) | src/gpu/ganesh/GrColorInfo.cpp | match: likely
  (func $fn_2204 (type 2) (param i32 i32)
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
      block  ;; label = @2
        local.get 2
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
      local.get 1
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.load offset=4
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=4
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
    local.get 0
    local.get 1
    i64.load offset=8 align=4
    i64.store offset=8 align=4)
  ;; Function 2205
  ;; Public source: GrColorSpaceXform::XformKey(GrColorSpaceXform const*) | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  (func $fn_2205 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load8_u offset=8
    local.get 0
    i32.load8_u offset=9
    local.tee 2
    i32.const 1
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=10
    i32.const 5
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=11
    i32.const 2
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=12
    i32.const 6
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=13
    local.tee 3
    i32.const 3
    i32.shl
    i32.or
    local.get 0
    i32.load8_u offset=14
    i32.const 4
    i32.shl
    i32.or
    i32.const 255
    i32.and
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          i32.const 0
          i32.const 0
          call $fn_603
          i32.const 8
          i32.shl
          local.get 1
          i32.or
          local.set 1
          local.get 0
          i32.load8_u offset=13
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 3
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 44
      i32.add
      i32.const 0
      i32.const 0
      call $fn_603
      i32.const 16
      i32.shl
      local.get 1
      i32.or
      local.set 1
    end
    local.get 1)
  ;; Function 2206
  (func $fn_2206 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.const 12
      i32.add
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_428
      local.tee 1
      i32.load8_u offset=1
      i32.const 1
      i32.shl
      local.get 1
      i32.load8_u
      i32.or
      local.get 1
      i32.load8_u offset=2
      i32.const 5
      i32.shl
      i32.or
      local.get 1
      i32.load8_u offset=3
      i32.const 2
      i32.shl
      i32.or
      local.get 1
      i32.load8_u offset=4
      i32.const 6
      i32.shl
      i32.or
      local.get 1
      i32.load8_u offset=5
      i32.const 3
      i32.shl
      i32.or
      local.get 1
      i32.load8_u offset=6
      i32.const 4
      i32.shl
      i32.or
      i32.const 255
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      i32.const 140
      call $allocate_or_abort_207
      local.tee 3
      i32.const 1
      i32.store offset=4
      local.get 3
      i32.const 1837824
      i32.store
      local.get 3
      i32.const 8
      i32.add
      local.get 1
      i32.const 132
      memory.copy
    end
    local.get 0
    local.get 3
    i32.store
    local.get 5
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 2207
  ;; Public source: GrFragmentProcessor::Rect(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, GrClipEdgeType, SkRect) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: likely
  (func $fn_2207 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 f32 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        i32.const 1868512
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868512
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 0
        i32.store8 offset=14
        local.get 3
        i32.const 0
        i32.store8 offset=23
        local.get 3
        i32.const 0
        i32.store16 offset=12
        local.get 3
        i32.const 0
        i32.store8 offset=39
        local.get 3
        i64.const 0
        i64.store offset=15 align=1
        local.get 3
        local.get 3
        i32.load offset=19 align=1
        i32.store offset=32 align=1
        local.get 3
        i32.const 0
        i32.store16 offset=37 align=1
        local.get 3
        i32.const 0
        i32.store8 offset=24
        local.get 3
        local.get 3
        i64.load offset=12 align=2
        i64.store offset=25 align=1
        local.get 3
        i64.const 0
        i64.store offset=40
        local.get 3
        i32.const 1
        i32.store8 offset=36
        local.get 3
        i32.const 56
        i32.add
        local.get 3
        i32.const 52
        i32.add
        i32.const 14048
        call $fn_236
        local.tee 4
        local.get 3
        i32.const 24
        i32.add
        call $fn_460
        local.get 4
        call $fn_209
        drop
        local.get 3
        i32.load offset=56
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const 0
        i32.store offset=56
        local.get 3
        i32.const 60
        i32.add
        call $fn_209
        drop
        block  ;; label = @3
          local.get 3
          i32.load offset=56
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
        i32.const 1868508
        local.get 5
        i32.store
        i32.const 1868512
        i32.const 257
        i32.store16 align=1
      end
      local.get 2
      f32.load
      local.set 6
      block (result v128)  ;; label = @2
        local.get 1
        i32.const -3
        i32.and
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.get 6
          f32x4.splat
          local.get 2
          v128.load64_zero offset=4 align=4
          i8x16.shuffle 0 1 2 3 16 17 18 19 20 21 22 23 0 1 2 3
          v128.load32_lane 3
          v128.const i32x4 0xbf000000 0xbf000000 0x3f000000 0x3f000000
          f32x4.add
          br 1 (;@2;)
        end
        local.get 2
        i32.const 12
        i32.add
        local.get 6
        f32x4.splat
        local.get 2
        v128.load64_zero offset=4 align=4
        i8x16.shuffle 0 1 2 3 16 17 18 19 20 21 22 23 0 1 2 3
        v128.load32_lane 3
      end
      local.set 7
      i32.const 1868508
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
      local.get 3
      local.get 2
      i32.store offset=24
      local.get 3
      i32.const 24
      i32.add
      i32.const 31910
      i32.const 1
      call $fn_447
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.load offset=24
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=52
      local.get 2
      i32.const 72
      i32.add
      i32.add
      i32.const 1
      i32.store8
      local.get 2
      local.get 7
      v128.store offset=76 align=1
      local.get 2
      local.get 1
      i32.store offset=72 align=1
      local.get 2
      local.get 0
      i32.const 13
      i32.const 0
      call $fn_766
      local.get 3
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    local.get 3
    i32.const 219
    i32.store offset=4
    local.get 3
    i32.const 56062
    i32.store
    local.get 3
    local.get 3
    i32.load offset=60
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 3
    call $fn_231
    unreachable)
  ;; Function 2208
  ;; Public source: GrFragmentProcessor::ModulateRGBA(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, SkRGBA4f<(SkAlphaType)2> const&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  (func $fn_2208 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    v128.load align=4
    v128.store align=8
    local.get 2
    call $fn_1613
    local.get 0
    i32.const 13
    i32.const 0
    call $fn_766
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2209
  ;; Public source: GrFragmentProcessor::isEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  (func $fn_2209 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 1
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=36
        local.get 1
        i32.load offset=36
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=40
        local.get 1
        i32.load8_u offset=40
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        local.tee 3
        local.get 1
        i32.load offset=20
        i32.ne
        br_if 0 (;@2;)
        i32.const 1
        local.set 2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          local.get 1
          i32.load offset=20
          i32.ge_s
          br_if 2 (;@1;)
          i32.const 0
          local.set 2
          local.get 4
          i32.const 2
          i32.shl
          local.tee 5
          local.get 0
          i32.load offset=16
          i32.add
          i32.load
          local.tee 6
          i32.const 0
          i32.ne
          local.get 1
          i32.load offset=16
          local.get 5
          i32.add
          i32.load
          local.tee 5
          i32.const 0
          i32.ne
          i32.xor
          br_if 1 (;@2;)
          local.get 6
          if  ;; label = @4
            local.get 6
            local.get 5
            call $fn_2209
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=20
            local.set 3
          end
          i32.const 1
          local.set 2
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 3
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 2
      return
    end
    unreachable)
  ;; Function 2210
  ;; Public source: SkSL::write_stringstream(SkSL::StringStream const&, SkSL::OutputStream&) | src/sksl/SkSLUtil.cpp | match: exact
  (func $fn_2210 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    local.get 0
    call $fn_993
    local.tee 2
    i32.load
    local.get 2
    local.get 2
    i32.load8_s offset=11
    i32.const 0
    i32.lt_s
    select
    local.get 0
    call $fn_993
    local.tee 0
    i32.load offset=4
    local.get 0
    i32.load8_s offset=11
    local.tee 0
    local.get 0
    i32.const 0
    i32.lt_s
    select
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4))
  ;; Function 2211
  ;; Public source: skia_private::THashMap<SkSL::Variable const*, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, SkGoodHash>::set(SkSL::Variable const*, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  (func $fn_2211 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 2
    i32.load offset=4
    local.set 12
    local.get 2
    i32.load
    local.set 9
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.load offset=8
    local.set 10
    local.get 2
    i32.const 0
    i32.store offset=8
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
      local.set 13
      local.get 0
      i32.const 4
      local.get 4
      i32.const 1
      i32.shl
      local.get 4
      i32.const 0
      i32.le_s
      select
      local.tee 5
      i32.store offset=4
      local.get 0
      i32.load offset=8
      local.set 6
      i32.const -1
      i32.const -1
      local.get 5
      i64.extend_i32_u
      i64.const 20
      i64.mul
      local.tee 18
      i32.wrap_i64
      local.tee 2
      i32.const 4
      i32.add
      local.tee 4
      local.get 2
      local.get 4
      i32.gt_u
      select
      local.get 18
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      select
      call $allocate_or_abort_207
      local.tee 2
      local.get 5
      i32.store
      local.get 2
      i32.const 4
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.set 2
        local.get 5
        i32.const 20
        i32.mul
        local.tee 5
        i32.const 20
        i32.sub
        local.tee 7
        i32.const 20
        i32.div_u
        local.tee 8
        i32.const 7
        i32.and
        i32.const 7
        i32.ne
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.add
          i32.const 7
          i32.and
          local.set 8
          loop  ;; label = @4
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
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 140
        i32.lt_u
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        i32.add
        local.set 3
        loop  ;; label = @3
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
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 4
      i32.store offset=8
      i32.const 0
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 13
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 6
              local.get 2
              i32.const 20
              i32.mul
              i32.add
              local.tee 4
              i32.load
              if  ;; label = @6
                block  ;; label = @7
                  i32.const 0
                  local.set 14
                  local.get 0
                  i32.load offset=4
                  local.tee 8
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 4
                  i32.load offset=4
                  local.tee 5
                  i32.const 16
                  i32.shr_u
                  local.get 5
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
                  local.tee 11
                  local.get 8
                  i32.const 1
                  i32.sub
                  i32.and
                  local.set 7
                  local.get 0
                  i32.load offset=8
                  local.set 15
                  loop  ;; label = @8
                    local.get 15
                    local.get 7
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 3
                    i32.load
                    local.tee 16
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      local.get 5
                      i32.store offset=4
                      local.get 3
                      local.get 4
                      i32.load offset=16
                      i32.store offset=16
                      local.get 3
                      local.get 4
                      i64.load offset=8 align=4
                      i64.store offset=8 align=4
                      local.get 4
                      i32.const 0
                      i32.store offset=16
                      local.get 4
                      i64.const 0
                      i64.store offset=8 align=4
                      local.get 3
                      local.get 11
                      i32.store
                      local.get 0
                      local.get 0
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                      br 2 (;@7;)
                    end
                    block  ;; label = @9
                      local.get 11
                      local.get 16
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=4
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 3
                      i32.load8_s offset=19
                      i32.const 0
                      i32.lt_s
                      if (result i32)  ;; label = @10
                        local.get 3
                        i32.load offset=16
                        drop
                        local.get 3
                        i32.load offset=8
                        call $free
                        local.get 4
                        i32.load offset=4
                      else
                        local.get 5
                      end
                      i32.store offset=4
                      local.get 3
                      i32.const 0
                      i32.store
                      local.get 3
                      local.get 4
                      i32.load offset=16
                      i32.store offset=16
                      local.get 3
                      local.get 4
                      i64.load offset=8 align=4
                      i64.store offset=8 align=4
                      local.get 4
                      i32.const 0
                      i32.store offset=16
                      local.get 4
                      i64.const 0
                      i64.store offset=8 align=4
                      local.get 3
                      local.get 11
                      i32.store
                      br 2 (;@7;)
                    end
                    local.get 7
                    local.get 8
                    i32.const 0
                    local.get 7
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.set 7
                    local.get 14
                    i32.const 1
                    i32.add
                    local.tee 14
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
              end
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 13
              i32.ne
              br_if 0 (;@5;)
              br 2 (;@3;)
            end
            unreachable
          end
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 6
        i32.const 4
        i32.sub
        local.tee 4
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 6
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 20
            i32.sub
            local.tee 2
            i32.load
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.sub
              i32.load8_s
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 3
                i32.const 4
                i32.sub
                i32.load
                drop
                local.get 3
                i32.const 12
                i32.sub
                i32.load
                call $free
              end
              local.get 2
              i32.const 0
              i32.store
            end
            local.get 2
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        call $free
      end
      local.get 0
      i32.load offset=4
      local.set 4
    end
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 1
        local.get 1
        i32.const 16
        i32.shr_u
        local.get 1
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
        local.get 4
        i32.const 1
        i32.sub
        i32.and
        local.set 2
        local.get 0
        i32.load offset=8
        local.set 5
        loop  ;; label = @3
          local.get 5
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          local.tee 3
          i32.load
          local.tee 7
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 10
            i32.store offset=16
            local.get 3
            local.get 12
            i32.store offset=12
            local.get 3
            local.get 9
            i32.store offset=8
            local.get 3
            local.get 1
            i32.store offset=4
            local.get 3
            local.get 6
            i32.store
            local.get 0
            local.get 0
            i32.load
            i32.const 1
            i32.add
            i32.store
            local.get 3
            i32.const 4
            i32.add
            local.set 2
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 6
            local.get 7
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            local.get 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load8_s offset=19
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=16
              drop
              local.get 3
              i32.load offset=8
              call $free
            end
            local.get 3
            i32.const 4
            i32.add
            local.set 2
            local.get 3
            local.get 10
            i32.store offset=16
            local.get 3
            local.get 12
            i32.store offset=12
            local.get 3
            local.get 9
            i32.store offset=8
            local.get 3
            local.get 1
            i32.store offset=4
            local.get 3
            local.get 6
            i32.store
            br 3 (;@1;)
          end
          local.get 2
          local.get 4
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 2
          local.get 17
          i32.const 1
          i32.add
          local.tee 17
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
      local.get 10
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 9
      call $free
    end
    local.get 2
    i32.const 4
    i32.add)
  ;; Function 2212
  ;; Public source: SkSL::PipelineStage::PipelineStageCodeGenerator::typedVariable(SkSL::Type const&, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  (func $fn_2212 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    local.get 2
    i32.load
    i32.load offset=112
    call_indirect (type 1)
    if (result i32)  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=40
      call_indirect (type 1)
    else
      local.get 2
    end
    call $fn_2213
    local.get 0
    i32.const 32
    call $fn_442
    local.get 0
    local.get 3
    i32.load
    local.get 3
    i32.load offset=4
    call $fn_212
    drop
    block  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=112
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.add
      local.tee 1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      call $fn_383
      local.get 4
      local.get 1
      i32.const 70310
      i32.const 1
      call $fn_260
      local.tee 1
      i32.load offset=8
      i32.store offset=24
      local.get 4
      local.get 1
      i64.load align=4
      i64.store offset=16
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 4
      local.get 4
      i32.const 16
      i32.add
      i32.const 70302
      i32.const 1
      call $fn_212
      local.tee 1
      i32.load offset=8
      i32.store offset=40
      local.get 4
      local.get 1
      i64.load align=4
      i64.store offset=32
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 0
      local.get 4
      i32.load offset=32
      local.get 4
      i32.const 32
      i32.add
      local.get 4
      i32.load8_s offset=43
      local.tee 0
      i32.const 0
      i32.lt_s
      local.tee 1
      select
      local.get 4
      i32.load offset=36
      local.get 0
      local.get 1
      select
      call $fn_212
      drop
      local.get 4
      i32.load8_s offset=43
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.load offset=40
        drop
        local.get 4
        i32.load offset=32
        call $free
      end
      local.get 4
      i32.load8_s offset=27
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.load offset=24
        drop
        local.get 4
        i32.load offset=16
        call $free
      end
      local.get 4
      i32.load8_s offset=15
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=12
      drop
      local.get 4
      i32.load offset=4
      call $free
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2213
  ;; Public source: SkSL::PipelineStage::PipelineStageCodeGenerator::typeName(SkSL::Type const&) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  (func $fn_2213 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=100
        call_indirect (type 1)
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=112
        call_indirect (type 1)
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          local.get 3
          i32.load
          i32.load offset=40
          call_indirect (type 1)
          call $fn_2213
          local.get 0
          i32.const 91
          call $fn_442
          local.get 4
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          local.get 3
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          call $fn_383
          local.get 0
          local.get 4
          i32.load offset=4
          local.get 1
          local.get 4
          i32.load8_s offset=15
          local.tee 1
          i32.const 0
          i32.lt_s
          local.tee 2
          select
          local.get 4
          i32.load offset=8
          local.get 1
          local.get 2
          select
          call $fn_212
          drop
          local.get 4
          i32.load8_s offset=15
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=12
            drop
            local.get 4
            i32.load offset=4
            call $free
          end
          local.get 0
          i32.const 93
          call $fn_442
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=68
                  local.tee 6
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
                  local.tee 7
                  local.get 6
                  i32.const 1
                  i32.sub
                  i32.and
                  local.set 2
                  local.get 1
                  i32.load offset=72
                  local.set 8
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 8
                    local.get 2
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 5
                    i32.load
                    local.tee 9
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 7
                    local.get 9
                    i32.eq
                    if  ;; label = @9
                      local.get 5
                      i32.load offset=4
                      local.get 3
                      i32.eq
                      br_if 3 (;@6;)
                    end
                    local.get 2
                    local.get 6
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
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i64.load offset=12 align=4
                local.tee 10
                i64.const 9223372002495037440
                i64.ge_u
                br_if 5 (;@1;)
                local.get 10
                i64.const 32
                i64.shr_u
                local.tee 11
                i32.wrap_i64
                local.set 2
                local.get 10
                i64.const 47244640256
                i64.lt_u
                br_if 1 (;@5;)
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
                br 2 (;@4;)
              end
              local.get 5
              i32.load8_s offset=19
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 0
                local.get 5
                i64.load offset=8 align=4
                i64.store align=4
                local.get 0
                local.get 5
                i32.load offset=16
                i32.store offset=8
                br 4 (;@2;)
              end
              local.get 0
              local.get 5
              i32.load offset=8
              local.get 5
              i32.load offset=12
              call $fn_612
              br 3 (;@2;)
            end
            local.get 0
            local.get 11
            i64.store8 offset=11
            local.get 10
            i64.const 4294967296
            i64.lt_u
            br_if 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 10
          i32.wrap_i64
          local.get 2
          memory.copy
        end
        local.get 0
        local.get 2
        i32.add
        i32.const 0
        i32.store8
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 2214
  ;; Public source: skia_private::THashTable<skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair, SkSL::FunctionDeclaration const*, skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair>::Slot::emplace(skia_private::THashMap<SkSL::FunctionDeclaration const*, skia_private::TArray<skia_private::THashMap<SkSL::Variable const*, SkSL::Expression const*, SkGoodHash>, false>, SkGoodHash>::Pair&&, unsigned int) | src/sksl/analysis/SkSLSpecialization.cpp | match: exact
  (func $fn_2214 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 3
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 7
        local.get 3
        i32.const 12
        i32.mul
        i32.add
        local.set 10
        loop  ;; label = @3
          local.get 7
          i32.load offset=8
          local.set 8
          local.get 7
          i32.const 0
          i32.store offset=8
          local.get 8
          if  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.const 4
              i32.sub
              local.tee 11
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              local.get 3
              i32.const 12
              i32.mul
              local.tee 5
              i32.add
              local.set 3
              local.get 5
              i32.const 12
              i32.sub
              local.tee 5
              i32.const 12
              i32.div_u
              local.set 6
              local.get 5
              i32.const 36
              i32.ge_u
              if  ;; label = @6
                local.get 3
                i32.const 48
                i32.sub
                local.set 12
                local.get 3
                i32.const 36
                i32.sub
                local.set 13
                local.get 3
                i32.const 24
                i32.sub
                local.set 14
                local.get 3
                i32.const 12
                i32.sub
                local.set 15
                local.get 3
                local.get 6
                i32.const 1
                i32.add
                local.tee 16
                i32.const 1073741820
                i32.and
                local.tee 9
                i32.const -12
                i32.mul
                i32.add
                local.set 3
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 12
                  local.get 5
                  i32.const -12
                  i32.mul
                  local.tee 6
                  i32.add
                  local.tee 17
                  local.get 6
                  local.get 13
                  i32.add
                  local.tee 18
                  local.get 6
                  local.get 14
                  i32.add
                  local.tee 19
                  local.get 6
                  local.get 15
                  i32.add
                  local.tee 6
                  v128.load32_zero
                  v128.load32_lane 1
                  v128.load32_lane 2
                  v128.load32_lane 3
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.ne
                  local.tee 20
                  i32x4.extract_lane 0
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 6
                    i32.const 0
                    i32.store
                  end
                  local.get 20
                  i32x4.extract_lane 1
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 19
                    i32.const 0
                    i32.store
                  end
                  local.get 20
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 18
                    i32.const 0
                    i32.store
                  end
                  local.get 20
                  i32x4.extract_lane 3
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 17
                    i32.const 0
                    i32.store
                  end
                  local.get 5
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 9
                local.get 16
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 3
                i32.const 12
                i32.sub
                local.tee 3
                i32.load
                if  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.store
                end
                local.get 3
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 11
            call $free
          end
          local.get 7
          i32.const 12
          i32.add
          local.tee 7
          local.get 10
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load8_u offset=16
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 1
    i32.load
    local.set 3
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    local.get 3
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=12
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.set 3
        local.get 0
        local.get 1
        i32.load offset=4
        i32.store offset=8
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=16
        local.get 1
        i32.const 1
        i32.store offset=12
        local.get 1
        i32.const 0
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.set 3
      local.get 4
      i64.const 357913941
      i64.store offset=24
      local.get 4
      i32.const 12
      i32.store offset=16
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 16
      i32.add
      local.get 3
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 4
      i32.load offset=12
      local.set 7
      local.get 0
      local.get 4
      i32.load offset=8
      local.tee 8
      i32.store offset=8
      local.get 0
      local.get 3
      i32.store offset=12
      local.get 0
      local.get 7
      i32.const 12
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=16
      local.get 1
      i32.const 4
      i32.add
      local.get 8
      call $fn_2825
    end
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=12
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 2
    i32.store
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2215
  ;; Public source: GrGLSLProgramBuilder::fragmentProcessorHasCoordsParam(GrFragmentProcessor const*) const | src/gpu/ganesh/glsl/GrGLSLProgramBuilder.cpp | match: exact
  (func $fn_2215 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=712
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 1540483477
          i32.mul
          local.tee 2
          i32.const 24
          i32.shr_u
          local.get 2
          i32.xor
          i32.const 1540483477
          i32.mul
          i32.const 1866966612
          i32.xor
          local.tee 2
          i32.const 13
          i32.shr_u
          local.get 2
          i32.xor
          i32.const 1540483477
          i32.mul
          local.tee 2
          i32.const 15
          i32.shr_u
          local.get 2
          i32.xor
          local.set 2
          local.get 0
          i32.load offset=708
          block (result i32)  ;; label = @4
            local.get 3
            i32.const 1
            i32.sub
            local.get 2
            i32.and
            local.get 3
            i32.popcnt
            local.tee 4
            i32.const 1
            i32.le_u
            br_if 0 (;@4;)
            drop
            local.get 2
            local.get 2
            local.get 3
            i32.lt_u
            br_if 0 (;@4;)
            drop
            local.get 2
            local.get 3
            i32.rem_u
          end
          local.tee 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.sub
            local.set 3
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=4
                local.tee 4
                local.get 2
                i32.ne
                if  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.and
                  local.get 5
                  i32.eq
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 0
                i32.load offset=8
                local.get 1
                i32.eq
                br_if 4 (;@2;)
              end
              local.get 0
              i32.load
              local.tee 0
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 4
              local.get 2
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.le_u
                if (result i32)  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.rem_u
                else
                  local.get 4
                end
                local.get 5
                i32.eq
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 0
              i32.load offset=8
              local.get 1
              i32.eq
              br_if 3 (;@2;)
            end
            local.get 0
            i32.load
            local.tee 0
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load8_u offset=32
        i32.const 24
        i32.and
        i32.const 0
        i32.ne
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=36
    end
    i32.const 1
    i32.and)
  ;; Function 2216
  ;; Public source: GrPorterDuffXPFactory::Get(SkBlendMode) | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: close
  (func $fn_2216 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 15
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.const 359
      i32.store offset=4
      local.get 1
      i32.const 43526
      i32.store
      i32.const 125115
      local.get 1
      call $fn_231
      unreachable
    end
    local.get 0
    i32.const 2
    i32.shl
    i32.const 1836772
    i32.add
    i32.load
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2217
  ;; Public source: skgpu::Swizzle::apply(SkRasterPipeline*) const | src/gpu/Swizzle.cpp | match: likely
  (func $fn_2217 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load16_u
                local.tee 0
                i32.const 21007
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  i32.const 12306
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 0
                  i32.const 12816
                  i32.eq
                  br_if 5 (;@2;)
                  local.get 0
                  i32.const 20498
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 1
                  i32.const 11
                  i32.const 0
                  call $via_image_encode_to_bytes_227
                  local.get 1
                  i32.const 8
                  i32.const 0
                  call $via_image_encode_to_bytes_227
                  return
                end
                local.get 0
                i32.const 21008
                i32.eq
                br_if 2 (;@4;)
                local.get 0
                i32.const 21299
                i32.eq
                br_if 1 (;@5;)
                local.get 0
                i32.const 21571
                i32.ne
                br_if 3 (;@3;)
                local.get 1
                i32.const 41
                i32.const 0
                call $via_image_encode_to_bytes_227
                return
              end
              local.get 1
              i32.const 11
              i32.const 0
              call $via_image_encode_to_bytes_227
              return
            end
            local.get 1
            i32.const 39
            i32.const 0
            call $via_image_encode_to_bytes_227
            return
          end
          local.get 1
          i32.const 8
          i32.const 0
          call $via_image_encode_to_bytes_227
          return
        end
        local.get 0
        i32.const 15
        i32.and
        local.tee 2
        i32.const 6
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 4
        i32.shr_u
        i32.const 15
        i32.and
        local.tee 3
        i32.const 6
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 8
        i32.shr_u
        i32.const 15
        i32.and
        local.tee 4
        i32.const 6
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 24576
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 99
        local.get 0
        i32.const 10
        i32.shr_u
        i32.const 60
        i32.and
        i32.const 859120
        i32.add
        i32.load
        local.get 4
        i32.const 2
        i32.shl
        i32.const 859072
        i32.add
        i32.load
        local.get 3
        i32.const 2
        i32.shl
        i32.const 859096
        i32.add
        i32.load
        local.get 2
        i32.const 2
        i32.shl
        i32.const 859048
        i32.add
        i32.load
        i32.or
        i32.or
        i32.or
        call $via_image_encode_to_bytes_227
      end
      return
    end
    unreachable)
  ;; Function 2218
  (func $fn_2218 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load16_u offset=8
    local.set 1
    i32.const 4
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.const 12
      i32.shr_u
      local.set 2
      br 0 (;@1;)
    end
    i32.const 64
    local.set 3
    local.get 1
    i32.const 12
    i32.shr_u
    i32.const 4
    i32.shl
    i32.const 240
    i32.and
    local.set 3
    i32.const 1024
    local.set 4
    local.get 1
    i32.const 12
    i32.shr_u
    i32.const 8
    i32.shl
    i32.const 3840
    i32.and
    local.set 4
    i32.const 16384
    local.set 5
    local.get 1
    i32.const -4096
    i32.and
    local.set 5
    local.get 0
    local.get 2
    local.get 3
    i32.or
    local.get 4
    i32.or
    local.get 5
    i32.or
    i32.store16 offset=8)
  ;; Function 2219
  ;; Public source: GrGpu::writePixels(GrSurface*, SkIRect, GrColorType, GrColorType, GrMipLevel const*, int, bool) | src/gpu/ganesh/GrGpu.cpp | match: exact
  (func $fn_2219 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i64 i64 i64 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=148
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            br_table 3 (;@1;) 0 (;@4;) 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
          local.tee 11
          i64.extend_i32_s
          local.get 2
          i32.load
          local.tee 14
          i64.extend_i32_s
          i64.sub
          local.tee 8
          i64.const 0
          i64.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=12
          local.tee 12
          i64.extend_i32_s
          local.get 2
          i32.load offset=4
          local.tee 15
          i64.extend_i32_s
          i64.sub
          local.tee 9
          i64.const 0
          i64.le_s
          br_if 2 (;@1;)
          local.get 8
          local.get 9
          i64.or
          i64.const 2147483647
          i64.gt_u
          br_if 2 (;@1;)
          local.get 11
          local.get 1
          i64.load offset=140 align=4
          local.tee 8
          i32.wrap_i64
          i32.gt_s
          br_if 2 (;@1;)
          local.get 14
          local.get 15
          i32.or
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 8
          i64.const 32
          i64.shr_s
          local.tee 9
          i64.const 0
          i64.le_s
          br_if 2 (;@1;)
          local.get 8
          i64.extend32_s
          local.tee 10
          i64.const 0
          i64.le_s
          br_if 2 (;@1;)
          local.get 9
          local.get 10
          i64.or
          i64.const 2147483647
          i64.gt_u
          br_if 2 (;@1;)
          local.get 12
          local.get 8
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.le_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        v128.load align=4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        local.get 1
        i64.load offset=140 align=4
        local.tee 8
        i32.wrap_i64
        local.tee 11
        i32x4.replace_lane 2
        local.get 8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 12
        i32x4.replace_lane 3
        i32x4.ne
        v128.any_true
        br_if 1 (;@1;)
      end
      local.get 11
      local.get 14
      i32.sub
      local.get 12
      local.get 15
      i32.sub
      local.get 4
      local.get 5
      local.get 6
      local.get 0
      i32.load offset=8
      call $fn_3920
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 16
      if  ;; label = @2
        local.get 0
        local.get 16
        local.get 0
        i32.load
        i32.load offset=152
        call_indirect (type 2)
        local.get 0
        i32.const 0
        i32.store offset=12
      end
      local.get 0
      i32.load
      i32.load offset=196
      local.set 16
      local.get 13
      local.get 2
      v128.load align=4
      v128.store align=8
      local.get 0
      local.get 1
      local.get 13
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 7
      local.get 16
      call_indirect (type 15)
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 17
      local.get 11
      i64.extend_i32_s
      local.get 14
      i64.extend_i32_s
      i64.sub
      local.tee 8
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 12
      i64.extend_i32_s
      local.get 15
      i64.extend_i32_s
      i64.sub
      local.tee 9
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 8
      local.get 9
      i64.or
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store offset=8
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.const 2
      i32.store offset=8
    end
    local.get 13
    i32.const 16
    i32.add
    global.set 0
    local.get 17)
  ;; Function 2220
  ;; Initial table slot: 6866
  (func $fn_2220 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1835188
    i32.store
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 2221
  ;; Public source: SkChopCubicAtYExtrema(SkPoint const*, SkPoint*) | src/core/SkGeometry.cpp | match: exact
  (func $fn_2221 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    local.get 1
    local.get 5
    i32.const 8
    i32.add
    local.tee 6
    local.get 0
    f32.load offset=28
    local.get 0
    f32.load offset=4
    local.tee 4
    f32.sub
    local.get 0
    f32.load offset=12
    local.tee 2
    local.get 0
    f32.load offset=20
    local.tee 3
    f32.sub
    f32.const 0x1.8p+1 (;=3;)
    f32.mul
    f32.add
    local.get 3
    local.get 4
    local.get 2
    f32.sub
    local.get 2
    f32.sub
    f32.add
    local.tee 3
    local.get 3
    f32.add
    local.get 2
    local.get 4
    f32.sub
    local.get 6
    call $fn_711
    local.tee 0
    call $fn_2241
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      f32.load offset=28
      local.tee 2
      f32.store offset=36
      local.get 1
      local.get 2
      f32.store offset=20
      local.get 0
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      f32.load offset=52
      local.tee 2
      f32.store offset=60
      local.get 1
      local.get 2
      f32.store offset=44
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2222
  ;; Initial table slot: 8729, 8731, 8877, 8881
  (func $fn_2222 (type 1) (param i32) (result i32)
    unreachable)
  ;; Function 2223
  (func $fn_2223 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i64 i32)
    block  ;; label = @1
      i32.const 1868396
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868396
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868394
      call $fn_2224
      i32.store16
      i32.const 1868396
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 58)
    local.set 8
    i32.const 1868394
    i32.load16_u
    local.set 0
    local.get 7
    i32.load
    local.tee 1
    local.get 7
    i32.const 4
    i32.add
    local.tee 9
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 7
    local.get 9
    i32.store
    local.get 7
    local.get 0
    i32.const 327680
    i32.or
    i32.store offset=8
    local.get 7
    local.get 2
    i32.load
    i32.store offset=12
    local.get 2
    i32.load offset=4
    local.set 0
    local.get 7
    local.get 4
    i32.const 3
    i32.shl
    i32.const 4
    i32.const 0
    local.get 3
    select
    i32.or
    local.get 5
    i32.or
    i32.const 2
    i32.const 0
    local.get 6
    select
    i32.or
    i32.store offset=28
    local.get 7
    local.get 8
    i64.const 32
    i64.shr_u
    i64.store32 offset=24
    local.get 7
    local.get 8
    i64.store32 offset=20
    local.get 7
    local.get 0
    i32.store offset=16
    local.get 7
    local.get 7
    i32.const 8
    i32.add
    i32.const 24
    i32.const 0
    call $fn_250
    i32.store offset=4)
  ;; Function 2224
  ;; Public source: skgpu::ScratchKey::GenerateResourceType() | src/gpu/ResourceKey.cpp | match: likely
  (func $fn_2224 (type 19) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i32.const 1835072
    i32.const 1
    i32.atomic.rmw.add
    local.tee 1
    i32.const 65536
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 21
      i32.store offset=4
      local.get 0
      i32.const 43000
      i32.store
      i32.const 121522
      local.get 0
      call $fn_231
      unreachable
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 1
    i32.const 65535
    i32.and)
  ;; Function 2225
  ;; Public source: GrCaps::getFallbackColorTypeAndFormat(GrColorType, int) const | src/gpu/ganesh/GrCaps.cpp | match: exact
  (func $fn_2225 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 4
          i32.const 8
          i32.add
          local.tee 5
          local.get 1
          local.get 2
          i32.const 1
          call $fn_553
          local.get 4
          i32.load8_u offset=104
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 5
            local.get 3
            local.get 1
            i32.load
            i32.load offset=32
            call_indirect (type 5)
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            i32.const 19
            i32.gt_u
            br_if 0 (;@4;)
            i32.const 1007375
            local.get 2
            i32.shr_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 2
            i32.shl
            i32.const 858040
            i32.add
            i32.load
            local.set 2
            local.get 4
            i32.const 8
            i32.add
            local.tee 5
            i32.load8_u offset=80
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              local.get 5
              i32.load
              i32.load
              call_indirect (type 1)
              drop
            end
            local.get 5
            i32.const 0
            i32.store8 offset=80
            br 1 (;@3;)
          end
        end
        local.get 4
        i32.const 8
        i32.add
        local.tee 1
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 1
        i32.const 0
        i32.store8 offset=80
        local.get 1
        i32.const 0
        i32.store8 offset=96
        local.get 1
        i64.const 5
        i64.store offset=88
        local.get 1
        i32.const 0
        i32.store8 offset=80
        local.get 0
        i32.const 0
        i32.store
        local.get 0
        i32.const 8
        i32.add
        local.get 1
        call $fn_841
        drop
        local.get 1
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 1
        i32.const 0
        i32.store8 offset=80
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store
      local.get 0
      i32.const 8
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.tee 0
      call $fn_841
      drop
      local.get 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 0
      i32.const 0
      i32.store8 offset=80
    end
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2226
  ;; Public source: GrCaps::supportedReadPixelsColorType(GrColorType, GrBackendFormat const&, GrColorType) const | src/gpu/ganesh/GrCaps.cpp | match: exact
  (func $fn_2226 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 1
    i32.load
    i32.load offset=116
    call_indirect (type 9)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load
              local.tee 1
              br_table 4 (;@1;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 2 (;@3;) 4 (;@1;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 4 (;@1;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 4 (;@1;) 4 (;@1;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 4 (;@1;) 1 (;@4;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 0 (;@5;)
            end
            unreachable
          end
          local.get 1
          i32.const 5
          i32.sub
          br_table 1 (;@2;) 1 (;@2;) 1 (;@2;) 2 (;@1;) 1 (;@2;) 1 (;@2;) 1 (;@2;) 1 (;@2;) 1 (;@2;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 1 (;@2;) 2 (;@1;) 1 (;@2;) 2 (;@1;) 1 (;@2;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        i32.const 0
        i32.store offset=4
      end
      i32.const 1
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.const 3
          i32.and
          br_table 2 (;@1;) 0 (;@3;) 1 (;@2;) 0 (;@3;)
        end
        i32.const 2
        local.set 1
      end
      local.get 0
      local.get 2
      local.get 1
      i32.shl
      i32.store offset=4
    end)
  ;; Function 2227
  ;; Public source: GrCaps::getRenderTargetSampleCount(int, GrBackendFormat const&, SkISize) const | src/gpu/ganesh/GrCaps.cpp | match: exact
  ;; Direct callers in the API: pencil_make_onscreen_gl_surface
  (func $fn_2227 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 0
        i32.load
        i32.load offset=36
        call_indirect (type 5)
        local.tee 5
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        local.tee 4
        i32.const 65536
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i64.load align=4
        local.tee 7
        i32.wrap_i64
        local.set 6
        i32.const 0
        local.set 1
        i32.const 0
        local.set 3
        local.get 4
        i32.const 512
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=84
          call_indirect (type 1)
          local.set 3
        end
        local.get 2
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 0
        local.get 6
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        local.get 0
        local.get 3
        i32.gt_u
        select
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 3
        local.get 0
        i32.const -2147483648
        i32.gt_u
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 1
          i32.const 0
          local.get 0
          i32.const 1
          i32.sub
          i32.clz
          i32.sub
          i32.shl
          local.set 3
        end
        local.get 4
        br_if 1 (;@1;)
        i32.const 1
        i32.const 0
        local.get 6
        i32.const 1
        i32.sub
        i32.clz
        i32.sub
        i32.shl
        i64.extend_i32_u
        i32.const 1
        i32.const 0
        local.get 2
        i32.const 1
        i32.sub
        i32.clz
        i32.sub
        i32.shl
        i64.extend_i32_u
        i64.mul
        local.tee 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        br_if 1 (;@1;)
        local.get 5
        i64.extend_i32_u
        local.get 3
        i64.extend_i32_u
        i64.mul
        local.tee 8
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        br_if 1 (;@1;)
        local.get 8
        i64.const 4294967295
        i64.and
        local.get 7
        i64.const 4294967295
        i64.and
        i64.mul
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        br_if 1 (;@1;)
      end
      local.get 5
      local.set 1
    end
    local.get 1)
  ;; Function 2228
  ;; Public source: GrBackendFormat::operator==(GrBackendFormat const&) const | src/gpu/ganesh/GrBackendSurface.cpp | match: exact
  (func $fn_2228 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=96
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=96
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=88
      local.get 1
      i32.load offset=88
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 3)
      local.set 2
    end
    local.get 2)
  ;; Function 2229
  ;; Initial table slot: 6612, 6661, 6681, 6787
  (func $fn_2229 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load
    call_indirect (type 0))
  ;; Function 2230
  ;; Initial table slot: 6585, 6629, 6669, 6790
  (func $fn_2230 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load
    call_indirect (type 1))
  ;; Function 2231
  ;; Public source: GrGLGetVersionFromString(char const*) | src/gpu/ganesh/gl/GrGLUtil.cpp | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_2231 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 1
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 107507
        i32.const 0
        call $fn_423
        i32.const 0
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.const 108
      i32.add
      i32.store offset=64
      local.get 1
      local.get 1
      i32.const 104
      i32.add
      i32.store offset=68
      local.get 1
      local.get 1
      i32.const 100
      i32.add
      i32.store offset=72
      local.get 1
      local.get 1
      i32.const 96
      i32.add
      i32.store offset=76
      local.get 0
      i32.const 67514
      local.get 1
      i32.const -64
      i32.sub
      call $via_make_webgl_gr_context_464
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=104
        local.get 1
        i32.load offset=108
        i32.const 16
        i32.shl
        i32.or
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.const 104
      i32.add
      i32.store offset=52
      local.get 1
      local.get 1
      i32.const 108
      i32.add
      i32.store offset=48
      local.get 0
      i32.const 67623
      local.get 1
      i32.const 48
      i32.add
      call $via_make_webgl_gr_context_464
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=104
        local.get 1
        i32.load offset=108
        i32.const 16
        i32.shl
        i32.or
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.const 92
      i32.add
      i32.store offset=32
      local.get 1
      local.get 1
      i32.const 88
      i32.add
      i32.store offset=36
      local.get 1
      local.get 1
      i32.const 108
      i32.add
      i32.store offset=40
      local.get 1
      local.get 1
      i32.const 104
      i32.add
      i32.store offset=44
      local.get 0
      i32.const 67571
      local.get 1
      i32.const 32
      i32.add
      call $via_make_webgl_gr_context_464
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=104
        local.get 1
        i32.load offset=108
        i32.const 16
        i32.shl
        i32.or
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.const 87
      i32.add
      i32.store offset=20
      local.get 1
      local.get 1
      i32.const 86
      i32.add
      i32.store offset=16
      local.get 1
      local.get 1
      i32.const 108
      i32.add
      i32.store offset=24
      local.get 1
      local.get 1
      i32.const 104
      i32.add
      i32.store offset=28
      local.get 0
      i32.const 67483
      local.get 1
      i32.const 16
      i32.add
      call $via_make_webgl_gr_context_464
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.load offset=104
        local.get 1
        i32.load offset=108
        i32.const 16
        i32.shl
        i32.or
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.const 104
      i32.add
      i32.store offset=4
      local.get 1
      local.get 1
      i32.const 108
      i32.add
      i32.store
      i32.const 0
      local.get 0
      i32.const 67555
      local.get 1
      call $via_make_webgl_gr_context_464
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.load offset=104
      local.get 1
      i32.load offset=108
      i32.const 16
      i32.shl
      i32.or
    end
    local.get 1
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2232
  ;; Public source: SkPDFDocument::beginObject(SkPDFIndirectReference) | src/pdf/SkPDFDocument.cpp | match: close
  (func $fn_2232 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.const 1
      i32.sub
      local.tee 4
      local.get 0
      i32.load offset=208
      local.get 0
      i32.load offset=204
      local.tee 5
      i32.sub
      i32.const 2
      i32.shr_s
      local.tee 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 204
        i32.add
        local.get 1
        local.get 3
        i32.sub
        call $fn_2567
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.store offset=208
    end
    local.get 2
    local.get 2
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    local.set 3
    local.get 0
    i32.load offset=204
    local.get 4
    i32.const 2
    i32.shl
    i32.add
    local.get 3
    local.get 0
    i32.load offset=216
    i32.sub
    i32.store
    local.get 2
    local.get 1
    call $fn_494
    local.get 2
    i32.const 117514
    i32.const 7
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 0
    i32.load offset=8)
  ;; Function 2233
  ;; Public source: sort(skia_private::THashSet<SkPDFIndirectReference, SkGoodHash> const&) | src/pdf/SkPDFDevice.cpp | match: exact
  (func $fn_2233 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1073741824
            i32.ge_u
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i32.const 2
            i32.shl
            local.tee 2
            call $allocate_or_abort_207
            local.tee 3
            i32.store offset=4
            local.get 0
            local.get 3
            i32.store
            local.get 0
            local.get 2
            local.get 3
            i32.add
            local.tee 6
            i32.store offset=8
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 10
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=8
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                i32.load
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 10
                  i32.ne
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 4
              local.get 10
              i32.lt_s
              br_if 1 (;@4;)
            end
            local.get 3
            local.set 2
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=8
          local.set 7
          local.get 3
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            i32.load offset=4
            local.set 5
            block  ;; label = @5
              local.get 2
              local.get 6
              i32.lt_u
              if  ;; label = @6
                local.get 2
                local.get 5
                i32.store
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              local.get 2
              local.get 3
              i32.sub
              local.tee 2
              i32.const 2
              i32.shr_s
              local.tee 8
              i32.const 1
              i32.add
              local.tee 7
              i32.const 1073741824
              i32.ge_u
              br_if 2 (;@3;)
              local.get 2
              i32.const 1073741823
              local.get 6
              local.get 3
              i32.sub
              local.tee 6
              i32.const 1
              i32.shr_s
              local.tee 9
              local.get 7
              local.get 7
              local.get 9
              i32.lt_u
              select
              local.get 6
              i32.const 2147483644
              i32.ge_u
              select
              local.tee 6
              if (result i32)  ;; label = @6
                local.get 6
                i32.const 1073741824
                i32.ge_u
                br_if 4 (;@2;)
                local.get 6
                i32.const 2
                i32.shl
                call $allocate_or_abort_207
              else
                i32.const 0
              end
              local.tee 9
              i32.add
              local.tee 7
              local.get 5
              i32.store
              local.get 7
              local.get 8
              i32.const 2
              i32.shl
              i32.sub
              local.set 5
              local.get 2
              if  ;; label = @6
                local.get 5
                local.get 3
                local.get 2
                memory.copy
              end
              local.get 0
              local.get 9
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              local.tee 6
              i32.store offset=8
              local.get 0
              local.get 7
              i32.const 4
              i32.add
              local.tee 2
              i32.store offset=4
              local.get 0
              local.get 5
              i32.store
              local.get 3
              if  ;; label = @6
                local.get 3
                call $free
              end
              local.get 5
              local.set 3
            end
            local.get 0
            local.get 2
            i32.store offset=4
            local.get 1
            i32.load offset=4
            local.tee 8
            local.get 4
            i32.const 1
            i32.add
            local.tee 5
            local.get 5
            local.get 8
            i32.lt_s
            select
            local.tee 5
            i32.const 1
            i32.sub
            local.set 9
            local.get 1
            i32.load offset=8
            local.set 7
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 9
                i32.eq
                if  ;; label = @7
                  local.get 5
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 7
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                i32.const 3
                i32.shl
                i32.add
                i32.load
                i32.eqz
                br_if 1 (;@5;)
              end
            end
            local.get 10
            local.get 4
            local.get 8
            local.get 4
            local.get 8
            i32.lt_s
            select
            local.tee 4
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        call $fn_225
        unreachable
      end
      call $fn_237
      unreachable
    end
    local.get 3
    local.get 2
    i32.const 62
    local.get 2
    local.get 3
    i32.sub
    i32.const 2
    i32.shr_s
    i32.clz
    i32.const 1
    i32.shl
    i32.sub
    i32.const 0
    local.get 2
    local.get 3
    i32.ne
    select
    i32.const 1
    call $fn_3948)
  ;; Function 2234
  ;; Public source: gradient_function_code(SkShaderBase::GradientInfo const&, SkDynamicMemoryWStream*) | src/pdf/SkPDFGradientShader.cpp | match: close
  (func $fn_2234 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load8_u offset=40
    local.set 10
    local.get 1
    i32.const 114315
    i32.const 14
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    local.get 4
    i32.const 20
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=4
    f32.load
    local.get 2
    call $fn_745
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    i32.const 115968
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    f32.load offset=4
    local.get 2
    call $fn_745
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    i32.const 115968
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    f32.load offset=8
    local.get 2
    call $fn_745
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 10
    if  ;; label = @1
      local.get 1
      i32.const 115968
      i32.const 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 1
      local.get 2
      local.get 0
      i32.load offset=4
      f32.load offset=12
      local.get 2
      call $fn_745
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
    end
    local.get 1
    i32.const 117699
    i32.const 7
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      i32.const 5
      i32.ge_u
      if  ;; label = @2
        local.get 6
        i32.const 4
        call $fn_277
        local.set 9
        local.get 0
        i32.load
        local.set 6
        br 1 (;@1;)
      end
      local.get 4
      i32.const 24
      i32.add
      i32.const 0
      local.get 6
      select
      local.set 9
    end
    local.get 4
    local.get 9
    i32.store offset=20
    block  ;; label = @1
      local.get 6
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      i32.const 1
      i32.sub
      local.set 13
      local.get 0
      i32.load offset=8
      local.set 11
      local.get 0
      i32.load offset=4
      local.tee 8
      f32.load offset=8
      local.set 14
      block  ;; label = @2
        local.get 10
        i32.eqz
        if  ;; label = @3
          local.get 11
          i32.const 4
          i32.sub
          local.set 12
          local.get 8
          f32.load offset=4
          local.set 15
          local.get 8
          f32.load
          local.set 16
          i32.const 1
          local.set 3
          loop  ;; label = @4
            local.get 15
            local.set 17
            local.get 14
            local.set 18
            local.get 8
            local.get 3
            i32.const 4
            i32.shl
            i32.add
            local.tee 7
            f32.load offset=8
            local.set 14
            local.get 7
            f32.load offset=4
            local.set 15
            block  ;; label = @5
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 16
                local.get 7
                f32.load
                local.tee 16
                f32.ne
                br_if 0 (;@6;)
                drop
                i32.const 0
                local.get 15
                local.get 17
                f32.ne
                br_if 0 (;@6;)
                drop
                i32.const 0
                local.get 14
                local.get 18
                f32.ne
                br_if 0 (;@6;)
                drop
                i32.const 0
                local.get 3
                local.get 13
                i32.eq
                br_if 0 (;@6;)
                drop
                local.get 16
                local.get 7
                f32.load offset=16
                f32.eq
                local.get 15
                local.get 7
                f32.load offset=20
                f32.eq
                i32.and
                local.get 14
                local.get 7
                f32.load offset=24
                f32.eq
                i32.and
              end
              br_if 0 (;@5;)
              local.get 12
              local.get 3
              i32.const 2
              i32.shl
              local.tee 2
              i32.add
              f32.load
              local.get 2
              local.get 11
              i32.add
              f32.load
              f32.eq
              br_if 0 (;@5;)
              local.get 9
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.get 3
              i32.store
              local.get 5
              i32.const 1
              i32.add
              local.set 5
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 8
        i32.const 12
        i32.add
        local.get 8
        v128.load64_zero align=4
        local.get 14
        f32x4.replace_lane 2
        v128.load32_lane 3
        local.set 19
        local.get 11
        i32.const 4
        i32.sub
        local.set 7
        i32.const 1
        local.set 2
        loop  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 19
              local.get 8
              local.get 2
              i32.const 4
              i32.shl
              i32.add
              local.tee 12
              v128.load align=4
              local.tee 19
              f32x4.ne
              v128.any_true
              br_if 0 (;@5;)
              drop
              i32.const 0
              local.get 2
              local.get 13
              i32.eq
              br_if 0 (;@5;)
              drop
              local.get 19
              local.get 12
              v128.load offset=16 align=4
              f32x4.eq
              i32x4.all_true
            end
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 7
            local.get 2
            i32.const 2
            i32.shl
            local.tee 3
            i32.add
            f32.load
            local.get 3
            local.get 11
            i32.add
            f32.load
            f32.eq
            br_if 0 (;@4;)
            local.get 9
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.get 2
            i32.store
            local.get 5
            i32.const 1
            i32.add
            local.set 5
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i32.store offset=16
      local.get 4
      local.get 9
      i32.store offset=12
      local.get 4
      local.get 4
      i64.load offset=12 align=4
      i64.store
      local.get 0
      local.get 4
      i32.const 4
      i32.const 3
      local.get 10
      select
      i32.const 1
      i32.const 1
      local.get 1
      call $fn_2850
    end
    local.get 1
    i32.const 23796
    i32.const 6
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    local.get 4
    i32.const 42
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load
    i32.const 4
    i32.shl
    i32.add
    i32.const 16
    i32.sub
    f32.load
    local.get 3
    call $fn_745
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    i32.const 115968
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    local.get 3
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load
    i32.const 4
    i32.shl
    i32.add
    i32.const 12
    i32.sub
    f32.load
    local.get 3
    call $fn_745
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    i32.const 115968
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    local.get 3
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load
    i32.const 4
    i32.shl
    i32.add
    i32.const 8
    i32.sub
    f32.load
    local.get 3
    call $fn_745
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    i32.load
    i32.load offset=8
    local.set 2
    block  ;; label = @1
      local.get 10
      if  ;; label = @2
        local.get 1
        i32.const 115968
        i32.const 1
        local.get 2
        call_indirect (type 5)
        drop
        local.get 1
        local.get 3
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load
        i32.const 4
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        f32.load
        local.get 3
        call $fn_745
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        i32.const 117701
        i32.const 5
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        i32.const 117813
        i32.const 118
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.const 117701
      i32.const 5
      local.get 2
      call_indirect (type 5)
      drop
    end
    local.get 4
    i32.load offset=20
    local.tee 0
    local.get 4
    i32.const 24
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2235
  ;; Public source: skia_private::THashTable<skia_private::THashMap<unsigned int, skia_private::THashMap<unsigned short, SkString, SkGoodHash>, SkGoodHash>::Pair, unsigned int, skia_private::THashMap<unsigned int, skia_private::THashMap<unsigned short, SkString, SkGoodHash>, SkGoodHash>::Pair>::Slot::emplace(skia_private::THashMap<unsigned int, skia_private::THashMap<unsigned short, SkString, SkGoodHash>, SkGoodHash>::Pair&&, unsigned int) | src/pdf/SkPDFFont.cpp | match: exact
  (func $fn_2235 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.set 4
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 4
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 12
            i32.sub
            local.tee 5
            i32.load
            if  ;; label = @5
              local.get 3
              i32.const 4
              i32.sub
              call $fn_209
              drop
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 5
            local.tee 3
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $free
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 1
    i32.load
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 1
    local.get 0
    i32.const 4
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=4
      i32.store offset=8
      local.get 0
      local.get 1
      i32.load offset=8
      i32.store offset=12
      local.get 1
      i32.load offset=12
      local.set 3
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=16
      local.set 4
      local.get 0
      local.get 3
      i32.store offset=16
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 4
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 12
            i32.sub
            local.tee 5
            i32.load
            if  ;; label = @5
              local.get 3
              i32.const 4
              i32.sub
              call $fn_209
              drop
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 5
            local.tee 3
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $free
      end
      local.get 1
      i64.const 0
      i64.store offset=4 align=4
    end
    local.get 0
    local.get 2
    i32.store)
  ;; Function 2236
  (func $fn_2236 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=36
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.set 4
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.store offset=4
        local.get 0
        i32.load offset=16
        local.tee 11
        i32.const 1
        i32.sub
        local.set 9
        local.get 0
        i32.load offset=20
        local.set 12
        local.get 1
        i32.load
        local.set 5
        local.get 11
        i32.const 0
        i32.le_s
        local.set 13
        loop  ;; label = @3
          local.get 5
          i32.const 9
          i32.shr_u
          local.set 6
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.atomic.load offset=8
                local.tee 1
                local.get 11
                i32.ge_u
                br_if 0 (;@6;)
                local.get 12
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 1
                i32.load
                local.get 6
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=32
                local.get 1
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
                br 1 (;@5;)
              end
              i32.const 0
              local.set 7
              local.get 9
              local.set 1
              block  ;; label = @6
                local.get 13
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 12
                      local.get 1
                      local.get 7
                      i32.add
                      i32.const 1
                      i32.shr_u
                      local.tee 8
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 10
                      i32.load
                      local.tee 14
                      local.get 6
                      i32.gt_s
                      if  ;; label = @10
                        local.get 8
                        i32.const 1
                        i32.sub
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 14
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 7
                    end
                    local.get 1
                    local.get 7
                    i32.ge_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                i32.const -512
                i32.and
                local.tee 1
                i32.const 512
                i32.add
                local.set 7
                br 2 (;@4;)
              end
              local.get 0
              local.get 8
              i32.atomic.store offset=8
              local.get 0
              i32.load offset=32
              local.get 10
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
            end
            local.set 6
            local.get 5
            i32.const -512
            i32.and
            local.tee 1
            i32.const 512
            i32.add
            local.set 7
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 8
            i32.add
            local.set 8
            loop  ;; label = @5
              local.get 5
              i32.const -1
              i32.ne
              if  ;; label = @6
                local.get 8
                local.get 5
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                local.tee 10
                local.get 10
                i64.load
                i64.const -2
                local.get 5
                i64.extend_i32_u
                i64.rotl
                i64.and
                i64.store
                local.get 6
                i32.const -1
                i32.store
              end
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 1
              local.get 3
              local.get 4
              i32.add
              local.tee 4
              i32.load
              local.tee 5
              i32.gt_u
              br_if 2 (;@3;)
              local.get 5
              local.get 7
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            local.get 3
            local.get 4
            i32.add
            local.tee 4
            i32.load
            local.tee 5
            i32.gt_u
            br_if 1 (;@3;)
            local.get 5
            local.get 7
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 0 (;@3;)
        end
        unreachable
      end
      return
    end
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.store offset=4
      local.get 0
      local.get 1
      i32.load
      local.tee 4
      call $fn_243
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 9
        i32.const 8
        i32.add
        local.set 5
        local.get 4
        i32.const -512
        i32.and
        local.tee 7
        i32.const 512
        i32.add
        local.set 6
        loop  ;; label = @3
          local.get 4
          i32.const -1
          i32.ne
          if  ;; label = @4
            local.get 5
            local.get 4
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            local.tee 8
            local.get 8
            i64.load
            i64.const 1
            local.get 4
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.or
            i64.store
            local.get 9
            i32.const -1
            i32.store
          end
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 3
          i32.add
          local.tee 1
          i32.load
          local.tee 4
          local.get 7
          i32.ge_u
          local.get 4
          local.get 6
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 4
        call $fn_243
        local.tee 9
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2237
  ;; Public source: graph::graph_t::duplicate_subgraph(unsigned int, hb_map_t&) | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_2237 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=32
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        i32.const 506952113
        i32.mul
        i32.const 1073741823
        i32.and
        local.get 2
        i32.load offset=28
        i32.rem_u
        local.tee 4
        i32.const 12
        i32.mul
        i32.add
        local.tee 3
        i32.load offset=4
        local.tee 7
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.load offset=24
          local.set 8
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 4
            i32.add
            local.get 8
            i32.and
            local.tee 4
            i32.const 12
            i32.mul
            i32.add
            local.tee 9
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 9
            i32.load
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 1
        i32.and
        br_if 1 (;@1;)
      end
      local.get 6
      local.get 0
      local.get 1
      call $fn_1877
      local.tee 3
      i32.store offset=8
      local.get 0
      i32.load8_u offset=39
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store8 offset=39
        br 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.const 12
      i32.add
      local.get 1
      i32.const -1640531535
      i32.mul
      local.get 6
      i32.const 8
      i32.add
      i32.const 1
      call $fn_371
      drop
      i32.const 810032
      local.get 0
      i32.load offset=8
      local.get 6
      i32.load offset=12
      local.tee 1
      i32.const 112
      i32.mul
      i32.add
      local.get 1
      local.get 0
      i32.load offset=4
      i32.ge_u
      select
      local.tee 3
      i32.load offset=28
      local.tee 4
      local.get 3
      i32.load offset=24
      local.tee 1
      i32.const 12
      i32.mul
      i32.add
      local.set 7
      local.get 3
      i32.load offset=16
      local.tee 5
      local.get 3
      i32.load offset=12
      local.tee 3
      i32.const 12
      i32.mul
      i32.add
      local.set 8
      i32.const 810040
      i32.load
      local.set 9
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 8
              i32.ne
              local.tee 10
              br_if 0 (;@5;)
              local.get 3
              br_if 0 (;@5;)
              local.get 4
              local.get 7
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              i32.eqz
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
            local.get 3
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 810032
          local.get 1
          select
          i32.load offset=8
          local.get 2
          call $fn_2237
          local.get 1
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 10
              i32.eqz
              local.get 4
              local.get 7
              i32.eq
              i32.and
              br_if 4 (;@1;)
              local.get 0
              local.get 9
              local.get 2
              call $fn_2237
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 4
          i32.const 12
          i32.add
          local.set 4
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        i32.load offset=8
        local.get 2
        call $fn_2237
        local.get 5
        i32.const 12
        i32.add
        local.set 5
        local.get 3
        i32.const 1
        i32.sub
        local.set 3
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2238
  ;; Public source: hb_hashmap_t<unsigned int, hb_vector_t<unsigned int, false>, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-plan.cc (shared by several files) | match: exact
  (func $fn_2238 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 20
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      local.get 1
      local.get 2
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 3
      i32.sub
      local.tee 1
      i32.shl
      local.tee 2
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      local.get 2
      i32.const 20
      i32.sub
      local.tee 2
      local.get 2
      i32.const 20
      i32.rem_u
      i32.sub
      i32.const 20
      i32.add
      local.tee 2
      if  ;; label = @2
        local.get 4
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 2
      local.get 0
      i32.const -1
      local.get 1
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      local.get 2
      i32.const 1
      i32.add
      i32.const 0
      local.get 2
      select
      local.set 2
      local.get 0
      i32.load offset=32
      local.set 5
      local.get 3
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 2
        i32.shl
        i32.const 853824
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 3
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 3
      i32.store offset=28
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 2
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 5
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 4
          i32.load offset=4
          local.tee 3
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 3
            i32.const 2
            i32.shr_u
            local.get 4
            i32.const 8
            i32.add
            call $fn_4129
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 5
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.load offset=8
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=12
            local.get 0
            i32.load offset=16
            call $free
          end
          local.get 0
          i32.const 0
          i32.store offset=16
          local.get 0
          i64.const 0
          i64.store offset=8 align=4
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    i32.const 1)
  ;; Function 2239
  ;; Public source: hb_vector_t<graph::MarkBasePosFormat1::class_info_t, false>::shrink_vector(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_2239 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.sub
    local.tee 5
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 3
      i32.const 6
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 2
        i32.const 12
        i32.sub
        local.tee 3
        i32.load
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          i32.const 4
          i32.sub
          i32.load
          call $free
        end
        local.get 2
        i32.const 8
        i32.sub
        i32.const 0
        i32.store
        local.get 3
        i32.const 0
        i32.store
        local.get 2
        i32.const 4
        i32.sub
        i32.const 0
        i32.store
        local.get 2
        i32.const -64
        i32.add
        local.tee 3
        call $fn_267
        local.get 2
        i32.const 28
        i32.sub
        local.tee 4
        i32.load
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 24
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          i32.const 20
          i32.sub
          i32.load
          call $free
        end
        local.get 2
        i32.const 24
        i32.sub
        i32.const 0
        i32.store
        local.get 4
        i32.const 0
        i32.store
        local.get 2
        i32.const 20
        i32.sub
        i32.const 0
        i32.store
        local.get 2
        i32.const 40
        i32.sub
        local.tee 4
        i32.load
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 36
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          i32.const 32
          i32.sub
          i32.load
          call $free
        end
        local.get 2
        i32.const 36
        i32.sub
        i32.const 0
        i32.store
        local.get 4
        i32.const 0
        i32.store
        local.get 2
        i32.const 32
        i32.sub
        i32.const 0
        i32.store
        local.get 3
        local.set 2
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 1
    i32.store offset=4)
  ;; Function 2240
  ;; Public source: hb_filter_iter_t<hb_map_iter_t<hb_filter_iter_t<hb_map_iter_t<OT::Layout::Common::Coverage::iter_t, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda'(unsigned int), (hb_function_sortedness_t)1, (void*)0>, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda0'(unsigned int), $_8 const&, (void*)0>, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda'(hb_pair_t<unsigned int, unsigned int>), (hb_function_sortedness_t)1, (void*)0>, $_8 const&, $_6 const&, (void*)0>::hb_filter_iter_t(hb_map_iter_t<hb_filter_iter_t<hb_map_iter_t<OT::Layout::Common::Coverage::iter_t, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda'(unsigned int), (hb_function_sortedness_t)1, (void*)0>, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda0'(unsigned int), $_8 const&, (void*)0>, graph::PairPosFormat2::clone_range(graph::PairPosFormat2::split_context_t&, unsigned int, unsigned int) const::'lambda'(hb_pair_t<unsigned int, unsigned int>), (hb_function_sortedness_t)1, (void*)0> const&, $_8 const&, $_6 const&) | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_2240 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    local.get 1
    i64.load align=4
    local.tee 9
    i64.store align=4
    local.get 1
    v128.load offset=8 align=4
    local.set 10
    local.get 1
    v128.load offset=24 align=4
    local.set 11
    local.get 0
    local.get 3
    i32.store offset=44
    local.get 0
    local.get 2
    i32.store offset=40
    local.get 0
    local.get 11
    v128.store offset=24 align=4
    local.get 0
    local.get 10
    v128.store offset=8 align=4
    block  ;; label = @1
      local.get 9
      i32.wrap_i64
      i32.const 1
      i32.sub
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        i32.load16_u offset=2 align=1
        local.tee 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        i32.const 8
        i32.add
        local.get 0
        call $fn_708
        local.get 0
        i32.load offset=36
        i32.load
        local.get 5
        i32.load offset=12
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $fn_638
        local.get 0
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 1 (;@1;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 2
            local.get 0
            i32.load offset=4
            local.tee 3
            i32.load16_u offset=2 align=1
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
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 1
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u offset=4 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=16
            end
            local.set 4
            i32.const 0
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=20
                  i32.load
                  local.tee 2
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
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 4
                local.get 2
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.sub
                local.tee 1
                local.get 2
                i32.load16_u offset=4 align=1
                local.tee 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.ge_u
                if (result i32)  ;; label = @7
                  i32.const 810032
                else
                  local.get 2
                  local.get 1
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
                local.set 1
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 2
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.eqz
                if  ;; label = @7
                  i32.const 810682
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 4
                i32.add
                local.set 7
                local.get 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.const 1
                i32.sub
                local.set 1
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 1
                    local.get 3
                    i32.add
                    i32.const 1
                    i32.shr_u
                    local.tee 6
                    i32.const 6
                    i32.mul
                    i32.add
                    local.tee 2
                    i32.load16_u align=1
                    local.tee 8
                    i32.const 8
                    i32.shl
                    local.get 8
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.get 4
                    i32.le_u
                    if  ;; label = @9
                      local.get 4
                      local.get 2
                      i32.load16_u offset=2 align=1
                      local.tee 3
                      i32.const 8
                      i32.shl
                      local.get 3
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.le_u
                      br_if 3 (;@6;)
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 1
                  end
                  local.get 1
                  local.get 3
                  i32.ge_s
                  br_if 0 (;@7;)
                end
                i32.const 810682
                local.set 2
              end
              local.get 2
              i32.load16_u offset=4 align=1
              local.tee 1
              i32.const 8
              i32.shl
              local.get 1
              i32.const 8
              i32.shr_u
              i32.or
              local.set 1
            end
            block  ;; label = @5
              local.get 1
              i32.const 65535
              i32.and
              local.tee 2
              local.get 0
              i32.load offset=24
              i32.load
              i32.lt_u
              if  ;; label = @6
                local.get 0
                i32.load
                local.set 1
                br 1 (;@5;)
              end
              local.get 0
              i32.load
              local.set 1
              local.get 0
              i32.load offset=28
              i32.load
              local.get 2
              i32.gt_u
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 0
                local.get 0
                i32.load offset=8
                i32.const 1
                i32.add
                i32.store offset=8
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=16
                local.get 0
                i32.load offset=8
                local.tee 1
                local.get 0
                i32.load offset=4
                local.tee 3
                i32.load16_u offset=2 align=1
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
                if (result i32)  ;; label = @7
                  i32.const 810682
                else
                  local.get 3
                  local.get 1
                  i32.const 6
                  i32.mul
                  i32.add
                  i32.const 4
                  i32.add
                end
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.ge_u
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=8
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.store offset=8
                  i32.const 0
                  local.set 1
                  local.get 2
                  local.get 0
                  i32.load offset=4
                  local.tee 3
                  i32.load16_u offset=2 align=1
                  local.tee 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 4
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 3
                  local.get 2
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.load16_u offset=4 align=1
                  local.tee 3
                  i32.const 8
                  i32.shl
                  local.get 3
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.store offset=16
                  local.get 0
                  i32.load offset=12
                  local.get 0
                  local.get 2
                  i32.load16_u offset=8 align=1
                  local.tee 2
                  i32.const 8
                  i32.shl
                  local.get 2
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 2
                  i32.store offset=12
                  i32.const 1
                  i32.add
                  local.get 2
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 4
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 0
                local.get 0
                i32.load offset=12
                i32.const 1
                i32.add
                i32.store offset=12
                local.get 0
                i32.load offset=16
                i32.const 1
                i32.add
                local.set 1
              end
              local.get 0
              local.get 1
              i32.store offset=16
            end
            local.get 0
            i32.load
            local.tee 1
            i32.const 1
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 1 (;@3;)
          end
        end
        local.get 1
        i32.const 1
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2241
  ;; Public source: SkChopCubicAt(SkPoint const*, SkPoint*, float const*, int) | src/core/SkGeometry.cpp | match: exact
  (func $fn_2241 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        i32.const 2
        local.set 7
        block  ;; label = @3
          f32.const 0x1p+0 (;=1;)
          block (result f32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 2
                i32.lt_s
                if  ;; label = @7
                  i32.const 0
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 0
                local.get 1
                local.get 2
                f32.load align=1
                local.get 2
                f32.load offset=4 align=1
                call $fn_2882
                local.get 1
                i32.const 48
                i32.add
                local.set 1
                local.get 3
                i32.const 3
                i32.le_u
                br_if 1 (;@5;)
                local.get 3
                i32.const 1
                i32.sub
                local.set 8
                loop  ;; label = @7
                  local.get 1
                  local.get 1
                  f32.const 0x1p+0 (;=1;)
                  local.get 2
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 0
                  f32.load align=1
                  local.get 0
                  i32.const 4
                  i32.sub
                  f32.load
                  local.tee 4
                  f32.sub
                  f32.const 0x1p+0 (;=1;)
                  local.get 4
                  f32.sub
                  local.tee 6
                  f32.div
                  local.tee 5
                  local.get 5
                  f32.const 0x1p+0 (;=1;)
                  f32.gt
                  select
                  local.tee 5
                  f32.const 0x0p+0 (;=0;)
                  local.get 5
                  f32.const 0x0p+0 (;=0;)
                  f32.gt
                  select
                  f32.const 0x1p+0 (;=1;)
                  local.get 0
                  f32.load offset=4 align=1
                  local.get 4
                  f32.sub
                  local.get 6
                  f32.div
                  local.tee 4
                  local.get 4
                  f32.const 0x1p+0 (;=1;)
                  f32.gt
                  select
                  local.tee 4
                  f32.const 0x0p+0 (;=0;)
                  local.get 4
                  f32.const 0x0p+0 (;=0;)
                  f32.gt
                  select
                  call $fn_2882
                  local.get 1
                  i32.const 48
                  i32.add
                  local.tee 1
                  local.set 0
                  local.get 7
                  i32.const 2
                  i32.add
                  local.tee 7
                  local.get 8
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.get 7
              i32.le_s
              br_if 3 (;@2;)
              local.get 2
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              local.tee 3
              f32.load
              local.tee 4
              local.get 7
              br_if 1 (;@4;)
              drop
              br 2 (;@3;)
            end
            local.get 3
            i32.const 2
            i32.eq
            br_if 2 (;@2;)
            local.get 2
            i32.const 8
            i32.add
            local.set 3
            local.get 1
            local.set 0
            local.get 2
            f32.load offset=8
          end
          local.get 3
          i32.const 4
          i32.sub
          f32.load
          local.tee 4
          f32.sub
          f32.const 0x1p+0 (;=1;)
          local.get 4
          f32.sub
          f32.div
          local.tee 4
          local.get 4
          f32.const 0x1p+0 (;=1;)
          f32.gt
          select
          local.tee 4
          f32.const 0x0p+0 (;=0;)
          local.get 4
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          local.set 4
        end
        local.get 0
        local.get 1
        local.get 4
        call $fn_943
      end
      return
    end
    local.get 1
    local.get 0
    v128.load align=4
    v128.store align=4
    local.get 1
    local.get 0
    v128.load offset=16 align=4
    v128.store offset=16 align=4)
  ;; Function 2242
  (func $fn_2242 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.sub
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.set 9
      local.get 0
      i32.load offset=28
      local.set 10
      local.get 0
      i32.load offset=20
      local.tee 6
      local.get 0
      i32.load offset=24
      local.tee 8
      i32.ne
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=4
      local.tee 7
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
      i32.lt_u
      i32.and
      local.set 4
      local.get 1
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        i32.const 8
        i32.add
        local.set 13
        local.get 7
        i32.const 4
        i32.add
        local.set 11
        local.get 0
        i32.load offset=12
        local.set 4
        local.get 0
        i32.load offset=16
        local.set 0
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 3
            i32.le_u
            if (result i32)  ;; label = @5
              i32.const 810682
            else
              local.get 11
              local.get 3
              i32.const 6
              i32.mul
              i32.add
            end
            i32.load16_u offset=2 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 0
            i32.le_u
            if  ;; label = @5
              i32.const 0
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 7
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
              local.tee 12
              i32.ge_u
              br_if 1 (;@4;)
              drop
              local.get 13
              local.get 3
              i32.const 6
              i32.mul
              local.tee 0
              i32.add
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
              local.tee 1
              local.get 4
              i32.const 1
              i32.add
              i32.eq
              if  ;; label = @6
                local.get 1
                local.set 4
                local.get 0
                local.get 11
                i32.add
                i32.load16_u align=1
                local.tee 0
                i32.const 8
                i32.shl
                local.get 0
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                br 2 (;@4;)
              end
              local.get 5
              i32.const 1
              i32.add
              return
            end
            local.get 7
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
            local.set 12
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 0
            i32.const 1
            i32.add
          end
          local.set 0
          local.get 6
          local.get 10
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          local.set 1
          block  ;; label = @4
            local.get 3
            local.get 12
            i32.ge_u
            br_if 0 (;@4;)
            local.get 6
            local.get 8
            i32.eq
            br_if 0 (;@4;)
            local.get 9
            i32.load
            local.get 6
            i32.le_u
            br_if 1 (;@3;)
            i32.const 1
            local.set 1
          end
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 3
          local.get 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.ge_u
          br_if 2 (;@1;)
          local.get 1
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 6
        local.get 10
        i32.add
        local.tee 6
        local.get 8
        i32.ne
        local.set 0
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 7
          i32.load16_u offset=2 align=1
          local.tee 1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 2
          i32.ge_u
          br_if 0 (;@3;)
          local.get 6
          local.get 8
          i32.eq
          br_if 0 (;@3;)
          local.get 9
          i32.load
          local.get 6
          i32.le_u
          br_if 1 (;@2;)
          local.get 1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 2
          i32.const 1
          local.set 0
        end
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 2
        local.get 3
        i32.le_u
        br_if 1 (;@1;)
        local.get 0
        br_if 0 (;@2;)
      end
    end
    local.get 5)
  ;; Function 2243
  (func $fn_2243 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.sub
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=4
      local.tee 6
      i32.load16_u offset=2 align=1
      local.tee 4
      i32.const 8
      i32.shl
      local.get 4
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 7
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 5
      local.get 0
      i32.load offset=24
      local.tee 9
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.set 14
      local.get 0
      i32.load offset=32
      local.set 15
      local.get 0
      i32.load offset=28
      local.set 10
      local.get 6
      i32.const 6
      i32.add
      local.set 16
      local.get 6
      i32.const 8
      i32.add
      local.set 12
      local.get 6
      i32.const 4
      i32.add
      local.set 11
      local.get 0
      i32.load offset=16
      local.set 3
      local.get 0
      i32.load offset=12
      local.set 0
      local.get 1
      i32.const 1
      i32.sub
      local.set 13
      local.get 1
      i32.const 1
      i32.ne
      local.set 17
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 13
                br_table 1 (;@5;) 0 (;@6;) 2 (;@4;)
              end
              block  ;; label = @6
                local.get 16
                local.get 2
                i32.const 6
                i32.mul
                i32.add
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
                local.get 3
                i32.le_u
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 6
                  i32.load16_u offset=2 align=1
                  local.tee 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 7
                  i32.ge_u
                  br_if 3 (;@4;)
                  local.get 12
                  local.get 2
                  i32.const 6
                  i32.mul
                  local.tee 3
                  i32.add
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
                  local.tee 1
                  local.get 0
                  i32.const 1
                  i32.add
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 3
                  local.get 11
                  i32.add
                  i32.load16_u align=1
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.set 3
                  local.get 1
                  local.set 0
                  br 3 (;@4;)
                end
                local.get 6
                i32.load16_u offset=2 align=1
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.set 7
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                br 2 (;@4;)
              end
              local.get 5
              local.get 10
              i32.add
              local.set 5
              i32.const 0
              local.set 3
              local.get 1
              local.set 0
              local.get 7
              local.set 2
              br 2 (;@3;)
            end
            local.get 2
            i32.const 1
            i32.add
            local.set 2
          end
          local.get 5
          local.get 10
          i32.add
          local.set 5
          local.get 2
          local.get 7
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 9
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 17
              br_if 0 (;@5;)
            end
            block  ;; label = @5
              local.get 15
              i32.load
              local.get 5
              i32.gt_u
              br_if 0 (;@5;)
              local.get 14
              i32.load
              local.get 5
              i32.le_u
              br_if 0 (;@5;)
              local.get 6
              i32.load16_u offset=2 align=1
              local.set 4
              br 2 (;@3;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 13
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 6
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.get 2
                i32.le_u
                if (result i32)  ;; label = @7
                  i32.const 810682
                else
                  local.get 11
                  local.get 2
                  i32.const 6
                  i32.mul
                  i32.add
                end
                i32.load16_u offset=2 align=1
                local.tee 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.get 3
                i32.le_u
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 6
                  i32.load16_u offset=2 align=1
                  local.tee 1
                  i32.const 8
                  i32.shl
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 7
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 12
                  local.get 2
                  i32.const 6
                  i32.mul
                  local.tee 4
                  i32.add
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
                  local.tee 1
                  local.get 0
                  i32.const 1
                  i32.add
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 4
                  local.get 11
                  i32.add
                  i32.load16_u align=1
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.set 3
                  local.get 1
                  local.set 0
                  br 2 (;@5;)
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                br 1 (;@5;)
              end
              local.get 1
              local.set 0
              local.get 7
              local.set 2
            end
            local.get 5
            local.get 10
            i32.add
            local.set 5
            local.get 2
            local.get 6
            i32.load16_u offset=2 align=1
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
            br_if 1 (;@3;)
            local.get 5
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        i32.const 1
        i32.add
        local.set 8
        local.get 2
        local.get 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 7
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 8)
  ;; Function 2244
  (func $fn_2244 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 1
    i64.load offset=16 align=4
    local.set 10
    local.get 0
    local.get 3
    i32.store offset=28
    local.get 0
    local.get 2
    i32.store offset=24
    local.get 0
    local.get 10
    i64.store offset=16 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 3
      loop  ;; label = @2
        local.get 3
        i32.load
        local.tee 6
        i32.const 9
        i32.shr_u
        local.set 4
        local.get 0
        i32.load offset=24
        local.tee 2
        i32.atomic.load offset=20
        local.set 1
        local.get 2
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 2
              i32.load offset=28
              local.tee 3
              i32.ge_u
              br_if 0 (;@5;)
              local.get 7
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.tee 1
              i32.load
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 1
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 3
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
                  local.tee 8
                  i32.load
                  local.tee 9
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
                  local.get 9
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
            local.get 8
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
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        local.set 2
        local.get 0
        i32.load
        local.set 3
        local.get 0
        i32.load offset=4
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.store offset=8
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=4
          local.get 0
          local.get 3
          i32.const 8
          i32.add
          local.tee 3
          i32.store
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i64.load align=4
          i64.const -4294967296
          i64.ge_u
          br_if 0 (;@3;)
        end
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 0)
  ;; Function 2245
  ;; Public source: OT::hmtxvmtx<OT::hmtx, OT::hhea, OT::HVAR>::get_new_gid_advance_unscaled(hb_subset_plan_t const*, hb_hashmap_t<unsigned int, hb_pair_t<unsigned int, int>, false> const*, unsigned int, OT::hmtxvmtx<OT::hmtx, OT::hhea, OT::HVAR>::accelerator_t const&) const | third_party/externals/harfbuzz/src/hb-subset-table-other.cc | match: exact
  (func $fn_2245 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      i32.eqz
      if  ;; label = @2
        block (result i32)  ;; label = @3
          i32.const 810708
          local.get 0
          i32.load offset=32
          local.tee 1
          i32.load offset=32
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          drop
          i32.const 810708
          local.get 4
          local.get 2
          i32.const 506952113
          i32.mul
          i32.const 1073741823
          i32.and
          local.get 1
          i32.load offset=28
          i32.rem_u
          local.tee 0
          i32.const 12
          i32.mul
          i32.add
          local.tee 6
          i32.load offset=4
          local.tee 5
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          drop
          block  ;; label = @4
            local.get 2
            local.get 6
            i32.load
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              local.set 6
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 4
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 0
                i32.add
                local.get 6
                i32.and
                local.tee 0
                i32.const 12
                i32.mul
                i32.add
                local.tee 7
                i32.load offset=4
                local.tee 5
                i32.const 2
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 7
                i32.load
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 4
            local.get 0
            i32.const 12
            i32.mul
            i32.add
            i32.const 8
            i32.add
            i32.const 810708
            local.get 5
            i32.const 1
            i32.and
            select
            br 1 (;@3;)
          end
          i32.const 810708
        end
        i32.const 0
        local.set 2
        i32.load
        local.tee 0
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=4
        local.get 0
        i32.gt_u
        if  ;; label = @3
          local.get 3
          i32.load offset=20
          local.tee 1
          i32.const 810032
          local.get 1
          select
          i32.load offset=12
          local.get 0
          local.get 3
          i32.load
          i32.const 1
          i32.sub
          local.tee 1
          local.get 0
          local.get 1
          i32.lt_u
          select
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          return
        end
        local.get 3
        i32.load offset=8
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=16
        return
      end
      block (result i32)  ;; label = @2
        i32.const 810032
        local.get 1
        i32.load offset=32
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 810032
        local.get 4
        local.get 2
        i32.const 506952113
        i32.mul
        i32.const 1073741823
        i32.and
        local.get 1
        i32.load offset=28
        i32.rem_u
        local.tee 0
        i32.const 4
        i32.shl
        i32.add
        local.tee 5
        i32.load offset=4
        local.tee 3
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        drop
        block  ;; label = @3
          local.get 2
          local.get 5
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            local.set 5
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 4
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 0
              i32.add
              local.get 5
              i32.and
              local.tee 0
              i32.const 4
              i32.shl
              i32.add
              local.tee 6
              i32.load offset=4
              local.tee 3
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 6
              i32.load
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          local.get 0
          i32.const 4
          i32.shl
          i32.add
          i32.const 8
          i32.add
          i32.const 810032
          local.get 3
          i32.const 1
          i32.and
          select
          br 1 (;@2;)
        end
        i32.const 810032
      end
      i32.load
      local.set 2
    end
    local.get 2)
  ;; Function 2246
  (func $fn_2246 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    i32.const 12
    i32.add
    local.tee 4
    call $fn_300
    local.tee 1
    call $fn_526
    drop
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    i32.const 0
    call $fn_242
    drop
    local.get 2
    i32.const 4
    i32.add
    local.get 4
    call $fn_271
    local.set 1
    local.get 2
    i32.const 16
    i32.add
    local.get 4
    call $fn_271
    drop
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 0
        local.get 3
        call $fn_842
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 5
          i32.load8_u offset=36
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 4
            call $fn_221
            drop
            br 1 (;@3;)
          end
          local.get 2
          local.get 4
          i32.load
          local.tee 3
          i32.store offset=16
          local.get 3
          i32.const -2
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.const -1
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.store offset=28
          local.get 5
          local.get 2
          i32.const 28
          i32.add
          local.tee 6
          call $fn_221
          drop
          local.get 4
          local.get 3
          i32.const 1
          i32.add
          local.tee 7
          local.get 2
          i32.load offset=28
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=28
            local.get 5
            local.get 2
            i32.const 16
            i32.add
            local.get 6
            call $fn_256
            local.get 2
            i32.load offset=28
            i32.const 1
            i32.add
          else
            local.get 7
          end
          i32.store
        end
        local.get 1
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.const 1
          i32.sub
          i32.store offset=8
        end
        local.get 4
        i32.load
        local.tee 3
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.const 1240
      i32.lt_u
      if  ;; label = @2
        local.get 0
        i32.const 107
        i32.store offset=48
        br 1 (;@1;)
      end
      local.get 1
      i32.const 33899
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 1131
        i32.store offset=48
        br 1 (;@1;)
      end
      local.get 0
      i32.const 32768
      i32.store offset=48
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2247
  (func $fn_2247 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16740
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.const 0
      call $fn_242
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=4
      end
      local.get 0
      i32.load offset=16744
      i32.const 0
      local.get 1
      i32.atomic.rmw.cmpxchg
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 1
        i32.load offset=8
        call $free
      end
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      call $free
    end
    local.get 0
    i32.const 16
    i32.add
    local.set 2
    i32.const 16424
    local.set 1
    loop  ;; label = @1
      local.get 2
      local.get 1
      i32.const 32
      i32.sub
      local.tee 1
      i32.add
      local.tee 0
      i32.load offset=16
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=20
        local.get 0
        i32.load offset=24
        call $free
      end
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      i64.const 0
      i64.store offset=16
      local.get 1
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 2248
  ;; Public source: CFF::subr_subsetter_t<cff1_subr_subsetter_t, CFF::Subrs<OT::NumType<true, unsigned short, 2u>>, OT::cff1::accelerator_subset_t const, CFF::cff1_cs_interp_env_t, cff1_cs_opset_subr_subset_t, 14u>::encode_subrs(CFF::parsed_cs_str_vec_t const&, CFF::subr_remap_t const&, unsigned int, hb_vector_t<hb_vector_t<unsigned char, false>, false>&) const | third_party/externals/harfbuzz/src/hb-subset-cff1.cc | match: exact
  (func $fn_2248 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      local.get 2
      i32.load offset=16
      local.tee 9
      i32.const 0
      local.get 9
      i32.const 0
      i32.gt_s
      select
      local.tee 8
      i32.const 1
      call $fn_223
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.load offset=4
        local.tee 5
        local.get 8
        i32.lt_u
        if  ;; label = @3
          local.get 8
          local.get 5
          i32.sub
          i32.const 12
          i32.mul
          local.tee 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 6
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=8
          local.get 5
          i32.const 12
          i32.mul
          i32.add
          i32.const 0
          local.get 6
          memory.fill
          br 1 (;@2;)
        end
        local.get 5
        local.get 8
        i32.le_u
        br_if 0 (;@2;)
        local.get 5
        local.get 8
        i32.sub
        local.set 7
        local.get 4
        i32.load offset=8
        local.get 5
        i32.const 12
        i32.mul
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 5
          i32.const 12
          i32.sub
          local.tee 6
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 5
            i32.const 8
            i32.sub
            i32.const 0
            i32.store
            local.get 5
            i32.const 4
            i32.sub
            i32.load
            call $free
          end
          local.get 5
          i32.const 8
          i32.sub
          i32.const 0
          i32.store
          local.get 6
          i32.const 0
          i32.store
          local.get 5
          i32.const 4
          i32.sub
          i32.const 0
          i32.store
          local.get 6
          local.set 5
          local.get 7
          i32.const 1
          i32.sub
          local.tee 7
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 8
      i32.store offset=4
      local.get 9
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      i32.const 0
      local.set 5
      loop  ;; label = @2
        i32.const 810032
        local.get 1
        i32.load offset=8
        i32.const 810032
        local.get 2
        i32.load offset=44
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        local.get 2
        i32.load offset=40
        i32.ge_u
        select
        i32.load
        local.tee 6
        i32.const 5
        i32.shl
        i32.add
        local.get 6
        local.get 1
        i32.load offset=4
        i32.ge_u
        select
        local.set 6
        block  ;; label = @3
          local.get 4
          i32.load offset=4
          local.get 5
          i32.le_u
          if  ;; label = @4
            i32.const 1858944
            local.tee 7
            i32.const 810032
            i64.load
            i64.store
            i32.const 1858952
            i32.const 810040
            i32.load
            i32.store
            br 1 (;@3;)
          end
          local.get 4
          i32.load offset=8
          local.get 5
          i32.const 12
          i32.mul
          i32.add
          local.set 7
        end
        local.get 0
        local.get 6
        local.get 3
        local.get 7
        i32.const 1
        call $fn_2879
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 7)
  ;; Function 2249
  (func $fn_2249 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      local.tee 7
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 7
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.tee 5
      local.set 3
      local.get 7
      i32.const 12
      i32.mul
      local.tee 9
      i32.const 12
      i32.sub
      local.tee 8
      i32.const 48
      i32.ge_u
      if  ;; label = @2
        local.get 5
        local.get 8
        i32.const 12
        i32.div_u
        i32.const 1
        i32.add
        local.tee 3
        local.get 3
        i32.const 3
        i32.and
        local.tee 3
        i32.const 4
        local.get 3
        select
        i32.sub
        local.tee 10
        i32.const 12
        i32.mul
        i32.add
        local.set 3
        local.get 5
        i32.const 40
        i32.add
        local.set 11
        local.get 5
        i32.const 28
        i32.add
        local.set 12
        local.get 5
        i32.const 16
        i32.add
        local.set 13
        local.get 5
        i32.const 4
        i32.add
        local.set 14
        loop  ;; label = @3
          local.get 11
          local.get 4
          i32.const 12
          i32.mul
          local.tee 8
          i32.add
          local.get 8
          local.get 12
          i32.add
          local.get 8
          local.get 13
          i32.add
          local.get 8
          local.get 14
          i32.add
          v128.load32_zero
          v128.load32_lane 1
          v128.load32_lane 2
          v128.load32_lane 3
          local.get 15
          i32x4.add
          local.set 15
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 15
        local.get 15
        local.get 15
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
        i32x4.add
        local.tee 15
        local.get 15
        local.get 15
        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
        i32x4.add
        i32x4.extract_lane 0
        local.set 4
      end
      local.get 5
      local.get 9
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 3
        i32.load offset=4
        local.get 4
        i32.add
        local.set 4
        local.get 3
        i32.const 12
        i32.add
        local.tee 3
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load offset=8
    local.set 3
    i32.const 0
    local.set 5
    local.get 6
    i32.const 0
    i32.store offset=28
    local.get 6
    i32.const 0
    i32.store offset=16
    local.get 6
    local.get 7
    i32.store offset=24
    local.get 6
    local.get 3
    i32.store offset=20
    local.get 6
    local.get 6
    i64.load offset=20 align=4
    i64.store offset=8
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 6
      i32.const 8
      i32.add
      local.get 4
      i32.const 0
      call $fn_2883
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      br_if 0 (;@1;)
      i32.const 4
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.tee 0
        i32.sub
        local.get 4
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        local.get 4
        i32.add
        i32.store offset=4
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        if  ;; label = @3
          local.get 3
          local.get 7
          i32.const 12
          i32.mul
          i32.add
          local.set 8
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=4
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 4
              i32.gt_u
              if  ;; label = @6
                local.get 1
                i32.load offset=24
                br_if 5 (;@1;)
                i32.const 8
                local.set 2
                br 4 (;@2;)
              end
              local.get 4
              local.get 2
              i32.sub
              local.set 4
              local.get 3
              i32.load offset=8
              local.set 7
              local.get 2
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 7
                i32.load8_u
                i32.store8
                local.get 0
                i32.const 1
                i32.add
                local.set 0
                br 1 (;@5;)
              end
              local.get 2
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 2
                memory.copy
              end
              local.get 0
              local.get 2
              i32.add
              local.set 0
            end
            local.get 3
            i32.const 12
            i32.add
            local.tee 3
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 1
        local.set 5
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.store offset=24
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 2250
  ;; Public source: hb_hashmap_t<hb_vector_t<OT::HBFixed<OT::NumType<true, short, 2u>, 14u>, false> const*, unsigned int, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-table-var.cc | match: exact
  (func $fn_2250 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 12
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      local.get 1
      local.get 2
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 5
      i32.sub
      local.tee 2
      i32.shl
      local.tee 3
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      block  ;; label = @2
        local.get 1
        i32.const 536870911
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        local.get 3
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 3
      local.get 0
      i32.const -1
      local.get 2
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      i32.const 0
      local.set 1
      local.get 3
      i32.const 1
      i32.add
      i32.const 0
      local.get 3
      select
      local.set 3
      local.get 0
      i32.load offset=32
      local.set 6
      local.get 5
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 2
        i32.shl
        i32.const 848576
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 5
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 5
      i32.store offset=28
      local.get 0
      local.get 2
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 3
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load offset=4
          local.tee 4
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 4
            i32.const 2
            i32.shr_u
            local.get 2
            i32.const 8
            i32.add
            call $fn_4053
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    i32.const 1)
  ;; Function 2251
  (func $fn_2251 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    local.get 1
    local.get 2
    i32.mul
    i32.add
    local.set 17
    local.get 1
    i32.const 10
    i32.ge_u
    if  ;; label = @1
      i32.const 0
      local.get 2
      i32.sub
      local.set 19
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.add
        local.tee 9
        local.get 0
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 2
        i32.mul
        i32.add
        local.tee 7
        local.get 9
        local.get 7
        local.get 3
        call_indirect (type 3)
        i32.const 0
        i32.gt_s
        local.tee 5
        select
        local.tee 4
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.get 2
        i32.mul
        local.tee 16
        i32.add
        local.tee 12
        local.get 19
        i32.add
        local.tee 6
        local.get 3
        call_indirect (type 3)
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 7
          local.get 9
          local.get 5
          select
          local.tee 1
          local.get 6
          local.get 1
          local.get 6
          local.get 3
          call_indirect (type 3)
          i32.const 0
          i32.gt_s
          select
          local.set 4
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            local.get 12
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 13
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 2
              local.get 4
              i32.add
              local.tee 9
              local.get 4
              i32.const 1
              i32.add
              local.tee 1
              local.get 1
              local.get 9
              i32.lt_u
              select
              local.get 4
              i32.sub
              local.tee 7
              i32.const 16
              i32.lt_u
              if  ;; label = @6
                local.get 4
                local.set 1
                local.get 12
                local.set 5
                br 1 (;@5;)
              end
              local.get 12
              local.get 7
              i32.const -16
              i32.and
              local.tee 10
              i32.add
              local.set 5
              local.get 4
              local.get 10
              i32.add
              local.set 1
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 4
                local.get 8
                i32.add
                local.tee 6
                v128.load align=1
                local.set 22
                local.get 6
                local.get 8
                local.get 12
                i32.add
                local.tee 6
                v128.load align=1
                v128.store align=1
                local.get 6
                local.get 22
                v128.store align=1
                local.get 8
                i32.const 16
                i32.add
                local.tee 8
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 7
              local.get 10
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 1
              i32.load8_u
              local.set 4
              local.get 1
              local.get 5
              i32.load8_u
              i32.store8
              local.get 5
              local.get 4
              i32.store8
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 9
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 12
          local.tee 11
          local.set 4
          local.get 0
          local.tee 9
          local.set 6
          local.get 16
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 13
            br 1 (;@3;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.set 7
              block  ;; label = @6
                local.get 2
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 6
                    local.get 12
                    local.get 3
                    call_indirect (type 3)
                    i32.const 0
                    i32.gt_s
                    br_if 2 (;@6;)
                    local.get 6
                    local.get 7
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                  local.get 7
                  local.set 4
                  br 2 (;@5;)
                end
                loop  ;; label = @7
                  local.get 6
                  local.get 12
                  local.get 3
                  call_indirect (type 3)
                  local.tee 1
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  local.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      local.get 9
                      i32.le_u
                      br_if 0 (;@9;)
                      local.get 6
                      local.set 5
                      local.get 9
                      local.tee 1
                      local.get 2
                      i32.add
                      local.tee 13
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 4
                      local.get 13
                      i32.lt_u
                      select
                      local.get 1
                      i32.sub
                      local.tee 10
                      i32.const 16
                      i32.ge_u
                      if  ;; label = @10
                        local.get 6
                        local.get 10
                        i32.const -16
                        i32.and
                        local.tee 14
                        i32.add
                        local.set 5
                        local.get 1
                        local.get 14
                        i32.add
                        local.set 1
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 8
                          local.get 9
                          i32.add
                          local.tee 4
                          v128.load align=1
                          local.set 22
                          local.get 4
                          local.get 6
                          local.get 8
                          i32.add
                          local.tee 4
                          v128.load align=1
                          v128.store align=1
                          local.get 4
                          local.get 22
                          v128.store align=1
                          local.get 8
                          i32.const 16
                          i32.add
                          local.tee 8
                          local.get 14
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 10
                        local.get 14
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 1
                        i32.load8_u
                        local.set 4
                        local.get 1
                        local.get 5
                        i32.load8_u
                        i32.store8
                        local.get 5
                        local.get 4
                        i32.store8
                        local.get 5
                        i32.const 1
                        i32.add
                        local.set 5
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 1
                        local.get 13
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    local.get 9
                    i32.add
                    local.set 9
                  end
                  local.get 2
                  local.get 6
                  i32.add
                  local.tee 6
                  local.get 7
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 7
                local.set 4
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 6
                local.get 7
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 7
                i32.const 1
                i32.add
                local.set 20
                local.get 2
                local.get 7
                i32.sub
                local.set 21
                i32.const 0
                local.set 18
                local.get 7
                local.set 4
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      local.tee 13
                      local.get 19
                      i32.add
                      local.tee 4
                      local.get 12
                      local.get 3
                      call_indirect (type 3)
                      local.tee 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 11
                        local.get 19
                        i32.add
                        local.set 10
                        local.get 11
                        local.get 13
                        i32.le_u
                        br_if 1 (;@9;)
                        local.get 2
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 4
                        local.set 1
                        local.get 10
                        local.set 5
                        local.get 7
                        local.get 2
                        local.get 18
                        i32.mul
                        local.tee 15
                        i32.sub
                        local.tee 14
                        local.get 20
                        local.get 2
                        local.get 15
                        i32.add
                        i32.sub
                        local.tee 11
                        local.get 11
                        local.get 14
                        i32.lt_u
                        select
                        local.get 15
                        local.get 21
                        i32.add
                        i32.add
                        local.tee 14
                        i32.const 16
                        i32.ge_u
                        if  ;; label = @11
                          local.get 5
                          local.get 14
                          i32.const -16
                          i32.and
                          local.tee 15
                          i32.add
                          local.set 5
                          local.get 1
                          local.get 15
                          i32.add
                          local.set 1
                          i32.const 0
                          local.set 8
                          loop  ;; label = @12
                            local.get 4
                            local.get 8
                            i32.add
                            local.tee 11
                            v128.load align=1
                            local.set 22
                            local.get 11
                            local.get 8
                            local.get 10
                            i32.add
                            local.tee 11
                            v128.load align=1
                            v128.store align=1
                            local.get 11
                            local.get 22
                            v128.store align=1
                            local.get 8
                            i32.const 16
                            i32.add
                            local.tee 8
                            local.get 15
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 14
                          local.get 15
                          i32.eq
                          br_if 2 (;@9;)
                        end
                        loop  ;; label = @11
                          local.get 1
                          i32.load8_u
                          local.set 11
                          local.get 1
                          local.get 5
                          i32.load8_u
                          i32.store8
                          local.get 5
                          local.get 11
                          i32.store8
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 13
                          i32.lt_u
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 0
                      i32.ge_s
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 4
                        local.get 6
                        i32.le_u
                        br_if 0 (;@10;)
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        local.set 5
                        local.get 6
                        local.tee 1
                        local.get 2
                        i32.add
                        local.tee 13
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 7
                        local.get 13
                        i32.lt_u
                        select
                        local.get 1
                        i32.sub
                        local.tee 10
                        i32.const 16
                        i32.ge_u
                        if  ;; label = @11
                          local.get 4
                          local.get 10
                          i32.const -16
                          i32.and
                          local.tee 14
                          i32.add
                          local.set 5
                          local.get 1
                          local.get 14
                          i32.add
                          local.set 1
                          i32.const 0
                          local.set 8
                          loop  ;; label = @12
                            local.get 6
                            local.get 8
                            i32.add
                            local.tee 7
                            v128.load align=1
                            local.set 22
                            local.get 7
                            local.get 4
                            local.get 8
                            i32.add
                            local.tee 7
                            v128.load align=1
                            v128.store align=1
                            local.get 7
                            local.get 22
                            v128.store align=1
                            local.get 8
                            i32.const 16
                            i32.add
                            local.tee 8
                            local.get 14
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 10
                          local.get 14
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 1
                          i32.load8_u
                          local.set 7
                          local.get 1
                          local.get 5
                          i32.load8_u
                          i32.store8
                          local.get 5
                          local.get 7
                          i32.store8
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 13
                          i32.lt_u
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      local.get 6
                      i32.add
                      local.set 6
                      br 3 (;@6;)
                    end
                    local.get 10
                    local.set 11
                  end
                  local.get 18
                  i32.const 1
                  i32.add
                  local.set 18
                  local.get 4
                  local.get 6
                  i32.gt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.get 6
              i32.gt_u
              br_if 1 (;@4;)
            end
          end
          local.get 4
          local.get 9
          i32.sub
          local.set 16
          block  ;; label = @4
            local.get 0
            local.get 9
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            local.get 9
            i32.eq
            br_if 0 (;@4;)
            local.get 16
            local.get 9
            local.get 0
            i32.sub
            local.tee 1
            i32.lt_u
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.add
              local.set 6
              block  ;; label = @6
                local.get 0
                local.get 4
                i32.add
                local.get 9
                i32.sub
                local.tee 5
                local.get 0
                i32.const 1
                i32.add
                local.tee 1
                local.get 1
                local.get 5
                i32.lt_u
                select
                local.get 0
                i32.sub
                local.tee 9
                i32.const 16
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  local.set 1
                  local.get 6
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 6
                local.get 9
                i32.const -16
                i32.and
                local.tee 10
                i32.add
                local.set 5
                local.get 0
                local.get 10
                i32.add
                local.set 1
                i32.const 0
                local.set 8
                loop  ;; label = @7
                  local.get 0
                  local.get 8
                  i32.add
                  local.tee 7
                  v128.load align=1
                  local.set 22
                  local.get 7
                  local.get 6
                  local.get 8
                  i32.add
                  local.tee 7
                  v128.load align=1
                  v128.store align=1
                  local.get 7
                  local.get 22
                  v128.store align=1
                  local.get 8
                  i32.const 16
                  i32.add
                  local.tee 8
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 9
                local.get 10
                i32.eq
                br_if 2 (;@4;)
              end
              local.get 0
              local.get 16
              i32.add
              local.set 7
              loop  ;; label = @6
                local.get 1
                i32.load8_u
                local.set 6
                local.get 1
                local.get 5
                i32.load8_u
                i32.store8
                local.get 5
                local.get 6
                i32.store8
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 7
                i32.lt_u
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 0
            local.get 16
            i32.add
            local.set 6
            block  ;; label = @5
              local.get 9
              local.get 0
              i32.const 1
              i32.add
              local.tee 1
              local.get 1
              local.get 9
              i32.lt_u
              select
              local.get 0
              i32.sub
              local.tee 10
              i32.const 16
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.set 1
                local.get 6
                local.set 5
                br 1 (;@5;)
              end
              local.get 6
              local.get 10
              i32.const -16
              i32.and
              local.tee 12
              i32.add
              local.set 5
              local.get 0
              local.get 12
              i32.add
              local.set 1
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 0
                local.get 8
                i32.add
                local.tee 7
                v128.load align=1
                local.set 22
                local.get 7
                local.get 6
                local.get 8
                i32.add
                local.tee 7
                v128.load align=1
                v128.store align=1
                local.get 7
                local.get 22
                v128.store align=1
                local.get 8
                i32.const 16
                i32.add
                local.tee 8
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 10
              local.get 12
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 1
              i32.load8_u
              local.set 6
              local.get 1
              local.get 5
              i32.load8_u
              i32.store8
              local.get 5
              local.get 6
              i32.store8
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 9
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 11
          local.get 4
          i32.sub
          local.set 13
          local.get 4
          local.get 11
          i32.eq
          br_if 0 (;@3;)
          local.get 11
          local.get 17
          i32.eq
          br_if 0 (;@3;)
          local.get 17
          local.get 11
          i32.sub
          local.tee 10
          local.get 13
          i32.lt_u
          if  ;; label = @4
            local.get 4
            local.get 13
            i32.add
            local.set 6
            block  ;; label = @5
              local.get 4
              local.get 17
              i32.add
              local.get 11
              i32.sub
              local.tee 5
              local.get 4
              i32.const 1
              i32.add
              local.tee 1
              local.get 1
              local.get 5
              i32.lt_u
              select
              local.get 4
              i32.sub
              local.tee 9
              i32.const 16
              i32.lt_u
              if  ;; label = @6
                local.get 4
                local.set 1
                local.get 6
                local.set 5
                br 1 (;@5;)
              end
              local.get 6
              local.get 9
              i32.const -16
              i32.and
              local.tee 12
              i32.add
              local.set 5
              local.get 4
              local.get 12
              i32.add
              local.set 1
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 4
                local.get 8
                i32.add
                local.tee 7
                v128.load align=1
                local.set 22
                local.get 7
                local.get 6
                local.get 8
                i32.add
                local.tee 7
                v128.load align=1
                v128.store align=1
                local.get 7
                local.get 22
                v128.store align=1
                local.get 8
                i32.const 16
                i32.add
                local.tee 8
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 9
              local.get 12
              i32.eq
              br_if 2 (;@3;)
            end
            local.get 4
            local.get 10
            i32.add
            local.set 6
            loop  ;; label = @5
              local.get 1
              i32.load8_u
              local.set 4
              local.get 1
              local.get 5
              i32.load8_u
              i32.store8
              local.get 5
              local.get 4
              i32.store8
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 6
              i32.lt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 4
          local.get 10
          i32.add
          local.set 6
          block  ;; label = @4
            local.get 11
            local.get 4
            i32.const 1
            i32.add
            local.tee 1
            local.get 1
            local.get 11
            i32.lt_u
            select
            local.get 4
            i32.sub
            local.tee 9
            i32.const 16
            i32.lt_u
            if  ;; label = @5
              local.get 4
              local.set 1
              local.get 6
              local.set 5
              br 1 (;@4;)
            end
            local.get 6
            local.get 9
            i32.const -16
            i32.and
            local.tee 10
            i32.add
            local.set 5
            local.get 4
            local.get 10
            i32.add
            local.set 1
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 4
              local.get 8
              i32.add
              local.tee 7
              v128.load align=1
              local.set 22
              local.get 7
              local.get 6
              local.get 8
              i32.add
              local.tee 7
              v128.load align=1
              v128.store align=1
              local.get 7
              local.get 22
              v128.store align=1
              local.get 8
              i32.const 16
              i32.add
              local.tee 8
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 9
            local.get 10
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 1
            i32.load8_u
            local.set 4
            local.get 1
            local.get 5
            i32.load8_u
            i32.store8
            local.get 5
            local.get 4
            i32.store8
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 11
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 16
        local.get 2
        i32.div_u
        local.get 2
        local.get 3
        call $fn_2251
        local.get 17
        local.get 13
        i32.sub
        local.tee 0
        local.get 13
        local.get 2
        i32.div_u
        local.tee 1
        local.get 2
        i32.mul
        i32.add
        local.set 17
        local.get 1
        i32.const 10
        i32.ge_u
        br_if 0 (;@2;)
      end
    end
    local.get 17
    local.get 0
    local.get 2
    i32.add
    local.tee 1
    local.tee 7
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.add
      local.set 20
      local.get 1
      local.set 21
      i32.const 0
      local.set 18
      i32.const 0
      local.get 2
      i32.sub
      local.set 14
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 7
          i32.ge_u
          br_if 0 (;@3;)
          local.get 2
          local.get 18
          i32.mul
          local.tee 1
          local.get 0
          i32.add
          local.set 13
          local.get 1
          local.get 20
          i32.add
          local.set 11
          local.get 1
          local.get 21
          i32.add
          local.set 12
          i32.const 0
          local.set 16
          local.get 7
          local.set 6
          loop  ;; label = @4
            local.get 6
            local.get 14
            i32.add
            local.tee 4
            local.get 6
            local.get 3
            call_indirect (type 3)
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 4
            local.set 1
            local.get 6
            local.set 5
            block  ;; label = @5
              local.get 12
              local.get 2
              local.get 16
              i32.mul
              local.tee 15
              i32.sub
              local.tee 10
              local.get 11
              local.get 15
              i32.sub
              local.tee 9
              local.get 9
              local.get 10
              i32.lt_u
              select
              local.get 15
              local.get 13
              i32.sub
              i32.add
              local.tee 10
              i32.const 16
              i32.ge_u
              if  ;; label = @6
                local.get 6
                local.get 10
                i32.const -16
                i32.and
                local.tee 15
                i32.add
                local.set 5
                local.get 1
                local.get 15
                i32.add
                local.set 1
                i32.const 0
                local.set 8
                loop  ;; label = @7
                  local.get 4
                  local.get 8
                  i32.add
                  local.tee 9
                  v128.load align=1
                  local.set 22
                  local.get 9
                  local.get 6
                  local.get 8
                  i32.add
                  local.tee 9
                  v128.load align=1
                  v128.store align=1
                  local.get 9
                  local.get 22
                  v128.store align=1
                  local.get 8
                  i32.const 16
                  i32.add
                  local.tee 8
                  local.get 15
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 10
                local.get 15
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 1
                i32.load8_u
                local.set 9
                local.get 1
                local.get 5
                i32.load8_u
                i32.store8
                local.get 5
                local.get 9
                i32.store8
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 16
            i32.const 1
            i32.add
            local.set 16
            local.get 4
            local.tee 6
            local.get 0
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 18
        i32.const 1
        i32.add
        local.set 18
        local.get 2
        local.get 7
        i32.add
        local.tee 7
        local.get 17
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2252
  ;; Public source: bool OT::OffsetTo<OT::DeltaSetIndexMap, OT::NumType<true, unsigned int, 4u>, void, true>::serialize_serialize<OT::index_map_subset_plan_t&>(hb_serialize_context_t*, OT::index_map_subset_plan_t&) | third_party/externals/harfbuzz/src/hb-subset-table-var.cc | match: close
  (func $fn_2252 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store align=1
    local.get 1
    call $fn_239
    local.tee 7
    local.get 2
    i32.load offset=28
    local.tee 5
    i32.const 65535
    i32.gt_u
    i32.store8
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 65536
        i32.ge_u
        if  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 2
            i32.load offset=20
            local.tee 10
            local.get 2
            i32.load offset=16
            i32.add
            i32.const 7
            i32.add
            local.tee 9
            i32.const 3
            i32.shr_u
            local.set 5
            local.get 2
            i32.load offset=32
            local.set 13
            block  ;; label = @5
              local.get 2
              i32.load offset=28
              local.tee 8
              if  ;; label = @6
                local.get 10
                i32.const 17
                i32.sub
                i32.const -16
                i32.lt_u
                br_if 1 (;@5;)
                local.get 5
                i32.const 5
                i32.sub
                i32.const -4
                i32.lt_u
                br_if 1 (;@5;)
              end
              local.get 1
              i32.load offset=24
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.const 6
                  i32.add
                  local.tee 2
                  local.get 1
                  i32.load offset=4
                  local.tee 3
                  i32.sub
                  local.tee 6
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=8
                  local.get 3
                  i32.sub
                  local.get 6
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 3
                  i32.ne
                  if  ;; label = @8
                    local.get 6
                    if  ;; label = @9
                      local.get 3
                      i32.const 0
                      local.get 6
                      memory.fill
                    end
                    local.get 1
                    i32.load offset=4
                    local.set 3
                  end
                  local.get 1
                  local.get 3
                  local.get 6
                  i32.add
                  i32.store offset=4
                  local.get 3
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 7
                  local.get 5
                  i32.const 4
                  i32.shl
                  i32.const 240
                  i32.add
                  local.get 10
                  i32.const 1
                  i32.sub
                  i32.or
                  i32.store8 offset=1
                  local.get 7
                  local.get 8
                  i32.const 24
                  i32.shl
                  local.get 8
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 8
                  i32.const 8
                  i32.shr_u
                  i32.const 65280
                  i32.and
                  local.get 8
                  i32.const 24
                  i32.shr_u
                  i32.or
                  i32.or
                  i32.store offset=2 align=1
                  local.get 1
                  i32.load offset=24
                  br_if 2 (;@5;)
                  local.get 5
                  local.get 8
                  i32.mul
                  local.tee 2
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=8
                  local.get 1
                  i32.load offset=4
                  local.tee 3
                  i32.sub
                  local.get 2
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 2
                  if  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 3
                      i32.const 0
                      local.get 2
                      memory.fill
                    end
                    local.get 1
                    i32.load offset=4
                    local.set 3
                  end
                  local.get 1
                  local.get 2
                  local.get 3
                  i32.add
                  i32.store offset=4
                  local.get 3
                  i32.const 0
                  i32.ne
                  local.set 4
                  local.get 3
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 8
                  i32.eqz
                  br_if 2 (;@5;)
                  i32.const 1
                  local.get 9
                  i32.const 8
                  i32.lt_u
                  br_if 3 (;@4;)
                  drop
                  local.get 5
                  i32.const 3
                  i32.and
                  local.set 12
                  local.get 5
                  i32.const 1
                  i32.sub
                  i32.const 3
                  i32.lt_u
                  local.set 14
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 13
                      local.get 11
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 65535
                      i32.and
                      local.get 2
                      i32.const 16
                      i32.shr_u
                      local.get 10
                      i32.shl
                      i32.or
                      local.set 4
                      i32.const 0
                      local.set 7
                      local.get 5
                      local.set 2
                      local.get 12
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 3
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.tee 2
                          i32.add
                          local.get 4
                          i32.store8
                          local.get 4
                          i32.const 8
                          i32.shr_u
                          local.set 4
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          local.get 12
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 14
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 3
                      i32.sub
                      local.set 6
                      local.get 3
                      i32.const 2
                      i32.sub
                      local.set 9
                      local.get 3
                      i32.const 1
                      i32.sub
                      local.set 7
                      loop  ;; label = @10
                        local.get 2
                        local.get 7
                        i32.add
                        local.get 4
                        i32.store8
                        local.get 2
                        local.get 9
                        i32.add
                        local.get 4
                        i32.const 8
                        i32.shr_u
                        i32.store8
                        local.get 2
                        local.get 6
                        i32.add
                        local.get 4
                        i32.const 16
                        i32.shr_u
                        i32.store8
                        local.get 3
                        local.get 2
                        i32.const 4
                        i32.sub
                        local.tee 2
                        i32.add
                        local.get 4
                        i32.const 24
                        i32.shr_u
                        i32.store8
                        i32.const 0
                        local.set 4
                        local.get 2
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    local.get 5
                    i32.add
                    local.set 3
                    i32.const 1
                    local.set 4
                    local.get 11
                    i32.const 1
                    i32.add
                    local.tee 11
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                local.get 1
                i32.const 4
                i32.store offset=24
              end
            end
            local.get 4
          end
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        block (result i32)  ;; label = @3
          local.get 2
          i32.load offset=20
          local.tee 10
          local.get 2
          i32.load offset=16
          i32.add
          i32.const 7
          i32.add
          local.tee 9
          i32.const 3
          i32.shr_u
          local.set 5
          local.get 2
          i32.load offset=32
          local.set 13
          block  ;; label = @4
            local.get 2
            i32.load offset=28
            local.tee 8
            if  ;; label = @5
              local.get 10
              i32.const 17
              i32.sub
              i32.const -16
              i32.lt_u
              br_if 1 (;@4;)
              local.get 5
              i32.const 5
              i32.sub
              i32.const -4
              i32.lt_u
              br_if 1 (;@4;)
            end
            local.get 1
            i32.load offset=24
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.const 4
                i32.add
                local.tee 2
                local.get 1
                i32.load offset=4
                local.tee 3
                i32.sub
                local.tee 6
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=8
                local.get 3
                i32.sub
                local.get 6
                i32.lt_s
                br_if 0 (;@6;)
                local.get 2
                local.get 3
                i32.ne
                if  ;; label = @7
                  local.get 6
                  if  ;; label = @8
                    local.get 3
                    i32.const 0
                    local.get 6
                    memory.fill
                  end
                  local.get 1
                  i32.load offset=4
                  local.set 3
                end
                local.get 1
                local.get 3
                local.get 6
                i32.add
                i32.store offset=4
                local.get 3
                i32.eqz
                br_if 2 (;@4;)
                local.get 7
                local.get 8
                i32.const 8
                i32.shl
                local.get 8
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                i32.or
                i32.store16 offset=2 align=1
                local.get 7
                local.get 5
                i32.const 4
                i32.shl
                i32.const 240
                i32.add
                local.get 10
                i32.const 1
                i32.sub
                i32.or
                i32.store8 offset=1
                local.get 1
                i32.load offset=24
                br_if 2 (;@4;)
                local.get 5
                local.get 8
                i32.mul
                local.tee 2
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=8
                local.get 1
                i32.load offset=4
                local.tee 3
                i32.sub
                local.get 2
                i32.lt_s
                br_if 0 (;@6;)
                local.get 2
                if  ;; label = @7
                  local.get 2
                  if  ;; label = @8
                    local.get 3
                    i32.const 0
                    local.get 2
                    memory.fill
                  end
                  local.get 1
                  i32.load offset=4
                  local.set 3
                end
                local.get 1
                local.get 2
                local.get 3
                i32.add
                i32.store offset=4
                local.get 3
                i32.const 0
                i32.ne
                local.set 4
                local.get 3
                i32.eqz
                br_if 2 (;@4;)
                local.get 8
                i32.eqz
                br_if 2 (;@4;)
                i32.const 1
                local.get 9
                i32.const 8
                i32.lt_u
                br_if 3 (;@3;)
                drop
                local.get 5
                i32.const 3
                i32.and
                local.set 12
                local.get 5
                i32.const 1
                i32.sub
                i32.const 3
                i32.lt_u
                local.set 14
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 13
                    local.get 11
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 65535
                    i32.and
                    local.get 2
                    i32.const 16
                    i32.shr_u
                    local.get 10
                    i32.shl
                    i32.or
                    local.set 4
                    i32.const 0
                    local.set 7
                    local.get 5
                    local.set 2
                    local.get 12
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 3
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.tee 2
                        i32.add
                        local.get 4
                        i32.store8
                        local.get 4
                        i32.const 8
                        i32.shr_u
                        local.set 4
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 12
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 14
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 3
                    i32.sub
                    local.set 6
                    local.get 3
                    i32.const 2
                    i32.sub
                    local.set 9
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 7
                    loop  ;; label = @9
                      local.get 2
                      local.get 7
                      i32.add
                      local.get 4
                      i32.store8
                      local.get 2
                      local.get 9
                      i32.add
                      local.get 4
                      i32.const 8
                      i32.shr_u
                      i32.store8
                      local.get 2
                      local.get 6
                      i32.add
                      local.get 4
                      i32.const 16
                      i32.shr_u
                      i32.store8
                      local.get 3
                      local.get 2
                      i32.const 4
                      i32.sub
                      local.tee 2
                      i32.add
                      local.get 4
                      i32.const 24
                      i32.shr_u
                      i32.store8
                      i32.const 0
                      local.set 4
                      local.get 2
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  local.get 5
                  i32.add
                  local.set 3
                  i32.const 1
                  local.set 4
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 2 (;@4;)
              end
              local.get 1
              i32.const 4
              i32.store offset=24
            end
          end
          local.get 4
        end
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.const 1
        call $fn_240
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.load offset=44
          local.tee 6
          i32.const 8
          i32.add
          local.get 6
          i32.load offset=12
          i32.const 1
          i32.add
          local.tee 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.tee 9
          i32.const 0
          call $fn_223
          if  ;; label = @4
            block  ;; label = @5
              local.get 9
              local.get 6
              i32.load offset=12
              local.tee 5
              i32.le_u
              br_if 0 (;@5;)
              local.get 9
              local.get 5
              i32.sub
              i32.const 12
              i32.mul
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=16
              local.get 5
              i32.const 12
              i32.mul
              i32.add
              i32.const 0
              local.get 2
              memory.fill
            end
            local.get 6
            local.get 9
            i32.store offset=12
            local.get 6
            i32.load offset=16
            local.get 9
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            local.set 2
            br 1 (;@3;)
          end
          i32.const 1858944
          local.tee 2
          i32.const 810032
          i64.load
          i64.store
          i32.const 1858952
          i32.const 810040
          i32.load
          i32.store
        end
        local.get 1
        i32.load offset=44
        i32.load offset=8
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load offset=24
          i32.const 1
          i32.or
          i32.store offset=24
        end
        local.get 2
        local.get 7
        i32.store offset=8
        local.get 2
        local.get 2
        i32.load
        i32.const -64
        i32.and
        i32.const 4
        i32.or
        i32.store
        local.get 1
        i32.load offset=44
        i32.load
        local.set 1
        local.get 2
        i32.const 4
        i32.store
        local.get 2
        local.get 0
        local.get 1
        i32.sub
        i32.store offset=4
      end
      i32.const 1
      return
    end
    local.get 1
    call $fn_254
    i32.const 0)
  ;; Function 2253
  (func $fn_2253 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    local.get 0
    local.get 1
    i64.load align=4
    local.tee 11
    i64.store align=4
    local.get 1
    v128.load offset=8 align=4
    local.set 13
    local.get 1
    i64.load offset=24 align=4
    local.set 12
    local.get 1
    i32.load offset=32
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=40
    local.get 0
    local.get 2
    i32.store offset=36
    local.get 0
    local.get 1
    i32.store offset=32
    local.get 0
    local.get 12
    i64.store offset=24 align=4
    local.get 0
    local.get 13
    v128.store offset=8 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 11
      i32.wrap_i64
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 12
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 7
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=20
        local.tee 3
        local.get 0
        i32.load offset=16
        local.tee 4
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
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=36
        local.set 2
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u offset=4 align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=28
        end
        local.tee 4
        i32.const 9
        i32.shr_u
        local.set 5
        local.get 2
        i32.load offset=32
        local.set 8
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
              local.get 8
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              i32.load
              local.get 5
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
                  local.get 8
                  local.get 1
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.load
                  local.tee 10
                  local.get 5
                  i32.gt_s
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 10
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 6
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
            local.get 6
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
          local.get 4
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 4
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
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        local.get 0
        i32.load offset=8
        i32.add
        i32.store
        local.get 7
        call $fn_638
        local.get 0
        i32.load
        local.get 0
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 2254
  (func $fn_2254 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.get 5
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.sub
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.const 4
          i32.store offset=24
          return
        end
        local.get 4
        i32.const 0
        i32.store16 align=1
        local.get 0
        local.get 0
        i32.load offset=4
        local.tee 5
        i32.const 2
        i32.add
        i32.store offset=4
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 2
        i32.load16_u align=1
        local.tee 4
        i32.store16 align=1
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        i32.store16 align=1
        local.get 0
        call $fn_239
        drop
        block  ;; label = @3
          local.get 2
          i32.load16_u align=1
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 1
            local.get 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.tee 1
          i32.load16_u offset=4 align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 2
          i32.const 1
          i32.sub
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 32768
            i32.ne
            br_if 3 (;@1;)
            local.get 1
            local.get 0
            local.get 3
            call $fn_4112
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 1
          i32.load16_u offset=2 align=1
          local.tee 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 3
          i32.const 65535
          i32.and
          local.get 1
          i32.load16_u align=1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 4
          i32.const 65535
          i32.and
          i32.lt_u
          if (result i32)  ;; label = @4
            i32.const 6
          else
            local.get 3
            local.get 4
            i32.sub
            i32.const 65535
            i32.and
            i32.const 4
            local.get 2
            i32.sub
            i32.shr_u
            i32.const 1
            i32.shl
            i32.const 8
            i32.add
          end
          local.set 2
          local.get 0
          i32.load offset=24
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.sub
          i32.gt_s
          if  ;; label = @4
            local.get 0
            i32.const 4
            i32.store offset=24
            br 3 (;@1;)
          end
          local.get 0
          local.get 2
          local.get 3
          i32.add
          i32.store offset=4
          local.get 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          local.get 2
          memory.copy
        end
        local.get 0
        i32.const 1
        call $fn_240
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=44
          local.tee 1
          i32.const 8
          i32.add
          local.get 1
          i32.load offset=12
          i32.const 1
          i32.add
          local.tee 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.tee 2
          i32.const 0
          call $fn_223
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 1
              i32.load offset=12
              local.tee 3
              i32.le_u
              br_if 0 (;@5;)
              local.get 2
              local.get 3
              i32.sub
              i32.const 12
              i32.mul
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=16
              local.get 3
              i32.const 12
              i32.mul
              i32.add
              i32.const 0
              local.get 4
              memory.fill
            end
            local.get 1
            local.get 2
            i32.store offset=12
            local.get 1
            i32.load offset=16
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            local.set 4
            br 1 (;@3;)
          end
          i32.const 1858944
          local.tee 4
          i32.const 810032
          i64.load
          i64.store
          i32.const 1858952
          i32.const 810040
          i32.load
          i32.store
        end
        local.get 0
        i32.load offset=44
        i32.load offset=8
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=24
          i32.const 1
          i32.or
          i32.store offset=24
        end
        local.get 4
        local.get 6
        i32.store offset=8
        local.get 4
        local.get 4
        i32.load
        i32.const -64
        i32.and
        i32.const 2
        i32.or
        i32.store
        local.get 0
        i32.load offset=44
        i32.load
        local.set 0
        local.get 4
        i32.const 2
        i32.store
        local.get 4
        local.get 5
        local.get 0
        i32.sub
        i32.store offset=4
      end
      return
    end
    local.get 0
    call $fn_254)
  ;; Function 2255
  (func $fn_2255 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 6
    local.get 3
    i32.store offset=60
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=8
      local.get 3
      i32.load offset=4
      local.tee 10
      i32.sub
      i32.const 3
      i32.le_s
      if  ;; label = @2
        local.get 3
        i32.const 4
        i32.store offset=24
        br 1 (;@1;)
      end
      local.get 10
      i32.const 0
      i32.store align=1
      local.get 3
      local.get 3
      i32.load offset=4
      local.tee 3
      i32.const 4
      i32.add
      i32.store offset=4
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.set 11
      local.get 10
      i32.const 0
      i32.store16 align=1
      block  ;; label = @2
        local.get 0
        i32.load16_u align=1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.tee 3
        call $fn_239
        drop
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 0
              i32.load16_u align=1
              local.tee 1
              if (result i32)  ;; label = @6
                local.get 0
                local.get 1
                i32.const 8
                i32.shl
                local.get 1
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.add
              else
                i32.const 810032
              end
              local.set 4
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.load offset=60
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 1
                    i32.load align=1
                    local.tee 1
                    i32.const 1702521203
                    i32.eq
                    if  ;; label = @9
                      local.get 11
                      i32.load offset=12
                      local.tee 1
                      i32.load offset=24
                      br_if 2 (;@7;)
                      local.get 1
                      i32.load offset=8
                      local.get 1
                      i32.load offset=4
                      local.tee 5
                      i32.sub
                      i32.const 9
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 1
                      local.get 5
                      i32.const 10
                      i32.add
                      i32.store offset=4
                      local.get 5
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 5
                      local.get 4
                      i64.load align=1
                      i64.store align=1
                      local.get 5
                      local.get 4
                      i32.load16_u offset=8 align=1
                      i32.store16 offset=8 align=1
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 24
                    i32.shl
                    local.get 1
                    i32.const 65280
                    i32.and
                    i32.const 8
                    i32.shl
                    i32.or
                    local.tee 1
                    i32.const 1668677632
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      i32.const 1936916480
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 11
                      i32.load offset=12
                      local.tee 1
                      i32.load offset=24
                      br_if 2 (;@7;)
                      local.get 1
                      i32.load offset=8
                      local.get 1
                      i32.load offset=4
                      local.tee 5
                      i32.sub
                      i32.const 3
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 1
                      local.get 5
                      i32.const 4
                      i32.add
                      i32.store offset=4
                      local.get 5
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 5
                      local.get 4
                      i32.load align=1
                      i32.store align=1
                      br 1 (;@8;)
                    end
                    local.get 11
                    i32.load offset=12
                    local.tee 1
                    i32.load offset=24
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load16_u offset=12 align=1
                    local.tee 5
                    i32.const 8
                    i32.shl
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.const 3
                    i32.mul
                    i32.const 14
                    i32.add
                    local.tee 5
                    local.get 1
                    i32.load offset=8
                    local.get 1
                    i32.load offset=4
                    local.tee 7
                    i32.sub
                    i32.gt_s
                    br_if 2 (;@6;)
                    local.get 1
                    local.get 5
                    local.get 7
                    i32.add
                    i32.store offset=4
                    local.get 7
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 4
                    local.get 5
                    memory.copy
                  end
                  i32.const 1
                  local.set 8
                end
                local.get 8
                br 1 (;@5;)
              end
              local.get 1
              i32.const 4
              i32.store offset=24
              i32.const 0
            end
            if  ;; label = @5
              local.get 3
              i32.const 1
              call $fn_240
              local.tee 8
              i32.eqz
              br_if 3 (;@2;)
              local.get 3
              i32.load offset=24
              br_if 3 (;@2;)
              local.get 3
              i32.load offset=44
              local.tee 1
              i32.const 8
              i32.add
              local.get 1
              i32.load offset=12
              i32.const 1
              i32.add
              local.tee 4
              i32.const 0
              local.get 4
              i32.const 0
              i32.gt_s
              select
              local.tee 4
              i32.const 0
              call $fn_223
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 4
                local.get 1
                i32.load offset=12
                local.tee 5
                i32.le_u
                br_if 0 (;@6;)
                local.get 4
                local.get 5
                i32.sub
                i32.const 12
                i32.mul
                local.tee 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=16
                local.get 5
                i32.const 12
                i32.mul
                i32.add
                i32.const 0
                local.get 7
                memory.fill
              end
              local.get 1
              local.get 4
              i32.store offset=12
              local.get 1
              i32.load offset=16
              local.get 4
              i32.const 12
              i32.mul
              i32.add
              i32.const 12
              i32.sub
              local.set 4
              br 2 (;@3;)
            end
            local.get 3
            call $fn_254
            br 2 (;@2;)
          end
          i32.const 1858944
          local.tee 4
          i32.const 810032
          i64.load
          i64.store
          i32.const 1858952
          i32.const 810040
          i32.load
          i32.store
        end
        local.get 3
        i32.load offset=44
        i32.load offset=8
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load offset=24
          i32.const 1
          i32.or
          i32.store offset=24
        end
        local.get 4
        local.get 8
        i32.store offset=8
        local.get 4
        local.get 4
        i32.load
        i32.const -64
        i32.and
        i32.const 2
        i32.or
        i32.store
        local.get 3
        i32.load offset=44
        i32.load
        local.set 1
        local.get 4
        i32.const 2
        i32.store
        local.get 4
        local.get 10
        local.get 1
        i32.sub
        i32.store offset=4
      end
      local.get 2
      i32.const 12
      i32.add
      local.set 5
      local.get 0
      i32.const 4
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 1
          br 1 (;@2;)
        end
        local.get 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 9
        local.get 2
        i32.load offset=12
        local.tee 7
        i32.load offset=32
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 9
          i32.const 1
          i32.shl
          i32.add
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        i32.const 4
        i32.add
        local.set 1
        local.get 7
        i32.load offset=28
        local.set 16
        local.get 9
        local.set 12
        loop  ;; label = @3
          block  ;; label = @4
            local.get 8
            local.get 4
            i32.load16_u align=1
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 13
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 16
            i32.rem_u
            local.tee 0
            i32.const 12
            i32.mul
            i32.add
            local.tee 3
            i32.load offset=4
            local.tee 14
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            local.get 3
            i32.load
            i32.ne
            if  ;; label = @5
              local.get 7
              i32.load offset=24
              local.set 17
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 8
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 0
                i32.add
                local.get 17
                i32.and
                local.tee 0
                i32.const 12
                i32.mul
                i32.add
                local.tee 18
                i32.load offset=4
                local.tee 14
                i32.const 2
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 18
                i32.load
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 14
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.set 1
            local.get 15
            local.set 9
            br 2 (;@2;)
          end
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 15
          i32.const 1
          i32.add
          local.set 15
          local.get 12
          i32.const 1
          i32.sub
          local.tee 12
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 12
      end
      local.get 11
      i32.load offset=12
      local.set 0
      local.get 6
      i32.const 848416
      i32.store offset=52
      local.get 6
      local.get 9
      i32.store offset=44
      local.get 6
      local.get 5
      i32.store offset=56
      local.get 6
      local.get 5
      i32.store offset=48
      local.get 6
      local.get 6
      v128.load offset=44 align=4
      v128.store offset=16 align=8
      local.get 6
      local.get 12
      i32.store offset=40
      local.get 6
      local.get 1
      i32.store offset=36
      local.get 6
      local.get 6
      i64.load offset=36 align=4
      i64.store offset=8
      local.get 10
      i32.const 2
      i32.add
      local.get 0
      local.get 2
      local.get 6
      i32.const 8
      i32.add
      call $fn_4087
      i32.const 1
      local.set 4
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0
    local.get 4)
  ;; Function 2256
  ;; Public source: bool OT::OffsetTo<OT::ClassDef, OT::NumType<true, unsigned short, 2u>, void, true>::serialize_subset<OT::ContextFormat2_5<OT::Layout::SmallTypes>, hb_map_t*>(hb_subset_context_t*, OT::OffsetTo<OT::ClassDef, OT::NumType<true, unsigned short, 2u>, void, true> const&, OT::ContextFormat2_5<OT::Layout::SmallTypes> const*, hb_map_t*&&) | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: exact
  (func $fn_2256 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.const 0
    i32.store16 align=1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load16_u align=1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.tee 5
          call $fn_239
          drop
          local.get 4
          i32.load
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load16_u align=1
                  local.tee 2
                  if (result i32)  ;; label = @8
                    local.get 3
                    local.get 2
                    i32.const 8
                    i32.shl
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.add
                  else
                    i32.const 810032
                  end
                  local.tee 2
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
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 2
                local.get 1
                local.get 4
                i32.const 1
                i32.const 1
                i32.const 0
                call $fn_2263
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 2
              local.get 1
              local.get 4
              i32.const 1
              i32.const 1
              i32.const 0
              call $fn_2262
              br_if 1 (;@4;)
            end
            local.get 5
            call $fn_254
            br 1 (;@3;)
          end
          local.get 5
          i32.const 1
          call $fn_240
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=44
          local.tee 1
          i32.const 8
          i32.add
          local.get 1
          i32.load offset=12
          i32.const 1
          i32.add
          local.tee 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.tee 2
          i32.const 0
          call $fn_223
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 2
            local.get 1
            i32.load offset=12
            local.tee 3
            i32.le_u
            br_if 0 (;@4;)
            local.get 2
            local.get 3
            i32.sub
            i32.const 12
            i32.mul
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=16
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            i32.const 0
            local.get 4
            memory.fill
          end
          local.get 1
          local.get 2
          i32.store offset=12
          local.get 1
          i32.load offset=16
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          local.set 2
          br 2 (;@1;)
        end
        return
      end
      i32.const 1858944
      local.tee 2
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
    end
    local.get 5
    i32.load offset=44
    i32.load offset=8
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=24
      i32.const 1
      i32.or
      i32.store offset=24
    end
    local.get 2
    local.get 6
    i32.store offset=8
    local.get 2
    local.get 2
    i32.load
    i32.const -64
    i32.and
    i32.const 2
    i32.or
    i32.store
    local.get 5
    i32.load offset=44
    i32.load
    local.set 1
    local.get 2
    i32.const 2
    i32.store
    local.get 2
    local.get 0
    local.get 1
    i32.sub
    i32.store offset=4)
  ;; Function 2257
  ;; Public source: OT::serialize_lookuprecord_array(hb_serialize_context_t*, hb_array_t<OT::LookupRecord const>, hb_map_t const*) | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: exact
  (func $fn_2257 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 3
    i32.load offset=32
    local.tee 5
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    local.set 11
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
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
          local.tee 6
          i32.const 506952113
          i32.mul
          i32.const 1073741823
          i32.and
          local.get 3
          i32.load offset=28
          i32.rem_u
          local.tee 2
          i32.const 12
          i32.mul
          i32.add
          local.tee 4
          i32.load offset=4
          local.tee 7
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 3
            i32.load offset=24
            local.set 8
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 5
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 2
              i32.add
              local.get 8
              i32.and
              local.tee 2
              i32.const 12
              i32.mul
              i32.add
              local.tee 10
              i32.load offset=4
              local.tee 7
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 10
              i32.load
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 2
          local.get 0
          i32.load offset=24
          br_if 2 (;@1;)
          i32.const 4
          local.set 4
          block  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=8
            local.get 0
            i32.load offset=4
            local.tee 5
            i32.sub
            i32.const 4
            i32.ge_s
            if (result i32)  ;; label = @5
              local.get 0
              local.get 5
              i32.const 4
              i32.add
              i32.store offset=4
              local.get 5
              i32.eqz
              br_if 4 (;@1;)
              local.get 5
              local.get 1
              i32.load align=1
              i32.store align=1
              local.get 1
              i32.load16_u offset=2 align=1
              local.set 2
              local.get 5
              block (result i32)  ;; label = @6
                i32.const 810708
                local.get 3
                i32.load offset=32
                local.tee 6
                i32.eqz
                br_if 0 (;@6;)
                drop
                i32.const 810708
                local.get 6
                local.get 2
                i32.const 8
                i32.shl
                local.get 2
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.tee 7
                i32.const 506952113
                i32.mul
                i32.const 1073741823
                i32.and
                local.get 3
                i32.load offset=28
                i32.rem_u
                local.tee 2
                i32.const 12
                i32.mul
                i32.add
                local.tee 4
                i32.load offset=4
                local.tee 8
                i32.const 2
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                drop
                block  ;; label = @7
                  local.get 7
                  local.get 4
                  i32.load
                  i32.ne
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=24
                    local.set 10
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 6
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 2
                      i32.add
                      local.get 10
                      i32.and
                      local.tee 2
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 5
                      i32.load offset=4
                      local.tee 8
                      i32.const 2
                      i32.and
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 5
                      i32.load
                      local.get 7
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 6
                  local.get 2
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.const 8
                  i32.add
                  i32.const 810708
                  local.get 8
                  i32.const 1
                  i32.and
                  select
                  br 1 (;@6;)
                end
                i32.const 810708
              end
              local.tee 2
              i32.load
              local.tee 4
              i32.const 8
              i32.shl
              local.get 4
              i32.const 65535
              i32.and
              local.tee 4
              i32.const 8
              i32.shr_u
              i32.or
              i32.store16 offset=2 align=1
              local.get 2
              i32.load
              local.get 4
              i32.eq
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=24
              i32.const 8
              i32.or
            else
              i32.const 4
            end
            i32.store offset=24
            i32.const 0
            return
          end
          local.get 9
          i32.const 1
          i32.add
          local.set 9
        end
        local.get 11
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.load offset=32
          local.set 5
          br 1 (;@2;)
        end
      end
      local.get 9
      local.set 2
    end
    local.get 2)
  ;; Function 2258
  ;; Public source: hb_map_iter_t<hb_bit_set_invertible_t::iter_t, hb_map_t const&, (hb_function_sortedness_t)1, (void*)0>::__end__() const | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: exact
  (func $fn_2258 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.load offset=8
    i32.store offset=16
    local.get 2
    local.get 1
    i64.load align=4
    i64.store offset=8
    local.get 2
    i32.load offset=12
    local.tee 3
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.add
      i32.const 4
      i32.or
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 4
          i32.load8_u offset=36
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 5
            call $fn_221
            drop
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.store offset=28
          local.get 3
          i32.const -2
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const -1
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.store offset=24
          local.get 4
          local.get 2
          i32.const 24
          i32.add
          local.tee 6
          call $fn_221
          drop
          local.get 2
          local.get 3
          i32.const 1
          i32.add
          local.tee 7
          local.get 2
          i32.load offset=24
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=24
            local.get 4
            local.get 2
            i32.const 28
            i32.add
            local.get 6
            call $fn_256
            local.get 2
            i32.load offset=24
            i32.const 1
            i32.add
          else
            local.get 7
          end
          i32.store offset=12
        end
        local.get 2
        i32.load offset=16
        local.tee 3
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.const 1
          i32.sub
          i32.store offset=16
        end
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 2
    i64.load offset=8
    i64.store align=4
    local.get 0
    local.get 2
    i32.load offset=16
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2259
  (func $fn_2259 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 1
    i32.load offset=16
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=24
    local.get 0
    local.get 2
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store offset=16
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 0
        i32.load offset=16
        local.get 0
        i32.load offset=12
        local.get 1
        i32.add
        i32.and
        local.tee 8
        i32.const 9
        i32.shr_u
        local.set 6
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.atomic.load offset=20
        local.set 1
        local.get 2
        i32.load offset=32
        local.set 9
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 1
              local.get 2
              i32.load offset=28
              local.tee 3
              i32.ge_u
              br_if 0 (;@5;)
              local.get 9
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.tee 1
              i32.load
              local.get 6
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 1
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 3
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  local.get 1
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 7
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 10
                  i32.load
                  local.tee 11
                  local.get 6
                  i32.gt_s
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 11
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 7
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
            local.get 7
            i32.atomic.store offset=20
            local.get 2
            i32.load offset=44
            local.get 10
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
          local.get 8
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          i64.load offset=8
          local.get 8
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
        i32.ne
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          i32.load
          local.tee 3
          i32.load8_u offset=36
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 5
            call $fn_221
            drop
            br 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.load
          local.tee 1
          i32.store offset=12
          local.get 1
          i32.const -2
          i32.eq
          if  ;; label = @4
            local.get 5
            i32.const -1
            i32.store
            br 1 (;@3;)
          end
          local.get 4
          local.get 1
          i32.store offset=8
          local.get 3
          local.get 4
          i32.const 8
          i32.add
          local.tee 6
          call $fn_221
          drop
          local.get 5
          local.get 1
          i32.const 1
          i32.add
          local.tee 2
          local.get 4
          i32.load offset=8
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 4
            local.get 1
            i32.store offset=8
            local.get 3
            local.get 4
            i32.const 12
            i32.add
            local.get 6
            call $fn_256
            local.get 4
            i32.load offset=8
            i32.const 1
            i32.add
          else
            local.get 2
          end
          i32.store
        end
        local.get 0
        i32.load offset=8
        local.tee 1
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          i32.store offset=8
        end
        local.get 5
        i32.load
        local.tee 1
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2260
  (func $fn_2260 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store16 align=1
    block  ;; label = @1
      local.get 2
      i32.load16_u align=1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_239
      drop
      block  ;; label = @2
        local.get 2
        i32.load16_u align=1
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 3
          local.get 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
        else
          i32.const 810032
        end
        local.tee 2
        i32.load16_u offset=4 align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 3
        i32.const 1
        i32.sub
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 32768
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          local.get 1
          local.get 5
          i32.load
          call $fn_4112
          i32.const 0
          i32.ne
          local.set 7
          br 1 (;@2;)
        end
        local.get 2
        i32.load16_u offset=2 align=1
        local.tee 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 5
        i32.const 65535
        i32.and
        local.get 2
        i32.load16_u align=1
        local.tee 6
        i32.const 8
        i32.shl
        local.get 6
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 6
        i32.const 65535
        i32.and
        i32.lt_u
        if (result i32)  ;; label = @3
          i32.const 6
        else
          local.get 5
          local.get 6
          i32.sub
          i32.const 65535
          i32.and
          i32.const 4
          local.get 3
          i32.sub
          i32.shr_u
          i32.const 1
          i32.shl
          i32.const 8
          i32.add
        end
        local.set 3
        local.get 1
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.gt_s
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.store offset=24
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        local.get 5
        i32.add
        i32.store offset=4
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        if  ;; label = @3
          local.get 5
          local.get 2
          local.get 3
          memory.copy
        end
        i32.const 1
        local.set 7
      end
      local.get 1
      i32.const 1
      call $fn_240
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=44
        local.tee 2
        i32.const 8
        i32.add
        local.get 2
        i32.load offset=12
        i32.const 1
        i32.add
        local.tee 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.tee 3
        i32.const 0
        call $fn_223
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 2
            i32.load offset=12
            local.tee 5
            i32.le_u
            br_if 0 (;@4;)
            local.get 3
            local.get 5
            i32.sub
            i32.const 12
            i32.mul
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=16
            local.get 5
            i32.const 12
            i32.mul
            i32.add
            i32.const 0
            local.get 6
            memory.fill
          end
          local.get 2
          local.get 3
          i32.store offset=12
          local.get 2
          i32.load offset=16
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          local.set 2
          br 1 (;@2;)
        end
        i32.const 1858944
        local.tee 2
        i32.const 810032
        i64.load
        i64.store
        i32.const 1858952
        i32.const 810040
        i32.load
        i32.store
      end
      local.get 1
      i32.load offset=44
      i32.load offset=8
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.or
        i32.store offset=24
      end
      local.get 2
      local.get 8
      i32.store offset=8
      local.get 2
      local.get 2
      i32.load
      i32.const -64
      i32.and
      i32.const 2
      i32.or
      i32.store
      local.get 1
      i32.load offset=44
      i32.load
      local.set 1
      local.get 2
      local.get 4
      i32.const 6
      i32.shl
      i32.const 2
      i32.or
      i32.store
      local.get 2
      local.get 0
      local.get 1
      i32.sub
      i32.store offset=4
    end
    local.get 7)
  ;; Function 2261
  ;; Public source: hb_vector_t<OT::delta_row_encoding_t, false>::_malloc_move(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  (func $fn_2261 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          i32.const -2
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 5
        i32.shl
        call $malloc
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 0
        i32.load offset=4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 5
            i32.const 5
            i32.shl
            local.tee 6
            i32.add
            local.tee 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 2
            local.get 0
            i32.load offset=8
            local.get 6
            i32.add
            local.tee 1
            i32.load
            i32.store
            local.get 1
            i32.const 0
            i32.store
            local.get 2
            i32.load offset=4
            local.set 3
            local.get 2
            local.get 1
            i32.load offset=4
            i32.store offset=4
            local.get 1
            local.get 3
            i32.store offset=4
            local.get 2
            local.get 1
            i32.load offset=8
            i32.store offset=8
            local.get 1
            i32.const 0
            i32.store offset=8
            local.get 2
            local.get 1
            i64.load offset=12 align=4
            i64.store offset=12 align=4
            local.get 2
            i32.load offset=20
            local.set 3
            local.get 2
            local.get 1
            i32.load offset=20
            i32.store offset=20
            local.get 1
            local.get 3
            i32.store offset=20
            local.get 2
            i32.load offset=24
            local.set 3
            local.get 2
            local.get 1
            i32.load offset=24
            i32.store offset=24
            local.get 1
            local.get 3
            i32.store offset=24
            local.get 2
            local.get 1
            i32.load offset=28
            i32.store offset=28
            local.get 1
            i32.const 0
            i32.store offset=28
            local.get 0
            i32.load offset=8
            local.get 6
            i32.add
            local.tee 1
            i32.load offset=20
            i32.const 1
            i32.sub
            i32.const -3
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=24
              local.get 1
              i32.load offset=28
              call $free
            end
            local.get 1
            i32.const 0
            i32.store offset=28
            local.get 1
            i64.const 0
            i64.store offset=20 align=4
            local.get 1
            i32.load
            i32.const 1
            i32.sub
            i32.const -3
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=4
              local.get 1
              i32.load offset=8
              call $free
            end
            local.get 1
            i32.const 0
            i32.store offset=8
            local.get 1
            i64.const 0
            i64.store align=4
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 0
            i32.load offset=4
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load
        i32.const 1
        i32.sub
        i32.const -2
        i32.ge_u
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 4)
  ;; Function 2262
  ;; Public source: OT::ClassDefFormat2_4<OT::Layout::SmallTypes>::subset(hb_subset_context_t*, hb_map_t*, bool, bool, OT::Layout::Common::Coverage const*) const | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: close
  (func $fn_2262 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 i64 i64 i64 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 5
    i32.store offset=108
    local.get 1
    i32.load offset=8
    local.set 16
    local.get 6
    i32.const 0
    i32.store offset=104
    local.get 6
    i64.const 0
    i64.store offset=96 align=4
    local.get 6
    i32.const 1
    i32.atomic.store offset=44
    local.get 6
    i32.const 1
    i32.atomic.store8 offset=48
    local.get 6
    i32.const 0
    i32.atomic.store offset=52
    local.get 6
    i32.const 0
    i32.store offset=60
    local.get 6
    i32.const 1
    i32.store8 offset=56
    local.get 6
    i32.const 0
    i32.atomic.store offset=64
    local.get 6
    i32.const 0
    i32.store8 offset=92
    local.get 6
    i64.const 0
    i64.store offset=84 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=68 align=4
    local.get 16
    i32.const 604
    i32.add
    local.tee 9
    call $fn_300
    local.set 13
    local.get 0
    i32.load16_u offset=2 align=1
    local.tee 10
    i32.const 8
    i32.shl
    local.get 10
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 65535
    i32.and
    local.tee 7
    i32.const 6
    i32.mul
    local.set 12
    local.get 6
    i32.const 56
    i32.add
    local.set 20
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 4
          i32.add
          local.tee 11
          local.set 5
          local.get 12
          i32.const 6
          i32.sub
          local.tee 14
          i32.const 24
          i32.ge_u
          if  ;; label = @4
            local.get 11
            local.get 14
            i32.const 6
            i32.div_u
            i32.const 1
            i32.add
            local.tee 5
            local.get 5
            i32.const 3
            i32.and
            local.tee 5
            i32.const 4
            local.get 5
            select
            i32.sub
            local.tee 14
            i32.const 6
            i32.mul
            i32.add
            local.set 5
            loop  ;; label = @5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.get 11
              local.get 8
              i32.const 6
              i32.mul
              i32.add
              local.tee 15
              v128.load align=1
              local.tee 26
              local.get 15
              v128.load64_zero offset=16 align=1
              local.tee 27
              i8x16.shuffle 2 3 8 9 14 15 20 21 0 1 0 1 0 1 0 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
              local.tee 28
              i32x4.extend_low_i16x8_u
              local.get 26
              local.get 27
              i8x16.shuffle 0 1 6 7 12 13 18 19 0 1 0 1 0 1 0 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
              local.tee 26
              i32x4.extend_low_i16x8_u
              i32x4.sub
              v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
              i32x4.add
              local.get 28
              local.get 26
              i16x8.lt_u
              i32x4.extend_low_i16x8_s
              v128.bitselect
              local.get 25
              i32x4.add
              local.set 25
              local.get 8
              i32.const 4
              i32.add
              local.tee 8
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 25
            local.get 25
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.add
            local.tee 25
            local.get 25
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.add
            i32x4.extract_lane 0
            local.set 8
          end
          local.get 0
          local.get 12
          i32.add
          i32.const 4
          i32.add
          local.set 14
          i32.const 32
          local.get 7
          i32.clz
          i32.sub
          i32.const 0
          local.get 10
          select
          local.get 13
          i32.mul
          local.set 13
          loop  ;; label = @4
            local.get 8
            local.get 5
            i32.load16_u offset=2 align=1
            local.tee 7
            i32.const 8
            i32.shl
            local.get 7
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 7
            local.get 5
            i32.load16_u align=1
            local.tee 15
            i32.const 8
            i32.shl
            local.get 15
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 15
            i32.sub
            i32.const 1
            i32.add
            i32.const 0
            local.get 7
            local.get 15
            i32.ge_u
            select
            i32.add
            local.set 8
            local.get 5
            i32.const 6
            i32.add
            local.tee 5
            local.get 14
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 8
          local.get 13
          i32.le_u
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.const 112
          i32.add
          local.tee 5
          local.get 9
          call $fn_271
          local.tee 13
          i32.load offset=8
          i32.store offset=32
          local.get 6
          local.get 13
          i64.load align=4
          i64.store offset=24
          local.get 5
          local.get 9
          call $fn_271
          drop
          local.get 6
          i32.load offset=28
          local.tee 7
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
          local.get 6
          i32.const 24
          i32.add
          i32.const 4
          i32.or
          local.set 17
          i32.const 810032
          i64.load
          local.set 29
          i32.const 0
          local.set 9
          i32.const 0
          local.set 14
          i32.const 0
          local.set 13
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load16_u offset=2 align=1
              local.tee 5
              i32.eqz
              if  ;; label = @6
                i32.const 810682
                local.set 10
                br 1 (;@5;)
              end
              local.get 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.sub
              local.set 5
              i32.const 0
              local.set 8
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 11
                  local.get 5
                  local.get 8
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 12
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 10
                  i32.load16_u align=1
                  local.tee 15
                  i32.const 8
                  i32.shl
                  local.get 15
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.get 7
                  i32.le_u
                  if  ;; label = @8
                    local.get 7
                    local.get 10
                    i32.load16_u offset=2 align=1
                    local.tee 8
                    i32.const 8
                    i32.shl
                    local.get 8
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.le_u
                    br_if 3 (;@5;)
                    local.get 12
                    i32.const 1
                    i32.add
                    local.set 8
                    br 1 (;@7;)
                  end
                  local.get 12
                  i32.const 1
                  i32.sub
                  local.set 5
                end
                local.get 5
                local.get 8
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 810682
              local.set 10
            end
            block  ;; label = @5
              local.get 10
              i32.load16_u offset=4 align=1
              local.tee 15
              i32.eqz
              br_if 0 (;@5;)
              block (result i32)  ;; label = @6
                i32.const 810708
                local.get 16
                i32.load offset=536
                local.tee 12
                i32.eqz
                br_if 0 (;@6;)
                drop
                i32.const 810708
                local.get 12
                local.get 7
                i32.const 506952113
                i32.mul
                i32.const 1073741823
                i32.and
                local.get 16
                i32.load offset=532
                i32.rem_u
                local.tee 5
                i32.const 12
                i32.mul
                i32.add
                local.tee 8
                i32.load offset=4
                local.tee 10
                i32.const 2
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                drop
                block  ;; label = @7
                  local.get 7
                  local.get 8
                  i32.load
                  i32.ne
                  if  ;; label = @8
                    local.get 16
                    i32.load offset=528
                    local.set 18
                    i32.const 0
                    local.set 8
                    loop  ;; label = @9
                      local.get 12
                      local.get 8
                      i32.const 1
                      i32.add
                      local.tee 8
                      local.get 5
                      i32.add
                      local.get 18
                      i32.and
                      local.tee 5
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 19
                      i32.load offset=4
                      local.tee 10
                      i32.const 2
                      i32.and
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 19
                      i32.load
                      local.get 7
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 12
                  local.get 5
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.const 8
                  i32.add
                  i32.const 810708
                  local.get 10
                  i32.const 1
                  i32.and
                  select
                  br 1 (;@6;)
                end
                i32.const 810708
              end
              i32.load
              local.tee 10
              i32.const -1
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=108
              local.tee 5
              if  ;; label = @6
                local.get 5
                local.get 7
                call $fn_301
                i32.const -1
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 15
              i32.const 8
              i32.shl
              local.get 15
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.set 12
              local.get 14
              i32.const 1
              i32.add
              local.set 8
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    local.get 14
                    i32.gt_s
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 9
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 9
                        local.set 7
                        br 1 (;@9;)
                      end
                      local.get 9
                      local.tee 7
                      local.get 8
                      i32.ge_u
                      br_if 1 (;@8;)
                      loop  ;; label = @10
                        local.get 8
                        local.get 7
                        local.get 7
                        i32.const 1
                        i32.shr_u
                        i32.add
                        i32.const 8
                        i32.add
                        local.tee 7
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                      block  ;; label = @10
                        local.get 7
                        i32.const 536870911
                        i32.gt_u
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 9
                            if (result i32)  ;; label = @13
                              local.get 13
                            else
                              local.get 13
                              br_if 1 (;@12;)
                              i32.const 0
                            end
                            local.get 7
                            i32.const 3
                            i32.shl
                            call $fn_229
                            local.tee 5
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 7
                          i32.const 3
                          i32.shl
                          call $malloc
                          local.tee 5
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 14
                          i32.const 3
                          i32.shl
                          local.tee 9
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 9
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          local.get 13
                          local.get 9
                          memory.copy
                        end
                        local.get 6
                        local.get 7
                        i32.store offset=96
                        local.get 6
                        local.get 5
                        i32.store offset=104
                        br 3 (;@7;)
                      end
                      local.get 6
                      local.get 9
                      i32.const -1
                      i32.xor
                      local.tee 7
                      i32.store offset=96
                    end
                    i32.const 1858944
                    local.get 29
                    i64.store
                    local.get 13
                    local.set 5
                    local.get 14
                    local.set 8
                    br 2 (;@6;)
                  end
                  local.get 13
                  local.set 5
                  local.get 9
                  local.set 7
                end
                local.get 6
                local.get 8
                i32.store offset=100
                local.get 5
                local.get 14
                i32.const 3
                i32.shl
                i32.add
                local.tee 9
                local.get 12
                i32.store offset=4
                local.get 9
                local.get 10
                i32.store
              end
              block  ;; label = @6
                local.get 6
                i32.load8_u offset=92
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 20
                  local.get 12
                  call $fn_265
                  br 1 (;@6;)
                end
                local.get 6
                i32.load8_u offset=56
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 6
                i32.const -1
                i32.store offset=60
                local.get 20
                local.get 12
                call $fn_243
                local.tee 9
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                local.get 12
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                local.tee 13
                local.get 13
                i64.load offset=8
                i64.const 1
                local.get 12
                i32.const 63
                i32.and
                i64.extend_i32_u
                i64.shl
                i64.or
                i64.store offset=8
                local.get 9
                i32.const -1
                i32.store
              end
              local.get 5
              local.set 13
              local.get 8
              local.set 14
              local.get 7
              local.set 9
            end
            block  ;; label = @5
              local.get 6
              i32.load offset=24
              local.tee 7
              i32.load8_u offset=36
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.get 17
                call $fn_221
                drop
                br 1 (;@5;)
              end
              local.get 6
              local.get 6
              i32.load offset=28
              local.tee 5
              i32.store offset=112
              local.get 5
              i32.const -2
              i32.eq
              if  ;; label = @6
                local.get 6
                i32.const -1
                i32.store offset=28
                br 1 (;@5;)
              end
              local.get 6
              local.get 5
              i32.store offset=12
              local.get 7
              local.get 6
              i32.const 12
              i32.add
              local.tee 8
              call $fn_221
              drop
              local.get 6
              local.get 5
              i32.const 1
              i32.add
              local.tee 12
              local.get 6
              i32.load offset=12
              i32.ge_u
              if (result i32)  ;; label = @6
                local.get 6
                local.get 5
                i32.store offset=12
                local.get 7
                local.get 6
                i32.const 112
                i32.add
                local.get 8
                call $fn_256
                local.get 6
                i32.load offset=12
                i32.const 1
                i32.add
              else
                local.get 12
              end
              i32.store offset=28
            end
            local.get 6
            i32.load offset=32
            local.tee 5
            if  ;; label = @5
              local.get 6
              local.get 5
              i32.const 1
              i32.sub
              i32.store offset=32
            end
            local.get 6
            i32.load offset=28
            local.tee 7
            i32.const -1
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.load offset=8
        i32.load offset=36
        local.tee 5
        i32.atomic.load offset=20
        local.tee 18
        i32.const -1
        i32.eq
        if  ;; label = @3
          local.get 5
          call $fn_318
          local.set 18
          local.get 0
          i32.load16_u offset=2 align=1
          local.tee 10
          i32.const 8
          i32.shl
          local.get 10
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.const 6
          i32.mul
          local.set 12
        end
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 12
        i32.add
        i32.const 4
        i32.add
        local.set 22
        local.get 0
        i32.const 4
        i32.add
        local.set 17
        i32.const 810032
        i64.load
        local.set 29
        i32.const 0
        local.set 9
        i32.const 0
        local.set 14
        i32.const 0
        local.set 13
        loop  ;; label = @3
          block  ;; label = @4
            local.get 17
            i32.load16_u offset=4 align=1
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 17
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
            i32.const 1
            i32.add
            local.tee 5
            local.get 18
            local.get 5
            local.get 18
            i32.lt_u
            select
            local.tee 23
            local.get 17
            i32.load16_u align=1
            local.tee 5
            i32.const 8
            i32.shl
            local.get 5
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 5
            i32.le_u
            br_if 0 (;@4;)
            local.get 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 19
            i32.const 6
            i32.shr_u
            i32.const 7
            i32.and
            local.set 21
            i64.const -2
            local.get 19
            i32.const 63
            i32.and
            i64.extend_i32_u
            local.tee 30
            i64.rotl
            local.set 31
            i64.const 1
            local.get 30
            i64.shl
            local.set 30
            local.get 19
            i32.const 9
            i32.shr_u
            local.tee 15
            i64.extend_i32_u
            local.set 32
            loop  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  i32.const 810708
                  local.get 16
                  i32.load offset=536
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  i32.const 810708
                  local.get 0
                  local.get 5
                  i32.const 506952113
                  i32.mul
                  i32.const 1073741823
                  i32.and
                  local.get 16
                  i32.load offset=532
                  i32.rem_u
                  local.tee 8
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 7
                  i32.load offset=4
                  local.tee 10
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  block  ;; label = @8
                    local.get 5
                    local.get 7
                    i32.load
                    i32.ne
                    if  ;; label = @9
                      local.get 16
                      i32.load offset=528
                      local.set 7
                      i32.const 0
                      local.set 11
                      loop  ;; label = @10
                        local.get 0
                        local.get 11
                        i32.const 1
                        i32.add
                        local.tee 11
                        local.get 8
                        i32.add
                        local.get 7
                        i32.and
                        local.tee 8
                        i32.const 12
                        i32.mul
                        i32.add
                        local.tee 12
                        i32.load offset=4
                        local.tee 10
                        i32.const 2
                        i32.and
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 12
                        i32.load
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    local.get 8
                    i32.const 12
                    i32.mul
                    i32.add
                    i32.const 8
                    i32.add
                    i32.const 810708
                    local.get 10
                    i32.const 1
                    i32.and
                    select
                    br 1 (;@7;)
                  end
                  i32.const 810708
                end
                i32.load
                local.tee 24
                i32.const -1
                i32.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 6
                  i32.load offset=108
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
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
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 3 (;@6;)
                    end
                    local.get 0
                    i32.load16_u offset=2 align=1
                    local.tee 7
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 0
                    i32.const 4
                    i32.add
                    local.set 12
                    local.get 7
                    i32.const 8
                    i32.shl
                    local.get 7
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.const 1
                    i32.sub
                    local.set 8
                    i32.const 0
                    local.set 11
                    loop  ;; label = @9
                      local.get 8
                      local.get 11
                      i32.add
                      local.tee 7
                      i32.const 1
                      i32.shr_u
                      local.set 0
                      block  ;; label = @10
                        local.get 12
                        local.get 7
                        i32.const -2
                        i32.and
                        i32.add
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
                        local.tee 7
                        local.get 5
                        i32.gt_u
                        if  ;; label = @11
                          local.get 0
                          i32.const 1
                          i32.sub
                          local.set 8
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.get 7
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 0
                        i32.const 1
                        i32.add
                        local.set 11
                      end
                      local.get 8
                      local.get 11
                      i32.ge_s
                      br_if 0 (;@9;)
                    end
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.load16_u offset=2 align=1
                    local.tee 7
                    i32.eqz
                    if  ;; label = @9
                      i32.const 810682
                      local.set 10
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 4
                    i32.add
                    local.set 12
                    local.get 7
                    i32.const 8
                    i32.shl
                    local.get 7
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.const 1
                    i32.sub
                    local.set 8
                    i32.const 0
                    local.set 11
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 12
                        local.get 8
                        local.get 11
                        i32.add
                        i32.const 1
                        i32.shr_u
                        local.tee 0
                        i32.const 6
                        i32.mul
                        i32.add
                        local.tee 10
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
                        local.get 5
                        i32.le_u
                        if  ;; label = @11
                          local.get 5
                          local.get 10
                          i32.load16_u offset=2 align=1
                          local.tee 7
                          i32.const 8
                          i32.shl
                          local.get 7
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          i32.le_u
                          br_if 3 (;@8;)
                          local.get 0
                          i32.const 1
                          i32.add
                          local.set 11
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.const 1
                        i32.sub
                        local.set 8
                      end
                      local.get 8
                      local.get 11
                      i32.ge_s
                      br_if 0 (;@9;)
                    end
                    i32.const 810682
                    local.set 10
                  end
                  local.get 10
                  i32.load16_u align=1
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 0
                  local.get 10
                  i32.load16_u offset=2 align=1
                  local.tee 7
                  i32.const 8
                  i32.shl
                  local.get 7
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.gt_u
                  br_if 1 (;@6;)
                  local.get 5
                  local.get 0
                  i32.sub
                  local.get 10
                  i32.load16_u offset=4 align=1
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.add
                  i32.const -1
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 14
                i32.const 1
                i32.add
                local.set 12
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      local.get 14
                      i32.gt_s
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 9
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 9
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 12
                        local.get 9
                        local.tee 0
                        i32.le_u
                        br_if 1 (;@9;)
                        loop  ;; label = @11
                          local.get 12
                          local.get 0
                          local.get 0
                          i32.const 1
                          i32.shr_u
                          i32.add
                          i32.const 8
                          i32.add
                          local.tee 0
                          i32.gt_u
                          br_if 0 (;@11;)
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.const 536870911
                          i32.gt_u
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 9
                              if (result i32)  ;; label = @14
                                local.get 13
                              else
                                local.get 13
                                br_if 1 (;@13;)
                                i32.const 0
                              end
                              local.get 0
                              i32.const 3
                              i32.shl
                              call $fn_229
                              local.tee 7
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                            local.get 0
                            i32.const 3
                            i32.shl
                            call $malloc
                            local.tee 7
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 14
                            i32.const 3
                            i32.shl
                            local.tee 9
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 9
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            local.get 13
                            local.get 9
                            memory.copy
                          end
                          local.get 6
                          local.get 0
                          i32.store offset=96
                          local.get 6
                          local.get 7
                          i32.store offset=104
                          br 3 (;@8;)
                        end
                        local.get 6
                        local.get 9
                        i32.const -1
                        i32.xor
                        local.tee 0
                        i32.store offset=96
                      end
                      i32.const 1858944
                      local.get 29
                      i64.store
                      local.get 13
                      local.set 7
                      local.get 14
                      local.set 12
                      br 2 (;@7;)
                    end
                    local.get 13
                    local.set 7
                    local.get 9
                    local.set 0
                  end
                  local.get 6
                  local.get 12
                  i32.store offset=100
                  local.get 7
                  local.get 14
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 9
                  local.get 19
                  i32.store offset=4
                  local.get 9
                  local.get 24
                  i32.store
                end
                local.get 6
                i32.load8_u offset=56
                local.set 9
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.load8_u offset=92
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 9
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 6
                      i32.load offset=76
                      local.set 13
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=72
                          local.tee 9
                          local.get 6
                          i32.atomic.load offset=64
                          local.tee 14
                          i32.le_u
                          br_if 0 (;@11;)
                          local.get 13
                          local.get 14
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 14
                          i32.load
                          local.get 15
                          i32.ne
                          br_if 0 (;@11;)
                          br 1 (;@10;)
                        end
                        local.get 9
                        i32.const 0
                        i32.le_s
                        br_if 3 (;@7;)
                        local.get 9
                        i32.const 1
                        i32.sub
                        local.set 8
                        i32.const 0
                        local.set 11
                        loop  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 13
                              local.get 8
                              local.get 11
                              i32.add
                              i32.const 1
                              i32.shr_u
                              local.tee 9
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 14
                              i32.load
                              local.tee 10
                              local.get 15
                              i32.gt_s
                              if  ;; label = @14
                                local.get 9
                                i32.const 1
                                i32.sub
                                local.set 8
                                br 1 (;@13;)
                              end
                              local.get 10
                              local.get 15
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 9
                              i32.const 1
                              i32.add
                              local.set 11
                            end
                            local.get 8
                            local.get 11
                            i32.ge_s
                            br_if 1 (;@11;)
                            br 5 (;@7;)
                          end
                        end
                        local.get 6
                        local.get 9
                        i32.atomic.store offset=64
                      end
                      local.get 6
                      i32.load offset=88
                      local.get 14
                      i32.load offset=4
                      i32.const 72
                      i32.mul
                      i32.add
                      local.tee 8
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 6
                      i32.const -1
                      i32.store offset=60
                      local.get 8
                      local.get 21
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 9
                      local.get 9
                      i64.load offset=8
                      local.get 31
                      i64.and
                      i64.store offset=8
                      br 1 (;@8;)
                    end
                    local.get 9
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 6
                    i32.const -1
                    i32.store offset=60
                    local.get 6
                    i32.load offset=76
                    local.set 10
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=72
                        local.tee 9
                        local.get 6
                        i32.atomic.load offset=64
                        local.tee 13
                        i32.le_u
                        br_if 0 (;@10;)
                        local.get 10
                        local.get 13
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 13
                        i32.load
                        local.get 15
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.load offset=88
                        local.get 13
                        i32.load offset=4
                        i32.const 72
                        i32.mul
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.load offset=84
                      local.set 13
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 9
                          i32.const 0
                          i32.le_s
                          if  ;; label = @12
                            i32.const 0
                            local.set 8
                            br 1 (;@11;)
                          end
                          local.get 9
                          i32.const 1
                          i32.sub
                          local.set 11
                          i32.const 0
                          local.set 8
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 10
                              local.get 8
                              local.get 11
                              i32.add
                              i32.const 1
                              i32.shr_u
                              local.tee 9
                              i32.const 3
                              i32.shl
                              i32.add
                              i32.load
                              local.tee 14
                              local.get 15
                              i32.gt_s
                              if  ;; label = @14
                                local.get 9
                                i32.const 1
                                i32.sub
                                local.set 11
                                br 1 (;@13;)
                              end
                              local.get 14
                              local.get 15
                              i32.eq
                              if  ;; label = @14
                                local.get 9
                                local.set 8
                                br 4 (;@10;)
                              end
                              local.get 9
                              i32.const 1
                              i32.add
                              local.set 8
                            end
                            local.get 8
                            local.get 11
                            i32.le_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 20
                        local.get 13
                        i32.const 1
                        i32.add
                        call $fn_473
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 6
                        i32.load offset=88
                        local.get 13
                        i32.const 72
                        i32.mul
                        i32.add
                        local.tee 9
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=8 align=8
                        local.get 9
                        i32.const 0
                        i32.store
                        local.get 9
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=56 align=8
                        local.get 9
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=40 align=8
                        local.get 9
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=24 align=8
                        local.get 8
                        i32.const 3
                        i32.shl
                        local.set 9
                        local.get 6
                        i32.load offset=72
                        local.get 8
                        i32.const -1
                        i32.xor
                        i32.add
                        i32.const 3
                        i32.shl
                        local.tee 14
                        if  ;; label = @11
                          local.get 6
                          i32.load offset=76
                          local.get 9
                          i32.add
                          local.tee 10
                          i32.const 8
                          i32.add
                          local.get 10
                          local.get 14
                          memory.copy
                        end
                        local.get 6
                        i32.load offset=76
                        local.get 9
                        i32.add
                        local.get 13
                        i64.extend_i32_u
                        i64.const 32
                        i64.shl
                        local.get 32
                        i64.or
                        i64.store align=4
                        local.get 6
                        i32.load offset=76
                        local.set 10
                      end
                      local.get 6
                      local.get 8
                      i32.atomic.store offset=64
                      local.get 6
                      i32.load offset=88
                      local.get 10
                      local.get 8
                      i32.const 3
                      i32.shl
                      i32.add
                      i32.load offset=4
                      i32.const 72
                      i32.mul
                      i32.add
                    end
                    local.tee 8
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 8
                    local.get 21
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 9
                    local.get 9
                    i64.load offset=8
                    local.get 30
                    i64.or
                    i64.store offset=8
                  end
                  local.get 8
                  i32.const -1
                  i32.store
                end
                local.get 7
                local.set 13
                local.get 12
                local.set 14
                local.get 0
                local.set 9
              end
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 23
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 17
          i32.const 6
          i32.add
          local.tee 17
          local.get 22
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 0
      local.set 13
      i32.const 0
      local.set 14
      i32.const 0
      local.set 9
    end
    block (result i32)  ;; label = @1
      local.get 6
      i32.load offset=108
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.const 12
        i32.add
        local.get 1
        i32.load offset=8
        i32.const 604
        i32.add
        call $fn_271
        local.tee 0
        i32.load offset=8
        i32.store offset=32
        local.get 6
        local.get 0
        i64.load align=4
        i64.store offset=24
        local.get 6
        i32.const 848416
        i32.store offset=40
        local.get 6
        i32.load offset=28
        local.set 5
        local.get 6
        local.get 6
        i32.const 108
        i32.add
        i32.store offset=36
        block  ;; label = @3
          local.get 5
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          i32.const 24
          i32.add
          i32.const 4
          i32.or
          local.set 7
          loop  ;; label = @4
            local.get 6
            i32.load offset=36
            i32.load
            local.get 5
            call $fn_301
            i32.const -1
            i32.ne
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 6
              i32.load offset=24
              local.tee 5
              i32.load8_u offset=36
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 7
                call $fn_221
                drop
                br 1 (;@5;)
              end
              local.get 6
              local.get 6
              i32.load offset=28
              local.tee 0
              i32.store offset=112
              local.get 0
              i32.const -2
              i32.eq
              if  ;; label = @6
                local.get 6
                i32.const -1
                i32.store offset=28
                br 1 (;@5;)
              end
              local.get 6
              local.get 0
              i32.store offset=140
              local.get 5
              local.get 6
              i32.const 140
              i32.add
              local.tee 8
              call $fn_221
              drop
              local.get 6
              local.get 0
              i32.const 1
              i32.add
              local.tee 12
              local.get 6
              i32.load offset=140
              i32.ge_u
              if (result i32)  ;; label = @6
                local.get 6
                local.get 0
                i32.store offset=140
                local.get 5
                local.get 6
                i32.const 112
                i32.add
                local.get 8
                call $fn_256
                local.get 6
                i32.load offset=140
                i32.const 1
                i32.add
              else
                local.get 12
              end
              i32.store offset=28
            end
            local.get 6
            i32.load offset=32
            local.tee 0
            if  ;; label = @5
              local.get 6
              local.get 0
              i32.const 1
              i32.sub
              i32.store offset=32
            end
            local.get 6
            i32.load offset=28
            local.tee 5
            i32.const -1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 6
        i32.load offset=40
        i32.store offset=128
        local.get 6
        local.get 6
        v128.load offset=24 align=8
        v128.store offset=112 align=8
        i32.const 0
        local.get 6
        i32.load offset=116
        local.tee 5
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 6
        i32.const 112
        i32.add
        i32.const 4
        i32.or
        local.set 12
        i32.const 0
        local.set 0
        loop  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load offset=112
            local.tee 7
            i32.load8_u offset=36
            i32.eqz
            if  ;; label = @5
              local.get 7
              local.get 12
              call $fn_221
              drop
              br 1 (;@4;)
            end
            local.get 5
            i32.const -2
            i32.eq
            if  ;; label = @5
              local.get 6
              i32.const -1
              i32.store offset=116
              br 1 (;@4;)
            end
            local.get 6
            local.get 5
            i32.store offset=136
            local.get 7
            local.get 6
            i32.const 136
            i32.add
            call $fn_221
            drop
            block  ;; label = @5
              local.get 5
              i32.const 1
              i32.add
              local.tee 11
              local.get 6
              i32.load offset=136
              i32.lt_u
              br_if 0 (;@5;)
              local.get 6
              local.get 5
              i32.store offset=136
              local.get 6
              local.get 5
              i32.store offset=140
              i32.const 0
              local.set 11
              local.get 7
              local.get 6
              i32.const 140
              i32.add
              call $fn_221
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=140
              local.set 11
              loop  ;; label = @6
                local.get 6
                local.get 11
                i32.store offset=136
                local.get 7
                local.get 6
                i32.const 140
                i32.add
                call $fn_221
                local.get 6
                i32.load offset=136
                local.set 5
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 11
                  br 2 (;@5;)
                end
                local.get 5
                i32.const 1
                i32.add
                local.tee 11
                local.get 6
                i32.load offset=140
                i32.eq
                br_if 0 (;@6;)
              end
            end
            local.get 6
            local.get 11
            i32.store offset=116
          end
          local.get 6
          i32.load offset=120
          local.tee 5
          if  ;; label = @4
            local.get 6
            local.get 5
            i32.const 1
            i32.sub
            i32.store offset=120
          end
          local.get 0
          i32.const 1
          i32.add
          local.get 6
          i32.load offset=116
          local.tee 5
          i32.const -1
          i32.eq
          br_if 2 (;@1;)
          drop
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load offset=124
                i32.load
                local.tee 7
                i32.load16_u align=1
                local.tee 8
                i32.const 8
                i32.shl
                local.get 8
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 3 (;@3;)
              end
              local.get 7
              i32.load16_u offset=2 align=1
              local.tee 8
              i32.eqz
              br_if 2 (;@3;)
              local.get 7
              i32.const 4
              i32.add
              local.set 10
              local.get 8
              i32.const 8
              i32.shl
              local.get 8
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.sub
              local.set 8
              i32.const 0
              local.set 11
              loop  ;; label = @6
                local.get 8
                local.get 11
                i32.add
                local.tee 16
                i32.const 1
                i32.shr_u
                local.set 7
                block  ;; label = @7
                  local.get 10
                  local.get 16
                  i32.const -2
                  i32.and
                  i32.add
                  i32.load16_u align=1
                  local.tee 16
                  i32.const 8
                  i32.shl
                  local.get 16
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 16
                  local.get 5
                  i32.gt_u
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 8
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 16
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 11
                end
                local.get 8
                local.get 11
                i32.ge_s
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 7
              i32.load16_u offset=2 align=1
              local.tee 8
              i32.eqz
              if  ;; label = @6
                i32.const 810682
                local.set 10
                br 1 (;@5;)
              end
              local.get 7
              i32.const 4
              i32.add
              local.set 16
              local.get 8
              i32.const 8
              i32.shl
              local.get 8
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.sub
              local.set 8
              i32.const 0
              local.set 11
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 16
                  local.get 8
                  local.get 11
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 7
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 10
                  i32.load16_u align=1
                  local.tee 15
                  i32.const 8
                  i32.shl
                  local.get 15
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.get 5
                  i32.le_u
                  if  ;; label = @8
                    local.get 5
                    local.get 10
                    i32.load16_u offset=2 align=1
                    local.tee 11
                    i32.const 8
                    i32.shl
                    local.get 11
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.le_u
                    br_if 3 (;@5;)
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 11
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.set 8
                end
                local.get 8
                local.get 11
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 810682
              local.set 10
            end
            local.get 10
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
            local.tee 7
            local.get 10
            i32.load16_u offset=2 align=1
            local.tee 8
            i32.const 8
            i32.shl
            local.get 8
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.gt_u
            br_if 1 (;@3;)
            local.get 5
            local.get 7
            i32.sub
            local.get 10
            i32.load16_u offset=4 align=1
            local.tee 7
            i32.const 8
            i32.shl
            local.get 7
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
            i32.const -1
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 16
      i32.load offset=520
    end
    local.set 0
    local.get 3
    local.get 14
    i32.const 0
    i32.ne
    i32.or
    i32.const 0
    local.get 1
    i32.load offset=12
    local.get 6
    i32.const 44
    i32.add
    local.tee 1
    local.get 4
    local.get 0
    local.get 14
    i32.le_u
    i32.and
    local.get 6
    i32.const 96
    i32.add
    local.get 2
    call $fn_4116
    select
    local.get 1
    call $fn_267
    local.get 6
    i32.load offset=80
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 6
      i32.const 0
      i32.store offset=84
      local.get 6
      i32.load offset=88
      call $free
    end
    local.get 6
    i32.const 0
    i32.store offset=88
    local.get 6
    i64.const 0
    i64.store offset=80 align=4
    local.get 6
    i32.load offset=68
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 6
      i32.const 0
      i32.store offset=72
      local.get 6
      i32.load offset=76
      call $free
    end
    local.get 9
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 6
      i32.const 0
      i32.store offset=100
      local.get 13
      call $free
    end
    local.get 6
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 2263
  ;; Public source: OT::ClassDefFormat1_3<OT::Layout::SmallTypes>::subset(hb_subset_context_t*, hb_map_t*, bool, bool, OT::Layout::Common::Coverage const*) const | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: close
  (func $fn_2263 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 1
    i32.load offset=8
    local.set 15
    local.get 6
    i32.const 0
    i32.store offset=60
    local.get 6
    i64.const 0
    i64.store offset=52 align=4
    local.get 6
    i32.const 1
    i32.atomic.store
    local.get 6
    i32.const 1
    i32.atomic.store8 offset=4
    local.get 6
    i32.const 0
    i32.atomic.store offset=8
    local.get 6
    i32.const 0
    i32.store offset=16
    local.get 6
    i32.const 1
    i32.store8 offset=12
    local.get 6
    i32.const 0
    i32.atomic.store offset=20
    local.get 6
    i32.const 0
    i32.store8 offset=48
    local.get 6
    i64.const 0
    i64.store offset=40 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i32.load16_u offset=4 align=1
    local.tee 9
    if (result i32)  ;; label = @1
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 12
      i32.const 8
      i32.shl
      local.get 12
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 18
      local.get 9
      i32.const 8
      i32.shl
      local.get 9
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.add
      local.set 21
      local.get 6
      i32.const 12
      i32.add
      local.set 19
      local.get 0
      i32.const 6
      i32.add
      local.set 22
      i32.const 810032
      i64.load
      local.set 23
      i32.const 0
      local.set 9
      i32.const 0
      local.set 12
      local.get 18
      local.set 11
      loop  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 810708
            local.get 15
            i32.load offset=536
            local.tee 16
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 810708
            local.get 16
            local.get 11
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 15
            i32.load offset=532
            i32.rem_u
            local.tee 8
            i32.const 12
            i32.mul
            i32.add
            local.tee 10
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              local.get 11
              local.get 10
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 15
                i32.load offset=528
                local.set 13
                i32.const 0
                local.set 10
                loop  ;; label = @7
                  local.get 16
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 8
                  i32.add
                  local.get 13
                  i32.and
                  local.tee 8
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 17
                  i32.load offset=4
                  local.tee 7
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 17
                  i32.load
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 16
              local.get 8
              i32.const 12
              i32.mul
              i32.add
              i32.const 8
              i32.add
              i32.const 810708
              local.get 7
              i32.const 1
              i32.and
              select
              br 1 (;@4;)
            end
            i32.const 810708
          end
          i32.load
          local.tee 17
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          if  ;; label = @4
            local.get 5
            local.get 11
            call $fn_301
            i32.const -1
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 11
          local.get 18
          i32.sub
          local.tee 8
          local.get 0
          i32.load16_u offset=4 align=1
          local.tee 7
          i32.const 8
          i32.shl
          local.get 7
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.ge_u
          if (result i32)  ;; label = @4
            i32.const 810032
          else
            local.get 22
            local.get 8
            i32.const 1
            i32.shl
            i32.add
          end
          i32.load16_u align=1
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const 8
          i32.shl
          local.get 7
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 13
          local.get 14
          i32.const 1
          i32.add
          local.set 10
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                local.get 14
                i32.gt_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 9
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 9
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 10
                  local.get 9
                  local.tee 7
                  i32.le_u
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    local.get 10
                    local.get 7
                    local.get 7
                    i32.const 1
                    i32.shr_u
                    i32.add
                    i32.const 8
                    i32.add
                    local.tee 7
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                  block  ;; label = @8
                    local.get 7
                    i32.const 536870911
                    i32.gt_u
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        if (result i32)  ;; label = @11
                          local.get 12
                        else
                          local.get 12
                          br_if 1 (;@10;)
                          i32.const 0
                        end
                        local.get 7
                        i32.const 3
                        i32.shl
                        call $fn_229
                        local.tee 8
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 7
                      i32.const 3
                      i32.shl
                      call $malloc
                      local.tee 8
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 14
                      i32.const 3
                      i32.shl
                      local.tee 9
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 9
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      local.get 12
                      local.get 9
                      memory.copy
                    end
                    local.get 6
                    local.get 7
                    i32.store offset=52
                    local.get 6
                    local.get 8
                    i32.store offset=60
                    br 3 (;@5;)
                  end
                  local.get 6
                  local.get 9
                  i32.const -1
                  i32.xor
                  local.tee 7
                  i32.store offset=52
                end
                i32.const 1858944
                local.get 23
                i64.store
                local.get 12
                local.set 8
                local.get 14
                local.set 10
                br 2 (;@4;)
              end
              local.get 12
              local.set 8
              local.get 9
              local.set 7
            end
            local.get 6
            local.get 10
            i32.store offset=56
            local.get 8
            local.get 14
            i32.const 3
            i32.shl
            i32.add
            local.tee 12
            local.get 13
            i32.store offset=4
            local.get 12
            local.get 17
            i32.store
          end
          block  ;; label = @4
            local.get 6
            i32.load8_u offset=48
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 19
              local.get 13
              call $fn_265
              br 1 (;@4;)
            end
            local.get 6
            i32.load8_u offset=12
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.const -1
            i32.store offset=16
            local.get 19
            local.get 13
            call $fn_243
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 13
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            local.tee 12
            local.get 12
            i64.load offset=8
            i64.const 1
            local.get 13
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.or
            i64.store offset=8
            local.get 9
            i32.const -1
            i32.store
          end
          local.get 8
          local.set 12
          local.get 10
          local.set 14
          local.get 7
          local.set 9
        end
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 21
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 9
      i32.const 1
      i32.sub
      i32.const -2
      i32.lt_u
    else
      i32.const 0
    end
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 5
        if  ;; label = @3
          i32.const 0
          local.set 7
          local.get 15
          i32.load offset=528
          i32.const 1
          i32.add
          local.tee 11
          i32.const 2
          i32.lt_u
          br_if 1 (;@2;)
          local.get 15
          i32.load offset=536
          local.set 8
          loop  ;; label = @4
            local.get 8
            i32.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 12
              i32.add
              local.set 8
              local.get 11
              i32.const 1
              i32.sub
              local.tee 11
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          block  ;; label = @4
            local.get 5
            local.get 8
            i32.load
            call $fn_301
            i32.const -1
            i32.ne
            if  ;; label = @5
              local.get 8
              local.set 10
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 11
              i32.const 1
              i32.sub
              local.tee 11
              i32.eqz
              br_if 3 (;@2;)
              local.get 8
              i32.load8_u offset=16
              local.get 8
              i32.const 12
              i32.add
              local.tee 10
              local.set 8
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              local.get 10
              i32.load
              call $fn_301
              i32.const -1
              i32.eq
              br_if 0 (;@5;)
            end
          end
          loop  ;; label = @4
            local.get 11
            i32.const 1
            i32.sub
            local.tee 11
            if  ;; label = @5
              local.get 10
              i32.load8_u offset=16
              local.get 10
              i32.const 12
              i32.add
              local.set 10
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              local.get 10
              i32.load
              call $fn_301
              i32.const -1
              i32.eq
              br_if 1 (;@4;)
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              br 1 (;@4;)
            end
          end
          local.get 7
          i32.const 1
          i32.add
          local.set 7
          br 1 (;@2;)
        end
        local.get 15
        i32.load offset=520
        local.set 7
      end
      local.get 7
      local.get 14
      i32.le_u
      local.set 20
    end
    local.get 3
    local.get 14
    i32.const 0
    i32.ne
    i32.or
    i32.const 0
    local.get 1
    i32.load offset=12
    local.get 6
    local.get 20
    local.get 6
    i32.const 52
    i32.add
    local.get 2
    call $fn_4116
    select
    local.set 0
    local.get 6
    call $fn_267
    local.get 6
    i32.load offset=36
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 6
      i32.const 0
      i32.store offset=40
      local.get 6
      i32.load offset=44
      call $free
    end
    local.get 6
    i32.const 0
    i32.store offset=44
    local.get 6
    i64.const 0
    i64.store offset=36 align=4
    local.get 6
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 6
      i32.const 0
      i32.store offset=28
      local.get 6
      i32.load offset=32
      call $free
    end
    if  ;; label = @1
      local.get 6
      i32.const 0
      i32.store offset=56
      local.get 12
      call $free
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 2264
  ;; Public source: OT::optimize_scratch_t::~optimize_scratch_t() | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  (func $fn_2264 (type 0) (param i32)
    local.get 0
    i32.load offset=216
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=220
      local.get 0
      i32.load offset=224
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=224
    local.get 0
    i64.const 0
    i64.store offset=216 align=4
    local.get 0
    i32.load offset=204
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=208
      local.get 0
      i32.load offset=212
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=212
    local.get 0
    i64.const 0
    i64.store offset=204 align=4
    local.get 0
    i32.load offset=192
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=196
      local.get 0
      i32.load offset=200
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=200
    local.get 0
    i64.const 0
    i64.store offset=192 align=4
    local.get 0
    i32.load offset=180
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=184
      local.get 0
      i32.load offset=188
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=188
    local.get 0
    i64.const 0
    i64.store offset=180 align=4
    local.get 0
    i32.load offset=168
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=172
      local.get 0
      i32.load offset=176
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=176
    local.get 0
    i64.const 0
    i64.store offset=168 align=4
    local.get 0
    i32.load offset=156
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=160
      local.get 0
      i32.load offset=164
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=164
    local.get 0
    i64.const 0
    i64.store offset=156 align=4
    local.get 0
    i32.load offset=144
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=148
      local.get 0
      i32.load offset=152
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=152
    local.get 0
    i64.const 0
    i64.store offset=144 align=4
    local.get 0
    i32.load offset=132
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=136
      local.get 0
      i32.load offset=140
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=140
    local.get 0
    i64.const 0
    i64.store offset=132 align=4
    local.get 0
    i32.load offset=120
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=124
      local.get 0
      i32.load offset=128
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=128
    local.get 0
    i64.const 0
    i64.store offset=120 align=4
    local.get 0
    i32.load offset=108
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=112
      local.get 0
      i32.load offset=116
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=116
    local.get 0
    i64.const 0
    i64.store offset=108 align=4
    local.get 0
    i32.load offset=96
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=100
      local.get 0
      i32.load offset=104
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=104
    local.get 0
    i64.const 0
    i64.store offset=96 align=4
    local.get 0
    i32.load offset=84
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=88
      local.get 0
      i32.load offset=92
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=92
    local.get 0
    i64.const 0
    i64.store offset=84 align=4
    local.get 0
    i32.load offset=72
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=76
      local.get 0
      i32.load offset=80
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=80
    local.get 0
    i64.const 0
    i64.store offset=72 align=4
    local.get 0
    i32.load offset=60
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=64
      local.get 0
      i32.load offset=68
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 0
    i64.const 0
    i64.store offset=60 align=4
    local.get 0
    i32.load offset=48
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=52
      local.get 0
      i32.load offset=56
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    i64.const 0
    i64.store offset=48 align=4
    local.get 0
    i32.load offset=36
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 0
      i32.load offset=44
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0
    i64.const 0
    i64.store offset=36 align=4
    local.get 0
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i32.load offset=32
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    i32.load offset=12
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      i32.load offset=20
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.load
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4)
  ;; Function 2265
  (func $fn_2265 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      if (result i32)  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 4
          local.get 4
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 4
          i32.gt_u
          br_if 0 (;@3;)
        end
        local.get 4
        i32.const 35791394
        i32.gt_u
        br_if 1 (;@1;)
        i32.const 0
        local.get 4
        i32.const 120
        i32.mul
        call $fn_229
        local.tee 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
      else
        i32.const 0
      end
      local.set 2
      local.get 3
      i32.const 1
      i32.atomic.store offset=12
      local.get 3
      i32.const 1
      i32.atomic.store8 offset=16
      local.get 3
      i32.const 0
      i32.atomic.store offset=20
      local.get 3
      i64.const 0
      i64.store offset=40 align=2
      local.get 3
      i32.const 1
      i32.store8 offset=24
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=26 align=2
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 8
            local.get 2
            i32.const 120
            i32.mul
            i32.add
            local.set 15
            loop  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load offset=16
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 8
                  i32.load offset=40
                  local.tee 2
                  local.get 8
                  i32.load offset=52
                  i32.eq
                  local.get 2
                  local.get 8
                  i32.load offset=64
                  local.tee 16
                  i32.eq
                  i32.and
                  local.set 14
                  block  ;; label = @8
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 14
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=44
                    local.set 11
                    local.get 8
                    i32.load offset=68
                    local.set 12
                    local.get 8
                    i32.load offset=56
                    local.set 10
                    local.get 1
                    i32.load offset=8
                    local.set 6
                    i32.const 0
                    local.set 9
                    loop  ;; label = @9
                      local.get 9
                      local.get 11
                      i32.add
                      i32.load8_u
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 12
                        local.get 9
                        i32.const 2
                        i32.shl
                        local.tee 2
                        i32.add
                        f32.load
                        local.set 17
                        local.get 6
                        local.get 9
                        i32.const 12
                        i32.mul
                        i32.add
                        local.tee 13
                        local.get 2
                        local.get 10
                        i32.add
                        f32.load
                        local.get 13
                        f32.load
                        f32.add
                        f32.store
                        local.get 13
                        local.get 17
                        local.get 13
                        f32.load offset=4
                        f32.add
                        f32.store offset=4
                      end
                      local.get 9
                      i32.const 1
                      i32.add
                      local.tee 9
                      local.get 16
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 14
                  br_if 1 (;@6;)
                  local.get 4
                  local.set 2
                  i32.const 0
                  br 5 (;@2;)
                end
                block  ;; label = @7
                  local.get 3
                  i32.load offset=44
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  call $fn_1002
                  local.set 2
                  local.get 3
                  i32.load offset=44
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 12
                  local.get 6
                  local.get 2
                  i32.const 1073741823
                  i32.and
                  local.tee 10
                  local.get 3
                  i32.load offset=40
                  i32.rem_u
                  local.tee 11
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.load offset=4
                  local.tee 9
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 10
                      local.get 9
                      i32.const 2
                      i32.shr_u
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        i32.load
                        local.get 8
                        call $fn_1169
                        local.get 3
                        i32.load offset=44
                        local.set 6
                        br_if 1 (;@9;)
                      end
                      local.get 6
                      local.get 3
                      i32.load offset=36
                      local.get 12
                      i32.const 1
                      i32.add
                      local.tee 12
                      local.get 11
                      i32.add
                      i32.and
                      local.tee 11
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 2
                      i32.load offset=4
                      local.tee 9
                      i32.const 2
                      i32.and
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                  end
                  local.get 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 11
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 2
                  i32.load offset=4
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 2
                  i32.load offset=8
                  local.tee 2
                  i32.le_u
                  if  ;; label = @8
                    i32.const 1858944
                    i32.const 810032
                    i32.const 120
                    memory.copy
                    i32.const 1858944
                    local.get 8
                    call $fn_4120
                    br 2 (;@6;)
                  end
                  local.get 5
                  local.get 2
                  i32.const 120
                  i32.mul
                  i32.add
                  local.get 8
                  call $fn_4120
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      local.get 4
                      local.get 4
                      i32.const 0
                      i32.lt_s
                      br_if 0 (;@9;)
                      drop
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 6
                      i32.const 0
                      local.get 6
                      i32.const 0
                      i32.gt_s
                      select
                      local.set 10
                      local.get 6
                      local.get 4
                      local.tee 2
                      i32.le_s
                      br_if 1 (;@8;)
                      loop  ;; label = @10
                        local.get 10
                        local.get 2
                        local.get 2
                        i32.const 1
                        i32.shr_u
                        i32.add
                        i32.const 8
                        i32.add
                        local.tee 2
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                      local.get 4
                      i32.const -1
                      i32.xor
                      local.get 2
                      i32.const 35791395
                      i32.ge_u
                      br_if 0 (;@9;)
                      drop
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          if (result i32)  ;; label = @12
                            local.get 5
                          else
                            local.get 5
                            br_if 1 (;@11;)
                            i32.const 0
                          end
                          local.get 2
                          i32.const 120
                          i32.mul
                          call $fn_229
                          local.tee 6
                          br_if 4 (;@7;)
                          br 1 (;@10;)
                        end
                        local.get 2
                        i32.const 120
                        i32.mul
                        call $malloc
                        local.tee 6
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const 120
                        i32.mul
                        local.tee 4
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 4
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 6
                        local.get 5
                        local.get 4
                        memory.copy
                        br 3 (;@7;)
                      end
                      local.get 2
                      local.get 4
                      i32.le_u
                      br_if 1 (;@8;)
                      local.get 4
                      i32.const -1
                      i32.xor
                    end
                    local.set 2
                    i32.const 1858944
                    i32.const 810032
                    i32.const 120
                    memory.copy
                    i32.const 0
                    br 6 (;@2;)
                  end
                  local.get 4
                  local.set 2
                  local.get 5
                  local.set 6
                end
                block  ;; label = @7
                  local.get 7
                  local.get 10
                  i32.lt_u
                  if  ;; label = @8
                    local.get 6
                    local.get 7
                    i32.const 120
                    i32.mul
                    i32.add
                    local.tee 5
                    i32.const 1
                    i32.atomic.store
                    local.get 5
                    i32.const 1
                    i32.atomic.store8 offset=4
                    local.get 5
                    i32.const 0
                    i32.atomic.store offset=8
                    local.get 5
                    i32.const 1
                    i32.store8 offset=12
                    local.get 5
                    i32.const 14
                    i32.add
                    i32.const 0
                    i32.const 106
                    memory.fill
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 10
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 10
                  i32.sub
                  local.set 9
                  local.get 6
                  local.get 7
                  i32.const 120
                  i32.mul
                  i32.add
                  local.set 11
                  loop  ;; label = @8
                    local.get 11
                    i32.const 120
                    i32.sub
                    call $fn_1001
                    local.set 11
                    local.get 9
                    i32.const 1
                    i32.sub
                    local.tee 9
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                local.get 10
                i32.const 120
                i32.mul
                i32.add
                i32.const 120
                i32.sub
                local.tee 5
                local.get 8
                call $fn_2897
                local.get 3
                local.get 5
                i32.store offset=8
                local.get 3
                local.get 10
                i32.const 1
                i32.sub
                i32.store offset=4
                local.get 3
                i32.const 12
                i32.add
                local.get 3
                i32.const 8
                i32.add
                local.get 5
                call $fn_1002
                local.get 3
                i32.const 4
                i32.add
                call $fn_1884
                i32.eqz
                br_if 3 (;@3;)
                local.get 2
                local.set 4
                local.get 10
                local.set 7
                local.get 6
                local.set 5
              end
              local.get 8
              i32.const 120
              i32.add
              local.tee 8
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const -57005
          i32.atomic.store offset=12
          local.get 3
          i32.atomic.load offset=20
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 24
            i32.add
            local.get 1
            call $via_font_collection_clear_caches_258
            local.get 1
            call $free
            local.get 3
            i32.const 0
            i32.atomic.store offset=20
          end
          local.get 3
          i32.load offset=44
          local.tee 1
          if  ;; label = @4
            local.get 1
            call $free
            local.get 3
            i32.const 0
            i32.store offset=44
          end
          local.get 3
          i64.const 0
          i64.store offset=28 align=4
          local.get 0
          i32.load
          local.set 2
          local.get 0
          local.get 4
          i32.store
          local.get 0
          i32.load offset=4
          local.get 0
          local.get 7
          i32.store offset=4
          local.get 0
          i32.load offset=8
          local.set 1
          local.get 0
          local.get 5
          i32.store offset=8
          local.set 7
          local.get 1
          local.set 5
          i32.const 1
          br 1 (;@2;)
        end
        local.get 10
        local.set 7
        local.get 6
        local.set 5
        i32.const 0
      end
      local.set 11
      local.get 3
      i32.const -57005
      i32.atomic.store offset=12
      local.get 3
      i32.atomic.load offset=20
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 24
        i32.add
        local.get 0
        call $via_font_collection_clear_caches_258
        local.get 0
        call $free
        local.get 3
        i32.const 0
        i32.atomic.store offset=20
      end
      local.get 3
      i32.load offset=44
      local.tee 0
      if  ;; label = @2
        local.get 0
        call $free
      end
      local.get 2
      i32.const 1
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      if  ;; label = @2
        local.get 5
        local.get 7
        i32.const 120
        i32.mul
        i32.add
        local.set 9
        loop  ;; label = @3
          local.get 9
          i32.const 120
          i32.sub
          call $fn_1001
          local.set 9
          local.get 7
          i32.const 1
          i32.sub
          local.tee 7
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 11)
  ;; Function 2266
  (func $fn_2266 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const -57005
    i32.atomic.store
    local.get 0
    i32.atomic.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      local.get 1
      call $via_font_collection_clear_caches_258
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.atomic.store offset=8
    end
    local.get 0
    i32.load offset=32
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.const -1
      i32.ne
      if (result i32)  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 2
          i32.load offset=8
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=12
            local.get 2
            i32.load offset=16
            call $free
          end
          local.get 2
          i32.const 0
          i32.store offset=16
          local.get 2
          i64.const 0
          i64.store offset=8 align=4
          local.get 1
          local.get 3
          i32.eq
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=32
      else
        local.get 1
      end
      call $free
      local.get 0
      i32.const 0
      i32.store offset=32
    end
    local.get 0
    i64.const 0
    i64.store offset=16 align=4)
  ;; Function 2267
  ;; Public source: remap_indexes(hb_set_t const*, hb_map_t*) | third_party/externals/harfbuzz/src/hb-subset-plan.cc | match: exact
  (func $fn_2267 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 24
    i32.add
    local.get 0
    i32.const 12
    i32.add
    call $fn_271
    local.set 0
    local.get 2
    i64.const 4294967296
    i64.store
    local.get 2
    local.get 0
    i32.load offset=8
    i32.store offset=16
    local.get 2
    local.get 0
    i64.load
    i64.store offset=8
    local.get 2
    local.get 0
    i32.load offset=8
    i32.store offset=48
    local.get 2
    local.get 0
    i64.load align=4
    i64.store offset=40
    local.get 2
    i32.load offset=44
    local.tee 0
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 40
      i32.add
      i32.const 4
      i32.or
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=40
          local.tee 3
          i32.load8_u offset=36
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 4
            call $fn_221
            drop
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.store offset=60
          local.get 0
          i32.const -2
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const -1
            i32.store offset=44
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.store offset=56
          local.get 3
          local.get 2
          i32.const 56
          i32.add
          local.tee 5
          call $fn_221
          drop
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 6
          local.get 2
          i32.load offset=56
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 2
            local.get 0
            i32.store offset=56
            local.get 3
            local.get 2
            i32.const 60
            i32.add
            local.get 5
            call $fn_256
            local.get 2
            i32.load offset=56
            i32.const 1
            i32.add
          else
            local.get 6
          end
          i32.store offset=44
        end
        local.get 2
        i32.load offset=48
        local.tee 0
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.const 1
          i32.sub
          i32.store offset=48
        end
        local.get 2
        i32.load offset=44
        local.tee 0
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load offset=12
    local.tee 0
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 12
      i32.add
      local.set 4
      local.get 2
      i32.const 44
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.store offset=40
        local.get 2
        local.get 0
        i32.store offset=44
        local.get 1
        local.get 5
        local.get 0
        i32.const -1640531535
        i32.mul
        local.get 2
        i32.const 40
        i32.add
        i32.const 1
        call $fn_371
        drop
        local.get 2
        local.get 2
        i32.load
        local.get 2
        i32.load offset=4
        i32.add
        i32.store
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 3
          i32.load8_u offset=36
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 4
            call $fn_221
            drop
            br 1 (;@3;)
          end
          local.get 2
          local.get 2
          i32.load offset=12
          local.tee 0
          i32.store offset=40
          local.get 0
          i32.const -2
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const -1
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.store offset=60
          local.get 3
          local.get 2
          i32.const 60
          i32.add
          local.tee 7
          call $fn_221
          drop
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 6
          local.get 2
          i32.load offset=60
          i32.ge_u
          if (result i32)  ;; label = @4
            local.get 2
            local.get 0
            i32.store offset=60
            local.get 3
            local.get 2
            i32.const 40
            i32.add
            local.get 7
            call $fn_256
            local.get 2
            i32.load offset=60
            i32.const 1
            i32.add
          else
            local.get 6
          end
          i32.store offset=12
        end
        local.get 2
        i32.load offset=16
        local.tee 0
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.const 1
          i32.sub
          i32.store offset=16
        end
        local.get 2
        i32.load offset=12
        local.tee 0
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2268
  (func $fn_2268 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 1
    local.get 1
    i32.load offset=28
    local.tee 3
    i32.const 1
    i32.add
    i32.store offset=28
    block  ;; label = @1
      local.get 3
      i32.const 35000
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=20
      local.tee 4
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 9
      i32.shr_u
      local.set 6
      local.get 4
      i32.load offset=32
      local.set 7
      block (result i32)  ;; label = @2
        i32.const 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load offset=28
            local.tee 3
            local.get 4
            i32.atomic.load offset=20
            local.tee 5
            i32.le_u
            br_if 0 (;@4;)
            local.get 7
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 5
            i32.load
            local.get 6
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=44
            local.get 5
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
            br 1 (;@3;)
          end
          i32.const 0
          local.get 3
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          drop
          local.get 3
          i32.const 1
          i32.sub
          local.set 3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 3
                local.get 8
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 5
                i32.const 3
                i32.shl
                i32.add
                i32.load
                local.tee 10
                local.get 6
                i32.gt_s
                if  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 6
                local.get 10
                i32.eq
                br_if 2 (;@4;)
                local.get 5
                i32.const 1
                i32.add
                local.set 8
              end
              local.get 3
              local.get 8
              i32.ge_s
              br_if 0 (;@5;)
            end
            i32.const 0
            br 2 (;@2;)
          end
          local.get 4
          local.get 5
          i32.atomic.store offset=20
          local.get 4
          i32.load offset=44
          local.get 7
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          i32.load offset=4
          i32.const 72
          i32.mul
          i32.add
        end
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 3
        local.get 2
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        i64.load offset=8
        local.get 2
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.and
      end
      local.get 4
      i32.load8_u offset=48
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=20
      local.tee 4
      i32.const 12
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=48
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 2
          call $fn_265
          br 1 (;@2;)
        end
        local.get 2
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.store offset=16
        local.get 3
        local.get 2
        call $fn_243
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        local.tee 4
        local.get 4
        i64.load offset=8
        i64.const 1
        local.get 2
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shl
        i64.or
        i64.store offset=8
        local.get 3
        i32.const -1
        i32.store
      end
      local.get 9
      local.get 1
      i32.load offset=8
      i32.store offset=12
      i32.const 0
      local.set 3
      local.get 9
      i32.const 0
      i32.store offset=8
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=4 align=1
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load16_u align=1
        local.tee 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 6
        i32.const 1
        local.get 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 4
        local.get 4
        i32.const 1
        i32.le_u
        select
        local.set 7
        local.get 0
        i32.const 6
        i32.add
        local.set 5
        loop  ;; label = @3
          i32.const 810032
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.get 0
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
          local.get 3
          i32.le_u
          select
          i32.load16_u align=1
          local.tee 4
          if (result i32)  ;; label = @4
            local.get 0
            local.get 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.get 9
          i32.const 8
          i32.add
          local.get 6
          call $fn_2906
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 7
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.load16_u offset=4 align=1
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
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
        local.set 7
        i32.const 1
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 2
        local.get 2
        i32.const 1
        i32.le_u
        select
        local.set 8
        i32.const 0
        local.set 3
        loop  ;; label = @3
          i32.const 810032
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.get 0
          i32.load16_u offset=4 align=1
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
          i32.le_u
          select
          i32.load16_u align=1
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 0
            local.get 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.const 7
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;)
                end
                local.get 2
                local.get 1
                call $fn_2270
                br 2 (;@4;)
              end
              local.get 2
              local.get 1
              call $fn_2269
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 2
              i32.load16_u align=1
              i32.const 256
              i32.ne
              br_if 1 (;@4;)
              local.get 2
              i32.load16_u offset=2 align=1
              local.set 6
              local.get 2
              i32.load offset=4 align=1
              local.tee 4
              if (result i32)  ;; label = @6
                local.get 2
                local.get 4
                i32.const 24
                i32.shl
                local.get 4
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 4
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 4
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.add
              else
                i32.const 810032
              end
              local.set 2
              local.get 6
              i32.const 8
              i32.shl
              local.get 6
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 4
              i32.const 9
              i32.eq
              br_if 0 (;@5;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 7
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 2
              local.get 1
              call $fn_2270
              br 1 (;@4;)
            end
            local.get 2
            local.get 1
            call $fn_2269
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=24
      local.tee 1
      i32.const 12
      i32.add
      local.set 0
      local.get 1
      i32.load8_u offset=48
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_265
        br 1 (;@1;)
      end
      local.get 2
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.store offset=16
      local.get 0
      local.get 2
      call $fn_243
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      local.tee 1
      local.get 1
      i64.load offset=8
      i64.const 1
      local.get 2
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shl
      i64.or
      i64.store offset=8
      local.get 0
      i32.const -1
      i32.store
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2269
  (func $fn_2269 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load16_u align=1
            local.tee 2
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
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          i32.const 0
          local.set 2
          global.get 0
          i32.const 176
          i32.sub
          local.tee 3
          global.set 0
          local.get 3
          i32.const 1834112
          i64.load align=4
          i64.store offset=112
          local.get 3
          i32.const 1834096
          v128.load align=4
          v128.store offset=96 align=8
          local.get 3
          i32.const 1834080
          v128.load align=4
          v128.store offset=80 align=8
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load16_u offset=2 align=1
                  local.tee 4
                  if (result i32)  ;; label = @8
                    local.get 0
                    local.get 4
                    i32.const 8
                    i32.shl
                    local.get 4
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.add
                  else
                    i32.const 810032
                  end
                  local.tee 4
                  i32.load16_u align=1
                  local.tee 5
                  i32.const 8
                  i32.shl
                  local.get 5
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 7
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 3 (;@4;)
                end
                i32.const 0
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load16_u offset=2 align=1
                  local.tee 2
                  if  ;; label = @8
                    local.get 4
                    i32.load16_u offset=4 align=1
                    local.tee 6
                    i32.const 8
                    i32.shl
                    local.get 6
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.set 6
                    local.get 2
                    br_if 1 (;@7;)
                  end
                  i32.const 810682
                  local.tee 2
                  i32.load16_u align=1
                  local.tee 5
                  i32.const 8
                  i32.shl
                  local.get 5
                  i32.const 8
                  i32.shr_u
                  i32.or
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 4
                i32.load16_u offset=4 align=1
                local.tee 2
                i32.const 8
                i32.shl
                local.get 2
                i32.const 8
                i32.shr_u
                i32.or
                local.set 5
                local.get 4
                i32.load16_u offset=2 align=1
                i32.eqz
                if  ;; label = @7
                  i32.const 810682
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 4
                i32.add
                local.set 2
              end
              i32.const 0
              local.get 5
              i32.const 65535
              i32.and
              local.get 2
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
              i32.le_u
              br_if 0 (;@5;)
              drop
              i32.const 0
              local.set 6
              local.get 4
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
            end
            local.set 8
            local.get 4
            local.set 2
          end
          local.get 0
          i32.load16_u offset=4 align=1
          local.set 4
          local.get 3
          i32.const 0
          i32.store offset=36
          local.get 3
          local.get 0
          i32.const 6
          i32.add
          i32.store offset=28
          local.get 3
          local.get 6
          i32.store offset=24
          local.get 3
          i32.const 0
          i32.store offset=20
          local.get 3
          local.get 8
          i32.store offset=16
          local.get 3
          local.get 2
          i32.store offset=12
          local.get 3
          local.get 7
          i32.store offset=8
          local.get 3
          local.get 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.store offset=32
          local.get 3
          i32.const 40
          i32.add
          local.get 3
          i32.const 8
          i32.add
          local.get 1
          i32.load offset=8
          i32.const 848113
          call $fn_1313
          local.get 3
          local.get 3
          i32.const -64
          i32.sub
          v128.load align=4
          v128.store offset=144 align=8
          local.get 3
          local.get 3
          v128.load offset=48 align=4
          v128.store offset=128 align=8
          local.get 3
          local.get 3
          i64.load offset=40 align=4
          local.tee 9
          i64.store offset=120
          local.get 3
          local.get 0
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.const 848115
          i64.or
          i64.store offset=164 align=4
          local.get 3
          i32.const 848114
          i32.store offset=160
          block  ;; label = @4
            local.get 9
            i32.wrap_i64
            local.tee 2
            i32.const 1
            i32.sub
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 3
              i32.load offset=128
              local.get 3
              i32.load offset=124
              i32.load16_u offset=2 align=1
              local.tee 0
              i32.const 8
              i32.shl
              local.get 0
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.ge_u
              br_if 1 (;@4;)
              local.get 3
              i32.load offset=144
              i32.eqz
              br_if 1 (;@4;)
              block (result i32)  ;; label = @6
                local.get 2
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 3
                  i32.load offset=140
                  br 1 (;@6;)
                end
                local.get 3
                i32.load offset=144
                if  ;; label = @7
                  local.get 3
                  i32.load offset=140
                  br 1 (;@6;)
                end
                i32.const 810032
              end
              i32.load16_u align=1
              local.tee 0
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=168
                local.get 0
                i32.const 8
                i32.shl
                local.get 0
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.add
              else
                i32.const 810032
              end
              local.get 1
              local.get 3
              i32.const 80
              i32.add
              call $fn_4145
              local.get 3
              i32.const 120
              i32.add
              call $fn_1080
              i32.load
              local.tee 2
              i32.const 1
              i32.sub
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 176
          i32.add
          global.set 0
          return
        end
        global.get 0
        i32.const 160
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load16_u offset=2 align=1
                local.tee 3
                if (result i32)  ;; label = @7
                  local.get 0
                  local.get 3
                  i32.const 8
                  i32.shl
                  local.get 3
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.add
                else
                  i32.const 810032
                end
                local.tee 3
                i32.load16_u align=1
                local.tee 5
                i32.const 8
                i32.shl
                local.get 5
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 3 (;@3;)
              end
              local.get 3
              local.get 4
              call $fn_506
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 3
            local.get 4
            call $fn_505
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load16_u offset=4 align=1
          local.tee 4
          if (result i32)  ;; label = @4
            local.get 0
            local.get 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.set 5
          local.get 0
          i32.load16_u offset=6 align=1
          local.tee 4
          if (result i32)  ;; label = @4
            local.get 0
            local.get 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.set 4
          local.get 0
          i32.load16_u offset=8 align=1
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 0
            local.get 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.set 3
          local.get 2
          i32.const 1
          i32.atomic.store offset=48
          local.get 2
          i32.const 1
          i32.atomic.store8 offset=52
          local.get 2
          i32.const 0
          i32.atomic.store offset=56
          local.get 2
          i64.const 0
          i64.store offset=76 align=2
          local.get 2
          i32.const 1
          i32.store8 offset=60
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=62 align=2
          local.get 2
          i32.const 1
          i32.atomic.store offset=84
          local.get 2
          i32.const 1
          i32.atomic.store8 offset=88
          local.get 2
          i32.const 0
          i32.atomic.store offset=92
          local.get 2
          i64.const 0
          i64.store offset=112 align=2
          local.get 2
          i32.const 1
          i32.store8 offset=96
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=98 align=2
          local.get 2
          i32.const 1
          i32.atomic.store offset=120
          local.get 2
          i32.const 1
          i32.atomic.store8 offset=124
          local.get 2
          i32.const 0
          i32.atomic.store offset=128
          local.get 2
          i64.const 0
          i64.store offset=148 align=2
          local.get 2
          i32.const 1
          i32.store8 offset=132
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=134 align=2
          local.get 2
          i32.const 0
          i32.store offset=44
          local.get 2
          local.get 2
          i32.const 120
          i32.add
          i32.store offset=40
          local.get 2
          local.get 2
          i32.const 84
          i32.add
          i32.store offset=36
          local.get 2
          local.get 3
          i32.store offset=28
          local.get 2
          local.get 4
          i32.store offset=24
          local.get 2
          local.get 5
          i32.store offset=20
          local.get 2
          i64.const 8589934592
          i64.store offset=12 align=4
          local.get 2
          i32.const 6504
          i32.store offset=8
          local.get 2
          local.get 2
          i32.const 48
          i32.add
          i32.store offset=32
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=10 align=1
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 3
            local.get 0
            i32.const 12
            i32.add
            local.set 5
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=8
                local.set 7
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load16_u align=1
                      local.tee 8
                      i32.const 8
                      i32.shl
                      local.get 8
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 1 (;@8;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 4
                    local.get 7
                    local.get 6
                    i32.const 65535
                    i32.and
                    call $fn_1012
                    i32.eqz
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 4
                  local.get 7
                  local.get 6
                  i32.const 65535
                  i32.and
                  call $fn_1013
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.const 2
                i32.add
                local.set 5
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            loop  ;; label = @5
              local.get 5
              i32.load16_u align=1
              local.tee 7
              if (result i32)  ;; label = @6
                local.get 0
                local.get 7
                i32.const 8
                i32.shl
                local.get 7
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.add
              else
                i32.const 810032
              end
              local.get 1
              local.get 2
              i32.const 8
              i32.add
              call $fn_4145
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                local.get 5
                i32.const 2
                i32.add
                local.set 5
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 1
                i32.load offset=8
                local.set 7
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load16_u align=1
                      local.tee 8
                      i32.const 8
                      i32.shl
                      local.get 8
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 4
                    local.get 7
                    local.get 6
                    i32.const 65535
                    i32.and
                    call $fn_1013
                    br_if 3 (;@5;)
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 7
                  local.get 6
                  i32.const 65535
                  i32.and
                  call $fn_1012
                  br_if 2 (;@5;)
                end
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                br_if 0 (;@6;)
              end
            end
          end
          local.get 2
          i32.const -57005
          i32.atomic.store offset=120
          local.get 2
          i32.atomic.load offset=128
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 24
            i32.add
            local.get 0
            call $via_font_collection_clear_caches_258
            local.get 0
            call $free
            local.get 2
            i32.const 0
            i32.atomic.store offset=128
          end
          local.get 2
          i32.load offset=152
          local.tee 0
          if  ;; label = @4
            local.get 0
            call $free
            local.get 2
            i32.const 0
            i32.store offset=152
          end
          local.get 2
          i64.const 0
          i64.store offset=136
          local.get 2
          i32.const -57005
          i32.atomic.store offset=84
          local.get 2
          i32.atomic.load offset=92
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 24
            i32.add
            local.get 0
            call $via_font_collection_clear_caches_258
            local.get 0
            call $free
            local.get 2
            i32.const 0
            i32.atomic.store offset=92
          end
          local.get 2
          i32.load offset=116
          local.tee 0
          if  ;; label = @4
            local.get 0
            call $free
            local.get 2
            i32.const 0
            i32.store offset=116
          end
          local.get 2
          i64.const 0
          i64.store offset=100 align=4
          local.get 2
          i32.const -57005
          i32.atomic.store offset=48
          local.get 2
          i32.atomic.load offset=56
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 24
            i32.add
            local.get 0
            call $via_font_collection_clear_caches_258
            local.get 0
            call $free
            local.get 2
            i32.const 0
            i32.atomic.store offset=56
          end
          local.get 2
          i32.load offset=80
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          call $free
        end
        local.get 2
        i32.const 160
        i32.add
        global.set 0
        return
      end
      local.get 0
      local.get 1
      i32.load offset=8
      call $fn_2908
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.add
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.tee 0
      i32.const 2
      i32.add
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.tee 0
      i32.const 2
      i32.add
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 1
      i32.shl
      i32.add
      local.tee 2
      i32.load16_u offset=2 align=1
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.set 4
      local.get 2
      i32.const 6
      i32.add
      local.set 2
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 1
        local.get 2
        local.get 0
        i32.const 2
        i32.shl
        i32.add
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
        call $fn_4147
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2270
  (func $fn_2270 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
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
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          i32.const 0
          local.set 3
          global.get 0
          i32.const 160
          i32.sub
          local.tee 2
          global.set 0
          local.get 2
          i32.const 1834072
          i64.load align=4
          i64.store offset=96
          local.get 2
          i32.const 1834056
          v128.load align=4
          v128.store offset=80 align=8
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load16_u offset=2 align=1
                  local.tee 4
                  if (result i32)  ;; label = @8
                    local.get 0
                    local.get 4
                    i32.const 8
                    i32.shl
                    local.get 4
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.add
                  else
                    i32.const 810032
                  end
                  local.tee 4
                  i32.load16_u align=1
                  local.tee 5
                  i32.const 8
                  i32.shl
                  local.get 5
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.tee 7
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 3 (;@4;)
                end
                i32.const 0
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load16_u offset=2 align=1
                  local.tee 3
                  if  ;; label = @8
                    local.get 4
                    i32.load16_u offset=4 align=1
                    local.tee 6
                    i32.const 8
                    i32.shl
                    local.get 6
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.set 6
                    local.get 3
                    br_if 1 (;@7;)
                  end
                  i32.const 810682
                  local.tee 3
                  i32.load16_u align=1
                  local.tee 5
                  i32.const 8
                  i32.shl
                  local.get 5
                  i32.const 8
                  i32.shr_u
                  i32.or
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 4
                i32.load16_u offset=4 align=1
                local.tee 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                i32.or
                local.set 5
                local.get 4
                i32.load16_u offset=2 align=1
                i32.eqz
                if  ;; label = @7
                  i32.const 810682
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 4
                i32.add
                local.set 3
              end
              i32.const 0
              local.get 5
              i32.const 65535
              i32.and
              local.get 3
              i32.load16_u offset=2 align=1
              local.tee 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.le_u
              br_if 0 (;@5;)
              drop
              i32.const 0
              local.set 6
              local.get 4
              i32.load16_u offset=2 align=1
              local.tee 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
            end
            local.set 8
            local.get 4
            local.set 3
          end
          local.get 0
          i32.load16_u offset=4 align=1
          local.set 4
          local.get 2
          i32.const 0
          i32.store offset=36
          local.get 2
          local.get 0
          i32.const 6
          i32.add
          i32.store offset=28
          local.get 2
          local.get 6
          i32.store offset=24
          local.get 2
          i32.const 0
          i32.store offset=20
          local.get 2
          local.get 8
          i32.store offset=16
          local.get 2
          local.get 3
          i32.store offset=12
          local.get 2
          local.get 7
          i32.store offset=8
          local.get 2
          local.get 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.store offset=32
          local.get 2
          i32.const 40
          i32.add
          local.get 2
          i32.const 8
          i32.add
          local.get 1
          i32.load offset=8
          i32.const 848113
          call $fn_1313
          local.get 2
          local.get 2
          i32.const -64
          i32.sub
          v128.load align=4
          v128.store offset=128 align=8
          local.get 2
          local.get 2
          v128.load offset=48 align=4
          v128.store offset=112 align=8
          local.get 2
          local.get 2
          i64.load offset=40 align=4
          local.tee 9
          i64.store offset=104
          local.get 2
          local.get 0
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.const 848115
          i64.or
          i64.store offset=148 align=4
          local.get 2
          i32.const 848114
          i32.store offset=144
          block  ;; label = @4
            local.get 9
            i32.wrap_i64
            local.tee 3
            i32.const 1
            i32.sub
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 2
              i32.load offset=112
              local.get 2
              i32.load offset=108
              i32.load16_u offset=2 align=1
              local.tee 0
              i32.const 8
              i32.shl
              local.get 0
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.ge_u
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=128
              i32.eqz
              br_if 1 (;@4;)
              block (result i32)  ;; label = @6
                local.get 3
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 2
                  i32.load offset=124
                  br 1 (;@6;)
                end
                local.get 2
                i32.load offset=128
                if  ;; label = @7
                  local.get 2
                  i32.load offset=124
                  br 1 (;@6;)
                end
                i32.const 810032
              end
              i32.load16_u align=1
              local.tee 0
              if (result i32)  ;; label = @6
                local.get 2
                i32.load offset=152
                local.get 0
                i32.const 8
                i32.shl
                local.get 0
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.add
              else
                i32.const 810032
              end
              local.get 1
              local.get 2
              i32.const 80
              i32.add
              call $fn_4146
              local.get 2
              i32.const 104
              i32.add
              call $fn_1080
              i32.load
              local.tee 3
              i32.const 1
              i32.sub
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 160
          i32.add
          global.set 0
          return
        end
        global.get 0
        i32.const -64
        i32.add
        local.tee 3
        global.set 0
        local.get 1
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load16_u offset=2 align=1
                local.tee 2
                if (result i32)  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.const 8
                  i32.shl
                  local.get 2
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.add
                else
                  i32.const 810032
                end
                local.tee 2
                i32.load16_u align=1
                local.tee 5
                i32.const 8
                i32.shl
                local.get 5
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 3 (;@3;)
              end
              local.get 2
              local.get 4
              call $fn_506
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            local.get 4
            call $fn_505
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load16_u offset=4 align=1
          local.tee 4
          if (result i32)  ;; label = @4
            local.get 0
            local.get 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.set 4
          local.get 3
          i32.const 1
          i32.atomic.store offset=28
          local.get 3
          i32.const 1
          i32.atomic.store8 offset=32
          local.get 3
          i32.const 0
          i32.atomic.store offset=36
          local.get 3
          i64.const 0
          i64.store offset=56 align=2
          local.get 3
          i32.const 1
          i32.store8 offset=40
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=42 align=2
          local.get 3
          i32.const 0
          i32.store offset=24
          local.get 3
          local.get 4
          i32.store offset=16
          local.get 3
          i64.const 8589934592
          i64.store offset=8 align=4
          local.get 3
          i32.const 6504
          i32.store offset=4
          local.get 3
          local.get 3
          i32.const 28
          i32.add
          i32.store offset=20
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=6 align=1
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 2
            local.get 0
            i32.const 8
            i32.add
            local.set 5
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=8
                local.set 7
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load16_u align=1
                      local.tee 8
                      i32.const 8
                      i32.shl
                      local.get 8
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 1 (;@8;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 4
                    local.get 7
                    local.get 6
                    i32.const 65535
                    i32.and
                    call $fn_1012
                    i32.eqz
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 4
                  local.get 7
                  local.get 6
                  i32.const 65535
                  i32.and
                  call $fn_1013
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.const 2
                i32.add
                local.set 5
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 2
                i32.const 1
                i32.sub
                local.tee 2
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            loop  ;; label = @5
              local.get 5
              i32.load16_u align=1
              local.tee 7
              if (result i32)  ;; label = @6
                local.get 0
                local.get 7
                i32.const 8
                i32.shl
                local.get 7
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                i32.add
              else
                i32.const 810032
              end
              local.get 1
              local.get 3
              i32.const 4
              i32.add
              call $fn_4146
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                local.get 5
                i32.const 2
                i32.add
                local.set 5
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 1
                i32.load offset=8
                local.set 7
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load16_u align=1
                      local.tee 8
                      i32.const 8
                      i32.shl
                      local.get 8
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 4
                    local.get 7
                    local.get 6
                    i32.const 65535
                    i32.and
                    call $fn_1013
                    br_if 3 (;@5;)
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 7
                  local.get 6
                  i32.const 65535
                  i32.and
                  call $fn_1012
                  br_if 2 (;@5;)
                end
                local.get 2
                i32.const 1
                i32.sub
                local.tee 2
                br_if 0 (;@6;)
              end
            end
          end
          local.get 3
          i32.const -57005
          i32.atomic.store offset=28
          local.get 3
          i32.atomic.load offset=36
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 24
            i32.add
            local.get 0
            call $via_font_collection_clear_caches_258
            local.get 0
            call $free
            local.get 3
            i32.const 0
            i32.atomic.store offset=36
          end
          local.get 3
          i32.load offset=60
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          call $free
        end
        local.get 3
        i32.const -64
        i32.sub
        global.set 0
        return
      end
      local.get 0
      local.get 1
      i32.load offset=8
      call $fn_2909
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=4 align=1
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.set 3
      local.get 0
      local.get 0
      i32.load16_u offset=2 align=1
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
      i32.shl
      i32.add
      i32.const 6
      i32.add
      local.set 4
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 1
        local.get 4
        local.get 0
        i32.const 2
        i32.shl
        i32.add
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
        call $fn_4147
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2271
  (func $fn_2271 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const -1
    i32.store offset=4
    local.get 1
    i32.const 12
    i32.add
    local.set 6
    i32.const -1
    local.set 5
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=48
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.get 3
          i32.const 4
          i32.add
          call $fn_221
          drop
          local.get 3
          i32.load offset=4
          br 1 (;@2;)
        end
        local.get 3
        i32.const -1
        i32.store offset=12
        local.get 3
        i32.const -1
        i32.store offset=8
        local.get 6
        local.get 3
        i32.const 8
        i32.add
        local.tee 4
        call $fn_221
        drop
        i32.const 0
        local.get 3
        i32.load offset=8
        br_if 0 (;@2;)
        drop
        local.get 3
        i32.const -1
        i32.store offset=8
        local.get 6
        local.get 3
        i32.const 12
        i32.add
        local.get 4
        call $fn_256
        local.get 3
        i32.load offset=8
        i32.const 1
        i32.add
      end
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.store
      local.get 0
      i32.const 4
      i32.add
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=2 align=1
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            local.get 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 6
            i32.mul
            i32.add
            local.set 9
            local.get 8
            local.set 4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u offset=48
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  local.get 3
                  call $fn_221
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 3
                  i32.load
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 3
                local.get 5
                i32.store offset=12
                local.get 3
                local.get 5
                i32.store offset=8
                local.get 6
                local.get 3
                i32.const 8
                i32.add
                call $fn_221
                drop
                local.get 5
                i32.const 1
                i32.add
                local.tee 7
                local.get 3
                i32.load offset=8
                i32.lt_u
                if  ;; label = @7
                  local.get 3
                  local.get 7
                  i32.store
                  br 1 (;@6;)
                end
                local.get 3
                local.get 5
                i32.store offset=8
                local.get 6
                local.get 3
                i32.const 12
                i32.add
                local.get 3
                i32.const 8
                i32.add
                call $fn_256
                local.get 3
                local.get 3
                i32.load offset=8
                i32.const 1
                i32.add
                local.tee 7
                i32.store
                local.get 7
                i32.const -1
                i32.eq
                br_if 4 (;@2;)
              end
              local.get 4
              i32.load16_u align=1
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.get 7
              i32.gt_u
              if  ;; label = @6
                local.get 2
                i32.const 12
                i32.add
                local.set 4
                local.get 2
                i32.load8_u offset=48
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  i32.const 0
                  call $fn_265
                  br 3 (;@4;)
                end
                local.get 4
                i32.load8_u
                i32.const 1
                i32.ne
                br_if 2 (;@4;)
                local.get 2
                i32.const -1
                i32.store offset=16
                local.get 4
                i32.const 0
                call $fn_243
                local.tee 4
                i32.eqz
                br_if 2 (;@4;)
                local.get 4
                i32.const -1
                i32.store
                local.get 4
                local.get 4
                i64.load offset=8
                i64.const 1
                i64.or
                i64.store offset=8
                br 2 (;@4;)
              end
              local.get 3
              local.get 4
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
              local.tee 5
              i32.store
              local.get 4
              i32.const 6
              i32.add
              local.tee 4
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 3
          i32.load
          local.tee 5
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=48
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 3
            call $fn_221
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 3
          local.get 5
          i32.store offset=12
          local.get 5
          i32.const -2
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const -1
            i32.store
            br 2 (;@2;)
          end
          local.get 3
          local.get 5
          i32.store offset=8
          local.get 6
          local.get 3
          i32.const 8
          i32.add
          call $fn_221
          drop
          local.get 5
          i32.const 1
          i32.add
          local.tee 4
          local.get 3
          i32.load offset=8
          i32.lt_u
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          local.get 5
          i32.store offset=8
          local.get 6
          local.get 3
          i32.const 12
          i32.add
          local.get 3
          i32.const 8
          i32.add
          call $fn_256
          local.get 3
          local.get 3
          i32.load offset=8
          i32.const 1
          i32.add
          local.tee 4
          i32.store
          local.get 4
          i32.const -1
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 12
        i32.add
        local.set 4
        local.get 2
        i32.load8_u offset=48
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 0
          call $fn_265
          br 1 (;@2;)
        end
        local.get 4
        i32.load8_u
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.store offset=16
        local.get 4
        i32.const 0
        call $fn_243
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.store
        local.get 4
        local.get 4
        i64.load offset=8
        i64.const 1
        i64.or
        i64.store offset=8
      end
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.const 8
      i32.shl
      local.get 4
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 6
      i32.mul
      i32.add
      i32.const 4
      i32.add
      local.set 10
      local.get 2
      i32.const 12
      i32.add
      local.set 7
      loop  ;; label = @2
        local.get 8
        i32.load16_u offset=2 align=1
        local.set 9
        local.get 3
        local.get 8
        i32.load16_u align=1
        local.tee 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 4
        i32.const 1
        i32.sub
        local.tee 0
        i32.store offset=4
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=48
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 3
            i32.const 4
            i32.add
            call $fn_221
            local.set 5
            local.get 3
            i32.load offset=4
            local.set 4
            br 1 (;@3;)
          end
          local.get 3
          local.get 0
          i32.store offset=12
          local.get 3
          local.get 0
          i32.store offset=8
          local.get 6
          local.get 3
          i32.const 8
          i32.add
          local.tee 11
          call $fn_221
          drop
          i32.const 1
          local.set 5
          local.get 3
          i32.load offset=8
          local.get 4
          i32.gt_u
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.store offset=8
          local.get 6
          local.get 3
          i32.const 12
          i32.add
          local.get 11
          call $fn_256
          local.get 3
          i32.load offset=8
          i32.const 1
          i32.add
          local.tee 4
          i32.const -1
          i32.ne
          local.set 5
        end
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 9
          i32.const 8
          i32.shl
          local.get 9
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.gt_u
          br_if 0 (;@3;)
          local.get 8
          i32.load16_u offset=4 align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 0
          local.get 2
          i32.load8_u offset=48
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            local.get 0
            call $fn_265
            br 1 (;@3;)
          end
          local.get 7
          i32.load8_u
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.store offset=16
          local.get 7
          local.get 0
          call $fn_243
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          local.tee 5
          local.get 5
          i64.load offset=8
          i64.const 1
          local.get 0
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.or
          i64.store offset=8
          local.get 4
          i32.const -1
          i32.store
        end
        local.get 8
        i32.const 6
        i32.add
        local.tee 8
        local.get 10
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2272
  (func $fn_2272 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const -1
    i32.store offset=4
    local.get 1
    i32.const 12
    i32.add
    local.set 3
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=48
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.const 4
          i32.add
          call $fn_221
          drop
          local.get 4
          i32.load offset=4
          br 1 (;@2;)
        end
        local.get 4
        i32.const -1
        i32.store offset=12
        local.get 4
        i32.const -1
        i32.store offset=8
        local.get 3
        local.get 4
        i32.const 8
        i32.add
        local.tee 5
        call $fn_221
        drop
        i32.const 0
        local.get 4
        i32.load offset=8
        br_if 0 (;@2;)
        drop
        local.get 4
        i32.const -1
        i32.store offset=8
        local.get 3
        local.get 4
        i32.const 12
        i32.add
        local.get 5
        call $fn_256
        local.get 4
        i32.load offset=8
        i32.const 1
        i32.add
      end
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=2 align=1
      local.set 5
      local.get 0
      i32.load16_u offset=4 align=1
      local.set 7
      local.get 4
      i32.const -1
      i32.store offset=4
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.load8_u offset=48
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.const 4
            i32.add
            call $fn_221
            drop
            local.get 4
            i32.load offset=4
            br 1 (;@3;)
          end
          local.get 4
          i32.const -1
          i32.store offset=12
          local.get 4
          i32.const -1
          i32.store offset=8
          local.get 3
          local.get 4
          i32.const 8
          i32.add
          local.tee 8
          call $fn_221
          drop
          i32.const 0
          local.get 4
          i32.load offset=8
          br_if 0 (;@3;)
          drop
          local.get 4
          i32.const -1
          i32.store offset=8
          local.get 3
          local.get 4
          i32.const 12
          i32.add
          local.get 8
          call $fn_256
          local.get 4
          i32.load offset=8
          i32.const 1
          i32.add
        end
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 6
        i32.const 8
        i32.shl
        local.get 6
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        if  ;; label = @3
          local.get 4
          i32.const -1
          i32.store offset=4
          local.get 5
          i32.const 8
          i32.shl
          local.get 5
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.get 7
          i32.const 8
          i32.shl
          local.get 7
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
          i32.const 1
          i32.sub
          local.set 5
          block (result i32)  ;; label = @4
            local.get 1
            i32.load8_u offset=48
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.const 4
              i32.add
              call $fn_812
              drop
              local.get 4
              i32.load offset=4
              br 1 (;@4;)
            end
            local.get 4
            i32.const -1
            i32.store offset=12
            local.get 4
            i32.const -1
            i32.store offset=8
            local.get 3
            local.get 4
            i32.const 8
            i32.add
            local.tee 8
            call $fn_812
            drop
            i32.const -2
            local.get 4
            i32.load offset=8
            i32.const -2
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 4
            i32.const -1
            i32.store offset=8
            local.get 3
            local.get 8
            local.get 4
            i32.const 12
            i32.add
            call $fn_1682
            local.get 4
            i32.load offset=8
            i32.const 1
            i32.sub
          end
          local.get 5
          i32.le_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 12
        i32.add
        local.set 3
        local.get 2
        i32.load8_u offset=48
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 0
          call $fn_265
          br 1 (;@2;)
        end
        local.get 3
        i32.load8_u
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.store offset=16
        local.get 3
        i32.const 0
        call $fn_243
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.store
        local.get 3
        local.get 3
        i64.load offset=8
        i64.const 1
        i64.or
        i64.store offset=8
      end
      local.get 0
      i32.load16_u offset=4 align=1
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 6
      i32.add
      local.set 15
      local.get 2
      i32.const 12
      i32.add
      local.set 7
      local.get 0
      i32.const 6
      i32.add
      local.set 10
      loop  ;; label = @2
        local.get 3
        local.set 5
        local.get 11
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
        local.tee 13
        i32.const 9
        i32.shr_u
        local.set 9
        local.get 1
        i32.load offset=32
        local.set 14
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 0
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=28
                local.tee 3
                local.get 1
                i32.atomic.load offset=20
                local.tee 6
                i32.le_u
                br_if 0 (;@6;)
                local.get 14
                local.get 6
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i32.load
                local.get 9
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=44
                local.get 6
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
                br 1 (;@5;)
              end
              i32.const 0
              local.get 3
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              drop
              local.get 3
              i32.const 1
              i32.sub
              local.set 3
              i32.const 0
              local.set 6
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 14
                    local.get 3
                    local.get 6
                    i32.add
                    i32.const 1
                    i32.shr_u
                    local.tee 12
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 16
                    i32.load
                    local.tee 8
                    local.get 9
                    i32.gt_s
                    if  ;; label = @9
                      local.get 12
                      i32.const 1
                      i32.sub
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 8
                    local.get 9
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 12
                    i32.const 1
                    i32.add
                    local.set 6
                  end
                  local.get 3
                  local.get 6
                  i32.ge_s
                  br_if 0 (;@7;)
                end
                i32.const 0
                br 2 (;@4;)
              end
              local.get 1
              local.get 12
              i32.atomic.store offset=20
              local.get 1
              i32.load offset=44
              local.get 16
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
            end
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 3
            local.get 13
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            i64.load offset=8
            local.get 13
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.and
          end
          local.get 1
          i32.load8_u offset=48
          i32.eq
          br_if 0 (;@3;)
          local.get 10
          i32.const 810032
          local.get 5
          select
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
          local.get 2
          i32.load8_u offset=48
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            local.get 3
            call $fn_265
            br 1 (;@3;)
          end
          local.get 7
          i32.load8_u
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.store offset=16
          local.get 7
          local.get 3
          call $fn_243
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          local.tee 9
          local.get 9
          i64.load offset=8
          i64.const 1
          local.get 3
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.or
          i64.store offset=8
          local.get 6
          i32.const -1
          i32.store
        end
        local.get 5
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 0
        local.get 3
        local.get 5
        i32.le_u
        select
        local.set 3
        local.get 11
        i32.const 1
        i32.add
        local.set 11
        local.get 10
        i32.const 2
        i32.const 0
        local.get 5
        select
        i32.add
        local.tee 10
        local.get 15
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2273
  (func $fn_2273 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 1
    local.get 1
    i32.load offset=28
    local.tee 3
    i32.const 1
    i32.add
    i32.store offset=28
    block  ;; label = @1
      local.get 3
      i32.const 35000
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=20
      local.tee 4
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 9
      i32.shr_u
      local.set 6
      local.get 4
      i32.load offset=32
      local.set 7
      block (result i32)  ;; label = @2
        i32.const 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load offset=28
            local.tee 3
            local.get 4
            i32.atomic.load offset=20
            local.tee 5
            i32.le_u
            br_if 0 (;@4;)
            local.get 7
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 5
            i32.load
            local.get 6
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=44
            local.get 5
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
            br 1 (;@3;)
          end
          i32.const 0
          local.get 3
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          drop
          local.get 3
          i32.const 1
          i32.sub
          local.set 3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 3
                local.get 8
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 5
                i32.const 3
                i32.shl
                i32.add
                i32.load
                local.tee 10
                local.get 6
                i32.gt_s
                if  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 6
                local.get 10
                i32.eq
                br_if 2 (;@4;)
                local.get 5
                i32.const 1
                i32.add
                local.set 8
              end
              local.get 3
              local.get 8
              i32.ge_s
              br_if 0 (;@5;)
            end
            i32.const 0
            br 2 (;@2;)
          end
          local.get 4
          local.get 5
          i32.atomic.store offset=20
          local.get 4
          i32.load offset=44
          local.get 7
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          i32.load offset=4
          i32.const 72
          i32.mul
          i32.add
        end
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 3
        local.get 2
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        i64.load offset=8
        local.get 2
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.and
      end
      local.get 4
      i32.load8_u offset=48
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=20
      local.tee 4
      i32.const 12
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=48
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 2
          call $fn_265
          br 1 (;@2;)
        end
        local.get 2
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.store offset=16
        local.get 3
        local.get 2
        call $fn_243
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        local.tee 4
        local.get 4
        i64.load offset=8
        i64.const 1
        local.get 2
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shl
        i64.or
        i64.store offset=8
        local.get 3
        i32.const -1
        i32.store
      end
      local.get 9
      local.get 1
      i32.load offset=8
      i32.store offset=12
      i32.const 0
      local.set 3
      local.get 9
      i32.const 0
      i32.store offset=8
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=4 align=1
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load16_u align=1
        local.tee 5
        i32.const 8
        i32.shl
        local.get 5
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 6
        i32.const 1
        local.get 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 4
        local.get 4
        i32.const 1
        i32.le_u
        select
        local.set 7
        local.get 0
        i32.const 6
        i32.add
        local.set 5
        loop  ;; label = @3
          i32.const 810032
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.get 0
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
          local.get 3
          i32.le_u
          select
          i32.load16_u align=1
          local.tee 4
          if (result i32)  ;; label = @4
            local.get 0
            local.get 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.get 9
          i32.const 8
          i32.add
          local.get 6
          call $fn_2910
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 7
            i32.eq
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.load16_u offset=4 align=1
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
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
        local.set 7
        i32.const 1
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 2
        local.get 2
        i32.const 1
        i32.le_u
        select
        local.set 8
        i32.const 0
        local.set 3
        loop  ;; label = @3
          i32.const 810032
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.get 0
          i32.load16_u offset=4 align=1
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
          i32.le_u
          select
          i32.load16_u align=1
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 0
            local.get 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.const 5
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;)
                end
                local.get 2
                local.get 1
                call $fn_2270
                br 2 (;@4;)
              end
              local.get 2
              local.get 1
              call $fn_2269
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 2
              i32.load16_u align=1
              i32.const 256
              i32.ne
              br_if 1 (;@4;)
              local.get 2
              i32.load16_u offset=2 align=1
              local.set 6
              local.get 2
              i32.load offset=4 align=1
              local.tee 4
              if (result i32)  ;; label = @6
                local.get 2
                local.get 4
                i32.const 24
                i32.shl
                local.get 4
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 4
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 4
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.add
              else
                i32.const 810032
              end
              local.set 2
              local.get 6
              i32.const 8
              i32.shl
              local.get 6
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 4
              i32.const 7
              i32.eq
              br_if 0 (;@5;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 5
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 2
              local.get 1
              call $fn_2270
              br 1 (;@4;)
            end
            local.get 2
            local.get 1
            call $fn_2269
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=24
      local.tee 1
      i32.const 12
      i32.add
      local.set 0
      local.get 1
      i32.load8_u offset=48
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_265
        br 1 (;@1;)
      end
      local.get 2
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.store offset=16
      local.get 0
      local.get 2
      call $fn_243
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      local.tee 1
      local.get 1
      i64.load offset=8
      i64.const 1
      local.get 2
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shl
      i64.or
      i64.store offset=8
      local.get 0
      i32.const -1
      i32.store
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2274
  ;; Public source: hb_hashmap_t<unsigned int, hb_pair_t<void const*, void const*>, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-plan-layout.cc | match: exact
  (func $fn_2274 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 16
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      local.get 1
      local.get 2
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 3
      i32.sub
      local.tee 1
      i32.shl
      local.tee 2
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      local.get 2
      if  ;; label = @2
        local.get 4
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 2
      local.get 0
      i32.const -1
      local.get 1
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      local.get 2
      i32.const 1
      i32.add
      i32.const 0
      local.get 2
      select
      local.set 7
      local.get 0
      i32.load offset=32
      local.set 8
      local.get 3
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 2
        i32.shl
        i32.const 848144
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 2
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 2
      i32.store offset=28
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 7
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 8
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          local.tee 2
          i32.load offset=4
          local.tee 4
          i32.const 1
          i32.and
          if  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 2
              i32.shr_u
              local.set 4
              i32.const 0
              local.set 6
              local.get 0
              i32.load8_u offset=12
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 0
                i32.load offset=24
                local.get 0
                i32.load offset=20
                local.tee 3
                i32.const 1
                i32.shr_u
                local.get 3
                i32.add
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  call $fn_2274
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load offset=32
                local.tee 9
                local.get 4
                local.get 0
                i32.load offset=28
                i32.rem_u
                local.tee 5
                i32.const 4
                i32.shl
                i32.add
                local.tee 10
                i32.load offset=4
                local.tee 11
                i32.const 2
                i32.and
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.set 12
                  local.get 2
                  i32.load
                  local.set 13
                  i32.const -1
                  local.set 3
                  loop  ;; label = @8
                    local.get 10
                    i32.load
                    local.get 13
                    i32.ne
                    if  ;; label = @9
                      local.get 3
                      local.get 3
                      local.get 5
                      local.get 3
                      i32.const -1
                      i32.ne
                      select
                      local.get 11
                      i32.const 1
                      i32.and
                      select
                      local.set 3
                      local.get 9
                      local.get 12
                      local.get 6
                      i32.const 1
                      i32.add
                      local.tee 6
                      local.get 5
                      i32.add
                      i32.and
                      local.tee 5
                      i32.const 4
                      i32.shl
                      i32.add
                      local.tee 10
                      i32.load offset=4
                      local.tee 11
                      i32.const 2
                      i32.and
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 5
                  local.get 3
                  local.get 3
                  i32.const -1
                  i32.eq
                  select
                else
                  local.get 5
                end
                i32.const 4
                i32.shl
                local.get 9
                i32.add
                local.tee 3
                i32.load8_u offset=4
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=20
                  i32.const 1
                  i32.sub
                  i32.store offset=20
                  local.get 0
                  local.get 0
                  i32.load offset=16
                  local.get 3
                  i32.load offset=4
                  i32.const 1
                  i32.and
                  i32.sub
                  i32.store offset=16
                end
                local.get 3
                local.get 2
                i32.load
                i32.store
                local.get 2
                i64.load offset=8 align=4
                local.set 14
                local.get 3
                local.get 4
                i32.const 2
                i32.shl
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 3
                local.get 14
                i64.store offset=8 align=4
                local.get 0
                local.get 0
                i32.load offset=20
                i32.const 1
                i32.add
                local.tee 2
                i32.store offset=20
                local.get 0
                local.get 0
                i32.load offset=16
                i32.const 1
                i32.add
                i32.store offset=16
                local.get 6
                local.get 0
                i32.load16_u offset=14
                i32.le_u
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=24
                local.tee 4
                local.get 2
                i32.const 3
                i32.shl
                i32.ge_u
                br_if 0 (;@6;)
                local.get 0
                local.get 4
                i32.const 8
                i32.sub
                call $fn_2274
                drop
              end
            end
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      call $free
    end
    i32.const 1)
  ;; Function 2275
  ;; Public source: hb_hashmap_t<unsigned int, hb::shared_ptr<hb_set_t>, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-plan-layout.cc | match: exact
  (func $fn_2275 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 12
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 4
      local.get 1
      local.get 1
      local.get 4
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 3
      i32.sub
      local.tee 1
      i32.shl
      local.tee 2
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      local.get 2
      i32.const 12
      i32.sub
      local.tee 2
      local.get 2
      i32.const 12
      i32.rem_u
      i32.sub
      i32.const 12
      i32.add
      local.tee 2
      if  ;; label = @2
        local.get 4
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 2
      local.get 0
      i32.const -1
      local.get 1
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      local.get 2
      i32.const 1
      i32.add
      i32.const 0
      local.get 2
      select
      local.set 6
      local.get 0
      i32.load offset=32
      local.set 7
      local.get 3
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 2
        i32.shl
        i32.const 848144
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 2
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 2
      i32.store offset=28
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 6
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 4
          i32.load offset=4
          local.tee 2
          i32.const 1
          i32.and
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 2
              i32.shr_u
              local.set 2
              i32.const 0
              local.set 8
              local.get 0
              i32.load8_u offset=12
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 0
                i32.load offset=24
                local.get 0
                i32.load offset=20
                local.tee 3
                i32.const 1
                i32.shr_u
                local.get 3
                i32.add
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  call $fn_2275
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load offset=32
                local.tee 9
                local.get 2
                local.get 0
                i32.load offset=28
                i32.rem_u
                local.tee 5
                i32.const 12
                i32.mul
                i32.add
                local.tee 10
                i32.load offset=4
                local.tee 11
                i32.const 2
                i32.and
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.set 12
                  local.get 4
                  i32.load
                  local.set 13
                  i32.const -1
                  local.set 3
                  loop  ;; label = @8
                    local.get 10
                    i32.load
                    local.get 13
                    i32.ne
                    if  ;; label = @9
                      local.get 3
                      local.get 3
                      local.get 5
                      local.get 3
                      i32.const -1
                      i32.ne
                      select
                      local.get 11
                      i32.const 1
                      i32.and
                      select
                      local.set 3
                      local.get 9
                      local.get 12
                      local.get 8
                      i32.const 1
                      i32.add
                      local.tee 8
                      local.get 5
                      i32.add
                      i32.and
                      local.tee 5
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 10
                      i32.load offset=4
                      local.tee 11
                      i32.const 2
                      i32.and
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 5
                  local.get 3
                  local.get 3
                  i32.const -1
                  i32.eq
                  select
                else
                  local.get 5
                end
                i32.const 12
                i32.mul
                local.get 9
                i32.add
                local.tee 3
                i32.load8_u offset=4
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=20
                  i32.const 1
                  i32.sub
                  i32.store offset=20
                  local.get 0
                  local.get 0
                  i32.load offset=16
                  local.get 3
                  i32.load offset=4
                  i32.const 1
                  i32.and
                  i32.sub
                  i32.store offset=16
                end
                local.get 3
                local.get 4
                i32.load
                i32.store
                local.get 3
                i32.load offset=8
                call $fn_440
                local.get 3
                local.get 4
                i32.load offset=8
                i32.store offset=8
                local.get 4
                i32.const 0
                i32.store offset=8
                local.get 3
                local.get 2
                i32.const 2
                i32.shl
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 0
                local.get 0
                i32.load offset=20
                i32.const 1
                i32.add
                local.tee 4
                i32.store offset=20
                local.get 0
                local.get 0
                i32.load offset=16
                i32.const 1
                i32.add
                i32.store offset=16
                local.get 8
                local.get 0
                i32.load16_u offset=14
                i32.le_u
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=24
                local.tee 2
                local.get 4
                i32.const 3
                i32.shl
                i32.ge_u
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                i32.const 8
                i32.sub
                call $fn_2275
                drop
              end
            end
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 0
          i32.load offset=8
          call $fn_440
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      call $free
    end
    i32.const 1)
  ;; Function 2276
  ;; Public source: hb_hashmap_t<hb::shared_ptr<hb_map_t>, unsigned int, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-plan-layout.cc | match: exact
  (func $fn_2276 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 12
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 4
      local.get 1
      local.get 1
      local.get 4
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 3
      i32.sub
      local.tee 1
      i32.shl
      local.tee 2
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      local.get 2
      i32.const 12
      i32.sub
      local.tee 2
      local.get 2
      i32.const 12
      i32.rem_u
      i32.sub
      i32.const 12
      i32.add
      local.tee 2
      if  ;; label = @2
        local.get 4
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 2
      local.get 0
      i32.const -1
      local.get 1
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      local.get 2
      i32.const 1
      i32.add
      i32.const 0
      local.get 2
      select
      local.set 7
      local.get 0
      i32.load offset=32
      local.set 8
      local.get 3
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 2
        i32.shl
        i32.const 848144
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 2
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 2
      i32.store offset=28
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 7
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 8
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 4
          i32.load offset=4
          local.tee 2
          i32.const 1
          i32.and
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 2
              i32.shr_u
              local.set 2
              i32.const 0
              local.set 9
              local.get 0
              i32.load8_u offset=12
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 0
                i32.load offset=24
                local.get 0
                i32.load offset=20
                local.tee 3
                i32.const 1
                i32.shr_u
                local.get 3
                i32.add
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  call $fn_2276
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load offset=32
                local.tee 6
                local.get 2
                local.get 0
                i32.load offset=28
                i32.rem_u
                local.tee 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 10
                i32.load offset=4
                local.tee 11
                i32.const 2
                i32.and
                if (result i32)  ;; label = @7
                  i32.const -1
                  local.set 5
                  block  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 11
                        i32.const 2
                        i32.shr_u
                        i32.eq
                        if  ;; label = @11
                          local.get 10
                          i32.load
                          local.get 4
                          i32.load
                          call $fn_2917
                          br_if 1 (;@10;)
                          local.get 0
                          i32.load offset=32
                          local.set 6
                        end
                        local.get 5
                        local.get 5
                        local.get 3
                        local.get 5
                        i32.const -1
                        i32.ne
                        select
                        local.get 6
                        local.get 3
                        i32.const 12
                        i32.mul
                        i32.add
                        i32.load8_u offset=4
                        i32.const 1
                        i32.and
                        select
                        local.set 5
                        local.get 6
                        local.get 0
                        i32.load offset=24
                        local.get 9
                        i32.const 1
                        i32.add
                        local.tee 9
                        local.get 3
                        i32.add
                        i32.and
                        local.tee 3
                        i32.const 12
                        i32.mul
                        i32.add
                        local.tee 10
                        i32.load offset=4
                        local.tee 11
                        i32.const 2
                        i32.and
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    local.get 0
                    i32.load offset=32
                    local.set 6
                  end
                  local.get 3
                  local.get 5
                  local.get 5
                  i32.const -1
                  i32.eq
                  select
                else
                  local.get 3
                end
                i32.const 12
                i32.mul
                local.get 6
                i32.add
                local.tee 3
                i32.load8_u offset=4
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=20
                  i32.const 1
                  i32.sub
                  i32.store offset=20
                  local.get 0
                  local.get 0
                  i32.load offset=16
                  local.get 3
                  i32.load offset=4
                  i32.const 1
                  i32.and
                  i32.sub
                  i32.store offset=16
                end
                local.get 3
                i32.load
                call $fn_1289
                local.get 3
                local.get 4
                i32.load
                i32.store
                local.get 4
                i32.const 0
                i32.store
                local.get 4
                i32.load offset=8
                local.set 4
                local.get 3
                local.get 2
                i32.const 2
                i32.shl
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 3
                local.get 4
                i32.store offset=8
                local.get 0
                local.get 0
                i32.load offset=20
                i32.const 1
                i32.add
                local.tee 4
                i32.store offset=20
                local.get 0
                local.get 0
                i32.load offset=16
                i32.const 1
                i32.add
                i32.store offset=16
                local.get 9
                local.get 0
                i32.load16_u offset=14
                i32.le_u
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=24
                local.tee 2
                local.get 4
                i32.const 3
                i32.shl
                i32.ge_u
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                i32.const 8
                i32.sub
                call $fn_2276
                drop
              end
            end
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 8
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 0
          i32.load
          call $fn_1289
          local.get 0
          i32.const 0
          i32.store
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      call $free
    end
    i32.const 1)
  ;; Function 2277
  (func $fn_2277 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 5
    i32.const 2
    i32.shl
    local.set 3
    loop  ;; label = @1
      local.get 3
      local.get 2
      local.get 2
      i32.const 1
      i32.shr_u
      i32.add
      i32.const 8
      i32.add
      local.tee 2
      i32.ge_u
      br_if 0 (;@1;)
    end
    block  ;; label = @1
      local.get 2
      i32.const 1073741823
      i32.gt_u
      if  ;; label = @2
        i32.const -1
        local.set 2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      i32.const -1
      i32.const 0
      local.get 2
      i32.const 2
      i32.shl
      call $fn_229
      local.tee 3
      select
      local.set 2
      local.get 0
      i32.load offset=4
      local.set 5
    end
    local.get 4
    i32.const 1
    i32.atomic.store offset=12
    local.get 4
    i32.const 1
    i32.atomic.store8 offset=16
    local.get 4
    i32.const 0
    i32.atomic.store offset=20
    local.get 4
    i32.const 0
    i32.store offset=28
    local.get 4
    i32.const 1
    i32.store8 offset=24
    local.get 4
    i32.const 0
    i32.atomic.store offset=32
    local.get 4
    i32.const 0
    i32.store8 offset=60
    local.get 4
    i64.const 0
    i64.store offset=52 align=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 5
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 13
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      local.set 17
      local.get 4
      i32.const 24
      i32.add
      local.set 16
      i32.const 810032
      i32.load
      local.set 18
      loop  ;; label = @2
        local.get 2
        local.set 5
        local.get 6
        local.set 9
        local.get 3
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i32.load
              local.tee 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.const 9
              i32.shr_u
              local.set 10
              local.get 4
              i32.load offset=44
              local.set 12
              block (result i32)  ;; label = @6
                i32.const 0
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=40
                    local.tee 3
                    local.get 4
                    i32.atomic.load offset=32
                    local.tee 2
                    i32.le_u
                    br_if 0 (;@8;)
                    local.get 12
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 2
                    i32.load
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=56
                    local.get 2
                    i32.load offset=4
                    i32.const 72
                    i32.mul
                    i32.add
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 3
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  drop
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.set 6
                  i32.const 0
                  local.set 3
                  block  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 12
                        local.get 3
                        local.get 6
                        i32.add
                        i32.const 1
                        i32.shr_u
                        local.tee 11
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 14
                        i32.load
                        local.tee 2
                        local.get 10
                        i32.gt_s
                        if  ;; label = @11
                          local.get 11
                          i32.const 1
                          i32.sub
                          local.set 6
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 10
                        i32.eq
                        br_if 2 (;@8;)
                        local.get 11
                        i32.const 1
                        i32.add
                        local.set 3
                      end
                      local.get 3
                      local.get 6
                      i32.le_s
                      br_if 0 (;@9;)
                    end
                    i32.const 0
                    br 2 (;@6;)
                  end
                  local.get 4
                  local.get 11
                  i32.atomic.store offset=32
                  local.get 4
                  i32.load offset=56
                  local.get 14
                  i32.load offset=4
                  i32.const 72
                  i32.mul
                  i32.add
                end
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                drop
                local.get 2
                local.get 8
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                i64.load offset=8
                local.get 8
                i32.const 63
                i32.and
                i64.extend_i32_u
                i64.shr_u
                i32.wrap_i64
                i32.const 1
                i32.and
              end
              local.get 4
              i32.load8_u offset=60
              local.tee 12
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=32
              local.set 11
              block (result i32)  ;; label = @6
                i32.const 0
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=28
                    local.tee 3
                    local.get 1
                    i32.atomic.load offset=20
                    local.tee 2
                    i32.le_u
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 2
                    i32.load
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=44
                    local.get 2
                    i32.load offset=4
                    i32.const 72
                    i32.mul
                    i32.add
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 3
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  drop
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.set 6
                  i32.const 0
                  local.set 3
                  block  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 11
                        local.get 3
                        local.get 6
                        i32.add
                        i32.const 1
                        i32.shr_u
                        local.tee 15
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 14
                        i32.load
                        local.tee 2
                        local.get 10
                        i32.gt_s
                        if  ;; label = @11
                          local.get 15
                          i32.const 1
                          i32.sub
                          local.set 6
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 10
                        i32.eq
                        br_if 2 (;@8;)
                        local.get 15
                        i32.const 1
                        i32.add
                        local.set 3
                      end
                      local.get 3
                      local.get 6
                      i32.le_s
                      br_if 0 (;@9;)
                    end
                    i32.const 0
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 15
                  i32.atomic.store offset=20
                  local.get 1
                  i32.load offset=44
                  local.get 14
                  i32.load offset=4
                  i32.const 72
                  i32.mul
                  i32.add
                end
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                drop
                local.get 2
                local.get 8
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                i64.load offset=8
                local.get 8
                i32.const 63
                i32.and
                i64.extend_i32_u
                i64.shr_u
                i32.wrap_i64
                i32.const 1
                i32.and
              end
              local.get 1
              i32.load8_u offset=48
              i32.eq
              if  ;; label = @6
                local.get 5
                local.set 2
                local.get 9
                local.set 6
                local.get 7
                local.set 3
                i32.const 1
                local.set 19
                br 3 (;@3;)
              end
              block  ;; label = @6
                local.get 12
                if  ;; label = @7
                  local.get 16
                  local.get 8
                  call $fn_265
                  br 1 (;@6;)
                end
                local.get 8
                i32.const -1
                i32.eq
                br_if 0 (;@6;)
                local.get 4
                i32.load8_u offset=24
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.store offset=28
                local.get 16
                local.get 8
                call $fn_243
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 8
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                local.tee 2
                local.get 2
                i64.load offset=8
                i64.const 1
                local.get 8
                i32.const 63
                i32.and
                i64.extend_i32_u
                i64.shl
                i64.or
                i64.store offset=8
                local.get 3
                i32.const -1
                i32.store
              end
              local.get 9
              i32.const 1
              i32.add
              local.set 6
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  local.get 9
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  if (result i32)  ;; label = @8
                    local.get 5
                  else
                    local.get 5
                    local.tee 2
                    local.get 6
                    i32.ge_u
                    br_if 1 (;@7;)
                    loop  ;; label = @9
                      local.get 6
                      local.get 2
                      local.get 2
                      i32.const 1
                      i32.shr_u
                      i32.add
                      i32.const 8
                      i32.add
                      local.tee 2
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.const 1073741824
                      i32.ge_u
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 5
                        if (result i32)  ;; label = @11
                          local.get 7
                        else
                          local.get 7
                          br_if 1 (;@10;)
                          i32.const 0
                        end
                        local.get 2
                        i32.const 2
                        i32.shl
                        call $fn_229
                        local.tee 3
                        br_if 4 (;@6;)
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 2
                      i32.shl
                      call $malloc
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 9
                      i32.const 2
                      i32.shl
                      local.tee 5
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 5
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 3
                      local.get 7
                      local.get 5
                      memory.copy
                      br 3 (;@6;)
                    end
                    local.get 5
                    i32.const -1
                    i32.xor
                  end
                  local.set 2
                  i32.const 1858944
                  local.get 18
                  i32.store
                  br 3 (;@4;)
                end
                local.get 5
                local.set 2
                local.get 7
                local.set 3
              end
              local.get 3
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              local.get 8
              i32.store
              br 2 (;@3;)
            end
            local.get 5
            local.set 2
          end
          local.get 9
          local.set 6
          local.get 7
          local.set 3
        end
        local.get 13
        i32.const 4
        i32.add
        local.tee 13
        local.get 17
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 1
    i32.add
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 6
          i32.gt_s
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            local.get 2
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            drop
            local.get 2
            local.get 7
            i32.ge_u
            br_if 1 (;@3;)
            local.get 2
            local.set 1
            loop  ;; label = @5
              local.get 7
              local.get 1
              local.get 1
              i32.const 1
              i32.shr_u
              i32.add
              i32.const 8
              i32.add
              local.tee 1
              i32.gt_u
              br_if 0 (;@5;)
            end
            local.get 2
            i32.const -1
            i32.xor
            local.get 1
            i32.const 1073741824
            i32.ge_u
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                if (result i32)  ;; label = @7
                  local.get 3
                else
                  local.get 3
                  br_if 1 (;@6;)
                  i32.const 0
                end
                local.get 1
                i32.const 2
                i32.shl
                call $fn_229
                local.tee 5
                br_if 4 (;@2;)
                br 1 (;@5;)
              end
              local.get 1
              i32.const 2
              i32.shl
              call $malloc
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.const 2
              i32.shl
              local.tee 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 5
              local.get 3
              local.get 2
              memory.copy
              br 3 (;@2;)
            end
            local.get 2
            i32.const -1
            i32.xor
          end
          local.set 1
          i32.const 1858944
          i32.const 810032
          i32.load
          i32.store
          local.get 6
          local.set 7
          local.get 3
          local.set 5
          br 2 (;@1;)
        end
        local.get 2
        local.set 1
        local.get 3
        local.set 5
      end
      local.get 5
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 0
      i32.store
    end
    local.get 0
    local.get 7
    i32.store offset=4
    local.get 0
    i32.load
    local.get 0
    local.get 1
    i32.store
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    local.get 5
    i32.store offset=8
    local.get 4
    i32.const 12
    i32.add
    call $fn_267
    local.get 4
    i32.load offset=48
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 4
      i32.const 0
      i32.store offset=52
      local.get 4
      i32.load offset=56
      call $free
    end
    local.get 4
    i32.const 0
    i32.store offset=56
    local.get 4
    i64.const 0
    i64.store offset=48 align=4
    local.get 4
    i32.load offset=36
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 4
      i32.const 0
      i32.store offset=40
      local.get 4
      i32.load offset=44
      call $free
    end
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    local.get 19)
  ;; Function 2278
  (func $fn_2278 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=2120
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 24
            i32.add
            local.get 0
            i32.const 1596
            i32.add
            local.get 2
            select
            local.tee 5
            i32.load8_u offset=12
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=32
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 148509539
            local.get 5
            i32.load offset=28
            i32.rem_u
            local.tee 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 3
            i32.load offset=4
            local.tee 4
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load
            i32.const 1196445523
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.load offset=24
              local.set 7
              i32.const 0
              local.set 4
              local.get 2
              local.set 3
              loop  ;; label = @6
                local.get 6
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 3
                i32.add
                local.get 7
                i32.and
                local.tee 3
                i32.const 12
                i32.mul
                i32.add
                local.tee 8
                i32.load offset=4
                local.tee 9
                i32.const 2
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 8
                i32.load
                i32.const 1196445523
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 9
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 0
              loop  ;; label = @6
                local.get 6
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 2
                i32.add
                local.get 7
                i32.and
                local.tee 2
                i32.const 12
                i32.mul
                i32.add
                local.tee 3
                i32.load offset=4
                local.tee 4
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 3
                  i32.load
                  i32.const 1196445523
                  i32.ne
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
              end
              i32.const 810032
              br 3 (;@2;)
            end
            local.get 4
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 1
          i64.const 0
          i64.store offset=21 align=1
          local.get 1
          i64.const 0
          i64.store
          local.get 1
          i32.const 0
          i32.store offset=32
          local.get 1
          i32.const 0
          i32.store8 offset=41
          local.get 0
          i32.load offset=36
          local.tee 0
          call $fn_324
          local.set 2
          local.get 1
          i32.const 1
          i32.store8 offset=40
          local.get 1
          local.get 2
          i32.store offset=36
          local.get 1
          local.get 1
          local.get 0
          i32.const 1196445523
          call $fn_288
          call $fn_4664
          local.tee 0
          i32.store offset=44
          local.get 1
          i32.load offset=32
          local.tee 2
          if  ;; label = @4
            local.get 2
            call $via_font_collection_clear_caches_210
          end
          block  ;; label = @4
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.atomic.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 1
          i32.const 1196445523
          i32.store
          local.get 5
          local.get 1
          i32.const -1998974109
          local.get 1
          i32.const 44
          i32.add
          call $fn_516
          local.get 1
          i32.load offset=44
          call $via_font_collection_clear_caches_210
          br 2 (;@1;)
        end
        local.get 6
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        i32.const 8
        i32.add
        i32.const 810032
        local.get 4
        i32.const 1
        i32.and
        select
      end
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2279
  ;; Public source: hb_hashmap_t<unsigned int, contour_point_vector_t, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-plan-var.cc | match: exact
  (func $fn_2279 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 20
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 4
      local.get 1
      local.get 1
      local.get 4
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 2
      i32.sub
      local.tee 1
      i32.shl
      local.tee 3
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      local.get 3
      i32.const 20
      i32.sub
      local.tee 3
      local.get 3
      i32.const 20
      i32.rem_u
      i32.sub
      i32.const 20
      i32.add
      local.tee 3
      if  ;; label = @2
        local.get 4
        i32.const 0
        local.get 3
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 3
      local.get 0
      i32.const -1
      local.get 1
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      local.get 3
      i32.const 1
      i32.add
      i32.const 0
      local.get 3
      select
      local.set 6
      local.get 0
      i32.load offset=32
      local.set 7
      local.get 2
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 2
        i32.shl
        i32.const 847984
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 3
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 3
      i32.store offset=28
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 6
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 4
          i32.load offset=4
          local.tee 3
          i32.const 1
          i32.and
          if  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 2
              i32.shr_u
              local.set 3
              i32.const 0
              local.set 8
              local.get 0
              i32.load8_u offset=12
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 0
                i32.load offset=24
                local.get 0
                i32.load offset=20
                local.tee 2
                i32.const 1
                i32.shr_u
                local.get 2
                i32.add
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  call $fn_2279
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load offset=32
                local.tee 9
                local.get 3
                local.get 0
                i32.load offset=28
                i32.rem_u
                local.tee 5
                i32.const 20
                i32.mul
                i32.add
                local.tee 10
                i32.load offset=4
                local.tee 11
                i32.const 2
                i32.and
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.set 12
                  local.get 4
                  i32.load
                  local.set 13
                  i32.const -1
                  local.set 2
                  loop  ;; label = @8
                    local.get 10
                    i32.load
                    local.get 13
                    i32.ne
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      local.get 5
                      local.get 2
                      i32.const -1
                      i32.ne
                      select
                      local.get 11
                      i32.const 1
                      i32.and
                      select
                      local.set 2
                      local.get 9
                      local.get 12
                      local.get 8
                      i32.const 1
                      i32.add
                      local.tee 8
                      local.get 5
                      i32.add
                      i32.and
                      local.tee 5
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 10
                      i32.load offset=4
                      local.tee 11
                      i32.const 2
                      i32.and
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 5
                  local.get 2
                  local.get 2
                  i32.const -1
                  i32.eq
                  select
                else
                  local.get 5
                end
                i32.const 20
                i32.mul
                local.get 9
                i32.add
                local.tee 2
                i32.load8_u offset=4
                i32.const 2
                i32.and
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=20
                  i32.const 1
                  i32.sub
                  i32.store offset=20
                  local.get 0
                  local.get 0
                  i32.load offset=16
                  local.get 2
                  i32.load offset=4
                  i32.const 1
                  i32.and
                  i32.sub
                  i32.store offset=16
                end
                local.get 2
                local.get 4
                i32.load
                i32.store
                local.get 2
                i32.load offset=8
                local.set 5
                local.get 2
                local.get 4
                i32.load offset=8
                i32.store offset=8
                local.get 4
                local.get 5
                i32.store offset=8
                local.get 2
                i32.load offset=12
                local.set 5
                local.get 2
                local.get 4
                i32.load offset=12
                i32.store offset=12
                local.get 4
                local.get 5
                i32.store offset=12
                local.get 2
                i32.load offset=16
                local.set 5
                local.get 2
                local.get 4
                i32.load offset=16
                i32.store offset=16
                local.get 4
                local.get 5
                i32.store offset=16
                local.get 2
                local.get 3
                i32.const 2
                i32.shl
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 0
                local.get 0
                i32.load offset=20
                i32.const 1
                i32.add
                local.tee 4
                i32.store offset=20
                local.get 0
                local.get 0
                i32.load offset=16
                i32.const 1
                i32.add
                i32.store offset=16
                local.get 8
                local.get 0
                i32.load16_u offset=14
                i32.le_u
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=24
                local.tee 3
                local.get 4
                i32.const 3
                i32.shl
                i32.ge_u
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                i32.const 8
                i32.sub
                call $fn_2279
                drop
              end
            end
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.load offset=8
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=12
            local.get 0
            i32.load offset=16
            call $free
          end
          local.get 0
          i32.const 0
          i32.store offset=16
          local.get 0
          i64.const 0
          i64.store offset=8 align=4
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      call $free
    end
    i32.const 1)
  ;; Function 2280
  ;; Public source: hb_hashmap_t<unsigned int, hb_pair_t<unsigned int, int>, false>::alloc(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-plan-var.cc (shared by several files) | match: exact
  (func $fn_2280 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.get 1
        i32.const 1
        i32.shr_u
        local.get 1
        i32.add
        i32.gt_u
        br_if 1 (;@1;)
      end
      i32.const 16
      i32.const 32
      i32.const 4
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      local.get 1
      local.get 2
      i32.lt_u
      select
      i32.const 1
      i32.shl
      local.tee 1
      local.get 1
      i32.const 4
      i32.le_u
      select
      i32.clz
      local.tee 3
      i32.sub
      local.tee 1
      i32.shl
      local.tee 2
      call $malloc
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=12
        i32.const 0
        return
      end
      local.get 2
      if  ;; label = @2
        local.get 4
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      i32.load offset=24
      local.set 2
      local.get 0
      i32.const -1
      local.get 1
      i32.shl
      i32.const -1
      i32.xor
      i32.store offset=24
      local.get 2
      i32.const 1
      i32.add
      i32.const 0
      local.get 2
      select
      local.set 2
      local.get 0
      i32.load offset=32
      local.set 5
      local.get 3
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 2
        i32.shl
        i32.const 847984
        i32.add
        i32.load
      else
        i32.const 2147483647
      end
      local.set 3
      local.get 0
      local.get 4
      i32.store offset=32
      local.get 0
      local.get 3
      i32.store offset=28
      local.get 0
      local.get 1
      i32.const 1
      i32.shl
      i32.store16 offset=14
      local.get 2
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 5
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          local.tee 4
          i32.load offset=4
          local.tee 3
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 3
            i32.const 2
            i32.shr_u
            local.get 4
            i32.const 8
            i32.add
            call $fn_2282
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    i32.const 1)
  ;; Function 2281
  ;; Public source: bool hb_hashmap_t<unsigned int, hb_pair_t<unsigned int, int>, false>::set_with_hash<unsigned int const&, hb_pair_t<unsigned int, int&>>(unsigned int const&, unsigned int, hb_pair_t<unsigned int, int&>&&, bool) | third_party/externals/harfbuzz/src/hb-subset-plan-var.cc | match: exact
  (func $fn_2281 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.const 1
      i32.shr_u
      local.get 4
      i32.add
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_2280
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 5
      local.get 2
      i32.const 1073741823
      i32.and
      local.tee 9
      local.get 0
      i32.load offset=28
      i32.rem_u
      local.tee 2
      i32.const 4
      i32.shl
      i32.add
      local.tee 6
      i32.load offset=4
      local.tee 7
      i32.const 2
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 10
        local.get 1
        i32.load
        local.set 11
        i32.const -1
        local.set 4
        loop  ;; label = @3
          local.get 6
          i32.load
          local.get 11
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 4
            local.get 2
            local.get 4
            i32.const -1
            i32.ne
            select
            local.get 7
            i32.const 1
            i32.and
            select
            local.set 4
            local.get 5
            local.get 10
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 2
            i32.add
            i32.and
            local.tee 2
            i32.const 4
            i32.shl
            i32.add
            local.tee 6
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            br_if 1 (;@3;)
          end
        end
        local.get 2
        local.get 4
        local.get 4
        i32.const -1
        i32.eq
        select
      else
        local.get 2
      end
      i32.const 4
      i32.shl
      local.get 5
      i32.add
      local.tee 2
      i32.load8_u offset=4
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.sub
        i32.store offset=20
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.and
        i32.sub
        i32.store offset=16
      end
      local.get 2
      local.get 1
      i32.load
      i32.store
      local.get 3
      i64.load32_u
      local.set 12
      local.get 3
      i32.load offset=4
      i64.load32_u
      local.set 13
      local.get 2
      local.get 9
      i32.const 2
      i32.shl
      i32.const 3
      i32.or
      i32.store offset=4
      local.get 2
      local.get 12
      local.get 13
      i64.const 32
      i64.shl
      i64.or
      i64.store offset=8 align=4
      local.get 0
      local.get 0
      i32.load offset=20
      i32.const 1
      i32.add
      local.tee 1
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 8
      local.get 0
      i32.load16_u offset=14
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.const 3
      i32.shl
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 8
      i32.sub
      call $fn_2280
      drop
    end)
  ;; Function 2282
  ;; Public source: bool hb_hashmap_t<unsigned int, hb_pair_t<unsigned int, int>, false>::set_with_hash<unsigned int const&, hb_pair_t<unsigned int, int>>(unsigned int const&, unsigned int, hb_pair_t<unsigned int, int>&&, bool) | third_party/externals/harfbuzz/src/hb-subset-plan-var.cc | match: exact
  (func $fn_2282 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.const 1
      i32.shr_u
      local.get 4
      i32.add
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_2280
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 5
      local.get 2
      i32.const 1073741823
      i32.and
      local.tee 9
      local.get 0
      i32.load offset=28
      i32.rem_u
      local.tee 2
      i32.const 4
      i32.shl
      i32.add
      local.tee 6
      i32.load offset=4
      local.tee 7
      i32.const 2
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 10
        local.get 1
        i32.load
        local.set 11
        i32.const -1
        local.set 4
        loop  ;; label = @3
          local.get 6
          i32.load
          local.get 11
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 4
            local.get 2
            local.get 4
            i32.const -1
            i32.ne
            select
            local.get 7
            i32.const 1
            i32.and
            select
            local.set 4
            local.get 5
            local.get 10
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 2
            i32.add
            i32.and
            local.tee 2
            i32.const 4
            i32.shl
            i32.add
            local.tee 6
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            br_if 1 (;@3;)
          end
        end
        local.get 2
        local.get 4
        local.get 4
        i32.const -1
        i32.eq
        select
      else
        local.get 2
      end
      i32.const 4
      i32.shl
      local.get 5
      i32.add
      local.tee 2
      i32.load8_u offset=4
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.sub
        i32.store offset=20
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.and
        i32.sub
        i32.store offset=16
      end
      local.get 2
      local.get 1
      i32.load
      i32.store
      local.get 3
      i64.load align=4
      local.set 12
      local.get 2
      local.get 9
      i32.const 2
      i32.shl
      i32.const 3
      i32.or
      i32.store offset=4
      local.get 2
      local.get 12
      i64.store offset=8 align=4
      local.get 0
      local.get 0
      i32.load offset=20
      i32.const 1
      i32.add
      local.tee 1
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 8
      local.get 0
      i32.load16_u offset=14
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.const 3
      i32.shl
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 8
      i32.sub
      call $fn_2280
      drop
    end)
  ;; Function 2283
  (func $fn_2283 (type 19) (result i32)
    (local i32)
    i32.const 1
    i32.const 36
    call $fn_289
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 810032
      return
    end
    local.get 0
    i32.const 1
    i32.atomic.store
    local.get 0
    i32.const 1
    i32.atomic.store8 offset=4
    local.get 0
    i32.const 0
    i32.atomic.store offset=8
    local.get 0
    i32.const 1
    i32.store8 offset=12
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=14 align=2
    local.get 0
    i64.const 0
    i64.store offset=28 align=2
    local.get 0
    i32.const 1
    i32.atomic.store
    local.get 0
    i32.const 1
    i32.atomic.store8 offset=4
    local.get 0
    i32.const 0
    i32.atomic.store offset=8
    local.get 0
    i32.atomic.load
    drop
    local.get 0)
  ;; Function 2284
  (func $fn_2284 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 1868388
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868388
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868388
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1833916
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 1833916
      call $fn_253
    end
    local.get 2
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    i32.load offset=12
    local.get 4
    i32.load offset=16
    i32.const 0
    call $fn_250
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=56
            local.tee 7
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.get 5
            local.get 3
            i32.const -2048144789
            i32.mul
            local.tee 6
            i32.const 13
            i32.shr_u
            local.get 6
            i32.xor
            i32.const -1028477387
            i32.mul
            local.tee 6
            i32.const 16
            i32.shr_u
            i32.xor
            local.get 6
            i32.xor
            local.tee 5
            local.get 5
            i32.const 1
            i32.le_u
            select
            local.tee 10
            local.get 7
            i32.const 1
            i32.sub
            i32.and
            local.set 5
            loop  ;; label = @5
              local.get 1
              i32.load offset=60
              local.get 5
              i32.const 4
              i32.shl
              i32.add
              local.tee 6
              i32.load
              local.tee 9
              if  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 6
                  i32.load offset=8
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 4
                  i32.add
                  local.tee 6
                  i32.load
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 9
                  call $fn_5238
                  br_if 3 (;@4;)
                  local.get 1
                  i32.load offset=56
                  local.set 7
                end
                local.get 5
                local.get 7
                i32.const 0
                local.get 5
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 5
                local.get 11
                i32.const 1
                i32.add
                local.tee 11
                local.get 7
                i32.lt_s
                br_if 1 (;@5;)
              end
            end
            local.get 4
            i32.eqz
            br_if 2 (;@2;)
            i32.const 1
            local.set 5
            i32.const 0
            br 1 (;@3;)
          end
          local.get 6
          i32.eqz
          local.set 5
          local.get 6
          i32.const 8
          i32.add
        end
        local.get 4
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load offset=4
          local.tee 6
          if  ;; label = @4
            local.get 4
            i32.load offset=12
            local.get 4
            i32.load offset=8
            local.get 6
            call_indirect (type 2)
          end
          local.get 4
          call $free
        end
        local.get 5
        br_if 0 (;@2;)
        i32.load
        local.set 7
        br 1 (;@1;)
      end
      i32.const 16
      call $allocate_or_abort_207
      i32.const 0
      call $fn_327
      local.tee 7
      i32.const 75944
      local.get 3
      call $fn_340
      local.get 2
      i32.load
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 8
      local.get 4
      i32.store
      local.get 7
      local.get 8
      call $via_images_deferred_from_encoded_data_1223
      local.get 1
      i32.const 1
      call $fn_806
      local.set 7
      block  ;; label = @2
        local.get 8
        i32.load
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        local.tee 5
        if  ;; label = @3
          local.get 4
          i32.load offset=12
          local.get 4
          i32.load offset=8
          local.get 5
          call_indirect (type 2)
        end
        local.get 4
        call $free
      end
      local.get 2
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 1
      i32.const 52
      i32.add
      local.set 4
      local.get 8
      local.get 7
      i32.store offset=12
      local.get 8
      local.get 3
      i32.store offset=8
      local.get 8
      local.get 2
      i32.store offset=4
      local.get 1
      i32.load offset=56
      local.tee 2
      i32.const 3
      i32.mul
      local.get 1
      i32.load offset=52
      i32.const 2
      i32.shl
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 3
        local.get 4
        i32.const 0
        i32.store
        local.get 4
        i32.load offset=4
        local.set 10
        local.get 4
        i32.const 4
        local.get 2
        i32.const 1
        i32.shl
        local.get 2
        i32.const 0
        i32.le_s
        select
        local.tee 5
        i32.store offset=4
        local.get 4
        i32.load offset=8
        local.set 6
        i32.const -1
        local.get 5
        i32.const 4
        i32.shl
        local.tee 9
        i32.const 4
        i32.or
        local.get 5
        i32.const 268435455
        i32.gt_u
        select
        call $allocate_or_abort_207
        local.tee 1
        local.get 5
        i32.store
        local.get 1
        i32.const 4
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.set 1
          local.get 5
          i32.const 7
          i32.and
          local.tee 11
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
              local.get 1
              i32.const 16
              i32.add
              local.set 1
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 1
          i32.sub
          i32.const 268435455
          i32.and
          i32.const 7
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 9
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=112
            local.get 1
            i32.const 0
            i32.store offset=96
            local.get 1
            i32.const 0
            i32.store offset=80
            local.get 1
            i32.const 0
            i32.store offset=64
            local.get 1
            i32.const 0
            i32.store offset=48
            local.get 1
            i32.const 0
            i32.store offset=32
            local.get 1
            i32.const 0
            i32.store offset=16
            local.get 1
            i32.const 0
            i32.store
            local.get 1
            i32.const 128
            i32.add
            local.tee 1
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 2
        i32.store offset=8
        i32.const 0
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            local.get 10
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 6
                local.get 1
                i32.const 4
                i32.shl
                i32.add
                local.tee 2
                i32.load
                if  ;; label = @7
                  local.get 4
                  local.get 2
                  i32.const 4
                  i32.add
                  call $fn_4177
                end
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 10
                i32.ne
                br_if 0 (;@6;)
                br 2 (;@4;)
              end
              unreachable
            end
            local.get 6
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 6
          i32.const 4
          i32.sub
          local.tee 5
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 6
            local.get 1
            i32.const 4
            i32.shl
            i32.add
            local.set 3
            loop  ;; label = @5
              local.get 3
              i32.const 16
              i32.sub
              local.tee 1
              i32.load
              if  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 12
                  i32.sub
                  i32.load
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=4
                  local.tee 3
                  if  ;; label = @8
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
                local.get 1
                i32.const 0
                i32.store
              end
              local.get 1
              local.tee 3
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          call $free
        end
      end
      local.get 4
      local.get 8
      i32.const 4
      i32.add
      call $fn_4177
      local.get 8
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
    i32.const 1833916
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      i32.const 1833916
      i32.const 1
      call $fn_255
    end
    i32.const 16
    call $allocate_or_abort_207
    local.tee 1
    v128.const i32x4 0x001bfa3c 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 1
    i32.const 0
    call $fn_348
    local.get 1
    i32.const 65463
    call $fn_1004
    local.get 1
    local.get 7
    call $fn_808
    local.get 0
    i32.const 12
    i32.store8 offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2285
  ;; Public source: (anonymous namespace)::serialize_image(SkImage const*, int, SkPDFDocument*, SkPDFIndirectReference) | src/pdf/SkPDFBitmap.cpp | match: likely
  (func $fn_2285 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 i64)
    global.get 0
    i32.const 4240
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=24
    local.set 19
    local.get 0
    i32.load offset=20
    local.set 14
    local.get 5
    i32.const 96
    i32.add
    local.get 0
    local.get 0
    i32.load
    i32.load offset=96
    call_indirect (type 2)
    block  ;; label = @1
      local.get 5
      i32.load offset=96
      local.tee 4
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.store offset=96
        local.get 5
        local.get 4
        i32.store offset=48
        local.get 5
        i32.const 48
        i32.add
        local.get 0
        i32.load offset=8
        local.get 2
        local.get 14
        local.get 19
        local.get 3
        call $fn_4180
        local.set 15
        local.get 4
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load offset=4
          local.tee 6
          if  ;; label = @4
            local.get 4
            i32.load offset=12
            local.get 4
            i32.load offset=8
            local.get 6
            call_indirect (type 2)
          end
          local.get 4
          call $free
        end
        block  ;; label = @3
          local.get 5
          i32.load offset=96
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
          i32.load offset=4
          local.tee 6
          if  ;; label = @4
            local.get 4
            i32.load offset=12
            local.get 4
            i32.load offset=8
            local.get 6
            call_indirect (type 2)
          end
          local.get 4
          call $free
        end
        local.get 15
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 16
      i32.add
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
      local.get 4
      local.set 10
      local.get 0
      i32.load offset=24
      local.set 6
      local.get 0
      i32.load offset=20
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=12
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            local.get 5
            i32.const 96
            i32.add
            local.tee 4
            i64.const 8589934593
            i64.store offset=4 align=4
            local.get 4
            i32.const 0
            i32.store
            local.get 4
            local.get 11
            i64.extend_i32_u
            local.get 6
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            i64.store offset=12 align=4
            local.get 10
            local.get 4
            call $fn_1204
            local.get 4
            call $fn_211
            drop
            br 2 (;@2;)
          end
          local.get 5
          i32.const 96
          i32.add
          local.tee 4
          local.get 11
          local.get 6
          i32.const 14
          i32.const 1
          call $via_image_encode_to_bytes_560
          local.get 10
          local.get 4
          call $fn_1204
          local.get 4
          call $fn_211
          drop
          br 1 (;@2;)
        end
        local.get 10
        i32.load offset=20
        local.set 7
        local.get 5
        i32.const 4224
        i32.add
        local.set 12
        local.get 0
        i32.load offset=8
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 12
        local.get 4
        i32.store
        local.get 5
        i32.const 96
        i32.add
        local.tee 4
        local.get 11
        local.get 6
        i32.const 6
        i32.const 1
        i32.const 3
        local.get 7
        i32.const 1
        i32.eq
        select
        local.get 12
        call $fn_752
        local.get 10
        local.get 4
        call $fn_1204
        local.get 4
        call $fn_211
        drop
        local.get 5
        i32.load offset=4224
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        call $free
      end
      local.get 0
      i32.const 0
      local.get 10
      i32.const 4
      i32.add
      local.tee 12
      local.tee 4
      i32.const 8
      i32.add
      local.get 4
      i32.load
      local.get 4
      i32.load offset=4
      i32.const 0
      i32.const 0
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=48
      call_indirect (type 15)
      i32.eqz
      if  ;; label = @2
        local.get 10
        i32.const -16777216
        call $fn_2467
      end
      i32.const 1
      local.set 6
      local.get 2
      i32.load offset=3064
      local.set 15
      block  ;; label = @2
        local.get 10
        i32.load offset=20
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 10
        i32.load offset=16
        local.tee 0
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        i32.const 862604837
        local.get 0
        i32.shr_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 0
        local.set 4
        local.get 12
        i32.load offset=20
        local.set 6
        local.get 12
        i32.load offset=24
        local.set 11
        i32.const 1
        local.set 0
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
                                  local.get 12
                                  i32.load offset=12
                                  i32.const 1
                                  i32.sub
                                  br_table 8 (;@7;) 12 (;@3;) 3 (;@12;) 7 (;@8;) 12 (;@3;) 7 (;@8;) 4 (;@11;) 4 (;@11;) 12 (;@3;) 12 (;@3;) 12 (;@3;) 2 (;@13;) 1 (;@14;) 12 (;@3;) 6 (;@9;) 6 (;@9;) 12 (;@3;) 5 (;@10;) 12 (;@3;) 11 (;@4;) 12 (;@3;) 12 (;@3;) 9 (;@6;) 12 (;@3;) 12 (;@3;) 0 (;@15;) 7 (;@8;) 12 (;@3;) 12 (;@3;) 10 (;@5;)
                                end
                                local.get 11
                                i32.const 0
                                i32.le_s
                                br_if 11 (;@3;)
                                local.get 6
                                i32.const 0
                                i32.le_s
                                br_if 11 (;@3;)
                                local.get 12
                                i32.load offset=4
                                local.set 13
                                local.get 12
                                i32.load
                                local.set 16
                                local.get 6
                                i32.const 2147483646
                                i32.and
                                local.set 4
                                local.get 6
                                i32.const 1
                                i32.eq
                                local.set 17
                                loop  ;; label = @15
                                  local.get 16
                                  local.get 9
                                  local.get 13
                                  i32.mul
                                  i32.add
                                  local.set 8
                                  i32.const 0
                                  local.set 0
                                  i32.const 65535
                                  local.set 7
                                  block  ;; label = @16
                                    local.get 17
                                    i32.eqz
                                    if  ;; label = @17
                                      v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
                                      local.set 31
                                      loop  ;; label = @18
                                        local.get 31
                                        local.get 8
                                        local.get 0
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        v128.load align=8
                                        i32.const 48
                                        i64x2.shr_u
                                        local.get 31
                                        i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
                                        v128.and
                                        local.set 31
                                        local.get 0
                                        i32.const 2
                                        i32.add
                                        local.tee 0
                                        local.get 4
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      local.get 31
                                      local.get 31
                                      local.get 31
                                      i8x16.shuffle 2 3 0 1 0 1 0 1 0 1 0 1 0 1 0 1
                                      v128.and
                                      i16x8.extract_lane_u 0
                                      local.set 7
                                      local.get 4
                                      local.tee 0
                                      local.get 6
                                      i32.eq
                                      br_if 1 (;@16;)
                                    end
                                    loop  ;; label = @17
                                      local.get 7
                                      local.get 8
                                      local.get 0
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      i32.load16_u offset=6
                                      i32.and
                                      local.set 7
                                      local.get 0
                                      i32.const 1
                                      i32.add
                                      local.tee 0
                                      local.get 6
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 7
                                  i32.const 65535
                                  i32.and
                                  local.tee 7
                                  i32.const 65535
                                  i32.eq
                                  local.set 0
                                  local.get 7
                                  i32.const 65535
                                  i32.ne
                                  br_if 12 (;@3;)
                                  local.get 9
                                  i32.const 1
                                  i32.add
                                  local.tee 9
                                  local.get 11
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 11 (;@3;)
                              end
                              local.get 11
                              i32.const 0
                              i32.le_s
                              br_if 10 (;@3;)
                              local.get 6
                              i32.const 0
                              i32.le_s
                              br_if 10 (;@3;)
                              local.get 12
                              i32.load offset=4
                              local.set 13
                              local.get 12
                              i32.load
                              local.set 16
                              local.get 6
                              i32.const 2147483646
                              i32.and
                              local.set 4
                              local.get 6
                              i32.const 1
                              i32.eq
                              local.set 17
                              loop  ;; label = @14
                                local.get 16
                                local.get 9
                                local.get 13
                                i32.mul
                                i32.add
                                local.set 8
                                i32.const 0
                                local.set 0
                                i32.const 65472
                                local.set 7
                                block  ;; label = @15
                                  local.get 17
                                  i32.eqz
                                  if  ;; label = @16
                                    v128.const i32x4 0xffffffc0 0x00000000 0x00000000 0x00000000
                                    local.set 31
                                    loop  ;; label = @17
                                      local.get 31
                                      local.get 8
                                      local.get 0
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      v128.load align=8
                                      i32.const 48
                                      i64x2.shr_u
                                      local.get 31
                                      i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
                                      v128.and
                                      local.set 31
                                      local.get 0
                                      i32.const 2
                                      i32.add
                                      local.tee 0
                                      local.get 4
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    local.get 31
                                    local.get 31
                                    local.get 31
                                    i8x16.shuffle 2 3 0 1 0 1 0 1 0 1 0 1 0 1 0 1
                                    v128.and
                                    i16x8.extract_lane_u 0
                                    local.set 7
                                    local.get 4
                                    local.tee 0
                                    local.get 6
                                    i32.eq
                                    br_if 1 (;@15;)
                                  end
                                  loop  ;; label = @16
                                    local.get 7
                                    local.get 8
                                    local.get 0
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    i32.load16_u offset=6
                                    i32.and
                                    local.set 7
                                    local.get 0
                                    i32.const 1
                                    i32.add
                                    local.tee 0
                                    local.get 6
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 7
                                i32.const 65535
                                i32.and
                                local.tee 7
                                i32.const 65472
                                i32.eq
                                local.set 0
                                local.get 7
                                i32.const 65472
                                i32.ne
                                br_if 11 (;@3;)
                                local.get 9
                                i32.const 1
                                i32.add
                                local.tee 9
                                local.get 11
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 10 (;@3;)
                            end
                            local.get 11
                            i32.const 0
                            i32.le_s
                            br_if 9 (;@3;)
                            local.get 6
                            i32.const 0
                            i32.le_s
                            br_if 9 (;@3;)
                            local.get 12
                            i32.load offset=4
                            local.set 9
                            local.get 12
                            i32.load
                            local.set 8
                            loop  ;; label = @13
                              local.get 8
                              local.get 4
                              local.get 9
                              i32.mul
                              i32.add
                              local.set 13
                              i32.const 0
                              local.set 0
                              i32.const 0
                              local.set 7
                              loop  ;; label = @14
                                local.get 13
                                local.get 7
                                i32.const 3
                                i32.shl
                                i32.add
                                i64.load
                                i64.const -2341871806232657920
                                i64.lt_u
                                br_if 11 (;@3;)
                                local.get 7
                                i32.const 1
                                i32.add
                                local.tee 7
                                local.get 6
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              i32.const 1
                              local.set 0
                              local.get 4
                              i32.const 1
                              i32.add
                              local.tee 4
                              local.get 11
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 9 (;@3;)
                          end
                          local.get 11
                          i32.const 0
                          i32.le_s
                          br_if 8 (;@3;)
                          local.get 6
                          i32.const 2147483644
                          i32.and
                          local.set 4
                          local.get 12
                          i32.load offset=4
                          local.set 13
                          local.get 12
                          i32.load
                          local.set 16
                          i32.const 65535
                          local.set 7
                          local.get 6
                          i32.const 0
                          i32.le_s
                          local.set 17
                          local.get 6
                          i32.const 4
                          i32.lt_u
                          local.set 18
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 17
                              br_if 0 (;@13;)
                              local.get 16
                              local.get 9
                              local.get 13
                              i32.mul
                              i32.add
                              local.set 8
                              i32.const 0
                              local.set 0
                              local.get 18
                              i32.eqz
                              if  ;; label = @14
                                v128.const i32x4 0xffff0000 0xffffffff 0x00000000 0x00000000
                                local.get 7
                                i16x8.replace_lane 0
                                local.set 31
                                loop  ;; label = @15
                                  local.get 31
                                  local.get 8
                                  local.get 0
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  v128.load64_zero align=2
                                  v128.and
                                  local.set 31
                                  local.get 0
                                  i32.const 4
                                  i32.add
                                  local.tee 0
                                  local.get 4
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 31
                                i32x4.extend_low_i16x8_u
                                local.tee 31
                                local.get 31
                                local.get 31
                                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                v128.and
                                local.tee 31
                                local.get 31
                                local.get 31
                                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                v128.and
                                i32x4.extract_lane 0
                                local.set 7
                                local.get 4
                                local.tee 0
                                local.get 6
                                i32.eq
                                br_if 1 (;@13;)
                              end
                              loop  ;; label = @14
                                local.get 7
                                local.get 8
                                local.get 0
                                i32.const 1
                                i32.shl
                                i32.add
                                i32.load16_u
                                i32.and
                                local.set 7
                                local.get 0
                                i32.const 1
                                i32.add
                                local.tee 0
                                local.get 6
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 7
                            i32.const 15
                            i32.and
                            local.tee 8
                            i32.const 15
                            i32.eq
                            local.set 0
                            local.get 8
                            i32.const 15
                            i32.ne
                            br_if 9 (;@3;)
                            local.get 9
                            i32.const 1
                            i32.add
                            local.tee 9
                            local.get 11
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 8 (;@3;)
                        end
                        local.get 11
                        i32.const 0
                        i32.le_s
                        br_if 7 (;@3;)
                        local.get 6
                        i32.const 2147483644
                        i32.and
                        local.set 4
                        local.get 12
                        i32.load offset=4
                        local.set 13
                        local.get 12
                        i32.load
                        local.set 16
                        i32.const -1
                        local.set 7
                        local.get 6
                        i32.const 0
                        i32.le_s
                        local.set 17
                        local.get 6
                        i32.const 4
                        i32.lt_u
                        local.set 18
                        loop  ;; label = @11
                          local.get 17
                          i32.eqz
                          if  ;; label = @12
                            local.get 16
                            local.get 9
                            local.get 13
                            i32.mul
                            i32.add
                            local.set 8
                            i32.const 0
                            local.set 0
                            block  ;; label = @13
                              local.get 18
                              i32.eqz
                              if  ;; label = @14
                                v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
                                local.get 7
                                i32x4.replace_lane 0
                                local.set 31
                                loop  ;; label = @15
                                  local.get 8
                                  local.get 0
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  v128.load align=4
                                  local.get 31
                                  v128.and
                                  local.set 31
                                  local.get 0
                                  i32.const 4
                                  i32.add
                                  local.tee 0
                                  local.get 4
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 31
                                local.get 31
                                local.get 31
                                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                v128.and
                                local.tee 31
                                local.get 31
                                local.get 31
                                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                v128.and
                                i32x4.extract_lane 0
                                local.set 7
                                local.get 4
                                local.tee 0
                                local.get 6
                                i32.eq
                                br_if 1 (;@13;)
                              end
                              loop  ;; label = @14
                                local.get 8
                                local.get 0
                                i32.const 2
                                i32.shl
                                i32.add
                                i32.load
                                local.get 7
                                i32.and
                                local.set 7
                                local.get 0
                                i32.const 1
                                i32.add
                                local.tee 0
                                local.get 6
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 7
                            i32.const -1073741825
                            i32.le_u
                            br_if 7 (;@5;)
                          end
                          i32.const 1
                          local.set 0
                          local.get 11
                          local.get 9
                          i32.const 1
                          i32.add
                          local.tee 9
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 7 (;@3;)
                      end
                      local.get 11
                      i32.const 0
                      i32.le_s
                      br_if 6 (;@3;)
                      local.get 6
                      i32.const 0
                      i32.le_s
                      br_if 6 (;@3;)
                      local.get 12
                      i32.load
                      local.set 9
                      local.get 12
                      i32.load offset=4
                      i32.const -4
                      i32.and
                      local.set 7
                      loop  ;; label = @10
                        local.get 9
                        i32.const 12
                        i32.add
                        local.set 8
                        i32.const 0
                        local.set 0
                        loop  ;; label = @11
                          local.get 8
                          local.get 0
                          i32.const 4
                          i32.shl
                          i32.add
                          f32.load
                          f32.const 0x1p+0 (;=1;)
                          f32.lt
                          br_if 6 (;@5;)
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 0
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 7
                        local.get 9
                        i32.add
                        local.set 9
                        i32.const 1
                        local.set 0
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        local.get 11
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 6 (;@3;)
                    end
                    local.get 11
                    i32.const 0
                    i32.le_s
                    br_if 5 (;@3;)
                    local.get 6
                    i32.const 0
                    i32.le_s
                    br_if 5 (;@3;)
                    local.get 12
                    i32.load offset=4
                    i32.const 1
                    i32.shr_u
                    local.set 7
                    local.get 12
                    i32.load
                    local.set 9
                    loop  ;; label = @9
                      local.get 9
                      i32.const 6
                      i32.add
                      local.set 8
                      i32.const 0
                      local.set 0
                      loop  ;; label = @10
                        local.get 8
                        local.get 0
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.load16_u
                        i32.const 15360
                        i32.lt_u
                        br_if 5 (;@5;)
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      i32.const 1
                      local.set 0
                      local.get 9
                      local.get 7
                      i32.const 1
                      i32.shl
                      i32.add
                      local.set 9
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 11
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 5 (;@3;)
                  end
                  local.get 11
                  i32.const 0
                  i32.le_s
                  br_if 4 (;@3;)
                  local.get 6
                  i32.const 2147483644
                  i32.and
                  local.set 4
                  local.get 12
                  i32.load offset=4
                  local.set 13
                  local.get 12
                  i32.load
                  local.set 16
                  i32.const -1
                  local.set 7
                  local.get 6
                  i32.const 0
                  i32.le_s
                  local.set 17
                  local.get 6
                  i32.const 4
                  i32.lt_u
                  local.set 18
                  loop  ;; label = @8
                    local.get 17
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      local.get 9
                      local.get 13
                      i32.mul
                      i32.add
                      local.set 8
                      i32.const 0
                      local.set 0
                      block  ;; label = @10
                        local.get 18
                        i32.eqz
                        if  ;; label = @11
                          v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
                          local.get 7
                          i32x4.replace_lane 0
                          local.set 31
                          loop  ;; label = @12
                            local.get 8
                            local.get 0
                            i32.const 2
                            i32.shl
                            i32.add
                            v128.load align=4
                            local.get 31
                            v128.and
                            local.set 31
                            local.get 0
                            i32.const 4
                            i32.add
                            local.tee 0
                            local.get 4
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 31
                          local.get 31
                          local.get 31
                          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                          v128.and
                          local.tee 31
                          local.get 31
                          local.get 31
                          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                          v128.and
                          i32x4.extract_lane 0
                          local.set 7
                          local.get 4
                          local.tee 0
                          local.get 6
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 8
                          local.get 0
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.get 7
                          i32.and
                          local.set 7
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 0
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      i32.const -16777217
                      i32.le_u
                      br_if 4 (;@5;)
                    end
                    i32.const 1
                    local.set 0
                    local.get 11
                    local.get 9
                    i32.const 1
                    i32.add
                    local.tee 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                local.get 11
                i32.const 0
                i32.le_s
                br_if 3 (;@3;)
                local.get 6
                i32.const 2147483644
                i32.and
                local.set 4
                local.get 12
                i32.load offset=4
                local.set 13
                local.get 12
                i32.load
                local.set 16
                local.get 6
                i32.const 0
                i32.le_s
                local.set 17
                local.get 6
                i32.const 4
                i32.lt_u
                local.set 18
                loop  ;; label = @7
                  local.get 17
                  i32.eqz
                  if  ;; label = @8
                    local.get 16
                    local.get 9
                    local.get 13
                    i32.mul
                    i32.add
                    local.set 8
                    i32.const 0
                    local.set 0
                    i32.const 255
                    local.set 7
                    block  ;; label = @9
                      local.get 18
                      i32.eqz
                      if  ;; label = @10
                        v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
                        local.set 31
                        loop  ;; label = @11
                          local.get 31
                          local.get 0
                          local.get 8
                          i32.add
                          v128.load32_zero align=1
                          v128.and
                          local.set 31
                          local.get 0
                          i32.const 4
                          i32.add
                          local.tee 0
                          local.get 4
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 31
                        i16x8.extend_low_i8x16_u
                        i32x4.extend_low_i16x8_u
                        local.tee 31
                        local.get 31
                        local.get 31
                        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                        v128.and
                        local.tee 31
                        local.get 31
                        local.get 31
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        v128.and
                        i32x4.extract_lane 0
                        local.set 7
                        local.get 4
                        local.tee 0
                        local.get 6
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 7
                        local.get 0
                        local.get 8
                        i32.add
                        i32.load8_u
                        i32.and
                        local.set 7
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 7
                    i32.const 255
                    i32.ne
                    br_if 3 (;@5;)
                  end
                  i32.const 1
                  local.set 0
                  local.get 11
                  local.get 9
                  i32.const 1
                  i32.add
                  local.tee 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              local.get 11
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 6
              i32.const 2147483644
              i32.and
              local.set 4
              local.get 12
              i32.load offset=4
              local.set 13
              local.get 12
              i32.load
              local.set 16
              local.get 6
              i32.const 0
              i32.le_s
              local.set 17
              local.get 6
              i32.const 4
              i32.lt_u
              local.set 18
              loop  ;; label = @6
                local.get 17
                i32.eqz
                if  ;; label = @7
                  local.get 16
                  local.get 9
                  local.get 13
                  i32.mul
                  i32.add
                  local.set 8
                  i32.const 0
                  local.set 0
                  i32.const 65535
                  local.set 7
                  block  ;; label = @8
                    local.get 18
                    i32.eqz
                    if  ;; label = @9
                      v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
                      local.set 31
                      loop  ;; label = @10
                        local.get 31
                        local.get 8
                        local.get 0
                        i32.const 1
                        i32.shl
                        i32.add
                        v128.load64_zero align=2
                        v128.and
                        local.set 31
                        local.get 0
                        i32.const 4
                        i32.add
                        local.tee 0
                        local.get 4
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 31
                      i32x4.extend_low_i16x8_u
                      local.tee 31
                      local.get 31
                      local.get 31
                      i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                      v128.and
                      local.tee 31
                      local.get 31
                      local.get 31
                      i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                      v128.and
                      i32x4.extract_lane 0
                      local.set 7
                      local.get 4
                      local.tee 0
                      local.get 6
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 7
                      local.get 8
                      local.get 0
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      i32.and
                      local.set 7
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 6
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 7
                  i32.const 65535
                  i32.ne
                  br_if 2 (;@5;)
                end
                i32.const 1
                local.set 0
                local.get 11
                local.get 9
                i32.const 1
                i32.add
                local.tee 9
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            i32.const 0
            local.set 0
            br 1 (;@3;)
          end
          local.get 11
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 12
          i32.load offset=4
          local.set 9
          local.get 12
          i32.load
          local.set 8
          loop  ;; label = @4
            local.get 8
            local.get 4
            local.get 9
            i32.mul
            i32.add
            local.set 13
            i32.const 0
            local.set 0
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 13
              local.get 7
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.const 15360
              i32.lt_u
              br_if 2 (;@3;)
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 1
            local.set 0
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 100
          i32.gt_s
          br_if 0 (;@3;)
          local.get 15
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 0
          i32.store offset=108
          local.get 5
          i64.const 0
          i64.store offset=100 align=4
          local.get 5
          i32.const 908872
          i32.store offset=96
          local.get 5
          i32.const 96
          i32.add
          local.tee 0
          local.get 12
          local.get 1
          local.get 15
          call_indirect (type 5)
          i32.eqz
          if  ;; label = @4
            local.get 0
            call $fn_341
            drop
            br 1 (;@3;)
          end
          local.get 5
          i32.const 4224
          i32.add
          local.get 5
          i32.const 96
          i32.add
          call $fn_492
          local.get 5
          local.get 5
          i32.load offset=4224
          local.tee 0
          i32.store offset=12
          local.get 5
          i32.const 0
          i32.store offset=4224
          local.get 5
          i32.const 12
          i32.add
          local.get 12
          i32.load offset=8
          local.get 2
          local.get 14
          local.get 19
          local.get 3
          call $fn_4180
          local.set 15
          block  ;; label = @4
            local.get 0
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
          block  ;; label = @4
            local.get 5
            i32.load offset=4224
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
          local.get 5
          i32.const 96
          i32.add
          call $fn_341
          drop
          local.get 15
          br_if 1 (;@2;)
        end
        local.get 2
        i32.load offset=3052
        local.set 18
        local.get 5
        i32.const 0
        i32.store offset=92
        local.get 5
        i64.const 0
        i64.store offset=84 align=4
        local.get 5
        i32.const 908872
        i32.store offset=80
        local.get 5
        i32.const 0
        i32.store offset=76
        local.get 5
        i32.const 1833936
        i32.store offset=72
        local.get 5
        i32.const 0
        i32.store8 offset=68
        local.get 5
        i32.const 0
        i32.store8 offset=60
        local.get 5
        i32.const 80
        i32.add
        local.get 5
        i32.const 72
        i32.add
        local.get 3
        i32.const 0
        i32.ge_s
        select
        local.tee 22
        local.set 14
        local.get 18
        if  ;; label = @3
          local.get 5
          i32.const 60
          i32.add
          local.get 22
          local.get 18
          call $fn_2931
          local.set 14
          local.get 5
          i32.const 1
          i32.store8 offset=68
        end
        local.get 5
        i32.const 6
        i32.store8 offset=56
        local.get 5
        i32.const 25433
        i32.store offset=52
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  i32.load offset=16
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 1 (;@6;)
                end
                local.get 10
                i32.load offset=28
                local.set 0
                local.get 10
                i32.load offset=24
                local.set 1
                local.get 5
                i32.const 96
                i32.add
                i32.const 0
                i32.const 4096
                memory.fill
                block  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.mul
                  local.tee 4
                  i32.const 4096
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const 12
                  i32.shr_u
                  local.tee 0
                  i32.const 3
                  i32.and
                  local.set 9
                  local.get 0
                  i32.const 1
                  i32.sub
                  i32.const 3
                  i32.ge_u
                  if  ;; label = @8
                    local.get 0
                    i32.const 1048572
                    i32.and
                    local.set 11
                    i32.const 0
                    local.set 0
                    loop  ;; label = @9
                      local.get 14
                      local.get 5
                      i32.const 96
                      i32.add
                      local.tee 1
                      i32.const 4096
                      local.get 14
                      i32.load
                      i32.load offset=8
                      call_indirect (type 5)
                      drop
                      local.get 14
                      local.get 1
                      i32.const 4096
                      local.get 14
                      i32.load
                      i32.load offset=8
                      call_indirect (type 5)
                      drop
                      local.get 14
                      local.get 1
                      i32.const 4096
                      local.get 14
                      i32.load
                      i32.load offset=8
                      call_indirect (type 5)
                      drop
                      local.get 14
                      local.get 1
                      i32.const 4096
                      local.get 14
                      i32.load
                      i32.load offset=8
                      call_indirect (type 5)
                      drop
                      local.get 0
                      i32.const 4
                      i32.add
                      local.tee 0
                      local.get 11
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 9
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 0
                  loop  ;; label = @8
                    local.get 14
                    local.get 5
                    i32.const 96
                    i32.add
                    i32.const 4096
                    local.get 14
                    i32.load
                    i32.load offset=8
                    call_indirect (type 5)
                    drop
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 14
                local.get 5
                i32.const 96
                i32.add
                local.get 4
                i32.const 4095
                i32.and
                local.get 14
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                br 2 (;@4;)
              end
              local.get 5
              i32.const 96
              i32.add
              local.tee 0
              i32.const 6
              i32.store8 offset=4
              local.get 0
              i32.const 79595
              i32.store
              local.get 5
              i32.const 52
              i32.add
              local.get 0
              call $fn_1895
              local.get 0
              call $fn_1174
              block  ;; label = @6
                local.get 10
                i32.load offset=28
                local.tee 1
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 10
                i32.load offset=24
                local.tee 17
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 0
                loop  ;; label = @7
                  local.get 17
                  i32.const 0
                  i32.le_s
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.add
                  else
                    local.get 0
                    i32.const 1
                    i32.add
                    local.set 23
                    i32.const 1
                    local.get 0
                    local.get 0
                    i32.const 1
                    i32.le_s
                    select
                    i32.const 1
                    i32.sub
                    local.set 11
                    local.get 10
                    i32.load offset=4
                    local.get 10
                    i32.load offset=8
                    local.get 0
                    i32.mul
                    i32.add
                    local.set 7
                    i32.const 0
                    local.set 13
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.load
                        local.tee 0
                        i32.const 16777215
                        i32.gt_u
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 0
                        local.get 11
                        local.get 10
                        i32.load offset=28
                        i32.const 1
                        i32.sub
                        local.tee 1
                        local.get 23
                        local.get 1
                        local.get 23
                        i32.lt_s
                        select
                        local.tee 28
                        i32.gt_s
                        br_if 0 (;@10;)
                        i32.const 1
                        local.get 13
                        local.get 13
                        i32.const 1
                        i32.le_s
                        select
                        local.tee 1
                        i32.const 1
                        i32.sub
                        local.tee 9
                        local.get 17
                        i32.const 1
                        i32.sub
                        local.tee 4
                        local.get 13
                        i32.const 1
                        i32.add
                        local.tee 19
                        local.get 4
                        local.get 19
                        i32.lt_s
                        select
                        local.tee 24
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 10
                        i32.load offset=8
                        local.set 29
                        local.get 10
                        i32.load offset=4
                        local.set 30
                        local.get 9
                        local.get 24
                        local.get 1
                        i32.sub
                        i32.const 2
                        i32.add
                        local.tee 25
                        i32.const -4
                        i32.and
                        local.tee 26
                        i32.add
                        local.set 19
                        i32.const 0
                        local.set 1
                        i32.const 0
                        local.set 8
                        local.get 11
                        local.set 4
                        i32.const 0
                        local.set 16
                        i32.const 0
                        local.set 15
                        loop  ;; label = @11
                          local.get 30
                          local.get 4
                          local.get 29
                          i32.mul
                          i32.add
                          local.set 27
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 25
                              i32.const 4
                              i32.lt_u
                              if  ;; label = @14
                                local.get 9
                                local.set 0
                                br 1 (;@13;)
                              end
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              local.get 15
                              i32x4.replace_lane 0
                              local.set 31
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              local.get 16
                              i32x4.replace_lane 0
                              local.set 32
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              local.get 8
                              i32x4.replace_lane 0
                              local.set 33
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              local.get 1
                              i32x4.replace_lane 0
                              local.set 34
                              local.get 27
                              local.get 9
                              i32.const 2
                              i32.shl
                              i32.add
                              local.set 1
                              i32.const 0
                              local.set 0
                              loop  ;; label = @14
                                local.get 31
                                local.get 1
                                local.get 0
                                i32.const 2
                                i32.shl
                                i32.add
                                v128.load align=4
                                local.tee 35
                                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                i32x4.ne
                                i32x4.sub
                                local.set 31
                                local.get 35
                                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                v128.and
                                local.get 32
                                i32x4.add
                                local.set 32
                                local.get 35
                                i32.const 8
                                i32x4.shr_u
                                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                v128.and
                                local.get 33
                                i32x4.add
                                local.set 33
                                local.get 35
                                i32.const 16
                                i32x4.shr_u
                                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                                v128.and
                                local.get 34
                                i32x4.add
                                local.set 34
                                local.get 0
                                i32.const 4
                                i32.add
                                local.tee 0
                                local.get 26
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 31
                              local.get 31
                              local.get 35
                              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                              i32x4.add
                              local.tee 31
                              local.get 31
                              local.get 31
                              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                              i32x4.add
                              i32x4.extract_lane 0
                              local.set 15
                              local.get 32
                              local.get 32
                              local.get 31
                              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                              i32x4.add
                              local.tee 31
                              local.get 31
                              local.get 31
                              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                              i32x4.add
                              i32x4.extract_lane 0
                              local.set 16
                              local.get 33
                              local.get 33
                              local.get 31
                              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                              i32x4.add
                              local.tee 31
                              local.get 31
                              local.get 31
                              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                              i32x4.add
                              i32x4.extract_lane 0
                              local.set 8
                              local.get 34
                              local.get 34
                              local.get 31
                              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                              i32x4.add
                              local.tee 31
                              local.get 31
                              local.get 31
                              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                              i32x4.add
                              i32x4.extract_lane 0
                              local.set 1
                              local.get 19
                              local.set 0
                              local.get 25
                              local.get 26
                              i32.eq
                              br_if 1 (;@12;)
                            end
                            loop  ;; label = @13
                              local.get 27
                              local.get 0
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              local.tee 20
                              if  ;; label = @14
                                local.get 15
                                i32.const 1
                                i32.add
                                local.set 15
                                local.get 20
                                i32.const 255
                                i32.and
                                local.get 16
                                i32.add
                                local.set 16
                                local.get 20
                                i32.const 8
                                i32.shr_u
                                i32.const 255
                                i32.and
                                local.get 8
                                i32.add
                                local.set 8
                                local.get 20
                                i32.const 16
                                i32.shr_u
                                i32.const 255
                                i32.and
                                local.get 1
                                i32.add
                                local.set 1
                              end
                              local.get 0
                              local.get 24
                              i32.eq
                              local.get 0
                              i32.const 1
                              i32.add
                              local.set 0
                              i32.eqz
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 4
                          local.get 28
                          i32.lt_s
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          br_if 0 (;@11;)
                        end
                        local.get 15
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 16
                        local.get 15
                        i32.div_u
                        i32.const 255
                        i32.and
                        local.get 8
                        local.get 15
                        i32.div_u
                        i32.const 8
                        i32.shl
                        i32.const 65280
                        i32.and
                        local.get 1
                        local.get 15
                        i32.div_u
                        i32.const 16
                        i32.shl
                        i32.or
                        i32.or
                        local.set 0
                      end
                      local.get 5
                      i32.const 96
                      i32.add
                      local.tee 4
                      local.get 21
                      i32.add
                      local.tee 1
                      local.get 0
                      i32.store8 offset=2
                      local.get 1
                      local.get 0
                      i32.const 8
                      i32.shr_u
                      i32.store8 offset=1
                      local.get 1
                      local.get 0
                      i32.const 16
                      i32.shr_u
                      i32.store8
                      local.get 7
                      i32.const 4
                      i32.add
                      local.set 7
                      local.get 21
                      i32.const 3
                      i32.add
                      local.tee 21
                      i32.const 3072
                      i32.eq
                      if  ;; label = @10
                        local.get 14
                        local.get 4
                        i32.const 3072
                        local.get 14
                        i32.load
                        i32.load offset=8
                        call_indirect (type 5)
                        drop
                        i32.const 0
                        local.set 21
                        local.get 10
                        i32.load offset=24
                        local.set 17
                      end
                      local.get 13
                      i32.const 1
                      i32.add
                      local.tee 13
                      local.get 17
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                    local.get 10
                    i32.load offset=28
                    local.set 1
                    local.get 23
                  end
                  local.tee 0
                  local.get 1
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 14
              local.get 5
              i32.const 96
              i32.add
              local.get 21
              local.get 14
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              i32.const 3
              br 2 (;@3;)
            end
            local.get 14
            local.get 10
            i32.load offset=4
            local.get 10
            i32.load offset=28
            local.get 10
            i32.load offset=24
            i32.mul
            local.get 14
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
          end
          i32.const 1
        end
        local.set 1
        local.get 5
        i32.load8_u offset=68
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const 60
          i32.add
          call $fn_2930
        end
        block  ;; label = @3
          local.get 12
          i32.load offset=8
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 96
          i32.add
          local.tee 0
          call $fn_2481
          local.get 0
          call $fn_2495
          local.tee 4
          i32.const 0
          i32.gt_s
          local.get 1
          local.get 4
          i32.ne
          i32.and
          br_if 0 (;@3;)
          local.get 5
          i32.const 4212
          i32.add
          local.get 0
          i32.const 126303
          call $via_image_encode_to_bytes_2358
          local.get 5
          i32.load offset=4212
          local.set 0
          local.get 5
          i32.const 0
          i32.store offset=4212
          local.get 5
          local.get 0
          i32.store offset=4204
          local.get 5
          i32.const 4224
          i32.add
          local.tee 4
          local.get 2
          local.get 5
          i32.const 4204
          i32.add
          local.get 1
          call $fn_2284
          local.get 5
          i32.const 52
          i32.add
          local.get 4
          call $fn_1895
          local.get 4
          call $fn_1174
          block  ;; label = @4
            local.get 0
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
          local.get 5
          i32.load offset=4212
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
        i32.const 1
        i32.const 2
        local.get 18
        select
        local.set 0
        local.get 22
        local.get 22
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        local.set 15
        block  ;; label = @3
          local.get 6
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.lt_s
            if (result i32)  ;; label = @5
              i32.const -1
            else
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=2940
            end
            local.set 4
            local.get 2
            local.get 3
            local.get 5
            i32.const 80
            i32.add
            local.get 10
            i64.load offset=24 align=4
            local.tee 36
            i32.wrap_i64
            local.get 36
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.get 5
            i32.const 52
            i32.add
            local.get 4
            local.get 15
            local.get 0
            call $fn_4179
            local.get 2
            i32.load offset=3052
            local.set 3
            local.get 5
            i32.const 0
            i32.store offset=4236
            local.get 5
            i64.const 0
            i64.store offset=4228 align=4
            local.get 5
            i32.const 908872
            i32.store offset=4224
            local.get 5
            i32.const 0
            i32.store8 offset=4220
            local.get 5
            i32.const 0
            i32.store8 offset=4212
            block  ;; label = @5
              local.get 3
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 4224
                i32.add
                local.set 8
                br 1 (;@5;)
              end
              local.get 5
              i32.const 4212
              i32.add
              local.get 5
              i32.const 4224
              i32.add
              local.get 3
              call $fn_2931
              local.set 8
              local.get 5
              i32.const 1
              i32.store8 offset=4220
            end
            local.get 10
            i32.load offset=4
            local.set 1
            block  ;; label = @5
              local.get 10
              i32.load offset=16
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 8
                local.get 1
                local.get 10
                i32.load offset=28
                local.get 10
                i32.load offset=24
                i32.mul
                local.get 8
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                br 1 (;@5;)
              end
              i32.const 0
              local.set 0
              local.get 10
              i32.load offset=24
              local.get 10
              i32.load offset=28
              i32.mul
              local.tee 6
              if  ;; label = @6
                local.get 1
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                local.set 6
                loop  ;; label = @7
                  local.get 5
                  i32.const 96
                  i32.add
                  local.tee 9
                  local.get 0
                  i32.add
                  local.get 1
                  i32.load8_u offset=3
                  i32.store8
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  i32.const 4092
                  i32.eq
                  if  ;; label = @8
                    local.get 8
                    local.get 9
                    i32.const 4092
                    local.get 8
                    i32.load
                    i32.load offset=8
                    call_indirect (type 5)
                    drop
                    i32.const 0
                    local.set 0
                  end
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 1
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 8
              local.get 5
              i32.const 96
              i32.add
              local.get 0
              local.get 8
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
            end
            local.get 5
            i32.load8_u offset=4220
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.const 4212
              i32.add
              call $fn_2930
            end
            local.get 5
            i32.const 4224
            i32.add
            local.tee 1
            i32.load offset=8
            local.tee 0
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=4
              local.get 1
              i32.load offset=12
              local.get 0
              i32.sub
              i32.add
              i32.const 12
              i32.sub
            else
              i32.const 0
            end
            local.set 6
            local.get 10
            i64.load offset=24 align=4
            local.set 36
            local.get 5
            i32.const 4204
            i32.add
            local.tee 1
            i32.const 6
            i32.store8 offset=4
            local.get 1
            i32.const 25433
            i32.store
            local.get 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 5
              i32.const 96
              i32.add
              i32.const 31364
              call $fn_327
              local.tee 0
              i32.const 59565
              i32.const 62411
              call $fn_455
              local.get 0
              i32.const 54804
              local.get 36
              i32.wrap_i64
              call $fn_340
              local.get 0
              i32.const 30755
              local.get 36
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              call $fn_340
              local.get 0
              local.get 1
              call $fn_2925
              local.get 0
              i32.const 29765
              i32.const 8
              call $fn_340
              local.get 3
              if  ;; label = @6
                local.get 0
                i32.const 40801
                i32.const 62572
                call $fn_455
              end
              local.get 0
              i32.const 54650
              local.get 6
              call $fn_340
              local.get 2
              i32.const 3132
              i32.add
              local.set 3
              local.get 2
              i32.const 1
              i32.atomic.rmw.sub offset=3132
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 3
                call $fn_253
              end
              local.get 0
              local.get 2
              local.get 4
              call $fn_2232
              local.tee 1
              call $fn_1643
              local.get 1
              i32.const 117439
              i32.const 8
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 5
              i32.const 4224
              i32.add
              local.get 1
              call $fn_5306
              local.get 1
              i32.const 50374
              i32.const 10
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 2
              i32.load offset=8
              local.tee 1
              i32.const 117505
              i32.const 8
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=3132
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 3
                i32.const 1
                call $fn_255
              end
              local.get 0
              call $fn_418
              drop
            end
            local.get 5
            i32.const 4204
            i32.add
            call $fn_1174
            local.get 5
            i32.load8_u offset=4220
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.const 4212
              i32.add
              call $fn_1896
              drop
            end
            local.get 6
            local.get 15
            i32.add
            local.set 15
            local.get 5
            i32.const 4224
            i32.add
            call $fn_341
            drop
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          local.get 5
          i32.const 80
          i32.add
          local.get 10
          i64.load offset=24 align=4
          local.tee 36
          i32.wrap_i64
          local.get 36
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.get 5
          i32.const 52
          i32.add
          i32.const -1
          local.get 15
          local.get 0
          call $fn_4179
        end
        local.get 5
        i32.const 52
        i32.add
        call $fn_1174
        local.get 5
        i32.load8_u offset=68
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const 60
          i32.add
          call $fn_1896
          drop
        end
        local.get 5
        i32.const 80
        i32.add
        call $fn_341
        drop
      end
      local.get 10
      call $fn_246
    end
    local.get 5
    i32.const 4240
    i32.add
    global.set 0
    local.get 15)
  ;; Function 2286
  ;; Public source: SkPDFMakeFormXObject(SkPDFDocument*, std::__2::unique_ptr<SkStreamAsset, std::__2::default_delete<SkStreamAsset>>, SkPDFParentTreeKey, std::__2::unique_ptr<SkPDFArray, std::__2::default_delete<SkPDFArray>>, std::__2::unique_ptr<SkPDFDict, std::__2::default_delete<SkPDFDict>>, SkMatrix const&, char const*) | src/pdf/SkPDFFormXObject.cpp | match: close
  (func $fn_2286 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    i32.const 16
    call $allocate_or_abort_207
    i32.const 0
    call $fn_327
    local.tee 8
    i32.const 60224
    i32.const 31364
    call $fn_455
    local.get 8
    i32.const 59565
    i32.const 50030
    call $fn_455
    local.get 5
    i32.load offset=36
    local.tee 9
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 5
      local.get 5
      call $fn_252
      local.tee 9
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 9
      i32.const 15
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 5
      call $fn_2294
      i32.store offset=12
      local.get 8
      i32.const 25838
      local.get 7
      i32.const 12
      i32.add
      call $fn_326
      local.get 7
      i32.load offset=12
      local.set 5
      local.get 7
      i32.const 0
      i32.store offset=12
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 7
    local.get 4
    i32.store offset=12
    local.get 8
    i32.const 36712
    local.get 7
    i32.const 12
    i32.add
    call $fn_326
    local.get 7
    i32.load offset=12
    local.set 4
    local.get 7
    i32.const 0
    i32.store offset=12
    local.get 4
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 7
    local.get 3
    i32.store offset=12
    local.get 8
    i32.const 25685
    local.get 7
    i32.const 12
    i32.add
    call $fn_326
    local.get 7
    i32.load offset=12
    local.set 3
    local.get 7
    i32.const 0
    i32.store offset=12
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 8
      i32.const 32654
      local.get 2
      call $fn_340
    end
    i32.const 16
    call $allocate_or_abort_207
    i32.const 42816
    call $fn_327
    local.tee 3
    i32.const 72629
    i32.const 25311
    call $fn_455
    local.get 6
    if  ;; label = @1
      local.get 3
      i32.const 72608
      local.get 6
      call $fn_455
    end
    local.get 3
    i32.const 76743
    call $fn_2290
    local.get 7
    local.get 3
    i32.store offset=12
    local.get 8
    i32.const 42816
    local.get 7
    i32.const 12
    i32.add
    call $fn_326
    local.get 7
    i32.load offset=12
    local.set 3
    local.get 7
    i32.const 0
    i32.store offset=12
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 8
    local.get 1
    local.get 0
    i32.const 1
    call $fn_806
    local.set 1
    local.get 2
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 3084
      i32.add
      local.get 2
      local.get 1
      call $fn_4199
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 2287
  ;; Public source: SkClipStack::Element::initAsPath(int, SkPath const&, SkMatrix const&, SkClipOp, bool) | src/core/SkClipStack.cpp | match: likely
  (func $fn_2287 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 416
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 8
    i32.add
    local.tee 6
    i64.const 274877906944
    i64.store offset=260 align=4
    local.get 6
    i64.const 274877906944
    i64.store offset=304 align=4
    local.get 6
    i32.const 0
    i32.store8 offset=406
    local.get 6
    i32.const 0
    i32.store16 offset=404
    local.get 6
    i64.const 137438953472
    i64.store offset=380 align=4
    local.get 6
    local.get 6
    i32.const 268
    i32.add
    i32.store offset=300
    local.get 6
    local.get 6
    i32.const 312
    i32.add
    i32.store offset=376
    local.get 6
    local.get 6
    i32.store offset=256
    local.get 6
    local.get 2
    call $fn_3499
    local.tee 2
    local.get 3
    call $fn_1542
    drop
    local.get 2
    i32.const 1
    i32.store8 offset=389
    local.get 7
    local.get 2
    i32.const 0
    call $fn_391
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 7
        call $fn_533
        br 1 (;@1;)
      end
      local.get 7
      i32.load
      local.set 3
      local.get 7
      i32.const 0
      i32.store
      local.get 0
      local.get 3
      i32.store
      local.get 0
      local.get 7
      i32.load16_u offset=4
      i32.store16 offset=4
      local.get 0
      i32.const 1
      i32.store8 offset=8
    end
    local.get 7
    call $fn_217
    drop
    local.get 0
    i32.const 0
    i32.store offset=108
    local.get 0
    i32.const 1
    i32.store offset=84
    local.get 0
    i32.const 0
    i32.store8 offset=81
    local.get 0
    local.get 5
    i32.store8 offset=80
    local.get 0
    local.get 4
    i32.store offset=72
    local.get 0
    local.get 1
    i32.store offset=68
    local.get 0
    i32.const 3
    i32.store offset=76
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=88 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=104
    local.get 2
    call $fn_345
    drop
    local.get 7
    i32.const 416
    i32.add
    global.set 0)
  ;; Function 2288
  ;; Public source: std::__2::vector<header_outline::(anonymous namespace)::Entry, std::__2::allocator<header_outline::(anonymous namespace)::Entry>>::__base_destruct_at_end[abi:nn190106](header_outline::(anonymous namespace)::Entry*) | src/pdf/SkPDFTag.cpp | match: exact
  (func $fn_2288 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    local.get 1
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.const 16
        i32.sub
        local.tee 3
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 3
          local.get 4
          call $fn_2288
          local.get 2
          i32.const 8
          i32.sub
          i32.load
          drop
          local.get 3
          i32.load
          call $free
        end
        local.get 1
        local.get 2
        i32.const 44
        i32.sub
        call $fn_209
        local.tee 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 1
    i32.store offset=4)
  ;; Function 2289
  ;; Public source: SkPDFStructTree::Mark::accumulate(SkPoint) | src/pdf/SkPDFTag.cpp | match: exact
  (func $fn_2289 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 f32)
    local.get 1
    f32.load
    local.tee 3
    local.get 3
    f32.sub
    local.get 1
    f32.load offset=4
    local.tee 4
    f32.mul
    local.tee 2
    local.get 2
    f32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=12
        local.get 0
        i32.load offset=4
        i32.const 20
        i32.mul
        i32.add
        local.tee 0
        f32.load
        local.tee 2
        local.get 2
        f32.sub
        local.get 0
        f32.load offset=4
        local.tee 5
        f32.mul
        local.tee 6
        local.get 6
        f32.ne
        if  ;; label = @3
          local.get 0
          local.get 3
          f32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        local.get 3
        local.get 2
        local.get 3
        f32.lt
        select
        f32.store
        local.get 5
        local.get 4
        local.get 4
        local.get 5
        f32.lt
        select
        local.set 4
      end
      local.get 0
      local.get 4
      f32.store offset=4
    end)
  ;; Function 2290
  ;; Public source: SkPDFDict::insertBool(char const*, bool) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_2290 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 6
    i32.store8 offset=12
    local.get 2
    local.get 1
    i32.store offset=8
    local.get 2
    i32.const 4
    i32.store8 offset=4
    local.get 2
    i32.const 1
    i32.store8
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 2
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      local.set 0
      local.get 2
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=12
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 2
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.set 0
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2291
  ;; Public source: std::__2::vector<std::__2::pair<SkPDFUnion, SkPDFUnion>, std::__2::allocator<std::__2::pair<SkPDFUnion, SkPDFUnion>>>::__clear[abi:nn190106]() | src/pdf/SkPDFTypes.cpp | match: likely
  (func $fn_2291 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 4
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.tee 2
        i32.const 8
        i32.sub
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 4
              i32.sub
              i32.load8_u
              i32.const 9
              i32.sub
              br_table 0 (;@5;) 0 (;@5;) 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 3
            call $fn_209
            drop
            br 1 (;@3;)
          end
          local.get 3
          i32.load
          local.set 1
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.const 16
        i32.sub
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 12
              i32.sub
              i32.load8_u
              i32.const 9
              i32.sub
              br_table 0 (;@5;) 0 (;@5;) 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 1
            call $fn_209
            drop
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 4
    i32.store offset=4)
  ;; Function 2292
  ;; Public source: SkPDFArray::appendName(SkString) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_2292 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 4
    i32.add
    local.get 4
    i32.const 12
    i32.add
    local.get 4
    local.get 1
    call $fn_234
    local.tee 5
    call $fn_234
    local.tee 2
    call $fn_234
    local.tee 1
    i32.const 9
    i32.store8 offset=4
    local.get 2
    call $fn_209
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load8_u offset=4
        local.tee 3
        i32.store8 offset=4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 0 (;@9;) 2 (;@7;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 3 (;@6;) 3 (;@6;) 4 (;@5;) 4 (;@5;) 4 (;@5;) 5 (;@4;) 0 (;@9;) 6 (;@3;)
                    end
                    local.get 2
                    local.get 1
                    i32.load
                    i32.store
                    br 5 (;@3;)
                  end
                  local.get 2
                  local.get 1
                  i32.load8_u
                  i32.store8
                  br 4 (;@3;)
                end
                local.get 2
                local.get 1
                f32.load
                f32.store
                br 3 (;@3;)
              end
              local.get 2
              local.get 1
              i32.load
              i32.store
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            call $fn_234
            drop
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.set 3
          local.get 1
          i32.const 0
          i32.store
          local.get 2
          local.get 3
          i32.store
        end
        local.get 1
        i32.const 0
        i32.store8 offset=4
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      call $fn_1173
      local.set 2
      local.get 1
      i32.load8_u offset=4
      local.set 3
      local.get 0
      local.get 2
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 0
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    call $fn_209
    drop
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2293
  ;; Public source: SkPDFUtils::EmitPath(SkPath const&, SkPDFUtils::EmptyPath, SkPDFUtils::EmptyVerb, SkPDFUtils::EmptyArea, SkWStream*, float) | src/pdf/SkPDFUtils.cpp | match: exact
  (func $fn_2293 (type 105) (param i32 i32 i32 i32 i32 f32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=8
          local.get 6
          i32.const 16
          i32.add
          local.get 4
          call $fn_1292
          i32.const 1
          local.set 0
          br 1 (;@2;)
        end
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=304 align=8
        block  ;; label = @3
          local.get 0
          local.get 6
          i32.const 304
          i32.add
          local.get 6
          i32.const 303
          i32.add
          local.get 6
          i32.const 302
          i32.add
          call $fn_1049
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load8_u offset=303
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load8_u offset=302
          if  ;; label = @4
            local.get 0
            i32.load8_u offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 6
          i32.const 304
          i32.add
          local.get 4
          call $fn_1292
          i32.const 1
          local.set 0
          br 1 (;@2;)
        end
        local.get 6
        i64.const 0
        i64.store offset=269 align=1
        local.get 6
        i32.const 0
        i32.store8 offset=292
        local.get 6
        local.get 3
        i32.store8 offset=256
        local.get 6
        local.get 4
        i32.store offset=252
        local.get 6
        i64.const 0
        i64.store offset=264 align=4
        local.get 6
        i32.const 908872
        i32.store offset=260
        local.get 6
        i32.const 1
        i32.store16 offset=296
        local.get 6
        i32.const 164
        i32.add
        local.get 6
        i32.const 184
        i32.add
        local.get 0
        i32.const 0
        call $fn_651
        local.tee 11
        call $fn_392
        local.get 6
        i32.const 260
        i32.add
        local.set 4
        local.get 6
        i32.load8_u offset=180
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.const 20
          i32.add
          local.set 10
          loop  ;; label = @4
            local.get 6
            i64.load offset=168 align=4
            local.set 12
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
                                    local.get 6
                                    i32.load8_u offset=164
                                    br_table 0 (;@16;) 1 (;@15;) 2 (;@14;) 3 (;@13;) 4 (;@12;) 5 (;@11;) 11 (;@5;)
                                  end
                                  block  ;; label = @16
                                    local.get 6
                                    i32.load8_u offset=256
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 6
                                      i32.load8_u offset=296
                                      i32.const 1
                                      i32.and
                                      br_if 1 (;@16;)
                                    end
                                    local.get 4
                                    local.get 6
                                    i32.load offset=252
                                    call $via_image_encode_to_bytes_2531
                                    drop
                                    local.get 6
                                    local.get 6
                                    i32.load8_u offset=297
                                    local.get 4
                                    i32.load offset=8
                                    local.tee 0
                                    if (result i32)  ;; label = @17
                                      local.get 0
                                      i32.load offset=4
                                      local.get 4
                                      i32.load offset=12
                                      local.get 0
                                      i32.sub
                                      i32.add
                                      i32.const 12
                                      i32.sub
                                    else
                                      i32.const 0
                                    end
                                    i32.const 0
                                    i32.ne
                                    i32.or
                                    i32.store8 offset=297
                                  end
                                  local.get 4
                                  call $fn_2537
                                  local.get 6
                                  i32.load8_u offset=292
                                  i32.const 1
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 0
                                    i32.store8 offset=292
                                  end
                                  local.get 6
                                  i32.const 1
                                  i32.store8 offset=296
                                  local.get 12
                                  i64.const 4294967295
                                  i64.le_u
                                  br_if 14 (;@1;)
                                  local.get 12
                                  i32.wrap_i64
                                  local.tee 1
                                  f32.load offset=4
                                  local.set 14
                                  local.get 4
                                  local.get 6
                                  i32.const 16
                                  i32.add
                                  local.tee 0
                                  local.get 1
                                  f32.load
                                  local.get 0
                                  call $fn_323
                                  local.get 6
                                  i32.load offset=260
                                  i32.load offset=8
                                  call_indirect (type 5)
                                  drop
                                  local.get 4
                                  i32.const 115968
                                  i32.const 1
                                  local.get 6
                                  i32.load offset=260
                                  i32.load offset=8
                                  call_indirect (type 5)
                                  drop
                                  local.get 4
                                  local.get 0
                                  local.get 14
                                  local.get 0
                                  call $fn_323
                                  local.get 6
                                  i32.load offset=260
                                  i32.load offset=8
                                  call_indirect (type 5)
                                  drop
                                  local.get 4
                                  i32.const 117453
                                  i32.const 3
                                  local.get 6
                                  i32.load offset=260
                                  i32.load offset=8
                                  call_indirect (type 5)
                                  drop
                                  br 10 (;@5;)
                                end
                                local.get 12
                                i64.const 32
                                i64.shr_u
                                i32.wrap_i64
                                local.set 3
                                local.get 12
                                i32.wrap_i64
                                local.set 1
                                block  ;; label = @15
                                  local.get 2
                                  br_if 0 (;@15;)
                                  local.get 12
                                  i64.const 8589934592
                                  i64.lt_u
                                  br_if 10 (;@5;)
                                  local.get 1
                                  f32.load offset=4
                                  local.set 14
                                  local.get 1
                                  f32.load
                                  local.set 15
                                  i32.const 1
                                  local.set 0
                                  loop  ;; label = @16
                                    local.get 15
                                    local.get 1
                                    local.get 0
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 7
                                    f32.load
                                    f32.ne
                                    br_if 1 (;@15;)
                                    local.get 14
                                    local.get 7
                                    f32.load offset=4
                                    f32.ne
                                    br_if 1 (;@15;)
                                    local.get 3
                                    local.get 0
                                    i32.const 1
                                    i32.add
                                    local.tee 0
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  br 10 (;@5;)
                                end
                                local.get 6
                                i32.load8_u offset=256
                                br_if 8 (;@6;)
                                local.get 6
                                i32.load8_u offset=296
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 8 (;@6;)
                                local.get 6
                                i32.load8_u offset=292
                                i32.eqz
                                if  ;; label = @15
                                  local.get 12
                                  i64.const 4294967295
                                  i64.le_u
                                  br_if 14 (;@1;)
                                  local.get 1
                                  i32.const 8
                                  i32.add
                                  local.set 8
                                  local.get 1
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 0
                                  local.get 1
                                  i32.load offset=4
                                  local.tee 9
                                  f32.reinterpret_i32
                                  local.set 14
                                  local.get 1
                                  i32.load
                                  local.tee 7
                                  f32.reinterpret_i32
                                  local.set 15
                                  loop  ;; label = @16
                                    local.get 0
                                    local.get 8
                                    i32.eq
                                    br_if 6 (;@10;)
                                    local.get 0
                                    i32.const 4
                                    i32.sub
                                    f32.load
                                    local.set 16
                                    local.get 15
                                    local.get 0
                                    i32.const 8
                                    i32.sub
                                    local.tee 0
                                    f32.load
                                    local.tee 17
                                    f32.eq
                                    local.get 14
                                    local.get 16
                                    f32.eq
                                    i32.and
                                    br_if 0 (;@16;)
                                  end
                                  local.get 6
                                  i32.const 1
                                  i32.store8 offset=292
                                  local.get 6
                                  local.get 16
                                  local.get 14
                                  f32.sub
                                  f32.store offset=288
                                  local.get 6
                                  local.get 17
                                  local.get 15
                                  f32.sub
                                  f32.store offset=284
                                  local.get 6
                                  local.get 7
                                  i32.const 255
                                  i32.and
                                  i64.extend_i32_u
                                  local.get 7
                                  i32.const -256
                                  i32.and
                                  i64.extend_i32_u
                                  local.get 9
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  i64.or
                                  i64.store offset=276 align=4
                                end
                                local.get 12
                                i64.const 4294967295
                                i64.le_u
                                br_if 13 (;@1;)
                                local.get 1
                                local.get 3
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 7
                                local.get 6
                                f32.load offset=288
                                local.set 14
                                local.get 6
                                f32.load offset=284
                                local.set 15
                                local.get 6
                                f32.load offset=280
                                local.set 16
                                local.get 6
                                f32.load offset=276
                                local.set 17
                                local.get 1
                                local.set 0
                                loop  ;; label = @15
                                  local.get 0
                                  i32.const 8
                                  i32.add
                                  local.tee 3
                                  local.get 7
                                  i32.eq
                                  br_if 9 (;@6;)
                                  local.get 0
                                  f32.load offset=8
                                  local.set 18
                                  local.get 0
                                  f32.load offset=12
                                  local.set 19
                                  local.get 3
                                  local.set 0
                                  local.get 15
                                  local.get 19
                                  local.get 16
                                  f32.sub
                                  f32.mul
                                  local.get 14
                                  local.get 18
                                  local.get 17
                                  f32.sub
                                  f32.mul
                                  f32.sub
                                  f32.abs
                                  f32.const 0x1p-24 (;=5.96046e-08;)
                                  f32.le
                                  br_if 0 (;@15;)
                                end
                                local.get 6
                                i32.const 0
                                i32.store8 offset=296
                                br 8 (;@6;)
                              end
                              block  ;; label = @14
                                local.get 2
                                br_if 0 (;@14;)
                                local.get 12
                                i64.const 8589934592
                                i64.lt_u
                                br_if 9 (;@5;)
                                local.get 12
                                i64.const 32
                                i64.shr_u
                                i32.wrap_i64
                                local.set 3
                                local.get 12
                                i32.wrap_i64
                                local.tee 1
                                f32.load offset=4
                                local.set 14
                                local.get 1
                                f32.load
                                local.set 15
                                i32.const 1
                                local.set 0
                                loop  ;; label = @15
                                  local.get 15
                                  local.get 1
                                  local.get 0
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.tee 7
                                  f32.load
                                  f32.ne
                                  br_if 1 (;@14;)
                                  local.get 14
                                  local.get 7
                                  f32.load offset=4
                                  f32.ne
                                  br_if 1 (;@14;)
                                  local.get 3
                                  local.get 0
                                  i32.const 1
                                  i32.add
                                  local.tee 0
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 9 (;@5;)
                              end
                              local.get 6
                              i32.const 252
                              i32.add
                              local.get 12
                              call $fn_4213
                              br 8 (;@5;)
                            end
                            block  ;; label = @13
                              local.get 2
                              br_if 0 (;@13;)
                              local.get 12
                              i64.const 8589934592
                              i64.lt_u
                              br_if 8 (;@5;)
                              local.get 12
                              i64.const 32
                              i64.shr_u
                              i32.wrap_i64
                              local.set 3
                              local.get 12
                              i32.wrap_i64
                              local.tee 1
                              f32.load offset=4
                              local.set 14
                              local.get 1
                              f32.load
                              local.set 15
                              i32.const 1
                              local.set 0
                              loop  ;; label = @14
                                local.get 15
                                local.get 1
                                local.get 0
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 7
                                f32.load
                                f32.ne
                                br_if 1 (;@13;)
                                local.get 14
                                local.get 7
                                f32.load offset=4
                                f32.ne
                                br_if 1 (;@13;)
                                local.get 3
                                local.get 0
                                i32.const 1
                                i32.add
                                local.tee 0
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 8 (;@5;)
                            end
                            i32.const 0
                            local.set 0
                            local.get 6
                            i32.const 0
                            i32.store offset=156
                            local.get 6
                            local.get 10
                            i32.store offset=16
                            local.get 6
                            local.get 12
                            i64.store offset=8
                            local.get 6
                            local.get 12
                            i64.store
                            local.get 6
                            i32.const 16
                            i32.add
                            local.get 6
                            local.get 6
                            f32.load offset=176
                            local.get 5
                            call $fn_931
                            local.set 1
                            local.get 6
                            i32.load offset=156
                            i32.const 0
                            i32.le_s
                            br_if 5 (;@7;)
                            loop  ;; label = @13
                              local.get 6
                              i32.const 252
                              i32.add
                              local.get 1
                              local.get 0
                              i32.const 4
                              i32.shl
                              i32.add
                              i64.extend_i32_u
                              i64.const 12884901888
                              i64.or
                              call $fn_4213
                              local.get 0
                              i32.const 1
                              i32.add
                              local.tee 0
                              local.get 6
                              i32.load offset=156
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                            br 5 (;@7;)
                          end
                          local.get 12
                          i64.const 32
                          i64.shr_u
                          local.tee 13
                          i32.wrap_i64
                          local.set 3
                          local.get 12
                          i32.wrap_i64
                          local.set 1
                          block  ;; label = @12
                            local.get 2
                            br_if 0 (;@12;)
                            local.get 12
                            i64.const 8589934592
                            i64.lt_u
                            br_if 7 (;@5;)
                            local.get 1
                            f32.load offset=4
                            local.set 14
                            local.get 1
                            f32.load
                            local.set 15
                            i32.const 1
                            local.set 0
                            loop  ;; label = @13
                              local.get 15
                              local.get 1
                              local.get 0
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 7
                              f32.load
                              f32.ne
                              br_if 1 (;@12;)
                              local.get 14
                              local.get 7
                              f32.load offset=4
                              f32.ne
                              br_if 1 (;@12;)
                              local.get 3
                              local.get 0
                              i32.const 1
                              i32.add
                              local.tee 0
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 7 (;@5;)
                          end
                          local.get 6
                          i32.load8_u offset=256
                          br_if 3 (;@8;)
                          local.get 6
                          i32.load8_u offset=296
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 6
                          i32.load8_u offset=292
                          i32.eqz
                          if  ;; label = @12
                            local.get 12
                            i64.const 4294967295
                            i64.le_u
                            br_if 11 (;@1;)
                            local.get 1
                            i32.const 8
                            i32.add
                            local.set 8
                            local.get 1
                            local.get 3
                            i32.const 3
                            i32.shl
                            i32.add
                            local.set 0
                            local.get 1
                            i32.load offset=4
                            local.tee 9
                            f32.reinterpret_i32
                            local.set 14
                            local.get 1
                            i32.load
                            local.tee 7
                            f32.reinterpret_i32
                            local.set 15
                            loop  ;; label = @13
                              local.get 0
                              local.get 8
                              i32.eq
                              br_if 4 (;@9;)
                              local.get 0
                              i32.const 4
                              i32.sub
                              f32.load
                              local.set 16
                              local.get 15
                              local.get 0
                              i32.const 8
                              i32.sub
                              local.tee 0
                              f32.load
                              local.tee 17
                              f32.eq
                              local.get 14
                              local.get 16
                              f32.eq
                              i32.and
                              br_if 0 (;@13;)
                            end
                            local.get 6
                            i32.const 1
                            i32.store8 offset=292
                            local.get 6
                            local.get 16
                            local.get 14
                            f32.sub
                            f32.store offset=288
                            local.get 6
                            local.get 17
                            local.get 15
                            f32.sub
                            f32.store offset=284
                            local.get 6
                            local.get 7
                            i32.const 255
                            i32.and
                            i64.extend_i32_u
                            local.get 7
                            i32.const -256
                            i32.and
                            i64.extend_i32_u
                            local.get 9
                            i64.extend_i32_u
                            i64.const 32
                            i64.shl
                            i64.or
                            i64.or
                            i64.store offset=276 align=4
                          end
                          local.get 12
                          i64.const 4294967295
                          i64.le_u
                          br_if 10 (;@1;)
                          local.get 1
                          local.get 3
                          i32.const 3
                          i32.shl
                          i32.add
                          local.set 7
                          local.get 6
                          f32.load offset=288
                          local.set 14
                          local.get 6
                          f32.load offset=284
                          local.set 15
                          local.get 6
                          f32.load offset=280
                          local.set 16
                          local.get 6
                          f32.load offset=276
                          local.set 17
                          local.get 1
                          local.set 0
                          loop  ;; label = @12
                            local.get 0
                            i32.const 8
                            i32.add
                            local.tee 3
                            local.get 7
                            i32.eq
                            br_if 4 (;@8;)
                            local.get 0
                            f32.load offset=8
                            local.set 18
                            local.get 0
                            f32.load offset=12
                            local.set 19
                            local.get 3
                            local.set 0
                            local.get 15
                            local.get 19
                            local.get 16
                            f32.sub
                            f32.mul
                            local.get 14
                            local.get 18
                            local.get 17
                            f32.sub
                            f32.mul
                            f32.sub
                            f32.abs
                            f32.const 0x1p-24 (;=5.96046e-08;)
                            f32.le
                            br_if 0 (;@12;)
                          end
                          local.get 6
                          i32.const 0
                          i32.store8 offset=296
                          br 3 (;@8;)
                        end
                        local.get 4
                        i32.const 117579
                        i32.const 2
                        local.get 6
                        i32.load offset=260
                        i32.load offset=8
                        call_indirect (type 5)
                        drop
                        block  ;; label = @11
                          local.get 6
                          i32.load8_u offset=256
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.load8_u offset=296
                            i32.const 1
                            i32.and
                            br_if 1 (;@11;)
                          end
                          local.get 4
                          local.get 6
                          i32.load offset=252
                          call $via_image_encode_to_bytes_2531
                          drop
                          local.get 6
                          local.get 6
                          i32.load8_u offset=297
                          local.get 4
                          i32.load offset=8
                          local.tee 0
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                            local.get 4
                            i32.load offset=12
                            local.get 0
                            i32.sub
                            i32.add
                            i32.const 12
                            i32.sub
                          else
                            i32.const 0
                          end
                          i32.const 0
                          i32.ne
                          i32.or
                          i32.store8 offset=297
                        end
                        local.get 4
                        call $fn_2537
                        local.get 6
                        i32.load8_u offset=292
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 6
                          i32.const 0
                          i32.store8 offset=292
                        end
                        local.get 6
                        i32.const 1
                        i32.store8 offset=296
                        br 5 (;@5;)
                      end
                      local.get 6
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=276 align=4
                      local.get 6
                      i32.const 0
                      i32.store8 offset=292
                      br 3 (;@6;)
                    end
                    local.get 6
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=276 align=4
                    local.get 6
                    i32.const 0
                    i32.store8 offset=292
                  end
                  local.get 12
                  i64.const 8589934591
                  i64.le_u
                  br_if 6 (;@1;)
                  local.get 13
                  i64.const 2
                  i64.eq
                  br_if 6 (;@1;)
                  local.get 12
                  i64.const 17179869183
                  i64.le_u
                  br_if 6 (;@1;)
                  local.get 1
                  f32.load offset=8
                  local.get 1
                  f32.load offset=12
                  local.get 1
                  f32.load offset=16
                  local.get 1
                  f32.load offset=20
                  local.get 1
                  f32.load offset=24
                  local.get 1
                  f32.load offset=28
                  local.get 4
                  call $fn_4212
                  br 2 (;@5;)
                end
                local.get 6
                i32.load offset=16
                local.tee 0
                local.get 10
                i32.eq
                br_if 1 (;@5;)
                local.get 0
                call $free_if_nonzero_208
                br 1 (;@5;)
              end
              local.get 12
              i64.const 8589934591
              i64.le_u
              br_if 4 (;@1;)
              local.get 1
              f32.load offset=12
              local.set 14
              local.get 4
              local.get 6
              i32.const 16
              i32.add
              local.tee 0
              local.get 1
              f32.load offset=8
              local.get 0
              call $fn_323
              local.get 6
              i32.load offset=260
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 4
              i32.const 115968
              i32.const 1
              local.get 6
              i32.load offset=260
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 4
              local.get 0
              local.get 14
              local.get 0
              call $fn_323
              local.get 6
              i32.load offset=260
              i32.load offset=8
              call_indirect (type 5)
              drop
              local.get 4
              i32.const 117501
              i32.const 3
              local.get 6
              i32.load offset=260
              i32.load offset=8
              call_indirect (type 5)
              drop
            end
            local.get 6
            i32.const 164
            i32.add
            local.get 11
            call $fn_392
            local.get 6
            i32.load8_u offset=180
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 6
          i32.load8_u offset=256
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.load8_u offset=296
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 6
          i32.load offset=252
          call $via_image_encode_to_bytes_2531
          drop
          local.get 6
          local.get 6
          i32.load8_u offset=297
          local.get 4
          i32.load offset=8
          local.tee 0
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=4
            local.get 4
            i32.load offset=12
            local.get 0
            i32.sub
            i32.add
            i32.const 12
            i32.sub
          else
            i32.const 0
          end
          i32.const 0
          i32.ne
          i32.or
          i32.store8 offset=297
        end
        local.get 4
        call $fn_2537
        local.get 6
        i32.load8_u offset=292
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.const 0
          i32.store8 offset=292
        end
        local.get 6
        i32.const 1
        i32.store8 offset=296
        local.get 6
        i32.load8_u offset=297
        local.set 0
        local.get 4
        call $fn_341
        drop
      end
      local.get 6
      i32.const 320
      i32.add
      global.set 0
      local.get 0
      i32.const 1
      i32.and
      return
    end
    unreachable)
  ;; Function 2294
  ;; Public source: SkPDFUtils::MatrixToArray(SkMatrix const&) | src/pdf/SkPDFUtils.cpp | match: close
  (func $fn_2294 (type 1) (param i32) (result i32)
    (local i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    local.get 1
    call $fn_5529
    i32.eqz
    if  ;; label = @1
      local.get 1
      i64.const 0
      i64.store offset=16 align=4
      local.get 1
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x3f800000
      v128.store align=4
    end
    local.get 1
    f32.load offset=20
    local.set 2
    local.get 1
    f32.load offset=16
    local.set 3
    local.get 1
    f32.load offset=12
    local.set 4
    local.get 1
    f32.load offset=8
    local.set 5
    local.get 1
    f32.load offset=4
    local.set 6
    local.get 1
    f32.load
    local.set 7
    i32.const 16
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x001bfa3c 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 6
    call $fn_348
    local.get 0
    local.get 7
    call $fn_319
    local.get 0
    local.get 6
    call $fn_319
    local.get 0
    local.get 5
    call $fn_319
    local.get 0
    local.get 4
    call $fn_319
    local.get 0
    local.get 3
    call $fn_319
    local.get 0
    local.get 2
    call $fn_319
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2295
  ;; Public source: add_subdict(std::__2::vector<SkPDFIndirectReference, std::__2::allocator<SkPDFIndirectReference>> const&, SkPDFResourceType, SkPDFDict*) | src/pdf/SkPDFResourceDict.cpp | match: exact
  (func $fn_2295 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.get 0
      i32.load offset=4
      i32.eq
      br_if 0 (;@1;)
      i32.const 16
      call $allocate_or_abort_207
      i32.const 0
      call $fn_327
      local.set 6
      local.get 0
      i32.load
      local.tee 4
      local.get 0
      i32.load offset=4
      local.tee 7
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 847112
        i32.add
        i32.load8_u
        local.set 8
        local.get 3
        i32.const 5
        i32.add
        local.set 9
        loop  ;; label = @3
          local.get 4
          i32.load
          local.set 0
          local.get 3
          local.get 8
          i32.store8 offset=4
          local.get 6
          local.get 3
          local.get 3
          i32.const 4
          i32.add
          local.tee 5
          local.get 9
          local.get 0
          call $fn_2676
          local.get 5
          i32.sub
          call $fn_592
          local.tee 5
          local.get 0
          call $fn_1642
          local.get 5
          call $fn_209
          drop
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 6
      i32.store offset=4
      local.get 2
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1833376
      i32.add
      i32.load
      local.get 3
      i32.const 4
      i32.add
      call $fn_326
      local.get 3
      i32.load offset=4
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.eqz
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
    global.set 0)
  ;; Function 2296
  ;; Public source: SkTSect::trim(SkTSpan*, SkTSect*) | src/pathops/SkPathOpsTSect.cpp | match: exact
  (func $fn_2296 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 1
      f64.load offset=120
      local.tee 12
      local.get 12
      f64.ne
      br_if 0 (;@1;)
      local.get 1
      f64.load offset=128
      local.tee 13
      local.get 13
      f64.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 3
      local.get 12
      local.get 13
      local.get 1
      i32.load
      local.get 3
      i32.load
      i32.load offset=84
      call_indirect (type 47)
      local.get 1
      i32.load
      local.tee 3
      local.get 1
      i32.const 88
      i32.add
      local.tee 11
      local.get 3
      i32.load
      i32.load offset=80
      call_indirect (type 2)
      i32.const 0
      local.set 3
      local.get 1
      i32.const 0
      i32.store8 offset=32
      local.get 1
      i64.const -4616189618054758400
      i64.store offset=24
      local.get 1
      i32.const 0
      i32.store8 offset=64
      local.get 1
      i64.const -4616189618054758400
      i64.store offset=56
      local.get 1
      v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
      v128.store offset=8 align=8
      local.get 1
      v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
      v128.store offset=40 align=8
      local.get 1
      local.get 1
      f64.load offset=112
      local.get 1
      f64.load offset=96
      f64.sub
      local.tee 12
      local.get 1
      f64.load offset=104
      local.get 1
      f64.load offset=88
      f64.sub
      local.tee 13
      local.get 12
      local.get 13
      f64.gt
      select
      f64.store offset=136
      local.get 1
      i32.load
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 5
      local.get 1
      i32.const 0
      i32.store8 offset=148
      local.get 1
      i32.const 0
      i32.store8 offset=145
      local.get 1
      local.get 5
      i32.store8 offset=144
      local.get 1
      f64.load offset=88
      local.get 1
      f64.load offset=104
      f64.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f64.load offset=96
      local.get 1
      f64.load offset=112
      f64.le
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=72
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 10
          local.tee 3
          i32.load offset=4
          local.set 10
          block  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            local.get 3
            i32.load
            local.tee 4
            local.get 9
            i32.const 12
            i32.add
            call $fn_4233
            local.tee 3
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 9
              i32.load offset=12
              i32.const 2
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  f64.load offset=120
                  local.tee 12
                  local.get 12
                  f64.ne
                  br_if 0 (;@7;)
                  local.get 4
                  f64.load offset=128
                  local.tee 13
                  local.get 13
                  f64.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load
                  local.tee 5
                  local.get 12
                  local.get 13
                  local.get 4
                  i32.load
                  local.get 5
                  i32.load
                  i32.load offset=84
                  call_indirect (type 47)
                  local.get 4
                  i32.load
                  local.tee 5
                  local.get 4
                  i32.const 88
                  i32.add
                  local.get 5
                  i32.load
                  i32.load offset=80
                  call_indirect (type 2)
                  local.get 4
                  i32.const 0
                  i32.store8 offset=32
                  local.get 4
                  i64.const -4616189618054758400
                  i64.store offset=24
                  local.get 4
                  i32.const 0
                  i32.store8 offset=64
                  local.get 4
                  i64.const -4616189618054758400
                  i64.store offset=56
                  local.get 4
                  v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
                  v128.store offset=8 align=8
                  local.get 4
                  v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
                  v128.store offset=40 align=8
                  local.get 4
                  local.get 4
                  f64.load offset=112
                  local.get 4
                  f64.load offset=96
                  f64.sub
                  local.tee 12
                  local.get 4
                  f64.load offset=104
                  local.get 4
                  f64.load offset=88
                  f64.sub
                  local.tee 13
                  local.get 12
                  local.get 13
                  f64.gt
                  select
                  f64.store offset=136
                  local.get 4
                  i32.load
                  local.tee 5
                  local.get 5
                  i32.load
                  i32.load offset=16
                  call_indirect (type 1)
                  local.set 5
                  local.get 4
                  i32.const 0
                  i32.store8 offset=148
                  local.get 4
                  i32.const 0
                  i32.store8 offset=145
                  local.get 4
                  local.get 5
                  i32.store8 offset=144
                end
                local.get 1
                local.get 4
                local.get 0
                call $fn_4231
              end
              local.get 3
              i32.const 2
              i32.ne
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 1
                f64.load offset=120
                local.tee 12
                local.get 12
                f64.ne
                br_if 0 (;@6;)
                local.get 1
                f64.load offset=128
                local.tee 13
                local.get 13
                f64.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load
                local.tee 0
                local.get 12
                local.get 13
                local.get 1
                i32.load
                local.get 0
                i32.load
                i32.load offset=84
                call_indirect (type 47)
                local.get 1
                i32.load
                local.tee 0
                local.get 11
                local.get 0
                i32.load
                i32.load offset=80
                call_indirect (type 2)
                local.get 1
                i32.const 0
                i32.store8 offset=32
                local.get 1
                i64.const -4616189618054758400
                i64.store offset=24
                local.get 1
                i32.const 0
                i32.store8 offset=64
                local.get 1
                i64.const -4616189618054758400
                i64.store offset=56
                local.get 1
                v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
                v128.store offset=8 align=8
                local.get 1
                v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
                v128.store offset=40 align=8
                local.get 1
                local.get 1
                f64.load offset=112
                local.get 1
                f64.load offset=96
                f64.sub
                local.tee 12
                local.get 1
                f64.load offset=104
                local.get 1
                f64.load offset=88
                f64.sub
                local.tee 13
                local.get 12
                local.get 13
                f64.gt
                select
                f64.store offset=136
                local.get 1
                i32.load
                local.tee 0
                local.get 0
                i32.load
                i32.load offset=16
                call_indirect (type 1)
                local.set 0
                local.get 1
                i32.const 0
                i32.store8 offset=148
                local.get 1
                i32.const 0
                i32.store8 offset=145
                local.get 1
                local.get 0
                i32.store8 offset=144
              end
              local.get 4
              local.get 1
              local.get 2
              call $fn_4231
              br 3 (;@2;)
            end
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=145
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=72
                local.set 5
                br 1 (;@5;)
              end
              local.get 1
              i32.load offset=72
              local.tee 5
              if  ;; label = @6
                local.get 1
                f64.load offset=56
                local.set 12
                local.get 1
                f64.load offset=24
                local.set 13
                i32.const 0
                local.set 6
                local.get 5
                local.set 3
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 3
                  i32.load
                  local.tee 8
                  local.get 4
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    local.get 8
                    f64.load offset=120
                    local.tee 14
                    local.get 12
                    f64.sub
                    local.get 8
                    f64.load offset=128
                    local.tee 15
                    local.get 12
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    i32.or
                    local.set 7
                    local.get 6
                    local.get 14
                    local.get 13
                    f64.sub
                    local.get 15
                    local.get 13
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    i32.or
                    local.set 6
                  end
                  local.get 3
                  i32.load offset=4
                  local.tee 3
                  br_if 0 (;@7;)
                end
                local.get 6
                local.get 7
                i32.and
                i32.const 1
                i32.and
                br_if 1 (;@5;)
              end
              local.get 1
              i32.const 0
              i32.store8 offset=32
              local.get 1
              i64.const -4616189618054758400
              i64.store offset=24
              local.get 1
              i32.const 0
              i32.store8 offset=145
              local.get 1
              i32.const 0
              i32.store8 offset=64
              local.get 1
              i64.const -4616189618054758400
              i64.store offset=56
              local.get 1
              v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
              v128.store offset=8 align=8
              local.get 1
              v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
              v128.store offset=40 align=8
            end
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                local.get 3
                local.set 6
                local.get 5
                local.tee 3
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                i32.load offset=4
                local.set 5
                local.get 4
                local.get 3
                i32.load
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 6
              if  ;; label = @6
                local.get 6
                local.get 5
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 1
              local.get 5
              i32.store offset=72
              local.get 5
              br_if 0 (;@5;)
              local.get 1
              f64.load offset=120
              f64.const 0x0p+0 (;=0;)
              f64.eq
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store8 offset=1060
              end
              local.get 1
              f64.load offset=128
              f64.const 0x1p+0 (;=1;)
              f64.eq
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store8 offset=1061
              end
              local.get 1
              i32.load offset=80
              local.set 3
              block  ;; label = @6
                local.get 1
                i32.load offset=76
                local.tee 5
                if  ;; label = @7
                  local.get 5
                  local.get 3
                  i32.store offset=80
                  local.get 3
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 3
                  local.get 5
                  i32.store offset=76
                  local.get 3
                  f64.load offset=120
                  local.get 3
                  f64.load offset=128
                  f64.gt
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 0
                local.get 3
                i32.store offset=1044
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 0
                i32.store offset=76
              end
              local.get 0
              local.get 0
              i32.load offset=1056
              local.tee 3
              i32.const 1
              i32.sub
              i32.store offset=1056
              local.get 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 1
              local.get 0
              i32.load offset=1052
              i32.store offset=80
              local.get 0
              local.get 1
              i32.store offset=1052
              local.get 1
              i32.const 1
              i32.store8 offset=148
            end
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=145
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.load offset=72
                local.set 5
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=72
              local.tee 5
              if  ;; label = @6
                local.get 4
                f64.load offset=56
                local.set 12
                local.get 4
                f64.load offset=24
                local.set 13
                i32.const 0
                local.set 6
                local.get 5
                local.set 3
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 3
                  i32.load
                  local.tee 8
                  local.get 1
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    local.get 8
                    f64.load offset=120
                    local.tee 14
                    local.get 12
                    f64.sub
                    local.get 8
                    f64.load offset=128
                    local.tee 15
                    local.get 12
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    i32.or
                    local.set 7
                    local.get 6
                    local.get 14
                    local.get 13
                    f64.sub
                    local.get 15
                    local.get 13
                    f64.sub
                    f64.mul
                    f64.const 0x0p+0 (;=0;)
                    f64.le
                    i32.or
                    local.set 6
                  end
                  local.get 3
                  i32.load offset=4
                  local.tee 3
                  br_if 0 (;@7;)
                end
                local.get 6
                local.get 7
                i32.and
                i32.const 1
                i32.and
                br_if 1 (;@5;)
              end
              local.get 4
              i32.const 0
              i32.store8 offset=32
              local.get 4
              i64.const -4616189618054758400
              i64.store offset=24
              local.get 4
              i32.const 0
              i32.store8 offset=145
              local.get 4
              i32.const 0
              i32.store8 offset=64
              local.get 4
              i64.const -4616189618054758400
              i64.store offset=56
              local.get 4
              v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
              v128.store offset=8 align=8
              local.get 4
              v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
              v128.store offset=40 align=8
            end
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 3
              local.set 6
              local.get 5
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.load offset=4
              local.set 5
              local.get 1
              local.get 3
              i32.load
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            if  ;; label = @5
              local.get 6
              local.get 5
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 4
            local.get 5
            i32.store offset=72
            local.get 5
            br_if 0 (;@4;)
            local.get 4
            f64.load offset=120
            f64.const 0x0p+0 (;=0;)
            f64.eq
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.store8 offset=1060
            end
            local.get 4
            f64.load offset=128
            f64.const 0x1p+0 (;=1;)
            f64.eq
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.store8 offset=1061
            end
            local.get 4
            i32.load offset=80
            local.set 3
            block  ;; label = @5
              local.get 4
              i32.load offset=76
              local.tee 5
              if  ;; label = @6
                local.get 5
                local.get 3
                i32.store offset=80
                local.get 3
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                local.get 5
                i32.store offset=76
                local.get 3
                f64.load offset=120
                local.get 3
                f64.load offset=128
                f64.gt
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 2
              local.get 3
              i32.store offset=1044
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 0
              i32.store offset=76
            end
            local.get 2
            local.get 2
            i32.load offset=1056
            local.tee 3
            i32.const 1
            i32.sub
            i32.store offset=1056
            local.get 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            local.get 2
            i32.load offset=1052
            i32.store offset=80
            local.get 2
            local.get 4
            i32.store offset=1052
            local.get 4
            i32.const 1
            i32.store8 offset=148
          end
          local.get 10
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 3
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 2297
  ;; Public source: SkTSect::updateBounded(SkTSpan*, SkTSpan*, SkTSpan*) | src/pathops/SkPathOpsTSect.cpp | match: exact
  (func $fn_2297 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64)
    local.get 2
    i32.load offset=80
    local.set 13
    local.get 1
    local.set 6
    loop  ;; label = @1
      i32.const 0
      local.set 10
      local.get 6
      i32.load offset=72
      local.tee 11
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 11
            i32.load
            local.tee 4
            i32.load8_u offset=145
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.load offset=72
              local.set 5
              br 1 (;@4;)
            end
            local.get 4
            i32.load offset=72
            local.tee 5
            if  ;; label = @5
              local.get 4
              f64.load offset=56
              local.set 14
              local.get 4
              f64.load offset=24
              local.set 15
              i32.const 0
              local.set 7
              local.get 5
              local.set 2
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 2
                i32.load
                local.tee 12
                local.get 6
                i32.ne
                if  ;; label = @7
                  local.get 8
                  local.get 12
                  f64.load offset=120
                  local.tee 16
                  local.get 14
                  f64.sub
                  local.get 12
                  f64.load offset=128
                  local.tee 17
                  local.get 14
                  f64.sub
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.le
                  i32.or
                  local.set 8
                  local.get 7
                  local.get 16
                  local.get 15
                  f64.sub
                  local.get 17
                  local.get 15
                  f64.sub
                  f64.mul
                  f64.const 0x0p+0 (;=0;)
                  f64.le
                  i32.or
                  local.set 7
                end
                local.get 2
                i32.load offset=4
                local.tee 2
                br_if 0 (;@6;)
              end
              local.get 7
              local.get 8
              i32.and
              i32.const 1
              i32.and
              br_if 1 (;@4;)
            end
            local.get 4
            i32.const 0
            i32.store8 offset=32
            local.get 4
            i64.const -4616189618054758400
            i64.store offset=24
            local.get 4
            i32.const 0
            i32.store8 offset=145
            local.get 4
            i32.const 0
            i32.store8 offset=64
            local.get 4
            i64.const -4616189618054758400
            i64.store offset=56
            local.get 4
            v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
            v128.store offset=8 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x7ff80000 0x00000000 0x7ff80000
            v128.store offset=40 align=8
          end
          i32.const 0
          local.set 7
          i32.const 0
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.set 8
              local.get 5
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=4
              local.set 5
              local.get 6
              local.get 2
              i32.load
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 8
            if  ;; label = @5
              local.get 8
              local.get 5
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 4
            local.get 5
            i32.store offset=72
            local.get 5
            i32.eqz
            local.set 7
          end
          local.get 7
          local.get 10
          i32.or
          local.set 10
          local.get 11
          i32.load offset=4
          local.tee 11
          br_if 0 (;@3;)
        end
      end
      local.get 9
      local.get 10
      i32.or
      local.set 9
      local.get 13
      local.get 6
      i32.load offset=80
      local.tee 6
      i32.ne
      i32.const 0
      local.get 6
      select
      br_if 0 (;@1;)
    end
    i32.const 0
    local.set 5
    local.get 1
    i32.const 0
    i32.store offset=72
    i32.const 0
    local.get 0
    i32.load offset=1032
    local.tee 2
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 8
    i32.or
    local.get 0
    i32.load offset=1036
    local.get 2
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 1028
      i32.add
      i32.const 8
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=1032
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.set 6
      local.get 1
      i32.load offset=72
      local.set 5
    end
    local.get 0
    local.get 2
    local.get 6
    i32.add
    local.tee 0
    i32.const 8
    i32.add
    i32.store offset=1032
    local.get 0
    local.get 5
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store
    local.get 1
    local.get 0
    i32.store offset=72
    local.get 9
    i32.const 1
    i32.and)
  ;; Function 2298
  ;; Public source: SkTSpan::closestBoundedT(SkDPoint const&) const | src/pathops/SkPathOpsTSect.cpp | match: exact
  (func $fn_2298 (type 92) (param i32 i32) (result f64)
    (local v128 f64 f64 f64 i32 i32)
    f64.const -0x1p+0 (;=-1;)
    local.set 4
    local.get 0
    i32.load offset=72
    local.tee 0
    if  ;; label = @1
      f64.const 0x1.fffffffffffffp+1023 (;=1.79769e+308;)
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.load
        local.tee 7
        i32.load
        local.tee 6
        i32.const 0
        local.get 6
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        v128.load align=8
        local.get 1
        v128.load align=8
        f64x2.sub
        local.tee 2
        local.get 2
        f64x2.mul
        local.tee 2
        f64x2.extract_lane 0
        local.get 2
        f64x2.extract_lane 1
        f64.add
        local.tee 5
        local.get 3
        f64.lt
        if  ;; label = @3
          local.get 7
          f64.load offset=120
          local.set 4
          local.get 5
          local.set 3
        end
        local.get 7
        i32.load
        local.tee 6
        local.get 6
        local.get 6
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        local.get 6
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        v128.load align=8
        local.get 1
        v128.load align=8
        f64x2.sub
        local.tee 2
        local.get 2
        f64x2.mul
        local.tee 2
        f64x2.extract_lane 0
        local.get 2
        f64x2.extract_lane 1
        f64.add
        local.tee 5
        local.get 3
        f64.lt
        if  ;; label = @3
          local.get 7
          f64.load offset=128
          local.set 4
          local.get 5
          local.set 3
        end
        local.get 0
        i32.load offset=4
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 2299
  ;; Public source: SkOpSegment::moveNearby() | src/pathops/SkOpSegment.cpp | match: exact
  (func $fn_2299 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 v128 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    i32.const 9999
    local.set 3
    local.get 0
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=20
            local.tee 1
            local.get 2
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 3
              i32.const 1
              i32.sub
              local.tee 3
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 3
                br 5 (;@1;)
              end
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.load offset=16
                local.tee 4
                i32.load offset=32
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                local.get 4
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load8_u offset=24
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                local.get 4
                f64.load
                f64.const 0x1p+0 (;=1;)
                f64.eq
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    local.set 1
                    loop  ;; label = @9
                      local.get 1
                      i64.const 0
                      i64.store offset=76 align=4
                      local.get 1
                      i32.load8_u offset=88
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.store8 offset=88
                        local.get 0
                        local.get 0
                        i32.load offset=192
                        i32.const 1
                        i32.add
                        i32.store offset=192
                      end
                      local.get 1
                      i32.load offset=64
                      local.tee 1
                      f64.load
                      f64.const 0x1p+0 (;=1;)
                      f64.ne
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    i32.load offset=152
                    i32.load
                    i32.load offset=4
                    local.get 0
                    call $fn_4292
                    br 6 (;@2;)
                  end
                  local.get 2
                  local.get 1
                  call $fn_4278
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=44
                i32.eqz
                br_if 2 (;@4;)
                local.get 4
                local.get 2
                call $fn_4278
                br 2 (;@4;)
              end
              local.get 1
              i32.load offset=20
              local.tee 1
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.load offset=64
          local.tee 2
          f64.load
          f64.const 0x1p+0 (;=1;)
          f64.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.tee 6
          i32.load offset=64
          local.set 1
          i32.const 0
          local.set 4
          i32.const 0
          local.set 5
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 10
              block (result i32)  ;; label = @6
                local.get 6
                f32.load offset=12
                local.tee 13
                local.get 1
                f32.load offset=12
                local.tee 15
                f32.sub
                local.tee 14
                f32.neg
                local.get 14
                local.get 14
                f32.const 0x0p+0 (;=0;)
                f32.lt
                select
                local.tee 18
                local.get 6
                f32.load offset=8
                local.tee 14
                local.get 1
                f32.load offset=8
                local.tee 16
                f32.sub
                local.tee 12
                f32.neg
                local.get 12
                local.get 12
                f32.const 0x0p+0 (;=0;)
                f32.lt
                select
                local.tee 12
                local.get 12
                local.get 18
                f32.lt
                select
                local.tee 12
                f32.const 0x0p+0 (;=0;)
                f32.ne
                if  ;; label = @7
                  i32.const 0
                  local.get 15
                  f32.neg
                  local.get 15
                  local.get 15
                  f32.const 0x0p+0 (;=0;)
                  f32.lt
                  select
                  local.tee 15
                  local.get 16
                  f32.neg
                  local.get 16
                  local.get 16
                  f32.const 0x0p+0 (;=0;)
                  f32.lt
                  select
                  local.tee 16
                  local.get 15
                  local.get 16
                  f32.gt
                  select
                  local.tee 15
                  local.get 13
                  f32.neg
                  local.get 13
                  local.get 13
                  f32.const 0x0p+0 (;=0;)
                  f32.lt
                  select
                  local.tee 13
                  local.get 13
                  local.get 15
                  f32.lt
                  select
                  local.tee 13
                  local.get 14
                  f32.neg
                  local.get 14
                  local.get 14
                  f32.const 0x0p+0 (;=0;)
                  f32.lt
                  select
                  local.tee 15
                  local.get 13
                  local.get 15
                  f32.gt
                  select
                  f64.promote_f32
                  f64.const 0x1p-17 (;=7.62939e-06;)
                  f64.mul
                  f64.abs
                  local.get 12
                  f32.abs
                  f64.promote_f32
                  f64.gt
                  i32.eqz
                  br_if 1 (;@6;)
                  drop
                end
                f32.const 0x1.fffffep+127 (;=3.40282e+38;)
                local.set 13
                local.get 6
                local.set 2
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load8_u offset=24
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 2
                        local.get 6
                        call $fn_4280
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=20
                          local.tee 2
                          local.get 6
                          i32.ne
                          br_if 1 (;@10;)
                          br 3 (;@8;)
                        end
                      end
                      i32.const 100
                      local.set 9
                      local.get 2
                      i32.load offset=16
                      i32.load offset=32
                      local.set 7
                      local.get 1
                      local.set 3
                      loop  ;; label = @10
                        local.get 3
                        i32.load8_u offset=24
                        i32.eqz
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 3
                            local.get 1
                            call $fn_4280
                            if  ;; label = @13
                              local.get 3
                              i32.load offset=20
                              local.tee 3
                              local.get 1
                              i32.ne
                              br_if 1 (;@12;)
                              br 4 (;@9;)
                            end
                          end
                          block  ;; label = @12
                            local.get 13
                            local.get 2
                            v128.load64_zero offset=8 align=4
                            local.get 3
                            v128.load64_zero offset=8 align=4
                            f32x4.sub
                            local.tee 19
                            local.get 19
                            f32x4.mul
                            local.tee 19
                            f32x4.extract_lane 0
                            local.get 19
                            f32x4.extract_lane 1
                            f32.add
                            local.tee 15
                            f32.gt
                            i32.eqz
                            br_if 0 (;@12;)
                            block  ;; label = @13
                              local.get 7
                              local.get 3
                              i32.load offset=16
                              i32.load offset=32
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 7
                              i32.load offset=196
                              local.tee 11
                              i32.const 1
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 8
                              i32.const 8
                              i32.add
                              local.get 7
                              i32.load offset=164
                              local.get 7
                              f32.load offset=184
                              local.get 3
                              f64.load
                              local.get 2
                              f64.load
                              f64.add
                              f64.const 0x1p-1 (;=0.5;)
                              f64.mul
                              local.get 11
                              i32.const 2
                              i32.shl
                              i32.const 1833220
                              i32.add
                              i32.load
                              call_indirect (type 27)
                              local.get 8
                              f32.load offset=8
                              local.tee 14
                              local.get 2
                              f32.load offset=8
                              local.tee 16
                              f32.sub
                              local.tee 12
                              local.get 12
                              f32.mul
                              local.get 8
                              f32.load offset=12
                              local.tee 12
                              local.get 2
                              f32.load offset=12
                              local.tee 18
                              f32.sub
                              local.tee 17
                              local.get 17
                              f32.mul
                              f32.add
                              f32.const 0x1p-22 (;=2.38419e-07;)
                              local.get 16
                              local.get 3
                              f32.load offset=8
                              local.tee 16
                              f32.sub
                              local.tee 17
                              local.get 17
                              f32.mul
                              local.get 18
                              local.get 3
                              f32.load offset=12
                              local.tee 18
                              f32.sub
                              local.tee 17
                              local.get 17
                              f32.mul
                              f32.add
                              local.tee 17
                              local.get 17
                              f32.add
                              local.tee 17
                              local.get 17
                              f32.const 0x1p-22 (;=2.38419e-07;)
                              f32.lt
                              select
                              local.tee 17
                              f32.gt
                              br_if 1 (;@12;)
                              local.get 14
                              local.get 16
                              f32.sub
                              local.tee 14
                              local.get 14
                              f32.mul
                              local.get 12
                              local.get 18
                              f32.sub
                              local.tee 14
                              local.get 14
                              f32.mul
                              f32.add
                              local.get 17
                              f32.gt
                              br_if 1 (;@12;)
                            end
                            local.get 15
                            local.set 13
                            local.get 2
                            local.set 4
                            local.get 3
                            local.set 5
                          end
                          local.get 9
                          i32.const 2
                          i32.lt_s
                          br_if 6 (;@5;)
                          local.get 9
                          i32.const 1
                          i32.sub
                          local.set 9
                        end
                        local.get 3
                        i32.load offset=20
                        local.tee 3
                        local.get 1
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 2
                    i32.load offset=20
                    local.tee 2
                    local.get 6
                    i32.ne
                    br_if 1 (;@7;)
                  end
                end
                i32.const 0
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                drop
                local.get 4
                i32.load offset=16
                i32.load offset=32
                local.set 2
                local.get 5
                i32.load offset=16
                i32.load offset=32
                local.set 7
                local.get 5
                f64.load
                local.set 20
                local.get 5
                i32.const 8
                i32.add
                local.set 3
                global.get 0
                i32.const 16
                i32.sub
                local.tee 5
                global.set 0
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    local.get 7
                    i32.eq
                    if  ;; label = @9
                      i32.const 1
                      local.get 4
                      f64.load
                      local.get 20
                      f64.sub
                      f64.abs
                      f64.const 0x1p-50 (;=8.88178e-16;)
                      f64.lt
                      br_if 2 (;@7;)
                      drop
                      local.get 3
                      local.get 4
                      i32.const 8
                      i32.add
                      call $fn_571
                      br_if 1 (;@8;)
                      i32.const 0
                      br 2 (;@7;)
                    end
                    local.get 3
                    local.get 4
                    i32.const 8
                    i32.add
                    call $fn_571
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.get 2
                  i32.load offset=196
                  local.tee 7
                  i32.const 1
                  i32.eq
                  br_if 0 (;@7;)
                  drop
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 2
                  i32.load offset=164
                  local.get 2
                  f32.load offset=184
                  local.get 20
                  local.get 4
                  f64.load
                  f64.add
                  f64.const 0x1p-1 (;=0.5;)
                  f64.mul
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.const 1833220
                  i32.add
                  i32.load
                  call_indirect (type 27)
                  i32.const 0
                  local.get 5
                  f32.load offset=8
                  local.tee 13
                  local.get 4
                  f32.load offset=8
                  local.tee 15
                  f32.sub
                  local.tee 14
                  local.get 14
                  f32.mul
                  local.get 5
                  f32.load offset=12
                  local.tee 14
                  local.get 4
                  f32.load offset=12
                  local.tee 16
                  f32.sub
                  local.tee 12
                  local.get 12
                  f32.mul
                  f32.add
                  f32.const 0x1p-22 (;=2.38419e-07;)
                  local.get 15
                  local.get 3
                  f32.load
                  local.tee 15
                  f32.sub
                  local.tee 12
                  local.get 12
                  f32.mul
                  local.get 16
                  local.get 3
                  f32.load offset=4
                  local.tee 16
                  f32.sub
                  local.tee 12
                  local.get 12
                  f32.mul
                  f32.add
                  local.tee 12
                  local.get 12
                  f32.add
                  local.tee 12
                  local.get 12
                  f32.const 0x1p-22 (;=2.38419e-07;)
                  f32.lt
                  select
                  local.tee 12
                  f32.gt
                  br_if 0 (;@7;)
                  drop
                  local.get 13
                  local.get 15
                  f32.sub
                  local.tee 13
                  local.get 13
                  f32.mul
                  local.get 14
                  local.get 16
                  f32.sub
                  local.tee 13
                  local.get 13
                  f32.mul
                  f32.add
                  local.get 12
                  f32.gt
                  i32.eqz
                end
                local.get 5
                i32.const 16
                i32.add
                global.set 0
              end
              i32.store8 offset=15
              i32.const 1
              br 1 (;@4;)
            end
            i32.const 0
          end
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.tee 3
          i32.eqz
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 10
            i32.load8_u offset=15
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            f64.load
            f64.const 0x1p+0 (;=1;)
            f64.eq
            if  ;; label = @5
              local.get 6
              i32.load offset=44
              if  ;; label = @6
                local.get 1
                local.get 6
                call $fn_4279
                br 2 (;@4;)
              end
              local.get 0
              local.set 1
              loop  ;; label = @6
                local.get 1
                i64.const 0
                i64.store offset=76 align=4
                local.get 1
                i32.load8_u offset=88
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.store8 offset=88
                  local.get 0
                  local.get 0
                  i32.load offset=192
                  i32.const 1
                  i32.add
                  i32.store offset=192
                end
                local.get 1
                i32.load offset=64
                local.tee 1
                f64.load
                f64.const 0x1p+0 (;=1;)
                f64.ne
                br_if 0 (;@6;)
              end
              local.get 0
              i32.load offset=152
              i32.load
              i32.load offset=4
              local.get 0
              call $fn_4292
              br 4 (;@1;)
            end
            local.get 6
            local.get 1
            call $fn_4279
          end
          local.get 1
          f64.load
          f64.const 0x1p+0 (;=1;)
          f64.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 3
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
