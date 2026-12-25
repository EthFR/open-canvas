  ;; Function 1200
  (func $fn_1200 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      call $fn_2457
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 26
        i32.store
        return
      end
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=52
      i32.add
      i32.const 1
      i32.add
      i32.const 0
      local.get 3
      call $fn_1719
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load
      local.get 0
      i32.load offset=52
      i32.add
      local.get 2
      call $fn_1489
      local.get 0
      local.get 0
      i32.load offset=52
      local.get 2
      i32.add
      local.tee 1
      i32.store offset=52
      local.get 0
      i32.load
      local.get 1
      i32.add
      i32.const 0
      i32.store8
    end)
  ;; Function 1201
  ;; Public source: SkMipmap::getLevel(int, SkMipmap::Level*) const | src/core/SkMipmap.cpp | match: likely
  (func $fn_1201 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=44
    local.tee 5
    i32.const 0
    i32.ne
    local.get 1
    i32.const 0
    i32.ge_s
    i32.and
    local.get 1
    local.get 0
    i32.load offset=48
    i32.lt_s
    i32.and
    local.set 4
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      local.get 1
      i32.const 40
      i32.mul
      i32.add
      local.tee 1
      i64.load align=4
      i64.store align=4
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_360
      local.get 2
      local.get 1
      i64.load offset=20 align=4
      i64.store offset=20 align=4
      local.get 2
      local.get 1
      i64.load offset=28 align=4
      i64.store offset=28 align=4
      local.get 0
      i32.load offset=40
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 3
      local.get 0
      i32.store offset=12
      local.get 2
      local.get 3
      i32.const 12
      i32.add
      call $fn_2684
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1202
  ;; Public source: SkBitmap::extractSubset(SkBitmap*, SkIRect const&) const | src/core/SkBitmap.cpp | match: likely
  (func $fn_1202 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=64 align=8
      local.get 3
      local.get 0
      i64.load offset=24 align=4
      i64.store offset=88 align=4
      local.get 3
      i64.const 0
      i64.store offset=80 align=4
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.const 80
      i32.add
      local.get 2
      call $fn_248
      local.tee 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store offset=40
      local.get 3
      i64.const 0
      i64.store offset=32 align=4
      local.get 3
      i32.const 44
      i32.add
      local.tee 8
      local.tee 2
      i64.const 0
      i64.store offset=4 align=4
      local.get 2
      i32.const 0
      i32.store
      local.get 2
      i64.const 0
      i64.store offset=12 align=4
      local.get 3
      i32.load offset=68
      local.set 6
      local.get 3
      i32.load offset=76
      local.set 5
      local.get 3
      i32.load offset=64
      local.set 7
      local.get 3
      i32.load offset=72
      local.set 9
      local.get 0
      i32.const 12
      i32.add
      i32.load
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 3
      i32.const 12
      i32.add
      local.tee 2
      local.get 4
      i32.store
      local.get 2
      local.get 0
      i64.load offset=16 align=4
      i64.store offset=4 align=4
      local.get 2
      local.get 9
      local.get 7
      i32.sub
      i64.extend_i32_u
      local.get 5
      local.get 6
      i32.sub
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store offset=12 align=4
      local.get 3
      i32.const 32
      i32.add
      local.get 2
      local.get 0
      i32.load offset=8
      call $fn_960
      drop
      local.get 2
      call $fn_211
      drop
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=40
            local.tee 5
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 6
              br 1 (;@4;)
            end
            i32.const 0
            local.set 6
            local.get 0
            i32.load offset=8
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.get 5
            i32.sub
            local.tee 2
            local.get 2
            local.get 4
            i32.div_u
            local.tee 6
            local.get 4
            i32.mul
            i32.sub
            local.get 0
            i32.load offset=16
            local.tee 2
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 2
            i32.const 2
            i32.shl
            i32.const 129760
            i32.add
            i32.load
            i32.shr_u
            local.set 11
            local.get 0
            i32.load
            local.tee 2
            br_if 0 (;@4;)
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        i32.const 0
        local.set 5
        local.get 3
        i32.load offset=32
        local.set 4
        local.get 3
        local.get 2
        i32.const 0
        local.get 3
        i32.load offset=48
        local.tee 7
        select
        local.tee 0
        i32.store offset=32
        local.get 3
        i32.load offset=68
        local.set 9
        local.get 3
        i32.load offset=64
        local.set 12
        local.get 3
        i32.const 36
        i32.add
        i32.const 0
        local.get 2
        local.get 7
        select
        local.set 7
        local.get 4
        if  ;; label = @3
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
          local.get 3
          i32.load offset=32
          local.set 0
        end
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load offset=40
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=44
          local.set 4
          local.get 0
          i32.load offset=40
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=4
          local.tee 5
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 0
          local.get 4
          local.get 6
          local.get 9
          i32.add
          i32.mul
          i32.add
          local.get 5
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i32.load
          local.get 11
          local.get 12
          i32.add
          i32.mul
          i32.add
          local.set 5
        end
        local.get 8
        local.get 5
        local.get 4
        call $fn_628
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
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
      global.get 0
      i32.const 32
      i32.sub
      local.tee 0
      global.set 0
      local.get 1
      i32.load
      local.set 2
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      local.get 2
      i32.store
      local.get 0
      local.get 1
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 1
      i32.const 12
      i32.add
      local.tee 5
      local.tee 2
      i32.load
      local.set 4
      local.get 2
      i32.const 0
      i32.store
      local.get 0
      i32.const 12
      i32.add
      local.tee 6
      local.get 4
      i32.store
      local.get 6
      local.get 2
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 0
      local.get 1
      i64.load offset=24 align=4
      i64.store offset=24 align=4
      local.get 1
      i32.const 4
      i32.add
      call $fn_762
      local.get 1
      local.get 3
      i32.const 32
      i32.add
      local.tee 2
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.load
        local.set 7
        local.get 2
        i32.const 0
        i32.store
        local.get 1
        i32.load
        local.set 4
        local.get 1
        local.get 7
        i32.store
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
        local.get 1
        local.get 2
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 5
        local.get 2
        i32.const 12
        i32.add
        call $fn_390
        local.get 1
        local.get 2
        i64.load offset=24 align=4
        i64.store offset=24 align=4
        local.get 2
        i32.const 4
        i32.add
        call $fn_762
      end
      local.get 0
      local.get 2
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.get 0
        i32.load
        local.set 5
        local.get 0
        i32.const 0
        i32.store
        local.get 2
        i32.load
        local.set 1
        local.get 2
        local.get 5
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
        local.get 2
        local.get 0
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 2
        i32.const 12
        i32.add
        local.get 6
        call $fn_390
        local.get 2
        local.get 0
        i64.load offset=24 align=4
        i64.store offset=24 align=4
        call $fn_762
      end
      local.get 6
      call $fn_211
      drop
      block  ;; label = @2
        local.get 0
        i32.load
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
      i32.const 32
      i32.add
      global.set 0
      local.get 8
      call $fn_211
      drop
      local.get 3
      i32.load offset=32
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
    global.set 0
    local.get 10)
  ;; Function 1203
  ;; Public source: SkBitmap::peekPixels(SkPixmap*) const | src/core/SkBitmap.cpp | match: close
  (func $fn_1203 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i64.load offset=4 align=4
      i64.store align=4
      local.get 1
      i32.const 8
      i32.add
      local.get 0
      i32.const 12
      i32.add
      call $fn_360
      local.get 1
      local.get 0
      i64.load offset=24 align=4
      i64.store offset=20 align=4
    end
    local.get 2
    i32.const 0
    i32.ne)
  ;; Function 1204
  ;; Public source: SkBitmap::allocPixels(SkImageInfo const&) | src/core/SkBitmap.cpp | match: exact
  (func $fn_1204 (type 2) (param i32 i32)
    (local i32 i64)
    local.get 1
    i32.load offset=4
    local.tee 2
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 0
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
    local.tee 3
    i32.wrap_i64
    i32.const 0
    local.get 3
    i64.const 2147483648
    i64.lt_u
    select
    call $via_image_encode_to_bytes_623
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      call $fn_3286
      unreachable
    end)
  ;; Function 1205
  (func $fn_1205 (type 19) (result i32)
    (local i32)
    loop  ;; label = @1
      i32.const 942992
      i32.const 2
      i32.atomic.rmw.add
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 0)
  ;; Function 1206
  ;; Public source: SkResourceCache::Add(SkResourceCache::Rec*, void*) | src/core/SkResourceCache.cpp | match: close
  (func $fn_1206 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    call $fn_1730
    local.tee 3
    i32.store offset=12
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    i32.load offset=12
    i32.load offset=4
    i32.load offset=16
    local.tee 3
    local.get 0
    local.get 1
    local.get 3
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1207
  ;; Public source: SkResourceCache::Find(SkResourceCache::Key const&, bool (*)(SkResourceCache::Rec const&, void*), void*) | src/core/SkResourceCache.cpp | match: close
  (func $fn_1207 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    call $fn_1730
    local.tee 4
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=8
    local.get 3
    i32.load offset=12
    i32.load offset=4
    i32.load offset=16
    local.tee 4
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    i32.load
    i32.load offset=8
    call_indirect (type 8)
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1208
  (func $fn_1208 (type 3) (param i32 i32) (result i32)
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
    local.get 1
    i32.load
    v128.load offset=28 align=4
    v128.store offset=2604 align=4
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
    local.get 0
    i32.const 2668
    i32.add
    i32.store offset=2676
    local.get 0
    i32.const 0
    i32.store offset=2688
    local.get 0
    i64.const 17179869184
    i64.store offset=2680 align=4
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 2
    local.get 3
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
  ;; Function 1209
  ;; Public source: SkImageInfo::computeOffset(int, int, unsigned long) const | src/core/SkImageInfo.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Initial table slot: 5116
  (func $via_image_encode_to_bytes_1209 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.const 30
    i32.lt_u
    if  ;; label = @1
      local.get 2
      local.get 3
      i32.mul
      local.get 1
      local.get 0
      i32.const 2
      i32.shl
      i32.const 129876
      i32.add
      i32.load
      i32.shl
      i32.add
      return
    end
    unreachable)
  ;; Function 1210
  ;; Public source: SkColorSpaceSingletonFactory::Make(skcms_TransferFunction const&, skcms_Matrix3x3 const&) | src/core/SkColorSpace.cpp | match: exact
  (func $fn_1210 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 144
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1
    i32.store
    local.get 1
    local.get 0
    i64.load align=4
    i64.store offset=12 align=4
    local.get 1
    local.get 0
    v128.load offset=8 align=4
    v128.store offset=20 align=4
    local.get 1
    local.get 0
    i32.load offset=24
    i32.store offset=36
    local.get 1
    i32.const 129584
    v128.load align=4
    v128.store offset=56 align=4
    local.get 1
    i32.const 129568
    v128.load align=4
    v128.store offset=40 align=4
    local.get 1
    i32.const 129600
    i32.load
    i32.store offset=72
    local.get 1
    i32.const 0
    i32.store8 offset=140
    local.get 1
    local.get 1
    i32.const 12
    i32.add
    i32.const 28
    i32.const 0
    call $fn_250
    i32.store offset=4
    local.get 1
    local.get 1
    i32.const 40
    i32.add
    i32.const 36
    i32.const 0
    call $fn_250
    i32.store offset=8
    local.get 1)
  ;; Function 1211
  ;; Public source: SkPaint::isSrcOver() const | src/core/SkPaint.cpp | match: exact
  ;; Direct call path from pencil_picture_recorder_finish
  (func $via_picture_recorder_finish_1211 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=20
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 8
      i32.add
      local.get 0
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 1
      i32.load8_u offset=12
      local.get 1
      i32.load offset=8
      i32.const 3
      i32.eq
      i32.and
    else
      i32.const 1
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1212
  (func $fn_1212 (type 2) (param i32 i32)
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
        i32.atomic.rmw.add offset=4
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
      block  ;; label = @2
        local.get 2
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
      i32.load offset=8
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.load offset=8
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=8
      block  ;; label = @2
        local.get 2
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
      i32.load offset=12
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.load offset=12
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=12
      block  ;; label = @2
        local.get 2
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
      i32.load offset=16
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.load offset=16
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=16
      block  ;; label = @2
        local.get 2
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
      i32.load offset=20
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.load offset=20
      local.set 2
      local.get 0
      local.get 3
      i32.store offset=20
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
    v128.load offset=24 align=4
    v128.store offset=24 align=4
    local.get 0
    local.get 1
    i32.load offset=48
    i32.store offset=48
    local.get 0
    local.get 1
    i64.load offset=40 align=4
    i64.store offset=40 align=4)
  ;; Function 1213
  (func $fn_1213 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=172
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=168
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
    i32.load8_u offset=176
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=168
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=152
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=148
      local.tee 2
      local.get 1
      i32.const 144
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=76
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
        i32.const 144
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=156
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=148
      call $free_if_nonzero_208
    end)
  ;; Function 1214
  ;; Public source: skif::FilterResult::Builder::Builder(skif::Context const&) | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_1214 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.store
    local.get 0
    i64.const 8589934592
    i64.store offset=152 align=4
    local.get 0
    i64.const 17179869184
    i64.store offset=172 align=4
    local.get 0
    local.get 0
    i32.const 4
    i32.add
    i32.store offset=148
    local.get 0
    local.get 0
    i32.const 160
    i32.add
    i32.store offset=168
    local.get 0)
  ;; Function 1215
  ;; Public source: SkBlockAllocator::releaseBlock(SkBlockAllocator::Block*) | src/core/SkBlockAllocator.cpp | match: exact
  (func $fn_1215 (type 2) (param i32 i32)
    (local i32 i32 i64 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      local.get 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i64.const 24
        i64.store offset=12 align=4
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 2
      local.get 1
      i32.load
      local.tee 3
      i32.store
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.store
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=8
          local.get 1
          i32.load offset=8
          i32.ge_s
          br_if 1 (;@2;)
          local.get 2
          call $free
        end
        local.get 1
        i32.const -1
        i32.store offset=12
        local.get 0
        local.get 1
        i32.store offset=20
        br 1 (;@1;)
      end
      local.get 1
      call $free
    end
    block  ;; label = @1
      local.get 0
      i64.load offset=8
      local.tee 4
      i64.const 8388607
      i64.and
      i64.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=6
      i32.const 3
      i32.and
      local.tee 1
      i32.const 2
      i32.ne
      local.get 4
      i64.const 23
      i64.shr_u
      local.tee 5
      i32.wrap_i64
      i32.const 8388607
      i32.and
      local.tee 2
      i32.const 1
      i32.le_u
      i32.and
      br_if 0 (;@1;)
      local.get 0
      block (result i64)  ;; label = @2
        local.get 5
        local.get 4
        i64.sub
        local.tee 5
        i64.const 23
        i64.shl
        i64.const 70368735789056
        i64.and
        local.get 4
        i64.const -70368735789057
        i64.and
        i64.or
        local.get 1
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 4
        i64.const -70368744177664
        i64.and
        local.tee 6
        local.get 4
        i64.const 23
        i64.shl
        i64.const 70368735789056
        i64.and
        local.get 5
        i64.const 8388607
        i64.and
        i64.or
        i64.or
        local.get 1
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 2
        i32.const 1
        i32.shr_u
        i64.extend_i32_u
        local.tee 4
        i64.const 23
        i64.shl
        local.get 6
        i64.or
        local.get 4
        i64.or
      end
      i64.store offset=8
    end)
  ;; Function 1216
  ;; Direct call path from pencil_image_filter_make_blend
  ;; Direct callers in the API: pencil_image_filter_make_blend
  (func $via_image_filter_make_blend_1216 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 5
    i32.const 60
    i32.add
    local.tee 6
    local.get 1
    call $fn_821
    local.get 2
    i32.load
    local.set 1
    local.get 2
    i32.const 0
    i32.store
    local.get 5
    local.get 1
    i32.store offset=56
    local.get 3
    i32.load
    local.set 1
    local.get 3
    i32.const 0
    i32.store
    local.get 5
    i32.const 0
    i32.store8 offset=48
    local.get 5
    local.get 5
    i64.load offset=40 align=4
    i64.store offset=16
    local.get 5
    local.get 5
    i32.load offset=48
    i32.store offset=24
    local.get 5
    i32.const 0
    i32.store8 offset=32
    local.get 5
    local.get 1
    i32.store offset=52
    local.get 5
    local.get 5
    i64.load offset=32 align=4
    i64.store offset=8
    local.get 0
    local.get 6
    local.get 5
    i32.const 56
    i32.add
    local.get 5
    i32.const 52
    i32.add
    local.get 4
    local.get 5
    i32.const 8
    i32.add
    i32.const 0
    call $via_image_filter_make_blend_3344
    block  ;; label = @1
      local.get 5
      i32.load offset=52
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
      local.get 5
      i32.load offset=56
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
      local.get 5
      i32.load offset=60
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
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1217
  ;; Public source: hb_subset_input_glyph_set | third_party/externals/harfbuzz/src/hb-subset-input.cc | match: likely
  ;; Initial table slot: 68, 2963, 4114, 4127, 4841, 4847, 7197, 9009, 9131
  (func $fn_1217 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=12)
  ;; Function 1218
  ;; Public source: GrShape::operator=(GrShape const&) | src/gpu/ganesh/geometry/GrShape.cpp | match: close
  (func $fn_1218 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load8_u offset=52
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;) 6 (;@2;) 7 (;@1;)
                  end
                  local.get 0
                  i32.load8_u offset=52
                  i32.const 4
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 0
                    i32.load8_u offset=4
                    i32.const 1
                    i32.shr_u
                    i32.const 1
                    i32.and
                    i32.store8 offset=55
                    local.get 0
                    call $fn_217
                    drop
                  end
                  local.get 0
                  i32.const 65536
                  i32.store offset=52
                  br 6 (;@1;)
                end
                local.get 0
                i32.load8_u offset=52
                i32.const 4
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load8_u offset=4
                  i32.const 1
                  i32.shr_u
                  i32.const 1
                  i32.and
                  i32.store8 offset=55
                  local.get 0
                  call $fn_217
                  drop
                end
                local.get 0
                i32.const 65537
                i32.store offset=52
                local.get 0
                local.get 1
                i64.load align=4
                i64.store align=4
                br 5 (;@1;)
              end
              local.get 0
              i32.load8_u offset=52
              i32.const 4
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load8_u offset=4
                i32.const 1
                i32.shr_u
                i32.const 1
                i32.and
                i32.store8 offset=55
                local.get 0
                call $fn_217
                drop
              end
              local.get 0
              i32.const 65538
              i32.store offset=52
              local.get 0
              local.get 1
              v128.load align=4
              v128.store align=4
              br 4 (;@1;)
            end
            local.get 0
            i32.load8_u offset=52
            i32.const 4
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load8_u offset=4
              i32.const 1
              i32.shr_u
              i32.const 1
              i32.and
              i32.store8 offset=55
              local.get 0
              call $fn_217
              drop
            end
            local.get 0
            i32.const 65539
            i32.store offset=52
            local.get 0
            local.get 1
            v128.load align=4
            v128.store align=4
            local.get 0
            local.get 1
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 0
            local.get 1
            v128.load offset=32 align=4
            v128.store offset=32 align=4
            local.get 0
            local.get 1
            i32.load offset=48
            i32.store offset=48
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=52
            i32.const 4
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_731
              br 1 (;@4;)
            end
            local.get 0
            i32.const 4
            i32.store8 offset=52
            local.get 1
            i32.load
            local.tee 2
            if  ;; label = @5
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
            i32.store16 offset=4
          end
          local.get 0
          i32.const 256
          i32.store16 offset=53 align=1
          local.get 0
          local.get 1
          i32.load8_u offset=4
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=55
          br 2 (;@1;)
        end
        local.get 0
        i32.load8_u offset=52
        i32.const 4
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load8_u offset=4
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=55
          local.get 0
          call $fn_217
          drop
        end
        local.get 0
        i32.const 65541
        i32.store offset=52
        local.get 0
        local.get 1
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 1
        v128.load offset=8 align=4
        v128.store offset=8 align=4
        local.get 0
        local.get 1
        i32.load8_u offset=24
        i32.store8 offset=24
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=55
        local.get 0
        call $fn_217
        drop
      end
      local.get 0
      i32.const 65542
      i32.store offset=52
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
    end
    local.get 0
    local.get 1
    i32.load8_u offset=53
    i32.store8 offset=53
    local.get 0
    local.get 1
    i32.load8_u offset=54
    i32.store8 offset=54
    local.get 0
    local.get 1
    i32.load8_u offset=55
    i32.store8 offset=55)
  ;; Function 1219
  ;; Public source: unsigned int std::__2::__sort3[abi:nn190106]<std::__2::_ClassicAlgPolicy, SkSL::Transform::(anonymous namespace)::BuiltinVariableScanner::sortNewElements()::'lambda'(SkSL::ProgramElement const*, SkSL::ProgramElement const*)&, SkSL::ProgramElement const**>(SkSL::ProgramElement const**, SkSL::ProgramElement const**, SkSL::ProgramElement const**, SkSL::Transform::(anonymous namespace)::BuiltinVariableScanner::sortNewElements()::'lambda'(SkSL::ProgramElement const*, SkSL::ProgramElement const*)&) | src/sksl/transform/SkSLFindAndDeclareBuiltinVariables.cpp | match: exact
  (func $fn_1219 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 4
            i32.load offset=8
            local.tee 3
            local.get 0
            i32.load
            local.tee 5
            i32.load offset=8
            local.tee 7
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 7
              i32.ge_s
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const 3
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 6 (;@2;)
                  end
                  local.get 4
                  i32.load offset=12
                  i32.load offset=12
                  i64.load offset=12 align=4
                  local.tee 9
                  i32.wrap_i64
                  local.get 5
                  i32.load offset=12
                  i32.load offset=12
                  i64.load offset=12 align=4
                  local.tee 10
                  i32.wrap_i64
                  local.get 10
                  i64.const 32
                  i64.shr_u
                  local.tee 10
                  i32.wrap_i64
                  local.tee 6
                  local.get 9
                  i64.const 32
                  i64.shr_u
                  local.tee 9
                  i32.wrap_i64
                  local.tee 8
                  local.get 6
                  local.get 8
                  i32.lt_u
                  select
                  call $fn_219
                  local.tee 6
                  br_if 1 (;@6;)
                  local.get 9
                  local.get 10
                  i64.ge_u
                  br_if 4 (;@3;)
                  br 3 (;@4;)
                end
                local.get 4
                i32.load offset=12
                i64.load offset=12 align=4
                local.tee 9
                i32.wrap_i64
                local.get 5
                i32.load offset=12
                i64.load offset=12 align=4
                local.tee 10
                i32.wrap_i64
                local.get 10
                i64.const 32
                i64.shr_u
                local.tee 10
                i32.wrap_i64
                local.tee 6
                local.get 9
                i64.const 32
                i64.shr_u
                local.tee 9
                i32.wrap_i64
                local.tee 8
                local.get 6
                local.get 8
                i32.lt_u
                select
                call $fn_219
                local.tee 6
                br_if 1 (;@5;)
                local.get 9
                local.get 10
                i64.ge_u
                br_if 3 (;@3;)
                br 2 (;@4;)
              end
              local.get 6
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 6
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                local.get 2
                i32.load
                local.tee 6
                i32.load offset=8
                local.tee 8
                i32.ne
                if  ;; label = @7
                  local.get 3
                  local.get 8
                  i32.gt_s
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.const 3
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 8 (;@2;)
                      end
                      local.get 6
                      i32.load offset=12
                      i32.load offset=12
                      i64.load offset=12 align=4
                      local.tee 9
                      i32.wrap_i64
                      local.get 4
                      i32.load offset=12
                      i32.load offset=12
                      i64.load offset=12 align=4
                      local.tee 10
                      i32.wrap_i64
                      local.get 10
                      i64.const 32
                      i64.shr_u
                      local.tee 10
                      i32.wrap_i64
                      local.tee 3
                      local.get 9
                      i64.const 32
                      i64.shr_u
                      local.tee 9
                      i32.wrap_i64
                      local.tee 8
                      local.get 3
                      local.get 8
                      i32.lt_u
                      select
                      call $fn_219
                      local.tee 3
                      br_if 1 (;@8;)
                      local.get 9
                      local.get 10
                      i64.lt_u
                      br_if 4 (;@5;)
                      br 3 (;@6;)
                    end
                    local.get 6
                    i32.load offset=12
                    i64.load offset=12 align=4
                    local.tee 9
                    i32.wrap_i64
                    local.get 4
                    i32.load offset=12
                    i64.load offset=12 align=4
                    local.tee 10
                    i32.wrap_i64
                    local.get 10
                    i64.const 32
                    i64.shr_u
                    local.tee 10
                    i32.wrap_i64
                    local.tee 3
                    local.get 9
                    i64.const 32
                    i64.shr_u
                    local.tee 9
                    i32.wrap_i64
                    local.tee 8
                    local.get 3
                    local.get 8
                    i32.lt_u
                    select
                    call $fn_219
                    local.tee 3
                    br_if 1 (;@7;)
                    local.get 9
                    local.get 10
                    i64.lt_u
                    br_if 3 (;@5;)
                    br 2 (;@6;)
                  end
                  local.get 3
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 3
                i32.const 0
                i32.lt_s
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 4
              i32.store
              local.get 1
              local.get 5
              i32.store
              block  ;; label = @6
                local.get 7
                local.get 2
                i32.load
                local.tee 0
                i32.load offset=8
                local.tee 4
                i32.ne
                if  ;; label = @7
                  local.get 4
                  local.get 7
                  i32.lt_s
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i32.const 3
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 7 (;@2;)
                    end
                    local.get 0
                    i32.load offset=12
                    i32.load offset=12
                    i64.load offset=12 align=4
                    local.tee 9
                    i32.wrap_i64
                    local.get 5
                    i32.load offset=12
                    i32.load offset=12
                    i64.load offset=12 align=4
                    local.tee 10
                    i32.wrap_i64
                    local.get 10
                    i64.const 32
                    i64.shr_u
                    local.tee 10
                    i32.wrap_i64
                    local.tee 4
                    local.get 9
                    i64.const 32
                    i64.shr_u
                    local.tee 9
                    i32.wrap_i64
                    local.tee 3
                    local.get 3
                    local.get 4
                    i32.gt_u
                    select
                    call $fn_219
                    local.tee 4
                    br_if 1 (;@7;)
                    local.get 9
                    local.get 10
                    i64.lt_u
                    br_if 2 (;@6;)
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load offset=12
                  i64.load offset=12 align=4
                  local.tee 9
                  i32.wrap_i64
                  local.get 5
                  i32.load offset=12
                  i64.load offset=12 align=4
                  local.tee 10
                  i32.wrap_i64
                  local.get 10
                  i64.const 32
                  i64.shr_u
                  local.tee 10
                  i32.wrap_i64
                  local.tee 4
                  local.get 9
                  i64.const 32
                  i64.shr_u
                  local.tee 9
                  i32.wrap_i64
                  local.tee 3
                  local.get 3
                  local.get 4
                  i32.gt_u
                  select
                  call $fn_219
                  local.tee 4
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    local.get 10
                    i64.lt_u
                    br_if 2 (;@6;)
                    br 7 (;@1;)
                  end
                  local.get 4
                  i32.const 0
                  i32.lt_s
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                local.get 4
                i32.const 0
                i32.ge_s
                br_if 5 (;@1;)
              end
              local.get 1
              local.get 0
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            local.get 6
            i32.store
          end
          local.get 2
          local.get 5
          i32.store
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 3
          local.get 2
          i32.load
          local.tee 5
          i32.load offset=8
          local.tee 7
          i32.ne
          if  ;; label = @4
            local.get 3
            local.get 7
            i32.gt_s
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 3
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 4 (;@2;)
              end
              local.get 5
              i32.load offset=12
              i32.load offset=12
              i64.load offset=12 align=4
              local.tee 9
              i32.wrap_i64
              local.get 4
              i32.load offset=12
              i32.load offset=12
              i64.load offset=12 align=4
              local.tee 10
              i32.wrap_i64
              local.get 10
              i64.const 32
              i64.shr_u
              local.tee 10
              i32.wrap_i64
              local.tee 3
              local.get 9
              i64.const 32
              i64.shr_u
              local.tee 9
              i32.wrap_i64
              local.tee 7
              local.get 3
              local.get 7
              i32.lt_u
              select
              call $fn_219
              local.tee 3
              br_if 1 (;@4;)
              local.get 9
              local.get 10
              i64.lt_u
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 5
            i32.load offset=12
            i64.load offset=12 align=4
            local.tee 9
            i32.wrap_i64
            local.get 4
            i32.load offset=12
            i64.load offset=12 align=4
            local.tee 10
            i32.wrap_i64
            local.get 10
            i64.const 32
            i64.shr_u
            local.tee 10
            i32.wrap_i64
            local.tee 3
            local.get 9
            i64.const 32
            i64.shr_u
            local.tee 9
            i32.wrap_i64
            local.tee 7
            local.get 3
            local.get 7
            i32.lt_u
            select
            call $fn_219
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 9
              local.get 10
              i64.lt_u
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 3
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 3
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
        end
        local.get 1
        local.get 5
        i32.store
        local.get 2
        local.get 4
        i32.store
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 2
          i32.load offset=8
          local.tee 3
          local.get 0
          i32.load
          local.tee 4
          i32.load offset=8
          local.tee 5
          i32.ne
          if  ;; label = @4
            local.get 3
            local.get 5
            i32.lt_s
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 3
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 4 (;@2;)
              end
              local.get 2
              i32.load offset=12
              i32.load offset=12
              i64.load offset=12 align=4
              local.tee 9
              i32.wrap_i64
              local.get 4
              i32.load offset=12
              i32.load offset=12
              i64.load offset=12 align=4
              local.tee 10
              i32.wrap_i64
              local.get 10
              i64.const 32
              i64.shr_u
              local.tee 10
              i32.wrap_i64
              local.tee 3
              local.get 9
              i64.const 32
              i64.shr_u
              local.tee 9
              i32.wrap_i64
              local.tee 5
              local.get 3
              local.get 5
              i32.lt_u
              select
              call $fn_219
              local.tee 3
              br_if 1 (;@4;)
              local.get 9
              local.get 10
              i64.lt_u
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 2
            i32.load offset=12
            i64.load offset=12 align=4
            local.tee 9
            i32.wrap_i64
            local.get 4
            i32.load offset=12
            i64.load offset=12 align=4
            local.tee 10
            i32.wrap_i64
            local.get 10
            i64.const 32
            i64.shr_u
            local.tee 10
            i32.wrap_i64
            local.tee 3
            local.get 9
            i64.const 32
            i64.shr_u
            local.tee 9
            i32.wrap_i64
            local.tee 5
            local.get 3
            local.get 5
            i32.lt_u
            select
            call $fn_219
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 9
              local.get 10
              i64.lt_u
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 3
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 3
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 2
        i32.store
        local.get 1
        local.get 4
        i32.store
        return
      end
      unreachable
    end)
  ;; Function 1220
  ;; Public source: unsigned int std::__2::__sort3[abi:nn190106]<std::__2::_ClassicAlgPolicy, SkSL::Transform::FindAndDeclareBuiltinFunctions(SkSL::Program&)::$_0&, SkSL::FunctionDefinition const**>(SkSL::FunctionDefinition const**, SkSL::FunctionDefinition const**, SkSL::FunctionDefinition const**, SkSL::Transform::FindAndDeclareBuiltinFunctions(SkSL::Program&)::$_0&) | src/sksl/transform/SkSLFindAndDeclareBuiltinFunctions.cpp | match: exact
  (func $fn_1220 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 1
    i32.load
    i32.load offset=12
    local.get 0
    i32.load
    i32.load offset=12
    call $fn_521
    local.set 3
    local.get 2
    i32.load
    i32.load offset=12
    local.get 1
    i32.load
    i32.load offset=12
    call $fn_521
    local.set 4
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.set 3
        local.get 1
        local.get 2
        i32.load
        i32.store
        local.get 2
        local.get 3
        i32.store
        local.get 1
        i32.load
        i32.load offset=12
        local.get 0
        i32.load
        i32.load offset=12
        call $fn_521
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.set 2
        local.get 0
        local.get 1
        i32.load
        i32.store
        local.get 1
        local.get 2
        i32.store
        return
      end
      local.get 0
      i32.load
      local.set 3
      local.get 4
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.load
        i32.store
        local.get 2
        local.get 3
        i32.store
        return
      end
      local.get 0
      local.get 1
      i32.load
      i32.store
      local.get 1
      local.get 3
      i32.store
      local.get 2
      i32.load
      i32.load offset=12
      local.get 3
      i32.load offset=12
      call $fn_521
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.set 0
      local.get 1
      local.get 2
      i32.load
      i32.store
      local.get 2
      local.get 0
      i32.store
    end)
  ;; Function 1221
  ;; Public source: SkSL::Program::~Program() | src/sksl/ir/SkSLProgram.cpp | match: likely
  (func $fn_1221 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 2
    if  ;; label = @1
      i32.const 1024
      local.get 2
      i32.load
      i32.store
    end
    local.get 0
    i32.load offset=28
    local.tee 4
    local.get 0
    i32.load offset=32
    local.tee 3
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 3
        i32.load
        local.set 1
        local.get 3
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
        local.get 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 4
    i32.store offset=32
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    block  ;; label = @1
      local.get 1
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
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.const 1
          i32.sub
          i32.store offset=8
          local.get 3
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
    i32.load offset=20
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_646
      call $free
    end
    local.get 2
    if  ;; label = @1
      i32.const 1024
      i32.const 0
      i32.store
    end
    local.get 0
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=44
      local.get 0
      i32.load offset=48
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=28
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.set 2
      local.get 0
      i32.load offset=32
      local.tee 3
      local.get 1
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 4
          i32.sub
          local.tee 3
          i32.load
          local.set 2
          local.get 3
          i32.const 0
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=28
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=32
      local.get 0
      i32.load offset=36
      drop
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_2566
      call $free
    end
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_646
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
      call $fn_3385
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
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    i32.load
    local.set 1
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        drop
        local.get 1
        i32.load
        call $free
      end
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 1222
  ;; Public source: SkSL::Parser::assignmentExpression() | src/sksl/SkSLParser.cpp | match: close
  ;; Initial table slot: 2602
  (func $fn_1222 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 0
    i32.store offset=16
    local.get 6
    local.get 0
    i32.store offset=12
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=16
    local.get 3
    local.get 0
    i32.store offset=12
    local.get 3
    local.get 0
    call $fn_5363
    local.tee 2
    i32.store offset=8
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=88
          local.tee 2
          i32.const 93
          i32.eq
          if (result i32)  ;; label = @4
            loop  ;; label = @5
              local.get 3
              i32.const 20
              i32.add
              local.get 0
              call $fn_279
              local.get 3
              i32.load offset=20
              i32.const 89
              i32.sub
              i32.const 3
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 3
            i64.load offset=20 align=4
            i64.store offset=88 align=4
            local.get 0
            local.get 3
            i32.load offset=28
            i32.store offset=96
            local.get 0
            i32.load offset=88
          else
            local.get 2
          end
          i32.const 65
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.const 0
          i32.store offset=24
          local.get 3
          i32.const 2603
          i32.store offset=20
          local.get 3
          local.get 3
          i64.load offset=20 align=4
          i64.store
          local.get 0
          local.get 3
          i32.const 12
          i32.add
          i32.const 9
          local.get 3
          local.get 3
          i32.const 8
          i32.add
          call $fn_917
          br_if 0 (;@3;)
        end
        local.get 3
        i32.load offset=8
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=8
      local.set 8
    end
    local.get 3
    i32.load offset=12
    local.tee 2
    local.get 2
    i32.load offset=84
    local.get 3
    i32.load offset=16
    i32.sub
    i32.store offset=84
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 8
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=88
        local.tee 3
        i32.const 93
        i32.ne
        local.get 3
        i32.const 69
        i32.ne
        i32.and
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 5
          i32.const 32
          i32.add
          local.get 0
          call $fn_279
          local.get 5
          i32.load offset=32
          local.tee 3
          i32.const 89
          i32.sub
          i32.const 3
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const 69
        i32.ne
        if  ;; label = @3
          local.get 0
          local.get 5
          i64.load offset=32
          i64.store offset=88 align=4
          local.get 0
          local.get 5
          i32.load offset=40
          i32.store offset=96
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load offset=84
        local.tee 3
        i32.const 1
        i32.add
        i32.store offset=84
        block  ;; label = @3
          local.get 3
          i32.const 50
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.load offset=88
            i32.const 93
            i32.eq
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                i32.const 32
                i32.add
                local.get 0
                call $fn_279
                local.get 5
                i32.load offset=32
                i32.const 89
                i32.sub
                i32.const 3
                i32.lt_u
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 5
              i64.load offset=32 align=4
              i64.store offset=88 align=4
              local.get 0
              local.get 5
              i32.load offset=40
              i32.store offset=96
            end
            local.get 0
            i32.load offset=92
            local.tee 3
            i32.const 0
            i32.lt_s
            if (result i32)  ;; label = @5
              i32.const 16777215
            else
              local.get 3
              i32.const 16777215
              i32.and
              i32.const 255
              local.get 0
              i32.load offset=96
              local.tee 3
              local.get 3
              i32.const 255
              i32.ge_s
              select
              i32.const 24
              i32.shl
              i32.or
            end
            local.set 3
            local.get 0
            i32.load
            i32.load offset=20
            i32.load offset=8
            local.get 5
            i32.const 24
            i32.store offset=36
            local.get 5
            i32.const 54443
            i32.store offset=32
            local.get 5
            local.get 3
            i32.store offset=44
            local.get 5
            local.get 3
            i32.store offset=24
            local.get 5
            local.get 5
            i64.load offset=32 align=4
            i64.store offset=16
            local.get 5
            i32.const 24
            i32.add
            local.get 5
            i32.const 16
            i32.add
            call $fn_233
            local.get 0
            i32.const 1
            i32.store8 offset=52
            br 1 (;@3;)
          end
          local.get 0
          call $fn_864
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.const 70
            i32.const 112318
            i32.const 0
            call $fn_328
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            call $fn_1222
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 8
              i32.const 16777215
              i32.and
              local.tee 1
              i32.const 16777215
              i32.eq
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=4
              local.tee 4
              i32.const 16777215
              i32.and
              i32.const 16777215
              i32.eq
              br_if 0 (;@5;)
              i32.const 255
              local.get 4
              i32.const 24
              i32.shr_u
              local.get 8
              i32.const 8
              i32.shl
              i32.const 8
              i32.shr_s
              i32.sub
              local.get 4
              i32.const 8
              i32.shl
              i32.const 8
              i32.shr_s
              i32.add
              local.tee 8
              local.get 8
              i32.const 255
              i32.ge_s
              select
              i32.const 24
              i32.shl
              local.get 1
              i32.or
              local.set 8
            end
            local.get 0
            i32.load
            i32.load offset=20
            local.set 4
            local.get 5
            local.get 8
            i32.store offset=12
            local.get 5
            local.get 8
            i32.store offset=28
            i32.const -1
            local.set 12
            global.get 0
            i32.const 224
            i32.sub
            local.tee 1
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load
                      i32.load offset=96
                      local.get 2
                      local.get 4
                      call $fn_688
                      local.tee 11
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 11
                        i32.const 0
                        local.set 2
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 2
                          br 5 (;@6;)
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=12
                            local.tee 2
                            local.get 2
                            i32.load
                            i32.load offset=40
                            call_indirect (type 1)
                            i32.load8_u offset=28
                            local.tee 2
                            i32.const 15
                            i32.gt_u
                            br_if 0 (;@12;)
                            i32.const 1
                            local.get 2
                            i32.shl
                            i32.const 58562
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 4
                            i32.load offset=8
                            local.get 1
                            local.get 5
                            i32.load offset=12
                            i32.store offset=220
                            local.get 3
                            i32.load offset=12
                            local.tee 2
                            local.get 2
                            i32.load
                            i32.load offset=100
                            call_indirect (type 1)
                            i64.load offset=12 align=4
                            local.tee 14
                            i64.const 9223372002495037440
                            i64.ge_u
                            br_if 1 (;@11;)
                            local.get 14
                            i64.const 32
                            i64.shr_u
                            local.tee 15
                            i32.wrap_i64
                            local.set 4
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 14
                                i64.const 47244640256
                                i64.ge_u
                                if  ;; label = @15
                                  local.get 4
                                  i32.const 7
                                  i32.or
                                  local.tee 10
                                  i32.const 1
                                  i32.add
                                  call $allocate_or_abort_207
                                  local.set 2
                                  local.get 1
                                  local.get 10
                                  i32.const 2147483647
                                  i32.sub
                                  i32.store offset=176
                                  local.get 1
                                  local.get 2
                                  i32.store offset=168
                                  local.get 1
                                  local.get 4
                                  i32.store offset=172
                                  br 1 (;@14;)
                                end
                                local.get 1
                                local.get 15
                                i64.store8 offset=179
                                local.get 1
                                i32.const 168
                                i32.add
                                local.set 2
                                local.get 14
                                i64.const 4294967296
                                i64.lt_u
                                br_if 1 (;@13;)
                              end
                              local.get 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 14
                              i32.wrap_i64
                              local.get 4
                              memory.copy
                            end
                            local.get 2
                            local.get 4
                            i32.add
                            i32.const 0
                            i32.store8
                            local.get 1
                            local.get 1
                            i32.const 168
                            i32.add
                            i32.const 113465
                            i32.const 35
                            call $fn_260
                            local.tee 2
                            i32.load offset=8
                            i32.store offset=192
                            local.get 1
                            local.get 2
                            i64.load align=4
                            i64.store offset=184
                            local.get 2
                            i64.const 0
                            i64.store align=4
                            local.get 2
                            i32.const 0
                            i32.store offset=8
                            local.get 1
                            local.get 1
                            i32.const 184
                            i32.add
                            i32.const 64630
                            i32.const 16
                            call $fn_212
                            local.tee 2
                            i32.load offset=8
                            i32.store offset=208
                            local.get 1
                            local.get 2
                            i64.load align=4
                            i64.store offset=200
                            local.get 2
                            i64.const 0
                            i64.store align=4
                            local.get 2
                            i32.const 0
                            i32.store offset=8
                            local.get 1
                            local.get 1
                            i32.load offset=204
                            local.get 1
                            i32.load8_s offset=211
                            local.tee 2
                            local.get 2
                            i32.const 0
                            i32.lt_s
                            local.tee 2
                            select
                            i32.store offset=216
                            local.get 1
                            local.get 1
                            i32.load offset=200
                            local.get 1
                            i32.const 200
                            i32.add
                            local.get 2
                            select
                            i32.store offset=212
                            local.get 1
                            local.get 1
                            i32.load offset=220
                            i32.store offset=68
                            local.get 1
                            local.get 1
                            i64.load offset=212 align=4
                            i64.store offset=56
                            local.get 1
                            i32.const 68
                            i32.add
                            local.get 1
                            i32.const 56
                            i32.add
                            call $fn_233
                            local.get 1
                            i32.load8_s offset=211
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=208
                              drop
                              local.get 1
                              i32.load offset=200
                              call $free
                            end
                            local.get 1
                            i32.load8_s offset=195
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=192
                              drop
                              local.get 1
                              i32.load offset=184
                              call $free
                            end
                            local.get 1
                            i32.load8_s offset=179
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=176
                              drop
                              local.get 1
                              i32.load offset=168
                              call $free
                            end
                            i32.const 0
                            local.set 2
                            br 4 (;@8;)
                          end
                          local.get 1
                          i32.const 16
                          i32.store8 offset=155
                          block  ;; label = @12
                            local.get 1
                            i32.const 155
                            i32.add
                            local.get 4
                            local.get 3
                            i32.load offset=12
                            local.get 7
                            i32.load offset=12
                            local.get 1
                            i32.const 164
                            i32.add
                            local.get 1
                            i32.const 160
                            i32.add
                            local.get 1
                            i32.const 156
                            i32.add
                            call $fn_1529
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=164
                              local.tee 2
                              local.get 1
                              i32.load offset=160
                              local.get 2
                              i32.load
                              i32.load offset=28
                              call_indirect (type 3)
                              br_if 1 (;@12;)
                            end
                            block  ;; label = @13
                              local.get 3
                              i32.load offset=4
                              local.tee 2
                              i32.const 16777215
                              i32.and
                              local.tee 10
                              i32.const 16777215
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 7
                              i32.load offset=4
                              local.tee 9
                              i32.const 16777215
                              i32.and
                              i32.const 16777215
                              i32.eq
                              br_if 0 (;@13;)
                              i32.const 255
                              local.get 9
                              i32.const 8
                              i32.shl
                              i32.const 8
                              i32.shr_s
                              local.get 9
                              i32.const 24
                              i32.shr_u
                              i32.add
                              local.get 2
                              i32.const 8
                              i32.shl
                              i32.const 8
                              i32.shr_s
                              i32.sub
                              local.tee 2
                              local.get 2
                              i32.const 255
                              i32.ge_s
                              select
                              i32.const 24
                              i32.shl
                              local.get 10
                              i32.or
                              local.set 2
                            end
                            local.get 4
                            i32.load offset=8
                            local.set 9
                            local.get 3
                            i32.load offset=12
                            local.tee 4
                            i32.load8_u offset=28
                            i32.const 12
                            i32.eq
                            if  ;; label = @13
                              local.get 1
                              i32.const 48
                              i32.store offset=144
                              local.get 1
                              i32.const 64598
                              i32.store offset=140
                              local.get 1
                              local.get 2
                              i32.store offset=148
                              local.get 1
                              local.get 2
                              i32.store offset=36
                              local.get 1
                              local.get 1
                              i64.load offset=140 align=4
                              i64.store offset=24
                              local.get 9
                              local.get 1
                              i32.const 36
                              i32.add
                              local.get 1
                              i32.const 24
                              i32.add
                              call $fn_233
                              i32.const 0
                              local.set 2
                              br 4 (;@9;)
                            end
                            local.get 1
                            local.get 2
                            i32.store offset=136
                            local.get 4
                            local.get 4
                            i32.load
                            i32.load offset=100
                            call_indirect (type 1)
                            i64.load offset=12 align=4
                            local.tee 14
                            i64.const 9223372002495037440
                            i64.ge_u
                            br_if 1 (;@11;)
                            local.get 14
                            i64.const 32
                            i64.shr_u
                            local.tee 15
                            i32.wrap_i64
                            local.set 4
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 14
                                i64.const 47244640256
                                i64.ge_u
                                if  ;; label = @15
                                  local.get 4
                                  i32.const 7
                                  i32.or
                                  local.tee 10
                                  i32.const 1
                                  i32.add
                                  call $allocate_or_abort_207
                                  local.set 2
                                  local.get 1
                                  local.get 10
                                  i32.const 2147483647
                                  i32.sub
                                  i32.store offset=108
                                  local.get 1
                                  local.get 2
                                  i32.store offset=100
                                  local.get 1
                                  local.get 4
                                  i32.store offset=104
                                  br 1 (;@14;)
                                end
                                local.get 1
                                local.get 15
                                i64.store8 offset=111
                                local.get 1
                                i32.const 100
                                i32.add
                                local.set 2
                                local.get 14
                                i64.const 4294967296
                                i64.lt_u
                                br_if 1 (;@13;)
                              end
                              local.get 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 14
                              i32.wrap_i64
                              local.get 4
                              memory.copy
                            end
                            local.get 2
                            local.get 4
                            i32.add
                            i32.const 0
                            i32.store8
                            local.get 1
                            local.get 1
                            i32.const 100
                            i32.add
                            i32.const 113935
                            i32.const 35
                            call $fn_260
                            local.tee 2
                            i32.load offset=8
                            i32.store offset=120
                            local.get 1
                            local.get 2
                            i64.load align=4
                            i64.store offset=112
                            local.get 2
                            i64.const 0
                            i64.store align=4
                            local.get 2
                            i32.const 0
                            i32.store offset=8
                            local.get 1
                            local.get 1
                            i32.const 112
                            i32.add
                            i32.const 113988
                            i32.const 4
                            call $fn_212
                            local.tee 2
                            i32.load offset=8
                            i32.store offset=176
                            local.get 1
                            local.get 2
                            i64.load align=4
                            i64.store offset=168
                            local.get 2
                            i64.const 0
                            i64.store align=4
                            local.get 2
                            i32.const 0
                            i32.store offset=8
                            local.get 7
                            i32.load offset=12
                            local.tee 2
                            local.get 2
                            i32.load
                            i32.load offset=100
                            call_indirect (type 1)
                            i64.load offset=12 align=4
                            local.tee 14
                            i64.const 9223372002495037440
                            i64.ge_u
                            br_if 1 (;@11;)
                            local.get 14
                            i64.const 32
                            i64.shr_u
                            local.tee 15
                            i32.wrap_i64
                            local.set 4
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 14
                                i64.const 47244640256
                                i64.ge_u
                                if  ;; label = @15
                                  local.get 4
                                  i32.const 7
                                  i32.or
                                  local.tee 10
                                  i32.const 1
                                  i32.add
                                  call $allocate_or_abort_207
                                  local.set 2
                                  local.get 1
                                  local.get 10
                                  i32.const 2147483647
                                  i32.sub
                                  i32.store offset=96
                                  local.get 1
                                  local.get 2
                                  i32.store offset=88
                                  local.get 1
                                  local.get 4
                                  i32.store offset=92
                                  br 1 (;@14;)
                                end
                                local.get 1
                                local.get 15
                                i64.store8 offset=99
                                local.get 1
                                i32.const 88
                                i32.add
                                local.set 2
                                local.get 14
                                i64.const 4294967296
                                i64.lt_u
                                br_if 1 (;@13;)
                              end
                              local.get 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 14
                              i32.wrap_i64
                              local.get 4
                              memory.copy
                            end
                            local.get 2
                            local.get 4
                            i32.add
                            i32.const 0
                            i32.store8
                            local.get 1
                            local.get 1
                            i32.const 168
                            i32.add
                            local.get 1
                            i32.load offset=88
                            local.get 1
                            i32.const 88
                            i32.add
                            local.get 1
                            i32.load8_s offset=99
                            local.tee 2
                            i32.const 0
                            i32.lt_s
                            local.tee 4
                            select
                            local.get 1
                            i32.load offset=92
                            local.get 2
                            local.get 4
                            select
                            call $fn_212
                            local.tee 2
                            i32.load offset=8
                            i32.store offset=192
                            local.get 1
                            local.get 2
                            i64.load align=4
                            i64.store offset=184
                            local.get 2
                            i64.const 0
                            i64.store align=4
                            local.get 2
                            i32.const 0
                            i32.store offset=8
                            local.get 1
                            local.get 1
                            i32.const 184
                            i32.add
                            i32.const 113991
                            i32.const 1
                            call $fn_212
                            local.tee 2
                            i32.load offset=8
                            i32.store offset=208
                            local.get 1
                            local.get 2
                            i64.load align=4
                            i64.store offset=200
                            local.get 2
                            i64.const 0
                            i64.store align=4
                            local.get 2
                            i32.const 0
                            i32.store offset=8
                            local.get 1
                            local.get 1
                            i32.load offset=204
                            local.get 1
                            i32.load8_s offset=211
                            local.tee 2
                            local.get 2
                            i32.const 0
                            i32.lt_s
                            local.tee 2
                            select
                            i32.store offset=132
                            local.get 1
                            local.get 1
                            i32.load offset=200
                            local.get 1
                            i32.const 200
                            i32.add
                            local.get 2
                            select
                            i32.store offset=128
                            local.get 1
                            local.get 1
                            i32.load offset=136
                            i32.store offset=52
                            local.get 1
                            local.get 1
                            i64.load offset=128 align=4
                            i64.store offset=40
                            local.get 9
                            local.get 1
                            i32.const 52
                            i32.add
                            local.get 1
                            i32.const 40
                            i32.add
                            call $fn_233
                            local.get 1
                            i32.load8_s offset=211
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=208
                              drop
                              local.get 1
                              i32.load offset=200
                              call $free
                            end
                            local.get 1
                            i32.load8_s offset=195
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=192
                              drop
                              local.get 1
                              i32.load offset=184
                              call $free
                            end
                            local.get 1
                            i32.load8_s offset=99
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=96
                              drop
                              local.get 1
                              i32.load offset=88
                              call $free
                            end
                            local.get 1
                            i32.load8_s offset=179
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=176
                              drop
                              local.get 1
                              i32.load offset=168
                              call $free
                            end
                            local.get 1
                            i32.load8_s offset=123
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=120
                              drop
                              local.get 1
                              i32.load offset=112
                              call $free
                            end
                            local.get 1
                            i32.load8_s offset=111
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=108
                              drop
                              local.get 1
                              i32.load offset=100
                              call $free
                            end
                            i32.const 0
                            local.set 2
                            br 3 (;@9;)
                          end
                          local.get 1
                          i32.load offset=164
                          local.tee 2
                          local.get 2
                          i32.load
                          i32.load offset=140
                          call_indirect (type 1)
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=8
                            local.get 5
                            i32.load offset=12
                            local.set 2
                            local.get 1
                            i32.const 75
                            i32.store offset=80
                            local.get 1
                            i32.const 108473
                            i32.store offset=76
                            local.get 1
                            local.get 2
                            i32.store offset=84
                            local.get 1
                            local.get 2
                            i32.store offset=16
                            local.get 1
                            local.get 1
                            i64.load offset=76 align=4
                            i64.store offset=8
                            local.get 1
                            i32.const 16
                            i32.add
                            local.get 1
                            i32.const 8
                            i32.add
                            call $fn_233
                            i32.const 0
                            local.set 2
                            br 3 (;@9;)
                          end
                          local.get 1
                          i32.load offset=164
                          local.get 3
                          local.get 4
                          call $fn_688
                          local.tee 3
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 1
                          i32.load offset=160
                          local.get 7
                          local.get 4
                          call $fn_688
                          local.tee 2
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 7
                            i32.const 0
                            local.set 2
                            br 3 (;@9;)
                          end
                          local.get 1
                          local.get 5
                          i32.load offset=12
                          local.tee 7
                          i32.store offset=20
                          local.get 1
                          local.get 7
                          i32.store offset=72
                          i32.const 0
                          local.set 7
                          local.get 4
                          local.get 1
                          i32.const 20
                          i32.add
                          local.get 11
                          local.get 3
                          local.get 2
                          call $fn_5396
                          local.set 2
                          i32.const 0
                          local.set 3
                          i32.const 0
                          local.set 11
                          br 2 (;@9;)
                        end
                        call $fn_225
                        unreachable
                      end
                      i32.const 0
                      local.set 3
                      i32.const 0
                      local.set 2
                    end
                    local.get 7
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  local.get 7
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 3
              local.get 3
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 11
            if  ;; label = @5
              local.get 11
              local.get 11
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 1
            i32.const 224
            i32.add
            global.set 0
            local.get 2
            br_if 3 (;@1;)
            local.get 0
            i32.load
            i32.load offset=20
            i32.load
            i32.load offset=116
            local.set 3
            i32.const 16
            call $fn_245
            local.tee 2
            local.get 3
            i32.store offset=12
            local.get 2
            i32.const 43
            i32.store offset=8
            local.get 2
            local.get 8
            i32.store offset=4
            local.get 2
            i32.const 935536
            i32.store
            br 3 (;@1;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        i32.const -1
        local.set 12
      end
      i32.const 0
      local.set 2
    end
    local.get 0
    local.get 0
    i32.load offset=84
    local.get 12
    i32.add
    i32.store offset=84
    local.get 5
    i32.const 48
    i32.add
    global.set 0
    local.get 6
    local.get 2
    i32.store offset=8
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=88
        local.tee 3
        i32.const 93
        i32.eq
        if (result i32)  ;; label = @3
          loop  ;; label = @4
            local.get 6
            i32.const 20
            i32.add
            local.get 0
            call $fn_279
            local.get 6
            i32.load offset=20
            i32.const 89
            i32.sub
            i32.const 3
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 6
          i64.load offset=20 align=4
          i64.store offset=88 align=4
          local.get 0
          local.get 6
          i32.load offset=28
          i32.store offset=96
          local.get 0
          i32.load offset=88
        else
          local.get 3
        end
        i32.const 71
        i32.sub
        local.tee 3
        i32.const 16
        i32.le_u
        i32.const 130945
        local.get 3
        i32.shr_u
        i32.const 1
        i32.and
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load offset=8
          local.set 13
          br 2 (;@1;)
        end
        local.get 6
        i32.const 0
        i32.store offset=24
        local.get 6
        i32.const 2602
        i32.store offset=20
        local.get 6
        local.get 6
        i64.load offset=20 align=4
        i64.store
        local.get 0
        local.get 6
        i32.const 12
        i32.add
        local.get 3
        i32.const 358764
        i32.add
        i32.load8_u
        local.get 6
        local.get 6
        i32.const 8
        i32.add
        call $fn_917
        br_if 0 (;@2;)
      end
      local.get 6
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
    local.get 6
    i32.load offset=12
    local.tee 0
    local.get 0
    i32.load offset=84
    local.get 6
    i32.load offset=16
    i32.sub
    i32.store offset=84
    local.get 6
    i32.const 32
    i32.add
    global.set 0
    local.get 13)
  ;; Function 1223
  ;; Direct call path from pencil_images_deferred_from_encoded_data
  ;; Direct callers in the API: pencil_images_deferred_from_encoded_data
  (func $via_images_deferred_from_encoded_data_1223 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 12
    call $allocate_or_abort_207
    local.set 1
    local.get 0
    i32.load
    local.set 2
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 908796
    i32.store
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.add
      call $fn_717
    end
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 1)
  ;; Function 1224
  ;; Public source: SkSL::ConstructorScalarCast::Make(SkSL::Context const&, SkSL::Position, SkSL::Type const&, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLConstructorScalarCast.cpp | match: exact
  (func $fn_1224 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 f64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i32.load offset=12
    local.tee 4
    local.get 2
    local.get 4
    i32.load
    i32.load offset=28
    call_indirect (type 3)
    local.set 4
    local.get 1
    i32.load
    local.set 1
    block  ;; label = @1
      local.get 4
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 5
      local.get 1
      i32.store offset=16
      local.get 5
      local.get 1
      i32.store offset=28
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.const 16
                i32.add
                local.get 3
                call $fn_1766
                local.tee 4
                i32.load offset=8
                i32.const 33
                i32.sub
                br_table 1 (;@5;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 0 (;@6;) 2 (;@4;)
              end
              local.get 4
              f64.load offset=16
              local.set 6
              local.get 5
              local.get 4
              i32.load offset=4
              local.tee 3
              i32.store offset=8
              local.get 5
              local.get 3
              i32.store offset=24
              f64.const 0x0p+0 (;=0;)
              local.get 6
              local.get 2
              local.get 0
              local.get 6
              local.get 5
              i32.const 8
              i32.add
              call $fn_2054
              select
              local.set 6
              local.get 2
              local.get 2
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              i32.eqz
              if  ;; label = @6
                i32.const 24
                call $fn_245
                local.tee 3
                local.get 2
                i32.store offset=12
                local.get 3
                i32.const 41
                i32.store offset=8
                local.get 3
                local.get 1
                i32.store offset=4
                local.get 3
                i32.const 929048
                i32.store
                local.get 3
                local.get 6
                f32.demote_f64
                f64.promote_f32
                f64.store offset=16
                br 4 (;@2;)
              end
              local.get 2
              local.get 2
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              i32.const 24
              call $fn_245
              local.tee 3
              local.get 2
              i32.store offset=12
              local.get 3
              i32.const 41
              i32.store offset=8
              local.get 3
              local.get 1
              i32.store offset=4
              local.get 3
              i32.const 929048
              i32.store
              i32.const 1
              i32.sub
              i32.const 255
              i32.and
              i32.const 1
              i32.gt_u
              br_if 2 (;@3;)
              local.get 3
              local.get 6
              i64.trunc_sat_f64_s
              f64.convert_i64_s
              f64.store offset=16
              br 3 (;@2;)
            end
            local.get 4
            i32.load offset=12
            local.tee 3
            local.get 3
            i32.load
            i32.load offset=96
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=16
            local.set 3
            local.get 4
            i32.const 0
            i32.store offset=16
            local.get 5
            local.get 1
            i32.store offset=12
            local.get 5
            local.get 1
            i32.store offset=20
            local.get 0
            local.get 5
            i32.const 12
            i32.add
            local.get 2
            local.get 3
            call $fn_1224
            local.set 3
            br 2 (;@2;)
          end
          i32.const 20
          call $fn_245
          local.tee 3
          local.get 4
          i32.store offset=16
          local.get 3
          local.get 2
          i32.store offset=12
          local.get 3
          i32.const 33
          i32.store offset=8
          local.get 3
          local.get 1
          i32.store offset=4
          local.get 3
          i32.const 933776
          i32.store
          br 2 (;@1;)
        end
        local.get 3
        f64.const 0x1p+0 (;=1;)
        f64.const 0x0p+0 (;=0;)
        local.get 6
        f64.const 0x0p+0 (;=0;)
        f64.ne
        select
        f64.store offset=16
      end
      local.get 4
      local.get 4
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 1225
  ;; Public source: SkSL::ConstructorSplat::Make(SkSL::Context const&, SkSL::Position, SkSL::Type const&, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLConstructorSplat.cpp | match: exact
  (func $fn_1225 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=92
      call_indirect (type 1)
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 3
      local.get 0
      i32.load
      local.tee 0
      i32.store offset=8
      local.get 3
      local.get 0
      i32.store offset=12
      local.get 3
      i32.const 8
      i32.add
      local.get 2
      call $fn_1766
      local.set 4
      i32.const 20
      call $fn_245
      local.tee 2
      local.get 4
      i32.store offset=16
      local.get 2
      local.get 1
      i32.store offset=12
      local.get 2
      i32.const 34
      i32.store offset=8
      local.get 2
      local.get 0
      i32.store offset=4
      local.get 2
      i32.const 931208
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 1226
  ;; Direct callers in the API: pencil_text_blob_make_from_rsxform
  (func $fn_1226 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.gt_s
      local.get 4
      i32.const 0
      i32.ge_s
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=40 align=4
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=32
              i32.const 1
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load
                  local.get 0
                  i32.load offset=36
                  i32.add
                  local.tee 7
                  i32.load8_u offset=32
                  i32.const 3
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 11
                    i32.const 16
                    i32.add
                    local.get 7
                    call $fn_1371
                    br 1 (;@7;)
                  end
                  local.get 11
                  i32.const 16
                  i32.add
                  local.get 7
                  call $fn_1535
                end
                local.get 0
                i32.const 12
                i32.add
                local.get 11
                i32.const 16
                i32.add
                call $fn_338
                local.get 0
                i32.const 0
                i32.store8 offset=32
              end
              local.get 3
              i32.const 1
              i32.shl
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              i32.const 36
              i32.add
              local.tee 12
              local.get 2
              i32.const 316432
              i32.add
              i64.load8_u
              local.get 3
              i64.extend_i32_u
              i64.mul
              local.tee 17
              i32.wrap_i64
              local.tee 10
              i32.const 2
              i32.shl
              i32.add
              local.tee 7
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.const 4
              i32.add
              local.tee 8
              local.get 4
              i32.add
              local.tee 9
              i32.const -4
              i32.gt_u
              br_if 3 (;@2;)
              local.get 3
              i32.const 2147483628
              i32.gt_u
              br_if 3 (;@2;)
              local.get 10
              i32.const 1073741823
              i32.gt_u
              br_if 3 (;@2;)
              local.get 17
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              br_if 3 (;@2;)
              local.get 7
              local.get 12
              i32.lt_u
              br_if 3 (;@2;)
              local.get 3
              i32.const 1073741823
              i32.gt_u
              br_if 3 (;@2;)
              local.get 7
              i32.const 3
              i32.or
              local.get 8
              i32.ge_u
              br_if 3 (;@2;)
              local.get 8
              local.get 9
              i32.gt_u
              br_if 3 (;@2;)
              local.get 9
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              local.set 10
              br 1 (;@4;)
            end
            local.get 11
            local.get 5
            i64.load align=4
            local.tee 17
            i64.store
            local.get 11
            local.get 17
            i64.store offset=8
            global.get 0
            i32.const 16
            i32.sub
            local.tee 10
            global.set 0
            block  ;; label = @5
              local.get 0
              i32.load offset=36
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 0
                i32.load
                local.get 7
                i32.add
                local.tee 7
                i32.load offset=32
                local.tee 8
                i32.const 8
                i32.and
                if  ;; label = @7
                  local.get 8
                  i32.const 3
                  i32.and
                  local.tee 8
                  local.get 2
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 7
                  local.get 7
                  i32.load offset=20
                  local.tee 9
                  i32.const 1
                  i32.shl
                  i32.const 3
                  i32.add
                  i32.const -4
                  i32.and
                  i32.add
                  local.get 9
                  local.get 8
                  i32.const 316432
                  i32.add
                  i32.load8_u
                  i32.mul
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load offset=36
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 8
                i32.const 3
                i32.and
                local.get 2
                i32.ne
                br_if 1 (;@5;)
              end
              local.get 7
              local.get 1
              call $fn_5493
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=20
              local.tee 8
              local.get 3
              i32.add
              local.tee 9
              local.get 8
              i32.lt_u
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 7
                f32.load offset=28
                local.get 11
                f32.load offset=4
                f32.ne
                br_if 1 (;@5;)
              end
              local.get 10
              i32.const 1
              i32.store8 offset=15
              local.get 9
              local.get 2
              local.get 10
              i32.const 15
              i32.add
              local.tee 7
              call $fn_5485
              local.set 9
              local.get 8
              local.get 2
              local.get 7
              call $fn_5485
              local.set 7
              local.get 10
              i32.load8_u offset=15
              local.tee 13
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 9
                local.get 7
                i32.sub
                local.tee 15
                local.tee 9
                local.get 0
                i32.load offset=8
                local.tee 7
                i32.add
                local.tee 14
                local.get 0
                i32.load offset=4
                i32.le_u
                local.get 7
                local.get 14
                i32.le_u
                i32.and
                br_if 0 (;@6;)
                local.get 7
                local.set 8
                local.get 0
                i32.load offset=28
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.const 32
                  i32.store offset=8
                  i32.const 32
                  local.set 8
                end
                local.get 0
                local.get 8
                local.get 9
                i32.add
                local.tee 9
                i32.store offset=4
                i32.const -1
                local.set 12
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 14
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 9
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 9
                    local.tee 12
                    br_if 0 (;@8;)
                    i32.const 0
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load
                  local.get 0
                  i32.const 0
                  i32.store
                  local.get 12
                  call $fn_588
                end
                local.set 8
                local.get 0
                i32.load
                local.set 7
                local.get 0
                local.get 8
                i32.store
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                call $free_if_nonzero_208
              end
              local.get 0
              i32.load
              local.get 0
              i32.load offset=36
              i32.add
              local.tee 7
              i32.load offset=20
              local.set 8
              local.get 7
              local.get 3
              local.get 7
              i32.load offset=20
              local.tee 9
              i32.add
              local.tee 12
              i32.store offset=20
              local.get 9
              local.get 7
              i32.load offset=32
              i32.const 3
              i32.and
              i32.const 316432
              i32.add
              i32.load8_u
              i32.mul
              i32.const 2
              i32.shl
              local.tee 14
              if  ;; label = @6
                local.get 7
                i32.const 36
                i32.add
                local.tee 16
                local.get 12
                i32.const 1
                i32.shl
                i32.const 3
                i32.add
                i32.const -4
                i32.and
                i32.add
                local.get 16
                local.get 9
                i32.const 1
                i32.shl
                i32.const 3
                i32.add
                i32.const -4
                i32.and
                i32.add
                local.get 14
                memory.copy
              end
              local.get 0
              local.get 7
              i32.const 36
              i32.add
              local.tee 9
              local.get 8
              i32.const 1
              i32.shl
              i32.add
              i32.store offset=40
              local.get 7
              i32.load offset=20
              local.set 7
              local.get 0
              local.get 0
              i32.load offset=8
              local.get 15
              i32.add
              i32.store offset=8
              local.get 0
              local.get 9
              local.get 7
              i32.const 1
              i32.shl
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              i32.add
              local.get 8
              local.get 2
              i32.const 316432
              i32.add
              i32.load8_u
              i32.mul
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=44
            end
            local.get 10
            i32.const 16
            i32.add
            global.set 0
            local.get 13
            br_if 1 (;@3;)
            local.get 0
            i32.load8_u offset=32
            i32.const 1
            i32.eq
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                local.get 0
                i32.load offset=36
                i32.add
                local.tee 7
                i32.load8_u offset=32
                i32.const 3
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i32.const 16
                  i32.add
                  local.get 7
                  call $fn_1371
                  br 1 (;@6;)
                end
                local.get 11
                i32.const 16
                i32.add
                local.get 7
                call $fn_1535
              end
              local.get 0
              i32.const 12
              i32.add
              local.get 11
              i32.const 16
              i32.add
              call $fn_338
              local.get 0
              i32.const 0
              i32.store8 offset=32
            end
            local.get 3
            i32.const 2147483628
            i32.gt_u
            br_if 2 (;@2;)
            local.get 2
            i32.const 316432
            i32.add
            i64.load8_u
            local.get 3
            i64.extend_i32_u
            i64.mul
            local.tee 17
            i32.wrap_i64
            local.tee 7
            i32.const 1073741823
            i32.gt_u
            br_if 2 (;@2;)
            local.get 17
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            br_if 2 (;@2;)
            local.get 3
            i32.const 1
            i32.shl
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            i32.const 36
            i32.add
            local.tee 8
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.tee 10
            local.get 8
            i32.lt_u
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 7
            local.get 10
            i32.add
            local.tee 13
            local.get 0
            i32.load offset=4
            i32.le_u
            local.get 7
            local.get 13
            i32.le_u
            i32.and
            br_if 0 (;@4;)
            local.get 7
            local.set 8
            local.get 0
            i32.load offset=28
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 32
              i32.store offset=8
              i32.const 32
              local.set 8
            end
            local.get 0
            local.get 8
            local.get 10
            i32.add
            local.tee 9
            i32.store offset=4
            i32.const -1
            local.set 12
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 13
                i32.gt_u
                br_if 0 (;@6;)
                local.get 8
                local.get 9
                i32.gt_u
                br_if 0 (;@6;)
                local.get 9
                local.tee 12
                br_if 0 (;@6;)
                i32.const 0
                br 1 (;@5;)
              end
              local.get 0
              i32.load
              local.get 0
              i32.const 0
              i32.store
              local.get 12
              call $fn_588
            end
            local.set 8
            local.get 0
            i32.load
            local.set 7
            local.get 0
            local.get 8
            i32.store
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            call $free_if_nonzero_208
          end
          local.get 0
          i32.load
          local.get 0
          i32.load offset=8
          i32.add
          local.set 7
          local.get 1
          i32.load
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 7
          local.get 8
          i32.store
          local.get 7
          local.get 1
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 7
          local.get 1
          i64.load offset=11 align=1
          i64.store offset=11 align=1
          local.get 7
          local.get 3
          i32.store offset=20
          local.get 5
          i64.load align=4
          local.set 17
          local.get 7
          local.get 2
          i32.store offset=32
          local.get 7
          local.get 17
          i64.store offset=24 align=4
          block  ;; label = @4
            local.get 4
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.shl
              i32.const 3
              i32.add
              i32.const -4
              i32.and
              local.set 1
              br 1 (;@4;)
            end
            local.get 7
            local.get 2
            i32.const 8
            i32.or
            local.tee 5
            i32.store offset=32
            local.get 7
            local.get 3
            i32.const 1
            i32.shl
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            local.tee 1
            i32.add
            local.get 3
            local.get 2
            i32.const 3
            i32.and
            i32.const 316432
            i32.add
            i32.load8_u
            i32.mul
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            i32.store offset=36
            local.get 5
            local.set 2
          end
          local.get 0
          local.get 7
          i32.const 36
          i32.add
          local.tee 4
          i32.store offset=40
          local.get 0
          local.get 1
          local.get 4
          i32.add
          local.tee 5
          i32.store offset=44
          i32.const 0
          local.set 4
          i32.const 0
          local.set 1
          local.get 2
          i32.const 8
          i32.and
          if  ;; label = @4
            local.get 5
            local.get 3
            local.get 2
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
            local.tee 1
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.set 4
          end
          local.get 0
          local.get 1
          i32.store offset=52
          local.get 0
          local.get 4
          i32.store offset=48
          local.get 0
          local.get 0
          i32.load offset=8
          local.tee 1
          i32.store offset=36
          local.get 0
          local.get 1
          local.get 10
          i32.add
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=28
          i32.const 1
          i32.add
          i32.store offset=28
        end
        local.get 0
        i32.load8_u offset=32
        br_if 1 (;@1;)
        local.get 6
        if  ;; label = @3
          local.get 0
          i32.const 12
          i32.add
          local.get 6
          call $fn_338
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store8 offset=32
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=40 align=4
    end
    local.get 11
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1227
  ;; Public source: SkString::insert(unsigned long, char const*, unsigned long) | src/core/SkString.cpp | match: close
  (func $fn_1227 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load
        local.tee 4
        i32.load
        local.tee 8
        local.get 1
        local.get 8
        i32.lt_u
        select
        local.set 6
        block  ;; label = @3
          local.get 4
          i32.atomic.load offset=4
          local.tee 7
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 8
          i32.add
          local.tee 9
          local.get 8
          i32.xor
          i32.const 3
          i32.gt_u
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            i32.load
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 5
              i32.eqz
              if  ;; label = @6
                i32.const 1853300
                local.set 7
                br 1 (;@5;)
              end
              local.get 5
              i32.const -10
              i32.gt_u
              br_if 4 (;@1;)
              local.get 5
              i32.const 12
              i32.add
              local.tee 7
              local.get 5
              i32.const 9
              i32.add
              i32.lt_u
              br_if 4 (;@1;)
              local.get 7
              i32.const -4
              i32.and
              call $allocate_or_abort_207
              local.tee 7
              i32.const 0
              i32.store8 offset=8
              local.get 7
              i32.const 1
              i32.store offset=4
              local.get 7
              local.get 5
              i32.store
              local.get 7
              i32.const 8
              i32.add
              local.set 10
              local.get 5
              if  ;; label = @6
                local.get 10
                local.get 4
                i32.const 8
                i32.add
                local.get 5
                memory.copy
              end
              local.get 5
              local.get 10
              i32.add
              i32.const 0
              i32.store8
              local.get 0
              i32.load
              local.set 4
            end
            local.get 0
            local.get 7
            i32.store
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            call $free
          end
          local.get 0
          i32.load
          i32.const 8
          i32.add
          local.set 4
          block  ;; label = @4
            local.get 1
            local.get 8
            i32.ge_u
            br_if 0 (;@4;)
            local.get 8
            local.get 6
            i32.sub
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 6
            i32.add
            local.tee 5
            local.get 3
            i32.add
            local.get 5
            local.get 1
            memory.copy
          end
          local.get 3
          if  ;; label = @4
            local.get 4
            local.get 6
            i32.add
            local.get 2
            local.get 3
            memory.copy
          end
          local.get 4
          local.get 9
          i32.add
          i32.const 0
          i32.store8
          local.get 0
          i32.load
          local.get 9
          i32.store
          return
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load
            i32.load
            local.get 3
            i32.add
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const -10
              i32.gt_u
              br_if 4 (;@1;)
              local.get 4
              i32.const 12
              i32.add
              local.tee 1
              local.get 4
              i32.const 9
              i32.add
              i32.lt_u
              br_if 4 (;@1;)
              local.get 1
              i32.const -4
              i32.and
              call $allocate_or_abort_207
              local.tee 1
              i32.const 0
              i32.store8 offset=8
              local.get 1
              i32.const 1
              i32.store offset=4
              local.get 1
              local.get 4
              i32.store
              local.get 1
              i32.const 8
              i32.add
              local.get 4
              i32.add
              i32.const 0
              i32.store8
              br 1 (;@4;)
            end
            i32.const 1853300
            local.tee 1
            i32.load
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          i32.atomic.load offset=4
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 5
            i32.eqz
            if  ;; label = @5
              i32.const 1853300
              local.set 4
              br 1 (;@4;)
            end
            local.get 5
            i32.const -10
            i32.gt_u
            br_if 3 (;@1;)
            local.get 5
            i32.const 12
            i32.add
            local.tee 4
            local.get 5
            i32.const 9
            i32.add
            i32.lt_u
            br_if 3 (;@1;)
            local.get 4
            i32.const -4
            i32.and
            call $allocate_or_abort_207
            local.tee 4
            i32.const 0
            i32.store8 offset=8
            local.get 4
            i32.const 1
            i32.store offset=4
            local.get 4
            local.get 5
            i32.store
            local.get 4
            i32.const 8
            i32.add
            local.set 8
            local.get 5
            if  ;; label = @5
              local.get 8
              local.get 1
              i32.const 8
              i32.add
              local.get 5
              memory.copy
            end
            local.get 5
            local.get 8
            i32.add
            i32.const 0
            i32.store8
          end
          block  ;; label = @4
            local.get 1
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            call $free
          end
          local.get 4
          local.set 1
        end
        local.get 1
        i32.const 8
        i32.add
        local.set 4
        block  ;; label = @3
          local.get 6
          i32.eqz
          local.tee 5
          br_if 0 (;@3;)
          local.get 5
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          i32.load
          i32.const 8
          i32.add
          local.get 6
          memory.copy
        end
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 3
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 3
          memory.copy
        end
        local.get 6
        local.get 0
        i32.load
        local.tee 2
        i32.load
        local.tee 5
        i32.lt_u
        if  ;; label = @3
          local.get 5
          local.get 6
          i32.sub
          local.tee 5
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.add
            local.get 2
            local.get 6
            i32.add
            i32.const 8
            i32.add
            local.get 5
            memory.copy
          end
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      return
    end
    call $fn_1138
    unreachable)
  ;; Function 1228
  (func $fn_1228 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i32.const 0
      i32.store8 offset=4
      local.get 3
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 3
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=96
      local.get 1
      local.get 2
      call $fn_1135
      local.tee 3
      local.get 2
      i32.const 2048
      i32.and
      i32.or
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=187
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=96
      i32.load offset=84
      local.tee 1
      i32.load offset=72
      i32.const 1869968492
      i32.eq
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 108
        i32.add
        local.get 0
        i32.const 156
        i32.add
        call $fn_1554
        local.get 0
        i32.load offset=96
        i32.load offset=84
      else
        local.get 1
      end
      i32.const -64
      i32.sub
      local.get 0
      i32.const 156
      i32.add
      call $fn_1050
    end
    local.get 3)
  ;; Function 1229
  ;; Public source: png_write_finish_row | third_party/externals/libpng/pngwutil.c | match: exact
  (func $fn_1229 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=376
    i32.const 1
    i32.add
    local.tee 5
    i32.store offset=376
    block  ;; label = @1
      local.get 5
      local.get 0
      i32.load offset=360
      i32.lt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=428
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store offset=376
        local.get 0
        i32.load8_u offset=429
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=216
          i32.const 2
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.add
            local.tee 5
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 311518
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 311525
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=364
            local.get 0
            local.get 1
            i32.const 311504
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 311511
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 2
            i32.add
            local.tee 5
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 311518
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 311525
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=364
            local.get 0
            local.get 1
            i32.const 311504
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 311511
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 3
            i32.add
            local.tee 5
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 311518
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 311525
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=364
            local.get 0
            local.get 1
            i32.const 311504
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 311511
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 4
            i32.add
            local.tee 5
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 311518
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 311525
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=364
            local.get 0
            local.get 1
            i32.const 311504
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 311511
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 5
            i32.add
            local.tee 5
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 311518
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 311525
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=364
            local.get 0
            local.get 1
            i32.const 311504
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 311511
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 6
            i32.add
            local.tee 5
            i32.const 255
            i32.and
            local.tee 1
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 1
            i32.const 311518
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 311525
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=364
            local.get 0
            local.get 1
            i32.const 311504
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 311511
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 7
            i32.add
            local.set 5
            local.get 4
            i32.const 249
            i32.lt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 5
            i32.const 255
            i32.and
            local.tee 1
            i32.const 311518
            i32.add
            i32.load8_u
            local.tee 2
            local.get 0
            i32.load offset=352
            i32.add
            local.get 1
            i32.const 311525
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 6
            local.get 2
            i32.div_u
            i32.store offset=364
            local.get 0
            local.get 1
            i32.const 311504
            i32.add
            i32.load8_u
            local.tee 3
            local.get 0
            i32.load offset=356
            i32.add
            local.get 1
            i32.const 311511
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.tee 1
            local.get 3
            i32.div_u
            i32.store offset=360
            local.get 2
            local.get 6
            i32.le_u
            local.get 1
            local.get 3
            i32.ge_u
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 8
            i32.add
            local.tee 5
            i32.const 255
            i32.and
            local.tee 4
            i32.const 6
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 4
            i32.const 311518
            i32.add
            i32.load8_u
            local.tee 1
            local.get 0
            i32.load offset=352
            i32.add
            local.get 4
            i32.const 311525
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.get 1
            i32.div_u
            i32.store offset=364
            local.get 0
            local.get 4
            i32.const 311504
            i32.add
            i32.load8_u
            local.tee 1
            local.get 0
            i32.load offset=356
            i32.add
            local.get 4
            i32.const 311511
            i32.add
            i32.load8_u
            i32.const -1
            i32.xor
            i32.add
            local.get 1
            i32.div_u
            i32.store offset=360
            br 1 (;@3;)
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 5
        end
        local.get 0
        local.get 5
        i32.store8 offset=429
        local.get 5
        i32.const 255
        i32.and
        i32.const 6
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=384
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=352
        local.set 5
        block (result i32)  ;; label = @3
          local.get 0
          i32.load8_u offset=433
          local.get 0
          i32.load8_u offset=436
          i32.mul
          local.tee 0
          i32.const 8
          i32.ge_u
          if  ;; label = @4
            local.get 5
            local.get 0
            i32.const 3
            i32.shr_u
            i32.mul
            br 1 (;@3;)
          end
          local.get 0
          local.get 5
          i32.mul
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_u
        end
        i32.const 1
        i32.add
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.const 0
        local.get 0
        memory.fill
        return
      end
      local.get 0
      i32.const 0
      i32.const 0
      i32.const 4
      call $fn_3479
    end)
  ;; Function 1230
  ;; Public source: Cr_z_adler32 | third_party/externals/zlib/adler32.c | match: likely
  (func $fn_1230 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.const 65535
      i32.and
      local.set 3
      local.get 0
      i32.const 16
      i32.shr_u
      local.set 4
      local.get 2
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.load8_u
        i32.add
        local.tee 0
        i32.const 65521
        i32.sub
        local.get 0
        local.get 0
        i32.const 65520
        i32.gt_u
        select
        local.tee 0
        local.get 4
        i32.add
        local.tee 1
        i32.const 16
        i32.shl
        local.tee 2
        i32.const 983040
        i32.add
        local.get 2
        local.get 1
        i32.const 65520
        i32.gt_u
        select
        local.get 0
        i32.or
        br 1 (;@1;)
      end
      local.get 1
      if (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 16
                i32.ge_u
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 5551
                    i32.gt_u
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 2
                        i32.const 5552
                        i32.sub
                        local.set 2
                        i32.const 347
                        local.set 5
                        local.get 1
                        local.set 0
                        loop  ;; label = @11
                          local.get 3
                          local.get 0
                          i32.load8_u
                          i32.add
                          local.tee 3
                          local.get 4
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=1
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=2
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=3
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=4
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=5
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=6
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=7
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=8
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=9
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=10
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=11
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=12
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=13
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=14
                          i32.add
                          local.tee 3
                          i32.add
                          local.get 3
                          local.get 0
                          i32.load8_u offset=15
                          i32.add
                          local.tee 3
                          i32.add
                          local.set 4
                          local.get 0
                          i32.const 16
                          i32.add
                          local.set 0
                          local.get 5
                          i32.const 1
                          i32.sub
                          local.tee 5
                          br_if 0 (;@11;)
                        end
                        local.get 4
                        i32.const 65521
                        i32.rem_u
                        local.set 4
                        local.get 3
                        i32.const 65521
                        i32.rem_u
                        local.set 3
                        local.get 1
                        i32.const 5552
                        i32.add
                        local.set 1
                        local.get 2
                        i32.const 5551
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      i32.eqz
                      br_if 6 (;@3;)
                      local.get 2
                      i32.const 16
                      i32.lt_u
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 3
                      local.get 1
                      i32.load8_u
                      i32.add
                      local.tee 0
                      local.get 4
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=1
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=2
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=3
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=4
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=5
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=6
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=7
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=8
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=9
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=10
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=11
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=12
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=13
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=14
                      i32.add
                      local.tee 0
                      i32.add
                      local.get 0
                      local.get 1
                      i32.load8_u offset=15
                      i32.add
                      local.tee 3
                      i32.add
                      local.set 4
                      local.get 1
                      i32.const 16
                      i32.add
                      local.set 1
                      local.get 2
                      i32.const 16
                      i32.sub
                      local.tee 2
                      i32.const 15
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    i32.eqz
                    br_if 4 (;@4;)
                  end
                  local.get 2
                  i32.const 3
                  i32.and
                  local.tee 7
                  br_if 1 (;@6;)
                  local.get 2
                  local.set 0
                  br 2 (;@5;)
                end
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    i32.const 3
                    i32.and
                    local.tee 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.set 0
                    local.get 1
                    local.set 5
                    loop  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.sub
                      local.set 0
                      local.get 3
                      local.get 5
                      i32.load8_u
                      i32.add
                      local.tee 3
                      local.get 4
                      i32.add
                      local.set 4
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.set 5
                      local.get 6
                      i32.const 1
                      i32.add
                      local.tee 6
                      local.get 7
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  i32.const 4
                  i32.lt_u
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 3
                    local.get 1
                    i32.load8_u
                    i32.add
                    local.tee 2
                    local.get 1
                    i32.load8_u offset=1
                    i32.add
                    local.tee 5
                    local.get 1
                    i32.load8_u offset=2
                    i32.add
                    local.tee 6
                    local.get 1
                    i32.load8_u offset=3
                    i32.add
                    local.tee 3
                    local.get 6
                    local.get 5
                    local.get 2
                    local.get 4
                    i32.add
                    i32.add
                    i32.add
                    i32.add
                    local.set 4
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 0
                    i32.const 4
                    i32.sub
                    local.tee 0
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i32.const 65521
                i32.rem_u
                i32.const 16
                i32.shl
                local.get 3
                i32.const 65521
                i32.sub
                local.get 3
                local.get 3
                i32.const 65520
                i32.gt_u
                select
                i32.or
                br 5 (;@1;)
              end
              local.get 2
              local.set 0
              local.get 1
              local.set 5
              loop  ;; label = @6
                local.get 0
                i32.const 1
                i32.sub
                local.set 0
                local.get 3
                local.get 5
                i32.load8_u
                i32.add
                local.tee 3
                local.get 4
                i32.add
                local.set 4
                local.get 5
                i32.const 1
                i32.add
                local.tee 1
                local.set 5
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 3
              local.get 1
              i32.load8_u
              i32.add
              local.tee 2
              local.get 1
              i32.load8_u offset=1
              i32.add
              local.tee 5
              local.get 1
              i32.load8_u offset=2
              i32.add
              local.tee 6
              local.get 1
              i32.load8_u offset=3
              i32.add
              local.tee 3
              local.get 6
              local.get 5
              local.get 2
              local.get 4
              i32.add
              i32.add
              i32.add
              i32.add
              local.set 4
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 0
              i32.const 4
              i32.sub
              local.tee 0
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 65521
          i32.rem_u
          local.set 4
          local.get 3
          i32.const 65521
          i32.rem_u
          local.set 3
        end
        local.get 4
        i32.const 16
        i32.shl
        local.get 3
        i32.or
      else
        i32.const 1
      end
    end)
  ;; Function 1231
  ;; Public source: cf2_hintmap_map | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_1231 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=13
        br_if 1 (;@1;)
      end
      local.get 0
      i64.load32_s offset=16
      local.get 1
      i64.extend_i32_s
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      return
    end
    local.get 0
    i32.load offset=24
    local.tee 3
    local.get 2
    i32.const 1
    i32.sub
    local.tee 2
    local.get 2
    local.get 3
    i32.lt_u
    select
    local.set 4
    local.get 0
    i32.const 36
    i32.add
    local.set 5
    loop  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.get 3
        local.tee 2
        i32.eq
        if  ;; label = @3
          local.get 4
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        local.get 5
        local.get 2
        i32.const 1
        i32.add
        local.tee 3
        i32.const 20
        i32.mul
        i32.add
        i32.load
        i32.ge_s
        br_if 1 (;@1;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            local.get 5
            local.get 2
            i32.const 20
            i32.mul
            i32.add
            i32.load
            i32.ge_s
            br_if 2 (;@2;)
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=24
        local.get 1
        local.get 0
        i32.load offset=36
        local.tee 3
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=40
        local.get 0
        i64.load32_s offset=16
        local.get 1
        local.get 3
        i32.sub
        i64.extend_i32_s
        i64.mul
        local.tee 6
        local.get 6
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.add
        return
      end
      local.get 0
      local.get 2
      i32.store offset=24
    end
    local.get 0
    local.get 2
    i32.const 20
    i32.mul
    i32.add
    local.tee 0
    i32.load offset=40
    local.get 0
    i64.load32_s offset=44
    local.get 1
    local.get 0
    i32.load offset=36
    i32.sub
    i64.extend_i32_s
    i64.mul
    local.tee 6
    local.get 6
    i64.const 63
    i64.shr_s
    i64.add
    i64.const 32768
    i64.add
    i64.const 16
    i64.shr_u
    i32.wrap_i64
    i32.add)
  ;; Function 1232
  ;; Public source: cf2_stack_getReal | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_1232 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.sub
      i32.const 3
      i32.shr_s
      local.get 1
      i32.le_u
      if  ;; label = @2
        i32.const 0
        local.set 1
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        br_if 1 (;@1;)
        local.get 0
        i32.const 130
        i32.store
        i32.const 0
        return
      end
      local.get 2
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 0
      i32.load
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.sub
          br_table 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        local.get 1
        i32.const 16
        i32.shl
        return
      end
      local.get 1
      local.get 1
      i32.const 31
      i32.shr_s
      i32.add
      i32.const -8192
      i32.sub
      i32.const 14
      i32.shr_s
      local.set 1
    end
    local.get 1)
  ;; Function 1233
  ;; Public source: afm_stream_skip_spaces | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_1233 (type 0) (param i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 1
            local.get 0
            i32.load offset=8
            local.tee 3
            i32.ge_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              i32.const 1
              local.set 2
              local.get 0
              local.get 1
              i32.const 1
              i32.add
              local.tee 4
              i32.store
              block  ;; label = @6
                local.get 1
                i32.load8_u
                i32.const 9
                i32.sub
                br_table 0 (;@6;) 3 (;@3;) 5 (;@1;) 5 (;@1;) 3 (;@3;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 2 (;@4;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 0 (;@6;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 5 (;@1;) 4 (;@2;) 5 (;@1;)
              end
              local.get 4
              local.tee 1
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.const 3
          local.set 2
          br 1 (;@2;)
        end
        i32.const 2
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=12
    end)
  ;; Function 1234
  ;; Public source: raccess_make_file_name | third_party/externals/freetype/src/base/ftbase.c | match: likely
  (func $fn_1234 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    call $fn_218
    local.get 2
    call $fn_218
    i32.add
    local.tee 4
    i32.const 1
    i32.add
    local.set 3
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 2147483646
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 0
          i32.load offset=4
          call_indirect (type 3)
          local.tee 0
          br_if 1 (;@2;)
          i32.const 0
          return
        end
        i32.const 0
        local.tee 0
        local.get 3
        br_if 1 (;@1;)
        drop
      end
      block  ;; label = @2
        local.get 1
        i32.const 47
        call $fn_986
        local.tee 3
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          local.get 1
          i32.sub
          i32.const 1
          i32.add
          local.tee 1
          call $fn_1576
          local.get 1
          i32.add
          i32.const 0
          i32.store8
          local.get 3
          i32.const 1
          i32.add
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8
      end
      local.get 0
      local.get 2
      call $fn_2146
      local.get 1
      call $fn_2146
    end)
  ;; Function 1235
  ;; Public source: FT_Add_Module | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_1235 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      return
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      i32.const 131087
      i32.gt_s
      if  ;; label = @2
        return
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 20
        i32.add
        local.set 5
        local.get 1
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 6
            i32.load
            local.tee 7
            i32.load offset=8
            local.get 4
            call $fn_235
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 1
          i32.load offset=12
          local.get 7
          i32.load offset=12
          i32.le_s
          if  ;; label = @4
            return
          end
          local.get 0
          local.get 6
          call $fn_5708
          local.get 0
          i32.load offset=16
          local.set 3
        end
        local.get 3
        i32.const 31
        i32.le_u
        br_if 0 (;@2;)
        return
      end
      i32.const 0
      local.set 2
      local.get 0
      i32.load
      local.set 6
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 3
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 6
        local.get 3
        local.get 6
        i32.load offset=4
        call_indirect (type 3)
        local.tee 2
        i32.eqz
        if  ;; label = @3
          return
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        local.get 3
        memory.fill
      end
      local.get 2
      local.get 6
      i32.store offset=8
      local.get 2
      local.get 0
      i32.store offset=4
      local.get 2
      local.get 1
      i32.store
      block  ;; label = @2
        local.get 1
        local.tee 3
        i32.load
        local.tee 5
        i32.const 2
        i32.and
        if  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 64
            local.get 2
            i32.load offset=4
            local.tee 5
            i32.load
            local.tee 7
            i32.const 12
            local.get 7
            i32.load offset=4
            call_indirect (type 3)
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 2
            local.get 2
            i32.load
            local.tee 4
            i32.store offset=12
            local.get 2
            local.get 4
            i32.load offset=36
            local.tee 8
            i32.store offset=16
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load offset=56
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 9
                  i32.load offset=4
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 2
                  i32.const 52
                  i32.add
                  local.get 9
                  call_indirect (type 3)
                  local.tee 8
                  br_if 1 (;@6;)
                  local.get 2
                  local.get 4
                  i32.load offset=56
                  i32.load offset=16
                  i32.store offset=56
                  local.get 2
                  local.get 4
                  i32.load offset=40
                  i32.store offset=60
                  local.get 4
                  i32.load offset=36
                  local.set 8
                end
                local.get 8
                i32.const 1398163232
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.load offset=40
                  i32.store offset=60
                end
                local.get 3
                local.get 2
                i32.store offset=8
                local.get 3
                local.get 5
                i32.load offset=152
                local.tee 4
                i32.store
                local.get 3
                i32.const 0
                i32.store offset=4
                block  ;; label = @7
                  local.get 4
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 3
                    i32.store offset=152
                    local.get 5
                    local.get 3
                    i32.store offset=148
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 3
                  i32.store offset=4
                  local.get 5
                  local.get 3
                  i32.store offset=152
                  local.get 5
                  i32.load offset=148
                  local.tee 3
                  i32.eqz
                  br_if 2 (;@5;)
                end
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 3
                    i32.load offset=8
                    local.tee 4
                    i32.load offset=16
                    i32.const 1869968492
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 3
                    i32.load offset=4
                    local.tee 3
                    br_if 0 (;@8;)
                  end
                  i32.const 0
                  local.set 4
                end
                local.get 5
                local.get 4
                i32.store offset=156
                i32.const 0
                br 2 (;@4;)
              end
              local.get 7
              local.get 3
              local.get 7
              i32.load offset=8
              call_indirect (type 2)
              local.get 8
              br 1 (;@4;)
            end
            local.get 5
            i32.const 0
            i32.store offset=156
            i32.const 0
          end
          br_if 1 (;@2;)
          local.get 2
          i32.load
          local.tee 3
          i32.load
          local.set 5
        end
        local.get 5
        i32.const 4
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store offset=160
        end
        local.get 5
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.store offset=12
        end
        local.get 1
        i32.load offset=24
        local.tee 1
        if  ;; label = @3
          local.get 2
          local.get 1
          call_indirect (type 1)
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.const 1
        i32.add
        i32.store offset=16
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.store offset=20
        return
      end
      block  ;; label = @2
        local.get 2
        i32.load
        i32.load8_u
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=36
        i32.const 1869968492
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=52
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=56
        i32.load offset=20
        call_indirect (type 0)
      end
      local.get 6
      local.get 2
      local.get 6
      i32.load offset=8
      call_indirect (type 2)
    end)
  ;; Function 1236
  ;; Public source: FT_Get_Sfnt_Table | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_1236 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=8
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=96
      local.tee 2
      i32.load
      i32.load offset=32
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 61321
      local.get 4
      call_indirect (type 3)
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      i32.load offset=4
      call_indirect (type 3)
      local.set 3
    end
    local.get 3)
  ;; Function 1237
  ;; Public source: FT_Outline_Get_CBox | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_1237 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=2
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.load offset=4
        local.set 4
        local.get 0
        i32.load
        local.set 5
        local.get 2
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.set 2
          local.get 5
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.const 8
        i32.add
        local.set 3
        block  ;; label = @3
          local.get 0
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 7
          local.get 0
          i32.const 16
          i32.add
          local.tee 2
          local.get 2
          local.get 7
          i32.lt_u
          select
          local.get 0
          i32.sub
          i32.const 9
          i32.sub
          local.tee 2
          i32.const 24
          i32.lt_u
          if  ;; label = @4
            local.get 3
            local.set 6
            local.get 5
            local.set 3
            local.get 4
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.const 3
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 9
          i32.const 1073741820
          i32.and
          local.tee 8
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.set 0
          local.get 2
          local.get 3
          i32.add
          local.set 6
          i32.const 0
          local.set 2
          local.get 5
          i32x4.splat
          local.tee 10
          local.set 11
          local.get 4
          i32x4.splat
          local.tee 13
          local.set 12
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 4
            v128.load align=4
            local.tee 14
            local.get 4
            v128.load offset=16 align=4
            local.tee 15
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 16
            local.get 12
            i32x4.max_s
            local.set 12
            local.get 16
            local.get 13
            i32x4.min_s
            local.set 13
            local.get 14
            local.get 15
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 14
            local.get 11
            i32x4.max_s
            local.set 11
            local.get 14
            local.get 10
            i32x4.min_s
            local.set 10
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 12
          local.get 12
          local.get 10
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.max_s
          local.tee 12
          local.get 12
          local.get 10
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.max_s
          i32x4.extract_lane 0
          local.set 2
          local.get 11
          local.get 11
          local.get 10
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.max_s
          local.tee 11
          local.get 11
          local.get 10
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.max_s
          i32x4.extract_lane 0
          local.set 3
          local.get 13
          local.get 13
          local.get 10
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.min_s
          local.tee 11
          local.get 11
          local.get 10
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.min_s
          i32x4.extract_lane 0
          local.set 4
          local.get 10
          local.get 10
          local.get 10
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.min_s
          local.tee 10
          local.get 10
          local.get 10
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.min_s
          i32x4.extract_lane 0
          local.set 5
          local.get 8
          local.get 9
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 0
          local.get 2
          local.get 0
          local.get 2
          i32.gt_s
          select
          local.set 2
          local.get 0
          local.get 4
          local.get 0
          local.get 4
          i32.lt_s
          select
          local.set 4
          local.get 6
          i32.load
          local.tee 0
          local.get 3
          local.get 0
          local.get 3
          i32.gt_s
          select
          local.set 3
          local.get 0
          local.get 5
          local.get 0
          local.get 5
          i32.lt_s
          select
          local.set 5
          local.get 6
          local.tee 0
          i32.const 8
          i32.add
          local.tee 6
          local.get 7
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 3
      i32.store offset=8
      local.get 1
      local.get 5
      i32.store
      local.get 1
      local.get 2
      i32.store offset=12
      local.get 1
      local.get 4
      i32.store offset=4
    end)
  ;; Function 1238
  (func $fn_1238 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    i32.const 4
    i32.add
    local.set 12
    local.get 1
    i32.const 1
    i32.atomic.rmw.sub offset=4
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 12
      call $fn_253
    end
    local.get 0
    local.get 1
    local.get 2
    i32.load
    call $fn_5731
    block  ;; label = @1
      local.get 0
      i32.load
      br_if 0 (;@1;)
      local.get 7
      local.get 2
      i64.load offset=124 align=4
      i64.const 32
      i64.rotl
      i64.store offset=8 align=4
      local.get 2
      i32.load offset=132
      local.tee 5
      local.get 7
      i32.const 8
      i32.add
      local.get 2
      i32.load
      local.get 5
      i32.load
      i32.load offset=28
      call_indirect (type 5)
      local.set 5
      i32.const 316
      call $allocate_or_abort_207
      local.tee 3
      i32.const 1
      i32.store offset=4
      local.get 3
      i32.const 916440
      i32.store
      local.get 5
      local.get 3
      i32.const 8
      i32.add
      local.get 5
      i32.load
      i32.load offset=24
      call_indirect (type 2)
      local.get 5
      i32.load16_u offset=58
      i32.const 16
      i32.and
      i32.const 4
      i32.shr_u
      local.set 8
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 5
        i32.load8_u offset=59
        i32.const 32
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 1
        local.get 5
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 0 (;@2;)
        drop
        i32.const 2
        i32.const 0
        local.get 5
        f32.load offset=20
        f32.const 0x0p+0 (;=0;)
        f32.eq
        select
      end
      local.set 9
      block  ;; label = @2
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.const 4539628425446424576
          i64.store offset=72 align=4
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                br_table 2 (;@4;) 0 (;@6;) 1 (;@5;) 3 (;@3;)
              end
              local.get 3
              i64.const 4539628425429647360
              i64.store offset=72 align=4
              br 3 (;@2;)
            end
            local.get 3
            i64.const 4467570831408496640
            i64.store offset=72 align=4
            br 2 (;@2;)
          end
          local.get 3
          i64.const 4467570831391719424
          i64.store offset=72 align=4
          br 1 (;@2;)
        end
        local.get 3
        i64.const 0
        i64.store offset=72 align=4
      end
      local.get 3
      i32.const 786432
      i32.const 0
      local.get 8
      local.get 9
      i32.const 1
      i32.ne
      i32.and
      local.tee 11
      select
      i32.store offset=92
      local.get 3
      i32.const 3
      i32.const 0
      local.get 8
      local.get 9
      i32.const 2
      i32.ne
      i32.and
      local.tee 9
      select
      i32.store offset=88
      local.get 3
      i32.const 0
      local.get 11
      i32.sub
      i32.store offset=84
      local.get 3
      i32.const 0
      local.get 9
      i32.sub
      i32.store offset=80
      local.get 3
      i32.const 96
      i32.add
      local.get 2
      call $fn_1797
      drop
      local.get 3
      i64.const 0
      i64.store offset=244 align=4
      local.get 3
      i32.const 0
      i32.store8 offset=240
      local.get 3
      i32.const 1
      i32.store offset=236
      local.get 3
      local.get 1
      i32.store offset=232
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=252 align=4
      local.get 3
      i32.const 0
      i32.store offset=268
      local.get 3
      i32.const 0
      i32.store offset=276
      local.get 3
      local.get 5
      i32.store offset=272
      local.get 3
      i32.const 280
      i32.add
      i32.const 0
      i32.const 0
      i32.const 1024
      call $fn_375
      drop
      local.get 3
      i32.const 0
      i32.store8 offset=312
      local.get 3
      i32.const 316
      i32.store offset=308
      local.get 3
      i32.const 0
      i32.store offset=304
      local.get 3
      i64.const 0
      i64.store offset=296 align=4
      local.get 3
      local.tee 9
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 7
      local.get 3
      i32.store offset=4
      local.get 7
      i32.load offset=4
      local.set 4
      local.get 7
      i32.const 0
      i32.store offset=4
      local.get 1
      i32.const 24
      i32.add
      local.set 8
      local.get 1
      i32.load offset=28
      local.tee 6
      i32.const 3
      i32.mul
      local.get 1
      i32.load offset=24
      i32.const 2
      i32.shl
      i32.le_s
      if  ;; label = @2
        local.get 8
        i32.const 4
        local.get 6
        i32.const 1
        i32.shl
        local.get 6
        i32.const 0
        i32.le_s
        select
        call $fn_5730
        local.get 1
        i32.load offset=28
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 1
            local.get 4
            i32.load offset=96
            local.tee 5
            i32.load
            local.tee 2
            local.get 2
            i32.const 1
            i32.le_u
            select
            local.tee 11
            local.get 6
            i32.const 1
            i32.sub
            i32.and
            local.set 3
            loop  ;; label = @5
              local.get 1
              i32.load offset=32
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 10
              i32.load
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 11
                i32.store
                local.get 10
                local.get 4
                i32.store offset=4
                local.get 8
                local.get 8
                i32.load
                i32.const 1
                i32.add
                i32.store
                br 4 (;@2;)
              end
              local.get 2
              local.get 11
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 10
                i32.load offset=4
                i32.load offset=96
                call $fn_981
                br_if 3 (;@3;)
                local.get 1
                i32.load offset=28
                local.set 6
              end
              local.get 3
              local.get 6
              i32.const 0
              local.get 3
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.set 3
              local.get 13
              i32.const 1
              i32.add
              local.tee 13
              local.get 6
              i32.lt_s
              br_if 0 (;@5;)
            end
            local.get 4
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 10
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=4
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
        local.get 10
        local.get 11
        i32.store
        local.get 10
        local.get 4
        i32.store offset=4
      end
      local.get 1
      local.get 1
      i32.load offset=48
      i32.const 1
      i32.add
      i32.store offset=48
      local.get 1
      local.get 1
      i32.load offset=52
      local.get 4
      i32.load offset=304
      i32.const 0
      i32.ne
      i32.add
      i32.store offset=52
      local.get 1
      local.get 1
      i32.load offset=40
      local.get 4
      i32.load offset=308
      i32.add
      i32.store offset=40
      local.get 1
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.store offset=300
        local.get 4
        local.get 2
        i32.store offset=296
      end
      local.get 1
      i32.load offset=20
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.store offset=20
      end
      local.get 1
      local.get 4
      i32.store offset=16
      block  ;; label = @2
        local.get 7
        i32.load offset=4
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
      i32.load
      local.set 2
      local.get 0
      local.get 9
      i32.store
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
    call $fn_2632
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 12
      i32.const 1
      call $fn_255
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1239
  ;; Direct callers in the API: pencil_path_make_line, pencil_path_make_polygon
  (func $fn_1239 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i64.load align=4
    local.tee 12
    i64.store offset=8
    local.get 4
    local.get 12
    i64.store offset=16
    i32.const 0
    local.set 1
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load offset=12
            local.tee 5
            i32.const 0
            local.get 2
            local.get 5
            i32.const 1
            i32.ne
            i32.or
            select
            i32.eqz
            if  ;; label = @5
              call $fn_2665
              local.tee 1
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 4
              local.get 1
              i32.store offset=28
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              i32.const 536870911
              i32.gt_u
              br_if 0 (;@5;)
              local.get 5
              i32.const 3
              i32.shl
              local.tee 8
              i32.const -97
              i32.gt_u
              br_if 0 (;@5;)
              local.get 8
              i32.const 96
              i32.add
              local.tee 3
              local.get 2
              local.get 5
              i32.add
              local.tee 9
              i32.add
              local.tee 6
              local.get 3
              i32.lt_u
              br_if 0 (;@5;)
              local.get 6
              call $allocate_or_abort_207
              local.tee 1
              i32.const 1
              i32.store
              local.get 1
              i32.const 4
              i32.add
              local.tee 3
              i32.const 0
              i32.store offset=8
              local.get 3
              i32.const 0
              i32.store8 offset=4
              local.get 3
              i32.const 1
              i32.store
              local.get 3
              i64.const 17179869184
              i64.store offset=24 align=4
              local.get 3
              local.get 3
              i32.const 12
              i32.add
              i32.store offset=20
              local.get 1
              i64.const 0
              i64.store offset=68 align=4
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=52 align=4
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=36 align=4
              i32.const 908552
              i64.const 1
              i64.atomic.rmw.add
              local.tee 12
              i64.const 4611686018427387904
              i64.ge_u
              br_if 2 (;@3;)
              local.get 1
              i32.const 0
              i32.store8 offset=92
              local.get 1
              i32.const 0
              i32.store16 offset=90
              local.get 1
              i32.const 4
              i32.store8 offset=88
              local.get 1
              local.get 12
              i64.store offset=80
              local.get 1
              local.get 9
              i32.store offset=56
              local.get 1
              i32.const 0
              i32.store offset=48
              local.get 1
              local.get 5
              i32.store offset=40
              local.get 1
              local.get 1
              i32.const 96
              i32.add
              local.tee 3
              i32.store offset=36
              local.get 1
              local.get 3
              local.get 8
              i32.add
              local.tee 3
              i32.store offset=52
              local.get 1
              local.get 3
              i32.store offset=44
            end
            local.get 4
            i64.load offset=8 align=4
            local.tee 12
            i64.const 32
            i64.shr_u
            local.tee 13
            i32.wrap_i64
            local.set 3
            local.get 13
            local.get 1
            i64.load offset=36 align=4
            local.tee 14
            i64.const 32
            i64.shr_u
            i64.ne
            if  ;; label = @5
              call $fn_1808
            end
            block  ;; label = @5
              local.get 3
              i32.const 3
              i32.shl
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              i32.wrap_i64
              local.get 12
              i32.wrap_i64
              local.get 3
              memory.copy
            end
            local.get 1
            i32.load offset=56
            local.tee 8
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=52
            local.tee 9
            i32.const 0
            i32.store8
            local.get 5
            i32.const 2
            i32.ge_u
            if  ;; label = @5
              i32.const 1
              local.set 3
              local.get 8
              i32.const 1
              i32.sub
              local.tee 6
              local.get 5
              i32.const 2
              i32.sub
              local.tee 10
              local.get 6
              local.get 10
              i32.lt_u
              select
              i32.const 1
              i32.add
              local.tee 6
              i32.const 16
              i32.gt_u
              if  ;; label = @6
                local.get 9
                i32.const 1
                i32.add
                local.set 10
                local.get 6
                local.get 6
                i32.const 15
                i32.and
                local.tee 3
                i32.const 16
                local.get 3
                select
                i32.sub
                local.tee 11
                i32.const 1
                i32.add
                local.set 3
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 6
                  local.get 10
                  i32.add
                  v128.const i32x4 0x01010101 0x01010101 0x01010101 0x01010101
                  v128.store align=1
                  local.get 6
                  i32.const 16
                  i32.add
                  local.tee 6
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              loop  ;; label = @6
                local.get 3
                local.get 8
                i32.eq
                br_if 4 (;@2;)
                local.get 3
                local.get 9
                i32.add
                i32.const 1
                i32.store8
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            if  ;; label = @5
              local.get 8
              local.get 9
              i32.add
              i32.const 1
              i32.sub
              i32.const 5
              i32.store8
            end
            local.get 4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=40
                  local.tee 3
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=60 align=4
                    local.get 1
                    i32.const 0
                    i32.store8 offset=89
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1
                  i32.store8 offset=89
                  local.get 1
                  i32.load offset=36
                  local.set 2
                  block  ;; label = @8
                    local.get 8
                    i32.const 1
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 9
                    i32.add
                    i32.const 1
                    i32.sub
                    i32.load8_u
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 3
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 5
                    i32.const 8
                    i32.sub
                    f32.load
                    local.tee 15
                    local.get 15
                    f32.sub
                    local.get 5
                    i32.const 4
                    i32.sub
                    f32.load
                    f32.mul
                    local.tee 15
                    local.get 15
                    f32.ne
                    br_if 2 (;@6;)
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 3
                  end
                  local.get 7
                  local.get 3
                  i32.store offset=44
                  local.get 7
                  local.get 2
                  i32.store offset=40
                  local.get 7
                  local.get 7
                  i64.load offset=40 align=4
                  i64.store offset=8
                  local.get 7
                  i32.const 20
                  i32.add
                  local.get 7
                  i32.const 8
                  i32.add
                  call $fn_458
                  local.get 7
                  i32.load8_u offset=36
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 7
                  v128.load offset=20 align=4
                  v128.store offset=60 align=4
                end
                local.get 1
                i32.const 1
                i32.atomic.rmw.add
                drop
                local.get 1
                br 1 (;@5;)
              end
              i32.const 0
            end
            i32.store offset=28
            local.get 1
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 4
            i32.add
            call $fn_962
            local.get 1
            call $free
          end
          local.get 7
          i32.const 48
          i32.add
          global.set 0
          br 2 (;@1;)
        end
        call $fn_3586
      end
      unreachable
    end
    block  ;; label = @1
      local.get 4
      i32.load offset=28
      br_if 0 (;@1;)
      call $fn_729
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 4
      i32.load offset=28
      local.set 1
      local.get 4
      local.get 2
      i32.store offset=28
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
      call $fn_566
      call $free
    end
    local.get 4
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store8 offset=5
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1240
  ;; Public source: antifilldot8(int, int, int, int, SkBlitter*, bool) | src/core/SkScan_Antihair.cpp | match: exact
  (func $fn_1240 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 8
      i32.shr_s
      local.tee 6
      local.get 3
      i32.const 1
      i32.sub
      i32.const 8
      i32.shr_s
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 2
        local.get 3
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        local.get 4
        call $fn_3552
        return
      end
      local.get 1
      i32.const 255
      i32.and
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 2
        i32.const 256
        local.get 1
        i32.sub
        local.get 4
        call $fn_3552
        local.get 6
        i32.const 1
        i32.add
        local.set 6
      end
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.shr_s
        local.tee 9
        local.get 6
        i32.sub
        local.tee 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.const 8
          i32.shr_s
          local.tee 1
          local.get 2
          i32.const 1
          i32.sub
          i32.const 8
          i32.shr_s
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.const -1
            i32.xor
            i32.add
            local.set 5
            br 1 (;@3;)
          end
          local.get 0
          i32.const 255
          i32.and
          if (result i32)  ;; label = @4
            local.get 4
            local.get 1
            local.get 6
            local.get 7
            i32.const 0
            local.get 0
            i32.sub
            i32.const 255
            i32.and
            local.get 4
            i32.load
            i32.load offset=16
            call_indirect (type 9)
            local.get 1
            i32.const 1
            i32.add
          else
            local.get 1
          end
          local.set 8
          local.get 2
          i32.const 8
          i32.shr_s
          local.set 1
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 8
            i32.sub
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            local.get 8
            local.get 6
            local.get 5
            local.get 7
            local.get 4
            i32.load
            i32.load offset=20
            call_indirect (type 9)
          end
          local.get 2
          local.set 5
          local.get 2
          i32.const 255
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 1
        local.get 6
        local.get 7
        local.get 5
        i32.const 255
        i32.and
        local.get 4
        i32.load
        i32.load offset=16
        call_indirect (type 9)
      end
      local.get 3
      i32.const 255
      i32.and
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 9
      local.get 2
      local.get 1
      local.get 4
      call $fn_3552
    end)
  ;; Function 1241
  ;; Public source: SkPictureData::getImage(SkReadBuffer*) const | src/core/SkPicturePlayback.cpp | match: exact
  (func $fn_1241 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      call $fn_269
      local.tee 2
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=120
        i32.lt_s
        br_if 1 (;@1;)
      end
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
      if (result i32)  ;; label = @2
        i32.const 0
      else
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=120
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=116
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
      end
      return
    end
    unreachable)
  ;; Function 1242
  (func $fn_1242 (type 2) (param i32 i32)
    local.get 0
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
    local.get 0
    local.get 1
    call $fn_911
    local.get 0
    local.get 1
    i32.load offset=52
    i32.store offset=52
    local.get 0
    local.get 1
    i32.load offset=56
    i32.store offset=56
    local.get 1
    i32.const 0
    i32.store offset=56)
  ;; Function 1243
  ;; Public source: SkAAClipBlitterWrapper::init(SkRasterClip const&, SkBlitter*) | src/core/SkRasterClip.cpp | match: exact
  (func $fn_1243 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.load8_u offset=40
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 20
      i32.add
      local.tee 3
      call $fn_723
      drop
      local.get 0
      local.get 3
      i32.store offset=40
      local.get 0
      local.get 2
      i32.store offset=36
      local.get 0
      local.get 1
      v128.load offset=20 align=4
      v128.store offset=44 align=4
      local.get 0
      i32.const 24
      i32.add
      local.set 2
      local.get 0
      local.set 1
    end
    local.get 0
    local.get 2
    i32.store offset=1116
    local.get 0
    local.get 1
    i32.store offset=1112)
  ;; Function 1244
  ;; Public source: SkAAClipBlitterWrapper::SkAAClipBlitterWrapper(SkRasterClip const&, SkBlitter*) | src/core/SkRasterClip.cpp | match: exact
  (func $fn_1244 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const -1
    i32.store offset=16
    local.get 0
    i32.const 914296
    i32.store offset=24
    local.get 0
    i64.const 0
    i64.store offset=28 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=44 align=4
    local.get 0
    i32.const 0
    i32.store offset=1104
    local.get 0
    i64.const 0
    i64.store offset=1096
    local.get 0
    i64.const 4398046511104
    i64.store offset=64
    local.get 0
    local.get 1
    i32.load8_u offset=40
    if (result i32)  ;; label = @1
      local.get 2
    else
      local.get 0
      local.get 1
      i32.const 20
      i32.add
      local.tee 3
      call $fn_723
      drop
      local.get 0
      local.get 3
      i32.store offset=40
      local.get 0
      local.get 2
      i32.store offset=36
      local.get 0
      local.get 1
      v128.load offset=20 align=4
      v128.store offset=44 align=4
      local.get 0
      local.set 1
      local.get 0
      i32.const 24
      i32.add
    end
    i32.store offset=1116
    local.get 0
    local.get 1
    i32.store offset=1112
    local.get 0)
  ;; Function 1245
  ;; Public source: SkAAClipBlitterWrapper::SkAAClipBlitterWrapper() | src/core/SkRasterClip.cpp | match: exact
  (func $fn_1245 (type 1) (param i32) (result i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const -1
    i32.store offset=16
    local.get 0
    i32.const 914296
    i32.store offset=24
    local.get 0
    i64.const 0
    i64.store offset=28 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=44 align=4
    local.get 0
    i32.const 0
    i32.store offset=1104
    local.get 0
    i64.const 0
    i64.store offset=1096
    local.get 0
    i64.const 4398046511104
    i64.store offset=64
    local.get 0)
  ;; Function 1246
  ;; Public source: SkRRect::transform(SkMatrix const&) const | src/core/SkRRect.cpp | match: exact
  (func $fn_1246 (type 4) (param i32 i32 i32)
    (local i32 i32 v128 v128 v128 f32 f32 f32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load offset=36
    local.tee 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 4
      i32.const 15
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 0
        local.get 1
        i32.load offset=48
        i32.store offset=48
        local.get 0
        local.get 1
        v128.load offset=32 align=4
        v128.store offset=32 align=4
        local.get 0
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 0
        i32.const 1
        i32.store8 offset=52
        br 1 (;@1;)
      end
      local.get 4
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        call $fn_252
        local.tee 4
        i32.store offset=36
      end
      local.get 4
      i32.const 16
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=52
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=48
      i32.eqz
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 1
        i32.store8 offset=52
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=208 align=8
      local.get 2
      local.get 3
      i32.const 208
      i32.add
      local.get 1
      call $fn_259
      drop
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          f32.load offset=208
          local.tee 8
          local.get 8
          f32.sub
          local.get 3
          f32.load offset=212
          local.tee 9
          f32.mul
          local.get 3
          f32.load offset=216
          local.tee 10
          f32.mul
          local.get 3
          f32.load offset=220
          local.tee 11
          f32.mul
          local.tee 12
          local.get 12
          f32.ne
          br_if 0 (;@3;)
          local.get 8
          local.get 10
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          local.get 11
          f32.lt
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=52
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=48
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 0
          i32.const 0
          i32.store offset=48
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32 align=4
          block  ;; label = @4
            local.get 3
            f32.load offset=208
            local.tee 8
            local.get 8
            f32.sub
            local.get 3
            f32.load offset=212
            local.tee 9
            f32.mul
            local.get 3
            f32.load offset=216
            local.tee 10
            f32.mul
            local.get 3
            f32.load offset=220
            local.tee 11
            f32.mul
            local.tee 12
            local.get 12
            f32.ne
            if  ;; label = @5
              local.get 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 0
              i32.const 0
              i32.store offset=48
              local.get 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=32 align=4
              local.get 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              br 1 (;@4;)
            end
            local.get 0
            local.get 11
            local.get 9
            local.get 9
            local.get 11
            f32.lt
            select
            local.tee 12
            f32.store offset=12
            local.get 0
            local.get 10
            local.get 8
            local.get 8
            local.get 10
            f32.lt
            select
            local.tee 13
            f32.store offset=8
            local.get 0
            local.get 11
            local.get 9
            local.get 9
            local.get 11
            f32.gt
            select
            local.tee 9
            f32.store offset=4
            local.get 0
            local.get 10
            local.get 8
            local.get 8
            local.get 10
            f32.gt
            select
            local.tee 8
            f32.store
            local.get 8
            local.get 13
            f32.lt
            local.get 9
            local.get 12
            f32.lt
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 0
              i32.const 0
              i32.store offset=48
              local.get 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=32 align=4
              br 1 (;@4;)
            end
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=32 align=4
            local.get 0
            i32.const 1
            i32.store offset=48
          end
          local.get 0
          i32.const 1
          i32.store8 offset=52
          br 2 (;@1;)
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=4
        block  ;; label = @3
          local.get 3
          i32.const 208
          i32.add
          local.tee 1
          v128.load64_zero align=4
          local.tee 5
          local.get 5
          f32x4.sub
          f32x4.extract_lane 0
          local.get 5
          f32x4.extract_lane 1
          f32.mul
          local.get 1
          v128.load64_zero offset=8 align=4
          local.tee 6
          f32x4.extract_lane 0
          f32.mul
          local.get 6
          f32x4.extract_lane 1
          f32.mul
          local.tee 8
          local.get 8
          f32.ne
          if  ;; label = @4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i32.const 0
            i32.store offset=48
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=32 align=4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            br 1 (;@3;)
          end
          local.get 0
          local.get 5
          local.get 6
          f32x4.pmin
          local.tee 7
          local.get 5
          local.get 6
          f32x4.pmax
          local.tee 5
          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
          v128.store align=4
          local.get 7
          f32x4.extract_lane 0
          local.get 5
          f32x4.extract_lane 0
          f32.lt
          local.get 7
          f32x4.extract_lane 1
          local.get 5
          f32x4.extract_lane 1
          f32.lt
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 0
            i32.const 0
            i32.store offset=48
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=32 align=4
            br 1 (;@3;)
          end
          local.get 5
          f64x2.promote_low_f32x4
          local.get 7
          f64x2.promote_low_f32x4
          f64x2.sub
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.mul
          local.tee 5
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.splat
          local.get 5
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 1
          local.tee 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          f32x4.eq
          local.tee 5
          i64x2.extract_lane 0
          local.get 5
          i64x2.extend_low_i32x4_s
          i64x2.extract_lane 1
          i64.or
          i32.wrap_i64
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 2
            i32.store offset=48
            local.get 0
            local.get 6
            local.get 5
            i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
            local.tee 5
            v128.store offset=32 align=4
            local.get 0
            local.get 5
            v128.store offset=16 align=4
            br 1 (;@3;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32 align=4
          local.get 0
          i32.const 1
          i32.store offset=48
        end
        local.get 0
        i32.const 1
        i32.store8 offset=52
        br 1 (;@1;)
      end
      local.get 3
      i32.const 48
      i32.add
      local.get 1
      i32.const 0
      i32.const 6
      call $fn_2136
      local.set 1
      local.get 3
      i32.const 13
      i32.store offset=228
      local.get 3
      local.get 1
      i32.const 52
      i32.add
      local.tee 4
      i32.store offset=224
      local.get 3
      local.get 3
      i64.load offset=224 align=4
      i64.store offset=16
      local.get 3
      local.get 4
      i64.extend_i32_u
      i64.const 55834574848
      i64.or
      local.tee 14
      i64.store offset=232
      local.get 3
      local.get 14
      i64.store offset=24
      local.get 2
      local.get 3
      i32.const 24
      i32.add
      local.get 3
      i32.const 16
      i32.add
      call $fn_362
      local.get 3
      local.get 1
      i64.load
      local.tee 14
      i64.store offset=40
      local.get 3
      local.get 1
      i64.load offset=8
      local.tee 15
      i64.store offset=32
      local.get 3
      local.get 14
      i64.store offset=8
      local.get 3
      local.get 15
      i64.store
      local.get 0
      local.get 3
      i32.const 208
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $fn_3594
      local.get 0
      i32.const 1
      i32.store8 offset=52
    end
    local.get 3
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 1247
  ;; Public source: SkRRect::checkCornerContainment(float, float) const | src/core/SkRRect.cpp | match: exact
  (func $fn_1247 (type 61) (param i32 f32 f32) (result i32)
    (local f32 f32 f32 i32)
    local.get 0
    f32.load
    local.set 3
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=48
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 0
          f32.load offset=4
          f64.promote_f32
          local.get 0
          f32.load offset=12
          f64.promote_f32
          f64.add
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f32.demote_f64
          local.set 4
          local.get 3
          f64.promote_f32
          local.get 0
          f32.load offset=8
          f64.promote_f32
          f64.add
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f32.demote_f64
          local.set 5
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          local.get 3
          local.get 0
          f32.load offset=16
          f32.add
          local.tee 5
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          f32.load offset=4
          local.get 0
          f32.load offset=20
          f32.add
          local.tee 4
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          local.get 3
          local.get 0
          f32.load offset=40
          f32.add
          local.tee 5
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          f32.load offset=12
          local.get 0
          f32.load offset=44
          f32.sub
          local.tee 4
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          i32.const 3
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          local.get 0
          f32.load offset=8
          local.tee 3
          local.get 0
          f32.load offset=24
          f32.sub
          local.tee 5
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          f32.load offset=4
          local.get 0
          f32.load offset=28
          f32.add
          local.tee 4
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1
          br 1 (;@2;)
        end
        i32.const 1
        local.set 6
        local.get 1
        local.get 3
        local.get 0
        f32.load offset=32
        f32.sub
        local.tee 5
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        f32.load offset=12
        local.get 0
        f32.load offset=36
        f32.sub
        local.tee 4
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        i32.const 2
      end
      local.set 6
      local.get 1
      local.get 5
      f32.sub
      local.tee 1
      local.get 1
      f32.mul
      local.get 0
      local.get 6
      i32.const 3
      i32.shl
      i32.add
      local.tee 0
      f32.load offset=20
      local.tee 1
      local.get 1
      f32.mul
      f32.mul
      local.get 2
      local.get 4
      f32.sub
      local.tee 2
      local.get 2
      f32.mul
      local.get 0
      f32.load offset=16
      local.tee 2
      local.get 2
      f32.mul
      f32.mul
      f32.add
      local.get 1
      local.get 2
      f32.mul
      local.tee 1
      local.get 1
      f32.mul
      f32.le
      local.set 6
    end
    local.get 6)
  ;; Function 1248
  ;; Public source: SkMaskBuilder::AllocImage(unsigned long, SkMaskBuilder::AllocType) | src/core/SkMask.cpp | match: exact
  (func $fn_1248 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 3
    i32.add
    i32.const -4
    i32.and
    i32.const 3
    i32.const 2
    local.get 1
    i32.const 1
    i32.eq
    select
    call $fn_313)
  ;; Function 1249
  ;; Public source: is_equal(std::type_info const*, std::type_info const*, bool) | match: exact
  (func $fn_1249 (type 5) (param i32 i32 i32) (result i32)
    local.get 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.eq
      return
    end
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load offset=4
    call $fn_235
    i32.eqz)
  ;; Function 1250
  ;; Public source: std::__2::time_get<wchar_t, std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>>>::get(std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>>, std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>>, std::__2::ios_base&, unsigned int&, tm*, wchar_t const*, wchar_t const*) const | match: likely
  (func $fn_1250 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 2
    i32.store offset=8
    local.get 8
    local.get 1
    i32.store offset=12
    local.get 8
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=4
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 8
    i32.const 4
    i32.add
    i32.const 1872104
    call $fn_350
    local.set 9
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    i32.const 0
    i32.store
    i32.const 0
    local.set 1
    block  ;; label = @1
      loop  ;; label = @2
        local.get 6
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 8
          i32.const 12
          i32.add
          local.get 8
          i32.const 8
          i32.add
          call $fn_426
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 9
            local.get 6
            i32.load
            i32.const 0
            local.get 9
            i32.load
            i32.load offset=52
            call_indirect (type 5)
            i32.const 37
            i32.eq
            if  ;; label = @5
              local.get 6
              i32.const 4
              i32.add
              local.get 7
              i32.eq
              br_if 2 (;@3;)
              i32.const 0
              local.set 2
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  local.get 6
                  i32.load offset=4
                  i32.const 0
                  local.get 9
                  i32.load
                  i32.load offset=52
                  call_indirect (type 5)
                  local.tee 1
                  i32.const 69
                  i32.eq
                  br_if 0 (;@7;)
                  i32.const 4
                  local.set 10
                  local.get 1
                  i32.const 255
                  i32.and
                  i32.const 48
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  br 1 (;@6;)
                end
                local.get 6
                i32.const 8
                i32.add
                local.get 7
                i32.eq
                br_if 3 (;@3;)
                i32.const 8
                local.set 10
                local.get 1
                local.set 2
                local.get 9
                local.get 6
                i32.load offset=8
                i32.const 0
                local.get 9
                i32.load
                i32.load offset=52
                call_indirect (type 5)
              end
              local.set 1
              local.get 8
              local.get 0
              local.get 8
              i32.load offset=12
              local.get 8
              i32.load offset=8
              local.get 3
              local.get 4
              local.get 5
              local.get 1
              local.get 2
              local.get 0
              i32.load
              i32.load offset=36
              call_indirect (type 15)
              i32.store offset=12
              local.get 6
              local.get 10
              i32.add
              i32.const 4
              i32.add
              local.set 6
              br 1 (;@4;)
            end
            local.get 9
            i32.const 1
            local.get 6
            i32.load
            local.get 9
            i32.load
            i32.load offset=12
            call_indirect (type 5)
            if  ;; label = @5
              loop  ;; label = @6
                local.get 7
                local.get 6
                i32.const 4
                i32.add
                local.tee 6
                i32.ne
                if  ;; label = @7
                  local.get 9
                  i32.const 1
                  local.get 6
                  i32.load
                  local.get 9
                  i32.load
                  i32.load offset=12
                  call_indirect (type 5)
                  br_if 1 (;@6;)
                end
              end
              loop  ;; label = @6
                local.get 8
                i32.const 12
                i32.add
                local.get 8
                i32.const 8
                i32.add
                call $fn_426
                br_if 2 (;@4;)
                local.get 9
                i32.const 1
                block (result i32)  ;; label = @7
                  local.get 8
                  i32.load offset=12
                  local.tee 1
                  i32.load offset=12
                  local.tee 2
                  local.get 1
                  i32.load offset=16
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=36
                    call_indirect (type 1)
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.load
                end
                local.get 9
                i32.load
                i32.load offset=12
                call_indirect (type 5)
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                call $fn_835
                drop
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 9
            block (result i32)  ;; label = @5
              local.get 8
              i32.load offset=12
              local.tee 1
              i32.load offset=12
              local.tee 2
              local.get 1
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 2
              i32.load
            end
            local.get 9
            i32.load
            i32.load offset=28
            call_indirect (type 3)
            local.get 9
            local.get 6
            i32.load
            local.get 9
            i32.load
            i32.load offset=28
            call_indirect (type 3)
            i32.eq
            if  ;; label = @5
              local.get 1
              call $fn_835
              drop
              local.get 6
              i32.const 4
              i32.add
              local.set 6
              br 1 (;@4;)
            end
            local.get 4
            i32.const 4
            i32.store
          end
          local.get 4
          i32.load
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 4
      i32.const 4
      i32.store
    end
    local.get 8
    i32.const 12
    i32.add
    local.get 8
    i32.const 8
    i32.add
    call $fn_426
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 8
    i32.load offset=12
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1251
  ;; Public source: std::__2::time_get<char, std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>>::get(std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>, std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>, std::__2::ios_base&, unsigned int&, tm*, char const*, char const*) const | match: likely
  (func $fn_1251 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 2
    i32.store offset=8
    local.get 8
    local.get 1
    i32.store offset=12
    local.get 8
    local.get 3
    i32.load offset=28
    local.tee 1
    i32.store offset=4
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 8
    i32.const 4
    i32.add
    i32.const 1872112
    call $fn_350
    local.set 9
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    i32.const 0
    i32.store
    i32.const 0
    local.set 1
    block  ;; label = @1
      loop  ;; label = @2
        local.get 6
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 8
          i32.const 12
          i32.add
          local.get 8
          i32.const 8
          i32.add
          call $fn_411
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 9
            local.get 6
            i32.load8_s
            i32.const 0
            local.get 9
            i32.load
            i32.load offset=36
            call_indirect (type 5)
            i32.const 37
            i32.eq
            if  ;; label = @5
              local.get 6
              i32.const 1
              i32.add
              local.get 7
              i32.eq
              br_if 2 (;@3;)
              i32.const 0
              local.set 2
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  local.get 6
                  i32.load8_s offset=1
                  i32.const 0
                  local.get 9
                  i32.load
                  i32.load offset=36
                  call_indirect (type 5)
                  local.tee 1
                  i32.const 69
                  i32.eq
                  br_if 0 (;@7;)
                  i32.const 1
                  local.set 10
                  local.get 1
                  i32.const 255
                  i32.and
                  i32.const 48
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  br 1 (;@6;)
                end
                local.get 6
                i32.const 2
                i32.add
                local.get 7
                i32.eq
                br_if 3 (;@3;)
                i32.const 2
                local.set 10
                local.get 1
                local.set 2
                local.get 9
                local.get 6
                i32.load8_s offset=2
                i32.const 0
                local.get 9
                i32.load
                i32.load offset=36
                call_indirect (type 5)
              end
              local.set 1
              local.get 8
              local.get 0
              local.get 8
              i32.load offset=12
              local.get 8
              i32.load offset=8
              local.get 3
              local.get 4
              local.get 5
              local.get 1
              local.get 2
              local.get 0
              i32.load
              i32.load offset=36
              call_indirect (type 15)
              i32.store offset=12
              local.get 6
              local.get 10
              i32.add
              i32.const 1
              i32.add
              local.set 6
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 6
              i32.load8_s
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 9
              i32.load offset=8
              local.tee 2
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load8_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load8_s
                  local.tee 1
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load8_u
                  i32.const 1
                  i32.and
                  br_if 1 (;@6;)
                end
              end
              loop  ;; label = @6
                local.get 8
                i32.const 12
                i32.add
                local.get 8
                i32.const 8
                i32.add
                call $fn_411
                br_if 2 (;@4;)
                block (result i32)  ;; label = @7
                  local.get 8
                  i32.load offset=12
                  local.tee 1
                  i32.load offset=12
                  local.tee 2
                  local.get 1
                  i32.load offset=16
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=36
                    call_indirect (type 1)
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.load8_u
                end
                local.tee 2
                i32.const 128
                i32.and
                br_if 2 (;@4;)
                local.get 9
                i32.load offset=8
                local.get 2
                i32.const 127
                i32.and
                i32.const 2
                i32.shl
                i32.add
                i32.load8_u
                i32.const 1
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                call $fn_794
                drop
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 9
            block (result i32)  ;; label = @5
              local.get 8
              i32.load offset=12
              local.tee 1
              i32.load offset=12
              local.tee 2
              local.get 1
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=36
                call_indirect (type 1)
                br 1 (;@5;)
              end
              local.get 2
              i32.load8_u
            end
            i32.extend8_s
            local.get 9
            i32.load
            i32.load offset=12
            call_indirect (type 3)
            local.get 9
            local.get 6
            i32.load8_s
            local.get 9
            i32.load
            i32.load offset=12
            call_indirect (type 3)
            i32.eq
            if  ;; label = @5
              local.get 1
              call $fn_794
              drop
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              br 1 (;@4;)
            end
            local.get 4
            i32.const 4
            i32.store
          end
          local.get 4
          i32.load
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 4
      i32.const 4
      i32.store
    end
    local.get 8
    i32.const 12
    i32.add
    local.get 8
    i32.const 8
    i32.add
    call $fn_411
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 2
      i32.or
      i32.store
    end
    local.get 8
    i32.load offset=12
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1252
  ;; Public source: SkRasterPipeline::appendStore(SkColorType, SkRasterPipelineContexts::MemoryCtx const*) | src/core/SkRasterPipeline.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1252 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    i32.const 20
    local.set 3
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
                                                              local.get 1
                                                              i32.const 1
                                                              i32.sub
                                                              br_table 27 (;@2;) 3 (;@26;) 4 (;@25;) 26 (;@3;) 15 (;@14;) 23 (;@6;) 10 (;@19;) 16 (;@13;) 17 (;@12;) 18 (;@11;) 19 (;@10;) 21 (;@8;) 14 (;@15;) 22 (;@7;) 12 (;@17;) 12 (;@17;) 20 (;@9;) 13 (;@16;) 5 (;@24;) 2 (;@27;) 7 (;@22;) 9 (;@20;) 1 (;@28;) 6 (;@23;) 8 (;@21;) 11 (;@18;) 25 (;@4;) 0 (;@29;) 24 (;@5;) 28 (;@1;)
                                                            end
                                                            i32.const 38
                                                            local.set 3
                                                            br 26 (;@2;)
                                                          end
                                                          i32.const 124
                                                          local.set 3
                                                          br 25 (;@2;)
                                                        end
                                                        i32.const 140
                                                        local.set 3
                                                        br 24 (;@2;)
                                                      end
                                                      i32.const 24
                                                      local.set 3
                                                      br 23 (;@2;)
                                                    end
                                                    i32.const 28
                                                    local.set 3
                                                    br 22 (;@2;)
                                                  end
                                                  i32.const 36
                                                  local.set 3
                                                  br 21 (;@2;)
                                                end
                                                i32.const 128
                                                local.set 3
                                                br 20 (;@2;)
                                              end
                                              i32.const 144
                                              local.set 3
                                              br 19 (;@2;)
                                            end
                                            i32.const 132
                                            local.set 3
                                            br 18 (;@2;)
                                          end
                                          i32.const 148
                                          local.set 3
                                          br 17 (;@2;)
                                        end
                                        i32.const 156
                                        local.set 3
                                        br 16 (;@2;)
                                      end
                                      i32.const 120
                                      local.set 3
                                      br 15 (;@2;)
                                    end
                                    i32.const 136
                                    local.set 3
                                    br 14 (;@2;)
                                  end
                                  i32.const 152
                                  local.set 3
                                  br 13 (;@2;)
                                end
                                i32.const 164
                                local.set 3
                                br 12 (;@2;)
                              end
                              local.get 0
                              i32.load offset=8
                              local.set 5
                              i32.const 0
                              local.get 0
                              i32.load
                              local.tee 3
                              i32.load offset=4
                              local.tee 1
                              i32.sub
                              i32.const 3
                              i32.and
                              local.tee 4
                              i32.const 12
                              i32.or
                              local.get 3
                              i32.load offset=8
                              local.get 1
                              i32.sub
                              i32.gt_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 12
                                i32.const 4
                                call $fn_232
                                i32.const 0
                                local.get 3
                                i32.load offset=4
                                local.tee 1
                                i32.sub
                                i32.const 3
                                i32.and
                                local.set 4
                              end
                              local.get 3
                              local.get 1
                              local.get 4
                              i32.add
                              local.tee 1
                              i32.const 12
                              i32.add
                              i32.store offset=4
                              local.get 1
                              i64.const 8
                              i64.store offset=4 align=4
                              local.get 1
                              local.get 5
                              i32.store
                              local.get 0
                              local.get 1
                              i32.store offset=8
                              local.get 0
                              local.get 0
                              i32.load offset=16
                              i32.const 1
                              i32.add
                              i32.store offset=16
                              br 10 (;@3;)
                            end
                            local.get 0
                            i32.load offset=8
                            local.set 5
                            i32.const 0
                            local.get 0
                            i32.load
                            local.tee 3
                            i32.load offset=4
                            local.tee 1
                            i32.sub
                            i32.const 3
                            i32.and
                            local.tee 4
                            i32.const 12
                            i32.or
                            local.get 3
                            i32.load offset=8
                            local.get 1
                            i32.sub
                            i32.gt_u
                            if  ;; label = @13
                              local.get 3
                              i32.const 12
                              i32.const 4
                              call $fn_232
                              i32.const 0
                              local.get 3
                              i32.load offset=4
                              local.tee 1
                              i32.sub
                              i32.const 3
                              i32.and
                              local.set 4
                            end
                            local.get 3
                            local.get 1
                            local.get 4
                            i32.add
                            local.tee 1
                            i32.const 12
                            i32.add
                            i32.store offset=4
                            local.get 1
                            i64.const 11
                            i64.store offset=4 align=4
                            local.get 1
                            local.get 5
                            i32.store
                            local.get 0
                            local.get 1
                            i32.store offset=8
                            local.get 0
                            local.get 0
                            i32.load offset=16
                            i32.const 1
                            i32.add
                            i32.store offset=16
                            i32.const 156
                            local.set 3
                            br 10 (;@2;)
                          end
                          local.get 0
                          i32.load offset=8
                          local.set 5
                          i32.const 0
                          local.get 0
                          i32.load
                          local.tee 3
                          i32.load offset=4
                          local.tee 1
                          i32.sub
                          i32.const 3
                          i32.and
                          local.tee 4
                          i32.const 12
                          i32.or
                          local.get 3
                          i32.load offset=8
                          local.get 1
                          i32.sub
                          i32.gt_u
                          if  ;; label = @12
                            local.get 3
                            i32.const 12
                            i32.const 4
                            call $fn_232
                            i32.const 0
                            local.get 3
                            i32.load offset=4
                            local.tee 1
                            i32.sub
                            i32.const 3
                            i32.and
                            local.set 4
                          end
                          local.get 3
                          local.get 1
                          local.get 4
                          i32.add
                          local.tee 1
                          i32.const 12
                          i32.add
                          i32.store offset=4
                          local.get 1
                          i64.const 8
                          i64.store offset=4 align=4
                          local.get 1
                          local.get 5
                          i32.store
                          local.get 0
                          local.get 1
                          i32.store offset=8
                          local.get 0
                          local.get 0
                          i32.load offset=16
                          i32.const 1
                          i32.add
                          i32.store offset=16
                          i32.const 156
                          local.set 3
                          br 9 (;@2;)
                        end
                        local.get 0
                        i32.load offset=8
                        local.set 6
                        i32.const 0
                        local.get 0
                        i32.load
                        local.tee 1
                        i32.load offset=4
                        local.tee 3
                        i32.sub
                        i32.const 3
                        i32.and
                        local.tee 4
                        i32.const 12
                        i32.or
                        local.get 1
                        i32.load offset=8
                        local.get 3
                        i32.sub
                        i32.gt_u
                        if  ;; label = @11
                          local.get 1
                          i32.const 12
                          i32.const 4
                          call $fn_232
                          i32.const 0
                          local.get 1
                          i32.load offset=4
                          local.tee 3
                          i32.sub
                          i32.const 3
                          i32.and
                          local.set 4
                        end
                        local.get 1
                        local.get 3
                        local.get 4
                        i32.add
                        local.tee 5
                        i32.const 12
                        i32.add
                        i32.store offset=4
                        local.get 5
                        i64.const 8
                        i64.store offset=4 align=4
                        local.get 5
                        local.get 6
                        i32.store
                        local.get 0
                        local.get 5
                        i32.store offset=8
                        local.get 0
                        local.get 0
                        i32.load offset=16
                        i32.const 1
                        i32.add
                        local.tee 1
                        i32.store offset=16
                        i32.const 0
                        local.get 0
                        i32.load
                        local.tee 6
                        i32.load offset=4
                        local.tee 4
                        i32.sub
                        i32.const 3
                        i32.and
                        local.tee 3
                        i32.const 12
                        i32.or
                        local.get 6
                        i32.load offset=8
                        local.get 4
                        i32.sub
                        i32.gt_u
                        if  ;; label = @11
                          local.get 6
                          i32.const 12
                          i32.const 4
                          call $fn_232
                          i32.const 0
                          local.get 6
                          i32.load offset=4
                          local.tee 4
                          i32.sub
                          i32.const 3
                          i32.and
                          local.set 3
                          local.get 0
                          i32.load offset=16
                          local.set 1
                        end
                        local.get 6
                        local.get 3
                        local.get 4
                        i32.add
                        local.tee 3
                        i32.const 12
                        i32.add
                        i32.store offset=4
                        local.get 3
                        i64.const 11
                        i64.store offset=4 align=4
                        local.get 3
                        local.get 5
                        i32.store
                        local.get 0
                        local.get 1
                        i32.const 1
                        i32.add
                        i32.store offset=16
                        local.get 0
                        local.get 3
                        i32.store offset=8
                        i32.const 156
                        local.set 3
                        br 8 (;@2;)
                      end
                      local.get 0
                      i32.load offset=8
                      local.set 6
                      i32.const 0
                      local.get 0
                      i32.load
                      local.tee 1
                      i32.load offset=4
                      local.tee 3
                      i32.sub
                      i32.const 3
                      i32.and
                      local.tee 4
                      i32.const 12
                      i32.or
                      local.get 1
                      i32.load offset=8
                      local.get 3
                      i32.sub
                      i32.gt_u
                      if  ;; label = @10
                        local.get 1
                        i32.const 12
                        i32.const 4
                        call $fn_232
                        i32.const 0
                        local.get 1
                        i32.load offset=4
                        local.tee 3
                        i32.sub
                        i32.const 3
                        i32.and
                        local.set 4
                      end
                      local.get 1
                      local.get 3
                      local.get 4
                      i32.add
                      local.tee 5
                      i32.const 12
                      i32.add
                      i32.store offset=4
                      local.get 5
                      i64.const 8
                      i64.store offset=4 align=4
                      local.get 5
                      local.get 6
                      i32.store
                      local.get 0
                      local.get 5
                      i32.store offset=8
                      local.get 0
                      local.get 0
                      i32.load offset=16
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.store offset=16
                      i32.const 0
                      local.get 0
                      i32.load
                      local.tee 6
                      i32.load offset=4
                      local.tee 4
                      i32.sub
                      i32.const 3
                      i32.and
                      local.tee 3
                      i32.const 12
                      i32.or
                      local.get 6
                      i32.load offset=8
                      local.get 4
                      i32.sub
                      i32.gt_u
                      if  ;; label = @10
                        local.get 6
                        i32.const 12
                        i32.const 4
                        call $fn_232
                        i32.const 0
                        local.get 6
                        i32.load offset=4
                        local.tee 4
                        i32.sub
                        i32.const 3
                        i32.and
                        local.set 3
                        local.get 0
                        i32.load offset=16
                        local.set 1
                      end
                      local.get 6
                      local.get 3
                      local.get 4
                      i32.add
                      local.tee 3
                      i32.const 12
                      i32.add
                      i32.store offset=4
                      local.get 3
                      i64.const 11
                      i64.store offset=4 align=4
                      local.get 3
                      local.get 5
                      i32.store
                      local.get 0
                      local.get 1
                      i32.const 1
                      i32.add
                      i32.store offset=16
                      local.get 0
                      local.get 3
                      i32.store offset=8
                      i32.const 160
                      local.set 3
                      br 7 (;@2;)
                    end
                    local.get 0
                    i32.load offset=8
                    local.set 5
                    i32.const 0
                    local.get 0
                    i32.load
                    local.tee 3
                    i32.load offset=4
                    local.tee 1
                    i32.sub
                    i32.const 3
                    i32.and
                    local.tee 4
                    i32.const 12
                    i32.or
                    local.get 3
                    i32.load offset=8
                    local.get 1
                    i32.sub
                    i32.gt_u
                    if  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.const 4
                      call $fn_232
                      i32.const 0
                      local.get 3
                      i32.load offset=4
                      local.tee 1
                      i32.sub
                      i32.const 3
                      i32.and
                      local.set 4
                    end
                    local.get 3
                    local.get 1
                    local.get 4
                    i32.add
                    local.tee 1
                    i32.const 12
                    i32.add
                    i32.store offset=4
                    local.get 1
                    i64.const 8
                    i64.store offset=4 align=4
                    local.get 1
                    local.get 5
                    i32.store
                    local.get 0
                    local.get 1
                    i32.store offset=8
                    local.get 0
                    local.get 0
                    i32.load offset=16
                    i32.const 1
                    i32.add
                    i32.store offset=16
                    i32.const 136
                    local.set 3
                    br 6 (;@2;)
                  end
                  local.get 0
                  i32.load offset=8
                  local.set 5
                  i32.const 0
                  local.get 0
                  i32.load
                  local.tee 3
                  i32.load offset=4
                  local.tee 1
                  i32.sub
                  i32.const 3
                  i32.and
                  local.tee 4
                  i32.const 12
                  i32.or
                  local.get 3
                  i32.load offset=8
                  local.get 1
                  i32.sub
                  i32.gt_u
                  if  ;; label = @8
                    local.get 3
                    i32.const 12
                    i32.const 4
                    call $fn_232
                    i32.const 0
                    local.get 3
                    i32.load offset=4
                    local.tee 1
                    i32.sub
                    i32.const 3
                    i32.and
                    local.set 4
                  end
                  local.get 3
                  local.get 1
                  local.get 4
                  i32.add
                  local.tee 1
                  i32.const 12
                  i32.add
                  i32.store offset=4
                  local.get 1
                  i64.const 11
                  i64.store offset=4 align=4
                  local.get 1
                  local.get 5
                  i32.store
                  local.get 0
                  local.get 1
                  i32.store offset=8
                  local.get 0
                  local.get 0
                  i32.load offset=16
                  i32.const 1
                  i32.add
                  i32.store offset=16
                  i32.const 169
                  local.set 3
                  br 5 (;@2;)
                end
                local.get 0
                i32.load offset=8
                local.set 6
                i32.const 0
                local.get 0
                i32.load
                local.tee 5
                i32.load offset=4
                local.tee 4
                i32.sub
                i32.const 3
                i32.and
                local.tee 1
                i32.const 12
                i32.or
                local.get 5
                i32.load offset=8
                local.get 4
                i32.sub
                i32.gt_u
                if  ;; label = @7
                  local.get 5
                  i32.const 12
                  i32.const 4
                  call $fn_232
                  i32.const 0
                  local.get 5
                  i32.load offset=4
                  local.tee 4
                  i32.sub
                  i32.const 3
                  i32.and
                  local.set 1
                end
                local.get 5
                local.get 1
                local.get 4
                i32.add
                local.tee 1
                i32.const 12
                i32.add
                i32.store offset=4
                local.get 1
                i64.const 43
                i64.store offset=4 align=4
                local.get 1
                local.get 6
                i32.store
                local.get 0
                local.get 1
                i32.store offset=8
                local.get 0
                local.get 0
                i32.load offset=16
                i32.const 1
                i32.add
                i32.store offset=16
                br 4 (;@2;)
              end
              local.get 0
              i32.load offset=8
              local.set 5
              i32.const 0
              local.get 0
              i32.load
              local.tee 3
              i32.load offset=4
              local.tee 1
              i32.sub
              i32.const 3
              i32.and
              local.tee 4
              i32.const 12
              i32.or
              local.get 3
              i32.load offset=8
              local.get 1
              i32.sub
              i32.gt_u
              if  ;; label = @6
                local.get 3
                i32.const 12
                i32.const 4
                call $fn_232
                i32.const 0
                local.get 3
                i32.load offset=4
                local.tee 1
                i32.sub
                i32.const 3
                i32.and
                local.set 4
              end
              local.get 3
              local.get 1
              local.get 4
              i32.add
              local.tee 1
              i32.const 12
              i32.add
              i32.store offset=4
              local.get 1
              i64.const 11
              i64.store offset=4 align=4
              local.get 1
              local.get 5
              i32.store
              local.get 0
              local.get 1
              i32.store offset=8
              local.get 0
              local.get 0
              i32.load offset=16
              i32.const 1
              i32.add
              i32.store offset=16
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=8
            local.set 6
            i32.const 0
            local.get 0
            i32.load
            local.tee 1
            i32.load offset=4
            local.tee 3
            i32.sub
            i32.const 3
            i32.and
            local.tee 4
            i32.const 12
            i32.or
            local.get 1
            i32.load offset=8
            local.get 3
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 1
              i32.const 12
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 1
              i32.load offset=4
              local.tee 3
              i32.sub
              i32.const 3
              i32.and
              local.set 4
            end
            local.get 1
            local.get 3
            local.get 4
            i32.add
            local.tee 5
            i32.const 12
            i32.add
            i32.store offset=4
            local.get 5
            i64.const 8
            i64.store offset=4 align=4
            local.get 5
            local.get 6
            i32.store
            local.get 0
            local.get 5
            i32.store offset=8
            local.get 0
            local.get 0
            i32.load offset=16
            i32.const 1
            i32.add
            local.tee 1
            i32.store offset=16
            i32.const 0
            local.get 0
            i32.load
            local.tee 6
            i32.load offset=4
            local.tee 4
            i32.sub
            i32.const 3
            i32.and
            local.tee 3
            i32.const 12
            i32.or
            local.get 6
            i32.load offset=8
            local.get 4
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 6
              i32.const 12
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 6
              i32.load offset=4
              local.tee 4
              i32.sub
              i32.const 3
              i32.and
              local.set 3
              local.get 0
              i32.load offset=16
              local.set 1
            end
            local.get 6
            local.get 3
            local.get 4
            i32.add
            local.tee 3
            i32.const 12
            i32.add
            i32.store offset=4
            local.get 3
            i64.const 11
            i64.store offset=4 align=4
            local.get 3
            local.get 5
            i32.store
            local.get 0
            local.get 1
            i32.const 1
            i32.add
            i32.store offset=16
            local.get 0
            local.get 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 0
          i32.const 128464
          call $via_image_encode_to_bytes_1253
        end
        i32.const 32
        local.set 3
      end
      local.get 0
      local.get 3
      local.get 2
      call $via_image_encode_to_bytes_227
    end)
  ;; Function 1253
  ;; Public source: SkRasterPipeline::appendTransferFunction(skcms_TransferFunction const&) | src/core/SkRasterPipeline.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1253 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 0
                i32.const 0
                call $fn_603
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 5 (;@1;)
              end
              local.get 0
              i32.load
              local.tee 4
              i32.load offset=8
              local.get 4
              i32.load offset=4
              local.tee 3
              i32.sub
              local.set 5
              i32.const 0
              local.get 3
              i32.sub
              i32.const 3
              i32.and
              local.tee 2
              i32.const 12
              i32.or
              local.set 6
              local.get 0
              i32.load offset=8
              local.set 7
              block  ;; label = @6
                local.get 1
                v128.load offset=4 align=4
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                f32x4.ne
                v128.any_true
                br_if 0 (;@6;)
                local.get 1
                f32.load offset=20
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                local.get 1
                f32.load offset=24
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 5
                local.get 6
                i32.lt_u
                if (result i32)  ;; label = @7
                  local.get 4
                  i32.const 12
                  i32.const 4
                  call $fn_232
                  i32.const 0
                  local.get 4
                  i32.load offset=4
                  local.tee 3
                  i32.sub
                  i32.const 3
                  i32.and
                else
                  local.get 2
                end
                local.get 3
                i32.add
                local.tee 2
                i32.const 12
                i32.add
                i32.store offset=4
                local.get 2
                local.get 1
                i32.store offset=8
                local.get 2
                i32.const 185
                i32.store offset=4
                local.get 2
                local.get 7
                i32.store
                br 4 (;@2;)
              end
              local.get 4
              local.get 5
              local.get 6
              i32.lt_u
              if (result i32)  ;; label = @6
                local.get 4
                i32.const 12
                i32.const 4
                call $fn_232
                i32.const 0
                local.get 4
                i32.load offset=4
                local.tee 3
                i32.sub
                i32.const 3
                i32.and
              else
                local.get 2
              end
              local.get 3
              i32.add
              local.tee 2
              i32.const 12
              i32.add
              i32.store offset=4
              local.get 2
              local.get 1
              i32.store offset=8
              local.get 2
              i32.const 184
              i32.store offset=4
              local.get 2
              local.get 7
              i32.store
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=8
            local.set 5
            i32.const 0
            local.get 0
            i32.load
            local.tee 3
            i32.load offset=4
            local.tee 4
            i32.sub
            i32.const 3
            i32.and
            local.tee 2
            i32.const 12
            i32.or
            local.get 3
            i32.load offset=8
            local.get 4
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 3
              i32.const 12
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 3
              i32.load offset=4
              local.tee 4
              i32.sub
              i32.const 3
              i32.and
              local.set 2
            end
            local.get 3
            local.get 2
            local.get 4
            i32.add
            local.tee 2
            i32.const 12
            i32.add
            i32.store offset=4
            local.get 2
            local.get 1
            i32.store offset=8
            local.get 2
            i32.const 186
            i32.store offset=4
            local.get 2
            local.get 5
            i32.store
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=8
          local.set 5
          i32.const 0
          local.get 0
          i32.load
          local.tee 3
          i32.load offset=4
          local.tee 4
          i32.sub
          i32.const 3
          i32.and
          local.tee 2
          i32.const 12
          i32.or
          local.get 3
          i32.load offset=8
          local.get 4
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 3
            i32.const 12
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 3
            i32.load offset=4
            local.tee 4
            i32.sub
            i32.const 3
            i32.and
            local.set 2
          end
          local.get 3
          local.get 2
          local.get 4
          i32.add
          local.tee 2
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 2
          local.get 1
          i32.store offset=8
          local.get 2
          i32.const 187
          i32.store offset=4
          local.get 2
          local.get 5
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.set 5
        i32.const 0
        local.get 0
        i32.load
        local.tee 3
        i32.load offset=4
        local.tee 4
        i32.sub
        i32.const 3
        i32.and
        local.tee 2
        i32.const 12
        i32.or
        local.get 3
        i32.load offset=8
        local.get 4
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 3
          i32.const 12
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 3
          i32.load offset=4
          local.tee 4
          i32.sub
          i32.const 3
          i32.and
          local.set 2
        end
        local.get 3
        local.get 2
        local.get 4
        i32.add
        local.tee 2
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 2
        i32.const 188
        i32.store offset=4
        local.get 2
        local.get 5
        i32.store
      end
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
    end)
  ;; Function 1254
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::__move_assign[abi:nqn230103](std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>&, std::__2::integral_constant<bool, true>) | match: likely
  (func $fn_1254 (type 2) (param i32 i32)
    local.get 0
    i32.load8_s offset=11
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      drop
      local.get 0
      i32.load
      call $free
    end
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 1
    i32.const 0
    i32.store8 offset=11
    local.get 1
    i32.const 0
    i32.store8)
  ;; Function 1255
  (func $fn_1255 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 0
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end)
  ;; Function 1256
  ;; Public source: vsnprintf | match: likely
  (func $fn_1256 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 0
    local.get 4
    i32.const 158
    i32.add
    local.get 1
    select
    local.tee 0
    i32.store offset=148
    local.get 4
    local.get 1
    local.get 1
    i32.const 0
    i32.ne
    i32.sub
    i32.store offset=152
    local.get 4
    i32.const 0
    i32.const 144
    memory.fill
    local.get 4
    i32.const -1
    i32.store offset=76
    local.get 4
    i32.const 9033
    i32.store offset=36
    local.get 4
    i32.const -1
    i32.store offset=80
    local.get 4
    local.get 4
    i32.const 159
    i32.add
    i32.store offset=44
    local.get 4
    local.get 4
    i32.const 148
    i32.add
    i32.store offset=84
    local.get 0
    i32.const 0
    i32.store8
    local.get 4
    local.get 2
    local.get 3
    i32.const 9035
    i32.const 9036
    call $fn_2143
    local.get 4
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 1257
  ;; Public source: SkTDStorage::append(void const*, int) | src/core/SkTDArray.cpp | match: exact
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $fn_1257 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=12
    local.get 2
    local.get 1
    call $fn_1581
    drop)
  ;; Function 1258
  ;; Public source: log10 | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1258 (type 53) (param f64) (result f64)
    (local f64 f64 f64 f64 f64 f64 i64 i64 i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          local.tee 7
          i64.const 4503599627370495
          i64.le_s
          if  ;; label = @4
            local.get 0
            f64.const 0x0p+0 (;=0;)
            f64.eq
            if  ;; label = @5
              f64.const -inf (;=-inf;)
              return
            end
            local.get 7
            i64.const 0
            i64.ge_s
            br_if 1 (;@3;)
            local.get 0
            local.get 0
            f64.sub
            f64.const 0x0p+0 (;=0;)
            f64.div
            return
          end
          local.get 7
          i64.const 9218868437227405311
          i64.gt_u
          br_if 2 (;@1;)
          i32.const -1023
          local.set 9
          local.get 7
          i64.const 32
          i64.shr_u
          local.tee 8
          i64.const 1072693248
          i64.ne
          if  ;; label = @4
            local.get 8
            i32.wrap_i64
            br 2 (;@2;)
          end
          i32.const 1072693248
          local.get 7
          i32.wrap_i64
          br_if 1 (;@2;)
          drop
          f64.const 0x0p+0 (;=0;)
          return
        end
        i32.const -1077
        local.set 9
        local.get 0
        f64.const 0x1p+54 (;=1.80144e+16;)
        f64.mul
        i64.reinterpret_f64
        local.tee 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
      end
      i32.const 614242
      i32.add
      local.tee 10
      i32.const 20
      i32.shr_u
      local.get 9
      i32.add
      f64.convert_i32_s
      local.tee 5
      f64.const 0x1.34413509f6p-2 (;=0.30103;)
      f64.mul
      local.tee 1
      local.get 7
      i64.const 4294967295
      i64.and
      local.get 10
      i32.const 1048575
      i32.and
      i32.const 1072079006
      i32.add
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      f64.reinterpret_i64
      f64.const -0x1p+0 (;=-1;)
      f64.add
      local.tee 0
      local.get 0
      local.get 0
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f64.mul
      local.tee 3
      f64.sub
      i64.reinterpret_f64
      i64.const -4294967296
      i64.and
      f64.reinterpret_i64
      local.tee 4
      f64.const 0x1.bcb7b152p-2 (;=0.434294;)
      f64.mul
      local.tee 2
      f64.add
      local.tee 6
      local.get 2
      local.get 1
      local.get 6
      f64.sub
      f64.add
      local.get 0
      local.get 0
      f64.const 0x1p+1 (;=2;)
      f64.add
      f64.div
      local.tee 1
      local.get 3
      local.get 1
      local.get 1
      f64.mul
      local.tee 2
      local.get 2
      f64.mul
      local.tee 1
      local.get 1
      local.get 1
      f64.const 0x1.39a09d078c69fp-3 (;=0.153138;)
      f64.mul
      f64.const 0x1.c71c51d8e78afp-3 (;=0.222222;)
      f64.add
      f64.mul
      f64.const 0x1.999999997fa04p-2 (;=0.4;)
      f64.add
      f64.mul
      local.get 2
      local.get 1
      local.get 1
      local.get 1
      f64.const 0x1.2f112df3e5244p-3 (;=0.147982;)
      f64.mul
      f64.const 0x1.7466496cb03dep-3 (;=0.181836;)
      f64.add
      f64.mul
      f64.const 0x1.2492494229359p-2 (;=0.285714;)
      f64.add
      f64.mul
      f64.const 0x1.5555555555593p-1 (;=0.666667;)
      f64.add
      f64.mul
      f64.add
      f64.add
      f64.mul
      local.get 0
      local.get 4
      f64.sub
      local.get 3
      f64.sub
      f64.add
      local.tee 0
      f64.const 0x1.bcb7b152p-2 (;=0.434294;)
      f64.mul
      local.get 5
      f64.const 0x1.9fef311f12b36p-42 (;=3.69424e-13;)
      f64.mul
      local.get 0
      local.get 4
      f64.add
      f64.const 0x1.b9438ca9aadd5p-36 (;=2.50829e-11;)
      f64.mul
      f64.add
      f64.add
      f64.add
      f64.add
      local.set 0
    end
    local.get 0)
  ;; Function 1259
  ;; Public source: GrGLTextureParameters::set(GrGLTextureParameters::SamplerOverriddenState const*, GrGLTextureParameters::NonsamplerState const&, unsigned long long) | src/gpu/ganesh/gl/GrGLTypesPriv.cpp | match: exact
  (func $fn_1259 (type 124) (param i32 i32 i32 i64)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=4
      v128.store offset=4 align=4
      local.get 0
      local.get 1
      i64.load offset=21 align=1
      i64.store offset=25 align=1
      local.get 0
      local.get 1
      i64.load offset=16 align=4
      i64.store offset=20 align=4
    end
    local.get 0
    local.get 2
    i64.load align=4
    i64.store offset=36 align=4
    local.get 0
    local.get 2
    i32.load8_u offset=8
    i32.store8 offset=44
    local.get 0
    local.get 3
    i64.store offset=48)
  ;; Function 1260
  (func $fn_1260 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1
    i32.store16 offset=120
    local.get 0
    i32.const -1
    i32.store offset=116
    local.get 0
    local.get 1
    i32.store offset=112
    local.get 0
    i64.const 0
    i64.store offset=104
    local.get 0
    i64.const 0
    i64.store offset=72
    local.get 0
    i64.const 0
    i64.store offset=36 align=4
    local.get 0
    i64.const 0
    i64.store offset=24
    local.get 0
    i64.const 1
    i64.store offset=4 align=4
    local.get 0
    local.get 0
    i32.const 72
    i32.add
    i32.store offset=68
    local.get 0
    local.get 0
    i32.const 36
    i32.add
    i32.store offset=32
    local.get 0
    i32.const 1849332
    i32.store
    loop  ;; label = @1
      i32.const 1849376
      i32.const 1
      i32.atomic.rmw.add
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 0
    local.get 1
    i32.store offset=124
    local.get 2
    i32.load offset=4
    local.tee 1
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      local.get 2
      i32.load
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 2
            local.get 0
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=136
            local.get 0
            local.get 2
            i32.store offset=128
            local.get 0
            local.get 1
            i32.store offset=132
            br 1 (;@3;)
          end
          local.get 0
          i32.const 128
          i32.add
          local.set 2
          local.get 0
          local.get 1
          i32.store8 offset=139
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 1261
  (func $fn_1261 (type 107) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 12
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 13
      local.get 13
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.load offset=8
      i32.load offset=120
      local.set 13
      local.get 2
      i32.load8_u offset=96
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 1)
      else
        i32.const 0
      end
      br_if 0 (;@1;)
      local.get 6
      if  ;; label = @2
        local.get 3
        i64.load align=4
        local.tee 16
        i32.wrap_i64
        local.get 16
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        call $fn_1024
        i32.const 0
        i32.ne
        local.set 14
      end
      local.get 13
      local.get 3
      local.get 2
      local.get 4
      local.get 5
      local.get 14
      i32.const 1
      call $fn_1280
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      if  ;; label = @2
        local.get 13
        local.get 5
        local.get 2
        local.get 13
        i32.load
        i32.load offset=36
        call_indirect (type 5)
        local.set 5
        local.get 13
        local.get 13
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        local.set 6
        i32.const 296
        call $allocate_or_abort_207
        local.get 12
        local.get 3
        i64.load align=4
        i64.store offset=56
        local.get 1
        i32.load
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.set 15
        local.get 12
        local.get 10
        i64.load align=4
        local.tee 16
        i64.store offset=48
        local.get 12
        local.get 12
        i64.load offset=56
        i64.store offset=8
        local.get 12
        local.get 16
        i64.store
        global.get 0
        i32.const 96
        i32.sub
        local.tee 3
        global.set 0
        local.get 3
        local.get 12
        i64.load offset=8 align=4
        local.tee 16
        i64.store offset=88
        local.get 3
        local.get 12
        i64.load align=4
        local.tee 17
        i64.store offset=80
        local.get 3
        local.get 16
        i64.store offset=40
        local.get 3
        local.get 17
        i64.store offset=32
        local.tee 1
        i32.const 104
        i32.add
        local.get 2
        local.get 3
        i32.const 40
        i32.add
        local.get 7
        local.get 8
        local.get 9
        local.get 6
        local.get 11
        local.get 3
        i32.const 32
        i32.add
        call $fn_6128
        local.get 3
        local.get 17
        i64.store offset=64
        local.get 3
        local.get 16
        i64.store offset=72
        local.get 3
        local.get 16
        i64.store offset=24
        local.get 3
        local.get 17
        i64.store offset=16
        local.get 1
        i32.const 1848932
        i32.load
        local.tee 2
        i32.store
        local.get 1
        local.get 2
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 1848936
        i32.load
        i32.store
        local.get 1
        i32.const 0
        i32.store16 offset=5 align=1
        local.get 1
        local.get 5
        i32.store8 offset=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=4
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 3
        local.get 17
        i64.store offset=48
        local.get 3
        local.get 16
        i64.store offset=56
        local.get 3
        local.get 16
        i64.store offset=8
        local.get 3
        local.get 17
        i64.store
        local.get 1
        i32.const 32
        i32.add
        local.tee 2
        i32.const 1848940
        i32.load
        local.tee 4
        i32.store
        local.get 2
        local.get 4
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 1848944
        i32.load
        i32.store
        local.get 2
        i64.const 0
        i64.store offset=20 align=4
        local.get 2
        local.get 2
        i32.const 20
        i32.add
        i32.store offset=16
        local.get 2
        local.get 15
        i32.eqz
        i32.store8 offset=13
        local.get 2
        i32.const 1
        i32.store8 offset=12
        local.get 2
        local.get 14
        i32.store offset=8
        local.get 2
        local.get 14
        i32.store8 offset=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=52 align=4
        local.get 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 4
        i32.load offset=108
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load offset=12
          i32.const 1
          i32.or
          i32.store offset=12
        end
        local.get 1
        i32.const 1848756
        i32.store
        i32.const 1848884
        i32.store
        local.get 2
        i32.const 1848800
        i32.store
        block  ;; label = @3
          local.get 1
          i32.load8_s offset=4
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 13
          i32.load8_u offset=17
          i32.const 64
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load offset=116
          i32.const 4
          i32.or
          i32.store offset=116
        end
        local.get 3
        i32.const 96
        i32.add
        global.set 0
        local.get 1
        i32.const 32
        i32.add
        local.set 15
        br 1 (;@1;)
      end
      i32.const 264
      call $allocate_or_abort_207
      local.set 4
      local.get 12
      local.get 3
      i64.load align=4
      i64.store offset=40
      local.get 1
      i32.load
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 3
      local.get 12
      local.get 10
      i64.load align=4
      local.tee 16
      i64.store offset=32
      local.get 12
      local.get 12
      i64.load offset=40
      i64.store offset=24
      local.get 12
      local.get 16
      i64.store offset=16
      global.get 0
      i32.const 32
      i32.sub
      local.tee 1
      global.set 0
      local.get 1
      local.get 12
      i64.load offset=24 align=4
      local.tee 16
      i64.store offset=24
      local.get 1
      local.get 12
      i64.load offset=16 align=4
      local.tee 17
      i64.store offset=16
      local.get 1
      local.get 16
      i64.store offset=8
      local.get 1
      local.get 17
      i64.store
      local.get 4
      i32.const 72
      i32.add
      local.get 2
      local.get 1
      i32.const 8
      i32.add
      local.get 7
      local.get 8
      local.get 9
      i32.const 0
      local.get 11
      local.get 1
      call $fn_6128
      local.get 4
      i32.const 1848572
      i32.store
      i32.const 1848656
      i32.store
      local.get 4
      i64.const 0
      i64.store offset=20 align=4
      local.get 4
      local.get 4
      i32.const 20
      i32.add
      i32.store offset=16
      local.get 4
      local.get 3
      i32.eqz
      i32.store8 offset=13
      local.get 4
      i32.const 1
      i32.store8 offset=12
      local.get 4
      local.get 14
      i32.store offset=8
      local.get 4
      local.get 14
      i32.store8 offset=4
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=52 align=4
      local.get 4
      i32.load offset=180
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 4
        i32.load offset=84
        i32.const 1
        i32.or
        i32.store offset=84
      end
      local.get 1
      i32.const 32
      i32.add
      global.set 0
      local.get 4
      local.set 15
    end
    local.get 0
    local.get 15
    i32.store
    local.get 12
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1262
  (func $fn_1262 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load
    local.tee 4
    local.get 4
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    local.get 2
    i32.eqz
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 2
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 4
      i32.store offset=4
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 4
      i32.add
      local.get 1
      call $fn_6124
      block  ;; label = @2
        local.get 3
        i32.load offset=4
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
      i32.load offset=4
      local.tee 0
      i32.const 8
      i32.add
      local.set 1
      local.get 0
      i32.const 1
      i32.atomic.rmw8.xchg_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        call $fn_435
      end
      local.get 3
      local.get 2
      i32.store offset=12
      local.get 0
      i32.const 12
      i32.add
      local.set 2
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.const 3
      i32.mul
      local.get 0
      i32.load offset=12
      i32.const 2
      i32.shl
      i32.le_s
      if  ;; label = @2
        local.get 2
        i32.const 4
        local.get 4
        i32.const 1
        i32.shl
        local.get 4
        i32.const 0
        i32.le_s
        select
        call $fn_3710
      end
      local.get 2
      local.get 3
      i32.const 12
      i32.add
      call $fn_3709
      local.get 1
      i32.const 0
      i32.atomic.store8
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1263
  ;; Public source: GrRecordingContext::OwnedArenas::get() | src/gpu/ganesh/GrRecordingContext.cpp | match: exact
  (func $fn_1263 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 16
      call $allocate_or_abort_207
      i32.const 0
      i32.const 0
      i32.const 1024
      call $fn_375
      local.set 3
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      local.get 3
      i32.store offset=4
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      call $fn_280
      call $free
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 2
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      i32.const 0
      call $fn_2803
      local.set 2
      local.get 1
      i32.load offset=8
      local.set 3
      local.get 1
      local.get 2
      i32.store offset=8
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      call $fn_438
      call $free
      local.get 1
      i32.load offset=8
      local.set 2
    end
    local.get 1
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 1264
  ;; Direct callers in the API: pencil_surface_flush, pencil_surface_sample_cnt
  (func $fn_1264 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load
    local.tee 5
    i32.load offset=16
    local.tee 6
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 6
      i32.const 48
      i32.add
      local.get 4
      i32.const 16
      i32.add
      i32.const 36844
      call $fn_236
      local.tee 5
      call $fn_352
      local.get 5
      call $fn_209
      drop
      local.get 1
      i32.load
      local.set 5
    end
    block  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      if  ;; label = @2
        local.get 3
        i32.load offset=24
        local.tee 1
        if  ;; label = @3
          local.get 3
          i32.load offset=28
          i32.const 0
          local.get 1
          call_indirect (type 2)
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=16
          local.tee 1
          if  ;; label = @4
            local.get 3
            i32.load offset=20
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=8
            local.get 4
            i32.const 16
            i32.add
            local.get 1
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=20
          local.get 1
          call_indirect (type 0)
        end
        local.get 0
        i32.const 0
        i32.store16 align=1
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      i32.load offset=36
      local.set 1
      local.get 4
      local.get 2
      i64.load align=4
      local.tee 7
      i64.store
      local.get 4
      local.get 7
      i64.store offset=8
      local.get 0
      local.get 1
      local.get 4
      local.get 3
      call $fn_3729
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1265
  ;; Public source: GrClip::GetPixelIBounds(SkRect const&, GrAA, GrClip::BoundsType) | src/gpu/ganesh/ClipStack.cpp (shared by several files) | match: exact
  (func $fn_1265 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 v128 v128)
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 7
      local.get 1
      f32.load offset=8
      local.tee 4
      f32.lt
      if  ;; label = @2
        local.get 1
        f32.load offset=4
        local.tee 6
        local.get 1
        f32.load offset=12
        local.tee 8
        f32.lt
        br_if 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      return
    end
    local.get 3
    i32.eqz
    if  ;; label = @1
      local.get 7
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      local.set 5
      block (result f32)  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 4
          f32.const -0x1.0624dep-10 (;=-0.001;)
          f32.add
          f32.const 0x1.99999ap-5 (;=0.05;)
          f32.add
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          local.tee 4
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 4
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 4
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 4
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          local.set 7
          v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
          local.get 6
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.add
          f32x4.splat
          local.get 5
          f32x4.replace_lane 1
          v128.const i32x4 0xbd4ccccd 0xbd4ccccd 0xbd4ccccd 0xbd4ccccd
          f32x4.add
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 9
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.splat
          local.get 9
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 1
          f32x4.pmin
          local.tee 9
          f32x4.extract_lane 0
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 9
          v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
          f32x4.gt
          local.tee 10
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          select
          local.set 6
          local.get 9
          f32x4.extract_lane 1
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 10
          i64x2.extend_low_i32x4_s
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          select
          local.set 5
          local.get 8
          f32.const -0x1.0624dep-10 (;=-0.001;)
          f32.add
          f32.const 0x1.99999ap-5 (;=0.05;)
          f32.add
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          br 1 (;@2;)
        end
        local.get 4
        f32.const -0x1.0624dep-10 (;=-0.001;)
        f32.add
        f32.ceil
        local.tee 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        local.set 7
        local.get 6
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.add
        f32.floor
        local.tee 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        local.set 6
        local.get 5
        f32.floor
        local.tee 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        local.set 5
        local.get 8
        f32.const -0x1.0624dep-10 (;=-0.001;)
        f32.add
        f32.ceil
      end
      local.set 4
      local.get 0
      local.get 5
      f32x4.splat
      local.get 6
      f32x4.replace_lane 1
      local.get 7
      f32x4.replace_lane 2
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      f32x4.replace_lane 3
      i32x4.trunc_sat_f32x4_s
      v128.store align=4
      return
    end
    local.get 7
    f32.const -0x1.0624dep-10 (;=-0.001;)
    f32.add
    local.set 5
    block (result f32)  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 4
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.add
        f32.const -0x1.99999ap-5 (;=-0.05;)
        f32.add
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.tee 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        local.set 7
        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
        local.get 6
        f32.const -0x1.0624dep-10 (;=-0.001;)
        f32.add
        f32x4.splat
        local.get 5
        f32x4.replace_lane 1
        v128.const i32x4 0x3d4ccccd 0x3d4ccccd 0x3d4ccccd 0x3d4ccccd
        f32x4.add
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 9
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.splat
        local.get 9
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 1
        f32x4.pmin
        local.tee 9
        f32x4.extract_lane 0
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 9
        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
        f32x4.gt
        local.tee 10
        i32x4.extract_lane 0
        i32.const 1
        i32.and
        select
        local.set 6
        local.get 9
        f32x4.extract_lane 1
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 10
        i64x2.extend_low_i32x4_s
        i32x4.extract_lane 2
        i32.const 1
        i32.and
        select
        local.set 5
        local.get 8
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.add
        f32.const -0x1.99999ap-5 (;=-0.05;)
        f32.add
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        br 1 (;@1;)
      end
      local.get 4
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      f32.floor
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      local.set 7
      local.get 6
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
      f32.ceil
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      local.set 6
      local.get 5
      f32.ceil
      local.tee 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 4
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 4
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      local.set 5
      local.get 8
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      f32.floor
    end
    local.set 4
    local.get 0
    local.get 5
    f32x4.splat
    local.get 6
    f32x4.replace_lane 1
    local.get 7
    f32x4.replace_lane 2
    local.get 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 4
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 4
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    f32x4.replace_lane 3
    i32x4.trunc_sat_f32x4_s
    v128.store align=4)
  ;; Function 1266
  ;; Public source: std::__2::enable_if<true, void>::type skgpu::tess::PatchWriter<skgpu::ganesh::VertexChunkPatchAllocator, skgpu::tess::Optional<(skgpu::tess::PatchAttribs)8>, skgpu::tess::Optional<(skgpu::tess::PatchAttribs)64>, skgpu::tess::Optional<(skgpu::tess::PatchAttribs)32>, skgpu::tess::AddTrianglesWhenChopping, skgpu::tess::DiscardFlatCurves>::writeTriangleStack<void>(skgpu::tess::MiddleOutPolygonTriangulator::PoppedTriangleStack&&) | src/gpu/ganesh/tessellate/PathTessellator.cpp | match: exact
  (func $fn_1266 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 i64 i64)
    local.get 1
    i32.load
    local.tee 2
    i32.const 388
    i32.add
    local.get 1
    i32.const 12
    i32.add
    local.get 2
    select
    i32.load
    local.tee 2
    local.get 1
    i32.load offset=12
    local.tee 6
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.const 44
      i32.add
      local.set 7
      local.get 1
      i64.load offset=4 align=4
      local.tee 15
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.tee 8
      f32.reinterpret_i32
      local.set 13
      local.get 15
      i32.wrap_i64
      local.tee 9
      f32.reinterpret_i32
      local.set 14
      loop  ;; label = @2
        local.get 2
        local.tee 1
        i32.const 12
        i32.sub
        local.tee 2
        i64.load align=4
        local.set 15
        local.get 1
        i64.load align=4
        local.set 16
        local.get 0
        i32.const 1098907648
        i32.store offset=28
        local.get 16
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 3
        local.get 15
        i32.wrap_i64
        local.set 4
        local.get 15
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 16
            i32.wrap_i64
            local.tee 10
            f32.reinterpret_i32
            local.tee 12
            local.get 14
            f32.ne
            br_if 0 (;@4;)
            local.get 4
            f32.reinterpret_i32
            local.get 12
            f32.ne
            br_if 0 (;@4;)
            local.get 3
            f32.reinterpret_i32
            local.tee 12
            local.get 13
            f32.ne
            br_if 0 (;@4;)
            local.get 5
            f32.reinterpret_i32
            local.get 12
            f32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=40
          local.tee 1
          f32.load
          f32.const 0x1p+4 (;=16;)
          f32.lt
          if  ;; label = @4
            local.get 1
            i32.const 1098907648
            i32.store
          end
          local.get 0
          f32.load offset=32
          local.tee 12
          local.get 1
          f32.load offset=4
          f32.gt
          if  ;; label = @4
            local.get 1
            local.get 12
            f32.store offset=4
          end
          local.get 0
          i32.load offset=36
          local.tee 11
          local.get 1
          i32.load offset=8
          i32.gt_s
          if  ;; label = @4
            local.get 1
            local.get 11
            i32.store offset=8
          end
          local.get 0
          local.get 0
          i32.load offset=64
          local.tee 1
          local.get 0
          i32.load offset=68
          i32.ge_s
          if (result i32)  ;; label = @4
            local.get 7
            call $fn_306
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=64
          else
            local.get 1
          end
          i32.const 1
          i32.add
          i32.store offset=64
          local.get 0
          local.get 0
          i32.load offset=60
          local.tee 1
          local.get 0
          i32.load offset=52
          i32.add
          i32.store offset=60
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i64.const 9187343241974906880
          i64.store offset=24 align=1
          local.get 1
          local.get 8
          i32.store offset=20 align=1
          local.get 1
          local.get 9
          i32.store offset=16 align=1
          local.get 1
          local.get 3
          i32.store offset=12 align=1
          local.get 1
          local.get 10
          i32.store offset=8 align=1
          local.get 1
          local.get 5
          i32.store offset=4 align=1
          local.get 1
          local.get 4
          i32.store align=1
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 32
            i32.add
            local.get 0
            i32.load8_u offset=96
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 1
            local.get 0
            i32.load offset=76
            i32.store offset=32 align=1
            local.get 1
            i32.const 36
            i32.add
            local.get 0
            i32.load8_u offset=92
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 1
            local.get 0
            i32.load offset=80
            i32.store offset=36 align=1
            local.get 1
            local.get 0
            i32.load offset=84
            i32.store offset=40 align=1
            local.get 1
            local.get 0
            i32.load offset=88
            i32.store offset=44 align=1
            local.get 1
            i32.const 48
            i32.add
          end
          local.get 0
          i32.load8_u
          i32.const 32
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1073741824
          i32.store align=1
        end
        local.get 2
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1267
  ;; Public source: skgpu::ganesh::SurfaceFillContext::fillRectWithFP(SkIRect const&, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/SurfaceFillContext.cpp | match: exact
  (func $fn_1267 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.load offset=16
        local.tee 4
        i32.load8_u offset=64
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 48
          i32.add
          local.get 3
          i32.const 16
          i32.add
          i32.const 74929
          call $fn_236
          local.tee 4
          call $fn_352
          local.get 4
          call $fn_209
          drop
        end
        local.get 3
        i32.const 0
        i32.store offset=24
        local.get 3
        i32.const 0
        i32.store offset=16
        local.get 3
        i32.const 0
        i32.store8 offset=28
        local.get 3
        local.get 2
        i32.store offset=20
        local.get 3
        i32.const 860720
        v128.load align=4
        v128.store offset=32 align=4
        local.get 3
        i32.const 16
        i32.add
        local.tee 2
        i32.const 1
        call $fn_2789
        local.get 0
        i32.load offset=4
        drop
        local.get 3
        local.get 1
        v128.load align=4
        f32x4.convert_i32x4_s
        v128.store
        local.get 0
        local.get 2
        i32.const 908636
        local.get 3
        i32.const 0
        call $fn_2783
        call $fn_6380
        local.get 3
        i32.load offset=24
        local.set 0
        local.get 3
        i32.const 0
        i32.store offset=24
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 3
        i32.load offset=20
        local.set 0
        local.get 3
        i32.const 0
        i32.store offset=20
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
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1268
  ;; Public source: GrSimpleMeshDrawOpHelper::finalizeProcessors(GrCaps const&, GrAppliedClip const*, GrClampType, GrProcessorAnalysisCoverage, SkRGBA4f<(SkAlphaType)2>*, bool*) | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelper.cpp | match: exact
  (func $fn_1268 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 6
    v128.load align=4
    v128.store offset=12 align=4
    local.get 8
    i32.const 3
    i32.const 1
    local.get 6
    f32.load offset=12
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    i32.store offset=8
    local.get 0
    i32.const 0
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        block (result i32)  ;; label = @3
          local.get 1
          i32.load
          local.tee 9
          if  ;; label = @4
            i32.const 1838316
            i32.load
            local.set 10
            block  ;; label = @5
              local.get 5
              br_if 0 (;@5;)
              local.get 3
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 5
                br 1 (;@5;)
              end
              local.get 3
              i32.load offset=52
              i32.const 0
              i32.ne
              local.set 5
            end
            local.get 8
            i32.const 28
            i32.add
            local.get 9
            local.get 8
            i32.const 8
            i32.add
            local.get 5
            local.get 3
            local.get 2
            local.get 4
            local.get 8
            i32.const 32
            i32.add
            call $fn_1269
            local.get 0
            local.get 8
            i32.load16_u offset=28
            local.tee 0
            i32.store16
            local.get 0
            i32.const 768
            i32.and
            i32.const 256
            i32.eq
            if  ;; label = @5
              local.get 8
              local.get 8
              v128.load offset=32 align=4
              v128.store offset=12 align=4
              local.get 0
              i32.const 2
              i32.shl
              i32.const 12
              i32.and
              br 2 (;@3;)
            end
            local.get 8
            i32.load offset=8
            local.get 1
            local.get 1
            i32.load8_u offset=5
            i32.const 243
            i32.and
            local.get 0
            i32.const 2
            i32.shl
            i32.const 12
            i32.and
            i32.or
            i32.store8 offset=5
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 0
          i32.const 34
          i32.store16
          i32.const 8
        end
        local.get 1
        i32.load8_u offset=5
        i32.const 243
        i32.and
        i32.or
        i32.store8 offset=5
      end
      local.get 6
      local.get 8
      v128.load offset=12 align=4
      v128.store align=4
    end
    local.get 7
    if  ;; label = @1
      i32.const 1
      local.set 1
      block  ;; label = @2
        local.get 6
        f32.load
        local.tee 11
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 11
        f32.const 0x1p+0 (;=1;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        f32.load offset=4
        local.tee 11
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 11
        f32.const 0x1p+0 (;=1;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        f32.load offset=8
        local.tee 11
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 11
        f32.const 0x1p+0 (;=1;)
        f32.le
        i32.eqz
        local.set 1
      end
      local.get 7
      local.get 1
      i32.store8
    end
    local.get 8
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1269
  ;; Public source: GrProcessorSet::finalize(GrProcessorAnalysisColor const&, GrProcessorAnalysisCoverage, GrAppliedClip const*, GrUserStencilSettings const*, GrCaps const&, GrClampType, SkRGBA4f<(SkAlphaType)2>*) | src/gpu/ganesh/GrProcessorSet.cpp | match: close
  (func $fn_1269 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 10
    global.set 0
    local.get 0
    i32.const 0
    i32.store
    i32.const 2
    i32.const 0
    local.get 3
    i32.const 2
    i32.ne
    select
    local.set 8
    local.get 10
    i32.const 36
    i32.add
    local.get 2
    local.get 1
    local.get 1
    i32.load
    i32.const 0
    i32.ne
    call $fn_3876
    local.set 9
    local.get 1
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=32
      local.tee 12
      i32.const 24
      i32.and
      i32.const 0
      i32.ne
      local.set 13
      i32.const 0
      local.get 12
      i32.const 1
      i32.and
      i32.sub
      local.get 8
      i32.and
      local.set 8
    end
    local.get 2
    i32.const 0
    i32.ne
    local.set 2
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=52
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 13
      local.get 4
      i32.load offset=32
      local.tee 4
      i32.const 24
      i32.and
      i32.const 0
      i32.ne
      i32.or
      local.set 13
      i32.const 1
      local.set 2
      local.get 8
      i32.const 0
      local.get 4
      i32.const 1
      i32.and
      i32.sub
      i32.and
      i32.const 2
      i32.and
      local.set 8
    end
    local.get 9
    i32.load offset=8
    local.tee 14
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 7
      local.get 9
      v128.load offset=12 align=4
      v128.store align=4
    end
    local.get 0
    local.get 8
    i32.const 256
    i32.const 0
    local.get 14
    select
    i32.or
    local.tee 16
    i32.store16
    local.get 10
    i32.const 2
    local.get 3
    i32.const 1
    i32.eq
    local.get 2
    i32.or
    local.get 3
    i32.const 2
    i32.eq
    select
    i32.store offset=32
    local.get 1
    i32.load offset=8
    local.set 2
    local.get 10
    block (result i32)  ;; label = @1
      local.get 9
      i32.load8_u offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 10
        local.get 9
        v128.load offset=12 align=4
        v128.store offset=16 align=4
        i32.const 3
        i32.const 1
        local.get 9
        f32.load offset=24
        f32.const 0x1p+0 (;=1;)
        f32.eq
        select
        br 1 (;@1;)
      end
      local.get 9
      i32.load8_u
      local.set 3
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      i32.const 2
      i32.const 0
      local.get 3
      select
    end
    i32.store offset=12
    i32.const 4
    local.set 4
    local.get 10
    i32.const 12
    i32.add
    local.set 7
    local.get 10
    i32.const 32
    i32.add
    local.set 12
    block (result i32)  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 7
        local.get 12
        local.get 5
        local.get 6
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 10)
        br 1 (;@1;)
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 3
      global.set 0
      block (result i32)  ;; label = @2
        local.get 12
        i32.load
        local.tee 15
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 3
          local.get 7
          i32.load
          i32.const 2
          i32.and
          i32.const 1
          i32.shr_u
          i32.const 120
          i32.mul
          local.get 15
          i32.const 0
          i32.ne
          i32.const 60
          i32.mul
          i32.add
          i32.const 859164
          i32.add
          i32.load
          i32.store offset=12
          local.get 3
          i32.load offset=12
          local.tee 2
          i32.const 29
          i32.shr_u
          i32.const 2
          i32.and
          local.get 5
          i32.load offset=12
          i32.load8_u offset=10
          i32.const -1
          i32.xor
          local.get 2
          i32.const 240
          i32.and
          i32.const 0
          i32.ne
          i32.and
          i32.or
          br 1 (;@2;)
        end
        local.get 3
        i32.const 859404
        i32.load
        i32.store offset=12
        local.get 3
        i32.load offset=12
        local.set 2
        block  ;; label = @3
          local.get 7
          i32.load8_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=12
          local.tee 11
          i32.load8_u offset=10
          br_if 0 (;@3;)
          local.get 11
          i32.load8_u offset=72
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          i32.const 4
          br 1 (;@2;)
        end
        i32.const 0
        local.get 2
        i32.const 240
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 5
        i32.load offset=12
        i32.load8_u offset=10
        i32.const 1
        i32.xor
      end
      local.tee 11
      local.get 11
      i32.const 4
      i32.or
      local.get 2
      i32.const 603979776
      i32.and
      i32.const 603979776
      i32.eq
      select
      local.set 11
      block  ;; label = @2
        local.get 2
        i32.const 134217728
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 268435456
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 15
          br_if 1 (;@2;)
          local.get 7
          i32.load
          i32.const 2
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 11
        i32.const 128
        i32.or
        local.set 11
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 11
    end
    local.tee 2
    local.get 2
    i32.const 2
    i32.or
    local.get 12
    i32.load
    select
    local.tee 2
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.const 48
      i32.or
      local.get 5
      i32.load offset=12
      i32.load8_u offset=72
      select
      local.set 2
    end
    local.get 2
    i32.const 16
    i32.and
    i32.eqz
    if  ;; label = @1
      i32.const 4
      i32.const 0
      local.get 9
      i32.load8_u offset=3
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 5
        i32.load offset=12
        i32.load8_u offset=72
        i32.const 1
        i32.xor
      else
        i32.const 0
      end
      i32.const 1
      i32.and
      select
      local.set 4
    end
    local.get 2
    local.get 8
    i32.and
    i32.const 2
    i32.and
    local.tee 7
    local.get 2
    i32.const 192
    i32.and
    local.get 16
    i32.const 305
    i32.and
    i32.or
    i32.const 8
    local.get 4
    i32.const 1
    i32.shl
    local.get 2
    i32.const 32
    i32.and
    select
    i32.or
    i32.or
    local.get 4
    i32.or
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 4
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            local.get 13
            local.get 9
            i32.load8_u offset=2
            i32.or
            i32.const 1
            i32.and
            local.get 4
            i32.const 508
            i32.and
            local.get 7
            i32.const 0
            local.get 9
            i32.load8_u offset=1
            select
            i32.or
            i32.or
            local.set 4
            local.get 1
            i32.load
            local.set 8
            local.get 14
            br_if 1 (;@3;)
            local.get 8
            local.set 3
            br 3 (;@1;)
          end
          local.get 4
          i32.const 254
          i32.and
          local.get 13
          i32.or
          i32.const 512
          i32.or
          local.set 4
          local.get 1
          i32.load
          local.tee 8
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 3 (;@1;)
          end
          local.get 1
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.store
        local.get 8
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 8
      local.get 8
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      local.get 1
      i32.load
      local.set 3
    end
    local.get 1
    i32.load offset=8
    local.set 2
    local.get 10
    block (result i32)  ;; label = @1
      local.get 9
      i32.load8_u offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 10
        local.get 9
        v128.load offset=12 align=4
        v128.store offset=16 align=4
        i32.const 3
        i32.const 1
        local.get 9
        f32.load offset=24
        f32.const 0x1p+0 (;=1;)
        f32.eq
        select
        br 1 (;@1;)
      end
      local.get 9
      i32.load8_u
      local.set 7
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      i32.const 2
      i32.const 0
      local.get 7
      select
    end
    i32.store offset=12
    local.get 10
    i32.const 8
    i32.add
    local.set 8
    local.get 10
    i32.const 12
    i32.add
    local.set 7
    local.get 10
    i32.load offset=32
    local.set 9
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 8
        local.get 2
        local.get 7
        local.get 9
        local.get 5
        local.get 6
        local.get 2
        i32.load
        i32.load
        call_indirect (type 11)
        br 1 (;@1;)
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 6
      global.set 0
      local.get 7
      i32.load
      local.set 2
      block  ;; label = @2
        local.get 9
        i32.const 2
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            local.get 9
            br_if 0 (;@4;)
            local.get 2
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load8_u offset=20
            i32.const 64
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 859276
            i32.load
            i32.store offset=12
            i32.const 20
            call $fn_357
            local.set 2
            local.get 6
            i32.load offset=12
            local.set 5
            local.get 2
            i32.const 1
            i32.store offset=8
            local.get 2
            i32.const 51
            i32.store offset=4
            local.get 2
            i32.const 0
            i32.store8 offset=12
            local.get 2
            i32.const 0
            i32.store8 offset=13
            local.get 2
            i32.const 1836372
            i32.store
            local.get 2
            local.get 5
            i32.store offset=16
            local.get 2
            i32.const 1836596
            i32.store
            local.get 8
            local.get 2
            i32.store
            br 2 (;@2;)
          end
          local.get 8
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=12
          local.tee 2
          i32.load8_u offset=10
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=72
          br_if 0 (;@3;)
          local.get 7
          f32.load offset=16
          local.tee 21
          f32.const 0x0p+0 (;=0;)
          f32.ne
          if  ;; label = @4
            f32.const 0x1p+0 (;=1;)
            local.get 21
            f32.div
            local.tee 17
            local.get 7
            f32.load offset=12
            f32.mul
            local.set 18
            local.get 17
            local.get 7
            f32.load offset=8
            f32.mul
            local.set 19
            local.get 17
            local.get 7
            f32.load offset=4
            f32.mul
            local.set 20
            local.get 21
            local.set 17
          end
          i32.const 36
          call $fn_357
          local.tee 2
          i32.const 1
          i32.store offset=8
          local.get 2
          i32.const 50
          i32.store offset=4
          local.get 2
          i32.const 0
          i32.store8 offset=12
          local.get 2
          i32.const 1
          i32.store8 offset=13
          local.get 2
          i32.const 1836372
          i32.store
          local.get 2
          local.get 17
          f32.store offset=32
          local.get 2
          i32.const 1065353216
          i32.store offset=28
          local.get 2
          local.get 18
          f32.store offset=24
          local.get 2
          local.get 19
          f32.store offset=20
          local.get 2
          local.get 20
          f32.store offset=16
          local.get 2
          i32.const 1836416
          i32.store
          local.get 8
          local.get 2
          i32.store
          br 1 (;@2;)
        end
        local.get 6
        i32.const 859404
        i32.load
        i32.store offset=8
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load8_u offset=8
            i32.const 240
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=12
            i32.load8_u offset=10
            br_if 0 (;@4;)
            i32.const 20
            call $fn_357
            local.tee 2
            i32.const 1
            i32.store offset=8
            local.get 2
            i32.const 56
            i32.store offset=4
            local.get 2
            i32.const 1
            i32.store8 offset=12
            local.get 2
            i32.const 1
            i32.store8 offset=13
            local.get 2
            i32.const 1836372
            i32.store
            local.get 2
            i32.const 1836640
            i32.store
            i32.const 3
            local.set 5
            br 1 (;@3;)
          end
          i32.const 20
          call $fn_357
          local.set 2
          local.get 6
          i32.load offset=8
          local.set 5
          local.get 2
          i32.const 1
          i32.store offset=8
          local.get 2
          i32.const 51
          i32.store offset=4
          local.get 2
          i32.const 0
          i32.store8 offset=12
          local.get 2
          i32.const 1
          i32.store8 offset=13
          local.get 2
          i32.const 1836372
          i32.store
          local.get 2
          i32.const 1836596
          i32.store
        end
        local.get 2
        local.get 5
        i32.store offset=16
        local.get 8
        local.get 2
        i32.store
      end
      local.get 6
      i32.const 16
      i32.add
      global.set 0
    end
    local.get 1
    local.get 10
    i32.load offset=8
    i32.store offset=8
    local.get 1
    local.get 1
    i32.load8_u offset=12
    i32.const 1
    i32.or
    i32.store8 offset=12
    local.get 0
    local.get 4
    i32.const 975
    i32.and
    i32.const 16
    i32.const 0
    local.get 3
    select
    i32.or
    i32.const 32
    i32.or
    i32.store16
    local.get 10
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1270
  ;; Public source: GrBufferAllocPool::~GrBufferAllocPool() | match: likely
  ;; Initial table slot: 7189
  (func $fn_1270 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1838244
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 1
          i32.const 140
          i32.sub
          i32.load offset=144
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=8
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          i32.const 140
          i32.sub
          local.tee 1
          i32.load offset=112
          if  ;; label = @4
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
        end
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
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
          if  ;; label = @4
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
          local.tee 1
          i32.store offset=12
          local.get 1
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 1
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.const 1
        i32.sub
        local.tee 1
        i32.store
        local.get 1
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=4
        local.get 3
        if  ;; label = @3
          local.get 3
          i32.const 4
          i32.sub
          local.tee 5
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.set 1
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 8
                i32.sub
                local.tee 1
                i32.load
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load offset=4
                i32.const 1
                i32.sub
                local.tee 6
                i32.store offset=4
                local.get 6
                br_if 0 (;@6;)
                local.get 4
                call $free_if_nonzero_208
              end
              local.get 1
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          call $free
        end
        local.get 2
        call $free
      end
      local.get 0
      i32.load offset=12
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 1
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 1
          i32.const 8
          i32.add
          local.tee 1
          local.get 3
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
      return
    end
    unreachable)
  ;; Function 1271
  (func $fn_1271 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    i32.load
    local.set 9
    local.get 8
    i64.const 4539628425446424576
    i64.store offset=36 align=4
    local.get 8
    local.get 3
    v128.load align=4
    v128.store offset=8 align=8
    local.get 8
    i64.const 4539628425446424576
    i64.store
    local.get 8
    i32.const 44
    i32.add
    local.get 9
    local.get 8
    i32.const 8
    i32.add
    local.get 4
    i32.const 0
    local.get 6
    local.get 7
    local.get 5
    local.get 8
    call $fn_2202
    local.set 4
    i32.const 124
    call $fn_357
    local.set 3
    local.get 0
    i32.load
    local.set 6
    local.get 0
    i32.const 0
    i32.store
    local.get 8
    local.get 0
    i32.load16_u offset=8
    i32.store16 offset=32
    local.get 8
    local.get 0
    i32.load offset=4
    i32.store offset=28
    local.get 4
    i32.load16_u offset=16
    local.set 5
    i32.const 1
    local.set 0
    block  ;; label = @1
      local.get 4
      i32.load8_u
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.load8_u offset=1
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        i32.const 7
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 4
        i32.load16_u offset=18
        i32.const 7
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 3
        i32.const 1
        local.get 1
        i32.const 1
        i32.eq
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 4
      f32.load offset=64
      f32.const 0x1p+0 (;=1;)
      f32.lt
      br_if 0 (;@1;)
      i32.const 3
      i32.const 1
      local.get 1
      i32.const 1
      i32.eq
      select
      local.set 0
    end
    local.get 3
    i32.const 45
    i32.store offset=4
    local.get 3
    i32.const 0
    i32.store8 offset=40
    local.get 3
    i32.const 0
    i32.store offset=36
    local.get 3
    i32.const 0
    i32.store offset=28
    local.get 3
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 3
    local.get 6
    i32.store offset=44
    local.get 3
    local.get 3
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 3
    i32.const 1837984
    i32.store
    local.get 3
    local.get 8
    i32.load16_u offset=32
    i32.store16 offset=52
    local.get 3
    local.get 8
    i32.load offset=28
    i32.store offset=48
    local.get 3
    local.get 4
    v128.load align=4
    v128.store offset=56 align=4
    local.get 3
    local.get 4
    v128.load offset=20 align=4
    v128.store offset=88 align=4
    local.get 4
    v128.load offset=36 align=4
    local.set 10
    local.get 3
    local.get 5
    i32.store16 offset=120
    local.get 3
    local.get 10
    v128.store offset=104 align=4
    local.get 4
    i32.load16_u offset=18
    local.set 1
    local.get 3
    local.get 0
    i32.const 16
    i32.or
    i32.store offset=32
    local.get 3
    local.get 1
    i32.store16 offset=122
    local.get 3
    local.get 4
    v128.load offset=52 align=4
    v128.store offset=72 align=4
    local.get 2
    local.get 3
    call $fn_675
    local.get 8
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 1272
  (func $fn_1272 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.load
    local.tee 2
    i32.store
    local.get 0
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 1
    i32.load offset=4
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
      call $fn_241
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
      call $fn_241
    end
    local.get 0)
  ;; Function 1273
  ;; Public source: GrImageInfo::makeColorType(GrColorType) const | src/gpu/ganesh/GrImageInfo.cpp | match: exact
  (func $fn_1273 (type 4) (param i32 i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    local.get 2
    call $fn_3870
    local.get 1
    i64.load offset=16 align=4
    local.set 4
    local.get 0
    local.get 3
    call $fn_1854
    local.get 4
    i64.store offset=16 align=4
    local.get 3
    call $fn_251
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1274
  ;; Public source: GrColorSpaceXformEffect::Make(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, GrColorInfo const&, GrColorInfo const&) | src/gpu/ganesh/GrColorSpaceXform.cpp | match: likely
  (func $fn_1274 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 20
    i32.add
    local.get 1
    local.get 2
    call $fn_1856
    block  ;; label = @1
      local.get 3
      i32.load offset=20
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.set 2
        br 1 (;@1;)
      end
      i32.const 48
      call $fn_357
      local.set 2
      local.get 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=32
        i32.const 7
        i32.and
      else
        i32.const 7
      end
      local.set 1
      local.get 2
      i32.const 25
      i32.store offset=4
      local.get 2
      i32.const 0
      i32.store8 offset=40
      local.get 2
      i32.const 0
      i32.store offset=36
      local.get 2
      local.get 1
      i32.store offset=32
      local.get 2
      i32.const 0
      i32.store offset=28
      local.get 2
      i64.const 17179869184
      i64.store offset=20 align=4
      local.get 2
      local.get 4
      i32.store offset=44
      local.get 2
      local.get 2
      i32.const 8
      i32.add
      i32.store offset=16
      local.get 2
      i32.const 1837744
      i32.store
      local.get 3
      i32.const 0
      i32.store8 offset=28
      local.get 3
      i32.const 1
      i32.store offset=24
      local.get 3
      local.get 3
      i64.load offset=24 align=4
      i64.store offset=8
      local.get 2
      local.get 0
      local.get 3
      i32.const 8
      i32.add
      call $fn_465
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 1275
  ;; Public source: GrColorSpaceXformEffect::Make(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, SkColorSpace*, SkAlphaType, SkColorSpace*, SkAlphaType) | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  (func $fn_1275 (type 10) (param i32 i32 i32 i32 i32) (result i32)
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
        local.get 0
        local.set 4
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
      i32.const 48
      call $fn_357
      local.set 4
      local.get 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=32
        i32.const 7
        i32.and
      else
        i32.const 7
      end
      local.set 2
      local.get 4
      i32.const 25
      i32.store offset=4
      local.get 4
      i32.const 0
      i32.store8 offset=40
      local.get 4
      i32.const 0
      i32.store offset=36
      local.get 4
      local.get 2
      i32.store offset=32
      local.get 4
      i32.const 0
      i32.store offset=28
      local.get 4
      i64.const 17179869184
      i64.store offset=20 align=4
      local.get 4
      local.get 3
      i32.store offset=44
      local.get 4
      local.get 4
      i32.const 8
      i32.add
      i32.store offset=16
      local.get 4
      i32.const 1837744
      i32.store
      local.get 5
      i32.const 0
      i32.store8 offset=16
      local.get 5
      i32.const 1
      i32.store offset=12
      local.get 5
      local.get 5
      i64.load offset=12 align=4
      i64.store
      local.get 4
      local.get 0
      local.get 5
      call $fn_465
    end
    local.get 5
    i32.const 144
    i32.add
    global.set 0
    local.get 4)
  ;; Function 1276
  ;; Public source: SkSL::PipelineStage::PipelineStageCodeGenerator::writeStatement(SkSL::Statement const&) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  (func $fn_1276 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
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
                              local.get 1
                              i32.load offset=8
                              i32.const 12
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 11 (;@2;) 4 (;@9;) 3 (;@10;) 5 (;@8;) 6 (;@7;) 10 (;@3;) 7 (;@6;) 8 (;@5;) 11 (;@2;) 9 (;@4;) 11 (;@2;)
                            end
                            i32.const 1
                            local.set 4
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load offset=36
                                i32.const 1
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load offset=28
                                local.tee 3
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load offset=24
                                local.tee 2
                                local.get 3
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 3
                                loop  ;; label = @15
                                  local.get 2
                                  i32.load
                                  local.tee 6
                                  local.get 6
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  if  ;; label = @16
                                    local.get 3
                                    local.get 2
                                    i32.const 4
                                    i32.add
                                    local.tee 2
                                    i32.ne
                                    br_if 1 (;@15;)
                                    br 2 (;@14;)
                                  end
                                end
                                i32.const 0
                                local.set 4
                                br 1 (;@13;)
                              end
                              local.get 0
                              i32.load offset=88
                              local.tee 2
                              i32.const 24235
                              i32.const 1
                              local.get 2
                              i32.load
                              i32.load offset=12
                              call_indirect (type 4)
                              local.get 0
                              i32.load offset=88
                              local.tee 2
                              i32.const 126299
                              local.get 2
                              i32.load
                              i32.load offset=8
                              call_indirect (type 2)
                            end
                            local.get 1
                            i32.load offset=28
                            local.tee 3
                            if  ;; label = @13
                              local.get 1
                              i32.load offset=24
                              local.tee 2
                              local.get 3
                              i32.const 2
                              i32.shl
                              i32.add
                              local.set 1
                              loop  ;; label = @14
                                local.get 2
                                i32.load
                                local.tee 3
                                local.get 3
                                i32.load
                                i32.load offset=12
                                call_indirect (type 1)
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  local.get 2
                                  i32.load
                                  call $fn_1276
                                  local.get 0
                                  i32.load offset=88
                                  local.tee 3
                                  i32.const 0
                                  i32.const 0
                                  local.get 3
                                  i32.load
                                  i32.load offset=12
                                  call_indirect (type 4)
                                  local.get 0
                                  i32.load offset=88
                                  local.tee 3
                                  i32.const 126299
                                  local.get 3
                                  i32.load
                                  i32.load offset=8
                                  call_indirect (type 2)
                                end
                                local.get 2
                                i32.const 4
                                i32.add
                                local.tee 2
                                local.get 1
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 4
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=88
                              local.tee 0
                              i32.const 23794
                              i32.const 1
                              local.get 0
                              i32.load
                              i32.load offset=12
                              call_indirect (type 4)
                            end
                            return
                          end
                          local.get 0
                          i32.load offset=88
                          local.tee 0
                          i32.const 85107
                          i32.const 6
                          local.get 0
                          i32.load
                          i32.load offset=12
                          call_indirect (type 4)
                          return
                        end
                        local.get 0
                        i32.load offset=88
                        local.tee 0
                        i32.const 85363
                        i32.const 9
                        local.get 0
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        return
                      end
                      local.get 0
                      local.get 1
                      i32.load offset=12
                      i32.const 18
                      call $fn_500
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.load offset=88
                    local.tee 2
                    i32.const 114346
                    i32.const 3
                    local.get 2
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    local.get 1
                    i32.load offset=12
                    call $fn_1276
                    local.get 0
                    i32.load offset=88
                    local.tee 2
                    i32.const 111559
                    i32.const 8
                    local.get 2
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    local.get 1
                    i32.load offset=16
                    i32.const 17
                    call $fn_500
                    local.get 0
                    i32.load offset=88
                    local.tee 0
                    i32.const 104737
                    i32.const 2
                    local.get 0
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    return
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=28
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=32
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=36
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=88
                        local.tee 2
                        i32.const 111560
                        i32.const 7
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        local.get 1
                        i32.load offset=32
                        local.set 2
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=88
                      local.tee 2
                      i32.const 111539
                      i32.const 5
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load offset=28
                          local.tee 2
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 2
                          i32.load
                          i32.load offset=12
                          call_indirect (type 1)
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 1
                          i32.load offset=28
                          call $fn_1276
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.load offset=88
                        local.tee 2
                        i32.const 115514
                        i32.const 2
                        local.get 2
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                      end
                      local.get 1
                      i32.load offset=32
                      local.tee 2
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.const 17
                        call $fn_500
                      end
                      local.get 0
                      i32.load offset=88
                      local.tee 2
                      i32.const 115514
                      i32.const 2
                      local.get 2
                      i32.load
                      i32.load offset=12
                      call_indirect (type 4)
                      local.get 1
                      i32.load offset=36
                      local.tee 2
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    local.get 2
                    i32.const 17
                    call $fn_500
                  end
                  local.get 0
                  i32.load offset=88
                  local.tee 2
                  i32.const 115947
                  i32.const 2
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  local.get 1
                  i32.load offset=40
                  call $fn_1276
                  return
                end
                local.get 0
                i32.load offset=88
                local.tee 2
                i32.const 111554
                i32.const 4
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                local.get 1
                i32.load offset=12
                i32.const 17
                call $fn_500
                local.get 0
                i32.load offset=88
                local.tee 2
                i32.const 115947
                i32.const 2
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                local.get 1
                i32.load offset=16
                call $fn_1276
                local.get 1
                i32.load offset=20
                if  ;; label = @7
                  local.get 0
                  i32.load offset=88
                  local.tee 2
                  i32.const 114695
                  i32.const 6
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  local.get 1
                  i32.load offset=20
                  call $fn_1276
                end
                return
              end
              local.get 0
              i32.load offset=88
              local.tee 2
              i32.const 47003
              i32.const 6
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              block  ;; label = @6
                local.get 1
                i32.load offset=12
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=88
                local.tee 2
                i32.const 115968
                i32.const 1
                local.get 2
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.load8_u offset=92
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 0
                  i32.load offset=88
                  local.tee 2
                  i32.const 111452
                  i32.const 6
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                end
                local.get 0
                local.get 1
                i32.load offset=12
                i32.const 17
                call $fn_500
                local.get 0
                i32.load8_u offset=92
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=88
                local.tee 1
                i32.const 111313
                i32.const 1
                local.get 1
                i32.load
                i32.load offset=12
                call_indirect (type 4)
              end
              br 4 (;@1;)
            end
            global.get 0
            i32.const 16
            i32.sub
            local.tee 2
            global.set 0
            local.get 0
            i32.load offset=88
            local.tee 4
            i32.const 111545
            i32.const 8
            local.get 4
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 0
            local.get 1
            i32.load offset=12
            i32.const 17
            call $fn_500
            local.get 0
            i32.load offset=88
            local.tee 4
            i32.const 24233
            i32.const 3
            local.get 4
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 0
            i32.load offset=88
            local.tee 4
            i32.const 126299
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 1
            i32.load offset=16
            local.tee 1
            i32.load offset=28
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              local.tee 1
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              local.set 5
              loop  ;; label = @6
                local.get 0
                i32.load offset=88
                local.tee 3
                i32.load
                i32.load offset=12
                local.set 6
                block  ;; label = @7
                  local.get 1
                  i32.load
                  local.tee 4
                  i32.load8_u offset=12
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.const 104780
                    i32.const 8
                    local.get 6
                    call_indirect (type 4)
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 114702
                  i32.const 5
                  local.get 6
                  call_indirect (type 4)
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 3
                  local.get 4
                  i64.load offset=16
                  call $fn_1142
                  local.get 0
                  i32.load offset=88
                  local.tee 6
                  local.get 2
                  i32.load offset=4
                  local.get 3
                  local.get 2
                  i32.load8_s offset=15
                  local.tee 3
                  i32.const 0
                  i32.lt_s
                  local.tee 7
                  select
                  local.get 2
                  i32.load offset=8
                  local.get 3
                  local.get 7
                  select
                  local.get 6
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 2
                  i32.load8_s offset=15
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=12
                    drop
                    local.get 2
                    i32.load offset=4
                    call $free
                  end
                  local.get 0
                  i32.load offset=88
                  local.tee 3
                  i32.const 104914
                  i32.const 1
                  local.get 3
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                end
                local.get 0
                i32.load offset=88
                local.tee 3
                i32.const 126299
                local.get 3
                i32.load
                i32.load offset=8
                call_indirect (type 2)
                local.get 4
                i32.load offset=24
                local.tee 3
                local.get 3
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.load offset=24
                  call $fn_1276
                  local.get 0
                  i32.load offset=88
                  local.tee 4
                  i32.const 0
                  i32.const 0
                  local.get 4
                  i32.load
                  i32.load offset=12
                  call_indirect (type 4)
                  local.get 0
                  i32.load offset=88
                  local.tee 4
                  i32.const 126299
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                end
                local.get 1
                i32.const 4
                i32.add
                local.tee 1
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=88
            local.tee 1
            i32.const 0
            i32.const 0
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 0
            i32.load offset=88
            local.tee 1
            i32.const 126299
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 0
            i32.load offset=88
            local.tee 0
            i32.const 23794
            i32.const 1
            local.get 0
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 2
            i32.const 16
            i32.add
            global.set 0
            return
          end
          global.get 0
          i32.const 128
          i32.sub
          local.tee 2
          global.set 0
          local.get 2
          local.get 1
          i32.load offset=12
          local.tee 4
          i64.load offset=12 align=4
          local.tee 9
          i64.store offset=40
          local.get 2
          local.get 9
          i64.store offset=120
          block (result i32)  ;; label = @4
            local.get 0
            local.get 2
            i32.const 40
            i32.add
            call $fn_3881
            local.tee 6
            i32.eqz
            if  ;; label = @5
              local.get 9
              i32.wrap_i64
              local.set 6
              local.get 9
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              br 1 (;@4;)
            end
            local.get 2
            i32.const 104
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=16
            local.tee 5
            local.get 6
            local.get 5
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 2
            local.get 2
            i32.load offset=108
            local.get 2
            i32.load8_s offset=115
            local.tee 5
            local.get 5
            i32.const 0
            i32.lt_s
            local.tee 5
            select
            i32.store offset=100
            local.get 2
            local.get 2
            i32.load offset=104
            local.get 3
            local.get 5
            select
            i32.store offset=96
            local.get 2
            local.get 2
            i64.load offset=96 align=4
            i64.store offset=32
            local.get 0
            local.get 2
            i32.const 32
            i32.add
            call $fn_3880
            if  ;; label = @5
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 0
                i32.load offset=16
                local.set 5
                local.get 2
                local.get 6
                i32.store offset=16
                local.get 2
                local.get 3
                i32.store offset=20
                local.get 2
                i32.const 72
                i32.add
                local.tee 7
                i32.const 67067
                local.get 2
                i32.const 16
                i32.add
                call $fn_421
                local.get 2
                i32.const 84
                i32.add
                local.get 5
                local.get 2
                i32.load offset=72
                local.get 7
                local.get 2
                i32.load8_s offset=83
                i32.const 0
                i32.lt_s
                select
                local.get 5
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 2
                i32.load8_s offset=115
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 2
                  i32.load offset=112
                  drop
                  local.get 2
                  i32.load offset=104
                  call $free
                end
                local.get 2
                local.get 2
                i32.load offset=92
                i32.store offset=112
                local.get 2
                local.get 2
                i64.load offset=84 align=4
                i64.store offset=104
                local.get 2
                i32.const 0
                i32.store8 offset=84
                local.get 2
                i32.const 0
                i32.store8 offset=95
                local.get 2
                i32.load8_s offset=83
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 2
                  i32.load offset=80
                  drop
                  local.get 2
                  i32.load offset=72
                  call $free
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 2
                local.get 2
                i32.load offset=108
                local.get 2
                i32.load8_s offset=115
                local.tee 5
                local.get 5
                i32.const 0
                i32.lt_s
                local.tee 5
                select
                i32.store offset=100
                local.get 2
                local.get 2
                i32.load offset=104
                local.get 2
                i32.const 104
                i32.add
                local.get 5
                select
                i32.store offset=96
                local.get 2
                local.get 2
                i64.load offset=96 align=4
                i64.store offset=8
                local.get 0
                local.get 2
                i32.const 8
                i32.add
                call $fn_3880
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const -64
            i32.sub
            local.get 2
            i32.load offset=112
            i32.store
            local.get 2
            i32.const 0
            i32.store offset=112
            local.get 2
            local.get 2
            i64.load offset=104
            i64.store offset=56
            local.get 2
            i64.const 0
            i64.store offset=104
            local.get 0
            i32.const 52
            i32.add
            local.get 4
            local.get 2
            i32.const 56
            i32.add
            call $fn_2211
            local.tee 3
            i32.load8_s offset=11
            local.tee 7
            i32.const 0
            i32.lt_s
            local.set 5
            local.get 3
            i32.load offset=4
            local.get 3
            i32.load
            local.get 2
            i32.load8_s offset=67
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load offset=64
              drop
              local.get 2
              i32.load offset=56
              call $free
            end
            local.get 3
            local.get 5
            select
            local.set 6
            local.get 2
            i32.load8_s offset=115
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load offset=112
              drop
              local.get 2
              i32.load offset=104
              call $free
            end
            local.get 7
            local.get 5
            select
          end
          local.set 7
          local.get 4
          i32.load offset=28
          local.set 3
          local.get 2
          i32.const 0
          i32.store offset=112
          local.get 2
          i64.const 0
          i64.store offset=104
          local.get 3
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 2
            i32.const 104
            i32.add
            i32.const 114161
            i32.const 6
            call $fn_212
            drop
          end
          local.get 3
          i32.const 32
          i32.and
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.const 16
            i32.and
            if  ;; label = @5
              local.get 5
              if  ;; label = @6
                local.get 2
                i32.const 104
                i32.add
                i32.const 114154
                i32.const 6
                call $fn_212
                drop
                br 2 (;@4;)
              end
              local.get 2
              i32.const 104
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
            local.get 2
            i32.const 104
            i32.add
            i32.const 114156
            i32.const 4
            call $fn_212
            drop
          end
          local.get 0
          i32.load offset=88
          local.tee 3
          local.get 2
          i32.load offset=104
          local.get 2
          i32.const 104
          i32.add
          local.get 2
          i32.load8_s offset=115
          local.tee 5
          i32.const 0
          i32.lt_s
          local.tee 8
          select
          local.get 2
          i32.load offset=108
          local.get 5
          local.get 8
          select
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 2
          i32.load8_s offset=115
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=112
            drop
            local.get 2
            i32.load offset=104
            call $free
          end
          local.get 4
          i32.load offset=20
          local.set 4
          local.get 2
          local.get 6
          i64.extend_i32_u
          local.get 7
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          local.tee 9
          i64.store
          local.get 2
          local.get 9
          i64.store offset=48
          local.get 2
          i32.const 104
          i32.add
          local.tee 3
          local.get 0
          local.get 4
          local.get 2
          call $fn_2212
          local.get 0
          i32.load offset=88
          local.tee 4
          local.get 2
          i32.load offset=104
          local.get 3
          local.get 2
          i32.load8_s offset=115
          local.tee 3
          i32.const 0
          i32.lt_s
          local.tee 6
          select
          local.get 2
          i32.load offset=108
          local.get 3
          local.get 6
          select
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 2
          i32.load8_s offset=115
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=112
            drop
            local.get 2
            i32.load offset=104
            call $free
          end
          local.get 1
          i32.load offset=24
          if  ;; label = @4
            local.get 0
            i32.load offset=88
            local.tee 4
            i32.const 115490
            i32.const 3
            local.get 4
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 0
            local.get 1
            i32.load offset=24
            i32.const 17
            call $fn_500
          end
          local.get 0
          i32.load offset=88
          local.tee 0
          i32.const 104767
          i32.const 1
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 2
          i32.const 128
          i32.add
          global.set 0
          return
        end
        local.get 0
        i32.load offset=88
        local.tee 0
        i32.const 104767
        i32.const 1
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 4)
      end
      return
    end
    local.get 0
    i32.load offset=88
    local.tee 0
    i32.const 104767
    i32.const 1
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 4))
  ;; Function 1277
  ;; Public source: GrGLSLShaderBuilder::declAppend(GrShaderVar const&) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: exact
  (func $fn_1277 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    i32.const 1853300
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 4
    local.get 4
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.load offset=12
    drop
    local.get 1
    local.get 3
    call $fn_598
    local.get 2
    local.get 3
    i32.load
    i32.const 8
    i32.add
    i32.store
    local.get 0
    i32.const 84606
    local.get 2
    call $fn_213
    local.get 3
    call $fn_209
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1278
  ;; Public source: GrGeometryProcessor::ProgramImpl::WriteOutputPosition(GrGLSLVertexBuilder*, GrGeometryProcessor::ProgramImpl::GrGPArgs*, char const*) | src/gpu/ganesh/GrGeometryProcessor.cpp | match: exact
  (func $fn_1278 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 28
    i32.add
    local.get 2
    call $fn_236
    local.set 2
    local.get 3
    i64.const 0
    i64.store offset=8 align=4
    local.get 3
    i32.const 14
    i32.store8 offset=4
    local.get 3
    i32.const 16
    i32.add
    local.get 2
    call $fn_234
    local.get 3
    i32.const 20
    i32.add
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 24
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    local.get 2
    call $fn_209
    drop
    local.get 0
    local.get 3
    i32.const 4
    i32.add
    local.get 1
    call $fn_3911
    local.get 6
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1279
  ;; Public source: GrGpuBuffer::map() | src/gpu/ganesh/GrGpuBuffer.cpp | match: exact
  (func $fn_1279 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=112
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=144
    local.tee 1
    if (result i32)  ;; label = @1
      local.get 1
    else
      local.get 0
      local.get 0
      i32.load offset=156
      i32.const 4
      i32.ne
      local.get 0
      i32.load
      i32.load offset=60
      call_indirect (type 2)
      local.get 0
      i32.load offset=144
    end)
  ;; Function 1280
  ;; Public source: GrCaps::validateSurfaceParams(SkISize const&, GrBackendFormat const&, skgpu::Renderable, int, skgpu::Mipmapped, GrTextureType) const | src/gpu/ganesh/GrCaps.cpp | match: exact
  (func $fn_1280 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 6
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 5)
        br_if 0 (;@2;)
        i32.const 0
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=16
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        i32.const 0
        local.set 6
        br 1 (;@1;)
      end
      i32.const 0
      local.set 6
      local.get 1
      i32.load
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          local.get 0
          i32.load
          i32.load offset=32
          call_indirect (type 5)
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=40
          local.tee 3
          local.get 1
          i32.load
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=4
          local.get 3
          i32.gt_s
          br_if 2 (;@1;)
          local.get 7
          local.get 1
          i64.load align=4
          local.tee 9
          i64.store
          local.get 7
          local.get 9
          i64.store offset=8
          local.get 0
          local.get 4
          local.get 2
          local.get 7
          call $fn_2227
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 5
        local.get 0
        i32.load offset=52
        local.tee 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 8
        i32.lt_u
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 6
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1281
  ;; Initial table slot: 6589, 6610, 6624, 6641, 6646, 6663, 6704, 6720
  (func $fn_1281 (type 4) (param i32 i32 i32)
    local.get 1
    local.get 2
    local.get 0
    i32.load
    call_indirect (type 2))
  ;; Function 1282
  ;; Public source: SkPDFDevice::SkPDFDevice(SkISize, SkPDFDocument*, SkMatrix const&) | src/pdf/SkPDFDevice.cpp | match: likely
  (func $fn_1282 (type 8) (param i32 i32 i32 i32) (result i32)
    (local v128 v128 i64 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    i32.load
    local.set 8
    local.get 1
    i32.load offset=4
    local.set 9
    local.get 7
    i32.const 28
    i32.add
    local.tee 1
    i64.const 0
    i64.store offset=4 align=4
    local.get 1
    i32.const 0
    i32.store
    local.get 1
    local.get 8
    i64.extend_i32_u
    local.get 9
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=12 align=4
    local.get 0
    local.get 1
    local.get 7
    i32.const 12
    i32.add
    local.tee 0
    i64.const 1056964608
    i64.store offset=8 align=4
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 8
    i32.store
    local.get 0
    call $fn_2040
    local.tee 0
    i32.const 1833652
    i32.store
    local.get 0
    i32.const 2072
    i32.add
    i32.const 112
    local.get 0
    i32.const 280
    i32.add
    i32.const 1792
    i32.const 8
    call $fn_1799
    i32.const 0
    i32.store offset=32
    local.get 1
    call $fn_211
    drop
    local.get 0
    i32.const 1834392
    i32.store
    local.get 0
    local.get 3
    i64.load align=4
    i64.store offset=2108 align=4
    local.get 3
    v128.load offset=24 align=4
    local.set 4
    local.get 3
    v128.load offset=8 align=4
    local.set 5
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=2148 align=4
    local.get 0
    i32.const 2164
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 2180
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    local.get 0
    i32.const 2224
    i32.add
    i32.store offset=2200
    local.get 0
    local.get 2
    i32.store offset=2196
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=2204 align=4
    local.get 0
    i32.const 908872
    i32.store offset=2240
    local.get 0
    i32.const 0
    i32.store offset=2236
    local.get 0
    i64.const 0
    i64.store offset=2228 align=4
    local.get 0
    i32.const 908872
    i32.store offset=2224
    local.get 0
    i32.const -1
    i32.store offset=2220
    local.get 0
    i32.const 2249
    i32.add
    i64.const 0
    i64.store align=1
    local.get 0
    i64.const 0
    i64.store offset=2244 align=4
    local.get 0
    i32.const 2116
    i32.add
    local.get 5
    v128.store align=4
    local.get 0
    i32.const 2132
    i32.add
    local.get 4
    v128.store align=4
    local.get 0
    i32.const 908636
    v128.load align=4
    v128.store offset=2260 align=4
    i32.const 908652
    v128.load align=4
    local.set 4
    i32.const 908668
    i64.load align=4
    local.set 6
    local.get 0
    i32.const -1
    i32.store offset=2328
    local.get 0
    i64.const -3229614080
    i64.store offset=2320 align=4
    local.get 0
    v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
    v128.store offset=2304 align=4
    local.get 0
    i32.const 2
    i32.store offset=2300
    local.get 0
    i32.const 2292
    i32.add
    local.get 6
    i64.store align=4
    local.get 0
    i32.const 2276
    i32.add
    local.get 4
    v128.store align=4
    local.get 0
    i32.const 908636
    v128.load align=4
    v128.store offset=2332 align=4
    i32.const 908652
    v128.load align=4
    local.set 4
    i32.const 908668
    i64.load align=4
    local.set 6
    local.get 0
    i32.const -1
    i32.store offset=2400
    local.get 0
    i64.const -3229614080
    i64.store offset=2392 align=4
    local.get 0
    v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
    v128.store offset=2376 align=4
    local.get 0
    i32.const 2
    i32.store offset=2372
    local.get 0
    i32.const 2364
    i32.add
    local.get 6
    i64.store align=4
    local.get 0
    i32.const 2348
    i32.add
    local.get 4
    v128.store align=4
    local.get 0
    i32.const 908636
    v128.load align=4
    v128.store offset=2404 align=4
    i32.const 908652
    v128.load align=4
    local.set 4
    i32.const 908668
    i64.load align=4
    local.set 6
    local.get 0
    local.get 2
    i32.store offset=2484
    local.get 0
    i32.const 0
    i32.store offset=2480
    local.get 0
    i64.const 4294967295
    i64.store offset=2472 align=4
    local.get 0
    i64.const -3229614080
    i64.store offset=2464 align=4
    local.get 0
    v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
    v128.store offset=2448 align=4
    local.get 0
    i32.const 2
    i32.store offset=2444
    local.get 0
    i32.const 2436
    i32.add
    local.get 6
    i64.store align=4
    local.get 0
    i32.const 2420
    i32.add
    local.get 4
    v128.store align=4
    local.get 7
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1283
  ;; Public source: draw_bitmap_matrix(SkCanvas*, SkBitmap const&, SkMatrix const&, SkRGBA4f<(SkAlphaType)3>) | src/pdf/SkPDFShader.cpp | match: likely
  (func $fn_1283 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=2620
    local.set 5
    local.get 0
    local.get 5
    i32.const 1
    i32.add
    i32.store offset=2620
    local.get 0
    i32.load offset=2596
    local.tee 6
    local.get 6
    i32.load offset=76
    i32.const 1
    i32.add
    i32.store offset=76
    local.get 0
    local.get 2
    call $canvas_concat_matrix_469
    local.get 4
    i32.const 28
    i32.add
    local.get 3
    call $fn_1030
    local.set 2
    local.get 4
    i32.const 24
    i32.add
    local.get 1
    call $fn_873
    local.get 4
    i64.const 0
    i64.store offset=16
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    local.get 4
    i32.load offset=24
    f32.const 0x0p+0 (;=0;)
    f32.const 0x0p+0 (;=0;)
    local.get 4
    local.get 2
    call $fn_624
    block  ;; label = @1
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
    local.get 2
    call $fn_249
    drop
    local.get 0
    local.get 5
    call $fn_578
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 1284
  (func $fn_1284 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 9
    i32.shr_u
    local.set 8
    local.get 2
    i32.load offset=32
    local.set 7
    block (result i32)  ;; label = @1
      i32.const 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=28
          local.tee 4
          local.get 2
          i32.atomic.load offset=20
          local.tee 5
          i32.le_u
          br_if 0 (;@3;)
          local.get 7
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          local.tee 5
          i32.load
          local.get 8
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=44
          local.get 5
          i32.load offset=4
          i32.const 72
          i32.mul
          i32.add
          br 1 (;@2;)
        end
        i32.const 0
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        drop
        local.get 4
        i32.const 1
        i32.sub
        local.set 4
        i32.const 0
        local.set 5
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 4
              local.get 5
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 6
              i32.const 3
              i32.shl
              i32.add
              i32.load
              local.tee 9
              local.get 8
              i32.gt_s
              if  ;; label = @6
                local.get 6
                i32.const 1
                i32.sub
                local.set 4
                br 1 (;@5;)
              end
              local.get 8
              local.get 9
              i32.eq
              br_if 2 (;@3;)
              local.get 6
              i32.const 1
              i32.add
              local.set 5
            end
            local.get 4
            local.get 5
            i32.ge_s
            br_if 0 (;@4;)
          end
          i32.const 0
          br 2 (;@1;)
        end
        local.get 2
        local.get 6
        i32.atomic.store offset=20
        local.get 2
        i32.load offset=44
        local.get 7
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        i32.load offset=4
        i32.const 72
        i32.mul
        i32.add
      end
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 4
      local.get 1
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      i64.load offset=8
      local.get 1
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shr_u
      i32.wrap_i64
      i32.const 1
      i32.and
    end
    local.set 4
    i32.const 0
    local.set 6
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=48
      local.tee 5
      local.get 4
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 12
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 4
          local.get 1
          call $fn_265
          br 1 (;@2;)
        end
        local.get 1
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.store offset=16
        local.get 4
        local.get 1
        call $fn_243
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        local.tee 5
        local.get 5
        i64.load offset=8
        i64.const 1
        local.get 1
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
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 1
        i32.le_u
        if  ;; label = @3
          i32.const 1858944
          i32.const 810032
          i32.const 112
          memory.copy
          i32.const 1858944
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 112
        i32.mul
        i32.add
      end
      local.tee 5
      i32.load offset=4
      local.get 5
      i32.load
      i32.sub
      local.set 6
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.sub
      local.set 8
      local.get 5
      i32.load offset=28
      local.tee 1
      local.get 5
      i32.load offset=24
      local.tee 4
      i32.const 12
      i32.mul
      i32.add
      local.set 9
      local.get 5
      i32.load offset=16
      local.tee 3
      local.get 5
      i32.load offset=12
      local.tee 5
      i32.const 12
      i32.mul
      i32.add
      local.set 10
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 10
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            br_if 0 (;@4;)
            local.get 1
            local.get 9
            i32.ne
            br_if 1 (;@3;)
            local.get 4
            i32.eqz
            br_if 3 (;@1;)
            br 1 (;@3;)
          end
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 3
          i32.load offset=8
          local.set 7
          local.get 3
          i32.const 12
          i32.add
          local.set 3
          local.get 0
          local.get 7
          local.get 2
          local.get 8
          call $fn_1284
          local.get 6
          i32.add
          local.set 6
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
        local.get 0
        local.get 1
        i32.const 810032
        local.get 4
        select
        i32.load offset=8
        local.get 2
        local.get 8
        call $fn_1284
        local.set 7
        local.get 4
        if  ;; label = @3
          local.get 1
          i32.const 12
          i32.add
          local.set 1
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
        else
          i32.const 0
          local.set 4
        end
        local.get 6
        local.get 7
        i32.add
        local.set 6
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 6)
  ;; Function 1285
  ;; Public source: bool OT::OffsetTo<OT::MathKern, OT::NumType<true, unsigned short, 2u>, void, true>::serialize_copy<>(hb_serialize_context_t*, OT::OffsetTo<OT::MathKern, OT::NumType<true, unsigned short, 2u>, void, true> const&, void const*, unsigned int, hb_serialize_context_t::whence_t) | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: exact
  (func $fn_1285 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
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
      local.get 2
      i32.load16_u align=1
      local.tee 2
      if (result i32)  ;; label = @2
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
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load offset=24
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 1
            i32.load offset=4
            local.tee 3
            i32.sub
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            local.get 3
            i32.const 2
            i32.add
            i32.store offset=4
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            local.get 2
            i32.load16_u align=1
            i32.store16 align=1
            local.get 2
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
            i32.shl
            local.set 5
            local.get 2
            i32.const 2
            i32.add
            local.set 6
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 1
              i32.load offset=24
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=8
              local.get 1
              i32.load offset=4
              local.tee 4
              i32.sub
              i32.const 4
              i32.lt_s
              br_if 1 (;@4;)
              local.get 1
              local.get 4
              i32.const 4
              i32.add
              i32.store offset=4
              local.get 4
              i32.eqz
              br_if 2 (;@3;)
              local.get 4
              local.get 6
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.tee 7
              i32.load align=1
              i32.store align=1
              local.get 4
              i32.const 2
              i32.add
              local.get 1
              local.get 7
              i32.const 2
              i32.add
              local.get 2
              call $fn_1881
              local.get 3
              local.get 5
              i32.eq
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              i32.eqz
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 1
          i32.const 4
          i32.store offset=24
        end
      end
      local.get 1
      i32.const 1
      call $fn_240
      local.tee 6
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
            local.tee 4
            i32.le_u
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.sub
            i32.const 12
            i32.mul
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=16
            local.get 4
            i32.const 12
            i32.mul
            i32.add
            i32.const 0
            local.get 5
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
      local.get 1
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
      i32.store offset=4
    end)
  ;; Function 1286
  (func $fn_1286 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load16_u align=1
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.const 8
        i32.shl
        local.get 6
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 12
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 6
          br 1 (;@2;)
        end
        local.get 4
        i32.const 2
        i32.add
        local.set 6
        local.get 2
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=24
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.tee 7
        i32.sub
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.store offset=24
          i32.const 0
          local.set 7
          br 1 (;@2;)
        end
        local.get 4
        i32.load16_u align=1
        local.set 4
        local.get 7
        i32.const 0
        i32.store16 align=1
        local.get 1
        local.get 1
        i32.load offset=4
        local.tee 7
        i32.const 2
        i32.add
        i32.store offset=4
        local.get 7
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 7
          br 1 (;@2;)
        end
        local.get 7
        local.get 4
        i32.store16 align=1
      end
      block  ;; label = @2
        local.get 12
        i32.const 2
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.set 4
          br 1 (;@2;)
        end
        local.get 6
        i32.const 2
        i32.add
        local.set 4
        local.get 2
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.tee 10
        i32.sub
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.store offset=24
          br 1 (;@2;)
        end
        local.get 6
        i32.load16_u align=1
        local.set 6
        local.get 10
        i32.const 0
        i32.store16 align=1
        local.get 1
        local.get 1
        i32.load offset=4
        local.tee 9
        i32.const 2
        i32.add
        i32.store offset=4
        local.get 9
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 9
          br 1 (;@2;)
        end
        local.get 9
        local.get 6
        i32.store16 align=1
      end
      block  ;; label = @2
        local.get 12
        i32.const 4
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 6
          i32.const 0
          local.set 10
          br 1 (;@2;)
        end
        local.get 4
        i32.const 2
        i32.add
        local.set 6
        local.get 2
        i32.const 4
        i32.and
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 10
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=24
        if  ;; label = @3
          i32.const 0
          local.set 10
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.tee 10
        i32.sub
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.store offset=24
          i32.const 0
          local.set 10
          br 1 (;@2;)
        end
        local.get 4
        i32.load16_u align=1
        local.set 4
        local.get 10
        i32.const 0
        i32.store16 align=1
        local.get 1
        local.get 1
        i32.load offset=4
        local.tee 10
        i32.const 2
        i32.add
        i32.store offset=4
        local.get 10
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 10
          br 1 (;@2;)
        end
        local.get 10
        local.get 4
        i32.store16 align=1
      end
      block  ;; label = @2
        local.get 12
        i32.const 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.set 4
          br 1 (;@2;)
        end
        local.get 6
        i32.const 2
        i32.add
        local.set 4
        local.get 2
        i32.const 8
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.tee 8
        i32.sub
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.store offset=24
          br 1 (;@2;)
        end
        local.get 6
        i32.load16_u align=1
        local.set 6
        local.get 8
        i32.const 0
        i32.store16 align=1
        local.get 1
        local.get 1
        i32.load offset=4
        local.tee 14
        i32.const 2
        i32.add
        i32.store offset=4
        local.get 14
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 14
          br 1 (;@2;)
        end
        local.get 14
        local.get 6
        i32.store16 align=1
      end
      local.get 0
      i32.load16_u align=1
      i32.const 4096
      i32.lt_u
      br_if 0 (;@1;)
      local.get 12
      i32.const 16
      i32.and
      if  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          i32.const -1
          local.set 11
          local.get 4
          i32.load16_u align=1
          local.tee 6
          if (result i32)  ;; label = @4
            local.get 3
            local.get 6
            i32.const 8
            i32.shl
            local.get 6
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.tee 6
          i32.load16_u offset=4 align=1
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.load align=1
            local.tee 6
            i32.const 24
            i32.shl
            local.get 6
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 6
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 6
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            local.set 11
          end
          local.get 5
          i32.load offset=32
          local.tee 13
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          local.get 11
          i32.const 506952113
          i32.mul
          i32.const 1073741823
          i32.and
          local.get 5
          i32.load offset=28
          i32.rem_u
          local.tee 6
          i32.const 4
          i32.shl
          i32.add
          local.tee 8
          i32.load offset=4
          local.tee 15
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          local.get 8
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.load offset=24
            local.set 16
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 13
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 6
              i32.add
              local.get 16
              i32.and
              local.tee 6
              i32.const 4
              i32.shl
              i32.add
              local.tee 17
              i32.load offset=4
              local.tee 15
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 17
              i32.load
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 15
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 13
          local.get 6
          i32.const 4
          i32.shl
          i32.add
          i32.load16_u offset=12
          local.get 7
          i32.load16_u align=1
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.add
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 align=1
        end
        local.get 1
        local.get 3
        local.get 4
        local.get 5
        local.get 2
        i32.const 16
        call $fn_2254
        local.get 4
        i32.const 2
        i32.add
        local.set 4
      end
      local.get 12
      i32.const 32
      i32.and
      if  ;; label = @2
        block  ;; label = @3
          local.get 9
          i32.eqz
          br_if 0 (;@3;)
          i32.const -1
          local.set 8
          local.get 4
          i32.load16_u align=1
          local.tee 6
          if (result i32)  ;; label = @4
            local.get 3
            local.get 6
            i32.const 8
            i32.shl
            local.get 6
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.tee 6
          i32.load16_u offset=4 align=1
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.load align=1
            local.tee 6
            i32.const 24
            i32.shl
            local.get 6
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 6
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 6
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            local.set 8
          end
          local.get 5
          i32.load offset=32
          local.tee 11
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          local.get 8
          i32.const 506952113
          i32.mul
          i32.const 1073741823
          i32.and
          local.get 5
          i32.load offset=28
          i32.rem_u
          local.tee 6
          i32.const 4
          i32.shl
          i32.add
          local.tee 7
          i32.load offset=4
          local.tee 13
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 7
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.load offset=24
            local.set 15
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 11
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 6
              i32.add
              local.get 15
              i32.and
              local.tee 6
              i32.const 4
              i32.shl
              i32.add
              local.tee 16
              i32.load offset=4
              local.tee 13
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 16
              i32.load
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 13
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          local.get 11
          local.get 6
          i32.const 4
          i32.shl
          i32.add
          i32.load16_u offset=12
          local.get 9
          i32.load16_u align=1
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.add
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 align=1
        end
        local.get 1
        local.get 3
        local.get 4
        local.get 5
        local.get 2
        i32.const 32
        call $fn_2254
        local.get 4
        i32.const 2
        i32.add
        local.set 4
      end
      local.get 12
      i32.const 64
      i32.and
      if  ;; label = @2
        block  ;; label = @3
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          i32.const -1
          local.set 8
          local.get 4
          i32.load16_u align=1
          local.tee 6
          if (result i32)  ;; label = @4
            local.get 3
            local.get 6
            i32.const 8
            i32.shl
            local.get 6
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
          else
            i32.const 810032
          end
          local.tee 6
          i32.load16_u offset=4 align=1
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.load align=1
            local.tee 6
            i32.const 24
            i32.shl
            local.get 6
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 6
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 6
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            local.set 8
          end
          local.get 5
          i32.load offset=32
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 8
          i32.const 506952113
          i32.mul
          i32.const 1073741823
          i32.and
          local.get 5
          i32.load offset=28
          i32.rem_u
          local.tee 6
          i32.const 4
          i32.shl
          i32.add
          local.tee 9
          i32.load offset=4
          local.tee 11
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 9
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.load offset=24
            local.set 13
            i32.const 0
            local.set 9
            loop  ;; label = @5
              local.get 7
              local.get 9
              i32.const 1
              i32.add
              local.tee 9
              local.get 6
              i32.add
              local.get 13
              i32.and
              local.tee 6
              i32.const 4
              i32.shl
              i32.add
              local.tee 15
              i32.load offset=4
              local.tee 11
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 15
              i32.load
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 11
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          local.get 7
          local.get 6
          i32.const 4
          i32.shl
          i32.add
          i32.load16_u offset=12
          local.get 10
          i32.load16_u align=1
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.add
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 align=1
        end
        local.get 1
        local.get 3
        local.get 4
        local.get 5
        local.get 2
        i32.const 64
        call $fn_2254
        local.get 4
        i32.const 2
        i32.add
        local.set 4
      end
      local.get 12
      i32.const 128
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 14
        i32.eqz
        br_if 0 (;@2;)
        i32.const -1
        local.set 7
        local.get 4
        i32.load16_u align=1
        local.tee 6
        if (result i32)  ;; label = @3
          local.get 3
          local.get 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
        else
          i32.const 810032
        end
        local.tee 9
        i32.load16_u offset=4 align=1
        i32.const 128
        i32.eq
        if  ;; label = @3
          local.get 9
          i32.load align=1
          local.tee 6
          i32.const 24
          i32.shl
          local.get 6
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 6
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 6
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          local.set 7
        end
        local.get 5
        i32.load offset=32
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 7
        i32.const 506952113
        i32.mul
        i32.const 1073741823
        i32.and
        local.get 5
        i32.load offset=28
        i32.rem_u
        local.tee 9
        i32.const 4
        i32.shl
        i32.add
        local.tee 6
        i32.load offset=4
        local.tee 8
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 6
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.load offset=24
          local.set 12
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 10
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 9
            i32.add
            local.get 12
            i32.and
            local.tee 9
            i32.const 4
            i32.shl
            i32.add
            local.tee 11
            i32.load offset=4
            local.tee 8
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 11
            i32.load
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 14
        local.get 10
        local.get 9
        i32.const 4
        i32.shl
        i32.add
        i32.load16_u offset=12
        local.get 14
        i32.load16_u align=1
        local.tee 6
        i32.const 8
        i32.shl
        local.get 6
        i32.const 8
        i32.shr_u
        i32.or
        i32.add
        local.tee 6
        i32.const 8
        i32.shl
        local.get 6
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.or
        i32.store16 align=1
      end
      local.get 1
      local.get 3
      local.get 4
      local.get 5
      local.get 2
      i32.const 128
      call $fn_2254
    end)
  ;; Function 1287
  (func $fn_1287 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 v128 v128)
    local.get 0
    local.get 1
    i64.load align=4
    local.tee 10
    i64.store align=4
    local.get 1
    v128.load offset=8 align=4
    local.set 11
    local.get 1
    v128.load offset=24 align=4
    local.set 12
    local.get 0
    local.get 3
    i32.store offset=44
    local.get 0
    local.get 2
    i32.store offset=40
    local.get 0
    local.get 12
    v128.store offset=24 align=4
    local.get 0
    local.get 11
    v128.store offset=8 align=4
    block  ;; label = @1
      local.get 10
      i32.wrap_i64
      local.tee 1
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
        i32.load offset=24
        i32.eqz
        br_if 1 (;@1;)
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
        call $fn_1080
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 1288
  ;; Public source: renormalizeValue(double, Triple const&, TripleDistances const&, bool) | third_party/externals/harfbuzz/src/hb-subset-instancer-solver.cc | match: exact
  (func $fn_1288 (type 175) (param f64 i32 i32 i32) (result f64)
    (local f64 f64 f64 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    block (result f64)  ;; label = @1
      f64.const 0x0p+0 (;=0;)
      local.get 0
      local.get 0
      local.get 1
      f64.load
      local.tee 6
      local.get 0
      local.get 6
      f64.ge
      select
      local.tee 0
      local.get 1
      f64.load offset=16
      local.tee 4
      local.get 0
      local.get 4
      f64.le
      select
      local.get 3
      select
      local.tee 5
      local.get 1
      f64.load offset=8
      local.tee 0
      f64.eq
      br_if 0 (;@1;)
      drop
      local.get 0
      f64.const 0x0p+0 (;=0;)
      f64.lt
      if  ;; label = @2
        local.get 7
        local.get 6
        f64.neg
        f64.store offset=40
        local.get 7
        local.get 0
        f64.neg
        f64.store offset=32
        local.get 7
        local.get 4
        f64.neg
        f64.store offset=24
        local.get 2
        f64.load offset=8
        local.set 0
        local.get 7
        local.get 2
        f64.load
        f64.store offset=16
        local.get 7
        local.get 0
        f64.store offset=8
        local.get 5
        f64.neg
        local.get 7
        i32.const 24
        i32.add
        local.get 7
        i32.const 8
        i32.add
        local.get 3
        call $fn_1288
        f64.neg
        br 1 (;@1;)
      end
      local.get 5
      local.get 0
      f64.sub
      local.get 4
      local.get 0
      f64.sub
      f64.div
      local.get 0
      local.get 5
      f64.lt
      br_if 0 (;@1;)
      drop
      local.get 5
      local.get 0
      f64.sub
      local.get 0
      local.get 6
      f64.sub
      f64.div
      local.get 6
      f64.const 0x0p+0 (;=0;)
      f64.ge
      br_if 0 (;@1;)
      drop
      local.get 0
      local.get 5
      f64.sub
      local.get 2
      f64.load offset=8
      local.tee 4
      f64.mul
      local.get 0
      local.get 4
      f64.mul
      local.tee 0
      local.get 5
      local.get 2
      f64.load
      local.tee 4
      f64.mul
      f64.sub
      local.get 5
      f64.const 0x0p+0 (;=0;)
      f64.ge
      select
      f64.neg
      local.get 0
      local.get 6
      local.get 4
      f64.mul
      f64.sub
      f64.div
    end
    local.get 7
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1289
  ;; Public source: hb_map_destroy | third_party/externals/harfbuzz/src/hb-map.cc | match: likely
  (func $fn_1289 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const -57005
      i32.atomic.store
      local.get 0
      i32.atomic.load offset=8
      local.tee 1
      if  ;; label = @2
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
      i32.const -57005
      i32.atomic.store
      local.get 0
      i32.atomic.load offset=8
      local.tee 1
      if  ;; label = @2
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
      if  ;; label = @2
        local.get 1
        call $free
        local.get 0
        i32.const 0
        i32.store offset=32
      end
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      call $free
    end)
  ;; Function 1290
  ;; Public source: SkEvalCubicAt(SkPoint const*, float, SkPoint*, SkPoint*, SkPoint*) | src/core/SkGeometry.cpp | match: exact
  (func $fn_1290 (type 48) (param i32 f32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 0
      f32.load align=1
      local.tee 4
      local.get 1
      local.get 0
      f32.load offset=8 align=1
      local.tee 5
      local.get 4
      f32.sub
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      local.get 1
      local.get 4
      local.get 0
      f32.load offset=16 align=1
      local.tee 6
      local.get 5
      local.get 5
      f32.add
      f32.sub
      f32.add
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      local.get 1
      local.get 0
      f32.load offset=24 align=1
      local.get 5
      local.get 6
      f32.sub
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      f32.add
      local.get 4
      f32.sub
      f32.mul
      f32.add
      f32.mul
      f32.add
      f32.mul
      f32.add
      i32.reinterpret_f32
      i64.extend_i32_u
      local.get 0
      f32.load offset=4 align=1
      local.tee 4
      local.get 1
      local.get 0
      f32.load offset=12 align=1
      local.tee 5
      local.get 4
      f32.sub
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      local.get 1
      local.get 4
      local.get 0
      f32.load offset=20 align=1
      local.tee 6
      local.get 5
      local.get 5
      f32.add
      f32.sub
      f32.add
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      local.get 1
      local.get 0
      f32.load offset=28 align=1
      local.get 5
      local.get 6
      f32.sub
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      f32.add
      local.get 4
      f32.sub
      f32.mul
      f32.add
      f32.mul
      f32.add
      f32.mul
      f32.add
      i32.reinterpret_f32
      i64.extend_i32_u
      i64.const 32
      i64.shl
      i64.or
      i64.store align=4
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block (result f32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                local.get 0
                f32.load
                local.tee 7
                local.get 0
                f32.load offset=8
                f32.ne
                br_if 0 (;@6;)
                local.get 0
                f32.load offset=4
                local.tee 4
                local.get 0
                f32.load offset=12
                f32.ne
                br_if 0 (;@6;)
                local.get 0
                f32.load offset=20
                local.set 5
                local.get 0
                f32.load offset=16
                local.set 6
                br 1 (;@5;)
              end
              local.get 1
              f32.const 0x1p+0 (;=1;)
              f32.ne
              if  ;; label = @6
                local.get 0
                f32.load offset=28 align=1
                local.set 4
                local.get 0
                f32.load offset=24 align=1
                local.set 8
                local.get 0
                f32.load offset=20 align=1
                local.set 5
                local.get 0
                f32.load offset=16 align=1
                local.set 6
                br 4 (;@2;)
              end
              local.get 0
              f32.load offset=28
              local.set 4
              local.get 0
              f32.load offset=20
              local.set 5
              local.get 0
              f32.load offset=16
              local.tee 6
              local.get 0
              f32.load offset=24
              local.tee 8
              f32.ne
              br_if 3 (;@2;)
              local.get 4
              local.get 5
              f32.ne
              br_if 3 (;@2;)
              local.get 1
              f32.const 0x0p+0 (;=0;)
              f32.ne
              br_if 1 (;@4;)
              local.get 0
              f32.load offset=4
              local.set 4
              local.get 0
              f32.load
              local.set 7
            end
            local.get 5
            local.get 4
            f32.sub
            local.set 4
            local.get 6
            local.get 7
            f32.sub
            br 1 (;@3;)
          end
          local.get 4
          local.get 0
          f32.load offset=12
          f32.sub
          local.set 4
          local.get 8
          local.get 0
          f32.load offset=8
          f32.sub
        end
        local.set 1
        local.get 3
        local.get 4
        f32.store offset=4
        local.get 3
        local.get 1
        f32.store
        local.get 1
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 1 (;@1;)
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load
        local.set 1
        local.get 0
        f32.load offset=24
        local.set 4
        local.get 3
        local.get 0
        f32.load offset=28
        local.get 0
        f32.load offset=4
        f32.sub
        f32.store offset=4
        local.get 3
        local.get 4
        local.get 1
        f32.sub
        f32.store
        br 1 (;@1;)
      end
      local.get 0
      f32.load align=1
      local.set 9
      local.get 0
      f32.load offset=8 align=1
      local.set 7
      local.get 3
      local.get 0
      f32.load offset=12 align=1
      local.tee 10
      local.get 0
      f32.load offset=4 align=1
      local.tee 11
      f32.sub
      local.get 1
      local.get 11
      local.get 5
      local.get 10
      local.get 10
      f32.add
      f32.sub
      f32.add
      local.tee 12
      local.get 12
      f32.add
      local.get 1
      local.get 4
      local.get 10
      local.get 5
      f32.sub
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      f32.add
      local.get 11
      f32.sub
      f32.mul
      f32.add
      f32.mul
      f32.add
      f32.store offset=4
      local.get 3
      local.get 7
      local.get 9
      f32.sub
      local.get 1
      local.get 9
      local.get 6
      local.get 7
      local.get 7
      f32.add
      f32.sub
      f32.add
      local.tee 4
      local.get 4
      f32.add
      local.get 1
      local.get 8
      local.get 7
      local.get 6
      f32.sub
      f32.const 0x1.8p+1 (;=3;)
      f32.mul
      f32.add
      local.get 9
      f32.sub
      f32.mul
      f32.add
      f32.mul
      f32.add
      f32.store
    end)
  ;; Function 1291
  ;; Public source: SkClipStack::bounds(SkIRect const&) const | src/core/SkClipStack.cpp | match: exact
  (func $fn_1291 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 3
          local.get 1
          v128.load offset=88 align=4
          v128.store offset=16 align=8
          local.get 1
          i32.load offset=84
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 2
        v128.load align=4
        f32x4.convert_i32x4_s
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      v128.load align=4
      f32x4.convert_i32x4_s
      v128.store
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
  ;; Function 1292
  ;; Public source: SkPDFUtils::AppendRectangle(SkRect const&, SkWStream*) | src/pdf/SkPDFUtils.cpp | match: exact
  (func $fn_1292 (type 2) (param i32 i32)
    (local i32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 0
    f32.load offset=12
    local.set 3
    local.get 0
    f32.load offset=4
    local.set 4
    local.get 1
    local.get 2
    local.get 0
    f32.load
    local.get 2
    call $fn_323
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
    local.get 4
    local.get 3
    local.get 3
    local.get 4
    f32.gt
    select
    local.get 2
    call $fn_323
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
    f32.load offset=8
    local.get 0
    f32.load
    f32.sub
    local.get 2
    call $fn_323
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
    f32.load offset=12
    local.get 0
    f32.load offset=4
    f32.sub
    local.get 2
    call $fn_323
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 1
    i32.const 118075
    i32.const 4
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1293
  ;; Public source: SkOpSegment::existing(double, SkOpSegment const*) const | src/pathops/SkOpSegment.cpp | match: exact
  (func $fn_1293 (type 74) (param i32 f64 i32) (result i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 0
    i32.load offset=164
    local.get 0
    f32.load offset=184
    local.get 1
    local.get 0
    i32.load offset=196
    i32.const 2
    i32.shl
    i32.const 1833220
    i32.add
    i32.load
    call_indirect (type 27)
    local.get 0
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 4
              local.tee 3
              f64.load
              local.tee 11
              f64.eq
              if  ;; label = @6
                local.get 3
                local.set 0
                br 3 (;@3;)
              end
              local.get 11
              local.get 1
              f64.sub
              f64.abs
              f64.const 0x1p-50 (;=8.88178e-16;)
              f64.lt
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 5
                local.get 3
                i32.const 8
                i32.add
                call $fn_571
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=196
                local.tee 4
                i32.const 1
                i32.eq
                br_if 2 (;@4;)
                local.get 5
                i32.const 8
                i32.add
                local.get 0
                i32.load offset=164
                local.get 0
                f32.load offset=184
                local.get 1
                local.get 3
                f64.load
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                local.get 4
                i32.const 2
                i32.shl
                i32.const 1833220
                i32.add
                i32.load
                call_indirect (type 27)
                local.get 5
                f32.load offset=8
                local.tee 7
                local.get 3
                f32.load offset=8
                local.tee 8
                f32.sub
                local.tee 9
                local.get 9
                f32.mul
                local.get 5
                f32.load offset=12
                local.tee 9
                local.get 3
                f32.load offset=12
                local.tee 10
                f32.sub
                local.tee 6
                local.get 6
                f32.mul
                f32.add
                f32.const 0x1p-22 (;=2.38419e-07;)
                local.get 8
                local.get 5
                f32.load
                local.tee 8
                f32.sub
                local.tee 6
                local.get 6
                f32.mul
                local.get 10
                local.get 5
                f32.load offset=4
                local.tee 10
                f32.sub
                local.tee 6
                local.get 6
                f32.mul
                f32.add
                local.tee 6
                local.get 6
                f32.add
                local.tee 6
                local.get 6
                f32.const 0x1p-22 (;=2.38419e-07;)
                f32.lt
                select
                local.tee 6
                f32.gt
                br_if 0 (;@6;)
                local.get 7
                local.get 8
                f32.sub
                local.tee 7
                local.get 7
                f32.mul
                local.get 9
                local.get 10
                f32.sub
                local.tee 7
                local.get 7
                f32.mul
                f32.add
                local.get 6
                f32.gt
                i32.eqz
                br_if 2 (;@4;)
              end
              local.get 1
              local.get 3
              f64.load
              f64.lt
              br_if 3 (;@2;)
              local.get 3
              i32.load offset=64
              local.tee 4
              br_if 0 (;@5;)
            end
            i32.const 0
            local.set 0
            br 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=20
          local.tee 4
          local.get 3
          i32.eq
          br_if 1 (;@2;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 4
              i32.load offset=16
              i32.load offset=32
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              f64.load
              local.get 1
              f64.ne
              br_if 0 (;@5;)
              local.get 4
              f32.load offset=8
              local.get 5
              f32.load
              f32.ne
              br_if 0 (;@5;)
              local.get 4
              f32.load offset=12
              local.get 5
              f32.load offset=4
              f32.ne
              br_if 0 (;@5;)
              local.get 3
              local.set 0
              br 2 (;@3;)
            end
            local.get 4
            i32.load offset=20
            local.tee 4
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        call $fn_1006
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 3
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 1294
  ;; Public source: SkOpSegment::addCurveTo(SkOpSpanBase const*, SkOpSpanBase const*, SkPathWriter*) const | src/pathops/SkOpSegment.cpp | match: close
  (func $fn_1294 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64 i64 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 2
      local.get 1
      f64.load
      local.get 2
      f64.load
      f64.lt
      select
      local.tee 5
      i32.load8_u offset=89
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.store8 offset=89
      local.get 1
      i32.load offset=32
      local.get 1
      local.get 2
      local.get 4
      i32.const 24
      i32.add
      local.tee 6
      call $fn_2304
      local.get 6
      local.get 0
      i32.load offset=196
      call $fn_4317
      local.get 0
      i32.load offset=196
      local.set 6
      local.get 4
      i32.load8_u offset=120
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.load offset=844
        local.tee 0
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.eq
          br_if 1 (;@2;)
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 0
            call $fn_615
            br_if 2 (;@2;)
          end
          local.get 3
          call $fn_1652
        end
        local.get 3
        local.get 1
        i32.store offset=848
        local.get 3
        local.get 1
        i32.store offset=840
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.const 1
                local.get 5
                select
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              i32.const 0
              local.set 6
              global.get 0
              i32.const 32
              i32.sub
              local.tee 0
              global.set 0
              i32.const 1
              local.set 1
              block  ;; label = @6
                local.get 3
                i32.load offset=840
                local.tee 5
                local.get 2
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                local.get 5
                call $fn_615
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                local.get 2
                local.get 3
                i32.load offset=844
                local.tee 5
                i32.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 5
                  call $fn_615
                  br_if 1 (;@6;)
                  local.get 3
                  i32.load offset=844
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=840
                  local.tee 5
                  local.get 1
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 1
                  call $fn_615
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=844
                  local.tee 1
                  f32.load offset=8
                  local.tee 9
                  local.get 3
                  i32.load offset=840
                  local.tee 5
                  f32.load offset=8
                  f32.sub
                  local.get 2
                  f32.load offset=12
                  local.get 1
                  f32.load offset=12
                  local.tee 10
                  f32.sub
                  f32.mul
                  local.get 10
                  local.get 5
                  f32.load offset=12
                  f32.sub
                  local.get 2
                  f32.load offset=8
                  local.get 9
                  f32.sub
                  f32.mul
                  f32.eq
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 408
                  i32.add
                  local.set 5
                  local.get 0
                  local.get 3
                  i32.load offset=712
                  if (result i32)  ;; label = @8
                    local.get 1
                  else
                    local.get 0
                    local.get 3
                    i32.load offset=848
                    i64.load offset=8
                    local.tee 7
                    i64.store offset=16
                    local.get 0
                    local.get 7
                    i64.store offset=24
                    local.get 5
                    local.get 0
                    i32.const 16
                    i32.add
                    call $fn_463
                    local.get 3
                    i32.load offset=844
                  end
                  i64.load offset=8
                  local.tee 7
                  i64.store offset=8
                  local.get 0
                  local.get 7
                  i64.store offset=24
                  local.get 5
                  local.get 0
                  i32.const 8
                  i32.add
                  call $fn_325
                  drop
                  local.get 3
                  local.get 3
                  i32.load offset=844
                  i32.store offset=840
                end
                local.get 3
                local.get 2
                i32.store offset=844
                i32.const 1
                local.set 1
              end
              local.get 0
              i32.const 32
              i32.add
              global.set 0
              local.get 1
              br_if 3 (;@2;)
              br 4 (;@1;)
            end
            local.get 4
            local.get 4
            f64.load offset=40
            f32.demote_f64
            f32.store offset=16
            local.get 4
            local.get 4
            f64.load offset=48
            f32.demote_f64
            f32.store offset=20
            global.get 0
            i32.const 32
            i32.sub
            local.tee 0
            global.set 0
            local.get 0
            i32.const 16
            i32.add
            local.get 3
            local.get 2
            call $fn_2944
            local.get 0
            local.get 4
            i64.load offset=16 align=4
            local.tee 7
            i64.store offset=8
            local.get 0
            local.get 7
            i64.store offset=24
            local.get 0
            local.get 0
            i64.load offset=16 align=4
            i64.store
            local.get 3
            i32.const 408
            i32.add
            local.get 0
            i32.const 8
            i32.add
            local.get 0
            call $fn_694
            local.get 0
            i32.const 32
            i32.add
            global.set 0
            br 2 (;@2;)
          end
          local.get 4
          local.get 4
          f64.load offset=40
          f32.demote_f64
          f32.store offset=16
          local.get 4
          local.get 4
          f64.load offset=48
          f32.demote_f64
          f32.store offset=20
          local.get 4
          f32.load offset=72
          local.set 9
          global.get 0
          i32.const 32
          i32.sub
          local.tee 0
          global.set 0
          local.get 0
          i32.const 16
          i32.add
          local.get 3
          local.get 2
          call $fn_2944
          local.get 0
          local.get 4
          i64.load offset=16 align=4
          local.tee 7
          i64.store offset=8
          local.get 0
          local.get 7
          i64.store offset=24
          local.get 0
          local.get 0
          i64.load offset=16 align=4
          i64.store
          local.get 3
          i32.const 408
          i32.add
          local.get 0
          i32.const 8
          i32.add
          local.get 0
          local.get 9
          call $fn_607
          local.get 0
          i32.const 32
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        local.get 4
        local.get 4
        f64.load offset=40
        f32.demote_f64
        f32.store offset=16
        local.get 4
        local.get 4
        f64.load offset=48
        f32.demote_f64
        f32.store offset=20
        local.get 4
        local.get 4
        f64.load offset=56
        f32.demote_f64
        f32.store offset=8
        local.get 4
        local.get 4
        f64.load offset=64
        f32.demote_f64
        f32.store offset=12
        global.get 0
        i32.const 48
        i32.sub
        local.tee 0
        global.set 0
        local.get 0
        i32.const 24
        i32.add
        local.get 3
        local.get 2
        call $fn_2944
        local.get 0
        local.get 4
        i64.load offset=16 align=4
        local.tee 7
        i64.store offset=40
        local.get 0
        local.get 4
        i64.load offset=8 align=4
        local.tee 8
        i64.store offset=32
        local.get 0
        local.get 7
        i64.store offset=16
        local.get 0
        local.get 8
        i64.store offset=8
        local.get 0
        local.get 0
        i64.load offset=24 align=4
        i64.store
        local.get 3
        i32.const 408
        i32.add
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        call $fn_870
        local.get 0
        i32.const 48
        i32.add
        global.set 0
      end
      i32.const 1
      local.set 6
    end
    local.get 4
    i32.const 128
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1295
  ;; Public source: SkPathWriter::isClosed() const | src/pathops/SkPathWriter.cpp | match: exact
  (func $fn_1295 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=848
    local.tee 1
    local.get 0
    i32.load offset=844
    local.tee 0
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      call $fn_615
      local.set 2
    end
    local.get 2)
  ;; Function 1296
  ;; Public source: SkOpSpan::computeWindSum() | src/pathops/SkOpSpan.cpp | match: exact
  (func $fn_1296 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=32
    i32.load offset=152
    i32.load
    i32.load offset=8
    local.set 2
    loop  ;; label = @1
      local.get 0
      local.get 2
      call $fn_4291
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 9
        i32.lt_u
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br_if 1 (;@1;)
      end
    end
    local.get 0
    i32.load offset=68)
  ;; Function 1297
  ;; Public source: SkOpPtT::find(SkOpSegment const*) const | src/pathops/SkOpSpan.cpp | match: exact
  (func $fn_1297 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.set 2
    block  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.load offset=16
        i32.load offset=32
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load8_u offset=24
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 2
        i32.load offset=20
        local.tee 2
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 1298
  ;; Public source: SkOpCoincidence::addEndMovedSpans(SkOpSpan const*, SkOpSpanBase const*) | src/pathops/SkOpCoincidence.cpp | match: close
  (func $fn_1298 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f32 f32)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=20
      local.tee 6
      i32.eq
      if  ;; label = @2
        i32.const 1
        local.set 15
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=32
      local.set 9
      local.get 3
      i32.const 256
      i32.add
      local.set 16
      i32.const 100000
      local.set 11
      local.get 1
      i32.const 8
      i32.add
      local.set 17
      loop  ;; label = @2
        local.get 11
        i32.const 1
        i32.gt_u
        local.set 15
        local.get 11
        i32.const 2
        i32.lt_u
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load offset=16
            local.tee 7
            i32.load offset=32
            local.tee 10
            local.get 9
            i32.eq
            br_if 0 (;@4;)
            local.get 6
            i32.load8_u offset=24
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 6
            local.get 7
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.get 9
            local.get 10
            local.get 6
            f64.load
            local.tee 19
            call $fn_4297
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.get 9
            local.get 10
            local.get 19
            call $fn_4297
            br_if 0 (;@4;)
            local.get 3
            i32.const 512
            i32.add
            local.get 9
            i32.load offset=164
            local.get 9
            f32.load offset=184
            local.get 1
            f64.load
            local.get 9
            i32.load offset=196
            i32.const 2
            i32.shl
            i32.const 1832960
            i32.add
            i32.load
            call_indirect (type 27)
            local.get 3
            local.get 1
            f32.load offset=8
            f64.promote_f32
            local.tee 19
            f64.store offset=480
            local.get 1
            f32.load offset=12
            local.set 24
            local.get 3
            local.get 3
            f64.load offset=520
            local.get 19
            f64.add
            f64.store offset=496
            local.get 3
            local.get 24
            f64.promote_f32
            local.tee 19
            f64.store offset=488
            local.get 3
            local.get 19
            local.get 3
            f64.load offset=512
            f64.sub
            f64.store offset=504
            i32.const 0
            local.set 12
            local.get 3
            i32.const 0
            i32.store16 offset=468
            local.get 3
            i32.const 0
            i32.store8 offset=473
            local.get 3
            i32.const 16
            i32.add
            local.tee 4
            i32.const 0
            i32.const 448
            memory.fill
            local.get 3
            i32.const 0
            i32.store8 offset=470
            local.get 3
            i32.const 256
            i32.store16 offset=471 align=1
            local.get 3
            i32.const 0
            i32.store offset=464
            local.get 10
            i32.load offset=164
            local.get 10
            f32.load offset=184
            local.get 3
            i32.const 480
            i32.add
            local.get 4
            local.get 10
            i32.load offset=196
            i32.const 2
            i32.shl
            i32.const 1832940
            i32.add
            i32.load
            call_indirect (type 48)
            local.get 3
            i32.load8_u offset=470
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              f64.const 0x0p+0 (;=0;)
              local.get 16
              local.get 12
              i32.const 3
              i32.shl
              i32.add
              f64.load
              local.tee 19
              f64.sub
              f64.const 0x1p+0 (;=1;)
              local.get 19
              f64.sub
              f64.mul
              f64.const 0x0p+0 (;=0;)
              f64.le
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.const 16
                i32.add
                local.get 12
                i32.const 4
                i32.shl
                i32.add
                v128.load align=8
                v128.store align=8
                local.get 3
                local.get 17
                v128.load64_zero align=4
                f64x2.promote_low_f32x4
                v128.store offset=528
                block  ;; label = @7
                  local.get 3
                  local.get 3
                  i32.const 528
                  i32.add
                  call $fn_503
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 19
                  call $fn_1443
                  local.tee 4
                  local.get 6
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=16
                  local.get 1
                  call $fn_2308
                  drop
                  local.get 4
                  i32.load8_u offset=24
                  br_if 0 (;@7;)
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=32
                        local.tee 7
                        i32.load offset=196
                        local.tee 5
                        local.get 4
                        i32.load offset=16
                        i32.load offset=32
                        local.tee 13
                        i32.load offset=196
                        local.tee 8
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 5
                        local.get 8
                        i32.gt_s
                        br_if 1 (;@9;)
                        local.get 5
                        local.get 5
                        i32.const 1
                        i32.add
                        i32.const 2
                        i32.shr_s
                        i32.sub
                        i32.const 1
                        i32.shl
                        i32.const 2
                        i32.add
                        local.tee 18
                        i32.const 0
                        i32.le_s
                        br_if 0 (;@10;)
                        local.get 7
                        i32.load offset=164
                        local.set 5
                        local.get 13
                        i32.load offset=164
                        local.set 8
                        i32.const 0
                        local.set 14
                        loop  ;; label = @11
                          local.get 5
                          f32.load
                          local.tee 24
                          local.get 8
                          f32.load
                          local.tee 25
                          f32.lt
                          br_if 1 (;@10;)
                          local.get 24
                          local.get 25
                          f32.gt
                          br_if 2 (;@9;)
                          local.get 8
                          i32.const 4
                          i32.add
                          local.set 8
                          local.get 5
                          i32.const 4
                          i32.add
                          local.set 5
                          local.get 14
                          i32.const 1
                          i32.add
                          local.tee 14
                          local.get 18
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      local.set 5
                      local.get 1
                      local.set 8
                      local.get 6
                      local.set 7
                      local.get 2
                      br 1 (;@8;)
                    end
                    local.get 13
                    local.set 5
                    local.get 7
                    local.set 13
                    local.get 4
                    local.set 8
                    local.get 1
                    local.set 4
                    local.get 2
                    local.set 7
                    local.get 6
                  end
                  local.set 14
                  local.get 4
                  f64.load
                  local.set 19
                  local.get 7
                  f64.load
                  local.set 22
                  block  ;; label = @8
                    local.get 8
                    f64.load
                    local.tee 21
                    local.get 14
                    f64.load
                    local.tee 20
                    f64.gt
                    i32.eqz
                    if  ;; label = @9
                      local.get 21
                      local.set 23
                      local.get 20
                      local.set 21
                      local.get 19
                      local.set 20
                      local.get 22
                      local.set 19
                      br 1 (;@8;)
                    end
                    local.get 20
                    local.set 23
                    local.get 22
                    local.set 20
                  end
                  local.get 0
                  local.get 5
                  local.get 13
                  local.get 23
                  local.get 21
                  local.get 20
                  local.get 19
                  local.get 3
                  i32.const 528
                  i32.add
                  call $fn_4296
                  i32.eqz
                  br_if 4 (;@3;)
                end
                local.get 3
                i32.load8_u offset=470
                local.set 4
              end
              local.get 12
              i32.const 1
              i32.add
              local.tee 12
              local.get 4
              i32.const 255
              i32.and
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 11
          i32.const 1
          i32.sub
          local.set 11
          local.get 6
          i32.load offset=20
          local.tee 6
          local.get 2
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      i32.const 0
      local.set 15
    end
    local.get 3
    i32.const 544
    i32.add
    global.set 0
    local.get 15)
  ;; Function 1299
  ;; Public source: AlmostLessOrEqualUlps(float, float) | src/pathops/SkPathOpsTypes.cpp | match: exact
  (func $fn_1299 (type 65) (param f32 f32) (result i32)
    (local i32 f32 f32)
    local.get 1
    f32.abs
    local.set 3
    block  ;; label = @1
      local.get 0
      f32.abs
      local.tee 4
      f32.const 0x1p-20 (;=9.53674e-07;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.const 0x1p-20 (;=9.53674e-07;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      f32.const 0x1p-19 (;=1.90735e-06;)
      f32.add
      f32.lt
      return
    end
    i32.const 0
    local.get 3
    i32.reinterpret_f32
    i32.sub
    local.get 1
    i32.reinterpret_f32
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    select
    i32.const 16
    i32.add
    i32.const 0
    local.get 4
    i32.reinterpret_f32
    i32.sub
    local.get 0
    i32.reinterpret_f32
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    select
    i32.gt_s)
