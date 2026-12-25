  ;; Function 5100
  ;; Initial table slot: 3702
  (func $fn_5100 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 943096
    i32.store
    local.get 0
    i32.load offset=188
    i32.const 1
    call $via_image_make_copy_with_default_mipmaps_287
    block  ;; label = @1
      local.get 0
      i32.load offset=148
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
    i32.const 128
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.const 100
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.const 72
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.const 44
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 5101
  ;; Public source: SkYUVAPixmapInfo::isSupported(SkYUVAPixmapInfo::SupportedDataTypes const&) const | src/core/SkYUVAPixmaps.cpp | match: exact
  (func $fn_5101 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=128
      local.set 0
      i32.const 3
      local.set 5
      i32.const 1
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  br_table 5 (;@2;) 4 (;@3;) 4 (;@3;) 3 (;@4;) 3 (;@4;) 0 (;@7;) 0 (;@7;) 1 (;@6;) 1 (;@6;) 4 (;@3;) 4 (;@3;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 2 (;@5;)
                end
                i32.const 1
                local.set 2
                i32.const 1
                local.set 4
                i32.const 1
                local.set 5
                br 3 (;@3;)
              end
              i32.const 4
              local.set 5
              i32.const 1
              local.set 4
              br 2 (;@3;)
            end
            unreachable
          end
          i32.const 2
          local.set 5
          i32.const 1
          local.set 9
          i32.const 1
          local.set 4
        end
        local.get 1
        i32.load
        local.tee 7
        i32.const 1
        local.get 0
        i32.const 4
        i32.sub
        local.tee 8
        local.get 3
        i32.const 2
        i32.shl
        local.tee 1
        i32.const 363256
        i32.add
        i32.load
        i32.add
        i32.shl
        i32.and
        local.tee 0
        i32.const 0
        i32.ne
        local.set 6
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 9
        i32.const 1
        local.get 8
        local.get 1
        i32.const 363308
        i32.add
        i32.load
        i32.add
        i32.shl
        local.get 7
        i32.and
        local.tee 0
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.ne
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 3
          i32.const 10
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 3
          i32.shl
          local.tee 0
          i32.const 390
          i32.and
          local.get 0
          i32.const 1536
          i32.and
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          i32.const 4
          local.set 2
        end
        local.get 7
        local.get 2
        local.get 8
        i32.add
        i32.shr_u
        local.tee 6
        local.get 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        i32.const 3
        local.set 2
        i32.const 1
        local.get 8
        i32.const 4
        i32.const 0
        local.get 3
        i32.const 7
        i32.sub
        i32.const 2
        i32.lt_u
        select
        i32.add
        i32.shl
        local.get 7
        i32.and
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.const 0
          i32.ne
          local.set 6
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 1
      i32.and
    end)
  ;; Function 5102
  ;; Public source: SkYUVAInfo::PlaneSubsamplingFactors(SkYUVAInfo::PlaneConfig, SkYUVAInfo::Subsampling, int) | src/core/SkYUVAInfo.cpp | match: exact
  ;; Initial table slot: 5115
  (func $fn_5102 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 13
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const 2
            i32.eq
            local.set 5
            br 1 (;@3;)
          end
          i32.const 1
          local.set 5
          local.get 2
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 5
          i32.sub
          local.tee 7
          i32.const 7
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 195
          local.get 7
          i32.shr_u
          i32.const 1
          i32.and
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        i32.const 3
        local.set 5
        local.get 1
        local.tee 6
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                br_table 4 (;@2;) 3 (;@3;) 3 (;@3;) 2 (;@4;) 2 (;@4;) 0 (;@6;) 0 (;@6;) 1 (;@5;) 1 (;@5;) 3 (;@3;) 3 (;@3;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 5 (;@1;)
              end
              i32.const 1
              local.set 5
              br 2 (;@3;)
            end
            i32.const 4
            local.set 5
            br 1 (;@3;)
          end
          i32.const 2
          local.set 5
        end
        i32.const 0
        local.set 6
        i32.const 0
        local.set 4
        local.get 3
        local.get 5
        i32.ge_u
        br_if 0 (;@2;)
        i32.const 1
        local.set 6
        local.get 1
        i32.const 13
        i32.gt_u
        if  ;; label = @3
          i32.const 1
          local.set 4
          br 1 (;@2;)
        end
        i32.const 1
        local.set 4
        block  ;; label = @3
          i32.const 1
          local.get 1
          i32.shl
          local.tee 5
          i32.const 390
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 1560
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 13
              i32.eq
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 3
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 3
          i32.const 1
          i32.sub
          i32.const 1
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.sub
        local.tee 1
        i32.const 6
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 2
        i32.shl
        local.tee 1
        i32.const 362872
        i32.add
        i32.load
        local.set 4
        local.get 1
        i32.const 362848
        i32.add
        i32.load
        local.set 6
      end
      local.get 0
      local.get 4
      i32.store offset=4
      local.get 0
      local.get 6
      i32.store
      return
    end
    unreachable)
  ;; Function 5103
  (func $fn_5103 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.tee 5
    local.tee 3
    i64.const 0
    i64.store offset=4 align=4
    local.get 3
    i32.const 0
    i32.store
    local.get 3
    i64.const 0
    i64.store offset=12 align=4
    local.get 4
    i64.const 0
    i64.store offset=8
    local.get 4
    i32.const 16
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
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      local.get 4
      i32.const 8
      i32.add
      call $fn_1201
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i64.load offset=8
      i64.store align=4
      local.get 5
      local.get 3
      call $fn_360
      local.get 0
      local.get 4
      i64.load offset=28 align=4
      i64.store offset=20 align=4
    end
    local.get 3
    call $fn_211
    drop
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5104
  (func $fn_5104 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 6
    i32.const 20
    i32.add
    local.get 5
    call $fn_303
    block  ;; label = @1
      local.get 6
      i32.load8_u offset=60
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      i32.const 0
      i32.store offset=12
      local.get 6
      i32.const 20
      i32.add
      local.get 1
      i32.const 0
      local.get 6
      i32.const 12
      i32.add
      call $fn_1561
      local.get 6
      local.get 6
      i32.load offset=20
      i32.store offset=16
      local.get 6
      i32.const 0
      i32.store offset=20
      local.get 0
      local.get 6
      i32.const 16
      i32.add
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      call $fn_2659
      block  ;; label = @2
        local.get 6
        i32.load offset=16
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
        local.get 6
        i32.load offset=20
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
      local.get 6
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5105
  (func $fn_5105 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=16
    if  ;; label = @1
      local.get 3
      i64.const 0
      i64.store
      local.get 3
      i32.const 8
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
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i64.load offset=4 align=4
        i64.store
        local.get 4
        local.get 0
        i32.const 12
        i32.add
        call $fn_360
        local.get 3
        local.get 0
        i64.load offset=24 align=4
        i64.store offset=20 align=4
        local.get 3
        local.get 1
        local.get 2
        call $fn_3624
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        call $fn_2469
      end
      local.get 4
      call $fn_211
      drop
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5106
  ;; Public source: SkBitmap::notifyPixelsChanged() const | src/core/SkBitmap.cpp | match: exact
  (func $fn_5106 (type 0) (param i32)
    local.get 0
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_2469
    end)
  ;; Function 5107
  ;; Initial table slot: 3697
  (func $fn_5107 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=16
    if (result i32)  ;; label = @1
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      i32.const 12
      i32.add
      local.tee 6
      local.get 1
      i32.load offset=8
      call $fn_2037
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.load
        local.set 0
        local.get 1
        local.get 4
        i32.const 0
        local.get 1
        i32.load offset=16
        local.tee 5
        select
        local.tee 2
        i32.store
        local.get 0
        if  ;; label = @3
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 1
          i32.load
          local.set 2
        end
        i32.const 0
        local.get 4
        local.get 5
        select
        local.set 5
        i32.const 0
        local.set 0
        block  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.set 7
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=44
          local.set 7
          local.get 2
          i32.load offset=40
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=4
          local.tee 0
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 0
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i32.load
          drop
          local.get 2
          local.set 0
        end
        local.get 1
        i32.const 4
        i32.add
        local.get 6
        local.get 0
        local.get 7
        call $fn_628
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
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 3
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
      local.get 4
      i32.const 0
      i32.ne
    else
      i32.const 0
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5108
  (func $fn_5108 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=16
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 4
      local.get 1
      i32.const 0
      i32.store
    end
    local.get 0
    i32.load
    local.set 1
    local.get 0
    local.get 4
    i32.store
    local.get 1
    if  ;; label = @1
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
      local.get 0
      i32.load
      local.set 4
    end
    i32.const 0
    local.set 1
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.set 5
        br 1 (;@1;)
      end
      local.get 4
      i32.load offset=44
      local.set 5
      local.get 4
      i32.load offset=40
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 4
      local.get 3
      local.get 5
      i32.mul
      i32.add
      local.get 2
      local.get 1
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      i32.mul
      i32.add
      local.set 1
    end
    local.get 0
    i32.const 4
    i32.add
    local.get 0
    i32.const 12
    i32.add
    local.get 1
    local.get 5
    call $fn_628)
  ;; Function 5109
  ;; Public source: SkImageInfo::validRowBytes(unsigned long) const | src/core/SkBitmap.cpp (shared by several files) | match: exact
  (func $fn_5109 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 1
    i64.extend_i32_u
    local.get 0
    i64.load32_s offset=12
    local.get 2
    i32.const 2
    i32.shl
    i32.const 129996
    i32.add
    i64.load32_s
    i64.mul
    i64.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      i32.const -1
      local.get 0
      i32.const 2
      i32.shl
      i32.const 129760
      i32.add
      i32.load
      i32.shl
      local.get 1
      i32.and
      local.get 1
      i32.eq
    else
      i32.const 0
    end)
  ;; Function 5110
  ;; Public source: SkBitmap::reset() | src/core/SkBitmap.cpp | match: likely
  (func $fn_5110 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load
    local.set 1
    local.get 0
    i32.const 0
    i32.store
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
    local.get 0
    i32.const 4
    i32.add
    call $fn_762)
  ;; Function 5111
  (func $fn_5111 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load offset=48
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      local.get 3
      i32.store offset=12
      local.get 0
      i32.const 52
      i32.add
      local.get 2
      i32.const 12
      i32.add
      call $fn_3312
      local.get 2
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5112
  (func $fn_5112 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.atomic.load offset=48
    local.tee 1
    if (result i32)  ;; label = @1
      local.get 1
    else
      loop  ;; label = @2
        i32.const 942992
        i32.const 2
        i32.atomic.rmw.add
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 0
      i32.const 0
      local.get 1
      i32.const 1
      i32.or
      local.tee 0
      i32.atomic.rmw.cmpxchg offset=48
      local.tee 1
      local.get 0
      local.get 1
      select
    end
    i32.const -2
    i32.and)
  ;; Function 5113
  (func $fn_5113 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    call $fn_3623
    local.tee 0
    i32.const 0
    i32.store offset=48
    local.get 0
    local.get 4
    i32.store offset=44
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
    i32.const 943004
    i32.store
    local.get 0
    i32.const 52
    i32.add
    local.tee 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i32.const 0
    i32.store8 offset=4
    local.get 1
    i32.const 1
    i32.store
    local.get 1
    i64.const 17179869184
    i64.store offset=24 align=4
    local.get 1
    local.get 1
    i32.const 12
    i32.add
    i32.store offset=20
    local.get 0
    i32.const 0
    i32.store8 offset=84
    local.get 0
    i32.const 0
    i32.atomic.store offset=48
    local.get 0
    i32.const 0
    i32.store8 offset=85
    local.get 0)
  ;; Function 5114
  ;; Public source: SkBitmapCache::Rec::install(SkBitmap*) | src/core/SkBitmapCache.cpp | match: likely
  (func $fn_5114 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 52
    i32.add
    local.set 3
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=52
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=64
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=68
              br_if 1 (;@4;)
              i32.const 0
              local.set 2
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=104
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 72
                i32.add
                local.set 4
                br 1 (;@5;)
              end
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 1)
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=64
                local.set 1
                i32.const 0
                local.set 2
                local.get 0
                i32.const 0
                i32.store offset=64
                local.get 1
                i32.eqz
                br_if 5 (;@1;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=4
                call_indirect (type 0)
                br 5 (;@1;)
              end
              local.get 0
              i32.const 1
              i32.store8 offset=104
              local.get 0
              i32.const 72
              i32.add
              local.tee 4
              local.get 0
              i32.load offset=64
              local.tee 2
              i32.eqz
              br_if 2 (;@3;)
              drop
            end
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            br 2 (;@2;)
          end
          local.get 0
          i32.const 72
          i32.add
        end
        local.set 4
        local.get 0
        i32.load offset=68
      end
      local.set 2
      local.get 1
      local.get 4
      local.get 2
      local.get 0
      i32.load offset=92
      i32.const 3676
      local.get 0
      call $fn_714
      drop
      local.get 0
      i32.load offset=96
      local.set 2
      local.get 1
      i32.load
      local.tee 1
      i32.const 2
      i32.store8 offset=85
      local.get 1
      local.get 2
      i32.atomic.store offset=48
      i32.const 1
      local.set 2
      local.get 0
      local.get 0
      i32.load offset=100
      i32.const 1
      i32.add
      i32.store offset=100
    end
    local.get 3
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.const 1
      call $fn_255
    end
    local.get 2)
  ;; Function 5115
  (func $fn_5115 (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=16
    i32.store offset=44
    local.get 2
    local.get 0
    i64.load offset=8 align=4
    i64.store offset=36 align=4
    local.get 2
    local.get 0
    i64.load align=4
    local.tee 3
    i64.store offset=28 align=4
    local.get 2
    i32.const 8
    i32.add
    local.tee 0
    i32.const 1855912
    local.get 3
    i64.const 4294967295
    i64.and
    i64.const 7092432121842630656
    i64.or
    i32.const 20
    call $fn_961
    local.get 0
    i32.const 3675
    local.get 1
    call $fn_1207
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5116
  (func $fn_5116 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=4
    local.tee 5
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 1
      local.get 1
      i64.load32_s offset=12
      local.get 5
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i64.load32_s
      i64.mul
      local.tee 9
      i32.wrap_i64
      i32.const 0
      local.get 9
      i64.const 2147483648
      i64.lt_u
      select
      local.tee 8
      call $fn_857
      local.tee 6
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        call $fn_5118
        local.tee 5
        if  ;; label = @3
          local.get 6
          local.get 5
          call_indirect (type 1)
          local.set 7
          i32.const 0
          br 1 (;@2;)
        end
        local.get 6
        i32.const 0
        call $fn_313
      end
      local.set 5
      local.get 5
      local.get 7
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.set 3
      local.get 7
      if  ;; label = @2
        local.get 7
        local.get 7
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.set 3
      end
      local.get 4
      local.get 8
      i32.store offset=4
      local.get 4
      local.get 3
      i32.store
      local.get 4
      i32.const 8
      i32.add
      local.set 6
      local.get 1
      i32.load
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 6
      local.get 3
      i32.store
      local.get 6
      local.get 1
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 4
      local.get 1
      i64.load offset=12 align=4
      i64.store offset=20 align=4
      local.get 2
      local.get 4
      i64.load
      i64.store align=4
      local.get 2
      i32.const 8
      i32.add
      local.get 6
      call $fn_390
      local.get 2
      local.get 4
      i64.load offset=20 align=4
      i64.store offset=20 align=4
      local.get 6
      call $fn_211
      drop
      i32.const 108
      call $allocate_or_abort_207
      local.tee 3
      i32.const 942920
      i32.store
      local.get 3
      i64.const 0
      i64.store offset=4 align=4
      local.get 3
      local.get 0
      v128.load align=4
      v128.store offset=32 align=4
      local.get 3
      local.get 0
      i32.load offset=16
      i32.store offset=48
      local.get 3
      i32.const 12
      i32.add
      i32.const 1855912
      local.get 3
      i64.load32_u offset=32
      i64.const 7092432121842630656
      i64.or
      i32.const 20
      call $fn_961
      local.get 3
      local.get 5
      i32.store offset=68
      local.get 3
      local.get 7
      i32.store offset=64
      local.get 3
      i32.const 0
      i32.store offset=60
      local.get 3
      i32.const 0
      i32.store8 offset=56
      local.get 3
      i32.const 1
      i32.store offset=52
      local.get 3
      i32.const 72
      i32.add
      local.set 2
      local.get 1
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 2
      local.get 0
      i32.store
      local.get 2
      local.get 1
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 1
      i64.load offset=12 align=4
      local.set 9
      local.get 3
      i32.const 1
      i32.store8 offset=104
      local.get 3
      i32.const 0
      i32.store offset=100
      local.get 3
      local.get 8
      i32.store offset=92
      local.get 3
      local.get 9
      i64.store offset=84 align=4
      local.get 3
      call $fn_1205
      i32.store offset=96
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5117
  ;; Public source: SkResourceCache::PostPurgeSharedID(unsigned long long) | src/core/SkResourceCache.cpp | match: likely
  (func $fn_5117 (type 227) (param i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i64.const 0
    i64.ne
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 4
      global.set 0
      block  ;; label = @2
        i32.const 1855908
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1855908
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 28
        call $allocate_or_abort_207
        local.tee 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i64.const 0
        i64.store offset=4 align=4
        local.get 1
        i32.const 4
        i32.store
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        i32.const 0
        i32.store8 offset=20
        local.get 1
        i32.const 1
        i32.store offset=16
        i32.const 1855904
        local.get 1
        i32.store
        i32.const 1855908
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1855904
      i32.load
      local.tee 5
      i32.const 16
      i32.add
      local.set 6
      local.get 5
      i32.const 1
      i32.atomic.rmw.sub offset=16
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 6
        call $fn_253
      end
      local.get 5
      i32.load offset=12
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          i32.load offset=4
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 1
          local.get 4
          local.get 0
          i64.store offset=8
          local.get 1
          i32.const 12
          i32.add
          local.set 8
          local.get 1
          i32.const 1
          i32.atomic.rmw.sub offset=12
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 8
            call $fn_253
          end
          global.get 0
          i32.const 32
          i32.sub
          local.tee 3
          global.set 0
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            local.get 1
            i32.load offset=8
            i32.const 1
            i32.shr_u
            i32.lt_s
            if  ;; label = @5
              local.get 1
              i32.load
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.get 4
              i64.load offset=8
              i64.store
              br 1 (;@4;)
            end
            local.get 2
            i32.const 536870911
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 1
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
            local.get 2
            i32.const 1
            i32.add
            f64.const 0x1.8p+0 (;=1.5;)
            call $fn_220
            local.get 1
            i32.load offset=4
            i32.const 3
            i32.shl
            local.tee 9
            local.get 3
            i32.load offset=8
            i32.add
            local.get 4
            i64.load offset=8
            i64.store
            local.get 3
            i64.load offset=8
            local.set 10
            block  ;; label = @5
              local.get 9
              i32.eqz
              local.tee 2
              br_if 0 (;@5;)
              local.get 2
              br_if 0 (;@5;)
              local.get 10
              i32.wrap_i64
              local.get 1
              i32.load
              local.get 9
              memory.copy
            end
            local.get 1
            i32.load8_u offset=8
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.load
              call $free_if_nonzero_208
            end
            local.get 1
            local.get 10
            i64.store32
            local.get 1
            local.get 10
            i64.const 34
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.or
            i32.store offset=8
            local.get 1
            i32.load offset=4
            local.set 2
          end
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 3
          i32.const 32
          i32.add
          global.set 0
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=12
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 8
            i32.const 1
            call $fn_255
          end
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 5
          i32.load offset=12
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 6
        i32.const 1
        call $fn_255
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
    end)
  ;; Function 5118
  (func $fn_5118 (type 19) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    call $fn_1730
    local.tee 0
    i32.store offset=12
    local.get 1
    local.get 0
    i32.store offset=8
    local.get 1
    i32.load offset=12
    i32.load offset=4
    i32.load offset=16
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 1)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5119
  ;; Public source: SkResourceCache::dump() const | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3674
  (func $fn_5119 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 0
    i32.load offset=32
    local.set 3
    local.get 1
    local.get 0
    i32.load offset=20
    i32.store offset=4
    local.get 1
    local.get 3
    i32.store
    local.get 1
    i32.const 61350
    i32.const 68720
    local.get 2
    select
    i32.store offset=8
    i32.const 116707
    local.get 1
    call $fn_423
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5120
  ;; Initial table slot: 3673
  (func $fn_5120 (type 4) (param i32 i32 i32)
    local.get 1
    call $fn_3290
    local.get 1
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 2
      local.get 1
      call_indirect (type 1)
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        return
      end
      local.get 0
      i32.const 40
      call $allocate_or_abort_207
      local.get 2
      local.get 1
      call $fn_5133
      i32.store
      return
    end
    local.get 0
    i32.const 40
    call $allocate_or_abort_207
    local.get 2
    i32.const 2
    call $fn_313
    local.get 2
    call $fn_5136
    i32.store)
  ;; Function 5121
  ;; Public source: SkResourceCache::setTotalByteLimit(unsigned long) | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3670
  (func $fn_5121 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.set 3
    local.get 0
    local.get 1
    i32.store offset=24
    block  ;; label = @1
      local.get 1
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      i32.const -1
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 1
      select
      local.set 4
      i32.const 1024
      i32.const 2147483647
      local.get 1
      select
      local.set 5
      loop  ;; label = @2
        local.get 4
        local.get 0
        i32.load offset=20
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.get 5
          i32.lt_s
          br_if 2 (;@1;)
        end
        local.get 2
        i32.load offset=8
        local.get 2
        local.get 2
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_1492
        end
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 3)
  ;; Function 5122
  ;; Public source: SkResourceCache::visitAll(void (*)(SkResourceCache::Rec const&, void*), void*) | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3664
  (func $fn_5122 (type 4) (param i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        call_indirect (type 2)
        local.get 0
        i32.load offset=8
        local.tee 0
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5123
  ;; Public source: SkResourceCache::add(SkResourceCache::Rec*, void*) | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3663
  (func $fn_5123 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    call $fn_3290
    local.get 0
    i32.load offset=12
    local.set 5
    local.get 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load offset=4
            local.tee 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.get 6
            i32.load offset=4
            local.tee 4
            local.get 4
            i32.const 1
            i32.le_u
            select
            local.tee 10
            local.get 3
            i32.const 1
            i32.sub
            i32.and
            local.set 4
            loop  ;; label = @5
              local.get 5
              i32.load offset=8
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              local.tee 9
              i32.load
              local.tee 7
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 7
                local.get 10
                i32.eq
                if  ;; label = @7
                  local.get 9
                  i32.load offset=4
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.load offset=8
                  call_indirect (type 1)
                  local.set 7
                  i32.const 0
                  local.set 3
                  local.get 6
                  i32.load
                  local.tee 11
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.const 2
                    i32.shl
                    local.tee 12
                    i32.add
                    i32.load
                    local.get 7
                    local.get 12
                    i32.add
                    i32.load
                    i32.eq
                    if  ;; label = @9
                      local.get 11
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      i32.ne
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                  end
                  local.get 5
                  i32.load offset=4
                  local.set 3
                end
                local.get 4
                local.get 3
                i32.const 0
                local.get 4
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 4
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 3
                i32.lt_s
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 9
            i32.load offset=4
            local.tee 3
            local.get 3
            i32.load
            i32.load offset=16
            call_indirect (type 1)
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 3
            call $fn_1492
          end
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.store offset=4
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.store offset=8
          end
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 0
          i32.load offset=8
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.store offset=8
          end
          local.get 0
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.get 0
          i32.load offset=20
          i32.add
          i32.store offset=20
          local.get 0
          local.get 0
          i32.load offset=32
          i32.const 1
          i32.add
          i32.store offset=32
          local.get 0
          i32.load offset=12
          local.tee 5
          i32.load
          i32.const 2
          i32.shl
          local.get 5
          i32.load offset=4
          local.tee 3
          i32.const 3
          i32.mul
          i32.ge_s
          if  ;; label = @4
            local.get 5
            i32.const 4
            local.get 3
            i32.const 1
            i32.shl
            local.get 3
            i32.const 0
            i32.le_s
            select
            call $fn_5124
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          local.set 8
          local.get 5
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          i32.const 1
          local.get 8
          i32.load offset=4
          local.tee 4
          local.get 4
          i32.const 1
          i32.le_u
          select
          local.tee 9
          local.get 3
          i32.const 1
          i32.sub
          i32.and
          local.set 4
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 5
            i32.load offset=8
            local.get 4
            i32.const 3
            i32.shl
            i32.add
            local.tee 6
            i32.load
            local.tee 7
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 9
              i32.store
              local.get 6
              local.get 1
              i32.store offset=4
              local.get 5
              local.get 5
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 4 (;@1;)
            end
            local.get 7
            local.get 9
            i32.eq
            if  ;; label = @5
              local.get 6
              i32.load offset=4
              local.tee 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 1)
              local.set 7
              i32.const 0
              local.set 3
              local.get 8
              i32.load
              local.tee 11
              i32.const 0
              i32.le_s
              br_if 3 (;@2;)
              loop  ;; label = @6
                local.get 8
                local.get 3
                i32.const 2
                i32.shl
                local.tee 12
                i32.add
                i32.load
                local.get 7
                local.get 12
                i32.add
                i32.load
                i32.eq
                if  ;; label = @7
                  local.get 11
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  i32.ne
                  br_if 1 (;@6;)
                  br 5 (;@2;)
                end
              end
              local.get 5
              i32.load offset=4
              local.set 3
            end
            local.get 4
            local.get 3
            i32.const 0
            local.get 4
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 4
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 3
            i32.lt_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 3
        local.get 2
        local.get 3
        i32.load
        i32.load offset=20
        call_indirect (type 2)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        return
      end
      local.get 6
      local.get 9
      i32.store
      local.get 6
      local.get 1
      i32.store offset=4
    end
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const -1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=16
      local.tee 1
      select
      local.set 2
      i32.const 1024
      i32.const 2147483647
      local.get 1
      select
      local.set 4
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=20
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.get 4
          i32.lt_s
          br_if 2 (;@1;)
        end
        local.get 3
        i32.load offset=8
        local.get 3
        local.get 3
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_1492
        end
        local.tee 3
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5124
  ;; Public source: skia_private::THashTable<SkResourceCache::Rec*, SkResourceCache::Key, (anonymous namespace)::HashTraits>::resize(int) | src/core/SkResourceCache.cpp | match: exact
  (func $fn_5124 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 9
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
    local.get 9
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 10
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=4
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          local.set 5
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 5
          i32.load offset=4
          local.tee 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 6
          local.get 2
          i32.const 1
          i32.sub
          i32.and
          local.set 3
          i32.const 0
          local.set 11
          loop  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            i32.load
            local.tee 8
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.load offset=4
              local.set 2
              local.get 1
              local.get 6
              i32.store
              local.get 1
              local.get 2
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
              local.get 8
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 1)
                local.set 8
                i32.const 0
                local.set 2
                local.get 5
                i32.load
                local.tee 12
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 5
                  local.get 2
                  i32.const 2
                  i32.shl
                  local.tee 13
                  i32.add
                  i32.load
                  local.get 8
                  local.get 13
                  i32.add
                  i32.load
                  i32.eq
                  if  ;; label = @8
                    local.get 12
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.ne
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                end
                local.get 0
                i32.load offset=4
                local.set 2
              end
              local.get 3
              local.get 2
              i32.const 0
              local.get 3
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.set 3
              local.get 11
              i32.const 1
              i32.add
              local.tee 11
              local.get 2
              i32.lt_s
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 4
          i32.load offset=4
          local.set 2
          local.get 1
          local.get 6
          i32.store
          local.get 1
          local.get 2
          i32.store offset=4
        end
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 9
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
          local.set 9
          local.get 2
          i32.const 8
          i32.sub
          local.set 10
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 11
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
            local.tee 8
            local.get 6
            local.get 0
            i32.sub
            local.tee 12
            local.get 9
            local.get 0
            i32.sub
            local.tee 13
            local.get 10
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
              local.get 8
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
          local.get 11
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
  ;; Function 5125
  ;; Public source: skia_private::TArray<SkResourceCache::PurgeSharedIDMessage, true>::swap(skia_private::TArray<SkResourceCache::PurgeSharedIDMessage, true>&) | src/core/SkResourceCache.cpp | match: exact
  (func $fn_5125 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.const 1
      i32.and
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=8
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.set 3
        local.get 0
        local.get 1
        i32.load
        i32.store
        local.get 1
        local.get 3
        i32.store
        local.get 0
        i32.load offset=4
        local.set 3
        local.get 0
        local.get 1
        i32.load offset=4
        i32.store offset=4
        local.get 1
        local.get 3
        i32.store offset=4
        local.get 0
        local.get 1
        i32.load offset=8
        i32.const -2
        i32.and
        local.get 0
        i32.load offset=8
        local.tee 0
        i32.const 1
        i32.and
        i32.or
        i32.store offset=8
        local.get 1
        local.get 1
        i32.load offset=8
        i32.const 1
        i32.and
        local.get 0
        i32.const -2
        i32.and
        i32.or
        i32.store offset=8
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.set 3
          local.get 2
          local.get 1
          i32.load
          i32.store offset=12
          local.get 2
          local.get 3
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
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 2
        i64.const 536870911
        i64.store offset=40
        local.get 2
        i32.const 8
        i32.store offset=32
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        i32.const 32
        i32.add
        local.get 3
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 2
        local.get 2
        i32.load offset=24
        local.tee 5
        i32.store offset=12
        local.get 2
        local.get 2
        i32.load offset=28
        i32.const 2
        i32.shr_u
        i32.const 1
        i32.or
        i32.store offset=20
        local.get 1
        i32.load offset=4
        local.tee 3
        i32.const 3
        i32.shl
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        if  ;; label = @3
          local.get 5
          local.get 1
          i32.load
          local.get 4
          memory.copy
        end
        local.get 1
        i32.load offset=4
        local.set 3
      end
      local.get 2
      local.get 3
      i32.store offset=16
      local.get 1
      i32.const 0
      i32.store offset=4
      local.get 1
      local.get 0
      call $fn_3501
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      call $fn_3501
      local.get 2
      i32.load8_u offset=20
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5126
  ;; Public source: SkResourceCache::find(SkResourceCache::Key const&, bool (*)(SkResourceCache::Rec const&, void*), void*) | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3662
  (func $fn_5126 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    call $fn_3290
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 8
        i32.load offset=4
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.get 1
        i32.load offset=4
        local.tee 5
        local.get 5
        i32.const 1
        i32.le_u
        select
        local.tee 10
        local.get 4
        i32.const 1
        i32.sub
        i32.and
        local.set 5
        loop  ;; label = @3
          local.get 8
          i32.load offset=8
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          local.tee 6
          i32.load
          local.tee 7
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 7
            local.get 10
            i32.eq
            if  ;; label = @5
              local.get 6
              i32.load offset=4
              local.tee 4
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 1)
              local.set 7
              i32.const 0
              local.set 4
              local.get 1
              i32.load
              local.tee 11
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              loop  ;; label = @6
                local.get 1
                local.get 4
                i32.const 2
                i32.shl
                local.tee 12
                i32.add
                i32.load
                local.get 7
                local.get 12
                i32.add
                i32.load
                i32.eq
                if  ;; label = @7
                  local.get 11
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.ne
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
              end
              local.get 8
              i32.load offset=4
              local.set 4
            end
            i32.const 0
            local.set 6
            local.get 5
            local.get 4
            i32.const 0
            local.get 5
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 5
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 4
            i32.lt_s
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 6
        i32.load offset=4
        local.tee 1
        local.get 3
        local.get 2
        call_indirect (type 3)
        if  ;; label = @3
          i32.const 1
          local.set 6
          local.get 0
          i32.load offset=4
          local.get 1
          i32.eq
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=8
          local.tee 2
          local.get 0
          local.get 2
          select
          local.get 1
          i32.load offset=4
          local.tee 3
          i32.store offset=4
          local.get 3
          local.get 0
          local.get 3
          select
          local.get 2
          i32.store offset=8
          local.get 1
          i64.const 0
          i64.store offset=4 align=4
          local.get 0
          i32.load offset=4
          local.get 1
          i32.store offset=8
          local.get 1
          local.get 0
          i32.load offset=4
          i32.store offset=4
          local.get 0
          local.get 1
          i32.store offset=4
          i32.const 1
          return
        end
        local.get 0
        local.get 1
        call $fn_1492
      end
      i32.const 0
      local.set 6
    end
    local.get 6)
  ;; Function 5127
  ;; Public source: SkMessageBus<SkResourceCache::PurgeSharedIDMessage, unsigned int, true>::Inbox::~Inbox() | src/core/SkResourceCache.cpp | match: likely
  (func $fn_5127 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 1855908
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1855908
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 28
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i64.const 0
      i64.store offset=4 align=4
      local.get 1
      i32.const 4
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=24
      local.get 1
      i32.const 0
      i32.store8 offset=20
      local.get 1
      i32.const 1
      i32.store offset=16
      i32.const 1855904
      local.get 1
      i32.store
      i32.const 1855908
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1855904
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    local.set 2
    local.get 1
    i32.const 1
    i32.atomic.rmw.sub offset=16
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 0
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 3
          call $via_path_contains_1066
          br 2 (;@1;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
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
    local.get 0
    i32.const 12
    i32.add
    call $fn_339
    drop
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load
      call $free_if_nonzero_208
    end)
  ;; Function 5128
  ;; Initial table slot: 3658
  (func $fn_5128 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 942828
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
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
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load
        call $free_if_nonzero_208
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=20
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.load offset=32
      local.set 4
      local.get 2
      i32.const 0
      i32.store offset=32
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.const 8
            i32.sub
            local.tee 3
            i32.load
            if  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 4
                i32.sub
                i32.load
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
              i32.const 0
              i32.store
            end
            local.get 3
            local.tee 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        call $free
      end
      local.get 2
      i32.const 4
      i32.add
      call $fn_339
      drop
      local.get 2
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
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 5129
  ;; Initial table slot: 3623, 3629
  (func $fn_5129 (type 44) (param i32 i32 f32 f32 i32 i32))
  ;; Function 5130
  ;; Initial table slot: 3582, 3583
  (func $fn_5130 (type 31) (param i32 f32 f32))
  ;; Function 5131
  ;; Public source: SkCanvas::drawLine(float, float, float, float, SkPaint const&) | src/core/SkCanvas.cpp | match: exact
  ;; Inferred from instructions and callers
  ;; Direct callers in the API: pencil_canvas_draw_line
  (func $canvas_dispatch_line_5131 (type 69) (param $canvas i32) (param $x0 f32) (param $y0 f32) (param $x1 f32) (param $y1 f32) (param $paint i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get $y1
    f32.store offset=12
    local.get 6
    local.get $x1
    f32.store offset=8
    local.get 6
    local.get $y0
    f32.store offset=4
    local.get 6
    local.get $x0
    f32.store
    local.get $canvas
    i32.const 1
    i32.const 2
    local.get 6
    local.get $paint
    local.get $canvas
    i32.load
    i32.load offset=136
    call_indirect (type 9)
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5132
  ;; Public source: SkCanvas::experimental_DrawEdgeAAQuad(SkRect const&, SkPoint const*, SkCanvas::QuadAAFlags, SkRGBA4f<(SkAlphaType)3> const&, SkBlendMode) | src/core/SkCanvas.cpp | match: exact
  (func $fn_5132 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    f32.load
    local.set 7
    local.get 1
    f32.load offset=8
    local.set 8
    local.get 6
    local.get 1
    f32.load offset=12
    local.tee 9
    local.get 1
    f32.load offset=4
    local.tee 10
    local.get 9
    local.get 10
    f32.gt
    select
    f32.store offset=12
    local.get 6
    local.get 8
    local.get 7
    local.get 7
    local.get 8
    f32.lt
    select
    f32.store offset=8
    local.get 6
    local.get 9
    local.get 10
    local.get 9
    local.get 10
    f32.lt
    select
    f32.store offset=4
    local.get 6
    local.get 8
    local.get 7
    local.get 7
    local.get 8
    f32.gt
    select
    f32.store
    local.get 0
    local.get 6
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.load
    i32.load offset=184
    call_indirect (type 11)
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5133
  ;; Public source: SkCachedData::SkCachedData(unsigned long, SkDiscardableMemory*) | src/core/SkCachedData.cpp | match: exact
  (func $fn_5133 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 0
    i32.store8 offset=20
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store8 offset=8
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    i32.const 909544
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 3
    end
    local.get 0
    i32.const 256
    i32.store16 offset=36
    local.get 0
    i32.const 1
    i32.store offset=32
    local.get 0
    local.get 1
    i32.store offset=28
    local.get 0
    local.get 3
    i32.store offset=24
    local.get 0)
  ;; Function 5134
  ;; Public source: SkCanvas::drawImageNine(SkImage const*, SkIRect const&, SkRect const&, SkFilterMode, SkPaint const*) | src/core/SkCanvas.cpp | match: exact
  ;; Direct call path from pencil_canvas_draw_image_nine
  ;; Direct callers in the API: pencil_canvas_draw_image_nine
  (func $via_canvas_draw_image_nine_5134 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    if  ;; label = @1
      local.get 6
      local.get 2
      i32.load
      i32.store offset=40
      local.get 6
      local.get 2
      i32.load offset=8
      i32.store offset=44
      local.get 6
      local.get 2
      i32.load offset=4
      i32.store offset=32
      local.get 6
      local.get 2
      i32.load offset=12
      i32.store offset=36
      local.get 6
      i32.const 2
      i32.store offset=20
      local.get 6
      i64.const 0
      i64.store offset=24 align=4
      local.get 6
      i64.const 8589934592
      i64.store offset=12 align=4
      local.get 6
      local.get 6
      i32.const 32
      i32.add
      i32.store offset=8
      local.get 6
      local.get 6
      i32.const 40
      i32.add
      i32.store offset=4
      local.get 0
      local.get 1
      local.get 6
      i32.const 4
      i32.add
      local.get 3
      local.get 4
      local.get 5
      call $fn_2473
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5135
  ;; Public source: SkCanvas::drawRegion(SkRegion const&, SkPaint const&) | src/core/SkCanvas.cpp | match: exact
  (func $fn_5135 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          i32.const 1
          i32.add
          br_table 2 (;@1;) 0 (;@3;) 1 (;@2;)
        end
        local.get 1
        i32.load
        local.set 4
        local.get 1
        i32.load offset=8
        local.set 5
        local.get 3
        local.get 1
        i32.load offset=12
        f32.convert_i32_s
        local.tee 6
        local.get 1
        i32.load offset=4
        f32.convert_i32_s
        local.tee 7
        local.get 6
        local.get 7
        f32.gt
        select
        f32.store offset=12
        local.get 3
        local.get 5
        f32.convert_i32_s
        local.tee 8
        local.get 4
        f32.convert_i32_s
        local.tee 9
        local.get 8
        local.get 9
        f32.gt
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
        local.get 8
        local.get 9
        local.get 8
        local.get 9
        f32.lt
        select
        f32.store
        local.get 0
        local.get 3
        local.get 2
        local.get 0
        i32.load
        i32.load offset=96
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=120
      call_indirect (type 4)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5136
  ;; Public source: SkCachedData::SkCachedData(void*, unsigned long) | src/core/SkCachedData.cpp | match: exact
  (func $fn_5136 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 256
    i32.store16 offset=36
    local.get 0
    i32.const 1
    i32.store offset=32
    local.get 0
    local.get 2
    i32.store offset=28
    local.get 0
    local.get 1
    i32.store offset=24
    local.get 0
    i32.const 1
    i32.store8 offset=20
    local.get 0
    local.get 1
    i32.store offset=16
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store8 offset=8
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    i32.const 909544
    i32.store
    local.get 0)
  ;; Function 5137
  (func $fn_5137 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=2596
    i32.load offset=76
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 0)
      local.get 0
      i32.load offset=2596
      local.tee 3
      local.get 3
      i32.load offset=76
      i32.const 1
      i32.sub
      i32.store offset=76
      local.get 0
      i32.const 2564
      i32.add
      call $fn_670
      local.set 3
      local.get 0
      i32.load offset=2596
      local.set 4
      local.get 3
      i32.const 0
      i32.store
      local.get 4
      i32.load offset=4
      local.set 5
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 3
      local.get 5
      i32.store offset=4
      local.get 3
      local.get 4
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 3
      local.get 4
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 3
      local.get 4
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 3
      local.get 4
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 3
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 3
      i32.store offset=2596
      local.get 5
      local.get 5
      i32.load
      i32.load offset=20
      call_indirect (type 0)
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=204
    call_indirect (type 4))
  ;; Function 5138
  (func $fn_5138 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 3
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=2596
        i32.load offset=76
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=52
          call_indirect (type 0)
          local.get 0
          i32.load offset=2596
          local.tee 1
          local.get 1
          i32.load offset=76
          i32.const 1
          i32.sub
          i32.store offset=76
          local.get 0
          i32.const 2564
          i32.add
          call $fn_670
          local.set 1
          local.get 0
          i32.load offset=2596
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 2
          i32.load offset=4
          local.set 3
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 3
          i32.store offset=4
          local.get 1
          local.get 2
          v128.load offset=12 align=4
          v128.store offset=12 align=4
          local.get 1
          local.get 2
          v128.load offset=28 align=4
          v128.store offset=28 align=4
          local.get 1
          local.get 2
          v128.load offset=44 align=4
          v128.store offset=44 align=4
          local.get 1
          local.get 2
          v128.load offset=60 align=4
          v128.store offset=60 align=4
          local.get 1
          i32.const 0
          i32.store offset=76
          local.get 0
          local.get 1
          i32.store offset=2596
          local.get 3
          local.get 3
          i32.load
          i32.load offset=20
          call_indirect (type 0)
        end
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 0
        local.get 4
        i32.const 16
        i32.add
        i32.const 1
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=188
        call_indirect (type 6)
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2596
      i32.load offset=76
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=52
        call_indirect (type 0)
        local.get 0
        i32.load offset=2596
        local.tee 3
        local.get 3
        i32.load offset=76
        i32.const 1
        i32.sub
        i32.store offset=76
        local.get 0
        i32.const 2564
        i32.add
        call $fn_670
        local.set 3
        local.get 0
        i32.load offset=2596
        local.set 5
        local.get 3
        i32.const 0
        i32.store
        local.get 5
        i32.load offset=4
        local.set 6
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 6
        i32.store offset=4
        local.get 3
        local.get 5
        v128.load offset=12 align=4
        v128.store offset=12 align=4
        local.get 3
        local.get 5
        v128.load offset=28 align=4
        v128.store offset=28 align=4
        local.get 3
        local.get 5
        v128.load offset=44 align=4
        v128.store offset=44 align=4
        local.get 3
        local.get 5
        v128.load offset=60 align=4
        v128.store offset=60 align=4
        local.get 3
        i32.const 0
        i32.store offset=76
        local.get 0
        local.get 3
        i32.store offset=2596
        local.get 6
        local.get 6
        i32.load
        i32.load offset=20
        call_indirect (type 0)
      end
      local.get 1
      i32.load
      local.set 3
      local.get 1
      i32.const 0
      i32.store
      local.get 4
      local.get 3
      i32.store offset=12
      local.get 0
      local.get 4
      i32.const 12
      i32.add
      local.get 2
      local.get 0
      i32.load
      i32.load offset=200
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
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5139
  ;; Public source: SkCanvas::skew(float, float) | src/core/SkCanvas.cpp | match: exact
  ;; Direct call path from pencil_canvas_skew
  ;; Direct callers in the API: pencil_canvas_skew
  (func $via_canvas_skew_5139 (type 31) (param i32 f32 f32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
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
    i64.const 825699074048
    i64.store offset=32 align=4
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 3
    local.get 2
    f32.store offset=12
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 3
    local.get 1
    f32.store offset=4
    local.get 3
    i32.const 1065353216
    i32.store
    local.get 0
    local.get 3
    call $canvas_concat_matrix_469
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5140
  (func $fn_5140 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 3
    i32.store
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    i32.const 4
    i32.add
    i32.const 208
    memory.copy
    local.get 1
    i32.load offset=212
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 3
    i32.store offset=212
    local.get 0
    i32.const 216
    i32.add
    local.get 1
    i32.const 216
    i32.add
    i32.const 72
    memory.copy
    local.get 1
    i32.load offset=288
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 4
    i32.store offset=288
    local.get 0
    local.get 1
    v128.load offset=292 align=4
    v128.store offset=292 align=4
    local.get 1
    i32.load offset=308
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 4
    i32.store offset=308
    local.get 0
    local.get 1
    i32.load offset=312
    i32.store offset=312
    block  ;; label = @1
      local.get 0
      i32.const 212
      i32.add
      local.tee 4
      local.get 2
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 4
        local.get 1
        i32.store
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        local.get 2
        i32.load offset=4
        i32.store offset=216
        local.get 0
        local.get 2
        v128.load offset=16 align=4
        v128.store offset=228 align=4
        local.get 0
        local.get 2
        i64.load offset=8 align=4
        i64.store offset=220 align=4
        local.get 0
        local.get 2
        i32.load offset=72
        i32.store offset=284
        local.get 0
        local.get 2
        v128.load offset=56 align=4
        v128.store offset=268 align=4
        local.get 0
        local.get 2
        v128.load offset=40 align=4
        v128.store offset=252 align=4
        local.get 0
        local.get 2
        i64.load offset=32 align=4
        i64.store offset=244 align=4
        local.get 2
        i32.load offset=76
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 0
        i32.load offset=288
        local.set 1
        local.get 0
        local.get 3
        i32.store offset=288
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load offset=4
      i32.store offset=216
      local.get 0
      local.get 2
      i64.load offset=8 align=4
      i64.store offset=220 align=4
      local.get 0
      local.get 2
      v128.load offset=16 align=4
      v128.store offset=228 align=4
      local.get 0
      local.get 2
      v128.load offset=40 align=4
      v128.store offset=252 align=4
      local.get 0
      local.get 2
      v128.load offset=56 align=4
      v128.store offset=268 align=4
      local.get 0
      local.get 2
      i32.load offset=72
      i32.store offset=284
      local.get 0
      local.get 2
      i64.load offset=32 align=4
      i64.store offset=244 align=4
    end
    local.get 0
    local.get 2
    v128.load offset=80 align=4
    v128.store offset=292 align=4)
  ;; Function 5141
  (func $fn_5141 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 5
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
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 5
    i32.store offset=76
    local.get 0
    local.get 2
    v128.load offset=80 align=4
    v128.store offset=80 align=4
    block  ;; label = @1
      local.get 3
      f32.load offset=36
      f32.const 0x1p+0 (;=1;)
      f32.lt
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 3
      v128.load offset=24 align=4
      v128.store offset=8 align=8
      local.get 4
      i32.const 0
      i32.store offset=4
      local.get 4
      i32.const 28
      i32.add
      local.tee 2
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 4
      i32.add
      i32.const 6
      call $fn_1738
      local.get 4
      i32.const 32
      i32.add
      local.get 0
      local.get 1
      local.get 2
      call $fn_3326
      local.get 4
      i32.load offset=32
      local.set 5
      local.get 4
      i32.const 0
      i32.store offset=32
      local.get 0
      i32.load
      local.set 2
      local.get 0
      local.get 5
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
      local.get 0
      local.get 4
      i32.load offset=36
      i32.store offset=4
      local.get 0
      local.get 4
      v128.load offset=48 align=4
      v128.store offset=16 align=4
      local.get 0
      local.get 4
      i64.load offset=40 align=4
      i64.store offset=8 align=4
      local.get 0
      local.get 4
      v128.load offset=88 align=4
      v128.store offset=56 align=4
      local.get 0
      local.get 4
      v128.load offset=72 align=4
      v128.store offset=40 align=4
      local.get 0
      local.get 4
      i64.load offset=64 align=4
      i64.store offset=32 align=4
      local.get 0
      local.get 4
      i32.load offset=104
      i32.store offset=72
      local.get 4
      i32.load offset=108
      local.set 5
      local.get 4
      i32.const 0
      i32.store offset=108
      local.get 0
      i32.load offset=76
      local.set 2
      local.get 0
      local.get 5
      i32.store offset=76
      block  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 4
          v128.load offset=112 align=4
          v128.store offset=80 align=4
          br 1 (;@2;)
        end
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=108
        local.set 2
        local.get 0
        local.get 4
        v128.load offset=112 align=4
        v128.store offset=80 align=4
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
      block  ;; label = @2
        local.get 4
        i32.load offset=32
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
        local.get 4
        i32.load offset=28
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
      local.get 4
      i32.load offset=4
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
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 4
      local.get 2
      i32.store
      local.get 4
      i32.const 32
      i32.add
      local.get 0
      local.get 1
      local.get 4
      call $fn_3326
      local.get 4
      i32.load offset=32
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=32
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
      local.get 4
      i32.load offset=36
      i32.store offset=4
      local.get 0
      local.get 4
      v128.load offset=48 align=4
      v128.store offset=16 align=4
      local.get 0
      local.get 4
      i64.load offset=40 align=4
      i64.store offset=8 align=4
      local.get 0
      local.get 4
      v128.load offset=88 align=4
      v128.store offset=56 align=4
      local.get 0
      local.get 4
      v128.load offset=72 align=4
      v128.store offset=40 align=4
      local.get 0
      local.get 4
      i64.load offset=64 align=4
      i64.store offset=32 align=4
      local.get 0
      local.get 4
      i32.load offset=104
      i32.store offset=72
      local.get 4
      i32.load offset=108
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=108
      local.get 0
      i32.load offset=76
      local.set 1
      local.get 0
      local.get 2
      i32.store offset=76
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 4
          v128.load offset=112 align=4
          v128.store offset=80 align=4
          br 1 (;@2;)
        end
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
        i32.load offset=108
        local.set 1
        local.get 0
        local.get 4
        v128.load offset=112 align=4
        v128.store offset=80 align=4
        local.get 1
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
        local.get 4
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
      local.get 4
      i32.load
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
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 5142
  ;; Public source: skif::FilterResult::FilterResult(sk_sp<SkSpecialImage>, skif::LayerSpace<SkIPoint> const&) | src/core/SkCanvas.cpp | match: likely
  (func $fn_5142 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load
    local.set 5
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 5
    i32.store
    local.get 0
    i32.const 362388
    i64.load align=4
    i64.store offset=8 align=4
    local.get 0
    i32.const 3
    i32.store offset=32
    local.get 0
    i32.const 362396
    v128.load align=4
    v128.store offset=16 align=4
    local.get 2
    i32.load
    local.set 1
    local.get 2
    i32.load offset=4
    local.set 2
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
    local.get 1
    f32.convert_i32_s
    local.get 2
    f32.convert_i32_s
    call $fn_292
    local.get 0
    local.get 3
    i64.load offset=32
    i64.store offset=68 align=4
    local.get 0
    local.get 3
    v128.load offset=16
    v128.store offset=52 align=4
    local.get 0
    local.get 3
    v128.load
    v128.store offset=36 align=4
    local.get 0
    i32.const 0
    i32.store offset=76
    i32.const 0
    local.set 2
    local.get 0
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load offset=20
      local.get 1
      i32.load offset=12
      i32.sub
      local.set 4
      local.get 1
      i32.load offset=16
      local.get 1
      i32.load offset=8
      i32.sub
      local.set 2
    end
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 80
    i32.add
    local.get 0
    i32.const 36
    i32.add
    local.get 3
    call $fn_583
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5143
  ;; Public source: SkCanvas::getDeviceClipBounds() const | src/core/SkCanvas.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_get_device_clip_bounds
  (func $fn_5143 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=2596
    i32.load offset=4
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=52
    call_indirect (type 1)
    if (result f32)  ;; label = @1
      f32.const 0x0p+0 (;=0;)
    else
      local.get 6
      i32.const 16
      i32.add
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 6
      local.get 6
      v128.load offset=16
      f32x4.convert_i32x4_s
      v128.store offset=32
      local.get 6
      local.get 1
      i32.const 108
      i32.add
      local.get 6
      i32.const 32
      i32.add
      call $fn_699
      local.get 6
      f32.load offset=8
      local.set 3
      local.get 6
      f32.load offset=4
      local.set 4
      local.get 6
      f32.load
      local.set 5
      local.get 6
      f32.load offset=12
    end
    f32.ceil
    local.tee 2
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 2
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 2
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 2
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=12
    local.get 0
    local.get 3
    f32.ceil
    local.tee 2
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 2
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 2
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 2
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=8
    local.get 0
    local.get 4
    f32.floor
    local.tee 2
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 2
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 2
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 2
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=4
    local.get 0
    local.get 5
    f32.floor
    local.tee 2
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 2
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 2
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 2
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5144
  (func $fn_5144 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        call $fn_2021
        local.get 5
        v128.load64_zero
        local.get 1
        v128.load64_zero align=4
        f32x4.pmax
        local.get 5
        v128.load64_zero offset=8
        local.get 1
        v128.load64_zero offset=8 align=4
        f32x4.pmin
        f32x4.lt
        local.tee 8
        i64x2.extract_lane 0
        local.get 8
        i64x2.extend_low_i32x4_s
        i64x2.extract_lane 1
        i64.and
        i32.wrap_i64
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=2620
        i32.const 1
        i32.add
        i32.store offset=2620
        local.get 0
        i32.load offset=2596
        local.tee 1
        local.get 1
        i32.load offset=76
        i32.const 1
        i32.add
        i32.store offset=76
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=60
      call_indirect (type 3)
      local.get 0
      local.get 0
      i32.load offset=2620
      i32.const 1
      i32.add
      i32.store offset=2620
      local.get 0
      i32.const 2564
      i32.add
      call $fn_670
      local.set 2
      local.get 0
      i32.load offset=2596
      local.set 3
      local.get 2
      i32.const 0
      i32.store
      local.get 3
      i32.load offset=4
      local.set 4
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 4
      i32.store offset=4
      local.get 2
      local.get 3
      v128.load offset=12 align=4
      v128.store offset=12 align=4
      local.get 2
      local.get 3
      v128.load offset=28 align=4
      v128.store offset=28 align=4
      local.get 2
      local.get 3
      v128.load offset=44 align=4
      v128.store offset=44 align=4
      local.get 2
      local.get 3
      v128.load offset=60 align=4
      v128.store offset=60 align=4
      local.get 2
      i32.const 0
      i32.store offset=76
      local.get 0
      local.get 2
      i32.store offset=2596
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 0)
      i32.eqz
      br_if 0 (;@1;)
      global.get 0
      i32.const 112
      i32.sub
      local.tee 2
      global.set 0
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.set 3
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=96 align=8
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store
          local.get 3
          i32.const 236
          i32.add
          local.get 2
          local.get 1
          call $fn_259
          drop
          local.get 2
          v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
          local.get 2
          v128.load64_zero
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 8
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.splat
          local.get 8
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 1
          local.get 2
          i32.const 8
          i32.or
          v128.load64_zero
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 8
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.replace_lane 2
          local.get 8
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 3
          f32x4.pmin
          local.tee 8
          f32x4.extract_lane 3
          i32.trunc_sat_f32_s
          i32.const -2147483520
          local.get 8
          v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
          f32x4.gt
          local.tee 9
          i32x4.extract_lane 3
          i32.const 1
          i32.and
          select
          i32.store offset=92
          local.get 2
          local.get 8
          f32x4.extract_lane 2
          i32.trunc_sat_f32_s
          i32.const -2147483520
          local.get 9
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          select
          i32.store offset=88
          local.get 2
          local.get 8
          f32x4.extract_lane 1
          i32.trunc_sat_f32_s
          i32.const -2147483520
          local.get 9
          i32x4.extract_lane 1
          i32.const 1
          i32.and
          select
          i32.store offset=84
          local.get 2
          local.get 8
          f32x4.extract_lane 0
          i32.trunc_sat_f32_s
          i32.const -2147483520
          local.get 9
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          select
          i32.store offset=80
          local.get 2
          i32.const -64
          i32.sub
          local.tee 1
          local.get 3
          local.get 3
          i32.load
          i32.load offset=16
          call_indirect (type 2)
          local.get 2
          i32.const 96
          i32.add
          local.get 2
          i32.const 80
          i32.add
          local.get 1
          call $fn_248
          br_if 1 (;@2;)
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=96 align=8
          br 1 (;@2;)
        end
        local.get 2
        i32.const 96
        i32.add
        local.get 3
        local.get 3
        i32.load
        i32.load offset=16
        call_indirect (type 2)
      end
      block  ;; label = @2
        local.get 2
        i64.load32_s offset=104
        local.get 2
        i64.load32_s offset=96
        i64.sub
        local.tee 10
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 2
        i64.load32_s offset=108
        local.get 2
        i64.load32_s offset=100
        i64.sub
        local.tee 11
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 10
        local.get 11
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 80
        i32.add
        local.get 3
        local.get 2
        i32.const 96
        i32.add
        i32.const 1
        local.get 3
        i32.load
        i32.load offset=212
        call_indirect (type 6)
        local.get 2
        i32.load offset=80
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=2596
            i32.load offset=76
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.store offset=80
              local.get 2
              i64.load offset=96
              local.set 10
              br 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load
            i32.load offset=52
            call_indirect (type 0)
            local.get 0
            i32.load offset=2596
            local.tee 1
            local.get 1
            i32.load offset=76
            i32.const 1
            i32.sub
            i32.store offset=76
            local.get 0
            i32.const 2564
            i32.add
            call $fn_670
            local.set 1
            local.get 0
            i32.load offset=2596
            local.set 3
            local.get 1
            i32.const 0
            i32.store
            local.get 3
            i32.load offset=4
            local.set 4
            local.get 1
            i32.const 0
            i32.store offset=8
            local.get 1
            local.get 4
            i32.store offset=4
            local.get 1
            local.get 3
            v128.load offset=12 align=4
            v128.store offset=12 align=4
            local.get 1
            local.get 3
            v128.load offset=28 align=4
            v128.store offset=28 align=4
            local.get 1
            local.get 3
            v128.load offset=44 align=4
            v128.store offset=44 align=4
            local.get 1
            local.get 3
            v128.load offset=60 align=4
            v128.store offset=60 align=4
            local.get 1
            i32.const 0
            i32.store offset=76
            local.get 0
            local.get 1
            i32.store offset=2596
            local.get 4
            local.get 4
            i32.load
            i32.load offset=20
            call_indirect (type 0)
            local.get 2
            i32.load offset=80
            local.set 1
            local.get 2
            i32.const 0
            i32.store offset=80
            local.get 2
            i64.load offset=96
            local.set 10
            local.get 1
            br_if 0 (;@4;)
            i32.const 0
            local.set 1
            i32.const 1
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          i32.const 0
        end
        local.set 6
        i32.const 12
        call $allocate_or_abort_207
        local.tee 4
        local.get 10
        i64.store offset=4 align=4
        local.get 4
        local.get 1
        i32.store
        local.get 0
        i32.load offset=2596
        local.tee 7
        i32.load offset=8
        local.set 3
        local.get 7
        local.get 4
        i32.store offset=8
        local.get 3
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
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
          local.get 3
          call $free
        end
        block  ;; label = @3
          local.get 6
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
        local.get 2
        i32.const 0
        call $fn_519
        local.get 0
        local.get 2
        local.get 0
        i32.load
        i32.load offset=92
        call_indirect (type 2)
        local.get 2
        call $fn_249
        drop
        local.get 2
        i32.load offset=80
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
      i32.const 112
      i32.add
      global.set 0
    end
    local.get 0
    i32.load offset=2620
    drop
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5145
  ;; Public source: SkCanvas::~SkCanvas() | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 3574, 3614
  (func $fn_5145 (type 0) (param i32)
    local.get 0
    call $fn_542
    call $free)
  ;; Function 5146
  ;; Direct call path from pencil_pdf_make_document
  ;; Direct callers in the API: pencil_pdf_make_document
  (func $via_pdf_make_document_5146 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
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
    local.tee 2
    i64.const 1056964608
    i64.store offset=8 align=4
    local.get 2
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
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 1
    i32.const 12
    i32.add
    call $fn_2023
    block  ;; label = @1
      local.get 1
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
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5147
  ;; Public source: std::__2::unique_ptr<SkCanvas::Layer, std::__2::default_delete<SkCanvas::Layer>>::reset[abi:nn190106](SkCanvas::Layer*) | src/core/SkCanvas.cpp | match: likely
  (func $fn_5147 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.set 2
    local.get 0
    local.get 1
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 24
      i32.add
      call $fn_249
      drop
      local.get 2
      i32.load offset=16
      local.tee 1
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        local.tee 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load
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
          i32.const 4
          i32.add
          local.tee 0
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=20
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 2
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
      local.get 2
      call $free
    end)
  ;; Function 5148
  (func $fn_5148 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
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
    local.get 1
    call $fn_293
    local.tee 9
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      local.get 0
      local.get 9
      f32.store offset=40
    end
    local.get 1
    call $fn_293
    local.tee 9
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      local.get 0
      local.get 9
      f32.store offset=44
    end
    local.get 1
    local.get 3
    i32.const -64
    i32.sub
    local.tee 2
    call $fn_518
    local.get 0
    local.get 2
    call $fn_508
    call $fn_686
    local.get 1
    call $fn_269
    local.set 2
    local.get 0
    local.get 0
    i32.load offset=48
    i32.const -4
    i32.and
    local.get 2
    i32.const 3
    i32.and
    i32.or
    i32.store offset=48
    i32.const 1
    local.set 7
    local.get 2
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 4
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 4
      i32.const 0
      local.get 4
      i32.const 29
      i32.lt_u
      local.tee 7
      select
      call $fn_519
    end
    i32.const 0
    local.get 2
    i32.const 16
    i32.shr_u
    i32.const 3
    i32.and
    local.tee 4
    local.get 4
    i32.const 3
    i32.eq
    local.tee 4
    select
    local.tee 5
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=48
      i32.const -13
      i32.and
      local.get 5
      i32.const 2
      i32.shl
      i32.or
      i32.store offset=48
    end
    i32.const 0
    local.get 2
    i32.const 18
    i32.shr_u
    i32.const 3
    i32.and
    local.tee 5
    local.get 5
    i32.const 3
    i32.eq
    local.tee 5
    select
    local.tee 6
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=48
      i32.const -49
      i32.and
      local.get 6
      i32.const 4
      i32.shl
      i32.const 240
      i32.and
      i32.or
      i32.store offset=48
    end
    i32.const 0
    local.get 2
    i32.const 20
    i32.shr_u
    i32.const 3
    i32.and
    local.tee 6
    local.get 6
    i32.const 3
    i32.eq
    local.tee 6
    select
    local.tee 8
    i32.const 2
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=48
      i32.const -193
      i32.and
      local.get 8
      i32.const 6
      i32.shl
      i32.const 192
      i32.and
      i32.or
      i32.store offset=48
    end
    local.get 6
    local.get 4
    local.get 5
    i32.or
    i32.or
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 33554432
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store offset=60
          local.get 0
          local.get 3
          i32.const 60
          i32.add
          call $fn_626
          block  ;; label = @4
            local.get 3
            i32.load offset=60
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
          local.get 3
          i32.const 0
          i32.store offset=56
          local.get 0
          local.get 3
          i32.const 56
          i32.add
          call $fn_436
          block  ;; label = @4
            local.get 3
            i32.load offset=56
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
          local.get 3
          i32.const 0
          i32.store offset=52
          local.get 0
          local.get 3
          i32.const 52
          i32.add
          call $fn_602
          block  ;; label = @4
            local.get 3
            i32.load offset=52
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
          local.get 3
          i32.const 0
          i32.store offset=48
          local.get 0
          local.get 3
          i32.const 48
          i32.add
          call $fn_753
          block  ;; label = @4
            local.get 3
            i32.load offset=48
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
          local.get 3
          i32.const 0
          i32.store offset=44
          local.get 0
          local.get 3
          i32.const 44
          i32.add
          call $fn_1029
          local.get 3
          i32.load offset=44
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.const 85
        i32.le_u
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.const 6
          call $fn_459
          i32.store offset=40
          local.get 0
          local.get 3
          i32.const 40
          i32.add
          call $fn_626
          block  ;; label = @4
            local.get 3
            i32.load offset=40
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
          local.get 3
          local.get 1
          i32.const 7
          call $fn_459
          i32.store offset=36
          local.get 0
          local.get 3
          i32.const 36
          i32.add
          call $fn_436
          block  ;; label = @4
            local.get 3
            i32.load offset=36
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
          local.get 3
          local.get 1
          i32.const 5
          call $fn_459
          i32.store offset=32
          local.get 0
          local.get 3
          i32.const 32
          i32.add
          call $fn_602
          block  ;; label = @4
            local.get 3
            i32.load offset=32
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
          local.get 3
          local.get 1
          i32.const 0
          call $fn_459
          i32.store offset=28
          local.get 0
          local.get 3
          i32.const 28
          i32.add
          call $fn_753
          block  ;; label = @4
            local.get 3
            i32.load offset=28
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
          call $fn_269
          drop
          local.get 3
          local.get 1
          i32.const 4
          call $fn_459
          i32.store offset=24
          local.get 0
          local.get 3
          i32.const 24
          i32.add
          call $fn_1029
          local.get 3
          i32.load offset=24
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 3
        local.get 1
        i32.const 6
        call $fn_459
        i32.store offset=20
        local.get 0
        local.get 3
        i32.const 20
        i32.add
        call $fn_626
        block  ;; label = @3
          local.get 3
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
        local.get 3
        local.get 1
        i32.const 7
        call $fn_459
        i32.store offset=16
        local.get 0
        local.get 3
        i32.const 16
        i32.add
        call $fn_436
        block  ;; label = @3
          local.get 3
          i32.load offset=16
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
        local.get 3
        local.get 1
        i32.const 5
        call $fn_459
        i32.store offset=12
        local.get 0
        local.get 3
        i32.const 12
        i32.add
        call $fn_602
        block  ;; label = @3
          local.get 3
          i32.load offset=12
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
        local.get 3
        local.get 1
        i32.const 0
        call $fn_459
        i32.store offset=8
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        call $fn_753
        block  ;; label = @3
          local.get 3
          i32.load offset=8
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
        local.get 3
        local.get 1
        i32.const 4
        call $fn_459
        i32.store offset=4
        local.get 0
        local.get 3
        i32.const 4
        i32.add
        call $fn_1029
        block  ;; label = @3
          local.get 3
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
        local.get 3
        local.get 1
        i32.const 1
        call $fn_459
        i32.store
        local.get 0
        local.get 3
        call $fn_1499
        local.get 3
        i32.load
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 7
    local.get 4
    i32.const 1
    i32.xor
    i32.and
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
    local.get 1
    i32.load8_u offset=97
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_5188
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 5149
  (func $fn_5149 (type 2) (param i32 i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 2
          local.get 3
          i32.store offset=56
          local.get 0
          f32.load offset=36
          local.set 5
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 2
          local.get 4
          i32.store offset=52
          local.get 2
          i32.const 60
          i32.add
          local.tee 1
          local.get 2
          i32.const 56
          i32.add
          local.get 5
          local.get 2
          i32.const 52
          i32.add
          call $fn_5896
          local.get 0
          local.get 1
          call $fn_436
          block  ;; label = @4
            local.get 2
            i32.load offset=60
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
            local.get 2
            i32.load offset=52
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
            local.get 2
            i32.load offset=56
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
          f32.const 0x1p+0 (;=1;)
          f32.store offset=36
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        v128.load offset=24 align=4
        v128.store offset=16 align=8
        local.get 2
        i32.const 36
        i32.add
        local.tee 3
        local.get 4
        local.get 2
        i32.const 16
        i32.add
        call $fn_508
        local.get 1
        call $fn_1026
        local.get 0
        local.get 3
        local.get 1
        call $fn_686
      end
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      call $fn_753
      local.get 2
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
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5150
  ;; Public source: SkPaintPriv::ShouldDither(SkPaint const&, SkColorType) | src/core/SkPaintPriv.cpp | match: exact
  (func $fn_5150 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
      local.get 1
      i32.const -2
      i32.and
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 3)
      i32.const 1
      i32.xor
      local.set 2
    end
    local.get 2)
  ;; Function 5151
  ;; Public source: SkPaintPriv::Overwrites(SkPaint const*, SkPaintPriv::ShaderOverrideOpacity) | src/core/SkPaintPriv.cpp | match: exact
  (func $fn_5151 (type 3) (param i32 i32) (result i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 2
        i32.ne
        local.set 0
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          br_if 0 (;@3;)
          i32.const 3
          br 1 (;@2;)
        end
        local.get 0
        f32.load offset=36
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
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
        i32.trunc_sat_f32_s
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i32.const 255
          i32.and
          i32.const 255
          i32.ne
          br_if 0 (;@3;)
          i32.const 0
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          drop
          i32.const 0
          i32.const 3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 1)
          select
          br 1 (;@2;)
        end
        i32.const 3
        local.get 3
        i32.const 255
        i32.and
        br_if 0 (;@2;)
        drop
        block  ;; label = @3
          local.get 1
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          br_if 0 (;@3;)
          i32.const 1
          br 1 (;@2;)
        end
        i32.const 2
      end
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 0
        if  ;; label = @3
          local.get 2
          local.get 0
          local.get 0
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.store8 offset=4
        local.get 2
        i32.const 3
        i32.store
      end
      i32.const 0
      local.set 0
      local.get 2
      i32.load8_u offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_1497
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      i32.const 4
      i32.sub
      local.tee 3
      i32.const 5
      i32.le_u
      i32.const 51
      local.get 3
      i32.shr_u
      i32.const 1
      i32.and
      i32.and
      br_if 0 (;@1;)
      i32.const 1
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=8
              br_table 4 (;@1;) 3 (;@2;) 2 (;@3;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 1 (;@4;) 0 (;@5;) 3 (;@2;)
            end
            local.get 1
            i32.eqz
            local.set 0
            br 3 (;@1;)
          end
          local.get 1
          i32.const 1
          i32.sub
          i32.const 2
          i32.lt_u
          local.set 0
          br 2 (;@1;)
        end
        local.get 1
        i32.const 1
        i32.eq
        local.set 0
        br 1 (;@1;)
      end
      i32.const 0
      local.set 0
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5152
  ;; Public source: bool std::__2::__insertion_sort_incomplete[abi:nn190106]<std::__2::_ClassicAlgPolicy, (anonymous namespace)::EntryComparator&, (anonymous namespace)::Entry*>((anonymous namespace)::Entry*, (anonymous namespace)::Entry*, (anonymous namespace)::EntryComparator&) | src/core/SkFlattenable.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5152 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 0
                i32.sub
                i32.const 3
                i32.shr_s
                br_table 5 (;@1;) 5 (;@1;) 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;)
              end
              local.get 1
              i32.const 8
              i32.sub
              local.tee 1
              i32.load
              local.get 0
              i32.load
              call $fn_235
              i32.const 0
              i32.ge_s
              br_if 4 (;@1;)
              local.get 0
              i64.load align=4
              local.set 8
              local.get 0
              local.get 1
              i64.load align=4
              i64.store align=4
              local.get 1
              local.get 8
              i64.store align=4
              i32.const 1
              return
            end
            local.get 0
            local.get 0
            i32.const 8
            i32.add
            local.get 1
            i32.const 8
            i32.sub
            call $via_picture_serialize_1027
            i32.const 1
            return
          end
          local.get 0
          local.get 0
          i32.const 8
          i32.add
          local.get 0
          i32.const 16
          i32.add
          call $via_picture_serialize_1027
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          local.get 0
          i32.load offset=16
          call $fn_235
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i64.load offset=16 align=4
          local.set 8
          local.get 0
          local.get 1
          i64.load align=4
          i64.store offset=16 align=4
          local.get 1
          local.get 8
          i64.store align=4
          local.get 0
          i32.load offset=16
          local.get 0
          i32.load offset=8
          call $fn_235
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i64.load offset=16 align=4
          local.set 8
          local.get 0
          local.get 0
          i64.load offset=8 align=4
          i64.store offset=16 align=4
          local.get 0
          local.get 8
          i64.store offset=8 align=4
          local.get 8
          i32.wrap_i64
          local.get 0
          i32.load
          call $fn_235
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          local.get 0
          i64.load align=4
          i64.store offset=8 align=4
          local.get 0
          local.get 8
          i64.store align=4
          i32.const 1
          return
        end
        local.get 0
        local.get 0
        i32.const 8
        i32.add
        local.get 0
        i32.const 16
        i32.add
        local.get 0
        i32.const 24
        i32.add
        local.get 1
        i32.const 8
        i32.sub
        call $via_picture_serialize_5153
        i32.const 1
        return
      end
      local.get 0
      local.get 0
      i32.const 8
      i32.add
      local.get 0
      i32.const 16
      i32.add
      local.tee 4
      call $via_picture_serialize_1027
      local.get 0
      i32.const 24
      i32.add
      local.tee 3
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load
          local.tee 6
          local.get 4
          i32.load
          call $fn_235
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.set 7
          local.get 3
          local.set 2
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 4
              local.tee 2
              i64.load align=4
              i64.store align=4
              local.get 0
              local.get 2
              i32.eq
              if  ;; label = @6
                local.get 0
                local.set 2
                br 1 (;@5;)
              end
              local.get 6
              local.get 2
              i32.const 8
              i32.sub
              local.tee 4
              i32.load
              call $fn_235
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
            end
          end
          local.get 2
          local.get 7
          i32.store offset=4
          local.get 2
          local.get 6
          i32.store
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          i32.const 8
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 8
          i32.add
          local.get 1
          i32.eq
          return
        end
        local.get 3
        local.tee 4
        i32.const 8
        i32.add
        local.tee 2
        local.set 3
        local.get 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 1)
  ;; Function 5153
  ;; Public source: void std::__2::__sort5_maybe_branchless[abi:nn190106]<std::__2::_ClassicAlgPolicy, (anonymous namespace)::EntryComparator&, (anonymous namespace)::Entry*, 0>((anonymous namespace)::Entry*, (anonymous namespace)::Entry*, (anonymous namespace)::Entry*, (anonymous namespace)::Entry*, (anonymous namespace)::Entry*, (anonymous namespace)::EntryComparator&) | src/core/SkFlattenable.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5153 (type 9) (param i32 i32 i32 i32 i32)
    (local i64)
    local.get 0
    local.get 1
    local.get 2
    call $via_picture_serialize_1027
    block  ;; label = @1
      local.get 3
      i32.load
      local.get 2
      i32.load
      call $fn_235
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i64.load align=4
      local.set 5
      local.get 2
      local.get 3
      i64.load align=4
      i64.store align=4
      local.get 3
      local.get 5
      i64.store align=4
      local.get 2
      i32.load
      local.get 1
      i32.load
      call $fn_235
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i64.load align=4
      local.set 5
      local.get 1
      local.get 2
      i64.load align=4
      i64.store align=4
      local.get 2
      local.get 5
      i64.store align=4
      local.get 1
      i32.load
      local.get 0
      i32.load
      call $fn_235
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i64.load align=4
      local.set 5
      local.get 0
      local.get 1
      i64.load align=4
      i64.store align=4
      local.get 1
      local.get 5
      i64.store align=4
    end
    block  ;; label = @1
      local.get 4
      i32.load
      local.get 3
      i32.load
      call $fn_235
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i64.load align=4
      local.set 5
      local.get 3
      local.get 4
      i64.load align=4
      i64.store align=4
      local.get 4
      local.get 5
      i64.store align=4
      local.get 3
      i32.load
      local.get 2
      i32.load
      call $fn_235
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i64.load align=4
      local.set 5
      local.get 2
      local.get 3
      i64.load align=4
      i64.store align=4
      local.get 3
      local.get 5
      i64.store align=4
      local.get 2
      i32.load
      local.get 1
      i32.load
      call $fn_235
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i64.load align=4
      local.set 5
      local.get 1
      local.get 2
      i64.load align=4
      i64.store align=4
      local.get 2
      local.get 5
      i64.store align=4
      local.get 1
      i32.load
      local.get 0
      i32.load
      call $fn_235
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i64.load align=4
      local.set 5
      local.get 0
      local.get 1
      i64.load align=4
      i64.store align=4
      local.get 1
      local.get 5
      i64.store align=4
    end)
  ;; Function 5154
  ;; Public source: SkFactorySet::~SkFactorySet() | src/core/SkFlattenable.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3569, 3572
  (func $fn_5154 (type 0) (param i32)
    local.get 0
    i32.const 942236
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_264
    drop
    local.get 0
    call $free)
  ;; Function 5155
  ;; Public source: void std::__2::__introsort<std::__2::_ClassicAlgPolicy, (anonymous namespace)::EntryComparator&, (anonymous namespace)::Entry*, false>((anonymous namespace)::Entry*, (anonymous namespace)::Entry*, (anonymous namespace)::EntryComparator&, std::__2::iterator_traits<(anonymous namespace)::Entry*>::difference_type, bool) | src/core/SkFlattenable.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5155 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    loop  ;; label = @1
      local.get 1
      i32.const 8
      i32.sub
      local.set 9
      local.get 1
      i32.const 24
      i32.sub
      local.set 11
      local.get 1
      i32.const 16
      i32.sub
      local.set 12
      loop  ;; label = @2
        local.get 3
        i32.const 1
        i32.and
        local.set 10
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        local.get 0
                        local.tee 4
                        i32.sub
                        i32.const 3
                        i32.shr_s
                        local.tee 6
                        br_table 7 (;@3;) 7 (;@3;) 0 (;@10;) 4 (;@6;) 1 (;@9;) 2 (;@8;) 3 (;@7;)
                      end
                      local.get 1
                      i32.const 8
                      i32.sub
                      local.tee 0
                      i32.load
                      local.get 4
                      i32.load
                      call $fn_235
                      i32.const 0
                      i32.ge_s
                      br_if 6 (;@3;)
                      local.get 4
                      i64.load align=4
                      local.set 15
                      local.get 4
                      local.get 0
                      i64.load align=4
                      i64.store align=4
                      local.get 0
                      local.get 15
                      i64.store align=4
                      return
                    end
                    local.get 4
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 4
                    i32.const 16
                    i32.add
                    call $via_picture_serialize_1027
                    local.get 1
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i32.load
                    local.get 4
                    i32.load offset=16
                    call $fn_235
                    i32.const 0
                    i32.ge_s
                    br_if 5 (;@3;)
                    local.get 4
                    i64.load offset=16 align=4
                    local.set 15
                    local.get 4
                    local.get 0
                    i64.load align=4
                    i64.store offset=16 align=4
                    local.get 0
                    local.get 15
                    i64.store align=4
                    local.get 4
                    i32.load offset=16
                    local.get 4
                    i32.load offset=8
                    call $fn_235
                    i32.const 0
                    i32.ge_s
                    br_if 5 (;@3;)
                    local.get 4
                    i64.load offset=16 align=4
                    local.set 15
                    local.get 4
                    local.get 4
                    i64.load offset=8 align=4
                    i64.store offset=16 align=4
                    local.get 4
                    local.get 15
                    i64.store offset=8 align=4
                    local.get 15
                    i32.wrap_i64
                    local.get 4
                    i32.load
                    call $fn_235
                    i32.const 0
                    i32.ge_s
                    br_if 5 (;@3;)
                    local.get 4
                    local.get 4
                    i64.load align=4
                    i64.store offset=8 align=4
                    local.get 4
                    local.get 15
                    i64.store align=4
                    return
                  end
                  local.get 4
                  local.get 4
                  i32.const 8
                  i32.add
                  local.get 4
                  i32.const 16
                  i32.add
                  local.get 4
                  i32.const 24
                  i32.add
                  local.get 1
                  i32.const 8
                  i32.sub
                  call $via_picture_serialize_5153
                  return
                end
                local.get 6
                i32.const 23
                i32.le_s
                if  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.eq
                  local.get 4
                  i32.const 8
                  i32.add
                  local.tee 0
                  local.get 1
                  i32.eq
                  i32.or
                  local.set 2
                  local.get 3
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 2
                    br_if 5 (;@3;)
                    local.get 4
                    local.set 5
                    loop  ;; label = @9
                      local.get 0
                      local.get 5
                      i32.load offset=8
                      local.tee 3
                      local.get 5
                      i32.load
                      call $fn_235
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=12
                        local.set 7
                        local.get 0
                        local.set 6
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 6
                            local.get 5
                            local.tee 0
                            i64.load align=4
                            i64.store align=4
                            local.get 0
                            local.get 4
                            i32.eq
                            if  ;; label = @13
                              local.get 4
                              local.set 0
                              br 1 (;@12;)
                            end
                            local.get 0
                            local.set 6
                            local.get 3
                            local.get 0
                            i32.const 8
                            i32.sub
                            local.tee 5
                            i32.load
                            call $fn_235
                            i32.const 0
                            i32.lt_s
                            br_if 1 (;@11;)
                          end
                        end
                        local.get 0
                        local.get 7
                        i32.store offset=4
                        local.get 0
                        local.get 3
                        i32.store
                      end
                      local.tee 5
                      i32.const 8
                      i32.add
                      local.tee 0
                      local.get 1
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 5 (;@3;)
                  end
                  local.get 2
                  br_if 4 (;@3;)
                  loop  ;; label = @8
                    local.get 4
                    i32.load offset=8
                    local.tee 2
                    local.get 4
                    i32.load
                    call $fn_235
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=12
                      local.set 3
                      local.get 0
                      local.set 5
                      loop  ;; label = @10
                        local.get 5
                        local.get 4
                        i64.load align=4
                        i64.store align=4
                        local.get 2
                        local.get 4
                        local.tee 5
                        i32.const 8
                        i32.sub
                        local.tee 4
                        i32.load
                        call $fn_235
                        i32.const 0
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      local.get 5
                      local.get 3
                      i32.store offset=4
                      local.get 5
                      local.get 2
                      i32.store
                    end
                    local.get 0
                    local.tee 4
                    i32.const 8
                    i32.add
                    local.tee 0
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                local.get 2
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.eq
                  br_if 4 (;@3;)
                  local.get 6
                  i32.const 2
                  i32.sub
                  i32.const 1
                  i32.shr_u
                  local.tee 8
                  local.set 0
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      local.get 0
                      local.tee 3
                      i32.lt_s
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 0
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 2
                      local.get 4
                      local.get 0
                      i32.const 1
                      i32.shl
                      local.tee 7
                      i32.const 1
                      i32.or
                      local.tee 5
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 0
                      block (result i32)  ;; label = @10
                        local.get 6
                        local.get 7
                        i32.const 2
                        i32.add
                        local.tee 9
                        i32.le_s
                        if  ;; label = @11
                          local.get 0
                          i32.load
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.const 8
                        i32.add
                        local.get 0
                        local.get 0
                        i32.load
                        local.tee 10
                        local.get 0
                        i32.load offset=8
                        local.tee 11
                        call $fn_235
                        i32.const 0
                        i32.lt_s
                        local.tee 7
                        select
                        local.set 0
                        local.get 9
                        local.get 5
                        local.get 7
                        select
                        local.set 5
                        local.get 11
                        local.get 10
                        local.get 7
                        select
                      end
                      local.get 2
                      i32.load
                      local.tee 9
                      call $fn_235
                      i32.const 0
                      i32.lt_s
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=4
                      local.set 10
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          local.get 0
                          local.tee 2
                          i64.load align=4
                          i64.store align=4
                          local.get 5
                          local.get 8
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 5
                          i32.const 1
                          i32.shl
                          local.tee 7
                          i32.const 1
                          i32.or
                          local.tee 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.set 0
                          block (result i32)  ;; label = @12
                            local.get 6
                            local.get 7
                            i32.const 2
                            i32.add
                            local.tee 11
                            i32.le_s
                            if  ;; label = @13
                              local.get 0
                              i32.load
                              br 1 (;@12;)
                            end
                            local.get 0
                            i32.const 8
                            i32.add
                            local.get 0
                            local.get 0
                            i32.load
                            local.tee 12
                            local.get 0
                            i32.load offset=8
                            local.tee 13
                            call $fn_235
                            i32.const 0
                            i32.lt_s
                            local.tee 7
                            select
                            local.set 0
                            local.get 11
                            local.get 5
                            local.get 7
                            select
                            local.set 5
                            local.get 13
                            local.get 12
                            local.get 7
                            select
                          end
                          local.get 9
                          call $fn_235
                          i32.const 0
                          i32.ge_s
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 2
                      local.get 10
                      i32.store offset=4
                      local.get 2
                      local.get 9
                      i32.store
                    end
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 0
                    local.get 3
                    br_if 0 (;@8;)
                  end
                  loop  ;; label = @8
                    local.get 6
                    local.tee 2
                    i32.const 2
                    i32.sub
                    i32.const 1
                    i32.shr_u
                    local.set 7
                    local.get 4
                    i64.load align=4
                    local.set 15
                    local.get 4
                    local.set 6
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 5
                      i32.const 1
                      i32.shl
                      local.tee 8
                      i32.const 1
                      i32.or
                      local.set 3
                      local.get 6
                      local.get 5
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 5
                      i32.const 8
                      i32.add
                      local.set 0
                      block  ;; label = @10
                        local.get 2
                        local.get 8
                        i32.const 2
                        i32.add
                        local.tee 8
                        i32.le_s
                        if  ;; label = @11
                          local.get 3
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 8
                        local.get 3
                        local.get 0
                        i32.load
                        local.get 5
                        i32.const 16
                        i32.add
                        local.tee 3
                        i32.load
                        call $fn_235
                        i32.const 0
                        i32.lt_s
                        local.tee 8
                        select
                        local.set 5
                        local.get 3
                        local.get 0
                        local.get 8
                        select
                        local.set 0
                      end
                      local.get 6
                      local.get 0
                      i64.load align=4
                      i64.store align=4
                      local.get 0
                      local.set 6
                      local.get 5
                      local.get 7
                      i32.le_s
                      br_if 0 (;@9;)
                    end
                    block  ;; label = @9
                      local.get 1
                      i32.const 8
                      i32.sub
                      local.tee 1
                      local.get 0
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        local.get 15
                        i64.store align=4
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 1
                      i64.load align=4
                      i64.store align=4
                      local.get 1
                      local.get 15
                      i64.store align=4
                      local.get 0
                      local.get 4
                      i32.sub
                      i32.const 8
                      i32.add
                      i32.const 3
                      i32.shr_s
                      local.tee 3
                      i32.const 2
                      i32.lt_s
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 3
                      i32.const 2
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.tee 5
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 6
                      i32.load
                      local.get 0
                      i32.load
                      local.tee 3
                      call $fn_235
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=4
                      local.set 7
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          local.get 6
                          local.tee 0
                          i64.load align=4
                          i64.store align=4
                          local.get 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 5
                          i32.const 1
                          i32.sub
                          i32.const 1
                          i32.shr_u
                          local.tee 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 6
                          i32.load
                          local.get 3
                          call $fn_235
                          i32.const 0
                          i32.lt_s
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 0
                      local.get 7
                      i32.store offset=4
                      local.get 0
                      local.get 3
                      i32.store
                    end
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.set 6
                    local.get 2
                    i32.const 2
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                local.get 4
                local.get 6
                i32.const 2
                i32.shl
                i32.const -8
                i32.and
                i32.add
                local.set 0
                block  ;; label = @7
                  local.get 6
                  i32.const 129
                  i32.ge_u
                  if  ;; label = @8
                    local.get 4
                    local.get 0
                    local.get 9
                    call $via_picture_serialize_1027
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 0
                    i32.const 8
                    i32.sub
                    local.tee 6
                    local.get 12
                    call $via_picture_serialize_1027
                    local.get 4
                    i32.const 16
                    i32.add
                    local.get 0
                    i32.const 8
                    i32.add
                    local.tee 5
                    local.get 11
                    call $via_picture_serialize_1027
                    local.get 6
                    local.get 0
                    local.get 5
                    call $via_picture_serialize_1027
                    local.get 4
                    i64.load align=4
                    local.set 15
                    local.get 4
                    local.get 0
                    i64.load align=4
                    i64.store align=4
                    local.get 0
                    local.get 15
                    i64.store align=4
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 4
                  local.get 9
                  call $via_picture_serialize_1027
                end
                local.get 2
                i32.const 1
                i32.sub
                local.set 2
                local.get 10
                if  ;; label = @7
                  local.get 4
                  i32.load
                  local.set 5
                  br 2 (;@5;)
                end
                local.get 4
                i32.const 8
                i32.sub
                i32.load
                local.get 4
                i32.load
                local.tee 5
                call $fn_235
                i32.const 0
                i32.lt_s
                br_if 1 (;@5;)
                local.get 4
                i32.load offset=4
                local.set 7
                local.get 4
                local.tee 6
                local.set 0
                block  ;; label = @7
                  local.get 5
                  local.get 9
                  i32.load
                  call $fn_235
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 6
                      i32.load offset=8
                      local.set 3
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 0
                      local.set 6
                      local.get 5
                      local.get 3
                      call $fn_235
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                      br 2 (;@7;)
                    end
                    unreachable
                  end
                  loop  ;; label = @8
                    local.get 0
                    i32.const 8
                    i32.add
                    local.tee 0
                    local.get 1
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 5
                    local.get 0
                    i32.load
                    call $fn_235
                    i32.const 0
                    i32.ge_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 1
                local.tee 6
                local.get 0
                i32.gt_u
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 5
                    local.get 6
                    i32.const 8
                    i32.sub
                    local.tee 6
                    i32.load
                    call $fn_235
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                local.get 6
                i32.lt_u
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 0
                    i64.load align=4
                    local.set 15
                    local.get 0
                    local.get 6
                    i64.load align=4
                    i64.store align=4
                    local.get 6
                    local.get 15
                    i64.store align=4
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.set 3
                      local.get 0
                      i32.const 8
                      i32.add
                      local.set 0
                      local.get 5
                      local.get 3
                      call $fn_235
                      i32.const 0
                      i32.ge_s
                      br_if 0 (;@9;)
                    end
                    loop  ;; label = @9
                      local.get 5
                      local.get 6
                      i32.const 8
                      i32.sub
                      local.tee 6
                      i32.load
                      call $fn_235
                      i32.const 0
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    local.get 6
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.const 8
                i32.sub
                local.tee 3
                local.get 4
                i32.ne
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i64.load align=4
                  i64.store align=4
                end
                local.get 3
                local.get 5
                i32.store
                local.get 0
                i32.const 4
                i32.sub
                local.get 7
                i32.store
                i32.const 0
                local.set 3
                br 4 (;@2;)
              end
              local.get 4
              local.get 4
              i32.const 8
              i32.add
              local.get 1
              i32.const 8
              i32.sub
              call $via_picture_serialize_1027
              br 2 (;@3;)
            end
            local.get 4
            i32.load offset=4
            local.set 13
            local.get 4
            local.set 7
            loop  ;; label = @5
              local.get 7
              local.tee 0
              i32.const 8
              i32.add
              local.set 7
              local.get 0
              i32.load offset=8
              local.get 5
              call $fn_235
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
            end
            local.get 1
            local.set 8
            block  ;; label = @5
              local.get 0
              local.get 4
              i32.eq
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 7
                  local.get 8
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 8
                  i32.const 8
                  i32.sub
                  local.tee 8
                  i32.load
                  local.get 5
                  call $fn_235
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              loop  ;; label = @6
                local.get 8
                i32.const 8
                i32.sub
                local.tee 8
                i32.load
                local.get 5
                call $fn_235
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
              end
            end
            local.get 7
            local.tee 0
            local.get 8
            local.tee 6
            i32.lt_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i64.load align=4
                local.set 15
                local.get 0
                local.get 6
                i64.load align=4
                i64.store align=4
                local.get 6
                local.get 15
                i64.store align=4
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=8
                  local.get 0
                  i32.const 8
                  i32.add
                  local.set 0
                  local.get 5
                  call $fn_235
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                loop  ;; label = @7
                  local.get 6
                  i32.const 8
                  i32.sub
                  local.tee 6
                  i32.load
                  local.get 5
                  call $fn_235
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                end
                local.get 0
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.const 8
            i32.sub
            local.tee 6
            local.get 4
            i32.ne
            if  ;; label = @5
              local.get 4
              local.get 6
              i64.load align=4
              i64.store align=4
            end
            local.get 6
            local.get 5
            i32.store
            local.get 0
            i32.const 4
            i32.sub
            local.get 13
            i32.store
            local.get 7
            local.get 8
            i32.ge_u
            if  ;; label = @5
              local.get 4
              local.get 6
              call $via_picture_serialize_5152
              local.set 5
              local.get 0
              local.get 1
              call $via_picture_serialize_5152
              if  ;; label = @6
                local.get 6
                local.set 1
                local.get 4
                local.set 0
                local.get 5
                i32.eqz
                br_if 5 (;@1;)
                br 3 (;@3;)
              end
              local.get 5
              br_if 1 (;@4;)
            end
          end
          local.get 4
          local.get 6
          local.get 2
          local.get 10
          call $via_picture_serialize_5155
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
      end
    end)
  ;; Function 5156
  ;; Public source: SkRefCntSet::~SkRefCntSet() | src/core/SkFlattenable.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  ;; Initial table slot: 3564
  (func $via_picture_serialize_5156 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 942180
    i32.store
    local.get 0
    call $via_picture_serialize_5899
    local.get 0
    i32.const 942236
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_264
    drop
    local.get 0)
  ;; Function 5157
  ;; Public source: SkFlattenable::FactoryToName(sk_sp<SkFlattenable> (*)(SkReadBuffer&)) | src/core/SkFlattenable.cpp | match: exact
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5157 (type 1) (param i32) (result i32)
    (local i32 i32)
    call $via_picture_serialize_5158
    i32.const 1855888
    i32.load
    local.set 1
    loop  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 1
      i32.const 1
      i32.sub
      local.tee 1
      i32.const 3
      i32.shl
      i32.const 1854864
      i32.add
      local.tee 2
      i32.load offset=4
      local.get 0
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 2
    i32.load)
  ;; Function 5158
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_5158 (type 25)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          i32.const 1854860
          i32.atomic.load8_u
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        i32.const 1854860
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u
        br_if 0 (;@2;)
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3241
        i32.store offset=4
        local.get 0
        i32.const 42157
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3241
        i32.store offset=4
        local.get 0
        i32.const 64179
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 862
        i32.store offset=4
        local.get 0
        i32.const 41925
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 1977
        i32.store offset=4
        local.get 0
        i32.const 41911
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 1978
        i32.store offset=4
        local.get 0
        i32.const 105583
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3250
        i32.store offset=4
        local.get 0
        i32.const 41945
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3250
        i32.store offset=4
        local.get 0
        i32.const 45398
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 1151
        i32.store offset=4
        local.get 0
        i32.const 41821
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 887
        i32.store offset=4
        local.get 0
        i32.const 41864
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3261
        i32.store offset=4
        local.get 0
        i32.const 42053
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2024
        i32.store offset=4
        local.get 0
        i32.const 30000
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2024
        i32.store offset=4
        local.get 0
        i32.const 29974
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2003
        i32.store offset=4
        local.get 0
        i32.const 29924
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2017
        i32.store offset=4
        local.get 0
        i32.const 29957
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2010
        i32.store offset=4
        local.get 0
        i32.const 29941
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3276
        i32.store offset=4
        local.get 0
        i32.const 42033
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3276
        i32.store offset=4
        local.get 0
        i32.const 51324
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 878
        i32.store offset=4
        local.get 0
        i32.const 42131
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 1161
        i32.store offset=4
        local.get 0
        i32.const 42117
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3285
        i32.store offset=4
        local.get 0
        i32.const 39978
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3285
        i32.store offset=4
        local.get 0
        i32.const 25824
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 1258
        i32.store offset=4
        local.get 0
        i32.const 40076
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3231
        i32.store offset=4
        local.get 0
        i32.const 40155
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3231
        i32.store offset=4
        local.get 0
        i32.const 40137
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3294
        i32.store offset=4
        local.get 0
        i32.const 40047
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3294
        i32.store offset=4
        local.get 0
        i32.const 40049
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3295
        i32.store offset=4
        local.get 0
        i32.const 40178
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3304
        i32.store offset=4
        local.get 0
        i32.const 39998
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3318
        i32.store offset=4
        local.get 0
        i32.const 40118
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3318
        i32.store offset=4
        local.get 0
        i32.const 40201
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3563
        i32.store offset=4
        local.get 0
        i32.const 41739
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2743
        i32.store offset=4
        local.get 0
        i32.const 41722
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2732
        i32.store offset=4
        local.get 0
        i32.const 40097
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2755
        i32.store offset=4
        local.get 0
        i32.const 42069
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2755
        i32.store offset=4
        local.get 0
        i32.const 42171
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3350
        i32.store offset=4
        local.get 0
        i32.const 40221
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2941
        i32.store offset=4
        local.get 0
        i32.const 50904
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3363
        i32.store offset=4
        local.get 0
        i32.const 50925
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3363
        i32.store offset=4
        local.get 0
        i32.const 77919
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3388
        i32.store offset=4
        local.get 0
        i32.const 50948
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3388
        i32.store offset=4
        local.get 0
        i32.const 77930
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3398
        i32.store offset=4
        local.get 0
        i32.const 31452
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3405
        i32.store offset=4
        local.get 0
        i32.const 51348
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3415
        i32.store offset=4
        local.get 0
        i32.const 31487
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3422
        i32.store offset=4
        local.get 0
        i32.const 50858
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3423
        i32.store offset=4
        local.get 0
        i32.const 50835
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3444
        i32.store offset=4
        local.get 0
        i32.const 50881
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3454
        i32.store offset=4
        local.get 0
        i32.const 78316
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 1339
        i32.store offset=4
        local.get 0
        i32.const 31508
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 1340
        i32.store offset=4
        local.get 0
        i32.const 31471
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2845
        i32.store offset=4
        local.get 0
        i32.const 61302
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2912
        i32.store offset=4
        local.get 0
        i32.const 40765
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2912
        i32.store offset=4
        local.get 0
        i32.const 59200
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2912
        i32.store offset=4
        local.get 0
        i32.const 51272
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2913
        i32.store offset=4
        local.get 0
        i32.const 51298
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2913
        i32.store offset=4
        local.get 0
        i32.const 40784
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2903
        i32.store offset=4
        local.get 0
        i32.const 40372
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2903
        i32.store offset=4
        local.get 0
        i32.const 51091
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3375
        i32.store offset=4
        local.get 0
        i32.const 40390
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3375
        i32.store offset=4
        local.get 0
        i32.const 51113
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3461
        i32.store offset=4
        local.get 0
        i32.const 40646
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3461
        i32.store offset=4
        local.get 0
        i32.const 51177
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2890
        i32.store offset=4
        local.get 0
        i32.const 40458
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2891
        i32.store offset=4
        local.get 0
        i32.const 40709
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 2891
        i32.store offset=4
        local.get 0
        i32.const 51227
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3470
        i32.store offset=4
        local.get 0
        i32.const 40476
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3470
        i32.store offset=4
        local.get 0
        i32.const 31428
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3470
        i32.store offset=4
        local.get 0
        i32.const 50807
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3479
        i32.store offset=4
        local.get 0
        i32.const 40746
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3479
        i32.store offset=4
        local.get 0
        i32.const 51359
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3338
        i32.store offset=4
        local.get 0
        i32.const 40595
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3339
        i32.store offset=4
        local.get 0
        i32.const 40617
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3340
        i32.store offset=4
        local.get 0
        i32.const 40565
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3490
        i32.store offset=4
        local.get 0
        i32.const 40415
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3499
        i32.store offset=4
        local.get 0
        i32.const 40505
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3499
        i32.store offset=4
        local.get 0
        i32.const 51142
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3510
        i32.store offset=4
        local.get 0
        i32.const 40536
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3510
        i32.store offset=4
        local.get 0
        i32.const 40289
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3511
        i32.store offset=4
        local.get 0
        i32.const 40352
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3511
        i32.store offset=4
        local.get 0
        i32.const 51067
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3521
        i32.store offset=4
        local.get 0
        i32.const 40727
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3521
        i32.store offset=4
        local.get 0
        i32.const 51249
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3530
        i32.store offset=4
        local.get 0
        i32.const 40240
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3530
        i32.store offset=4
        local.get 0
        i32.const 50988
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3539
        i32.store offset=4
        local.get 0
        i32.const 40667
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3539
        i32.store offset=4
        local.get 0
        i32.const 51202
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3550
        i32.store offset=4
        local.get 0
        i32.const 40688
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3326
        i32.store offset=4
        local.get 0
        i32.const 40438
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3326
        i32.store offset=4
        local.get 0
        i32.const 40333
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3326
        i32.store offset=4
        local.get 0
        i32.const 51044
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 912
        i32.store offset=4
        local.get 0
        i32.const 40264
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3562
        i32.store offset=4
        local.get 0
        i32.const 40309
        i32.store
        i32.const 1855888
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 1
        i32.add
        i32.store
        local.get 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        local.tee 0
        i32.const 3562
        i32.store offset=4
        local.get 0
        i32.const 51016
        i32.store
        i32.const 1854864
        i32.const 1855888
        i32.load
        local.tee 0
        i32.const 3
        i32.shl
        i32.const 1854864
        i32.add
        i32.const 62
        local.get 0
        i32.clz
        i32.const 1
        i32.shl
        i32.sub
        i32.const 0
        local.get 0
        select
        i32.const 1
        call $via_picture_serialize_5155
        i32.const 1854860
        i32.const 2
        i32.atomic.store8
        return
      end
      loop  ;; label = @2
        i32.const 1854860
        i32.atomic.load8_u
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 5159
  ;; Public source: SkRuntimeEffectBuilder::~SkRuntimeEffectBuilder() | src/effects/imagefilters/SkRuntimeImageFilter.cpp | match: likely
  (func $fn_5159 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=12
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
        i32.load offset=8
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=12
      local.get 0
      i32.load offset=16
      drop
      local.get 2
      call $free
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
      i32.load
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
  ;; Function 5160
  (func $fn_5160 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 928
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 5
    i32.store offset=684
    local.get 1
    i64.load32_s offset=208
    local.set 30
    local.get 1
    i64.load32_s offset=204
    local.set 31
    local.get 1
    i64.load32_s offset=200
    local.set 33
    local.get 1
    i64.load32_s offset=196
    local.set 34
    local.get 2
    i32.load
    local.tee 7
    if  ;; label = @1
      local.get 7
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    i32.load offset=4
    local.set 9
    local.get 6
    local.get 2
    i64.load offset=24 align=4
    i64.store offset=672
    local.get 6
    local.get 2
    v128.load offset=8 align=4
    v128.store offset=656 align=8
    local.get 6
    local.get 2
    i32.load offset=72
    i32.store offset=648
    local.get 6
    local.get 2
    v128.load offset=56 align=4
    v128.store offset=632 align=8
    local.get 6
    local.get 2
    v128.load offset=40 align=4
    v128.store offset=616 align=8
    local.get 6
    local.get 2
    i64.load offset=32 align=4
    i64.store offset=608
    local.get 2
    i32.load offset=76
    local.tee 8
    if  ;; label = @1
      local.get 8
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 6
    local.get 2
    v128.load offset=80 align=4
    v128.store offset=592 align=8
    local.get 6
    i32.const 0
    i32.store offset=588
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              i64.const -2147483647
              i64.const 2147483647
              local.get 30
              i32.const 0
              local.get 5
              i32.const 0
              local.get 4
              select
              i32.sub
              i64.extend_i32_s
              local.tee 30
              i64.sub
              local.tee 32
              local.get 32
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 32
              local.get 32
              i64.const -2147483647
              i64.le_s
              select
              i32.wrap_i64
              local.set 10
              i64.const -2147483647
              i64.const 2147483647
              local.get 31
              i32.const 0
              i32.const 0
              local.get 5
              local.get 4
              select
              i32.sub
              i64.extend_i32_s
              local.tee 31
              i64.sub
              local.tee 32
              local.get 32
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 32
              local.get 32
              i64.const -2147483647
              i64.le_s
              select
              i32.wrap_i64
              local.set 15
              i64.const -2147483647
              i64.const 2147483647
              local.get 30
              local.get 33
              i64.add
              local.tee 30
              local.get 30
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 30
              local.get 30
              i64.const -2147483647
              i64.le_s
              select
              i32.wrap_i64
              local.set 16
              i64.const -2147483647
              i64.const 2147483647
              local.get 31
              local.get 34
              i64.add
              local.tee 30
              local.get 30
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 30
              local.get 30
              i64.const -2147483647
              i64.le_s
              select
              i32.wrap_i64
              local.set 17
              i32.const 1065353216
              i32.const 0
              local.get 4
              select
              local.set 23
              i32.const 0
              i32.const 1065353216
              local.get 4
              select
              local.set 24
              i32.const 1065353216
              i32.const -1082130432
              local.get 3
              i32.const 1
              i32.eq
              select
              local.set 18
              local.get 1
              i32.const 216
              i32.add
              local.set 25
              local.get 1
              i32.const 4
              i32.add
              local.set 19
              local.get 6
              i32.const 768
              i32.add
              local.set 13
              local.get 6
              i32.const 724
              i32.add
              local.set 14
              local.get 6
              i32.const 884
              i32.add
              local.set 20
              local.get 6
              i32.const 228
              i32.add
              local.set 26
              local.get 6
              i32.const 488
              i32.add
              local.set 27
              local.get 6
              i32.const 276
              i32.add
              local.set 21
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 8
                local.set 3
                local.get 7
                local.tee 8
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                if (result i32)  ;; label = @7
                  local.get 6
                  local.get 5
                  local.get 2
                  i32.sub
                  local.tee 7
                  i32.store offset=272
                  local.get 6
                  i32.const 588
                  i32.add
                  local.get 6
                  i32.const 272
                  i32.add
                  local.get 2
                  local.get 7
                  i32.lt_s
                  select
                else
                  i32.const 362320
                  local.get 6
                  i32.const 684
                  i32.add
                  local.get 5
                  i32.const 14
                  i32.ge_s
                  select
                end
                i32.load
                local.set 12
                local.get 1
                i32.load
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 6
                local.get 7
                i32.store offset=272
                local.get 21
                local.get 19
                i32.const 208
                memory.copy
                local.get 1
                i32.load offset=212
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 6
                local.get 7
                i32.store offset=484
                local.get 27
                local.get 25
                i32.const 72
                memory.copy
                local.get 1
                i32.load offset=288
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 6
                local.get 7
                i32.store offset=560
                local.get 6
                local.get 1
                v128.load offset=292 align=4
                v128.store offset=564 align=4
                local.get 1
                i32.load offset=308
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 6
                local.get 7
                i32.store offset=580
                local.get 6
                local.get 1
                i32.load offset=312
                i32.store offset=584
                local.get 5
                local.get 2
                local.get 12
                i32.add
                i32.gt_s
                if  ;; label = @7
                  local.get 1
                  i32.load
                  local.tee 5
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 6
                  i32.const 80
                  i32.add
                  local.get 19
                  i32.const 192
                  memory.copy
                  local.get 1
                  i32.load offset=212
                  local.tee 7
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 1
                  i32.load offset=216
                  local.set 28
                  local.get 6
                  local.get 1
                  i64.load offset=236 align=4
                  i64.store offset=896
                  local.get 6
                  local.get 1
                  v128.load offset=220 align=4
                  v128.store offset=880 align=8
                  local.get 6
                  local.get 1
                  i32.load offset=284
                  i32.store offset=728
                  local.get 6
                  local.get 1
                  v128.load offset=268 align=4
                  v128.store offset=712 align=8
                  local.get 6
                  local.get 1
                  v128.load offset=252 align=4
                  v128.store offset=696 align=8
                  local.get 6
                  local.get 1
                  i64.load offset=244 align=4
                  i64.store offset=688
                  local.get 1
                  i32.load offset=288
                  local.tee 11
                  if  ;; label = @8
                    local.get 11
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 6
                  local.get 1
                  v128.load offset=292 align=4
                  v128.store offset=832 align=8
                  local.get 1
                  i32.load offset=308
                  local.tee 22
                  if  ;; label = @8
                    local.get 22
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 1
                  i32.load offset=312
                  local.set 29
                  local.get 6
                  i32.load offset=272
                  local.set 2
                  local.get 6
                  local.get 5
                  i32.store offset=272
                  block  ;; label = @8
                    local.get 2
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
                  local.get 21
                  local.get 6
                  i32.const 80
                  i32.add
                  i32.const 192
                  memory.copy
                  local.get 6
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 10
                  i64.extend_i32_s
                  local.get 12
                  i32.const 0
                  local.get 4
                  select
                  i64.extend_i32_s
                  local.tee 30
                  i64.sub
                  local.tee 31
                  local.get 31
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 31
                  local.get 31
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=480
                  local.get 6
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 15
                  i64.extend_i32_s
                  i32.const 0
                  local.get 12
                  local.get 4
                  select
                  i64.extend_i32_s
                  local.tee 31
                  i64.sub
                  local.tee 33
                  local.get 33
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 33
                  local.get 33
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=476
                  local.get 6
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 30
                  local.get 16
                  i64.extend_i32_s
                  i64.add
                  local.tee 30
                  local.get 30
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 30
                  local.get 30
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=472
                  local.get 6
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 31
                  local.get 17
                  i64.extend_i32_s
                  i64.add
                  local.tee 30
                  local.get 30
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 30
                  local.get 30
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=468
                  local.get 6
                  i32.load offset=484
                  local.set 2
                  local.get 6
                  local.get 7
                  i32.store offset=484
                  block  ;; label = @8
                    local.get 2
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
                  local.get 6
                  local.get 28
                  i32.store offset=488
                  local.get 6
                  local.get 6
                  v128.load offset=880 align=8
                  v128.store offset=492 align=4
                  local.get 6
                  local.get 6
                  i64.load offset=896
                  i64.store offset=508 align=4
                  local.get 6
                  local.get 6
                  i32.load offset=728
                  i32.store offset=556
                  local.get 6
                  local.get 6
                  i64.load offset=720
                  i64.store offset=548 align=4
                  local.get 6
                  local.get 6
                  v128.load offset=704 align=8
                  v128.store offset=532 align=4
                  local.get 6
                  local.get 6
                  v128.load offset=688 align=8
                  v128.store offset=516 align=4
                  local.get 6
                  i32.load offset=560
                  local.set 2
                  local.get 6
                  local.get 11
                  i32.store offset=560
                  block  ;; label = @8
                    local.get 2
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
                  local.get 6
                  local.get 6
                  v128.load offset=832 align=8
                  v128.store offset=564 align=4
                  local.get 6
                  i32.load offset=580
                  local.set 2
                  local.get 6
                  local.get 22
                  i32.store offset=580
                  block  ;; label = @8
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    call $free
                  end
                  local.get 6
                  local.get 29
                  i32.store offset=584
                end
                local.get 6
                i32.const 80
                i32.add
                local.get 6
                i32.const 272
                i32.add
                call $fn_1214
                local.set 11
                local.get 8
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
                local.get 6
                local.get 9
                i32.store offset=692
                local.get 6
                local.get 8
                i32.store offset=688
                local.get 6
                local.get 6
                i64.load offset=672
                i64.store offset=712 align=4
                local.get 6
                local.get 6
                v128.load offset=656 align=8
                v128.store offset=696 align=4
                local.get 6
                local.get 6
                i32.load offset=648
                i32.store offset=760
                local.get 6
                local.get 6
                i64.load offset=640
                i64.store offset=752 align=4
                local.get 6
                local.get 6
                v128.load offset=624 align=8
                v128.store offset=736 align=4
                local.get 6
                local.get 6
                v128.load offset=608 align=8
                v128.store offset=720 align=4
                local.get 3
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 6
                local.get 3
                i32.store offset=764
                local.get 13
                local.get 6
                v128.load offset=592 align=8
                v128.store align=4
                local.get 6
                i32.const 1
                i32.store offset=804
                local.get 6
                i32.const 1
                i32.store8 offset=800
                local.get 6
                local.get 10
                i32.store offset=796
                local.get 6
                local.get 15
                i32.store offset=792
                local.get 6
                local.get 16
                i32.store offset=788
                local.get 6
                local.get 17
                i32.store offset=784
                local.get 6
                i32.const 362388
                v128.load align=4
                v128.store offset=808 align=4
                local.get 6
                i32.const 362404
                i64.load align=4
                i64.store offset=824 align=4
                local.get 26
                local.get 6
                i32.const 688
                i32.add
                call $fn_1032
                block  ;; label = @7
                  local.get 6
                  i32.load offset=764
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=688
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 6
                i32.const 0
                i32.store8 offset=848
                local.get 6
                i32.const -64
                i32.sub
                local.get 6
                i64.load offset=840
                i64.store
                local.get 6
                local.get 6
                i32.load offset=848
                i32.store offset=72
                local.get 6
                i32.const 0
                i32.store8 offset=832
                local.get 6
                local.get 6
                i64.load offset=832
                i64.store offset=56
                local.get 6
                i32.const 864
                i32.add
                local.get 11
                local.get 6
                i32.const 56
                i32.add
                call $fn_1504
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.load offset=872
                    local.get 6
                    i32.load offset=864
                    i32.gt_s
                    if  ;; label = @9
                      local.get 6
                      i32.load offset=876
                      local.get 6
                      i32.load offset=868
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 6
                    i64.const 0
                    i64.store offset=688 align=4
                    local.get 6
                    i32.const 362388
                    v128.load align=4
                    v128.store offset=696 align=4
                    local.get 6
                    i32.const 362404
                    i64.load align=4
                    i64.store offset=712 align=4
                    local.get 6
                    i32.const 3
                    i32.store offset=720
                    local.get 6
                    i64.const 69784829952
                    i64.store offset=912
                    local.get 6
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    v128.store offset=896
                    local.get 6
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    v128.store offset=880
                    local.get 6
                    i32.const 880
                    i32.add
                    local.tee 2
                    f32.const 0x0p+0 (;=0;)
                    f32.const 0x0p+0 (;=0;)
                    call $fn_292
                    local.get 14
                    local.get 6
                    i64.load offset=912
                    i64.store offset=32 align=4
                    local.get 14
                    local.get 6
                    v128.load offset=896
                    v128.store offset=16 align=4
                    local.get 14
                    local.get 6
                    v128.load offset=880
                    v128.store align=4
                    local.get 6
                    i32.const 0
                    i32.store offset=764
                    local.get 6
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=880 align=8
                    local.get 13
                    local.get 14
                    local.get 2
                    call $fn_583
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.const 856
                  i32.add
                  local.get 11
                  local.get 6
                  i32.const 864
                  i32.add
                  i32.const 0
                  call $fn_1505
                  local.get 6
                  i32.load offset=860
                  local.set 2
                  local.get 6
                  i32.load offset=856
                  local.set 5
                  block  ;; label = @8
                    local.get 6
                    i32.load offset=588
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 5
                      i32.load
                      local.tee 5
                      if  ;; label = @10
                        local.get 5
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      i32.const 517
                      call $fn_755
                      local.tee 2
                      if  ;; label = @10
                        local.get 2
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 6
                      local.get 2
                      i32.store offset=880
                      local.get 20
                      local.get 2
                      call $fn_361
                      call $fn_964
                      local.get 6
                      i32.load offset=880
                      local.tee 9
                      i32.load offset=52
                      local.set 2
                      local.get 9
                      i32.load offset=48
                      local.set 7
                      local.get 6
                      i32.const 0
                      i32.store offset=896
                      local.get 6
                      i64.const 0
                      i64.store offset=888 align=4
                      local.get 2
                      local.get 7
                      i32.ne
                      if  ;; label = @10
                        local.get 2
                        local.get 7
                        i32.sub
                        local.tee 2
                        i32.const 4
                        i32.shr_s
                        local.tee 10
                        i32.const 1073741824
                        i32.ge_u
                        br_if 9 (;@1;)
                        local.get 6
                        local.get 2
                        i32.const 2
                        i32.shr_s
                        local.tee 2
                        call $allocate_or_abort_207
                        local.tee 7
                        i32.store offset=888
                        local.get 6
                        local.get 7
                        local.get 10
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.store offset=896
                        local.get 2
                        if  ;; label = @11
                          local.get 7
                          i32.const 0
                          local.get 2
                          memory.fill
                        end
                        local.get 6
                        local.get 2
                        local.get 7
                        i32.add
                        i32.store offset=892
                      end
                      local.get 6
                      i32.const 5
                      i32.store offset=924
                      local.get 6
                      i32.const 64303
                      i32.store offset=920
                      local.get 6
                      local.get 6
                      i64.load offset=920 align=4
                      i64.store offset=24
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 9
                          local.get 6
                          i32.const 24
                          i32.add
                          call $fn_719
                          local.tee 2
                          if  ;; label = @12
                            local.get 6
                            i32.load offset=888
                            local.get 2
                            i32.load offset=12
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 7
                            i32.load
                            local.set 2
                            local.get 7
                            local.get 5
                            i32.store
                            local.get 2
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 2
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.eq
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 5
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 5
                          local.tee 2
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 2
                        local.get 2
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 6
                      i32.const 6
                      i32.store offset=924
                      local.get 6
                      i32.const 30894
                      i32.store offset=920
                      local.get 6
                      local.get 6
                      i64.load offset=920 align=4
                      i64.store offset=16
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=880
                        local.get 6
                        i32.const 16
                        i32.add
                        call $fn_529
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=12
                        local.tee 5
                        i32.const 11
                        i32.ge_u
                        if  ;; label = @11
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
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 880
                        i32.add
                        call $fn_528
                        local.get 2
                        i32.load offset=8
                        i32.add
                        local.tee 2
                        local.get 23
                        i32.store offset=4 align=1
                        local.get 2
                        local.get 24
                        i32.store align=1
                      end
                      local.get 6
                      i32.const 4
                      i32.store offset=924
                      local.get 6
                      i32.const 45425
                      i32.store offset=920
                      local.get 6
                      local.get 6
                      i64.load offset=920 align=4
                      i64.store offset=8
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=880
                        local.get 6
                        i32.const 8
                        i32.add
                        call $fn_529
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=12
                        local.tee 5
                        i32.const 11
                        i32.ge_u
                        if  ;; label = @11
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
                        i32.const 4
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 880
                        i32.add
                        call $fn_528
                        local.get 2
                        i32.load offset=8
                        i32.add
                        local.get 18
                        i32.store align=1
                      end
                      local.get 6
                      i32.const 6
                      i32.store offset=924
                      local.get 6
                      i32.const 32379
                      i32.store offset=920
                      local.get 6
                      local.get 6
                      i64.load offset=920 align=4
                      i64.store
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=880
                        local.get 6
                        call $fn_529
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=12
                        local.tee 5
                        i32.const 11
                        i32.ge_u
                        if  ;; label = @11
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
                        i32.const 4
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 880
                        i32.add
                        call $fn_528
                        local.get 2
                        i32.load offset=8
                        i32.add
                        local.get 12
                        i32.store align=1
                      end
                      local.get 6
                      i32.const 920
                      i32.add
                      local.get 6
                      i32.const 880
                      i32.add
                      call $fn_965
                      local.get 6
                      i32.load offset=888
                      local.tee 7
                      if  ;; label = @10
                        local.get 7
                        local.tee 5
                        local.get 6
                        i32.load offset=892
                        local.tee 2
                        i32.ne
                        if  ;; label = @11
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              i32.const 4
                              i32.sub
                              local.tee 2
                              i32.load
                              local.tee 5
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 5
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 5
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 2
                            local.get 7
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 6
                          i32.load offset=888
                          local.set 5
                        end
                        local.get 6
                        local.get 7
                        i32.store offset=892
                        local.get 6
                        i32.load offset=896
                        drop
                        local.get 5
                        call $free
                      end
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=884
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=4
                        local.tee 5
                        if  ;; label = @11
                          local.get 2
                          i32.load offset=12
                          local.get 2
                          i32.load offset=8
                          local.get 5
                          call_indirect (type 2)
                        end
                        local.get 2
                        call $free
                      end
                      local.get 6
                      i32.load offset=880
                      local.tee 2
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 5
                    i32.load
                    local.tee 5
                    if  ;; label = @9
                      local.get 5
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    i32.const 523
                    call $fn_755
                    local.tee 2
                    if  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 6
                    local.get 2
                    i32.store offset=880
                    local.get 20
                    local.get 2
                    call $fn_361
                    call $fn_964
                    local.get 6
                    i32.load offset=880
                    local.tee 9
                    i32.load offset=52
                    local.set 2
                    local.get 9
                    i32.load offset=48
                    local.set 7
                    local.get 6
                    i32.const 0
                    i32.store offset=896
                    local.get 6
                    i64.const 0
                    i64.store offset=888 align=4
                    local.get 2
                    local.get 7
                    i32.ne
                    if  ;; label = @9
                      local.get 2
                      local.get 7
                      i32.sub
                      local.tee 2
                      i32.const 4
                      i32.shr_s
                      local.tee 10
                      i32.const 1073741824
                      i32.ge_u
                      br_if 8 (;@1;)
                      local.get 6
                      local.get 2
                      i32.const 2
                      i32.shr_s
                      local.tee 2
                      call $allocate_or_abort_207
                      local.tee 7
                      i32.store offset=888
                      local.get 6
                      local.get 7
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.store offset=896
                      local.get 2
                      if  ;; label = @10
                        local.get 7
                        i32.const 0
                        local.get 2
                        memory.fill
                      end
                      local.get 6
                      local.get 2
                      local.get 7
                      i32.add
                      i32.store offset=892
                    end
                    local.get 6
                    i32.const 5
                    i32.store offset=924
                    local.get 6
                    i32.const 64303
                    i32.store offset=920
                    local.get 6
                    local.get 6
                    i64.load offset=920 align=4
                    i64.store offset=48
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        local.get 6
                        i32.const 48
                        i32.add
                        call $fn_719
                        local.tee 2
                        if  ;; label = @11
                          local.get 6
                          i32.load offset=888
                          local.get 2
                          i32.load offset=12
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 7
                          i32.load
                          local.set 2
                          local.get 7
                          local.get 5
                          i32.store
                          local.get 2
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 2
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.eq
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                        local.get 5
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 5
                        local.tee 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 1 (;@9;)
                      end
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 6
                    i32.const 6
                    i32.store offset=924
                    local.get 6
                    i32.const 30894
                    i32.store offset=920
                    local.get 6
                    local.get 6
                    i64.load offset=920 align=4
                    i64.store offset=40
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=880
                      local.get 6
                      i32.const 40
                      i32.add
                      call $fn_529
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=12
                      local.tee 5
                      i32.const 11
                      i32.ge_u
                      if  ;; label = @10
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
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 880
                      i32.add
                      call $fn_528
                      local.get 2
                      i32.load offset=8
                      i32.add
                      local.tee 2
                      local.get 12
                      f32.convert_i32_s
                      i32.reinterpret_f32
                      local.tee 5
                      i32.const 0
                      local.get 4
                      select
                      i32.store offset=4 align=1
                      local.get 2
                      i32.const 0
                      local.get 5
                      local.get 4
                      select
                      i32.store align=1
                    end
                    local.get 6
                    i32.const 4
                    i32.store offset=924
                    local.get 6
                    i32.const 45425
                    i32.store offset=920
                    local.get 6
                    local.get 6
                    i64.load offset=920 align=4
                    i64.store offset=32
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=880
                      local.get 6
                      i32.const 32
                      i32.add
                      call $fn_529
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=12
                      local.tee 5
                      i32.const 11
                      i32.ge_u
                      if  ;; label = @10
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
                      i32.const 4
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 880
                      i32.add
                      call $fn_528
                      local.get 2
                      i32.load offset=8
                      i32.add
                      local.get 18
                      i32.store align=1
                    end
                    local.get 6
                    i32.const 920
                    i32.add
                    local.get 6
                    i32.const 880
                    i32.add
                    call $fn_965
                    local.get 6
                    i32.load offset=888
                    local.tee 7
                    if  ;; label = @9
                      local.get 7
                      local.tee 5
                      local.get 6
                      i32.load offset=892
                      local.tee 2
                      i32.ne
                      if  ;; label = @10
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.const 4
                            i32.sub
                            local.tee 2
                            i32.load
                            local.tee 5
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 5
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 5
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 2
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 6
                        i32.load offset=888
                        local.set 5
                      end
                      local.get 6
                      local.get 7
                      i32.store offset=892
                      local.get 6
                      i32.load offset=896
                      drop
                      local.get 5
                      call $free
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=884
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=4
                      local.tee 5
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=12
                        local.get 2
                        i32.load offset=8
                        local.get 5
                        call_indirect (type 2)
                      end
                      local.get 2
                      call $free
                    end
                    local.get 6
                    i32.load offset=880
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
                  local.get 6
                  i32.const 688
                  i32.add
                  local.get 11
                  local.get 6
                  i32.const 920
                  i32.add
                  local.get 6
                  i32.const 864
                  i32.add
                  i32.const 0
                  call $fn_1503
                  local.get 6
                  i32.load offset=920
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 6
                i32.load offset=688
                local.set 7
                local.get 6
                i32.const 0
                i32.store offset=688
                local.get 8
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 8
                  local.get 8
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 6
                local.get 6
                v128.load offset=704 align=4
                v128.store offset=664 align=8
                local.get 6
                local.get 6
                i64.load offset=696 align=4
                i64.store offset=656
                local.get 6
                local.get 6
                i32.load offset=760
                i32.store offset=648
                local.get 6
                local.get 6
                v128.load offset=744 align=4
                v128.store offset=632 align=8
                local.get 6
                local.get 6
                v128.load offset=728 align=4
                v128.store offset=616 align=8
                local.get 6
                i64.load offset=720 align=4
                local.set 30
                local.get 6
                i32.load offset=764
                local.set 8
                local.get 6
                i32.const 0
                i32.store offset=764
                local.get 6
                local.get 30
                i64.store offset=608
                local.get 6
                i32.load offset=692
                local.set 9
                block  ;; label = @7
                  local.get 3
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    local.get 13
                    v128.load align=4
                    v128.store offset=592 align=8
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 6
                  local.get 13
                  v128.load align=4
                  v128.store offset=592 align=8
                  local.get 6
                  i32.load offset=764
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=688
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 6
                local.get 6
                i32.load offset=588
                local.get 12
                i32.add
                i32.store offset=588
                local.get 6
                i32.load offset=468
                local.set 17
                local.get 6
                i32.load offset=472
                local.set 16
                local.get 6
                i32.load offset=476
                local.set 15
                local.get 6
                i32.load offset=480
                local.set 10
                local.get 11
                call $fn_1213
                block  ;; label = @7
                  local.get 6
                  i32.load offset=580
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
                  call $free
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=560
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=484
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=272
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 6
                i32.load offset=684
                local.tee 5
                local.get 6
                i32.load offset=588
                local.tee 2
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 9
            i32.store offset=4
            local.get 0
            local.get 7
            i32.store
            local.get 0
            local.get 6
            i64.load offset=656
            i64.store offset=8 align=4
            local.get 0
            local.get 6
            v128.load offset=664 align=8
            v128.store offset=16 align=4
            local.get 0
            local.get 6
            v128.load offset=616 align=8
            v128.store offset=40 align=4
            local.get 0
            local.get 6
            v128.load offset=632 align=8
            v128.store offset=56 align=4
            local.get 0
            local.get 6
            i32.load offset=648
            i32.store offset=72
            local.get 0
            local.get 6
            i64.load offset=608
            i64.store offset=32 align=4
            local.get 0
            local.get 8
            i32.store offset=76
            local.get 0
            local.get 6
            v128.load offset=592 align=8
            v128.store offset=80 align=4
            br 1 (;@3;)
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
          local.get 6
          i64.const 69784829952
          i64.store offset=304
          local.get 6
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=288
          local.get 6
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=272
          local.get 6
          i32.const 272
          i32.add
          local.tee 1
          f32.const 0x0p+0 (;=0;)
          f32.const 0x0p+0 (;=0;)
          call $fn_292
          local.get 0
          local.get 6
          i64.load offset=304
          i64.store offset=68 align=4
          local.get 0
          local.get 6
          v128.load offset=288
          v128.store offset=52 align=4
          local.get 0
          local.get 6
          v128.load offset=272
          v128.store offset=36 align=4
          local.get 0
          i32.const 0
          i32.store offset=76
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=272 align=8
          local.get 0
          i32.const 80
          i32.add
          local.get 0
          i32.const 36
          i32.add
          local.get 1
          call $fn_583
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 6
        i32.const 928
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 5161
  (func $fn_5161 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      i32.eqz
      if  ;; label = @2
        local.get 0
        call $fn_1350
        br 1 (;@1;)
      end
      i32.const 40
      call $allocate_or_abort_207
      local.get 4
      i32.const 0
      i32.store16 offset=2
      local.get 4
      i32.const 0
      i32.store16 offset=10 align=1
      local.get 1
      local.get 2
      local.get 4
      i32.const 2
      i32.add
      call $fn_582
      local.tee 1
      i32.const 941908
      i32.store
      local.get 0
      local.get 1
      i32.store
      local.get 3
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store
      local.get 4
      local.get 1
      i32.store offset=12
      local.get 4
      i32.const 4
      i32.add
      local.get 3
      i32.const 3
      local.get 4
      i32.const 12
      i32.add
      call $fn_784
      block  ;; label = @2
        local.get 4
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
      local.get 4
      i32.load offset=4
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load
      local.set 1
      local.get 0
      local.get 2
      i32.store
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5162
  ;; Public source: (anonymous namespace)::SkMatrixTransformImageFilter::requiredInput(skif::Mapping const&, skif::LayerSpace<SkIRect> const&) const | src/effects/imagefilters/SkMatrixTransformImageFilter.cpp | match: exact
  (func $fn_5162 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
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
    i32.const 8
    i32.add
    local.tee 2
    local.get 1
    i32.const 40
    i32.add
    local.get 4
    i32.const 72
    i32.add
    call $fn_3328
    block  ;; label = @1
      local.get 2
      local.get 3
      local.get 4
      i32.const 48
      i32.add
      call $fn_2031
      i32.eqz
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=80
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=84
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=88
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=92
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=96
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=100
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 4
        v128.load offset=48
        v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
        i32x4.max_s
        local.get 4
        v128.load64_zero offset=56
        v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
        i32x4.min_s
        i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
        v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
        i32x4.add
        v128.store offset=48
      end
      local.get 0
      local.get 4
      v128.load offset=48
      v128.store align=4
    end
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 5163
  ;; Direct call path from pencil_image_filter_make_offset
  ;; Direct callers in the API: pencil_image_filter_make_offset
  (func $via_image_filter_make_offset_5163 (type 126) (param i32 f32 f32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i64.const 69784829952
    i64.store offset=64
    local.get 5
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 5
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 5
    i32.const 32
    i32.add
    local.tee 6
    local.get 1
    local.get 2
    call $fn_292
    local.get 5
    i32.const 0
    i32.store8 offset=12
    local.get 5
    i32.const 0
    i32.store offset=8
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 3
    i32.load
    local.set 7
    local.get 3
    i32.const 0
    i32.store
    local.get 5
    local.get 7
    i32.store offset=4
    local.get 0
    local.get 6
    local.get 5
    i32.const 8
    i32.add
    local.get 5
    i32.const 4
    i32.add
    call $fn_3313
    block  ;; label = @1
      local.get 5
      i32.load offset=4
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
      local.get 4
      i32.load8_u offset=16
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 3
      local.get 0
      i32.const 0
      i32.store
      local.get 5
      local.get 3
      i32.store offset=32
      local.get 5
      i32.const 8
      i32.add
      local.get 4
      i32.const 3
      local.get 5
      i32.const 32
      i32.add
      call $fn_784
      block  ;; label = @2
        local.get 5
        i32.load offset=32
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=8
      local.set 4
      local.get 5
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.load
      local.set 3
      local.get 0
      local.get 4
      i32.store
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 5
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
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 5164
  ;; Direct call path from pencil_image_filter_make_image
  ;; Direct callers in the API: pencil_image_filter_make_image
  (func $via_image_filter_make_image_5164 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          f32.load
          local.tee 9
          local.get 2
          f32.load offset=8
          local.tee 10
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=4
          local.tee 11
          local.get 2
          f32.load offset=12
          local.tee 12
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          f32.load
          local.get 3
          f32.load offset=8
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=4
          local.get 3
          f32.load offset=12
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.tee 6
          br_if 1 (;@2;)
        end
        local.get 0
        call $fn_1350
        br 1 (;@1;)
      end
      local.get 6
      i32.load offset=20
      local.set 7
      local.get 6
      i32.load offset=24
      local.set 8
      local.get 5
      i64.const 0
      i64.store offset=48 align=4
      local.get 5
      local.get 8
      f32.convert_i32_s
      local.tee 13
      f32.store offset=60
      local.get 5
      local.get 7
      f32.convert_i32_s
      local.tee 14
      f32.store offset=56
      block  ;; label = @2
        local.get 10
        local.get 14
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 8
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 11
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 13
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        i32.const 104
        call $allocate_or_abort_207
        local.get 1
        i32.const 0
        i32.store
        local.get 5
        i32.const 0
        i32.store16 offset=4
        local.get 5
        i32.const 0
        i32.store16 offset=64 align=1
        i32.const 0
        i32.const 0
        local.get 5
        i32.const 4
        i32.add
        call $fn_582
        local.tee 1
        local.get 6
        i32.store offset=40
        local.get 1
        i32.const 941636
        i32.store
        local.get 1
        local.get 2
        v128.load align=4
        v128.store offset=44 align=4
        local.get 1
        local.get 3
        v128.load align=4
        v128.store offset=60 align=4
        local.get 1
        local.get 4
        i64.load align=4
        i64.store offset=76 align=4
        local.get 1
        local.get 4
        v128.load offset=8 align=4
        v128.store offset=84 align=4
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      i32.const -64
      i32.sub
      local.tee 6
      local.get 2
      local.get 3
      call $via_image_filter_make_image_495
      local.get 5
      local.get 6
      i32.const 908636
      local.get 5
      i32.load8_u offset=104
      select
      local.tee 3
      v128.load offset=8 align=4
      v128.store offset=16 align=8
      local.get 5
      local.get 3
      v128.load offset=24 align=4
      v128.store offset=32 align=8
      local.get 5
      local.get 3
      i64.load align=4
      i64.store offset=8
      local.get 5
      i32.const 48
      i32.add
      local.get 2
      call $fn_329
      i32.eqz
      if  ;; label = @2
        local.get 0
        call $fn_1350
        br 1 (;@1;)
      end
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=64 align=8
      local.get 5
      i32.const 8
      i32.add
      local.get 5
      i32.const -64
      i32.sub
      local.get 5
      i32.const 48
      i32.add
      call $fn_259
      drop
      block  ;; label = @2
        local.get 5
        f32.load offset=64
        local.get 5
        f32.load offset=72
        f32.lt
        if  ;; label = @3
          local.get 5
          f32.load offset=68
          local.get 5
          f32.load offset=76
          f32.lt
          br_if 1 (;@2;)
        end
        local.get 0
        call $fn_1350
        br 1 (;@1;)
      end
      i32.const 104
      call $allocate_or_abort_207
      local.get 1
      i32.load
      local.set 3
      local.get 1
      i32.const 0
      i32.store
      local.get 5
      i32.const 0
      i32.store16 offset=6
      local.get 5
      i32.const 0
      i32.store16 offset=110 align=1
      i32.const 0
      i32.const 0
      local.get 5
      i32.const 6
      i32.add
      call $fn_582
      local.tee 1
      local.get 3
      i32.store offset=40
      local.get 1
      i32.const 941636
      i32.store
      local.get 1
      local.get 5
      v128.load offset=48 align=4
      v128.store offset=44 align=4
      local.get 1
      local.get 5
      v128.load offset=64 align=8
      v128.store offset=60 align=4
      local.get 1
      local.get 4
      i64.load align=4
      i64.store offset=76 align=4
      local.get 1
      local.get 4
      v128.load offset=8 align=4
      v128.store offset=84 align=4
      local.get 0
      local.get 1
      i32.store
    end
    local.get 5
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 5165
  ;; Direct call path from pencil_image_filter_make_displacement_map
  ;; Direct callers in the API: pencil_image_filter_make_displacement_map
  (func $via_image_filter_make_displacement_map_5165 (type 228) (param i32 i32 i32 f32 i32 i32 i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.or
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      local.get 3
      f32.sub
      local.tee 9
      local.get 9
      f32.ne
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.load
      local.set 8
      local.get 4
      i32.const 0
      i32.store
      local.get 7
      local.get 8
      i32.store offset=20
      local.get 5
      i32.load
      local.set 4
      local.get 5
      i32.const 0
      i32.store
      local.get 7
      local.get 4
      i32.store offset=24
      i32.const 56
      call $allocate_or_abort_207
      local.get 7
      i32.const 0
      i32.store16 offset=14
      local.get 7
      i32.const 0
      i32.store16 offset=28 align=1
      local.get 7
      i32.const 20
      i32.add
      i32.const 2
      local.get 7
      i32.const 14
      i32.add
      call $fn_582
      local.tee 4
      local.get 3
      f32.store offset=48
      local.get 4
      local.get 2
      i32.store offset=44
      local.get 4
      local.get 1
      i32.store offset=40
      local.get 4
      i32.const 941568
      i32.store
      local.get 0
      local.get 4
      i32.store
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=16
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store
        local.get 7
        local.get 4
        i32.store offset=28
        local.get 7
        i32.const 16
        i32.add
        local.get 6
        i32.const 3
        local.get 7
        i32.const 28
        i32.add
        call $fn_784
        block  ;; label = @3
          local.get 7
          i32.load offset=28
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
        local.get 7
        i32.load offset=16
        local.set 2
        local.get 7
        i32.const 0
        i32.store offset=16
        local.get 0
        i32.load
        local.set 1
        local.get 0
        local.get 2
        i32.store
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
        local.get 7
        i32.load offset=16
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
        local.get 7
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
      local.get 7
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
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5166
  ;; Public source: Sk2DPathEffect::onFilterPath(SkPathBuilder*, SkPath const&, SkStrokeRec*, SkRect const*, SkMatrix const&) const | src/effects/Sk2DPathEffect.cpp | match: close
  ;; Initial table slot: 3436
  (func $fn_5166 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local v128 v128 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load8_u offset=88
    local.tee 5
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 72
      i32.add
      local.tee 4
      local.get 2
      local.get 0
      i32.const 48
      i32.add
      call $fn_652
      local.get 3
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 4
      i32.load
      i32.const 60
      i32.add
      local.tee 2
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 6
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 6
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      local.get 2
      i32.const 8
      i32.add
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 6
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.replace_lane 2
      local.get 6
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 3
      f32x4.pmin
      local.tee 6
      f32x4.extract_lane 0
      i32.trunc_sat_f32_s
      i32.const -2147483520
      local.get 6
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      f32x4.gt
      local.tee 7
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      local.tee 2
      i32.store offset=56
      local.get 3
      local.get 6
      f32x4.extract_lane 2
      i32.trunc_sat_f32_s
      i32.const -2147483520
      local.get 7
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      local.tee 8
      i32.store offset=64
      local.get 3
      local.get 6
      f32x4.extract_lane 1
      i32.trunc_sat_f32_s
      i32.const -2147483520
      local.get 7
      i32x4.extract_lane 1
      i32.const 1
      i32.and
      select
      local.tee 9
      i32.store offset=60
      local.get 3
      local.get 6
      f32x4.extract_lane 3
      i32.trunc_sat_f32_s
      i32.const -2147483520
      local.get 7
      i32x4.extract_lane 3
      i32.const 1
      i32.and
      select
      local.tee 10
      i32.store offset=68
      block  ;; label = @2
        local.get 8
        i64.extend_i32_s
        local.get 2
        i64.extend_i32_s
        i64.sub
        local.tee 11
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 10
        i64.extend_i32_s
        local.get 9
        i64.extend_i32_s
        i64.sub
        local.tee 12
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 11
        local.get 12
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.const 56
        i32.add
        local.tee 8
        local.get 1
        local.get 0
        i32.load
        i32.load offset=48
        call_indirect (type 4)
        local.get 3
        i32.const 36
        i32.add
        local.tee 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 2
        i32.const -1
        i32.store offset=16
        local.get 2
        local.tee 9
        local.get 4
        local.get 3
        i32.const 8
        i32.add
        local.tee 4
        local.get 8
        call $fn_1126
        local.tee 8
        call $fn_1564
        drop
        local.get 8
        call $via_picture_recorder_finish_368
        local.get 4
        local.get 2
        call $fn_2055
        local.tee 2
        i32.load8_u offset=24
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 4
            local.get 2
            i32.load offset=20
            i32.lt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                local.get 2
                i32.load offset=8
                local.tee 8
                local.get 4
                local.get 2
                i32.load offset=16
                local.get 8
                i32.sub
                local.get 1
                local.get 0
                i32.load
                i32.load offset=60
                call_indirect (type 9)
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 2
                i32.load offset=20
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 2
            call $fn_1763
            local.get 2
            i32.load8_u offset=24
            i32.eqz
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 1
        local.get 0
        i32.load
        i32.load offset=56
        call_indirect (type 2)
        local.get 9
        call $via_picture_recorder_finish_368
      end
      local.get 3
      i32.const 72
      i32.add
      call $fn_217
      drop
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0
    local.get 5)
  ;; Function 5167
  ;; Direct call path from pencil_images_deferred_from_encoded_data
  (func $via_images_deferred_from_encoded_data_5167 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=952
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=938
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          i32.const 937
          i32.add
          local.set 7
          local.get 1
          i32.const 936
          i32.add
          local.set 8
          local.get 1
          i32.load8_u offset=937
          local.set 6
          local.get 1
          i32.load8_u offset=936
          local.set 4
          br 1 (;@2;)
        end
        local.get 1
        i32.const 937
        i32.add
        local.set 7
        local.get 1
        i32.const 936
        i32.add
        local.set 8
        local.get 1
        i32.load8_u offset=939
        local.tee 2
        i32.const 1
        i32.eq
        local.set 9
        local.get 1
        i32.load8_u offset=937
        local.set 6
        local.get 1
        i32.load8_u offset=936
        local.set 4
        local.get 2
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.const 255
        i32.and
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.const 11
        i32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          i32.const 1853340
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1853340
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1853336
          i32.const 129604
          call $fn_1210
          i32.store
          i32.const 1853340
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1853336
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.const 126552
      call $via_images_deferred_from_encoded_data_5195
      if  ;; label = @2
        block  ;; label = @3
          i32.const 1853340
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1853340
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1853336
          i32.const 129604
          call $fn_1210
          i32.store
          i32.const 1853340
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1853336
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                i32.eqz
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  local.get 3
                  i32.const 40
                  i32.add
                  local.set 2
                  i32.const 129568
                  local.set 5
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
                                            local.get 4
                                            i32.const 255
                                            i32.and
                                            i32.const 1
                                            i32.sub
                                            br_table 2 (;@18;) 11 (;@9;) 11 (;@9;) 3 (;@17;) 4 (;@16;) 5 (;@15;) 6 (;@14;) 7 (;@13;) 0 (;@20;) 8 (;@12;) 9 (;@11;) 1 (;@19;) 11 (;@9;) 11 (;@9;) 11 (;@9;) 11 (;@9;) 11 (;@9;) 11 (;@9;) 11 (;@9;) 11 (;@9;) 11 (;@9;) 10 (;@10;) 11 (;@9;)
                                          end
                                          i32.const 129688
                                          local.set 5
                                          br 1 (;@18;)
                                        end
                                        i32.const 129724
                                        local.set 5
                                      end
                                      local.get 2
                                      local.get 5
                                      v128.load align=4
                                      v128.store align=4
                                      local.get 2
                                      local.get 5
                                      i32.load offset=32
                                      i32.store offset=32
                                      local.get 2
                                      local.get 5
                                      v128.load offset=16 align=4
                                      v128.store offset=16 align=4
                                      br 9 (;@8;)
                                    end
                                    f32.const 0x1.570a3ep-1 (;=0.67;)
                                    f32.const 0x1.51eb86p-2 (;=0.33;)
                                    f32.const 0x1.ae147ap-3 (;=0.21;)
                                    f32.const 0x1.6b851ep-1 (;=0.71;)
                                    f32.const 0x1.1eb852p-3 (;=0.14;)
                                    f32.const 0x1.47ae14p-4 (;=0.08;)
                                    f32.const 0x1.3d70a4p-2 (;=0.31;)
                                    f32.const 0x1.439582p-2 (;=0.316;)
                                    local.get 2
                                    call $via_images_deferred_from_encoded_data_642
                                    i32.eqz
                                    br_if 7 (;@9;)
                                    br 8 (;@8;)
                                  end
                                  f32.const 0x1.47ae14p-1 (;=0.64;)
                                  f32.const 0x1.51eb86p-2 (;=0.33;)
                                  f32.const 0x1.28f5c2p-2 (;=0.29;)
                                  f32.const 0x1.333334p-1 (;=0.6;)
                                  f32.const 0x1.333334p-3 (;=0.15;)
                                  f32.const 0x1.eb851ep-5 (;=0.06;)
                                  f32.const 0x1.40346ep-2 (;=0.3127;)
                                  f32.const 0x1.50e56p-2 (;=0.329;)
                                  local.get 2
                                  call $via_images_deferred_from_encoded_data_642
                                  i32.eqz
                                  br_if 6 (;@9;)
                                  br 7 (;@8;)
                                end
                                f32.const 0x1.428f5cp-1 (;=0.63;)
                                f32.const 0x1.5c28f6p-2 (;=0.34;)
                                f32.const 0x1.3d70a4p-2 (;=0.31;)
                                f32.const 0x1.30a3d8p-1 (;=0.595;)
                                f32.const 0x1.3d70a4p-3 (;=0.155;)
                                f32.const 0x1.1eb852p-4 (;=0.07;)
                                f32.const 0x1.40346ep-2 (;=0.3127;)
                                f32.const 0x1.50e56p-2 (;=0.329;)
                                local.get 2
                                call $via_images_deferred_from_encoded_data_642
                                i32.eqz
                                br_if 5 (;@9;)
                                br 6 (;@8;)
                              end
                              f32.const 0x1.428f5cp-1 (;=0.63;)
                              f32.const 0x1.5c28f6p-2 (;=0.34;)
                              f32.const 0x1.3d70a4p-2 (;=0.31;)
                              f32.const 0x1.30a3d8p-1 (;=0.595;)
                              f32.const 0x1.3d70a4p-3 (;=0.155;)
                              f32.const 0x1.1eb852p-4 (;=0.07;)
                              f32.const 0x1.40346ep-2 (;=0.3127;)
                              f32.const 0x1.50e56p-2 (;=0.329;)
                              local.get 2
                              call $via_images_deferred_from_encoded_data_642
                              i32.eqz
                              br_if 4 (;@9;)
                              br 5 (;@8;)
                            end
                            f32.const 0x1.5cac08p-1 (;=0.681;)
                            f32.const 0x1.46a7fp-2 (;=0.319;)
                            f32.const 0x1.f1a9fcp-3 (;=0.243;)
                            f32.const 0x1.624dd2p-1 (;=0.692;)
                            f32.const 0x1.28f5c2p-3 (;=0.145;)
                            f32.const 0x1.916872p-5 (;=0.049;)
                            f32.const 0x1.3d70a4p-2 (;=0.31;)
                            f32.const 0x1.439582p-2 (;=0.316;)
                            local.get 2
                            call $via_images_deferred_from_encoded_data_642
                            i32.eqz
                            br_if 3 (;@9;)
                            br 4 (;@8;)
                          end
                          f32.const 0x1p+0 (;=1;)
                          f32.const 0x0p+0 (;=0;)
                          f32.const 0x0p+0 (;=0;)
                          f32.const 0x1p+0 (;=1;)
                          f32.const 0x0p+0 (;=0;)
                          f32.const 0x0p+0 (;=0;)
                          f32.const 0x1.555556p-2 (;=0.333333;)
                          f32.const 0x1.555556p-2 (;=0.333333;)
                          local.get 2
                          call $via_images_deferred_from_encoded_data_642
                          i32.eqz
                          br_if 2 (;@9;)
                          br 3 (;@8;)
                        end
                        f32.const 0x1.5c28f6p-1 (;=0.68;)
                        f32.const 0x1.47ae14p-2 (;=0.32;)
                        f32.const 0x1.0f5c28p-2 (;=0.265;)
                        f32.const 0x1.6147aep-1 (;=0.69;)
                        f32.const 0x1.333334p-3 (;=0.15;)
                        f32.const 0x1.eb851ep-5 (;=0.06;)
                        f32.const 0x1.418938p-2 (;=0.314;)
                        f32.const 0x1.676c8cp-2 (;=0.351;)
                        local.get 2
                        call $via_images_deferred_from_encoded_data_642
                        i32.eqz
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      f32.const 0x1.428f5cp-1 (;=0.63;)
                      f32.const 0x1.5c28f6p-2 (;=0.34;)
                      f32.const 0x1.2e147ap-2 (;=0.295;)
                      f32.const 0x1.35c29p-1 (;=0.605;)
                      f32.const 0x1.3d70a4p-3 (;=0.155;)
                      f32.const 0x1.3b645ap-4 (;=0.077;)
                      f32.const 0x1.40346ep-2 (;=0.3127;)
                      f32.const 0x1.50e56p-2 (;=0.329;)
                      local.get 2
                      call $via_images_deferred_from_encoded_data_642
                      i32.eqz
                      br_if 0 (;@9;)
                      br 1 (;@8;)
                    end
                    i32.const 0
                    br 1 (;@7;)
                  end
                  i32.const 1
                end
                br_if 1 (;@5;)
                local.get 8
                i32.load8_u
                i32.const 2
                i32.eq
                br_if 0 (;@6;)
                local.get 0
                i32.const 0
                i32.store
                br 5 (;@1;)
              end
              block  ;; label = @6
                local.get 1
                i32.load8_u offset=949
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  v128.load offset=132 align=4
                  v128.store offset=56 align=8
                  local.get 3
                  local.get 1
                  i32.load offset=148
                  i32.store offset=72
                  local.get 3
                  local.get 1
                  v128.load offset=116 align=4
                  v128.store offset=40 align=8
                  local.get 3
                  i32.const 40
                  i32.add
                  local.get 3
                  call $fn_1502
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.const 0
                i32.store
                br 5 (;@1;)
              end
              local.get 9
              i32.eqz
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              local.tee 2
              i32.const 255
              i32.and
              local.tee 4
              i32.const 18
              i32.ge_u
              br_if 0 (;@5;)
              i32.const 259321
              local.get 4
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const 255
              i32.and
              i32.const 2
              i32.shl
              i32.const 909464
              i32.add
              i32.load
              i32.const 4
              i32.add
              local.set 4
              br 2 (;@3;)
            end
            local.get 7
            i32.load8_u
            i32.const 2
            i32.eq
            br_if 0 (;@4;)
            local.get 0
            i32.const 0
            i32.store
            br 3 (;@1;)
          end
          local.get 1
          i32.load8_u offset=948
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 1
            i32.load offset=20
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=52
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=84
            br_if 0 (;@4;)
            local.get 1
            i32.const 24
            i32.add
            local.tee 4
            local.get 1
            i32.const 56
            i32.add
            i32.const 28
            call $fn_219
            br_if 0 (;@4;)
            local.get 4
            local.get 1
            i32.const 88
            i32.add
            i32.const 28
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 2
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=948
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 20
            i32.add
            i32.const 128464
            call $via_images_deferred_from_encoded_data_3330
            f32.const 0x1p-9 (;=0.00195312;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 52
            i32.add
            i32.const 128464
            call $via_images_deferred_from_encoded_data_3330
            f32.const 0x1p-9 (;=0.00195312;)
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 84
            i32.add
            i32.const 128464
            call $via_images_deferred_from_encoded_data_3330
            f32.const 0x1p-9 (;=0.00195312;)
            f32.lt
            local.set 2
          end
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          i32.const 129604
          local.set 4
        end
        local.get 3
        local.get 4
        i32.load offset=24
        i32.store offset=24
        local.get 3
        local.get 4
        i64.load offset=16 align=4
        i64.store offset=16
        local.get 3
        local.get 4
        v128.load align=4
        v128.store align=8
        local.get 0
        local.get 3
        local.get 3
        i32.const 40
        i32.add
        call $fn_509
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 5168
  ;; Public source: SkDiscretePathEffectImpl::flatten(SkWriteBuffer&) const | src/effects/SkDiscretePathEffect.cpp | match: exact
  ;; Initial table slot: 3419, 3458
  (func $fn_5168 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    f32.load offset=8
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=12
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=16
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2))
  ;; Function 5169
  ;; Direct call path from pencil_path_effect_make_discrete
  ;; Direct callers in the API: pencil_path_effect_make_discrete
  (func $via_path_effect_make_discrete_5169 (type 146) (param i32 f32 f32 i32)
    (local i32 f32)
    block  ;; label = @1
      local.get 1
      local.get 1
      f32.sub
      local.get 2
      f32.mul
      local.tee 5
      local.get 5
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      br_if 0 (;@1;)
      i32.const 20
      call $allocate_or_abort_207
      local.tee 4
      local.get 3
      i32.store offset=16
      local.get 4
      local.get 2
      f32.store offset=12
      local.get 4
      local.get 1
      f32.store offset=8
      local.get 4
      i32.const 1
      i32.store offset=4
      local.get 4
      i32.const 941108
      i32.store
    end
    local.get 0
    local.get 4
    i32.store)
  ;; Function 5170
  (func $fn_5170 (type 2) (param i32 i32)
    local.get 1
    i32.const 12
    i32.add
    i32.const 129660
    i32.const 28
    call $fn_219
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
      local.get 0
      local.get 1
      i32.store
      return
    end
    local.get 0
    i32.const 129660
    local.get 1
    i32.const 40
    i32.add
    call $fn_509)
  ;; Function 5171
  ;; Public source: SkColorSpace::gamutTransformTo(SkColorSpace const*, skcms_Matrix3x3*) const | src/core/SkColorSpace.cpp | match: likely
  (func $fn_5171 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.atomic.load8_u offset=140
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=140
        br_if 0 (;@2;)
        local.get 1
        i32.const 40
        i32.add
        local.get 1
        i32.const 104
        i32.add
        local.tee 4
        call $fn_1502
        i32.eqz
        if  ;; label = @3
          i32.const 126668
          local.get 4
          call $fn_1502
          drop
        end
        local.get 1
        i32.const 12
        i32.add
        local.get 1
        i32.const 76
        i32.add
        call $fn_912
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 128464
          v128.load align=4
          v128.store offset=76 align=4
          local.get 1
          i32.const 128488
          i32.load
          i32.store offset=100
          local.get 1
          i32.const 128480
          i64.load align=4
          i64.store offset=92 align=4
        end
        local.get 1
        i32.const 2
        i32.atomic.store8 offset=140
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        i32.atomic.load8_u offset=140
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    i32.const 104
    i32.add
    local.get 0
    i32.const 40
    i32.add
    call $fn_2490
    local.get 2
    local.get 3
    i32.load offset=44
    i32.store offset=32
    local.get 2
    local.get 3
    v128.load offset=28 align=4
    v128.store offset=16 align=4
    local.get 2
    local.get 3
    v128.load offset=12 align=4
    v128.store align=4
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5172
  ;; Public source: (anonymous namespace)::SkLightingImageFilter::LegacyDeserializeLight(SkReadBuffer&) | src/effects/imagefilters/SkLightingImageFilter.cpp | match: exact
  (func $fn_5172 (type 2) (param i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 i32 i32)
    local.get 1
    call $fn_269
    local.tee 11
    i32.const 3
    i32.ge_u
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
    local.get 1
    i32.load8_u offset=97
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i64.const 0
      i64.store offset=32 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      return
    end
    local.get 1
    call $fn_293
    i32.trunc_sat_f32_u
    i32.const 16
    i32.shl
    local.get 1
    call $fn_293
    i32.trunc_sat_f32_u
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    call $fn_293
    i32.trunc_sat_f32_u
    i32.or
    i32.const -16777216
    i32.or
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 11
            br_table 3 (;@1;) 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 1
          call $fn_293
          local.set 2
          local.get 1
          call $fn_293
          local.set 3
          local.get 0
          local.get 1
          call $fn_293
          f32.store offset=16
          local.get 0
          local.get 3
          f32.store offset=12
          local.get 0
          local.get 2
          f32.store offset=8
          local.get 0
          local.get 10
          i32.store offset=4
          local.get 0
          i32.const 1
          i32.store
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=20 align=4
          local.get 0
          i32.const 0
          i32.store offset=36
          return
        end
        local.get 1
        call $fn_293
        local.set 2
        local.get 1
        call $fn_293
        local.set 3
        local.get 1
        call $fn_293
        local.set 4
        local.get 1
        call $fn_293
        local.set 5
        local.get 1
        call $fn_293
        local.set 6
        local.get 1
        call $fn_293
        local.set 7
        local.get 1
        call $fn_293
        local.set 8
        local.get 1
        call $fn_293
        local.set 9
        local.get 1
        call $fn_293
        drop
        local.get 1
        call $fn_293
        drop
        local.get 1
        call $fn_293
        drop
        local.get 1
        call $fn_293
        drop
        local.get 1
        call $fn_293
        drop
        local.get 0
        local.get 9
        f32.store offset=36
        local.get 0
        local.get 8
        f32.store offset=32
        local.get 0
        local.get 7
        local.get 4
        f32.sub
        f32.store offset=28
        local.get 0
        local.get 6
        local.get 3
        f32.sub
        f32.store offset=24
        local.get 0
        local.get 5
        local.get 2
        f32.sub
        f32.store offset=20
        local.get 0
        local.get 4
        f32.store offset=16
        local.get 0
        local.get 3
        f32.store offset=12
        local.get 0
        local.get 2
        f32.store offset=8
        local.get 0
        local.get 10
        i32.store offset=4
        local.get 0
        i32.const 2
        i32.store
        return
      end
      unreachable
    end
    local.get 1
    call $fn_293
    local.set 2
    local.get 1
    call $fn_293
    local.set 3
    local.get 1
    call $fn_293
    local.set 4
    local.get 0
    i64.const 0
    i64.store offset=32 align=4
    local.get 0
    local.get 4
    f32.store offset=28
    local.get 0
    local.get 3
    f32.store offset=24
    local.get 0
    local.get 2
    f32.store offset=20
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    local.get 10
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 5173
  (func $fn_5173 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load
    local.set 4
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 0
    local.get 1
    i32.const 3
    local.get 3
    i32.const 12
    i32.add
    call $fn_784
    block  ;; label = @1
      local.get 3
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5174
  ;; Initial table slot: 3337, 3349
  (func $fn_5174 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=16
    local.get 0
    i32.const 0
    i32.store8)
  ;; Function 5175
  (func $fn_5175 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 11
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
        local.get 2
        br_if 0 (;@2;)
        local.get 3
        br_if 0 (;@2;)
        local.get 4
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 11
      i32.const 32
      i32.add
      local.tee 5
      i32.const 0
      i32.store offset=8
      local.get 5
      i64.const 0
      i64.store align=4
      local.get 5
      i64.const 0
      i64.store offset=16 align=4
      local.get 5
      i32.const 0
      i32.store offset=12
      local.get 5
      i64.const 0
      i64.store offset=24 align=4
      local.get 5
      local.set 10
      local.get 11
      i32.const 12
      i32.add
      local.tee 5
      i64.const 8589934593
      i64.store offset=4 align=4
      local.get 5
      i32.const 0
      i32.store
      local.get 5
      i64.const 17179869440
      i64.store offset=12 align=4
      local.get 5
      i32.load offset=4
      local.tee 6
      i32.const 30
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 10
      local.get 5
      local.get 11
      i64.load32_s offset=24
      local.get 6
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i64.load32_s
      i64.mul
      local.tee 14
      i32.wrap_i64
      i32.const 0
      local.get 14
      i64.const 2147483648
      i64.lt_u
      select
      call $via_image_encode_to_bytes_623
      local.get 5
      call $fn_211
      drop
      if  ;; label = @2
        local.get 10
        i32.load offset=4
        local.tee 5
        local.get 10
        i32.load offset=8
        local.tee 7
        i32.add
        local.set 6
        local.get 5
        local.get 7
        i32.const 3
        i32.mul
        local.tee 12
        i32.add
        local.set 8
        local.get 5
        local.get 7
        i32.const 1
        i32.shl
        local.tee 13
        i32.add
        local.set 9
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 5
              local.get 7
              i32.add
              local.get 1
              local.get 7
              i32.add
              i32.load8_u
              i32.store8
              local.get 6
              local.get 7
              i32.add
              local.get 2
              if (result i32)  ;; label = @6
                local.get 2
                local.get 7
                i32.add
                i32.load8_u
              else
                local.get 7
              end
              i32.store8
              local.get 7
              local.get 9
              i32.add
              local.get 3
              if (result i32)  ;; label = @6
                local.get 3
                local.get 7
                i32.add
                i32.load8_u
              else
                local.get 7
              end
              i32.store8
              local.get 7
              local.get 8
              i32.add
              local.get 4
              if (result i32)  ;; label = @6
                local.get 4
                local.get 7
                i32.add
                i32.load8_u
              else
                local.get 7
              end
              i32.store8
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              i32.const 256
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 2
          if  ;; label = @4
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 5
              local.get 7
              i32.add
              local.get 7
              i32.store8
              local.get 6
              local.get 7
              i32.add
              local.get 2
              local.get 7
              i32.add
              i32.load8_u
              i32.store8
              local.get 7
              local.get 9
              i32.add
              local.get 3
              if (result i32)  ;; label = @6
                local.get 3
                local.get 7
                i32.add
                i32.load8_u
              else
                local.get 7
              end
              i32.store8
              local.get 7
              local.get 8
              i32.add
              local.get 4
              if (result i32)  ;; label = @6
                local.get 4
                local.get 7
                i32.add
                i32.load8_u
              else
                local.get 7
              end
              i32.store8
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              i32.const 256
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 7
          i32.const 16
          i32.lt_u
          local.get 13
          i32.const 16
          i32.lt_u
          i32.or
          local.get 12
          i32.const 16
          i32.lt_u
          i32.or
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 1
                local.get 3
                local.get 5
                i32.sub
                i32.const 16
                i32.lt_u
                i32.or
                local.set 1
                local.get 4
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  local.get 6
                  i32.sub
                  i32.const 16
                  i32.lt_u
                  local.get 9
                  local.get 3
                  i32.sub
                  i32.const 16
                  i32.lt_u
                  i32.or
                  local.get 8
                  local.get 3
                  i32.sub
                  i32.const 16
                  i32.lt_u
                  i32.or
                  local.get 1
                  i32.or
                  if  ;; label = @8
                    i32.const 0
                    local.set 7
                    loop  ;; label = @9
                      local.get 5
                      local.get 7
                      i32.add
                      local.get 7
                      i32.store8
                      local.get 6
                      local.get 7
                      i32.add
                      local.get 7
                      i32.store8
                      local.get 7
                      local.get 9
                      i32.add
                      local.get 3
                      local.get 7
                      i32.add
                      i32.load8_u
                      i32.store8
                      local.get 7
                      local.get 8
                      i32.add
                      local.get 7
                      i32.store8
                      local.get 5
                      local.get 7
                      i32.const 1
                      i32.or
                      local.tee 1
                      i32.add
                      local.get 1
                      i32.store8
                      local.get 1
                      local.get 6
                      i32.add
                      local.get 1
                      i32.store8
                      local.get 1
                      local.get 9
                      i32.add
                      local.get 1
                      local.get 3
                      i32.add
                      i32.load8_u
                      i32.store8
                      local.get 1
                      local.get 8
                      i32.add
                      local.get 1
                      i32.store8
                      local.get 7
                      i32.const 2
                      i32.add
                      local.tee 7
                      i32.const 256
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 5 (;@3;)
                  end
                  local.get 5
                  v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                  v128.store align=1
                  local.get 6
                  v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                  v128.store align=1
                  local.get 9
                  local.get 3
                  v128.load align=1
                  v128.store align=1
                  local.get 8
                  v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                  v128.store align=1
                  local.get 5
                  v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                  v128.store offset=16 align=1
                  local.get 6
                  v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                  v128.store offset=16 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=16 align=1
                  v128.store offset=16 align=1
                  local.get 8
                  v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                  v128.store offset=16 align=1
                  local.get 5
                  v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                  v128.store offset=32 align=1
                  local.get 6
                  v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                  v128.store offset=32 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=32 align=1
                  v128.store offset=32 align=1
                  local.get 8
                  v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                  v128.store offset=32 align=1
                  local.get 5
                  v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                  v128.store offset=48 align=1
                  local.get 6
                  v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                  v128.store offset=48 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=48 align=1
                  v128.store offset=48 align=1
                  local.get 8
                  v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                  v128.store offset=48 align=1
                  local.get 5
                  v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                  v128.store offset=64 align=1
                  local.get 6
                  v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                  v128.store offset=64 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=64 align=1
                  v128.store offset=64 align=1
                  local.get 8
                  v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                  v128.store offset=64 align=1
                  local.get 5
                  v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                  v128.store offset=80 align=1
                  local.get 6
                  v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                  v128.store offset=80 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=80 align=1
                  v128.store offset=80 align=1
                  local.get 8
                  v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                  v128.store offset=80 align=1
                  local.get 5
                  v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                  v128.store offset=96 align=1
                  local.get 6
                  v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                  v128.store offset=96 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=96 align=1
                  v128.store offset=96 align=1
                  local.get 8
                  v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                  v128.store offset=96 align=1
                  local.get 5
                  v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                  v128.store offset=112 align=1
                  local.get 6
                  v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                  v128.store offset=112 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=112 align=1
                  v128.store offset=112 align=1
                  local.get 8
                  v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                  v128.store offset=112 align=1
                  local.get 5
                  v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                  v128.store offset=128 align=1
                  local.get 6
                  v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                  v128.store offset=128 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=128 align=1
                  v128.store offset=128 align=1
                  local.get 8
                  v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                  v128.store offset=128 align=1
                  local.get 5
                  v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                  v128.store offset=144 align=1
                  local.get 6
                  v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                  v128.store offset=144 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=144 align=1
                  v128.store offset=144 align=1
                  local.get 8
                  v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                  v128.store offset=144 align=1
                  local.get 5
                  v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                  v128.store offset=160 align=1
                  local.get 6
                  v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                  v128.store offset=160 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=160 align=1
                  v128.store offset=160 align=1
                  local.get 8
                  v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                  v128.store offset=160 align=1
                  local.get 5
                  v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                  v128.store offset=176 align=1
                  local.get 6
                  v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                  v128.store offset=176 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=176 align=1
                  v128.store offset=176 align=1
                  local.get 8
                  v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                  v128.store offset=176 align=1
                  local.get 5
                  v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                  v128.store offset=192 align=1
                  local.get 6
                  v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                  v128.store offset=192 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=192 align=1
                  v128.store offset=192 align=1
                  local.get 8
                  v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                  v128.store offset=192 align=1
                  local.get 5
                  v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                  v128.store offset=208 align=1
                  local.get 6
                  v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                  v128.store offset=208 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=208 align=1
                  v128.store offset=208 align=1
                  local.get 8
                  v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                  v128.store offset=208 align=1
                  local.get 5
                  v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                  v128.store offset=224 align=1
                  local.get 6
                  v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                  v128.store offset=224 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=224 align=1
                  v128.store offset=224 align=1
                  local.get 8
                  v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                  v128.store offset=224 align=1
                  local.get 5
                  v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                  v128.store offset=240 align=1
                  local.get 6
                  v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                  v128.store offset=240 align=1
                  local.get 9
                  local.get 3
                  v128.load offset=240 align=1
                  v128.store offset=240 align=1
                  local.get 8
                  v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                  v128.store offset=240 align=1
                  br 4 (;@3;)
                end
                local.get 4
                local.get 5
                i32.sub
                i32.const 16
                i32.lt_u
                local.get 3
                local.get 6
                i32.sub
                i32.const 16
                i32.lt_u
                i32.or
                local.get 4
                local.get 6
                i32.sub
                i32.const 16
                i32.lt_u
                i32.or
                local.get 9
                local.get 3
                i32.sub
                i32.const 16
                i32.lt_u
                i32.or
                local.get 4
                local.get 9
                i32.sub
                i32.const 16
                i32.lt_u
                i32.or
                local.get 8
                local.get 3
                i32.sub
                i32.const 16
                i32.lt_u
                i32.or
                local.get 8
                local.get 4
                i32.sub
                i32.const 16
                i32.lt_u
                i32.or
                local.get 1
                i32.or
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 5
                  local.get 7
                  i32.add
                  local.get 7
                  i32.store8
                  local.get 6
                  local.get 7
                  i32.add
                  local.get 7
                  i32.store8
                  local.get 7
                  local.get 9
                  i32.add
                  local.get 3
                  local.get 7
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 7
                  local.get 8
                  i32.add
                  local.get 4
                  local.get 7
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 5
                  local.get 7
                  i32.const 1
                  i32.or
                  local.tee 1
                  i32.add
                  local.get 1
                  i32.store8
                  local.get 1
                  local.get 6
                  i32.add
                  local.get 1
                  i32.store8
                  local.get 1
                  local.get 9
                  i32.add
                  local.get 1
                  local.get 3
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 1
                  local.get 8
                  i32.add
                  local.get 1
                  local.get 4
                  i32.add
                  i32.load8_u
                  i32.store8
                  local.get 7
                  i32.const 2
                  i32.add
                  local.tee 7
                  i32.const 256
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              local.get 4
              i32.eqz
              if  ;; label = @6
                local.get 1
                if  ;; label = @7
                  i32.const 0
                  local.set 7
                  loop  ;; label = @8
                    local.get 5
                    local.get 7
                    i32.add
                    local.get 7
                    i32.store8
                    local.get 6
                    local.get 7
                    i32.add
                    local.get 7
                    i32.store8
                    local.get 7
                    local.get 9
                    i32.add
                    local.get 7
                    i32.store8
                    local.get 7
                    local.get 8
                    i32.add
                    local.get 7
                    i32.store8
                    local.get 5
                    local.get 7
                    i32.const 1
                    i32.or
                    local.tee 1
                    i32.add
                    local.get 1
                    i32.store8
                    local.get 1
                    local.get 6
                    i32.add
                    local.get 1
                    i32.store8
                    local.get 1
                    local.get 9
                    i32.add
                    local.get 1
                    i32.store8
                    local.get 1
                    local.get 8
                    i32.add
                    local.get 1
                    i32.store8
                    local.get 7
                    i32.const 2
                    i32.add
                    local.tee 7
                    i32.const 256
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                local.get 5
                v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                v128.store align=1
                local.get 6
                v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                v128.store align=1
                local.get 9
                v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                v128.store align=1
                local.get 8
                v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
                v128.store align=1
                local.get 5
                v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                v128.store offset=16 align=1
                local.get 6
                v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                v128.store offset=16 align=1
                local.get 9
                v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                v128.store offset=16 align=1
                local.get 8
                v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
                v128.store offset=16 align=1
                local.get 5
                v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                v128.store offset=32 align=1
                local.get 6
                v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                v128.store offset=32 align=1
                local.get 9
                v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                v128.store offset=32 align=1
                local.get 8
                v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
                v128.store offset=32 align=1
                local.get 5
                v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                v128.store offset=48 align=1
                local.get 6
                v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                v128.store offset=48 align=1
                local.get 9
                v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                v128.store offset=48 align=1
                local.get 8
                v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
                v128.store offset=48 align=1
                local.get 5
                v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                v128.store offset=64 align=1
                local.get 6
                v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                v128.store offset=64 align=1
                local.get 9
                v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                v128.store offset=64 align=1
                local.get 8
                v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
                v128.store offset=64 align=1
                local.get 5
                v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                v128.store offset=80 align=1
                local.get 6
                v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                v128.store offset=80 align=1
                local.get 9
                v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                v128.store offset=80 align=1
                local.get 8
                v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
                v128.store offset=80 align=1
                local.get 5
                v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                v128.store offset=96 align=1
                local.get 6
                v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                v128.store offset=96 align=1
                local.get 9
                v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                v128.store offset=96 align=1
                local.get 8
                v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
                v128.store offset=96 align=1
                local.get 5
                v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                v128.store offset=112 align=1
                local.get 6
                v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                v128.store offset=112 align=1
                local.get 9
                v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                v128.store offset=112 align=1
                local.get 8
                v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
                v128.store offset=112 align=1
                local.get 5
                v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                v128.store offset=128 align=1
                local.get 6
                v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                v128.store offset=128 align=1
                local.get 9
                v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                v128.store offset=128 align=1
                local.get 8
                v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
                v128.store offset=128 align=1
                local.get 5
                v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                v128.store offset=144 align=1
                local.get 6
                v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                v128.store offset=144 align=1
                local.get 9
                v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                v128.store offset=144 align=1
                local.get 8
                v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
                v128.store offset=144 align=1
                local.get 5
                v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                v128.store offset=160 align=1
                local.get 6
                v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                v128.store offset=160 align=1
                local.get 9
                v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                v128.store offset=160 align=1
                local.get 8
                v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
                v128.store offset=160 align=1
                local.get 5
                v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                v128.store offset=176 align=1
                local.get 6
                v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                v128.store offset=176 align=1
                local.get 9
                v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                v128.store offset=176 align=1
                local.get 8
                v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
                v128.store offset=176 align=1
                local.get 5
                v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                v128.store offset=192 align=1
                local.get 6
                v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                v128.store offset=192 align=1
                local.get 9
                v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                v128.store offset=192 align=1
                local.get 8
                v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
                v128.store offset=192 align=1
                local.get 5
                v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                v128.store offset=208 align=1
                local.get 6
                v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                v128.store offset=208 align=1
                local.get 9
                v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                v128.store offset=208 align=1
                local.get 8
                v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
                v128.store offset=208 align=1
                local.get 5
                v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                v128.store offset=224 align=1
                local.get 6
                v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                v128.store offset=224 align=1
                local.get 9
                v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                v128.store offset=224 align=1
                local.get 8
                v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
                v128.store offset=224 align=1
                local.get 5
                v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                v128.store offset=240 align=1
                local.get 6
                v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                v128.store offset=240 align=1
                local.get 9
                v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                v128.store offset=240 align=1
                local.get 8
                v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
                v128.store offset=240 align=1
                br 3 (;@3;)
              end
              local.get 4
              local.get 5
              i32.sub
              i32.const 16
              i32.lt_u
              local.get 4
              local.get 6
              i32.sub
              i32.const 16
              i32.lt_u
              i32.or
              local.get 4
              local.get 9
              i32.sub
              i32.const 16
              i32.lt_u
              i32.or
              local.get 8
              local.get 4
              i32.sub
              i32.const 16
              i32.lt_u
              i32.or
              local.get 1
              i32.or
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 5
                local.get 7
                i32.add
                local.get 7
                i32.store8
                local.get 6
                local.get 7
                i32.add
                local.get 7
                i32.store8
                local.get 7
                local.get 9
                i32.add
                local.get 7
                i32.store8
                local.get 7
                local.get 8
                i32.add
                local.get 4
                local.get 7
                i32.add
                i32.load8_u
                i32.store8
                local.get 5
                local.get 7
                i32.const 1
                i32.or
                local.tee 1
                i32.add
                local.get 1
                i32.store8
                local.get 1
                local.get 6
                i32.add
                local.get 1
                i32.store8
                local.get 1
                local.get 9
                i32.add
                local.get 1
                i32.store8
                local.get 1
                local.get 8
                i32.add
                local.get 1
                local.get 4
                i32.add
                i32.load8_u
                i32.store8
                local.get 7
                i32.const 2
                i32.add
                local.tee 7
                i32.const 256
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 5
            v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
            v128.store align=1
            local.get 6
            v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
            v128.store align=1
            local.get 9
            local.get 3
            v128.load align=1
            v128.store align=1
            local.get 8
            local.get 4
            v128.load align=1
            v128.store align=1
            local.get 5
            v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
            v128.store offset=16 align=1
            local.get 6
            v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
            v128.store offset=16 align=1
            local.get 9
            local.get 3
            v128.load offset=16 align=1
            v128.store offset=16 align=1
            local.get 8
            local.get 4
            v128.load offset=16 align=1
            v128.store offset=16 align=1
            local.get 5
            v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
            v128.store offset=32 align=1
            local.get 6
            v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
            v128.store offset=32 align=1
            local.get 9
            local.get 3
            v128.load offset=32 align=1
            v128.store offset=32 align=1
            local.get 8
            local.get 4
            v128.load offset=32 align=1
            v128.store offset=32 align=1
            local.get 5
            v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
            v128.store offset=48 align=1
            local.get 6
            v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
            v128.store offset=48 align=1
            local.get 9
            local.get 3
            v128.load offset=48 align=1
            v128.store offset=48 align=1
            local.get 8
            local.get 4
            v128.load offset=48 align=1
            v128.store offset=48 align=1
            local.get 5
            v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
            v128.store offset=64 align=1
            local.get 6
            v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
            v128.store offset=64 align=1
            local.get 9
            local.get 3
            v128.load offset=64 align=1
            v128.store offset=64 align=1
            local.get 8
            local.get 4
            v128.load offset=64 align=1
            v128.store offset=64 align=1
            local.get 5
            v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
            v128.store offset=80 align=1
            local.get 6
            v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
            v128.store offset=80 align=1
            local.get 9
            local.get 3
            v128.load offset=80 align=1
            v128.store offset=80 align=1
            local.get 8
            local.get 4
            v128.load offset=80 align=1
            v128.store offset=80 align=1
            local.get 5
            v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
            v128.store offset=96 align=1
            local.get 6
            v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
            v128.store offset=96 align=1
            local.get 9
            local.get 3
            v128.load offset=96 align=1
            v128.store offset=96 align=1
            local.get 8
            local.get 4
            v128.load offset=96 align=1
            v128.store offset=96 align=1
            local.get 5
            v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
            v128.store offset=112 align=1
            local.get 6
            v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
            v128.store offset=112 align=1
            local.get 9
            local.get 3
            v128.load offset=112 align=1
            v128.store offset=112 align=1
            local.get 8
            local.get 4
            v128.load offset=112 align=1
            v128.store offset=112 align=1
            local.get 5
            v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
            v128.store offset=128 align=1
            local.get 6
            v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
            v128.store offset=128 align=1
            local.get 9
            local.get 3
            v128.load offset=128 align=1
            v128.store offset=128 align=1
            local.get 8
            local.get 4
            v128.load offset=128 align=1
            v128.store offset=128 align=1
            local.get 5
            v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
            v128.store offset=144 align=1
            local.get 6
            v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
            v128.store offset=144 align=1
            local.get 9
            local.get 3
            v128.load offset=144 align=1
            v128.store offset=144 align=1
            local.get 8
            local.get 4
            v128.load offset=144 align=1
            v128.store offset=144 align=1
            local.get 5
            v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
            v128.store offset=160 align=1
            local.get 6
            v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
            v128.store offset=160 align=1
            local.get 9
            local.get 3
            v128.load offset=160 align=1
            v128.store offset=160 align=1
            local.get 8
            local.get 4
            v128.load offset=160 align=1
            v128.store offset=160 align=1
            local.get 5
            v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
            v128.store offset=176 align=1
            local.get 6
            v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
            v128.store offset=176 align=1
            local.get 9
            local.get 3
            v128.load offset=176 align=1
            v128.store offset=176 align=1
            local.get 8
            local.get 4
            v128.load offset=176 align=1
            v128.store offset=176 align=1
            local.get 5
            v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
            v128.store offset=192 align=1
            local.get 6
            v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
            v128.store offset=192 align=1
            local.get 9
            local.get 3
            v128.load offset=192 align=1
            v128.store offset=192 align=1
            local.get 8
            local.get 4
            v128.load offset=192 align=1
            v128.store offset=192 align=1
            local.get 5
            v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
            v128.store offset=208 align=1
            local.get 6
            v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
            v128.store offset=208 align=1
            local.get 9
            local.get 3
            v128.load offset=208 align=1
            v128.store offset=208 align=1
            local.get 8
            local.get 4
            v128.load offset=208 align=1
            v128.store offset=208 align=1
            local.get 5
            v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
            v128.store offset=224 align=1
            local.get 6
            v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
            v128.store offset=224 align=1
            local.get 9
            local.get 3
            v128.load offset=224 align=1
            v128.store offset=224 align=1
            local.get 8
            local.get 4
            v128.load offset=224 align=1
            v128.store offset=224 align=1
            local.get 5
            v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
            v128.store offset=240 align=1
            local.get 6
            v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
            v128.store offset=240 align=1
            local.get 9
            local.get 3
            v128.load offset=240 align=1
            v128.store offset=240 align=1
            local.get 8
            local.get 4
            v128.load offset=240 align=1
            v128.store offset=240 align=1
            br 1 (;@3;)
          end
          local.get 5
          v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
          v128.store align=1
          local.get 6
          v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
          v128.store align=1
          local.get 9
          v128.const i32x4 0x03020100 0x07060504 0x0b0a0908 0x0f0e0d0c
          v128.store align=1
          local.get 8
          local.get 4
          v128.load align=1
          v128.store align=1
          local.get 5
          v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
          v128.store offset=16 align=1
          local.get 6
          v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
          v128.store offset=16 align=1
          local.get 9
          v128.const i32x4 0x13121110 0x17161514 0x1b1a1918 0x1f1e1d1c
          v128.store offset=16 align=1
          local.get 8
          local.get 4
          v128.load offset=16 align=1
          v128.store offset=16 align=1
          local.get 5
          v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
          v128.store offset=32 align=1
          local.get 6
          v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
          v128.store offset=32 align=1
          local.get 9
          v128.const i32x4 0x23222120 0x27262524 0x2b2a2928 0x2f2e2d2c
          v128.store offset=32 align=1
          local.get 8
          local.get 4
          v128.load offset=32 align=1
          v128.store offset=32 align=1
          local.get 5
          v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
          v128.store offset=48 align=1
          local.get 6
          v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
          v128.store offset=48 align=1
          local.get 9
          v128.const i32x4 0x33323130 0x37363534 0x3b3a3938 0x3f3e3d3c
          v128.store offset=48 align=1
          local.get 8
          local.get 4
          v128.load offset=48 align=1
          v128.store offset=48 align=1
          local.get 5
          v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
          v128.store offset=64 align=1
          local.get 6
          v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
          v128.store offset=64 align=1
          local.get 9
          v128.const i32x4 0x43424140 0x47464544 0x4b4a4948 0x4f4e4d4c
          v128.store offset=64 align=1
          local.get 8
          local.get 4
          v128.load offset=64 align=1
          v128.store offset=64 align=1
          local.get 5
          v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
          v128.store offset=80 align=1
          local.get 6
          v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
          v128.store offset=80 align=1
          local.get 9
          v128.const i32x4 0x53525150 0x57565554 0x5b5a5958 0x5f5e5d5c
          v128.store offset=80 align=1
          local.get 8
          local.get 4
          v128.load offset=80 align=1
          v128.store offset=80 align=1
          local.get 5
          v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
          v128.store offset=96 align=1
          local.get 6
          v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
          v128.store offset=96 align=1
          local.get 9
          v128.const i32x4 0x63626160 0x67666564 0x6b6a6968 0x6f6e6d6c
          v128.store offset=96 align=1
          local.get 8
          local.get 4
          v128.load offset=96 align=1
          v128.store offset=96 align=1
          local.get 5
          v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
          v128.store offset=112 align=1
          local.get 6
          v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
          v128.store offset=112 align=1
          local.get 9
          v128.const i32x4 0x73727170 0x77767574 0x7b7a7978 0x7f7e7d7c
          v128.store offset=112 align=1
          local.get 8
          local.get 4
          v128.load offset=112 align=1
          v128.store offset=112 align=1
          local.get 5
          v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
          v128.store offset=128 align=1
          local.get 6
          v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
          v128.store offset=128 align=1
          local.get 9
          v128.const i32x4 0x83828180 0x87868584 0x8b8a8988 0x8f8e8d8c
          v128.store offset=128 align=1
          local.get 8
          local.get 4
          v128.load offset=128 align=1
          v128.store offset=128 align=1
          local.get 5
          v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
          v128.store offset=144 align=1
          local.get 6
          v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
          v128.store offset=144 align=1
          local.get 9
          v128.const i32x4 0x93929190 0x97969594 0x9b9a9998 0x9f9e9d9c
          v128.store offset=144 align=1
          local.get 8
          local.get 4
          v128.load offset=144 align=1
          v128.store offset=144 align=1
          local.get 5
          v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
          v128.store offset=160 align=1
          local.get 6
          v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
          v128.store offset=160 align=1
          local.get 9
          v128.const i32x4 0xa3a2a1a0 0xa7a6a5a4 0xabaaa9a8 0xafaeadac
          v128.store offset=160 align=1
          local.get 8
          local.get 4
          v128.load offset=160 align=1
          v128.store offset=160 align=1
          local.get 5
          v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
          v128.store offset=176 align=1
          local.get 6
          v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
          v128.store offset=176 align=1
          local.get 9
          v128.const i32x4 0xb3b2b1b0 0xb7b6b5b4 0xbbbab9b8 0xbfbebdbc
          v128.store offset=176 align=1
          local.get 8
          local.get 4
          v128.load offset=176 align=1
          v128.store offset=176 align=1
          local.get 5
          v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
          v128.store offset=192 align=1
          local.get 6
          v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
          v128.store offset=192 align=1
          local.get 9
          v128.const i32x4 0xc3c2c1c0 0xc7c6c5c4 0xcbcac9c8 0xcfcecdcc
          v128.store offset=192 align=1
          local.get 8
          local.get 4
          v128.load offset=192 align=1
          v128.store offset=192 align=1
          local.get 5
          v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
          v128.store offset=208 align=1
          local.get 6
          v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
          v128.store offset=208 align=1
          local.get 9
          v128.const i32x4 0xd3d2d1d0 0xd7d6d5d4 0xdbdad9d8 0xdfdedddc
          v128.store offset=208 align=1
          local.get 8
          local.get 4
          v128.load offset=208 align=1
          v128.store offset=208 align=1
          local.get 5
          v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
          v128.store offset=224 align=1
          local.get 6
          v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
          v128.store offset=224 align=1
          local.get 9
          v128.const i32x4 0xe3e2e1e0 0xe7e6e5e4 0xebeae9e8 0xefeeedec
          v128.store offset=224 align=1
          local.get 8
          local.get 4
          v128.load offset=224 align=1
          v128.store offset=224 align=1
          local.get 5
          v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
          v128.store offset=240 align=1
          local.get 6
          v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
          v128.store offset=240 align=1
          local.get 9
          v128.const i32x4 0xf3f2f1f0 0xf7f6f5f4 0xfbfaf9f8 0xfffefdfc
          v128.store offset=240 align=1
          local.get 8
          local.get 4
          v128.load offset=240 align=1
          v128.store offset=240 align=1
        end
        local.get 10
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 2
          i32.store8 offset=85
        end
        i32.const 40
        call $allocate_or_abort_207
        local.tee 7
        i32.const 940504
        i32.store
        local.get 7
        i32.const 1
        i32.store offset=4
        local.get 7
        i32.const 8
        i32.add
        local.get 10
        call $fn_320
        drop
      end
      local.get 0
      local.get 7
      i32.store
      local.get 10
      call $fn_246
    end
    local.get 11
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5176
  ;; Direct call path from pencil_color_filter_make_srgb_to_linear
  ;; Direct callers in the API: pencil_color_filter_make_srgb_to_linear
  (func $via_color_filter_make_srgb_to_linear_5176 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      i32.const 1854856
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1854856
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 12
      i32.add
      call $fn_414
      local.get 1
      i32.const 8
      i32.add
      call $fn_909
      i32.const 1854712
      i32.const 1
      i32.store
      i32.const 1854708
      i32.const 940376
      i32.store
      i32.const 1854720
      local.get 1
      i32.load offset=8
      local.tee 2
      i32.store
      i32.const 1854716
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 0
      i32.store offset=8
      i32.const 1854724
      local.get 3
      i32.const 3
      local.get 2
      i32.const 3
      call $fn_428
      drop
      block  ;; label = @2
        local.get 1
        i32.load offset=8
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
        local.get 1
        i32.load offset=12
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
      i32.const 1854856
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1854708
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 0
    i32.const 1854708
    i32.store
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5177
  ;; Direct call path from pencil_color_filter_make_linear_to_srgb
  ;; Direct callers in the API: pencil_color_filter_make_linear_to_srgb
  (func $via_color_filter_make_linear_to_srgb_5177 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      i32.const 1854704
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1854704
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 12
      i32.add
      call $fn_909
      local.get 1
      i32.const 8
      i32.add
      call $fn_414
      i32.const 1854560
      i32.const 1
      i32.store
      i32.const 1854556
      i32.const 940376
      i32.store
      i32.const 1854568
      local.get 1
      i32.load offset=8
      local.tee 2
      i32.store
      i32.const 1854564
      local.get 1
      i32.load offset=12
      local.tee 3
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 0
      i32.store offset=8
      i32.const 1854572
      local.get 3
      i32.const 3
      local.get 2
      i32.const 3
      call $fn_428
      drop
      block  ;; label = @2
        local.get 1
        i32.load offset=8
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
        local.get 1
        i32.load offset=12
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
      i32.const 1854704
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1854556
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 0
    i32.const 1854556
    i32.store
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5178
  ;; Public source: SkPerlinNoiseShader::type() const | src/shaders/SkPerlinNoiseShaderImpl.cpp | match: exact
  ;; Initial table slot: 3283, 6333
  (func $fn_5178 (type 1) (param i32) (result i32)
    i32.const 9)
  ;; Function 5179
  (func $fn_5179 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 f32 f32 f32 f32 f32 i64)
    i32.const 4452
    call $allocate_or_abort_207
    local.set 2
    local.get 0
    f32.load offset=24
    local.set 21
    local.get 0
    i64.load offset=12 align=4
    local.set 25
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4372 align=4
    local.get 2
    i32.const 4388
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
    local.get 2
    i32.const 4420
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
    local.get 2
    local.get 25
    i64.store offset=4364 align=4
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 2
    local.get 0
    i32.load offset=32
    f64.convert_i32_s
    f64.const 0x1p-1 (;=0.5;)
    f64.add
    f64.floor
    f32.demote_f64
    local.tee 20
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 20
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 20
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 20
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=4360
    local.get 2
    local.get 1
    f64.convert_i32_s
    f64.const 0x1p-1 (;=0.5;)
    f64.add
    f64.floor
    f32.demote_f64
    local.tee 20
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 20
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 20
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 20
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=4356
    i32.const 0
    local.set 0
    global.get 0
    i32.const 4096
    i32.sub
    local.tee 4
    global.set 0
    local.get 21
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 21
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 21
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 21
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    local.tee 1
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 1
      local.get 1
      local.get 1
      i32.const 2147483646
      i32.add
      local.get 1
      i32.const 2147483645
      i32.add
      i32.const 2147483646
      i32.lt_u
      select
      i32.sub
      local.set 1
    end
    i32.const 2147483646
    local.get 1
    local.get 1
    i32.const 2147483646
    i32.ge_s
    select
    local.set 1
    local.get 2
    i32.const 260
    i32.add
    local.set 7
    local.get 2
    i32.const 4
    i32.add
    local.set 5
    loop  ;; label = @1
      local.get 0
      local.get 5
      i32.add
      local.get 0
      i32.store8
      local.get 7
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.tee 3
      local.get 1
      i32.const 127773
      i32.div_s
      local.tee 6
      i32.const -2836
      i32.mul
      local.get 1
      local.get 6
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.add
      local.get 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      local.tee 1
      i32.const 512
      i32.rem_s
      i32.store16
      local.get 3
      local.get 1
      i32.const 127773
      i32.div_s
      local.tee 3
      i32.const -2836
      i32.mul
      local.get 1
      local.get 3
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.add
      local.get 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      local.tee 1
      i32.const 512
      i32.rem_s
      i32.store16 offset=2
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 0
      local.get 5
      i32.add
      local.get 0
      i32.store8
      local.get 7
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.tee 3
      local.get 1
      i32.const 127773
      i32.div_s
      local.tee 6
      i32.const -2836
      i32.mul
      local.get 1
      local.get 6
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.add
      local.get 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      local.tee 1
      i32.const 512
      i32.rem_s
      i32.store16 offset=1024
      local.get 3
      local.get 1
      i32.const 127773
      i32.div_s
      local.tee 3
      i32.const -2836
      i32.mul
      local.get 1
      local.get 3
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.add
      local.get 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      local.tee 1
      i32.const 512
      i32.rem_s
      i32.store16 offset=1026
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 0
      local.get 5
      i32.add
      local.get 0
      i32.store8
      local.get 7
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.tee 3
      local.get 1
      i32.const 127773
      i32.div_s
      local.tee 6
      i32.const -2836
      i32.mul
      local.get 1
      local.get 6
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.add
      local.get 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      local.tee 1
      i32.const 512
      i32.rem_s
      i32.store16 offset=2048
      local.get 3
      local.get 1
      i32.const 127773
      i32.div_s
      local.tee 3
      i32.const -2836
      i32.mul
      local.get 1
      local.get 3
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.add
      local.get 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      local.tee 1
      i32.const 512
      i32.rem_s
      i32.store16 offset=2050
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 0
      local.get 5
      i32.add
      local.get 0
      i32.store8
      local.get 7
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.tee 3
      local.get 1
      i32.const 127773
      i32.div_s
      local.tee 6
      i32.const -2836
      i32.mul
      local.get 1
      local.get 6
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.add
      local.get 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      local.tee 1
      i32.const 512
      i32.rem_s
      i32.store16 offset=3072
      local.get 3
      local.get 1
      i32.const 127773
      i32.div_s
      local.tee 3
      i32.const -2836
      i32.mul
      local.get 1
      local.get 3
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 1
      i32.const 2147483647
      i32.add
      local.get 1
      local.get 1
      i32.const 0
      i32.le_s
      select
      local.tee 1
      i32.const 512
      i32.rem_s
      i32.store16 offset=3074
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 2
    local.get 1
    i32.store
    i32.const 255
    local.set 1
    loop  ;; label = @1
      local.get 1
      local.get 5
      i32.add
      local.tee 3
      i32.load8_u
      local.set 6
      local.get 2
      local.get 2
      i32.load
      local.tee 0
      i32.const 127773
      i32.div_s
      local.tee 8
      i32.const -2836
      i32.mul
      local.get 0
      local.get 8
      i32.const 127773
      i32.mul
      i32.sub
      i32.const 16807
      i32.mul
      i32.add
      local.tee 0
      i32.const 2147483647
      i32.add
      local.get 0
      local.get 0
      i32.const 0
      i32.le_s
      select
      local.tee 0
      i32.store
      local.get 3
      local.get 5
      local.get 0
      i32.const 256
      i32.rem_s
      i32.add
      local.tee 0
      i32.load8_u
      i32.store8
      local.get 0
      local.get 6
      i32.store8
      local.get 1
      i32.const 1
      i32.gt_u
      local.get 1
      i32.const 1
      i32.sub
      local.set 1
      br_if 0 (;@1;)
    end
    local.get 4
    local.get 7
    i32.const 1024
    memory.copy
    local.get 2
    i32.const 3332
    i32.add
    local.set 3
    local.get 2
    i32.const 2308
    i32.add
    local.set 6
    local.get 2
    i32.const 1284
    i32.add
    local.set 8
    local.get 4
    i32.const 3072
    i32.add
    local.set 10
    local.get 4
    i32.const 2048
    i32.add
    local.set 11
    local.get 4
    i32.const 1024
    i32.add
    local.set 12
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 12
      local.get 0
      i32.const 2
      i32.shl
      local.tee 1
      i32.add
      local.get 1
      local.get 8
      i32.add
      v128.load align=4
      v128.store align=2
      local.get 1
      local.get 11
      i32.add
      local.get 1
      local.get 6
      i32.add
      v128.load align=4
      v128.store align=2
      local.get 1
      local.get 10
      i32.add
      local.get 1
      local.get 3
      i32.add
      v128.load align=4
      v128.store align=2
      local.get 0
      i32.const 4
      i32.add
      local.tee 0
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 2
    i32.const 3334
    i32.add
    local.set 6
    local.get 2
    i32.const 3332
    i32.add
    local.set 8
    local.get 2
    i32.const 2310
    i32.add
    local.set 10
    local.get 2
    i32.const 2308
    i32.add
    local.set 11
    local.get 2
    i32.const 1286
    i32.add
    local.set 12
    local.get 2
    i32.const 1284
    i32.add
    local.set 13
    local.get 2
    i32.const 262
    i32.add
    local.set 14
    local.get 4
    i32.const 3072
    i32.add
    local.set 15
    local.get 4
    i32.const 2048
    i32.add
    local.set 16
    local.get 4
    i32.const 1024
    i32.add
    local.set 17
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 7
      local.get 0
      i32.const 2
      i32.shl
      local.tee 1
      i32.add
      local.get 4
      local.get 0
      local.get 5
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      local.tee 3
      i32.add
      local.tee 9
      i32.load16_u
      i32.store16
      local.get 1
      local.get 14
      i32.add
      local.get 9
      i32.load16_u offset=2
      i32.store16
      local.get 1
      local.get 13
      i32.add
      local.get 3
      local.get 17
      i32.add
      local.tee 9
      i32.load16_u
      i32.store16
      local.get 1
      local.get 12
      i32.add
      local.get 9
      i32.load16_u offset=2
      i32.store16
      local.get 1
      local.get 11
      i32.add
      local.get 3
      local.get 16
      i32.add
      local.tee 9
      i32.load16_u
      i32.store16
      local.get 1
      local.get 10
      i32.add
      local.get 9
      i32.load16_u offset=2
      i32.store16
      local.get 1
      local.get 8
      i32.add
      local.get 3
      local.get 15
      i32.add
      local.tee 3
      i32.load16_u
      i32.store16
      local.get 1
      local.get 6
      i32.add
      local.get 3
      i32.load16_u offset=2
      i32.store16
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 0
    local.set 1
    i32.const 0
    local.set 0
    loop  ;; label = @1
      local.get 7
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.tee 5
      i32.load16_u
      local.set 3
      local.get 4
      local.get 5
      i32.load16_u offset=2
      i32.const 256
      i32.sub
      f32.convert_i32_s
      f32.const 0x1p-8 (;=0.00390625;)
      f32.mul
      f32.store offset=4
      local.get 4
      local.get 3
      i32.const 256
      i32.sub
      f32.convert_i32_s
      f32.const 0x1p-8 (;=0.00390625;)
      f32.mul
      f32.store
      local.get 4
      call $fn_412
      drop
      local.get 5
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 4
      v128.load64_zero
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      f32x4.add
      v128.const i32x4 0x46ffff00 0x46ffff00 0x46ffff00 0x46ffff00
      f32x4.mul
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 18
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 18
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      f32x4.pmin
      local.tee 18
      f32x4.extract_lane 0
      i32.trunc_sat_f32_s
      i32.const 128
      local.get 18
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      f32x4.gt
      local.tee 19
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      i32.store16
      local.get 5
      local.get 18
      f32x4.extract_lane 1
      i32.trunc_sat_f32_s
      i32.const 128
      local.get 19
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      i32.store16 offset=2
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    loop  ;; label = @1
      local.get 7
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      i32.load16_u offset=1024
      local.set 5
      local.get 4
      local.get 0
      i32.load16_u offset=1026
      i32.const 256
      i32.sub
      f32.convert_i32_s
      f32.const 0x1p-8 (;=0.00390625;)
      f32.mul
      f32.store offset=4
      local.get 4
      local.get 5
      i32.const 256
      i32.sub
      f32.convert_i32_s
      f32.const 0x1p-8 (;=0.00390625;)
      f32.mul
      f32.store
      local.get 4
      call $fn_412
      drop
      local.get 0
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 4
      v128.load64_zero
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      f32x4.add
      v128.const i32x4 0x46ffff00 0x46ffff00 0x46ffff00 0x46ffff00
      f32x4.mul
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 18
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 18
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      f32x4.pmin
      local.tee 18
      f32x4.extract_lane 0
      i32.trunc_sat_f32_s
      i32.const 128
      local.get 18
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      f32x4.gt
      local.tee 19
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      i32.store16 offset=1024
      local.get 0
      local.get 18
      f32x4.extract_lane 1
      i32.trunc_sat_f32_s
      i32.const 128
      local.get 19
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      i32.store16 offset=1026
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 0
    local.set 1
    loop  ;; label = @1
      local.get 7
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      i32.load16_u offset=2048
      local.set 5
      local.get 4
      local.get 0
      i32.load16_u offset=2050
      i32.const 256
      i32.sub
      f32.convert_i32_s
      f32.const 0x1p-8 (;=0.00390625;)
      f32.mul
      f32.store offset=4
      local.get 4
      local.get 5
      i32.const 256
      i32.sub
      f32.convert_i32_s
      f32.const 0x1p-8 (;=0.00390625;)
      f32.mul
      f32.store
      local.get 4
      call $fn_412
      drop
      local.get 0
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 4
      v128.load64_zero
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      f32x4.add
      v128.const i32x4 0x46ffff00 0x46ffff00 0x46ffff00 0x46ffff00
      f32x4.mul
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 18
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 18
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      f32x4.pmin
      local.tee 18
      f32x4.extract_lane 0
      i32.trunc_sat_f32_s
      i32.const 128
      local.get 18
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      f32x4.gt
      local.tee 19
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      i32.store16 offset=2048
      local.get 0
      local.get 18
      f32x4.extract_lane 1
      i32.trunc_sat_f32_s
      i32.const 128
      local.get 19
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      i32.store16 offset=2050
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 0
    local.set 1
    loop  ;; label = @1
      local.get 7
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      i32.load16_u offset=3072
      local.set 5
      local.get 4
      local.get 0
      i32.load16_u offset=3074
      i32.const 256
      i32.sub
      f32.convert_i32_s
      f32.const 0x1p-8 (;=0.00390625;)
      f32.mul
      f32.store offset=4
      local.get 4
      local.get 5
      i32.const 256
      i32.sub
      f32.convert_i32_s
      f32.const 0x1p-8 (;=0.00390625;)
      f32.mul
      f32.store
      local.get 4
      call $fn_412
      drop
      local.get 0
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 4
      v128.load64_zero
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      f32x4.add
      v128.const i32x4 0x46ffff00 0x46ffff00 0x46ffff00 0x46ffff00
      f32x4.mul
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 18
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 18
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      f32x4.pmin
      local.tee 18
      f32x4.extract_lane 0
      i32.trunc_sat_f32_s
      i32.const 128
      local.get 18
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      f32x4.gt
      local.tee 19
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      i32.store16 offset=3072
      local.get 0
      local.get 18
      f32x4.extract_lane 1
      i32.trunc_sat_f32_s
      i32.const 128
      local.get 19
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      i32.store16 offset=3074
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 4
    i32.const 4096
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=4356
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4360
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      v128.load64_zero offset=4356 align=4
      f32x4.convert_i32x4_s
      local.set 18
      local.get 2
      f32.load offset=4364
      local.tee 21
      f32.const 0x0p+0 (;=0;)
      f32.ne
      if  ;; label = @2
        local.get 2
        local.get 21
        local.get 18
        f32x4.extract_lane 0
        local.tee 20
        f32.mul
        local.tee 22
        f32.floor
        local.get 20
        f32.div
        local.tee 23
        local.get 22
        f32.ceil
        local.get 20
        f32.div
        local.tee 20
        local.get 21
        local.get 23
        f32.div
        local.get 20
        local.get 21
        f32.div
        f32.lt
        select
        local.tee 21
        f32.store offset=4364
      end
      local.get 2
      f32.load offset=4368
      local.tee 20
      f32.const 0x0p+0 (;=0;)
      f32.ne
      if  ;; label = @2
        local.get 2
        local.get 20
        local.get 18
        f32x4.extract_lane 1
        local.tee 22
        f32.mul
        local.tee 23
        f32.floor
        local.get 22
        f32.div
        local.tee 24
        local.get 23
        f32.ceil
        local.get 22
        f32.div
        local.tee 22
        local.get 20
        local.get 24
        f32.div
        local.get 22
        local.get 20
        f32.div
        f32.lt
        select
        local.tee 20
        f32.store offset=4368
      end
      local.get 2
      i32.const 2147479551
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 21
      f32x4.splat
      local.get 20
      f32x4.replace_lane 1
      local.get 18
      f32x4.mul
      f64x2.promote_low_f32x4
      v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
      f64x2.add
      f64x2.floor
      local.tee 18
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 18
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      f32x4.pmin
      local.tee 18
      f32x4.extract_lane 1
      i32.trunc_sat_f32_s
      local.tee 0
      local.get 0
      i32.const 2147479551
      i32.ge_s
      select
      i32.const -2147483520
      local.get 18
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      f32x4.gt
      local.tee 19
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      local.tee 0
      i32.store offset=4380
      local.get 2
      i32.const 2147479551
      local.get 18
      f32x4.extract_lane 0
      i32.trunc_sat_f32_s
      local.tee 1
      local.get 1
      i32.const 2147479551
      i32.ge_s
      select
      i32.const -2147483520
      local.get 19
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      local.tee 1
      i32.store offset=4372
      local.get 2
      local.get 0
      i32.const 4096
      i32.add
      i32.store offset=4384
      local.get 2
      local.get 1
      i32.const 4096
      i32.add
      i32.store offset=4376
    end
    local.get 2)
  ;; Function 5180
  ;; Direct call path from pencil_shader_make_turbulence
  ;; Direct callers in the API: pencil_shader_make_turbulence
  (func $via_shader_make_turbulence_5180 (type 147) (param i32 f32 f32 i32 f32 i32)
    (local i32 i32 f32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.const 0x0p+0 (;=0;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 255
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          if  ;; label = @4
            local.get 5
            i32.load
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 4
            local.get 4
            f32.sub
            local.tee 8
            local.get 8
            f32.ne
            br_if 1 (;@3;)
            local.get 5
            i32.load offset=4
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 4
          local.get 4
          f32.sub
          local.tee 8
          local.get 8
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 0
        i32.store offset=12
        local.get 0
        i32.const 362228
        local.get 7
        i32.const 12
        i32.add
        call $fn_971
        local.get 7
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $free
        br 1 (;@1;)
      end
      i32.const 44
      call $allocate_or_abort_207
      local.tee 6
      i32.const 1
      i32.store offset=4
      local.get 6
      i32.const 939912
      i32.store
      local.get 6
      local.get 4
      f32.store offset=24
      local.get 6
      local.get 3
      i32.store offset=20
      local.get 6
      local.get 2
      f32.store offset=16
      local.get 6
      local.get 1
      f32.store offset=12
      local.get 6
      i32.const 1
      i32.store offset=8
      local.get 6
      i32.const 940240
      i32.store
      block (result i32)  ;; label = @2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 6
          i64.const 0
          i64.store offset=28 align=4
          i32.const 0
          br 1 (;@2;)
        end
        local.get 6
        local.get 5
        i64.load align=4
        local.tee 9
        i64.store offset=28 align=4
        local.get 9
        i32.wrap_i64
        i32.const 0
        i32.gt_s
        local.get 9
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 0
        i32.gt_s
        i32.and
      end
      local.set 3
      local.get 6
      i32.const 0
      i32.store offset=40
      local.get 6
      i32.const 0
      i32.store8 offset=37
      local.get 6
      local.get 3
      i32.store8 offset=36
      local.get 0
      local.get 6
      i32.store
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 5181
  ;; Direct call path from pencil_shader_make_fractal_noise
  ;; Direct callers in the API: pencil_shader_make_fractal_noise
  (func $via_shader_make_fractal_noise_5181 (type 147) (param i32 f32 f32 i32 f32 i32)
    (local i32 i32 f32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.const 0x0p+0 (;=0;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 255
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          if  ;; label = @4
            local.get 5
            i32.load
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 4
            local.get 4
            f32.sub
            local.tee 8
            local.get 8
            f32.ne
            br_if 1 (;@3;)
            local.get 5
            i32.load offset=4
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 4
          local.get 4
          f32.sub
          local.tee 8
          local.get 8
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 0
        i32.store offset=12
        local.get 7
        i32.const 362212
        v128.load align=4
        v128.store offset=16 align=8
        local.get 0
        local.get 7
        i32.const 16
        i32.add
        local.get 7
        i32.const 12
        i32.add
        call $fn_971
        local.get 7
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $free
        br 1 (;@1;)
      end
      i32.const 44
      call $allocate_or_abort_207
      local.tee 6
      i32.const 1
      i32.store offset=4
      local.get 6
      i32.const 939912
      i32.store
      local.get 6
      local.get 4
      f32.store offset=24
      local.get 6
      local.get 3
      i32.store offset=20
      local.get 6
      local.get 2
      f32.store offset=16
      local.get 6
      local.get 1
      f32.store offset=12
      i32.const 0
      local.set 3
      local.get 6
      i32.const 0
      i32.store offset=8
      local.get 6
      i32.const 940240
      i32.store
      block  ;; label = @2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 6
          i64.const 0
          i64.store offset=28 align=4
          br 1 (;@2;)
        end
        local.get 6
        local.get 5
        i64.load align=4
        local.tee 9
        i64.store offset=28 align=4
        local.get 9
        i32.wrap_i64
        i32.const 0
        i32.gt_s
        local.get 9
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 0
        i32.gt_s
        i32.and
        local.set 3
      end
      local.get 6
      i32.const 0
      i32.store offset=40
      local.get 6
      i32.const 0
      i32.store8 offset=37
      local.get 6
      local.get 3
      i32.store8 offset=36
      local.get 0
      local.get 6
      i32.store
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 5182
  (func $fn_5182 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 2
    i32.load
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      return
    end
    local.get 4
    call $via_surface_get_canvas_860
    local.tee 4
    local.get 1
    i32.const 12
    i32.add
    call $canvas_concat_matrix_469
    local.get 4
    local.get 3
    i32.const 0
    i32.const 0
    call $fn_1112
    local.get 0
    local.get 2
    i32.load
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=48
    call_indirect (type 2))
  ;; Function 5183
  (func $fn_5183 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 6
    i32.load
    local.set 9
    local.get 6
    f32.load offset=8
    local.set 10
    local.get 7
    i32.const 52
    i32.add
    local.tee 8
    local.get 6
    f32.load offset=12
    f32.store offset=12
    local.get 8
    local.get 10
    f32.store offset=8
    local.get 8
    i32.const 0
    i32.store offset=4
    local.get 8
    local.get 9
    i32.store
    local.get 7
    block (result f32)  ;; label = @1
      local.get 2
      local.get 7
      i32.const 44
      i32.add
      i32.const 0
      call $fn_1534
      if  ;; label = @2
        local.get 7
        f32.load offset=48
        local.set 10
        local.get 7
        f32.load offset=44
        br 1 (;@1;)
      end
      local.get 7
      local.get 1
      f32.load
      f64.promote_f32
      local.get 1
      f32.load offset=8
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      f32.store offset=68
      local.get 7
      local.get 1
      f32.load offset=4
      f64.promote_f32
      local.get 1
      f32.load offset=12
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      f32.store offset=72
      f32.const 0x1p+0 (;=1;)
      f32.const 0x1p+0 (;=1;)
      local.get 2
      local.get 7
      i32.const 68
      i32.add
      call $fn_2565
      local.tee 10
      f32.sqrt
      local.get 10
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      select
      local.get 10
      local.get 10
      f32.sub
      local.tee 10
      local.get 10
      f32.ne
      select
      local.tee 10
    end
    local.get 1
    f32.load offset=8
    local.get 1
    f32.load
    f32.sub
    local.tee 13
    f32.mul
    local.tee 11
    f32.store offset=44
    local.get 7
    local.get 10
    local.get 1
    f32.load offset=12
    local.get 1
    f32.load offset=4
    f32.sub
    local.tee 14
    f32.mul
    local.tee 10
    f32.store offset=48
    local.get 11
    local.get 10
    f32.mul
    local.tee 12
    f32.const 0x1p+22 (;=4.1943e+06;)
    f32.gt
    if  ;; label = @1
      local.get 7
      local.get 10
      f32.const 0x1p+22 (;=4.1943e+06;)
      local.get 12
      f32.div
      f32.sqrt
      local.tee 12
      f32.mul
      local.tee 10
      f32.store offset=48
      local.get 7
      local.get 11
      local.get 12
      f32.mul
      local.tee 11
      f32.store offset=44
    end
    block  ;; label = @1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      local.get 5
      f32.convert_i32_s
      local.tee 12
      f32.gt
      local.get 11
      local.get 12
      f32.gt
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 10
      local.get 12
      local.get 10
      local.get 11
      local.get 10
      local.get 11
      f32.gt
      select
      f32.div
      local.tee 12
      f32.mul
      f32.floor
      local.tee 10
      f32.store offset=48
      local.get 7
      local.get 11
      local.get 12
      f32.mul
      f32.floor
      local.tee 11
      f32.store offset=44
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 11
          f32.ceil
          local.tee 11
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 11
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 11
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 11
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          local.tee 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 10
            f32.ceil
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
            local.tee 5
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
          end
          local.get 0
          i64.const 69784829952
          i64.store offset=44 align=4
          local.get 0
          i64.const 0
          i64.store offset=36 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
          v128.store offset=20 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
          v128.store offset=4 align=4
          local.get 0
          i32.const 0
          i32.store8
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=52 align=4
          local.get 0
          i32.const 0
          i32.store offset=68
          local.get 0
          i32.const 0
          i32.store offset=60
          local.get 0
          i64.const 0
          i64.store offset=52 align=4
          local.get 0
          i64.const 0
          i64.store offset=64 align=4
          local.get 0
          i64.const 1056964608
          i64.store offset=80 align=4
          local.get 0
          i64.const 0
          i64.store offset=72 align=4
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
            local.get 7
            local.get 4
            i32.store offset=40
            br 1 (;@3;)
          end
          local.get 7
          i32.const 40
          i32.add
          call $fn_414
        end
        local.get 3
        i32.const 30
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 5
        f32.convert_i32_u
        local.tee 10
        local.get 14
        f32.div
        f32.store offset=8
        local.get 0
        local.get 2
        f32.convert_i32_u
        local.tee 11
        local.get 13
        f32.div
        f32.store offset=4
        local.get 0
        i32.const 1
        i32.store8
        local.get 7
        local.get 10
        f32.store offset=36
        local.get 7
        local.get 11
        f32.store offset=32
        local.get 7
        i64.const 0
        i64.store offset=24 align=4
        local.get 7
        i32.const 68
        i32.add
        local.tee 4
        local.get 1
        local.get 7
        i32.const 24
        i32.add
        call $via_image_filter_make_image_495
        local.get 0
        local.get 4
        i32.const 908636
        local.get 7
        i32.load8_u offset=108
        select
        local.tee 1
        v128.load align=4
        v128.store offset=12 align=4
        local.get 0
        local.get 1
        i64.load offset=32 align=4
        i64.store offset=44 align=4
        local.get 0
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=28 align=4
        local.get 7
        local.get 2
        i64.extend_i32_u
        local.get 5
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=16
        local.get 3
        i32.const 2
        i32.shl
        i32.const 362092
        i32.add
        i32.load
        local.set 2
        local.get 7
        i32.load offset=40
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 7
        local.get 1
        i32.store offset=12
        local.get 7
        local.get 7
        i64.load offset=16
        i64.store
        local.get 0
        i32.const 52
        i32.add
        local.get 7
        local.get 2
        i32.const 2
        local.get 7
        i32.const 12
        i32.add
        call $fn_1341
        local.get 0
        local.get 8
        v128.load align=4
        v128.store offset=72 align=4
        block  ;; label = @3
          local.get 7
          i32.load offset=12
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
          call $free
        end
        local.get 7
        i32.load offset=40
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
      local.get 7
      i32.const 112
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 5184
  ;; Public source: wyhash(void const*, unsigned long, unsigned long long, std::__2::array<unsigned long long, 4ul> const&) | src/core/SkChecksum.cpp | match: exact
  (func $fn_5184 (type 229) (param i32 i32 i64) (result i64)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 96
    i32.add
    local.get 2
    i64.const -6884282663029611473
    i64.xor
    i64.const 0
    i64.const -1800455987208640293
    i64.const 0
    call $fn_534
    local.get 2
    local.get 3
    i64.load offset=104
    local.get 3
    i64.load offset=96
    i64.xor
    i64.xor
    local.set 2
    block (result i64)  ;; label = @1
      local.get 1
      i32.const 16
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.add
          i32.const 4
          i32.sub
          local.tee 4
          i64.load32_u align=1
          i64.const 32
          i64.shl
          local.get 4
          local.get 1
          i32.const 1
          i32.shr_u
          i32.const 12
          i32.and
          local.tee 4
          i32.sub
          i64.load32_u align=1
          i64.or
          local.set 5
          local.get 0
          local.get 4
          i32.add
          i64.load32_u align=1
          local.get 0
          i64.load32_u align=1
          i64.const 32
          i64.shl
          i64.or
          br 2 (;@1;)
        end
        i64.const 0
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 0
        local.get 1
        i32.add
        i32.const 1
        i32.sub
        i64.load8_u
        local.get 0
        local.get 1
        i32.const 1
        i32.shr_u
        i32.add
        i64.load8_u
        i64.const 8
        i64.shl
        local.get 0
        i64.load8_u
        i64.const 16
        i64.shl
        i64.or
        i64.or
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 49
          i32.lt_u
          if  ;; label = @4
            local.get 1
            local.set 4
            br 1 (;@3;)
          end
          local.get 1
          local.set 4
          local.get 2
          local.tee 5
          local.set 6
          loop  ;; label = @4
            local.get 3
            i32.const 80
            i32.add
            local.get 0
            i64.load offset=8 align=1
            local.get 2
            i64.xor
            i64.const 0
            local.get 0
            i64.load align=1
            i64.const -1800455987208640293
            i64.xor
            i64.const 0
            call $fn_534
            local.get 3
            i32.const -64
            i32.sub
            local.get 0
            i64.load offset=24 align=1
            local.get 5
            i64.xor
            i64.const 0
            local.get 0
            i64.load offset=16 align=1
            i64.const -8161530843051276573
            i64.xor
            i64.const 0
            call $fn_534
            local.get 3
            i32.const 48
            i32.add
            local.get 0
            i64.load offset=40 align=1
            local.get 6
            i64.xor
            i64.const 0
            local.get 0
            i64.load offset=32 align=1
            i64.const 6384245875588680899
            i64.xor
            i64.const 0
            call $fn_534
            local.get 0
            i32.const 48
            i32.add
            local.set 0
            local.get 3
            i64.load offset=56
            local.get 3
            i64.load offset=48
            i64.xor
            local.set 6
            local.get 3
            i64.load offset=72
            local.get 3
            i64.load offset=64
            i64.xor
            local.set 5
            local.get 3
            i64.load offset=88
            local.get 3
            i64.load offset=80
            i64.xor
            local.set 2
            local.get 4
            i32.const 48
            i32.sub
            local.tee 4
            i32.const 48
            i32.gt_u
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 5
          i64.xor
          local.get 6
          i64.xor
          local.set 2
          local.get 4
          i32.const 17
          i32.lt_u
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 3
          i32.const 32
          i32.add
          local.get 0
          i64.load offset=8 align=1
          local.get 2
          i64.xor
          i64.const 0
          local.get 0
          i64.load align=1
          i64.const -1800455987208640293
          i64.xor
          i64.const 0
          call $fn_534
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          local.get 3
          i64.load offset=40
          local.get 3
          i64.load offset=32
          i64.xor
          local.set 2
          local.get 4
          i32.const 16
          i32.sub
          local.tee 4
          i32.const 16
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 4
      i32.add
      local.tee 0
      i32.const 8
      i32.sub
      i64.load align=1
      local.set 5
      local.get 0
      i32.const 16
      i32.sub
      i64.load align=1
    end
    local.set 6
    local.get 3
    i32.const 16
    i32.add
    local.get 2
    local.get 5
    i64.xor
    i64.const 0
    local.get 6
    i64.const -1800455987208640293
    i64.xor
    i64.const 0
    call $fn_534
    local.get 3
    local.get 3
    i64.load offset=24
    i64.const -1800455987208640293
    i64.xor
    i64.const 0
    local.get 3
    i64.load offset=16
    local.get 1
    i64.extend_i32_u
    i64.xor
    i64.const -6884282663029611473
    i64.xor
    i64.const 0
    call $fn_534
    local.get 3
    i64.load
    local.set 5
    local.get 3
    i64.load offset=8
    local.get 3
    i32.const 112
    i32.add
    global.set 0
    local.get 5
    i64.xor)
  ;; Function 5185
  ;; Public source: SkShaderBase::asLuminanceColor(SkRGBA4f<(SkAlphaType)3>*) const | src/shaders/SkShaderBase.cpp | match: exact
  (func $fn_5185 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    local.get 1
    select
    local.tee 1
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 3)
    local.tee 0
    if  ;; label = @1
      local.get 1
      i32.const 1065353216
      i32.store offset=12
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 5186
  ;; Public source: SkShaders::MatrixRec::concat(SkMatrix const&) const | src/shaders/SkShaderBase.cpp | match: close
  (func $fn_5186 (type 4) (param i32 i32 i32)
    (local i32 v128 v128 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const 69784829952
    i64.store offset=80
    local.get 3
    i32.const -64
    i32.sub
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 3
    i32.const 48
    i32.add
    local.get 1
    i32.const 40
    i32.add
    local.get 2
    call $fn_406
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
    local.get 1
    i32.const 80
    i32.add
    local.get 2
    call $fn_406
    local.get 1
    i32.load16_u offset=120
    local.set 2
    local.get 0
    local.get 1
    v128.load offset=24 align=4
    v128.store offset=24 align=4
    local.get 0
    local.get 1
    v128.load offset=8 align=4
    v128.store offset=8 align=4
    local.get 0
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 0
    i32.const -64
    i32.sub
    local.get 3
    v128.load offset=72 align=8
    v128.store align=4
    local.get 0
    local.get 3
    v128.load offset=56 align=8
    v128.store offset=48 align=4
    local.get 0
    local.get 3
    i64.load offset=48
    i64.store offset=40 align=4
    local.get 3
    v128.load offset=24 align=8
    local.set 4
    local.get 3
    i64.load
    local.set 6
    local.get 3
    v128.load offset=8 align=8
    local.set 5
    local.get 0
    local.get 2
    i32.store16 offset=120
    local.get 0
    local.get 4
    v128.store offset=104 align=4
    local.get 0
    local.get 5
    v128.store offset=88 align=4
    local.get 0
    local.get 6
    i64.store offset=80 align=4
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 5187
  ;; Public source: select_curve_ops(skcms_Curve const*, int, OpAndArg*) | modules/skcms/skcms.cc | match: exact
  ;; Direct call path from pencil_images_deferred_from_encoded_data
  (func $via_images_deferred_from_encoded_data_5187 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f32)
    local.get 1
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            i32.const -1
            local.set 5
            local.get 0
            local.get 1
            local.tee 7
            i32.const 1
            i32.sub
            local.tee 1
            i32.const 5
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.tee 4
            i32.const 16777216
            i32.gt_u
            br_if 1 (;@3;)
            local.get 1
            i32.const 24
            i32.mul
            i32.const 128960
            i32.add
            local.set 8
            block  ;; label = @5
              local.get 4
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 4
                i32.add
                local.set 5
                block  ;; label = @7
                  local.get 3
                  f32.load offset=4
                  local.tee 9
                  f32.const 0x0p+0 (;=0;)
                  f32.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  v128.load offset=8 align=4
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  f32x4.ne
                  i32x4.bitmask
                  br_if 0 (;@7;)
                  local.get 3
                  f32.load offset=24
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  f32.load offset=28
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 9
                  f32.const 0x1p+0 (;=1;)
                  f32.eq
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    i32.const 0
                    local.set 3
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.load
                  local.set 4
                  local.get 5
                  local.set 3
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 4
                i32.const 0
                local.set 3
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.const 0
                        i32.const 0
                        call $fn_603
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;) 3 (;@7;) 5 (;@5;)
                      end
                      local.get 8
                      i32.load offset=4
                      local.set 4
                      local.get 5
                      local.set 3
                      br 4 (;@5;)
                    end
                    local.get 8
                    i32.load offset=8
                    local.set 4
                    local.get 5
                    local.set 3
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.load offset=12
                  local.set 4
                  local.get 5
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 8
                i32.load offset=16
                local.set 4
                local.get 5
                local.set 3
                br 1 (;@5;)
              end
              local.get 8
              i32.load offset=20
              local.set 4
            end
            local.get 2
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            local.tee 5
            local.get 3
            i32.store offset=4
            local.get 5
            local.get 4
            i32.store
            local.get 6
            local.get 3
            i32.const 0
            i32.ne
            i32.add
            local.set 6
            local.get 7
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
          end
          block  ;; label = @4
            local.get 6
            i32.const 3
            i32.lt_u
            br_if 0 (;@4;)
            local.get 2
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            local.tee 7
            i32.const 20
            i32.sub
            local.set 3
            local.get 7
            i32.const 12
            i32.sub
            local.set 2
            local.get 7
            i32.const 4
            i32.sub
            local.set 1
            local.get 7
            i32.const 24
            i32.sub
            local.set 4
            local.get 7
            i32.const 16
            i32.sub
            local.set 0
            local.get 6
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i32.const 8
                      i32.sub
                      i32.load
                      i32.const 28
                      i32.sub
                      br_table 0 (;@9;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 1 (;@8;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 2 (;@7;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 3 (;@6;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 4 (;@5;) 6 (;@3;)
                    end
                    local.get 0
                    i32.load
                    i32.const 29
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 4
                    i32.load
                    i32.const 30
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 1
                    i32.load
                    local.tee 0
                    local.get 2
                    i32.load
                    i32.const 28
                    call $fn_219
                    br_if 4 (;@4;)
                    local.get 0
                    local.get 3
                    i32.load
                    i32.const 28
                    call $fn_219
                    br_if 4 (;@4;)
                    i32.const 128880
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load
                  i32.const 34
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 4
                  i32.load
                  i32.const 35
                  i32.ne
                  br_if 3 (;@4;)
                  local.get 1
                  i32.load
                  local.tee 0
                  local.get 2
                  i32.load
                  i32.const 28
                  call $fn_219
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 3
                  i32.load
                  i32.const 28
                  call $fn_219
                  br_if 3 (;@4;)
                  i32.const 128896
                  br 6 (;@1;)
                end
                local.get 0
                i32.load
                i32.const 39
                i32.ne
                br_if 2 (;@4;)
                local.get 4
                i32.load
                i32.const 40
                i32.ne
                br_if 2 (;@4;)
                local.get 1
                i32.load
                local.tee 0
                local.get 2
                i32.load
                i32.const 28
                call $fn_219
                br_if 2 (;@4;)
                local.get 0
                local.get 3
                i32.load
                i32.const 28
                call $fn_219
                br_if 2 (;@4;)
                i32.const 128912
                br 5 (;@1;)
              end
              local.get 0
              i32.load
              i32.const 44
              i32.ne
              br_if 1 (;@4;)
              local.get 4
              i32.load
              i32.const 45
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              i32.load
              local.tee 0
              local.get 2
              i32.load
              i32.const 28
              call $fn_219
              br_if 1 (;@4;)
              local.get 0
              local.get 3
              i32.load
              i32.const 28
              call $fn_219
              br_if 1 (;@4;)
              i32.const 128928
              br 4 (;@1;)
            end
            local.get 0
            i32.load
            i32.const 50
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            i32.load
            i32.const 51
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.tee 0
            local.get 2
            i32.load
            i32.const 28
            call $fn_219
            br_if 0 (;@4;)
            local.get 0
            local.get 3
            i32.load
            i32.const 28
            call $fn_219
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 6
          local.set 5
        end
        local.get 5
        return
      end
      i32.const 128944
    end
    local.set 3
    local.get 4
    local.get 3
    i32.load offset=12
    i32.store
    local.get 6
    i32.const 2
    i32.sub)
  ;; Function 5188
  ;; Public source: SkPaint::reset() | src/core/SkPaint.cpp | match: likely
  (func $fn_5188 (type 0) (param i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8
    local.get 1
    i64.const 4575657221408423936
    i64.store offset=40
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 1
    i32.const 0
    i32.store offset=56
    local.get 1
    i64.const 4647714815446351872
    i64.store offset=48
    local.get 0
    local.get 1
    i32.const 8
    i32.add
    call $fn_911
    block  ;; label = @1
      local.get 1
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
    block  ;; label = @1
      local.get 1
      i32.load offset=24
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
    block  ;; label = @1
      local.get 1
      i32.load offset=16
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
    block  ;; label = @1
      local.get 1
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
    local.get 1
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 5189
  ;; Public source: operator==(SkPaint const&, SkPaint const&) | src/core/SkPaint.cpp | match: exact
  (func $fn_5189 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.get 1
      i32.load
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.load offset=8
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 1
      i32.load offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.get 1
      i32.load offset=20
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load offset=16
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=36
      local.get 1
      f32.load offset=36
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=24
      local.get 1
      f32.load offset=24
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=28
      local.get 1
      f32.load offset=28
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=32
      local.get 1
      f32.load offset=32
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=40
      local.get 1
      f32.load offset=40
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=44
      local.get 1
      f32.load offset=44
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 1
      i32.load offset=48
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 5190
  ;; Public source: SkImageFilter_Base::SkImageFilter_Base(SkSpan<sk_sp<SkImageFilter> const, 4294967295ul>, std::__2::optional<bool>) | src/core/SkImageFilter.cpp | match: likely
  (func $fn_5190 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i64.const 1
    i64.store offset=4 align=4
    local.get 0
    i32.const 939772
    i32.store
    local.get 0
    local.get 2
    i32.load8_u offset=1
    local.get 2
    i32.load8_u
    i32.and
    i32.store8 offset=28
    loop  ;; label = @1
      i32.const 939832
      i64.const 1
      i64.atomic.rmw.add
      local.tee 8
      i64.eqz
      br_if 0 (;@1;)
    end
    local.get 0
    local.get 8
    i64.store offset=32
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        call $free_if_nonzero_208
        block  ;; label = @3
          local.get 6
          i32.const 4
          i32.ge_s
          if  ;; label = @4
            local.get 6
            i32.const 4
            call $fn_277
            local.set 3
            local.get 0
            local.get 6
            i32.store offset=24
            local.get 0
            local.get 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 0
          local.get 6
          i32.store offset=24
          local.get 0
          local.get 0
          i32.const 12
          i32.add
          local.tee 3
          i32.const 0
          local.get 6
          i32.const 0
          i32.gt_s
          select
          i32.store offset=8
          local.get 6
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const -1
        i32.xor
        local.get 6
        i32.const 2
        i32.shl
        local.get 3
        i32.add
        local.tee 4
        local.get 3
        i32.const 4
        i32.add
        local.tee 5
        local.get 4
        local.get 5
        i32.gt_u
        select
        i32.add
        i32.const -4
        i32.and
        i32.const 4
        i32.add
        local.tee 5
        if  ;; label = @3
          local.get 3
          i32.const 0
          local.get 5
          memory.fill
        end
        loop  ;; label = @3
          local.get 1
          i32.load offset=4
          local.set 4
          block  ;; label = @4
            local.get 2
            i32.load8_u offset=1
            br_if 0 (;@4;)
            local.get 4
            local.get 7
            i32.le_u
            br_if 3 (;@1;)
            local.get 1
            i32.load
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 5
            if  ;; label = @5
              local.get 5
              i32.load8_u offset=28
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const 1
            i32.store8 offset=28
          end
          local.get 4
          local.get 7
          i32.le_u
          br_if 2 (;@1;)
          local.get 7
          local.get 0
          i32.load offset=24
          i32.ge_s
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 3
            local.get 1
            i32.load
            local.tee 4
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            local.get 7
            i32.const 2
            i32.shl
            local.tee 5
            i32.add
            local.set 3
            local.get 4
            local.get 5
            i32.add
            i32.load
            local.tee 5
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 3
            i32.load
            local.set 4
            local.get 3
            local.get 5
            i32.store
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
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      return
    end
    unreachable)
  ;; Function 5191
  (func $fn_5191 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 2912
    i32.sub
    local.tee 6
    global.set 0
    local.get 2
    i32.load
    local.tee 8
    i32.load offset=20
    local.set 7
    local.get 8
    i32.load offset=24
    local.set 8
    local.get 6
    i64.const 0
    i64.store offset=2896 align=4
    local.get 6
    local.get 8
    f32.convert_i32_s
    local.tee 12
    f32.store offset=2908
    local.get 6
    local.get 7
    f32.convert_i32_s
    local.tee 14
    f32.store offset=2904
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          f32.load
          local.tee 15
          local.get 3
          f32.load offset=8
          local.tee 16
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=4
          local.tee 13
          local.get 3
          f32.load offset=12
          local.tee 17
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 14
          local.get 16
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 8
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 15
          f32.const 0x0p+0 (;=0;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          f32.const 0x0p+0 (;=0;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          local.get 17
          f32.ge
          br_if 1 (;@2;)
        end
        local.get 6
        local.get 4
        v128.load align=4
        v128.store offset=2736 align=8
        i32.const 0
        local.set 8
        local.get 6
        local.get 3
        local.get 6
        i32.const 2736
        i32.add
        call $via_image_filter_make_image_495
        local.get 6
        i32.const 2808
        i32.add
        local.get 6
        i32.const 908636
        local.get 6
        i32.load8_u offset=40
        select
        local.tee 7
        v128.load offset=8 align=4
        v128.store align=8
        local.get 6
        i32.const 2824
        i32.add
        local.get 7
        v128.load offset=24 align=4
        v128.store align=8
        local.get 6
        local.get 7
        i64.load align=4
        i64.store offset=2800
        local.get 3
        local.get 6
        i32.const 2896
        i32.add
        call $fn_329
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
          local.get 6
          i64.const 69784829952
          i64.store offset=32
          local.get 6
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 6
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.const 0x0p+0 (;=0;)
          call $fn_292
          local.get 0
          local.get 6
          i64.load offset=32
          i64.store offset=68 align=4
          local.get 0
          local.get 6
          v128.load offset=16
          v128.store offset=52 align=4
          local.get 0
          local.get 6
          v128.load
          v128.store offset=36 align=4
          local.get 0
          i32.const 0
          i32.store offset=76
          i32.const 0
          local.set 4
          local.get 0
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.load offset=20
            local.get 1
            i32.load offset=12
            i32.sub
            local.set 8
            local.get 1
            i32.load offset=16
            local.get 1
            i32.load offset=8
            i32.sub
            local.set 4
          end
          local.get 6
          local.get 8
          i32.store offset=12
          local.get 6
          local.get 4
          i32.store offset=8
          local.get 6
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 80
          i32.add
          local.get 6
          local.get 0
          i32.const 36
          i32.add
          call $fn_415
          br 2 (;@1;)
        end
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 6
        i32.const 2800
        i32.add
        local.get 6
        local.get 3
        call $fn_259
        drop
        local.get 4
        local.get 6
        v128.load align=8
        v128.store align=4
      end
      block  ;; label = @2
        local.get 4
        f32.load
        local.get 4
        f32.load offset=8
        f32.lt
        if  ;; label = @3
          local.get 4
          f32.load offset=4
          local.get 4
          f32.load offset=12
          f32.lt
          br_if 1 (;@2;)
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
        local.get 6
        i64.const 69784829952
        i64.store offset=32
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 6
        f32.const 0x0p+0 (;=0;)
        f32.const 0x0p+0 (;=0;)
        call $fn_292
        local.get 0
        local.get 6
        i64.load offset=32
        i64.store offset=68 align=4
        local.get 0
        local.get 6
        v128.load offset=16
        v128.store offset=52 align=4
        local.get 0
        local.get 6
        v128.load
        v128.store offset=36 align=4
        i32.const 0
        local.set 4
        local.get 0
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.set 1
        local.get 0
        i32.load
        local.tee 2
        if  ;; label = @3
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
        local.get 6
        local.get 4
        i32.store offset=12
        local.get 6
        local.get 1
        i32.store offset=8
        local.get 6
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 80
        i32.add
        local.get 6
        local.get 0
        i32.const 36
        i32.add
        call $fn_415
        br 1 (;@1;)
      end
      local.get 3
      f32.load offset=4
      local.set 12
      local.get 3
      f32.load offset=8
      local.set 14
      local.get 3
      f32.load offset=12
      local.set 15
      local.get 6
      local.get 3
      f32.load
      local.tee 16
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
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
      local.tee 7
      i32.store offset=2880
      local.get 6
      local.get 15
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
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
      local.tee 8
      i32.store offset=2892
      local.get 6
      local.get 14
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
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
      i32.store offset=2888
      local.get 6
      local.get 12
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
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
      local.tee 10
      i32.store offset=2884
      block  ;; label = @2
        local.get 16
        local.get 7
        f32.convert_i32_s
        f32.ne
        br_if 0 (;@2;)
        local.get 12
        local.get 10
        f32.convert_i32_s
        f32.ne
        br_if 0 (;@2;)
        local.get 14
        local.get 9
        f32.convert_i32_s
        f32.ne
        br_if 0 (;@2;)
        local.get 15
        local.get 8
        f32.convert_i32_s
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        i32.load
        i64.load offset=20 align=4
        i64.store offset=8 align=4
        local.get 6
        i64.const 0
        i64.store align=4
        local.get 6
        i32.const 2880
        i32.add
        local.tee 7
        local.get 7
        local.get 6
        call $fn_248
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
          local.get 6
          i64.const 69784829952
          i64.store offset=32
          local.get 6
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 6
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.const 0x0p+0 (;=0;)
          call $fn_292
          local.get 0
          local.get 6
          i64.load offset=32
          i64.store offset=68 align=4
          local.get 0
          local.get 6
          v128.load offset=16
          v128.store offset=52 align=4
          local.get 0
          local.get 6
          v128.load
          v128.store offset=36 align=4
          i32.const 0
          local.set 4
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
          local.get 6
          local.get 4
          i32.store offset=12
          local.get 6
          local.get 1
          i32.store offset=8
          local.get 6
          i64.const 0
          i64.store align=4
          local.get 0
          i32.const 80
          i32.add
          local.get 6
          local.get 0
          i32.const 36
          i32.add
          call $fn_415
          br 2 (;@1;)
        end
        local.get 1
        i32.load
        local.set 7
        local.get 2
        i32.load
        local.set 9
        i32.const 0
        local.set 8
        local.get 2
        i32.const 0
        i32.store
        local.get 6
        local.get 9
        i32.store offset=2872
        local.get 6
        i32.const 2876
        i32.add
        local.get 7
        local.get 6
        i32.const 2880
        i32.add
        local.get 6
        i32.const 2872
        i32.add
        local.get 7
        i32.load
        i32.load offset=16
        call_indirect (type 6)
        block  ;; label = @3
          local.get 6
          i32.load offset=2872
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
        local.get 6
        i32.const 362396
        v128.load align=4
        v128.store offset=16 align=4
        local.get 6
        i32.load offset=2876
        local.set 7
        local.get 6
        i32.const 0
        i32.store offset=2876
        local.get 6
        i32.const 0
        i32.store offset=4
        local.get 6
        local.get 7
        i32.store
        local.get 6
        i32.const 3
        i32.store offset=32
        local.get 6
        i32.const 362388
        i64.load align=4
        i64.store offset=8 align=4
        local.get 6
        i32.load offset=2880
        local.set 2
        local.get 6
        i32.load offset=2884
        local.set 9
        local.get 6
        i32.const 2832
        i32.add
        local.tee 10
        i64.const 69784829952
        i64.store
        local.get 6
        i32.const 2816
        i32.add
        local.tee 11
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=2800
        local.get 6
        i32.const 2800
        i32.add
        local.get 2
        f32.convert_i32_s
        local.get 9
        f32.convert_i32_s
        call $fn_292
        local.get 6
        local.get 10
        i64.load
        i64.store offset=68 align=4
        local.get 6
        local.get 11
        v128.load
        v128.store offset=52 align=4
        local.get 6
        local.get 6
        v128.load offset=2800
        v128.store offset=36 align=4
        local.get 6
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.set 2
        local.get 7
        if  ;; label = @3
          local.get 7
          i32.load offset=20
          local.get 7
          i32.load offset=12
          i32.sub
          local.set 8
          local.get 7
          i32.load offset=16
          local.get 7
          i32.load offset=8
          i32.sub
          local.set 2
        end
        local.get 6
        local.get 8
        i32.store offset=2812
        local.get 6
        local.get 2
        i32.store offset=2808
        local.get 6
        i64.const 0
        i64.store offset=2800 align=4
        local.get 6
        i32.const 80
        i32.add
        local.get 6
        i32.const 2800
        i32.add
        local.tee 7
        local.get 6
        i32.const 36
        i32.add
        call $fn_415
        local.get 6
        local.get 4
        v128.load align=4
        v128.store offset=2720 align=8
        local.get 6
        i32.const 2736
        i32.add
        local.tee 2
        local.get 3
        local.get 6
        i32.const 2720
        i32.add
        call $fn_5889
        local.get 7
        local.get 1
        i32.const 68
        i32.add
        local.get 2
        call $fn_700
        local.get 6
        i32.const 128
        i32.store offset=2772
        local.get 6
        local.get 6
        f32.load offset=2860
        f32.store offset=2768
        local.get 6
        local.get 6
        f32.load offset=2828
        f32.store offset=2764
        local.get 6
        local.get 6
        f32.load offset=2812
        f32.store offset=2760
        local.get 6
        local.get 6
        f32.load offset=2852
        f32.store offset=2756
        local.get 6
        local.get 6
        f32.load offset=2820
        f32.store offset=2752
        local.get 6
        local.get 6
        f32.load offset=2804
        f32.store offset=2748
        local.get 6
        local.get 6
        f32.load offset=2848
        f32.store offset=2744
        local.get 6
        local.get 6
        f32.load offset=2816
        f32.store offset=2740
        local.get 6
        local.get 6
        f32.load offset=2800
        f32.store offset=2736
        local.get 0
        local.get 6
        local.get 1
        local.get 2
        local.get 5
        call $fn_1740
        block  ;; label = @3
          local.get 6
          i32.load offset=76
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
          local.get 6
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
        local.get 6
        i32.load offset=2876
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
      local.get 1
      f32.load offset=68
      local.set 12
      local.get 1
      f32.load offset=84
      local.set 14
      local.get 1
      f32.load offset=116
      local.set 15
      local.get 1
      f32.load offset=72
      local.set 16
      local.get 1
      f32.load offset=88
      local.set 13
      local.get 1
      f32.load offset=120
      local.set 17
      local.get 1
      f32.load offset=80
      local.set 18
      local.get 1
      f32.load offset=96
      local.set 19
      local.get 1
      f32.load offset=128
      local.set 20
      local.get 6
      i32.const 128
      i32.store offset=36
      local.get 6
      local.get 20
      f32.store offset=32
      local.get 6
      local.get 19
      f32.store offset=28
      local.get 6
      local.get 18
      f32.store offset=24
      local.get 6
      local.get 17
      f32.store offset=20
      local.get 6
      local.get 13
      f32.store offset=16
      local.get 6
      local.get 16
      f32.store offset=12
      local.get 6
      local.get 15
      f32.store offset=8
      local.get 6
      local.get 14
      f32.store offset=4
      local.get 6
      local.get 12
      f32.store
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=2800 align=8
      local.get 6
      local.get 6
      i32.const 2800
      i32.add
      local.get 4
      call $fn_259
      drop
      local.get 6
      local.get 6
      f32.load offset=2812
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
      f32.ceil
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=2748
      local.get 6
      local.get 6
      i32.const 2808
      i32.add
      f32.load
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
      f32.ceil
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=2744
      local.get 6
      local.get 6
      f32.load offset=2804
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      f32.floor
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=2740
      local.get 6
      local.get 6
      f32.load offset=2800
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      f32.floor
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=2736
      local.get 6
      i32.const 2736
      i32.add
      local.tee 7
      local.get 7
      local.get 1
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
        local.get 6
        i64.const 69784829952
        i64.store offset=32
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 6
        f32.const 0x0p+0 (;=0;)
        f32.const 0x0p+0 (;=0;)
        call $fn_292
        local.get 0
        local.get 6
        i64.load offset=32
        i64.store offset=68 align=4
        local.get 0
        local.get 6
        v128.load offset=16
        v128.store offset=52 align=4
        local.get 0
        local.get 6
        v128.load
        v128.store offset=36 align=4
        i32.const 0
        local.set 4
        local.get 0
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.set 1
        local.get 0
        i32.load
        local.tee 2
        if  ;; label = @3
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
        local.get 6
        local.get 4
        i32.store offset=12
        local.get 6
        local.get 1
        i32.store offset=8
        local.get 6
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 80
        i32.add
        local.get 6
        local.get 0
        i32.const 36
        i32.add
        call $fn_415
        br 1 (;@1;)
      end
      local.get 6
      local.get 1
      local.get 6
      i32.const 2736
      i32.add
      i32.const 1
      i32.const 1
      i32.const 0
      call $fn_1347
      local.tee 7
      i32.load8_u offset=2692
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 2800
        i32.add
        local.tee 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 1
        i32.const 0
        i32.store offset=48
        local.get 1
        i64.const 4647714815446351872
        i64.store offset=40 align=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 1
        i64.const 4575657221408423936
        i64.store offset=32 align=4
        local.get 1
        local.get 1
        i32.load offset=48
        i32.const 1
        i32.or
        i32.store offset=48
        local.get 6
        local.get 4
        v128.load align=4
        v128.store offset=2720 align=8
        local.get 7
        local.get 2
        i32.load
        local.get 3
        local.get 6
        i32.const 2720
        i32.add
        local.get 5
        local.get 1
        i32.const 0
        call $fn_1493
        local.get 1
        call $fn_249
        drop
      end
      local.get 0
      local.get 7
      call $fn_1346
      local.get 7
      i32.load8_u offset=2692
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      call $fn_542
      drop
    end
    local.get 6
    i32.const 2912
    i32.add
    global.set 0)
  ;; Function 5192
  ;; Public source: skif::(anonymous namespace)::downscale_step_count(float) | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_5192 (type 63) (param f32) (result i32)
    (local i32 i32 f32)
    f32.const 0x1p+0 (;=1;)
    local.get 0
    f32.div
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
    i32.const 1
    i32.sub
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.clz
    local.tee 1
    i32.const 31
    i32.xor
    local.tee 2
    i32.const 32
    local.get 1
    i32.sub
    local.get 0
    i32.const 1
    local.get 2
    i32.shl
    f32.convert_i32_s
    f32.mul
    f32.const 0x1.ff7ceep-1 (;=0.999;)
    f32.const 0x1.ccccccp-1 (;=0.9;)
    local.get 1
    i32.const 31
    i32.eq
    select
    f32.ge
    select)
  ;; Function 5193
  (func $fn_5193 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 6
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
      block  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.get 1
        f32.load offset=68
        f32.div
        local.tee 12
        local.get 1
        f32.load offset=60
        f32.mul
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 1
        f32.load offset=64
        f32.mul
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          i32.const 0
          f32.const 0x1p+0 (;=1;)
          local.get 12
          local.get 1
          f32.load offset=36
          f32.mul
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          drop
          i32.const 0
          f32.const 0x0p+0 (;=0;)
          local.get 12
          local.get 1
          f32.load offset=40
          f32.mul
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
          f32.load offset=44
          local.get 12
          f32.mul
          local.tee 13
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          local.get 13
          f32.sub
          f32.abs
          f32.const 0x1.0624dep-10 (;=0.001;)
          f32.le
        end
        local.set 8
        f32.const 0x0p+0 (;=0;)
        local.get 12
        local.get 1
        f32.load offset=48
        f32.mul
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        f32.const 0x1p+0 (;=1;)
        local.get 12
        local.get 1
        f32.load offset=52
        f32.mul
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 1
        f32.load offset=56
        f32.mul
        local.tee 12
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.get 12
        f32.sub
        f32.abs
        f32.const 0x1.0624dep-10 (;=0.001;)
        f32.le
        local.set 7
      end
      local.get 6
      local.get 5
      v128.load align=4
      v128.store offset=16 align=8
      local.get 1
      i32.const 908636
      local.get 6
      i32.const 16
      i32.add
      i32.const 2
      call $fn_1345
      local.set 9
      local.get 6
      local.get 3
      i64.load offset=16 align=4
      i64.store offset=128
      local.get 6
      local.get 3
      v128.load align=4
      v128.store offset=112 align=8
      local.get 4
      i32.const 2
      i32.and
      local.set 10
      local.get 7
      local.get 8
      i32.and
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=76
          local.tee 3
          if  ;; label = @4
            i32.const 1
            local.set 4
            local.get 3
            i32.const 0
            local.get 6
            i32.const 140
            i32.add
            local.get 3
            i32.load
            i32.load offset=52
            call_indirect (type 5)
            i32.eqz
            br_if 2 (;@2;)
            local.get 6
            i32.load offset=140
            i32.const 14
            i32.gt_s
            br_if 2 (;@2;)
          end
          local.get 1
          i32.load
          i32.load offset=28
          local.get 2
          i32.load offset=308
          call $via_image_reinterpret_color_space_1028
          br_if 0 (;@3;)
          i32.const 1
          local.set 4
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=112
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 4
            if  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=19 align=1
                local.get 6
                local.get 6
                i32.load offset=31 align=1
                i32.store offset=132 align=1
                local.get 6
                i32.const 0
                i32.store8 offset=116
                local.get 6
                local.get 6
                v128.load offset=16 align=1
                v128.store offset=117 align=1
                local.get 6
                i32.const 1
                local.get 4
                local.get 3
                local.get 3
                local.get 4
                i32.lt_s
                select
                local.tee 3
                local.get 3
                i32.const 1
                i32.le_s
                select
                i32.store offset=112
                br 3 (;@3;)
              end
              local.get 6
              i32.load offset=128
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.load offset=24
                local.tee 8
                i32.const 1
                i32.eq
                local.set 7
                br 2 (;@4;)
              end
              local.get 6
              local.get 1
              i64.load offset=24 align=4
              i64.store offset=128
              local.get 6
              local.get 1
              v128.load offset=8 align=4
              v128.store offset=112 align=8
              br 2 (;@3;)
            end
            local.get 1
            i32.load offset=24
            local.tee 8
            i32.const 1
            i32.eq
            local.set 7
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=12
            i32.eqz
            if  ;; label = @5
              local.get 7
              local.get 6
              i32.load8_u offset=116
              i32.and
              br_if 2 (;@3;)
              local.get 6
              i32.load offset=128
              local.set 4
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 6
              i32.load offset=128
              local.tee 4
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 6
                i32.load8_u offset=116
                i32.const 1
                i32.ne
                br_if 2 (;@4;)
                local.get 1
                f32.load offset=16
                local.get 6
                f32.load offset=120
                f32.ne
                br_if 1 (;@5;)
                local.get 1
                f32.load offset=20
                local.get 6
                f32.load offset=124
                f32.ne
                br_if 1 (;@5;)
              end
              local.get 6
              local.get 1
              i64.load offset=24 align=4
              i64.store offset=128
              local.get 6
              local.get 1
              v128.load offset=8 align=4
              v128.store offset=112 align=8
              br 2 (;@3;)
            end
            local.get 7
            br_if 1 (;@3;)
          end
          local.get 7
          local.get 4
          i32.const 1
          i32.eq
          i32.and
          br_if 0 (;@3;)
          local.get 11
          local.get 4
          i32.eqz
          i32.and
          br_if 0 (;@3;)
          local.get 8
          local.get 10
          i32.or
          if  ;; label = @4
            i32.const 1
            local.set 4
            br 2 (;@2;)
          end
          local.get 6
          local.get 1
          i64.load offset=24 align=4
          i64.store offset=128
          local.get 6
          local.get 1
          v128.load offset=8 align=4
          v128.store offset=112 align=8
        end
        local.get 9
        i32.const 4
        i32.and
        i32.const 2
        i32.shr_u
        local.set 4
      end
      block  ;; label = @2
        local.get 6
        i32.load offset=112
        br_if 0 (;@2;)
        local.get 6
        i32.load8_u offset=116
        br_if 0 (;@2;)
        local.get 6
        f32.load offset=120
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        f32.load offset=124
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=128
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 11
        i32.or
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=132
        local.get 10
        i32.or
        br_if 0 (;@2;)
        local.get 6
        i64.const 0
        i64.store offset=128
        local.get 6
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=112 align=8
      end
      local.get 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 6
            local.get 5
            v128.load align=4
            v128.store align=8
            local.get 6
            i32.const 16
            i32.add
            local.tee 3
            local.get 1
            local.get 2
            local.get 6
            i32.const 0
            call $fn_1506
            local.get 6
            i32.load offset=16
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            local.get 5
            v128.load align=4
            v128.store offset=144 align=8
            local.get 0
            local.get 3
            local.get 2
            local.get 6
            i32.const 112
            i32.add
            local.get 3
            i32.const 908636
            local.get 6
            i32.const 144
            i32.add
            i32.const 2
            call $fn_1345
            call $fn_2491
            block  ;; label = @5
              local.get 6
              i32.load offset=92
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
            local.get 6
            i32.load offset=16
            local.tee 0
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            br 3 (;@1;)
          end
          local.get 6
          i32.const 16
          i32.add
          local.get 1
          local.get 2
          local.get 6
          i32.const 112
          i32.add
          local.get 9
          call $fn_2491
          local.get 6
          i32.load offset=16
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 6
          i32.load offset=92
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
          local.get 6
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
        i32.const 0
      end
      i32.store
    end
    local.get 6
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 5194
  ;; Public source: skif::FilterResult::draw(skif::Context const&, SkDevice*, SkBlender const*) const | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_5194 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 f32)
    local.get 2
    local.get 1
    v128.load offset=4 align=4
    v128.store offset=44 align=4
    local.get 2
    local.get 1
    v128.load offset=20 align=4
    v128.store offset=60 align=4
    local.get 2
    local.get 1
    v128.load offset=52 align=4
    v128.store offset=92 align=4
    local.get 2
    local.get 1
    v128.load offset=36 align=4
    v128.store offset=76 align=4
    local.get 2
    i32.const 1
    i32.store8 offset=276
    local.get 2
    v128.load offset=236 align=4
    local.set 4
    local.get 2
    local.get 2
    f32.load offset=44
    f32.store offset=236
    local.get 2
    local.get 2
    f32.load offset=48
    f32.store offset=248
    local.get 2
    v128.load offset=252 align=4
    local.set 5
    local.get 2
    local.get 2
    f32.load offset=56
    f32.store offset=260
    local.get 2
    local.get 2
    f32.load offset=60
    f32.store offset=240
    local.get 2
    local.get 2
    f32.load offset=92
    f32.store offset=244
    local.get 2
    local.get 2
    f32.load offset=64
    f32.store offset=252
    local.get 2
    local.get 2
    f32.load offset=96
    f32.store offset=256
    local.get 2
    local.get 2
    f32.load offset=72
    f32.store offset=264
    local.get 2
    f32.load offset=268
    local.set 6
    local.get 2
    local.get 2
    f32.load offset=104
    f32.store offset=268
    local.get 2
    i32.const 128
    i32.store offset=272
    local.get 0
    local.get 1
    local.get 2
    i32.const 1
    local.get 3
    call $fn_2492
    local.get 2
    i32.const 1
    i32.store8 offset=276
    local.get 2
    i32.const 128
    i32.store offset=272
    local.get 2
    local.get 6
    f32.store offset=268
    local.get 2
    local.get 5
    v128.store offset=252 align=4
    local.get 2
    local.get 4
    v128.store offset=236 align=4
    local.get 2
    local.get 6
    f32.store offset=104
    local.get 2
    i32.const 0
    i32.store offset=100
    local.get 2
    local.get 5
    f32x4.extract_lane 1
    f32.store offset=96
    local.get 2
    local.get 4
    f32x4.extract_lane 2
    f32.store offset=92
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
    v128.store offset=76 align=4
    local.get 2
    local.get 5
    f32x4.extract_lane 3
    f32.store offset=72
    local.get 2
    i32.const 0
    i32.store offset=68
    local.get 2
    local.get 5
    f32x4.extract_lane 0
    f32.store offset=64
    local.get 2
    local.get 4
    f32x4.extract_lane 1
    f32.store offset=60
    local.get 2
    local.get 5
    f32x4.extract_lane 2
    f32.store offset=56
    local.get 2
    i32.const 0
    i32.store offset=52
    local.get 2
    local.get 4
    f32x4.extract_lane 3
    f32.store offset=48
    local.get 2
    local.get 4
    f32x4.extract_lane 0
    f32.store offset=44)
  ;; Function 5195
  ;; Public source: skcms_ApproximatelyEqualProfiles | modules/skcms/skcms.cc | match: exact
  ;; Direct call path from pencil_images_deferred_from_encoded_data
  (func $via_images_deferred_from_encoded_data_5195 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 512
    i32.sub
    local.tee 2
    global.set 0
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 956
      call $fn_219
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      local.get 0
      i32.load offset=8
      i32.const 1129142603
      i32.eq
      local.tee 4
      local.get 1
      i32.load offset=8
      i32.const 1129142603
      i32.ne
      i32.eq
      br_if 0 (;@1;)
      i32.const 128496
      i32.const 12
      i32.const 10
      local.get 4
      select
      local.tee 5
      local.get 0
      local.get 2
      i32.const 256
      i32.add
      i32.const 10
      i32.const 1
      i32.const 127508
      i32.const 63
      i32.const 84
      local.get 4
      select
      local.tee 4
      call $via_images_deferred_from_encoded_data_3325
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
      i32.const 128496
      local.get 5
      local.get 1
      local.get 2
      i32.const 10
      i32.const 1
      i32.const 127508
      local.get 4
      call $via_images_deferred_from_encoded_data_3325
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 2
        i32.const 256
        i32.add
        local.get 0
        i32.add
        i32.load8_u
        local.get 0
        local.get 2
        i32.add
        i32.load8_u
        i32.sub
        local.tee 1
        local.get 1
        i32.const 31
        i32.shr_s
        local.tee 1
        i32.xor
        local.get 1
        i32.sub
        local.tee 1
        i32.const 2
        i32.lt_u
        local.set 3
        local.get 1
        i32.const 1
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        i32.const 252
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 512
    i32.add
    global.set 0
    local.get 3)
  ;; Function 5196
  ;; Public source: skif::LayerSpace<SkIRect>::relevantSubset(skif::LayerSpace<SkIRect>, SkTileMode) const | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_5196 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        br_table 0 (;@2;) 1 (;@1;) 1 (;@1;) 0 (;@2;) 1 (;@1;)
      end
      local.get 0
      local.get 0
      local.get 2
      call $fn_248
      br_if 0 (;@1;)
      local.get 3
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 4
      local.get 0
      v128.load align=4
      v128.store offset=32 align=8
      local.get 4
      local.get 2
      v128.load align=4
      v128.store offset=16 align=8
      local.get 4
      local.get 4
      i32.const 32
      i32.add
      local.get 4
      i32.const 16
      i32.add
      call $fn_1934
      local.get 0
      local.get 4
      v128.load align=8
      v128.store align=4
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5197
  ;; Public source: skif::Mapping::adjustLayerSpace(SkM44 const&) | src/core/SkImageFilterTypes.cpp | match: likely
  (func $fn_5197 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 361776
    v128.load align=4
    v128.store offset=48 align=8
    local.get 2
    i32.const 361760
    v128.load align=4
    v128.store offset=32 align=8
    local.get 2
    i32.const 361744
    v128.load align=4
    v128.store offset=16 align=8
    local.get 2
    i32.const 361728
    v128.load align=4
    v128.store align=8
    local.get 1
    local.get 2
    call $fn_2130
    local.tee 4
    if  ;; label = @1
      local.get 0
      i32.const -64
      i32.sub
      local.tee 3
      local.get 1
      local.get 3
      call $fn_700
      local.get 0
      i32.const 128
      i32.add
      local.tee 3
      local.get 1
      local.get 3
      call $fn_700
      local.get 0
      local.get 0
      local.get 2
      call $fn_700
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 4)
  ;; Function 5198
  ;; Public source: skif::(anonymous namespace)::decompose_transform(SkMatrix const&, SkPoint, SkMatrix*, SkMatrix*) | src/core/SkImageFilterTypes.cpp | match: close
  (func $fn_5198 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 4
      i32.const 40
      i32.add
      local.get 2
      call $fn_1534
      if  ;; label = @2
        local.get 4
        i64.const 69784829952
        i64.store offset=32
        local.get 4
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 4
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 4
        local.get 4
        f32.load offset=40
        local.get 4
        f32.load offset=44
        call $fn_462
        br 1 (;@1;)
      end
      f32.const 0x1p+0 (;=1;)
      f32.const 0x1p+0 (;=1;)
      local.get 0
      local.get 1
      call $fn_2565
      local.tee 5
      f32.sqrt
      local.get 5
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      select
      local.get 5
      local.get 5
      f32.sub
      local.tee 5
      local.get 5
      f32.ne
      select
      local.set 5
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 0
        v128.load align=4
        v128.store align=4
        local.get 2
        local.get 0
        i64.load offset=32 align=4
        i64.store offset=32 align=4
        local.get 2
        local.get 0
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 2
        f32.const 0x1p+0 (;=1;)
        local.get 5
        f32.div
        local.tee 6
        local.get 6
        call $fn_972
      end
      local.get 4
      i64.const 69784829952
      i64.store offset=32
      local.get 4
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=16
      local.get 4
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store
      local.get 4
      local.get 5
      local.get 5
      call $fn_462
    end
    local.get 3
    local.get 4
    i64.load offset=32
    i64.store offset=32 align=4
    local.get 3
    local.get 4
    v128.load offset=16
    v128.store offset=16 align=4
    local.get 3
    local.get 4
    v128.load
    v128.store align=4
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 5199
  ;; Initial table slot: 3167, 3170
  (func $fn_5199 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 29
    i32.sub)
