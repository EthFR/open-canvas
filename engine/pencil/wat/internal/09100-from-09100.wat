  ;; Function 9100
  ;; Initial table slot: 84
  (func $fn_9100 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          i32.add
          i32.lt_u
          local.get 4
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 6
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.lt_u
          local.get 1
          local.get 6
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 4
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 8
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.set 6
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 5
            i32.const 3
            i32.shl
            local.tee 7
            i32.add
            local.tee 9
            v128.load align=4
            local.tee 10
            local.get 9
            v128.load offset=16 align=4
            local.tee 11
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 14
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            local.get 10
            local.get 11
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 15
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 4
            local.get 7
            i32.add
            local.tee 7
            v128.load align=4
            local.tee 12
            local.get 7
            v128.load offset=16 align=4
            local.tee 13
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 16
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 12
            local.get 13
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 17
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            i32.const 2
            i32x4.shr_u
            local.get 14
            i32.const 24
            i32x4.shr_u
            local.get 15
            i32.const 24
            i32x4.shr_u
            i32x4.add
            local.get 16
            i32.const 24
            i32x4.shr_u
            i32x4.add
            local.get 17
            i32.const 24
            i32x4.shr_u
            i32x4.add
            i32.const 6
            i32x4.shl
            v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
            v128.and
            v128.or
            i32.const 16
            i32x4.shl
            local.get 10
            local.get 11
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            i32.const 8
            i16x8.shr_u
            local.get 10
            local.get 11
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            i32.const 8
            i16x8.shr_u
            i16x8.add
            local.get 12
            local.get 13
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            i32.const 8
            i16x8.shr_u
            i16x8.add
            local.get 12
            local.get 13
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            i32.const 8
            i16x8.shr_u
            i16x8.add
            i32.const 6
            i16x8.shl
            v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
            v128.and
            local.get 14
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            local.get 15
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 16
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 17
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32.const 2
            i16x8.shr_u
            v128.or
            i32x4.extend_low_i16x8_u
            v128.or
            v128.store align=4
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 4
        local.set 6
      end
      loop  ;; label = @2
        local.get 0
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 2
        i32.load
        local.tee 4
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 6
        i32.load
        local.tee 5
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 6
        i32.load offset=4
        local.tee 7
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        i32.const 2
        i32.shr_u
        local.get 1
        i32.const 24
        i32.shr_u
        local.get 4
        i32.const 24
        i32.shr_u
        i32.add
        local.get 5
        i32.const 24
        i32.shr_u
        i32.add
        local.get 7
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 6
        i32.shl
        i32.const 65280
        i32.and
        i32.or
        i32.const 16
        i32.shl
        local.get 1
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        local.get 4
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.get 5
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.get 7
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        i32.const 6
        i32.shl
        i32.const 65280
        i32.and
        local.get 1
        i32.const 255
        i32.and
        local.get 4
        i32.const 255
        i32.and
        i32.add
        local.get 5
        i32.const 255
        i32.and
        i32.add
        local.get 7
        i32.const 255
        i32.and
        i32.add
        i32.const 2
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get 6
        i32.const 8
        i32.add
        local.set 6
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9101
  ;; Public source: SkMakePixelRefWithProc(int, int, unsigned long, void*, void (*)(void*, void*), void*)::PixelRef::~PixelRef() | match: likely
  ;; Initial table slot: 3695
  (func $fn_9101 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=40
    local.get 0
    i32.load offset=92
    local.get 0
    i32.load offset=88
    call_indirect (type 2)
    local.get 0
    i32.const 943004
    i32.store
    local.get 0
    i32.const 52
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=48
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        call $fn_2017
        local.get 0
        i32.const 0
        i32.atomic.rmw8.xchg_u offset=84
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.atomic.load offset=48
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
        else
          loop  ;; label = @4
            i32.const 942992
            i32.const 2
            i32.atomic.rmw.add
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 0
          i32.const 0
          local.get 1
          i32.const 1
          i32.or
          local.tee 1
          i32.atomic.rmw.cmpxchg offset=48
          local.tee 3
          local.get 1
          local.get 3
          select
        end
        i32.const -2
        i32.and
        call $fn_1729
        br 1 (;@1;)
      end
      local.get 2
      call $fn_2014
    end
    local.get 2
    call $fn_962
    local.get 0
    call $free)
  ;; Function 9102
  ;; Public source: SkMakePixelRefWithProc(int, int, unsigned long, void*, void (*)(void*, void*), void*)::PixelRef::~PixelRef() | src/core/SkPixelRef.cpp | match: likely
  ;; Initial table slot: 3694
  (func $fn_9102 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=40
    local.get 0
    i32.load offset=92
    local.get 0
    i32.load offset=88
    call_indirect (type 2)
    local.get 0
    i32.const 943004
    i32.store
    local.get 0
    i32.const 52
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=48
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        call $fn_2017
        local.get 0
        i32.const 0
        i32.atomic.rmw8.xchg_u offset=84
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.atomic.load offset=48
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
        else
          loop  ;; label = @4
            i32.const 942992
            i32.const 2
            i32.atomic.rmw.add
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 0
          i32.const 0
          local.get 1
          i32.const 1
          i32.or
          local.tee 1
          i32.atomic.rmw.cmpxchg offset=48
          local.tee 3
          local.get 1
          local.get 3
          select
        end
        i32.const -2
        i32.and
        call $fn_1729
        local.get 2
        call $fn_962
        local.get 0
        return
      end
      local.get 2
      call $fn_2014
    end
    local.get 2
    call $fn_962
    local.get 0)
  ;; Function 9103
  ;; Public source: SkPixelRef::~SkPixelRef() | match: likely
  ;; Initial table slot: 3693
  (func $fn_9103 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 943004
    i32.store
    local.get 0
    i32.const 52
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.atomic.load offset=48
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        call $fn_2017
        local.get 0
        i32.const 0
        i32.atomic.rmw8.xchg_u offset=84
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.atomic.load offset=48
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
        else
          loop  ;; label = @4
            i32.const 942992
            i32.const 2
            i32.atomic.rmw.add
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 0
          i32.const 0
          local.get 1
          i32.const 1
          i32.or
          local.tee 1
          i32.atomic.rmw.cmpxchg offset=48
          local.tee 3
          local.get 1
          local.get 3
          select
        end
        i32.const -2
        i32.and
        call $fn_1729
        br 1 (;@1;)
      end
      local.get 2
      call $fn_2014
    end
    local.get 2
    call $fn_962
    local.get 0
    call $free)
  ;; Function 9104
  ;; Initial table slot: 83
  (func $fn_9104 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 5
      local.get 2
      i32.add
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.tee 7
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.lt_u
          local.get 6
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 5
          local.get 8
          i32.lt_u
          local.get 0
          local.get 2
          local.get 7
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 7
          i32.lt_u
          local.get 1
          local.get 8
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 5
          local.get 3
          i32.const 2147483644
          i32.and
          local.tee 10
          i32.const 3
          i32.shl
          local.tee 2
          i32.add
          local.set 7
          local.get 2
          local.get 6
          i32.add
          local.set 8
          local.get 1
          local.get 2
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 0
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            local.get 1
            local.get 9
            i32.const 3
            i32.shl
            local.tee 11
            i32.add
            local.tee 4
            v128.load align=4
            local.tee 12
            local.get 4
            v128.load offset=16 align=4
            local.tee 13
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 18
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            local.get 12
            local.get 13
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 19
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 5
            local.get 11
            i32.add
            local.tee 4
            v128.load align=4
            local.tee 14
            local.get 4
            v128.load offset=16 align=4
            local.tee 15
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 20
            i32.const 15
            i32x4.shr_u
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.get 14
            local.get 15
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 21
            i32.const 15
            i32x4.shr_u
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.get 6
            local.get 11
            i32.add
            local.tee 4
            v128.load align=4
            local.tee 16
            local.get 4
            v128.load offset=16 align=4
            local.tee 17
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 22
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 16
            local.get 17
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 23
            i32.const 16
            i32x4.shr_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            i32.const 3
            i32x4.shr_u
            local.get 18
            i32.const 24
            i32x4.shr_u
            local.get 19
            i32.const 24
            i32x4.shr_u
            i32x4.add
            local.get 20
            i32.const 23
            i32x4.shr_u
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.get 22
            i32.const 24
            i32x4.shr_u
            i32x4.add
            local.get 21
            i32.const 23
            i32x4.shr_u
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.get 23
            i32.const 24
            i32x4.shr_u
            i32x4.add
            i32.const 5
            i32x4.shl
            v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
            v128.and
            v128.or
            i32.const 16
            i32x4.shl
            local.get 12
            local.get 13
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            i32.const 8
            i16x8.shr_u
            local.get 12
            local.get 13
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            i32.const 8
            i16x8.shr_u
            i16x8.add
            local.get 14
            local.get 15
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            i32.const 7
            i16x8.shr_u
            v128.const i32x4 0x01fe01fe 0x01fe01fe 0x01fe01fe 0x01fe01fe
            v128.and
            i16x8.add
            local.get 16
            local.get 17
            i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
            i32.const 8
            i16x8.shr_u
            i16x8.add
            local.get 14
            local.get 15
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            i32.const 7
            i16x8.shr_u
            v128.const i32x4 0x01fe01fe 0x01fe01fe 0x01fe01fe 0x01fe01fe
            v128.and
            i16x8.add
            local.get 16
            local.get 17
            i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
            i32.const 8
            i16x8.shr_u
            i16x8.add
            i32.const 5
            i16x8.shl
            v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
            v128.and
            local.get 18
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            local.get 19
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 20
            i32.const 1
            i32x4.shl
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.get 22
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            local.get 21
            i32.const 1
            i32x4.shl
            v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
            v128.and
            i32x4.add
            local.get 23
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i32x4.add
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
            i32.const 3
            i16x8.shr_u
            v128.or
            i32x4.extend_low_i16x8_u
            v128.or
            v128.store align=4
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 10
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 2
        local.get 6
        local.set 8
        local.get 5
        local.set 7
      end
      loop  ;; label = @2
        local.get 0
        local.get 10
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.load offset=4
        local.tee 9
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 2
        i32.load
        local.tee 11
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 7
        i32.load
        local.tee 4
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.get 7
        i32.load offset=4
        local.tee 5
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.get 8
        i32.load
        local.tee 6
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 8
        i32.load offset=4
        local.tee 1
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        i32.const 3
        i32.shr_u
        local.get 9
        i32.const 24
        i32.shr_u
        local.get 11
        i32.const 24
        i32.shr_u
        i32.add
        local.get 4
        i32.const 23
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.get 6
        i32.const 24
        i32.shr_u
        i32.add
        local.get 5
        i32.const 23
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.get 1
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 5
        i32.shl
        i32.const 65280
        i32.and
        i32.or
        i32.const 16
        i32.shl
        local.get 9
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        local.get 11
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.get 4
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.get 6
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.get 5
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.get 1
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        i32.const 5
        i32.shl
        i32.const 65280
        i32.and
        local.get 9
        i32.const 255
        i32.and
        local.get 11
        i32.const 255
        i32.and
        i32.add
        local.get 4
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        i32.add
        local.get 6
        i32.const 255
        i32.and
        i32.add
        local.get 5
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        i32.add
        local.get 1
        i32.const 255
        i32.and
        i32.add
        i32.const 8184
        i32.and
        i32.const 3
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get 8
        i32.const 8
        i32.add
        local.set 8
        local.get 7
        i32.const 8
        i32.add
        local.set 7
        local.get 2
        i32.const 8
        i32.add
        local.set 2
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9105
  ;; Public source: (anonymous namespace)::MipMapRec::diagnostic_only_getDiscardable() const | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3691
  (func $fn_9105 (type 1) (param i32) (result i32)
    i32.const 0
    local.get 0
    i32.load offset=52
    local.tee 0
    i32.load offset=16
    local.get 0
    i32.load8_u offset=20
    select)
  ;; Function 9106
  ;; Public source: (anonymous namespace)::MipMapRec::getCategory() const | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3690
  (func $fn_9106 (type 1) (param i32) (result i32)
    i32.const 45693)
  ;; Function 9107
  ;; Public source: (anonymous namespace)::MipMapRec::bytesUsed() const | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3689
  (func $fn_9107 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=52
    i32.load offset=28
    i32.const 40
    i32.add)
  ;; Function 9108
  ;; Public source: (anonymous namespace)::MipMapRec::~MipMapRec() | match: likely
  ;; Initial table slot: 3687
  (func $fn_9108 (type 0) (param i32)
    local.get 0
    i32.const 942960
    i32.store
    local.get 0
    i32.load offset=52
    i32.const 1
    call $via_image_make_copy_with_default_mipmaps_287
    local.get 0
    call $free)
  ;; Function 9109
  ;; Public source: (anonymous namespace)::MipMapRec::~MipMapRec() | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3686
  (func $fn_9109 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 942960
    i32.store
    local.get 0
    i32.load offset=52
    i32.const 1
    call $via_image_make_copy_with_default_mipmaps_287
    local.get 0)
  ;; Function 9110
  ;; Initial table slot: 3676
  (func $fn_9110 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 52
    i32.add
    local.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw.sub offset=52
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      call $fn_253
    end
    local.get 1
    local.get 1
    i32.load offset=100
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=100
    block  ;; label = @1
      local.get 1
      i32.load offset=64
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=16
      call_indirect (type 0)
      local.get 1
      i32.const 0
      i32.store8 offset=104
    end
    local.get 0
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_255
    end)
  ;; Function 9111
  ;; Public source: SkBitmapCache::Rec::diagnostic_only_getDiscardable() const | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3685
  (func $fn_9111 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=64)
  ;; Function 9112
  ;; Public source: SkBitmapCache::Rec::getCategory() const | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3684
  (func $fn_9112 (type 1) (param i32) (result i32)
    i32.const 45599)
  ;; Function 9113
  ;; Public source: SkBitmapCache::Rec::postAddInstall(void*) | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3683
  (func $fn_9113 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_5114
    drop)
  ;; Function 9114
  ;; Initial table slot: 82
  (func $fn_9114 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 2
      i32.const 24
      i32.shr_u
      local.set 4
      local.get 2
      i32.const 255
      i32.and
      local.set 8
      local.get 2
      i32.const 65280
      i32.and
      i32.const 8
      i32.shr_u
      local.set 5
      local.get 2
      i32.const 16
      i32.shr_u
      i32.const 255
      i32.and
      local.set 2
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 4
        i32.add
        local.tee 9
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        local.get 9
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 6
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32x4.splat
        local.set 13
        local.get 4
        i32x4.splat
        local.set 14
        local.get 8
        i32x4.splat
        local.set 15
        local.get 5
        i16x8.splat
        local.set 16
        loop  ;; label = @3
          local.get 0
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          local.get 9
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          v128.load align=4
          local.tee 18
          local.get 2
          v128.load offset=16 align=4
          local.tee 12
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 19
          i32.const 23
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 14
          local.get 18
          local.get 12
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 17
          i32.const 24
          i32x4.shr_u
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 14
          i32x4.add
          i32.const 6
          i32x4.shl
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 19
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 13
          local.get 17
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.tee 13
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 13
          i32x4.add
          i32.const 2
          i32x4.shr_u
          v128.or
          i32.const 16
          i32x4.shl
          local.get 18
          local.get 12
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 7
          i16x8.shr_u
          v128.const i32x4 0x01fe01fe 0x01fe01fe 0x01fe01fe 0x01fe01fe
          v128.and
          local.get 16
          local.get 17
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.tee 12
          i32.const 16
          i32x4.shr_u
          local.get 17
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          local.tee 16
          i8x16.shuffle 6 7 16 17 18 19 20 21 0 1 0 1 0 1 0 1
          i16x8.add
          local.get 16
          i16x8.add
          i32.const 6
          i16x8.shl
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 19
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 15
          local.get 12
          local.get 17
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.tee 12
          v128.or
          local.tee 15
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 12
          i32x4.add
          local.get 15
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 2
          i16x8.shr_u
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          i32x4.extend_low_i16x8_u
          v128.or
          v128.store align=4
          local.get 7
          i32.const 4
          i32.add
          local.tee 7
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 6
        i32.eq
        br_if 1 (;@1;)
        local.get 13
        i32x4.extract_lane 3
        local.set 2
        local.get 14
        i32x4.extract_lane 3
        local.set 4
        local.get 15
        i32x4.extract_lane 3
        local.set 8
        local.get 16
        i16x8.extract_lane_u 3
        local.set 5
      end
      loop  ;; label = @2
        local.get 0
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.load offset=8
        local.tee 10
        i32.const 24
        i32.shr_u
        local.tee 7
        local.get 1
        i32.load offset=4
        local.tee 11
        i32.const 23
        i32.shr_u
        i32.const 510
        i32.and
        local.get 4
        i32.add
        i32.add
        i32.const 6
        i32.shl
        i32.const 65280
        i32.and
        local.get 10
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 9
        local.get 11
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        local.get 2
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.or
        i32.const 16
        i32.shl
        local.get 10
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        local.tee 4
        i32.const 16
        i32.shr_u
        local.tee 2
        local.get 11
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        local.get 5
        i32.add
        i32.add
        i32.const 6
        i32.shl
        i32.const 65280
        i32.and
        local.get 10
        i32.const 255
        i32.and
        local.tee 5
        local.get 11
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        local.get 8
        i32.add
        i32.add
        i32.const 2
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.or
        i32.store
        local.get 4
        local.get 5
        i32.or
        local.set 8
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        local.set 5
        local.get 7
        local.set 4
        local.get 9
        local.set 2
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9115
  ;; Public source: SkBitmapCache::Rec::canBePurged() | src/core/SkBitmapCache.cpp | match: likely
  ;; Initial table slot: 3682
  (func $fn_9115 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 52
    i32.add
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=52
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    i32.load offset=100
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=52
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end
    i32.eqz)
  ;; Function 9116
  ;; Public source: SkBitmapCache::Rec::bytesUsed() const | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3681
  (func $fn_9116 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 72
    i32.add
    local.get 0
    i32.load offset=92
    call $fn_857
    i32.const 40
    i32.add)
  ;; Function 9117
  ;; Public source: SkBitmapCache::Rec::~Rec() | match: likely
  ;; Initial table slot: 3679
  (func $fn_9117 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 942920
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=64
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=104
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=68
    call $free_if_nonzero_208
    local.get 0
    i32.const 72
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.load offset=64
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 52
    i32.add
    call $fn_339
    drop
    local.get 0
    call $free)
  ;; Function 9118
  ;; Public source: SkBitmapCache::Rec::~Rec() | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3678
  (func $fn_9118 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 942920
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=64
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=104
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=68
    call $free_if_nonzero_208
    local.get 0
    i32.const 72
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.load offset=64
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 52
    i32.add
    call $fn_339
    drop
    local.get 0)
  ;; Function 9119
  ;; Public source: (anonymous namespace)::MipMapRec::Finder(SkResourceCache::Rec const&, void*) | src/core/SkBitmapCache.cpp | match: exact
  ;; Initial table slot: 3677
  (func $fn_9119 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=52
    local.tee 0
    i32.const 0
    call $fn_468
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.store
    end
    local.get 2
    i32.const 0
    i32.ne)
  ;; Function 9120
  ;; Initial table slot: 3675
  (func $fn_9120 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    call $fn_5114)
  ;; Function 9121
  ;; Initial table slot: 81
  (func $fn_9121 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 9
      i32.load
      local.tee 6
      i32.const 255
      i32.and
      local.get 1
      i32.load
      local.tee 5
      i32.const 255
      i32.and
      i32.add
      local.set 12
      local.get 6
      i32.const 24
      i32.shr_u
      local.get 5
      i32.const 24
      i32.shr_u
      i32.add
      local.set 13
      local.get 6
      i32.const 65280
      i32.and
      i32.const 8
      i32.shr_u
      local.get 5
      i32.const 65280
      i32.and
      i32.const 8
      i32.shr_u
      i32.add
      local.set 4
      local.get 6
      i32.const 16
      i32.shr_u
      i32.const 255
      i32.and
      local.get 5
      i32.const 16
      i32.shr_u
      i32.const 255
      i32.and
      i32.add
      local.set 7
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        local.tee 11
        local.tee 8
        local.get 2
        i32.add
        local.tee 6
        local.get 3
        i32.const 3
        i32.shl
        local.tee 5
        i32.add
        i32.lt_u
        local.get 6
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 5
        local.get 8
        i32.add
        i32.lt_u
        local.get 2
        local.get 8
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 9
        i32.const 4
        i32.add
        local.set 8
        local.get 11
        local.set 6
        local.get 9
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 10
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.set 9
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 7
        i32x4.splat
        local.set 18
        local.get 13
        i32x4.splat
        local.set 16
        local.get 12
        i32x4.splat
        local.set 19
        local.get 4
        i16x8.splat
        local.set 15
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 4
          i32.const 3
          i32.shl
          local.tee 5
          i32.add
          local.tee 2
          v128.load align=4
          local.tee 20
          local.get 2
          v128.load offset=16 align=4
          local.tee 21
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 24
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 18
          local.get 5
          local.get 8
          i32.add
          local.tee 2
          v128.load align=4
          local.tee 22
          local.get 2
          v128.load offset=16 align=4
          local.tee 23
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 25
          i32.const 24
          i32x4.shr_u
          local.get 20
          local.get 21
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 26
          i32.const 24
          i32x4.shr_u
          i32x4.add
          local.tee 17
          i32.const 16
          i32x4.shl
          local.get 25
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 26
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.tee 28
          v128.or
          local.tee 18
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 22
          local.get 23
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 27
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          i32x4.add
          local.get 28
          i32x4.add
          i32.const 3
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 24
          i32.const 23
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 16
          local.get 17
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 27
          i32.const 23
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          i32x4.add
          local.get 17
          i32x4.add
          i32.const 5
          i32x4.shl
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          v128.or
          i32.const 16
          i32x4.shl
          local.get 20
          local.get 21
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 7
          i16x8.shr_u
          v128.const i32x4 0x01fe01fe 0x01fe01fe 0x01fe01fe 0x01fe01fe
          v128.and
          local.get 15
          local.get 22
          local.get 23
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          local.get 20
          local.get 21
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          local.tee 15
          i8x16.shuffle 6 7 16 17 18 19 20 21 0 1 0 1 0 1 0 1
          i16x8.add
          local.get 22
          local.get 23
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 7
          i16x8.shr_u
          v128.const i32x4 0x01fe01fe 0x01fe01fe 0x01fe01fe 0x01fe01fe
          v128.and
          i16x8.add
          local.get 15
          i16x8.add
          i32.const 5
          i16x8.shl
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 24
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 19
          local.get 15
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
          i32.const 16
          i32x4.shl
          local.get 25
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 26
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.tee 16
          v128.or
          local.tee 19
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 27
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          i32x4.add
          local.get 16
          i32x4.add
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 3
          i16x8.shr_u
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          i32x4.extend_low_i16x8_u
          v128.or
          v128.store align=4
          local.get 17
          local.set 16
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 10
        i32.eq
        br_if 1 (;@1;)
        local.get 18
        i32x4.extract_lane 3
        local.set 7
        local.get 17
        i32x4.extract_lane 3
        local.set 13
        local.get 19
        i32x4.extract_lane 3
        local.set 12
        local.get 15
        i16x8.extract_lane_u 3
        local.set 4
      end
      loop  ;; label = @2
        local.get 0
        local.get 10
        i32.const 2
        i32.shl
        i32.add
        local.get 9
        i32.load offset=8
        local.tee 11
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.get 1
        i32.load offset=8
        local.tee 14
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.tee 6
        local.get 7
        local.get 1
        i32.load offset=4
        local.tee 7
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        local.get 9
        i32.load offset=4
        local.tee 8
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.const 255
        i32.and
        local.get 11
        i32.const 24
        i32.shr_u
        local.get 14
        i32.const 24
        i32.shr_u
        i32.add
        local.tee 5
        local.get 7
        i32.const 23
        i32.shr_u
        i32.const 510
        i32.and
        local.get 13
        i32.add
        local.get 8
        i32.const 23
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        i32.add
        i32.const 5
        i32.shl
        i32.const 65280
        i32.and
        i32.or
        i32.const 16
        i32.shl
        local.get 11
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        local.get 14
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 2
        local.get 7
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        local.get 4
        i32.add
        local.get 8
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        i32.add
        i32.add
        i32.const 5
        i32.shl
        i32.const 65280
        i32.and
        local.get 11
        i32.const 255
        i32.and
        local.get 14
        i32.const 255
        i32.and
        i32.add
        local.tee 4
        local.get 7
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        local.get 12
        i32.add
        local.get 8
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        i32.add
        i32.add
        i32.const 3
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.or
        i32.store
        local.get 5
        i32.const 16
        i32.shl
        local.get 6
        i32.or
        local.set 7
        local.get 2
        i32.const 16
        i32.shl
        local.get 4
        i32.or
        local.set 12
        local.get 9
        i32.const 8
        i32.add
        local.set 9
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        local.set 4
        local.get 5
        local.set 13
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9122
  ;; Public source: SkResourceCache::purgeAll() | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3671
  (func $fn_9122 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=8
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_1492
        end
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9123
  ;; Public source: SkResourceCache::getEffectiveSingleAllocationByteLimit() const | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3669
  (func $fn_9123 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.load offset=16
    if (result i32)  ;; label = @1
      local.get 1
    else
      local.get 0
      i32.load offset=24
      local.tee 0
      local.get 1
      local.get 0
      local.get 1
      i32.lt_u
      select
      local.get 0
      local.get 1
      select
    end)
  ;; Function 9124
  ;; Public source: SkResourceCache::setSingleAllocationByteLimit(unsigned long) | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3667
  (func $fn_9124 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=28
    local.get 0
    local.get 1
    i32.store offset=28)
  ;; Function 9125
  ;; Initial table slot: 80
  (func $fn_9125 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.tee 7
      i32.load
      local.tee 6
      i32.const 1
      i32.shl
      i32.const 510
      i32.and
      local.get 1
      i32.load
      local.tee 5
      i32.const 255
      i32.and
      i32.add
      local.get 2
      local.get 7
      i32.add
      local.tee 10
      i32.load
      local.tee 4
      i32.const 255
      i32.and
      i32.add
      local.set 13
      local.get 6
      i32.const 7
      i32.shr_u
      i32.const 510
      i32.and
      local.get 5
      i32.const 65280
      i32.and
      i32.const 8
      i32.shr_u
      i32.add
      local.get 4
      i32.const 65280
      i32.and
      i32.const 8
      i32.shr_u
      i32.add
      local.set 14
      local.get 6
      i32.const 15
      i32.shr_u
      i32.const 510
      i32.and
      local.get 5
      i32.const 16
      i32.shr_u
      i32.const 255
      i32.and
      i32.add
      local.get 4
      i32.const 16
      i32.shr_u
      i32.const 255
      i32.and
      i32.add
      local.set 15
      local.get 6
      i32.const 23
      i32.shr_u
      i32.const 510
      i32.and
      local.get 5
      i32.const 24
      i32.shr_u
      i32.add
      local.get 4
      i32.const 24
      i32.shr_u
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        local.tee 8
        local.get 3
        i32.const 3
        i32.shl
        local.tee 11
        i32.add
        local.tee 6
        local.get 2
        i32.const 1
        i32.shl
        local.tee 4
        i32.add
        i32.lt_u
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 9
        local.get 4
        local.get 8
        i32.add
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 8
        i32.add
        local.tee 2
        local.get 11
        i32.add
        i32.lt_u
        local.get 2
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 0
        local.get 6
        i32.lt_u
        local.get 8
        local.get 9
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        local.get 10
        i32.const 4
        i32.add
        local.set 9
        local.get 7
        i32.const 4
        i32.add
        local.set 11
        local.get 8
        local.set 6
        local.get 7
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 12
        i32.const 3
        i32.shl
        local.tee 2
        i32.add
        local.set 7
        local.get 2
        local.get 10
        i32.add
        local.set 10
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 15
        i32x4.splat
        local.set 22
        local.get 5
        i32x4.splat
        local.set 20
        local.get 13
        i32x4.splat
        local.set 23
        local.get 14
        i16x8.splat
        local.set 21
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 11
          local.get 2
          i32.const 3
          i32.shl
          local.tee 5
          i32.add
          local.tee 4
          v128.load align=4
          local.tee 24
          local.get 4
          v128.load offset=16 align=4
          local.tee 25
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 30
          i32.const 23
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 5
          local.get 6
          i32.add
          local.tee 4
          v128.load align=4
          local.tee 26
          local.get 4
          v128.load offset=16 align=4
          local.tee 27
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 31
          i32.const 24
          i32x4.shr_u
          i32x4.add
          local.get 5
          local.get 9
          i32.add
          local.tee 4
          v128.load align=4
          local.tee 28
          local.get 4
          v128.load offset=16 align=4
          local.tee 29
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          local.tee 32
          i32.const 24
          i32x4.shr_u
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 20
          local.get 24
          local.get 25
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 33
          i32.const 23
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 26
          local.get 27
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 34
          i32.const 24
          i32x4.shr_u
          i32x4.add
          local.get 28
          local.get 29
          i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
          local.tee 35
          i32.const 24
          i32x4.shr_u
          i32x4.add
          local.tee 20
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 20
          i32x4.add
          i32.const 4
          i32x4.shl
          v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
          v128.and
          local.get 30
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 31
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 32
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 22
          local.get 20
          i32.const 16
          i32x4.shl
          local.get 33
          i32.const 15
          i32x4.shr_u
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 34
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 35
          i32.const 16
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.tee 19
          v128.or
          local.tee 22
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 19
          i32x4.add
          i32.const 4
          i32x4.shr_u
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          v128.or
          i32.const 16
          i32x4.shl
          local.get 24
          local.get 25
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 7
          i16x8.shr_u
          v128.const i32x4 0x01fe01fe 0x01fe01fe 0x01fe01fe 0x01fe01fe
          v128.and
          local.get 26
          local.get 27
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          local.get 28
          local.get 29
          i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          i32.const 1
          i16x8.shl
          local.get 21
          local.get 24
          local.get 25
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          i32.const 7
          i16x8.shr_u
          v128.const i32x4 0x01fe01fe 0x01fe01fe 0x01fe01fe 0x01fe01fe
          v128.and
          local.get 26
          local.get 27
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          local.get 28
          local.get 29
          i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          i16x8.add
          local.tee 21
          i8x16.shuffle 6 7 16 17 18 19 20 21 0 1 0 1 0 1 0 1
          i16x8.add
          local.get 21
          i16x8.add
          i32.const 4
          i16x8.shl
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 30
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 31
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 32
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          i32.const 1
          i32x4.shl
          local.get 23
          local.get 33
          i32.const 1
          i32x4.shl
          v128.const i32x4 0x000001fe 0x000001fe 0x000001fe 0x000001fe
          v128.and
          local.get 34
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.get 35
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i32x4.add
          local.tee 19
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.add
          local.get 19
          i32x4.add
          local.get 19
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 4
          i16x8.shr_u
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          i32x4.extend_low_i16x8_u
          v128.or
          v128.store align=4
          local.get 21
          local.get 19
          i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
          i32.const 16
          i32x4.shl
          local.get 19
          v128.or
          local.set 23
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 12
        i32.eq
        br_if 1 (;@1;)
        local.get 22
        i32x4.extract_lane 3
        local.set 15
        local.get 20
        i32x4.extract_lane 3
        local.set 5
        local.get 23
        i32x4.extract_lane 3
        local.set 13
        local.get 21
        i16x8.extract_lane_u 3
        local.set 14
      end
      loop  ;; label = @2
        local.get 0
        local.get 12
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        i32.load offset=8
        local.tee 16
        i32.const 23
        i32.shr_u
        i32.const 510
        i32.and
        local.get 1
        i32.load offset=8
        local.tee 17
        i32.const 24
        i32.shr_u
        i32.add
        local.get 10
        i32.load offset=8
        local.tee 18
        i32.const 24
        i32.shr_u
        i32.add
        local.tee 4
        local.get 7
        i32.load offset=4
        local.tee 8
        i32.const 23
        i32.shr_u
        i32.const 510
        i32.and
        local.get 1
        i32.load offset=4
        local.tee 9
        i32.const 24
        i32.shr_u
        i32.add
        local.get 10
        i32.load offset=4
        local.tee 11
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 1
        i32.shl
        local.get 5
        i32.add
        i32.add
        i32.const 4
        i32.shl
        i32.const 65280
        i32.and
        local.get 16
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        local.get 17
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 18
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.tee 6
        local.get 8
        i32.const 15
        i32.shr_u
        i32.const 510
        i32.and
        local.get 9
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        local.get 11
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i32.add
        i32.const 1
        i32.shl
        local.get 15
        i32.add
        i32.add
        i32.const 4
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.const 16
        i32.shl
        local.get 16
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        local.get 17
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.get 18
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.tee 2
        local.get 8
        i32.const 7
        i32.shr_u
        i32.const 510
        i32.and
        local.get 9
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        local.get 11
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.add
        i32.const 1
        i32.shl
        local.get 14
        i32.add
        i32.add
        i32.const 4
        i32.shl
        i32.const 65280
        i32.and
        local.get 16
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        local.get 17
        i32.const 255
        i32.and
        i32.add
        local.get 18
        i32.const 255
        i32.and
        i32.add
        local.tee 5
        local.get 8
        i32.const 1
        i32.shl
        i32.const 510
        i32.and
        local.get 9
        i32.const 255
        i32.and
        i32.add
        local.get 11
        i32.const 255
        i32.and
        i32.add
        i32.const 1
        i32.shl
        local.get 13
        i32.add
        i32.add
        i32.const 4
        i32.shr_u
        i32.const 255
        i32.and
        i32.or
        i32.or
        i32.store
        local.get 4
        i32.const 16
        i32.shl
        local.get 6
        i32.or
        local.set 15
        local.get 2
        i32.const 16
        i32.shl
        local.get 5
        i32.or
        local.set 13
        local.get 10
        i32.const 8
        i32.add
        local.set 10
        local.get 7
        i32.const 8
        i32.add
        local.set 7
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        local.get 2
        local.set 14
        local.get 4
        local.set 5
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9126
  ;; Public source: SkResourceCache::purgeSharedID(unsigned long long) | src/core/SkResourceCache.cpp | match: exact
  ;; Initial table slot: 3653
  (func $fn_9126 (type 41) (param i32 i64)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i64.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        local.tee 2
        i32.load offset=8
        local.set 3
        block  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          i64.load offset=8 align=4
          local.get 1
          i64.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          call $fn_1492
        end
        local.get 3
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9127
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<1ul>::__dispatch[abi:nn190106]<std::__2::__variant_detail::__dtor<std::__2::__variant_detail::__traits<std::__2::unique_ptr<SkDiscardableMemory, std::__2::default_delete<SkDiscardableMemory>>, std::__2::unique_ptr<void, SkOverloadedFunctionObject<void (void*), &sk_free(void*)>>>, (std::__2::__variant_detail::_Trait)1>::__destroy[abi:nn190106]()::'lambda'(auto&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, std::__2::unique_ptr<SkDiscardableMemory, std::__2::default_delete<SkDiscardableMemory>>, std::__2::unique_ptr<void, SkOverloadedFunctionObject<void (void*), &sk_free(void*)>>>&>(auto, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, std::__2::unique_ptr<SkDiscardableMemory, std::__2::default_delete<SkDiscardableMemory>>, std::__2::unique_ptr<void, SkOverloadedFunctionObject<void (void*), &sk_free(void*)>>>&) | src/core/SkCachedData.cpp | match: exact
  ;; Initial table slot: 79
  (func $fn_9127 (type 2) (param i32 i32)
    local.get 1
    i32.load
    local.set 0
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end)
  ;; Function 9128
  ;; Public source: SkResourceCache::~SkResourceCache() | match: likely
  ;; Initial table slot: 3661
  (func $fn_9128 (type 0) (param i32)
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
    local.get 0
    call $free)
  ;; Function 9129
  ;; Initial table slot: 3659
  (func $fn_9129 (type 0) (param i32)
    local.get 0
    call $fn_5128
    call $free)
  ;; Function 9130
  ;; Public source: SkSynchronizedResourceCache::visitAll(void (*)(SkResourceCache::Rec const&, void*), void*) | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3646
  (func $fn_9130 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 3
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_5122
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.const 1
      call $fn_255
    end)
  ;; Function 9131
  ;; Public source: SkSynchronizedResourceCache::add(SkResourceCache::Rec*, void*) | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3645
  (func $fn_9131 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 3
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_5123
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.const 1
      call $fn_255
    end)
  ;; Function 9132
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul>::__dispatch[abi:nn190106]<std::__2::__variant_detail::__dtor<std::__2::__variant_detail::__traits<std::__2::unique_ptr<SkDiscardableMemory, std::__2::default_delete<SkDiscardableMemory>>, std::__2::unique_ptr<void, SkOverloadedFunctionObject<void (void*), &sk_free(void*)>>>, (std::__2::__variant_detail::_Trait)1>::__destroy[abi:nn190106]()::'lambda'(auto&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, std::__2::unique_ptr<SkDiscardableMemory, std::__2::default_delete<SkDiscardableMemory>>, std::__2::unique_ptr<void, SkOverloadedFunctionObject<void (void*), &sk_free(void*)>>>&>(auto, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, std::__2::unique_ptr<SkDiscardableMemory, std::__2::default_delete<SkDiscardableMemory>>, std::__2::unique_ptr<void, SkOverloadedFunctionObject<void (void*), &sk_free(void*)>>>&) | src/core/SkCachedData.cpp | match: exact
  ;; Initial table slot: 78
  (func $fn_9132 (type 2) (param i32 i32)
    local.get 1
    i32.load
    local.set 0
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 9133
  ;; Public source: SkSynchronizedResourceCache::find(SkResourceCache::Key const&, bool (*)(SkResourceCache::Rec const&, void*), void*) | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3644
  (func $fn_9133 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 4
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      call $fn_253
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_5126
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      i32.const 1
      call $fn_255
    end)
  ;; Function 9134
  ;; Public source: SkSynchronizedResourceCache::purgeAll() | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3654
  (func $fn_9134 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    local.tee 2
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 0
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        if  ;; label = @3
          local.get 2
          local.get 0
          call $fn_1492
        end
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 9135
  ;; Public source: SkSynchronizedResourceCache::getEffectiveSingleAllocationByteLimit() const | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3651
  (func $fn_9135 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 2
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    local.get 0
    i32.load offset=28
    local.set 1
    local.get 0
    i32.load offset=16
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 3
      local.get 1
      local.get 1
      local.get 3
      i32.gt_u
      select
      local.get 3
      local.get 1
      select
      local.set 1
    end
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.const 1
      call $fn_255
    end
    local.get 1)
  ;; Function 9136
  ;; Public source: SkSynchronizedResourceCache::getSingleAllocationByteLimit() const | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3650
  (func $fn_9136 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    i32.load offset=28
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 9137
  ;; Public source: SkSynchronizedResourceCache::setSingleAllocationByteLimit(unsigned long) | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3649
  (func $fn_9137 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 2
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    local.get 0
    i32.load offset=28
    local.get 0
    local.get 1
    i32.store offset=28
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.const 1
      call $fn_255
    end)
  ;; Function 9138
  ;; Initial table slot: 3657
  (func $fn_9138 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    call $fn_5119
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 9139
  ;; Initial table slot: 3656
  (func $fn_9139 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.const -64
    i32.sub
    local.set 3
    local.get 1
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_5120
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.const 1
      call $fn_255
    end)
  ;; Function 9140
  ;; Public source: SkSynchronizedResourceCache::discardableFactory() const | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3655
  (func $fn_9140 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    i32.load offset=16
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 9141
  ;; Public source: SkSynchronizedResourceCache::setTotalByteLimit(unsigned long) | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3652
  (func $fn_9141 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 2
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    local.get 0
    local.get 1
    call $fn_5121
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.const 1
      call $fn_255
    end)
  ;; Function 9142
  ;; Public source: SkSynchronizedResourceCache::getTotalByteLimit() const | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3648
  (func $fn_9142 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    i32.load offset=24
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 9143
  ;; Public source: SkSynchronizedResourceCache::getTotalBytesUsed() const | src/core/SkSynchronizedResourceCache.cpp | match: likely
  ;; Initial table slot: 3647
  (func $fn_9143 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const -64
    i32.sub
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=64
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    i32.load offset=20
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=64
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 9144
  ;; Public source: SkSynchronizedResourceCache::~SkSynchronizedResourceCache() | match: likely
  ;; Initial table slot: 3643
  (func $fn_9144 (type 0) (param i32)
    local.get 0
    i32.const 942756
    i32.store
    local.get 0
    i32.const -64
    i32.sub
    call $fn_339
    drop
    local.get 0
    call $fn_3291
    call $free)
  ;; Function 9145
  ;; Public source: SkSynchronizedResourceCache::~SkSynchronizedResourceCache() | src/core/SkSynchronizedResourceCache.cpp | match: exact
  ;; Initial table slot: 3642
  (func $fn_9145 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 942756
    i32.store
    local.get 0
    i32.const -64
    i32.sub
    call $fn_339
    drop
    local.get 0
    call $fn_3291)
  ;; Function 9146
  ;; Initial table slot: 3641
  (func $fn_9146 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 942736
    i32.store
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
    block  ;; label = @1
      local.get 0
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
    local.get 0
    i32.load offset=16
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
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
    local.get 0
    i32.load8_u offset=20
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 9147
  ;; Initial table slot: 3640
  (func $fn_9147 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 942736
    i32.store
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
    block  ;; label = @1
      local.get 0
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
    local.get 0
    i32.load offset=16
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 2
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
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
    local.get 0
    i32.load8_u offset=20
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 9148
  ;; Initial table slot: 3633
  (func $fn_9148 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32))
  ;; Function 9149
  ;; Initial table slot: 3632
  (func $fn_9149 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32))
  ;; Function 9150
  ;; Initial table slot: 3626
  (func $fn_9150 (type 50) (param i32 i32 f32 f32 i32))
  ;; Function 9151
  ;; Initial table slot: 3605
  (func $fn_9151 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load offset=12 align=4
    v128.store offset=64 align=8
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.add
        local.get 3
        call $fn_286
        drop
        br 1 (;@1;)
      end
      local.get 4
      i32.const 8
      i32.add
      local.tee 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 5
      i32.const 0
      i32.store offset=48
      local.get 5
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 5
      i64.const 4575657221408423936
      i64.store offset=32 align=4
    end
    local.get 0
    local.get 4
    i32.const -64
    i32.sub
    local.tee 6
    local.get 4
    i32.const 8
    i32.add
    local.tee 5
    local.get 2
    call $fn_715
    local.get 5
    call $fn_249
    drop
    i32.eqz
    if  ;; label = @1
      local.get 4
      local.get 1
      v128.load offset=12 align=4
      v128.store offset=8 align=8
      local.get 6
      local.get 0
      local.get 2
      local.get 3
      local.get 5
      call $fn_5804
      local.get 1
      local.get 0
      call $fn_5783
      call $fn_5803
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9152
  ;; Initial table slot: 3600
  (func $fn_9152 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 400
    i32.sub
    local.tee 8
    global.set 0
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 8
      i32.const 348
      i32.add
      local.tee 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 9
      i32.const 0
      i32.store offset=48
      local.get 9
      i64.const 4647714815446351872
      i64.store offset=40 align=4
      local.get 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 9
      i64.const 4575657221408423936
      i64.store offset=32 align=4
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 6
        call $fn_1212
        local.get 9
        local.get 9
        i32.load offset=48
        i32.const -193
        i32.and
        i32.store offset=48
        local.get 8
        i32.const 0
        i32.store offset=160
        local.get 9
        local.get 8
        i32.const 160
        i32.add
        call $fn_626
        local.get 8
        i32.load offset=160
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=20
          if  ;; label = @4
            local.get 5
            i32.load offset=16
            local.set 6
            local.get 8
            i32.const 0
            i32.store offset=340
            local.get 8
            local.get 6
            i32.store offset=336
            local.get 8
            i64.const 0
            i64.store offset=328 align=4
            local.get 8
            i32.const 0
            i32.store8 offset=324
            local.get 8
            i32.const 0
            i32.store offset=320
            br 2 (;@2;)
          end
          local.get 5
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i64.const 1
          i64.store offset=336 align=4
          local.get 8
          i64.const 0
          i64.store offset=328 align=4
          local.get 8
          i32.const 0
          i32.store8 offset=324
          local.get 8
          i32.const 0
          i32.store offset=320
          br 1 (;@2;)
        end
        local.get 8
        local.get 5
        i64.load offset=16 align=4
        i64.store offset=336
        local.get 8
        local.get 5
        v128.load align=4
        v128.store offset=320 align=8
      end
      local.get 9
      i32.load offset=16
      local.set 11
      local.get 9
      i32.load offset=8
      local.set 10
      local.get 8
      local.get 1
      v128.load offset=20 align=4
      v128.store offset=304
      i32.const 1
      local.set 6
      local.get 1
      i32.load offset=36
      local.tee 12
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 4
        local.get 12
        i32.const 40
        i32.mul
        i32.add
        local.get 8
        i32.const 304
        i32.add
        local.tee 12
        local.get 12
        call $fn_259
        drop
      end
      local.get 2
      i32.const 1
      i32.eq
      local.tee 12
      local.get 10
      local.get 11
      i32.or
      i32.const 0
      i32.ne
      local.tee 11
      i32.eqz
      i32.or
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 8
          local.get 1
          local.get 6
          i32.const 52
          i32.mul
          i32.add
          local.tee 10
          v128.load offset=20 align=4
          v128.store offset=160
          local.get 10
          i32.load offset=36
          local.tee 10
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 4
            local.get 10
            i32.const 40
            i32.mul
            i32.add
            local.get 8
            i32.const 160
            i32.add
            local.tee 10
            local.get 10
            call $fn_259
            drop
          end
          local.get 8
          local.get 8
          v128.load offset=160
          local.tee 18
          local.get 8
          v128.load offset=304
          local.tee 19
          local.get 18
          local.get 19
          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
          local.get 19
          local.get 18
          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
          f32x4.lt
          v128.bitselect
          v128.store offset=304
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 11
        local.get 12
        i32.or
        local.tee 6
        if  ;; label = @3
          local.get 0
          local.get 8
          i32.const 304
          i32.add
          local.get 9
          i32.const 0
          call $fn_715
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 9
          i32.load offset=8
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 11
          local.get 11
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1
          local.get 2
          local.get 2
          i32.const 1
          i32.le_s
          select
          local.set 15
          i32.const 0
          local.set 12
          loop  ;; label = @4
            local.get 8
            i32.const 252
            i32.add
            local.get 9
            call $fn_286
            local.set 10
            local.get 1
            local.get 12
            i32.const 52
            i32.mul
            i32.add
            local.tee 11
            i32.load
            local.set 2
            local.get 8
            local.get 11
            v128.load offset=4 align=4
            v128.store offset=16 align=8
            local.get 8
            local.get 11
            v128.load offset=20 align=4
            v128.store align=8
            local.get 8
            i32.const 232
            i32.add
            local.get 2
            local.get 10
            local.get 5
            local.get 8
            i32.const 16
            i32.add
            local.get 8
            local.get 7
            i32.eqz
            call $fn_5832
            local.get 8
            f32.load offset=232
            local.get 8
            f32.load offset=240
            f32.lt
            local.get 8
            f32.load offset=236
            local.get 8
            f32.load offset=244
            f32.lt
            i32.and
            local.tee 14
            if  ;; label = @5
              local.get 8
              i32.load offset=248
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 10
                call $fn_249
                drop
                br 4 (;@2;)
              end
              local.get 8
              local.get 2
              i32.store offset=228
              local.get 8
              i32.const 0
              i32.store offset=248
              local.get 10
              local.get 8
              i32.const 228
              i32.add
              call $fn_436
              block  ;; label = @6
                local.get 8
                i32.load offset=228
                local.tee 2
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
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=2628
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 1
                  call $fn_510
                  br_if 0 (;@7;)
                  local.get 11
                  i32.load8_u offset=48
                  local.set 6
                  br 1 (;@6;)
                end
                local.get 8
                i32.const 160
                i32.add
                local.get 0
                local.get 10
                local.get 8
                i32.const 232
                i32.add
                local.get 0
                i32.load offset=2596
                i32.load offset=4
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=72
                call_indirect (type 1)
                i32.const 1
                i32.xor
                call $fn_761
                local.get 8
                i32.const 1
                i32.store8 offset=220
                local.get 11
                i32.load offset=36
                local.tee 6
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 0
                  i32.load offset=2596
                  i32.load offset=4
                  local.set 2
                  local.get 4
                  local.get 6
                  i32.const 40
                  i32.mul
                  i32.add
                  local.tee 6
                  f32.load
                  local.set 20
                  local.get 6
                  f32.load offset=12
                  local.set 21
                  local.get 6
                  f32.load offset=24
                  local.set 22
                  local.get 6
                  f32.load offset=4
                  local.set 23
                  local.get 6
                  f32.load offset=16
                  local.set 24
                  local.get 6
                  f32.load offset=28
                  local.set 25
                  local.get 6
                  f32.load offset=8
                  local.set 26
                  local.get 6
                  f32.load offset=20
                  local.set 27
                  local.get 8
                  local.get 6
                  f32.load offset=32
                  f32.store offset=92
                  local.get 8
                  i32.const 0
                  i32.store offset=88
                  local.get 8
                  local.get 27
                  f32.store offset=84
                  local.get 8
                  local.get 26
                  f32.store offset=80
                  local.get 8
                  v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
                  v128.store offset=64 align=4
                  local.get 8
                  local.get 25
                  f32.store offset=60
                  local.get 8
                  i32.const 0
                  i32.store offset=56
                  local.get 8
                  local.get 24
                  f32.store offset=52
                  local.get 8
                  local.get 23
                  f32.store offset=48
                  local.get 8
                  local.get 22
                  f32.store offset=44
                  local.get 8
                  i32.const 0
                  i32.store offset=40
                  local.get 8
                  local.get 21
                  f32.store offset=36
                  local.get 8
                  local.get 20
                  f32.store offset=32
                  local.get 8
                  i32.const 96
                  i32.add
                  local.get 2
                  i32.const 44
                  i32.add
                  local.get 8
                  i32.const 32
                  i32.add
                  call $fn_700
                  local.get 2
                  local.get 8
                  v128.load offset=144 align=4
                  v128.store offset=92 align=4
                  local.get 2
                  local.get 8
                  v128.load offset=112 align=4
                  v128.store offset=60 align=4
                  local.get 2
                  local.get 8
                  v128.load offset=96 align=4
                  v128.store offset=44 align=4
                  local.get 8
                  v128.load offset=128 align=4
                  local.set 18
                  local.get 2
                  i32.const 1
                  i32.store8 offset=276
                  local.get 2
                  i32.const 128
                  i32.store offset=272
                  local.get 2
                  local.get 18
                  v128.store offset=76 align=4
                  local.get 2
                  local.get 2
                  f32.load offset=104
                  f32.store offset=268
                  local.get 2
                  local.get 2
                  f32.load offset=72
                  f32.store offset=264
                  local.get 2
                  local.get 2
                  f32.load offset=56
                  f32.store offset=260
                  local.get 2
                  local.get 2
                  f32.load offset=96
                  f32.store offset=256
                  local.get 2
                  local.get 2
                  f32.load offset=64
                  f32.store offset=252
                  local.get 2
                  local.get 2
                  f32.load offset=48
                  f32.store offset=248
                  local.get 2
                  local.get 2
                  f32.load offset=92
                  f32.store offset=244
                  local.get 2
                  local.get 2
                  f32.load offset=60
                  f32.store offset=240
                  local.get 2
                  local.get 2
                  f32.load offset=44
                  f32.store offset=236
                end
                local.get 11
                i32.load offset=44
                local.set 6
                local.get 0
                i32.load offset=2596
                i32.load offset=4
                local.set 2
                local.get 11
                i32.load8_u offset=48
                local.set 17
                local.get 8
                local.get 8
                v128.load offset=184 align=4
                v128.store offset=96 align=8
                local.get 2
                local.get 8
                i32.const 232
                i32.add
                local.get 3
                local.get 13
                i32.const 3
                i32.shl
                i32.add
                i32.const 0
                local.get 17
                select
                local.get 6
                local.get 8
                i32.const 96
                i32.add
                i32.const 3
                local.get 2
                i32.load
                i32.load offset=200
                call_indirect (type 11)
                local.get 11
                i32.load8_u offset=48
                local.set 6
                local.get 8
                i32.load8_u offset=220
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                call $fn_427
              end
              local.get 13
              local.get 6
              i32.const 2
              i32.shl
              i32.const 252
              i32.and
              i32.add
              local.set 13
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load offset=248
                local.tee 2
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
                local.get 10
                call $fn_249
                drop
                local.get 14
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
              local.get 10
              call $fn_249
              drop
              local.get 14
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 12
            i32.const 1
            i32.add
            local.tee 12
            local.get 15
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=2628
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          call $fn_510
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 8
        i32.const 160
        i32.add
        local.get 0
        local.get 9
        local.get 8
        i32.const 304
        i32.add
        i32.const 0
        local.get 6
        select
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        i32.const 1
        i32.xor
        call $fn_761
        local.tee 5
        i32.const 1
        i32.store8 offset=60
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 8
        i32.const 320
        i32.add
        local.get 5
        local.get 7
        local.get 0
        i32.load
        i32.load offset=204
        call_indirect (type 18)
        local.get 5
        i32.load8_u offset=60
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        call $fn_427
      end
      local.get 9
      call $fn_249
      drop
    end
    local.get 8
    i32.const 400
    i32.add
    global.set 0)
  ;; Function 9153
  ;; Initial table slot: 3606
  (func $fn_9153 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 6
    i32.const 12
    i32.add
    local.get 4
    call $fn_1030
    local.tee 7
    local.get 5
    call $fn_519
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 7
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2628
      local.tee 8
      if  ;; label = @2
        local.get 8
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 0
      i32.load
      i32.load offset=200
      call_indirect (type 11)
    end
    local.get 7
    call $fn_249
    drop
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9154
  ;; Public source: SkCanvas::onDrawAnnotation(SkRect const&, char const*, SkData*) | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 3602
  (func $fn_9154 (type 6) (param i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=2628
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=196
      call_indirect (type 6)
    end)
  ;; Function 9155
  ;; Initial table slot: 3599
  (func $fn_9155 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    i32.const 132
    i32.add
    local.tee 11
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 11
    i32.const 0
    i32.store offset=48
    local.get 11
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 11
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 11
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    block  ;; label = @1
      local.get 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      local.get 9
      call $fn_1212
      local.get 11
      local.get 11
      i32.load offset=48
      i32.const -193
      i32.and
      i32.store offset=48
      local.get 10
      i32.const 0
      i32.store offset=64
      local.get 11
      local.get 10
      i32.const -64
      i32.sub
      call $fn_626
      local.get 10
      i32.load offset=64
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 11
    local.get 11
    i32.load offset=48
    i32.const -193
    i32.and
    i32.store offset=48
    local.get 10
    i32.const 0
    i32.store offset=64
    local.get 11
    local.get 10
    i32.const -64
    i32.sub
    call $fn_602
    block  ;; label = @1
      local.get 10
      i32.load offset=64
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 10
    i32.const 0
    i32.store offset=236
    local.get 11
    local.get 10
    i32.const 236
    i32.add
    call $fn_626
    block  ;; label = @1
      local.get 10
      i32.load offset=236
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 9
      local.get 9
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 10
    i32.const 184
    i32.add
    local.get 11
    call $fn_643
    local.set 9
    local.get 11
    call $fn_249
    drop
    local.get 10
    i32.const 128
    i32.add
    local.tee 11
    local.get 1
    local.get 7
    i32.const 0
    call $fn_3579
    local.get 9
    local.get 11
    call $fn_436
    block  ;; label = @1
      local.get 10
      i32.load offset=128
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
      local.get 8
      if  ;; label = @2
        local.get 0
        local.get 8
        local.get 9
        i32.const 0
        call $fn_715
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2628
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          call $fn_510
          br_if 0 (;@3;)
          local.get 10
          i32.const 0
          i32.store8 offset=124
          local.get 10
          i32.const 0
          i32.store8 offset=64
          local.get 10
          i32.const 124
          i32.add
          local.set 1
          br 1 (;@2;)
        end
        local.get 10
        i32.const -64
        i32.sub
        local.get 0
        local.get 9
        i32.const 0
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        i32.const 1
        i32.xor
        call $fn_761
        local.tee 1
        i32.const 1
        i32.store8 offset=60
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.set 0
        local.get 10
        local.get 5
        i32.store offset=60
        local.get 10
        local.get 2
        i32.store offset=56
        local.get 10
        local.get 5
        i32.store offset=52
        local.get 10
        local.get 3
        i32.store offset=48
        local.get 10
        local.get 4
        i32.store offset=40
        local.get 10
        local.get 5
        i32.const 0
        local.get 4
        select
        i32.store offset=44
        local.get 10
        i32.const 36
        i32.add
        local.tee 2
        local.get 6
        call $fn_821
        local.get 0
        i32.load
        i32.load offset=192
        local.set 3
        local.get 10
        local.get 10
        i64.load offset=56 align=4
        i64.store offset=24
        local.get 10
        local.get 10
        i64.load offset=48 align=4
        i64.store offset=16
        local.get 10
        local.get 10
        i64.load offset=40 align=4
        i64.store offset=8
        local.get 0
        local.get 10
        i32.const 24
        i32.add
        local.get 10
        i32.const 16
        i32.add
        local.get 10
        i32.const 8
        i32.add
        local.get 2
        local.get 1
        local.get 3
        call_indirect (type 11)
        local.get 1
        i32.const 60
        i32.add
        local.set 1
        local.get 10
        i32.load offset=36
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
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 10
      i32.const -64
      i32.sub
      call $fn_427
    end
    local.get 9
    call $fn_249
    drop
    local.get 10
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 9156
  ;; Public source: SkCanvas::onDrawDrawable(SkDrawable*, SkMatrix const*) | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 3604
  (func $fn_9156 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=2628
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 3
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      i32.load
      i32.load offset=208
      call_indirect (type 6)
    end)
  ;; Function 9157
  ;; Initial table slot: 3594
  (func $fn_9157 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 12
    i32.store offset=216
    local.get 6
    local.get 1
    i32.store offset=212
    local.get 6
    local.get 6
    i64.load offset=212 align=4
    i64.store offset=8
    local.get 6
    i32.const 220
    i32.add
    local.get 6
    i32.const 8
    i32.add
    call $fn_458
    block  ;; label = @1
      local.get 6
      i32.load8_u offset=236
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 108
        i32.add
        local.get 5
        call $fn_286
        local.tee 5
        local.get 5
        i32.load offset=48
        i32.const -193
        i32.and
        i32.store offset=48
        local.get 6
        i32.const 0
        i32.store offset=24
        local.get 5
        local.get 6
        i32.const 24
        i32.add
        call $fn_602
        block  ;; label = @3
          local.get 6
          i32.load offset=24
          local.tee 7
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
        local.get 6
        i32.const 0
        i32.store offset=88
        local.get 5
        local.get 6
        i32.const 88
        i32.add
        call $fn_626
        block  ;; label = @3
          local.get 6
          i32.load offset=88
          local.tee 7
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
        local.get 6
        i32.const 160
        i32.add
        local.get 5
        call $fn_643
        local.set 7
        local.get 5
        call $fn_249
        drop
        local.get 6
        i32.load8_u offset=236
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          local.get 6
          i32.const 220
          i32.add
          local.get 7
          i32.const 0
          call $fn_715
          br_if 0 (;@3;)
          local.get 6
          i32.load8_u offset=236
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          local.get 6
          v128.load offset=220 align=4
          v128.store offset=88 align=8
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=2628
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const 1
              call $fn_510
              br_if 0 (;@5;)
              local.get 6
              i32.const 0
              i32.store8 offset=84
              local.get 6
              i32.const 0
              i32.store8 offset=24
              local.get 6
              i32.const 84
              i32.add
              local.set 5
              br 1 (;@4;)
            end
            local.get 6
            i32.const 24
            i32.add
            local.get 0
            local.get 7
            local.get 6
            i32.const 88
            i32.add
            local.get 0
            i32.load offset=2596
            i32.load offset=4
            local.tee 5
            local.get 5
            i32.load
            i32.load offset=72
            call_indirect (type 1)
            i32.const 1
            i32.xor
            call $fn_761
            local.tee 5
            i32.const 1
            i32.store8 offset=60
            local.get 0
            i32.load offset=2596
            i32.load offset=4
            local.set 0
            local.get 6
            i32.const 20
            i32.add
            local.tee 8
            local.get 4
            call $fn_821
            local.get 0
            local.get 1
            local.get 2
            local.get 3
            local.get 8
            local.get 5
            local.get 0
            i32.load
            i32.load offset=188
            call_indirect (type 11)
            local.get 5
            i32.const 60
            i32.add
            local.set 5
            local.get 6
            i32.load offset=20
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
          local.get 5
          i32.load8_u
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.const 24
          i32.add
          call $fn_427
        end
        local.get 7
        call $fn_249
        drop
      end
      local.get 6
      i32.const 240
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 9158
  ;; Initial table slot: 1313
  (func $fn_9158 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 68
    i32.add
    local.get 3
    call $fn_286
    local.tee 5
    local.get 5
    i32.load offset=48
    i32.const -193
    i32.and
    i32.store offset=48
    local.get 4
    i32.const 0
    i32.store offset=4
    local.get 5
    local.get 4
    i32.const 4
    i32.add
    call $fn_602
    block  ;; label = @1
      local.get 4
      i32.load offset=4
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      local.get 6
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    i32.const 0
    i32.store offset=172
    local.get 5
    local.get 4
    i32.const 172
    i32.add
    call $fn_626
    block  ;; label = @1
      local.get 4
      i32.load offset=172
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      local.get 6
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    i32.const 120
    i32.add
    local.get 5
    call $fn_643
    local.set 6
    local.get 5
    call $fn_249
    drop
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=2628
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        call $fn_510
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.store8 offset=64
        local.get 4
        i32.const 0
        i32.store8 offset=4
        local.get 4
        i32.const -64
        i32.sub
        local.set 1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.add
      local.get 0
      local.get 6
      i32.const 0
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=72
      call_indirect (type 1)
      i32.const 1
      i32.xor
      call $fn_761
      local.tee 5
      i32.const 1
      i32.store8 offset=60
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.set 0
      local.get 2
      i32.load
      local.set 7
      local.get 2
      i32.const 0
      i32.store
      local.get 4
      local.get 7
      i32.store
      local.get 0
      local.get 1
      local.get 4
      local.get 3
      local.get 0
      i32.load
      i32.load offset=180
      call_indirect (type 6)
      local.get 5
      i32.const 60
      i32.add
      local.set 1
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
    local.get 1
    i32.load8_u
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 4
      i32.const 4
      i32.add
      call $fn_427
    end
    local.get 6
    call $fn_249
    drop
    local.get 4
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 9159
  ;; Initial table slot: 3601
  (func $fn_9159 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 68
    i32.add
    local.get 3
    call $fn_286
    local.tee 3
    local.get 3
    i32.load offset=48
    i32.const -193
    i32.and
    i32.store offset=48
    local.get 4
    i32.const 0
    i32.store offset=4
    local.get 3
    local.get 4
    i32.const 4
    i32.add
    call $fn_602
    block  ;; label = @1
      local.get 4
      i32.load offset=4
      local.tee 5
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
    local.get 4
    i32.const 0
    i32.store offset=172
    local.get 3
    local.get 4
    i32.const 172
    i32.add
    call $fn_626
    block  ;; label = @1
      local.get 4
      i32.load offset=172
      local.tee 5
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
    local.get 4
    i32.const 120
    i32.add
    local.get 3
    call $fn_643
    local.set 5
    local.get 3
    call $fn_249
    drop
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 24
      i32.add
      local.tee 3
      local.get 5
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2628
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 1
          call $fn_510
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.store8 offset=64
          local.get 4
          i32.const 0
          i32.store8 offset=4
          local.get 4
          i32.const -64
          i32.sub
          local.set 3
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.add
        local.get 0
        local.get 5
        local.get 3
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        i32.const 1
        i32.xor
        call $fn_761
        local.tee 3
        i32.const 1
        i32.store8 offset=60
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.set 0
        local.get 4
        local.get 2
        call $fn_821
        local.get 0
        local.get 1
        local.get 4
        local.get 3
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=176
        call_indirect (type 9)
        local.get 3
        i32.const 60
        i32.add
        local.set 3
        local.get 4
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
      local.get 3
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 4
      i32.add
      call $fn_427
    end
    local.get 5
    call $fn_249
    drop
    local.get 4
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 9160
  ;; Initial table slot: 3613
  (func $fn_9160 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const -64
    i32.sub
    local.tee 4
    local.get 1
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      local.get 4
      local.get 2
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      local.get 2
      local.get 4
      i32.const 8
      call $fn_1494
      local.get 3
      i32.load8_u offset=60
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 2
      local.get 0
      local.get 1
      local.get 3
      local.get 2
      i32.load
      i32.load offset=120
      call_indirect (type 6)
      local.get 3
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      call $fn_427
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9161
  ;; Initial table slot: 1326
  (func $fn_9161 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    f32.load offset=16
    local.set 6
    local.get 2
    f32.load offset=24
    local.set 7
    local.get 2
    f32.load offset=12
    local.set 5
    local.get 4
    local.get 2
    f32.load offset=20
    local.get 2
    i64.load offset=28 align=4
    local.tee 10
    i32.wrap_i64
    f32.reinterpret_i32
    local.tee 8
    f32.add
    local.tee 9
    f32.store offset=72
    local.get 4
    local.get 5
    local.get 8
    f32.add
    local.tee 5
    f32.store offset=64
    local.get 4
    local.get 7
    local.get 10
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    local.tee 8
    f32.add
    local.tee 7
    f32.store offset=76
    local.get 4
    local.get 6
    local.get 8
    f32.add
    local.tee 6
    f32.store offset=68
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 9
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          f32.sub
          local.get 6
          f32.mul
          local.get 9
          f32.mul
          local.get 7
          f32.mul
          local.tee 5
          local.get 5
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=2596
          i32.load offset=4
          i32.load8_u offset=28
          i32.const 8
          i32.and
          br_if 1 (;@2;)
          local.get 3
          call $fn_1498
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      local.get 3
      local.get 4
      i32.const -64
      i32.sub
      i32.const 8
      call $fn_1494
      local.get 4
      i32.load8_u offset=60
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 2
      local.get 4
      local.get 0
      i32.load
      i32.load offset=116
      call_indirect (type 6)
      local.get 4
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      call $fn_427
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9162
  ;; Initial table slot: 1304
  (func $fn_9162 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    v128.load offset=12 align=4
    local.get 1
    i64.load offset=28 align=4
    local.tee 7
    i32.wrap_i64
    i32x4.splat
    local.get 7
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32x4.replace_lane 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
    f32x4.add
    v128.store offset=64
    block  ;; label = @1
      local.get 0
      local.get 3
      i32.const -64
      i32.sub
      local.tee 4
      local.get 2
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      local.get 2
      local.get 4
      i32.const 8
      call $fn_1494
      local.get 3
      i32.load8_u offset=60
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 2
          f32.load offset=236
          local.tee 6
          local.get 6
          f32.sub
          local.get 2
          f32.load offset=240
          f32.mul
          local.get 2
          f32.load offset=244
          f32.mul
          local.get 2
          f32.load offset=248
          f32.mul
          local.get 2
          f32.load offset=252
          f32.mul
          local.get 2
          f32.load offset=256
          f32.mul
          local.get 2
          f32.load offset=260
          f32.mul
          local.get 2
          f32.load offset=264
          f32.mul
          local.get 2
          f32.load offset=268
          f32.mul
          local.tee 6
          local.get 6
          f32.eq
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 5
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load
            local.tee 4
            local.get 5
            i32.const 56
            i32.mul
            i32.add
            local.set 5
            loop  ;; label = @5
              local.get 4
              i64.load offset=28 align=4
              i64.const 4294967295
              i64.le_u
              if  ;; label = @6
                local.get 5
                local.get 4
                i32.const 56
                i32.add
                local.tee 4
                i32.ne
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 2
            local.get 0
            local.get 1
            local.get 3
            call $fn_3339
          end
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        local.get 1
        local.get 3
        local.get 2
        i32.load
        i32.load offset=260
        call_indirect (type 6)
      end
      local.get 3
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      call $fn_427
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9163
  ;; Initial table slot: 3593
  (func $fn_9163 (type 50) (param i32 i32 f32 f32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=2688
    local.tee 6
    local.get 0
    i32.load offset=2680
    local.tee 7
    i32.ge_s
    if  ;; label = @1
      i32.const 84
      call $allocate_or_abort_207
      local.tee 6
      i32.const 0
      i32.const 84
      memory.fill
      local.get 5
      local.get 6
      i32.store offset=24
      local.get 0
      i32.const 2676
      i32.add
      local.get 5
      i32.const 24
      i32.add
      local.tee 7
      call $fn_311
      drop
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i32.const 0
      i32.store offset=24
      local.get 6
      if  ;; label = @2
        local.get 6
        call $fn_2022
      end
      local.get 0
      i32.load offset=2680
      local.set 7
      local.get 0
      i32.load offset=2688
      local.set 6
    end
    local.get 6
    local.get 7
    i32.lt_s
    local.get 6
    i32.const 0
    i32.ge_s
    i32.and
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=2676
    local.get 6
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.set 7
    local.get 0
    local.get 6
    i32.const 1
    i32.add
    i32.store offset=2688
    local.get 5
    local.get 3
    f32.store offset=20
    local.get 5
    local.get 2
    f32.store offset=16
    local.get 5
    local.get 5
    i64.load offset=16 align=4
    i64.store offset=8
    local.get 5
    local.get 7
    local.get 1
    local.get 5
    i32.const 8
    i32.add
    call $fn_5486
    local.tee 1
    i64.load offset=32 align=4
    i64.store offset=56
    local.get 5
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=40 align=8
    local.get 5
    local.get 1
    v128.load align=4
    v128.store offset=24 align=8
    local.get 0
    local.get 5
    i32.const 24
    i32.add
    local.get 4
    local.get 0
    i32.load
    i32.load offset=128
    call_indirect (type 4)
    local.get 0
    local.get 0
    i32.load offset=2688
    i32.const 1
    i32.sub
    i32.store offset=2688
    local.get 5
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9164
  ;; Public source: SkCachedData::~SkCachedData() | match: likely
  ;; Initial table slot: 76
  (func $fn_9164 (type 0) (param i32)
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
    local.get 0
    call $free
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9165
  ;; Initial table slot: 3598
  (func $fn_9165 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 76
    i32.add
    local.tee 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 6
    i32.const 0
    i32.store offset=48
    local.get 6
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 6
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    block  ;; label = @1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 5
      call $fn_1212
      local.get 6
      local.get 6
      i32.load offset=48
      i32.const -193
      i32.and
      i32.store offset=48
      local.get 7
      i32.const 0
      i32.store offset=12
      local.get 6
      local.get 7
      i32.const 12
      i32.add
      call $fn_626
      local.get 7
      i32.load offset=12
      local.tee 5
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
    block  ;; label = @1
      local.get 0
      local.get 3
      local.get 6
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2628
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 7
      i32.const 12
      i32.add
      local.get 0
      local.get 6
      local.get 3
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=72
      call_indirect (type 1)
      i32.const 1
      i32.xor
      call $fn_761
      local.tee 5
      i32.const 1
      i32.store8 offset=60
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 0
      i32.load
      i32.load offset=172
      call_indirect (type 11)
      local.get 5
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      call $fn_427
    end
    local.get 6
    call $fn_249
    drop
    local.get 7
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9166
  ;; Initial table slot: 3597
  (func $fn_9166 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 1760
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 1708
    i32.add
    local.tee 8
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 8
    i32.const 0
    i32.store offset=48
    local.get 8
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 8
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 8
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    block  ;; label = @1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      local.get 5
      call $fn_1212
      local.get 8
      local.get 8
      i32.load offset=48
      i32.const -193
      i32.and
      i32.store offset=48
      local.get 7
      i32.const 0
      i32.store offset=852
      local.get 8
      local.get 7
      i32.const 852
      i32.add
      call $fn_626
      local.get 7
      i32.load offset=852
      local.tee 5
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
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=20
        if  ;; label = @3
          local.get 4
          i32.load offset=16
          local.set 5
          local.get 7
          i32.const 0
          i32.store offset=1700
          local.get 7
          local.get 5
          i32.store offset=1696
          local.get 7
          i64.const 0
          i64.store offset=1688 align=4
          local.get 7
          i32.const 0
          i32.store8 offset=1684
          local.get 7
          i32.const 0
          i32.store offset=1680
          br 2 (;@1;)
        end
        local.get 4
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i64.const 1
        i64.store offset=1696 align=4
        local.get 7
        i64.const 0
        i64.store offset=1688 align=4
        local.get 7
        i32.const 0
        i32.store8 offset=1684
        local.get 7
        i32.const 0
        i32.store offset=1680
        br 1 (;@1;)
      end
      local.get 7
      i32.const 1696
      i32.add
      local.get 4
      i64.load offset=16 align=4
      i64.store
      local.get 7
      local.get 4
      v128.load align=4
      v128.store offset=1680 align=8
    end
    block  ;; label = @1
      local.get 0
      local.get 3
      local.get 8
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=164
      call_indirect (type 1)
      if  ;; label = @2
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 5
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 7
        i32.const 1680
        i32.add
        local.get 8
        local.get 6
        local.get 5
        i32.load
        i32.load offset=168
        call_indirect (type 15)
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 8
        i32.load offset=16
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.load offset=8
          local.set 5
          br 1 (;@2;)
        end
        local.get 8
        i32.load offset=8
        local.set 5
        local.get 1
        i32.load offset=12
        local.tee 9
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        i32.const 9437186
        local.get 9
        i32.shr_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 5
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.set 5
        local.get 7
        local.get 3
        v128.load align=4
        v128.store offset=1664 align=8
        local.get 7
        i32.const 852
        i32.add
        local.get 5
        local.get 5
        i32.load
        i32.load offset=16
        call_indirect (type 2)
        local.get 7
        local.get 7
        v128.load offset=852 align=4
        v128.store offset=1648 align=8
        local.get 8
        i32.load offset=16
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 7
        i32.const 1416
        i32.add
        local.tee 6
        i32.const 1
        i32.store8
        local.get 7
        i32.const 1408
        i32.add
        local.get 7
        i32.const 1672
        i32.add
        i64.load
        local.tee 20
        i64.store
        local.get 7
        local.get 20
        i64.store offset=72
        local.get 7
        local.get 6
        i32.load
        i32.store offset=80
        local.get 7
        local.get 3
        i32.store offset=1644
        local.get 7
        local.get 3
        i32.const 0
        i32.ne
        i32.store offset=1428
        local.get 7
        local.get 7
        i32.const 1644
        i32.add
        i32.const 0
        local.get 3
        select
        i32.store offset=1424
        local.get 7
        local.get 7
        i64.load offset=1664
        local.tee 20
        i64.store offset=1400
        local.get 7
        local.get 20
        i64.store offset=64
        local.get 7
        local.get 7
        i64.load offset=1424 align=4
        i64.store offset=88
        local.get 7
        i32.const 1432
        i32.add
        local.get 7
        i32.const 88
        i32.add
        local.get 5
        i32.const 44
        i32.add
        local.get 7
        i32.const 1648
        i32.add
        local.get 7
        i32.const -64
        i32.sub
        f32.const 0x1p+0 (;=1;)
        call $fn_3307
        block  ;; label = @3
          local.get 7
          i32.load8_u offset=1640
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=2628
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            call $fn_510
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 4
          local.set 0
          local.get 5
          i32.load offset=12
          local.tee 6
          local.set 3
          local.get 6
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 5
          i32.const 28
          i32.add
          local.set 9
          block  ;; label = @4
            local.get 6
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i32.load
            i32.const 4
            i32.le_s
            if  ;; label = @5
              local.get 3
              i32.const 21
              i32.gt_u
              br_if 1 (;@4;)
              i32.const 1
              local.get 3
              i32.shl
              i32.const 2097232
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 3
            local.set 0
          end
          local.get 7
          i32.const 1396
          i32.add
          local.get 5
          local.get 9
          local.get 0
          local.get 5
          i32.load
          i32.load offset=236
          call_indirect (type 6)
          local.get 7
          i32.const 1188
          i32.add
          local.get 7
          i32.const 1432
          i32.add
          local.tee 6
          i32.const 208
          memory.copy
          local.get 7
          i32.const 1184
          i32.add
          i32.const 0
          i32.store
          local.get 7
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=1168 align=8
          local.get 7
          i32.load offset=1396
          local.set 9
          local.get 7
          i32.const 0
          i32.store offset=1396
          local.get 7
          i32.const 436
          i32.add
          call $fn_2475
          local.set 0
          local.get 5
          i32.load offset=8
          local.set 3
          local.get 7
          local.get 9
          i32.store offset=852
          local.get 7
          i32.const 856
          i32.add
          local.tee 9
          local.get 6
          i32.const 192
          memory.copy
          local.get 7
          local.get 7
          v128.load offset=1624 align=4
          v128.store offset=1048 align=4
          local.get 0
          i32.load
          local.tee 6
          if  ;; label = @4
            local.get 6
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 7
          local.get 6
          i32.store offset=1064
          local.get 7
          i32.const 1068
          i32.add
          local.tee 10
          local.get 0
          i32.const 4
          i32.add
          i32.const 72
          memory.copy
          local.get 0
          i32.load offset=76
          local.tee 6
          if  ;; label = @4
            local.get 6
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 7
          local.get 6
          i32.store offset=1140
          local.get 7
          local.get 0
          v128.load offset=80 align=4
          v128.store offset=1144 align=4
          local.get 3
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 7
          local.get 3
          i32.store offset=1160
          local.get 7
          local.get 7
          i32.const 1168
          i32.add
          i32.store offset=1164
          local.get 0
          call $fn_1025
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 7
          local.get 1
          i32.store offset=752
          local.get 7
          local.get 2
          v128.load align=4
          v128.store offset=48 align=8
          local.get 7
          local.get 7
          v128.load offset=1664 align=8
          v128.store offset=32 align=8
          local.get 7
          i32.const 756
          i32.add
          local.get 7
          i32.const 852
          i32.add
          local.get 7
          i32.const 752
          i32.add
          local.get 7
          i32.const 48
          i32.add
          local.get 7
          i32.const 32
          i32.add
          local.get 4
          call $fn_5191
          block  ;; label = @4
            local.get 7
            i32.load offset=752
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
          i32.const 436
          i32.add
          local.tee 0
          local.get 7
          i32.const 852
          i32.add
          local.get 7
          i32.const 756
          i32.add
          local.tee 1
          local.get 8
          call $fn_5141
          local.get 1
          local.get 0
          call $fn_1732
          local.get 0
          call $fn_1025
          local.get 7
          i32.const 104
          i32.add
          local.set 2
          local.get 7
          i32.const 1648
          i32.add
          local.set 3
          global.get 0
          i32.const 96
          i32.sub
          local.tee 0
          global.set 0
          local.get 7
          i32.const 1188
          i32.add
          local.tee 1
          f32.load
          local.set 11
          local.get 1
          f32.load offset=16
          local.set 12
          local.get 1
          f32.load offset=48
          local.set 13
          local.get 1
          f32.load offset=4
          local.set 14
          local.get 1
          f32.load offset=20
          local.set 15
          local.get 1
          f32.load offset=52
          local.set 16
          local.get 1
          f32.load offset=12
          local.set 17
          local.get 1
          f32.load offset=28
          local.set 18
          local.get 1
          f32.load offset=60
          local.set 19
          local.get 0
          i32.const 128
          i32.store offset=48
          local.get 0
          local.get 19
          f32.store offset=44
          local.get 0
          local.get 18
          f32.store offset=40
          local.get 0
          local.get 17
          f32.store offset=36
          local.get 0
          local.get 16
          f32.store offset=32
          local.get 0
          local.get 15
          f32.store offset=28
          local.get 0
          local.get 14
          f32.store offset=24
          local.get 0
          local.get 13
          f32.store offset=20
          local.get 0
          local.get 12
          f32.store offset=16
          local.get 0
          local.get 11
          f32.store offset=12
          local.get 0
          i32.const 52
          i32.add
          local.tee 1
          local.get 0
          i32.const 12
          i32.add
          call $fn_303
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=92
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 3
              local.get 1
              call $fn_415
              br 1 (;@4;)
            end
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
          end
          local.get 0
          i32.const 96
          i32.add
          global.set 0
          local.get 7
          i32.load offset=852
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 7
          local.get 0
          i32.store offset=120
          local.get 7
          i32.const 124
          i32.add
          local.get 9
          i32.const 192
          memory.copy
          local.get 7
          i32.load offset=1064
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 7
          local.get 0
          i32.store offset=332
          local.get 7
          i32.const 336
          i32.add
          local.get 10
          i32.const 72
          memory.copy
          local.get 7
          i32.load offset=1140
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 7
          local.get 0
          i32.store offset=408
          local.get 7
          local.get 7
          i32.const 1144
          i32.add
          v128.load align=4
          v128.store offset=412 align=4
          local.get 7
          i32.load offset=1160
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 7
          local.get 0
          i32.store offset=428
          local.get 7
          local.get 7
          i32.load offset=1164
          i32.store offset=432
          local.get 7
          local.get 7
          v128.load offset=104 align=4
          v128.store offset=316 align=4
          local.get 7
          i32.const 436
          i32.add
          local.tee 0
          local.get 7
          i32.const 120
          i32.add
          local.tee 3
          local.get 7
          i32.const 756
          i32.add
          local.tee 4
          call $fn_5140
          local.get 0
          i32.load
          local.set 6
          local.get 0
          i32.const 0
          i32.store
          local.get 7
          i32.const 852
          i32.add
          local.tee 1
          i32.load
          local.set 2
          local.get 1
          local.get 6
          i32.store
          block  ;; label = @4
            local.get 2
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
          i32.const 4
          i32.add
          local.get 0
          i32.const 4
          i32.add
          i32.const 208
          memory.copy
          local.get 0
          i32.load offset=212
          local.set 6
          local.get 0
          i32.const 0
          i32.store offset=212
          local.get 1
          i32.load offset=212
          local.set 2
          local.get 1
          local.get 6
          i32.store offset=212
          block  ;; label = @4
            local.get 2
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
          local.get 0
          i32.load offset=216
          i32.store offset=216
          local.get 1
          local.get 0
          v128.load offset=228 align=4
          v128.store offset=228 align=4
          local.get 1
          local.get 0
          i64.load offset=220 align=4
          i64.store offset=220 align=4
          local.get 1
          local.get 0
          v128.load offset=268 align=4
          v128.store offset=268 align=4
          local.get 1
          local.get 0
          v128.load offset=252 align=4
          v128.store offset=252 align=4
          local.get 1
          local.get 0
          i64.load offset=244 align=4
          i64.store offset=244 align=4
          local.get 1
          local.get 0
          i32.load offset=284
          i32.store offset=284
          local.get 0
          i32.load offset=288
          local.set 6
          local.get 0
          i32.const 0
          i32.store offset=288
          local.get 1
          i32.load offset=288
          local.set 2
          local.get 1
          local.get 6
          i32.store offset=288
          block  ;; label = @4
            local.get 2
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
          local.get 0
          v128.load offset=292 align=4
          v128.store offset=292 align=4
          local.get 0
          i32.load offset=308
          local.set 6
          local.get 0
          i32.const 0
          i32.store offset=308
          local.get 1
          i32.load offset=308
          local.set 2
          local.get 1
          local.get 6
          i32.store offset=308
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $free
          end
          local.get 1
          local.get 0
          i32.load offset=312
          i32.store offset=312
          local.get 0
          call $fn_2476
          local.get 3
          call $fn_2476
          local.get 0
          local.get 8
          i32.load offset=16
          local.get 1
          call $fn_3321
          local.get 0
          local.get 1
          local.get 5
          local.get 8
          i32.load offset=20
          call $fn_5194
          local.get 0
          call $fn_1025
          local.get 4
          call $fn_1025
          local.get 1
          call $fn_2476
          local.get 7
          i32.load offset=1396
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
        local.get 7
        i32.load offset=1644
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
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 2
        v128.load align=4
        v128.store offset=16 align=8
        local.get 7
        local.get 3
        v128.load align=4
        v128.store align=8
        local.get 7
        i32.const 852
        i32.add
        local.get 1
        local.get 8
        local.get 4
        local.get 7
        i32.const 16
        i32.add
        local.get 7
        local.get 6
        i32.eqz
        call $fn_5832
        block  ;; label = @3
          local.get 7
          f32.load offset=852
          local.get 7
          f32.load offset=860
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          f32.load offset=856
          local.get 7
          f32.load offset=864
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=868
          local.tee 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 7
          local.get 1
          i32.store offset=100
          local.get 7
          i32.const 0
          i32.store offset=868
          local.get 8
          local.get 7
          i32.const 100
          i32.add
          call $fn_436
          block  ;; label = @4
            local.get 7
            i32.load offset=100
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
          local.get 7
          local.get 7
          f32.load offset=864
          local.tee 11
          local.get 7
          f32.load offset=856
          local.tee 12
          local.get 11
          local.get 12
          f32.gt
          select
          f32.store offset=448
          local.get 7
          local.get 7
          f32.load offset=860
          local.tee 13
          local.get 7
          f32.load offset=852
          local.tee 14
          local.get 13
          local.get 14
          f32.gt
          select
          f32.store offset=444
          local.get 7
          local.get 11
          local.get 12
          local.get 11
          local.get 12
          f32.lt
          select
          f32.store offset=440
          local.get 7
          local.get 13
          local.get 14
          local.get 13
          local.get 14
          f32.lt
          select
          f32.store offset=436
          local.get 0
          local.get 7
          i32.const 436
          i32.add
          local.get 8
          local.get 0
          i32.load
          i32.load offset=96
          call_indirect (type 4)
        end
        local.get 7
        i32.load offset=868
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
      local.get 7
      i32.const 852
      i32.add
      local.tee 4
      local.get 0
      local.get 8
      local.get 3
      i32.const 5
      i32.const 6
      local.get 1
      i32.load offset=16
      i32.const 1
      i32.eq
      select
      call $fn_1494
      local.get 7
      i32.load8_u offset=912
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 7
      i32.const 1680
      i32.add
      local.get 4
      local.get 6
      local.get 0
      i32.load
      i32.load offset=160
      call_indirect (type 13)
      local.get 7
      i32.load8_u offset=912
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      call $fn_427
    end
    local.get 8
    call $fn_249
    drop
    local.get 7
    i32.const 1760
    i32.add
    global.set 0)
  ;; Function 9167
  ;; Initial table slot: 3596
  (func $fn_9167 (type 44) (param i32 i32 f32 f32 i32 i32)
    unreachable)
  ;; Function 9168
  ;; Initial table slot: 3591
  (func $fn_9168 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      call $fn_730
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 60
      i32.add
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=4
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          local.get 2
          i32.const 0
          call $fn_715
          br_if 2 (;@1;)
          local.get 1
          i32.load8_u offset=4
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          local.get 3
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        f32.load offset=8
        local.get 3
        f32.load
        f32.sub
        f32.const 0x0p+0 (;=0;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=12
        local.get 3
        f32.load offset=4
        f32.sub
        f32.const 0x0p+0 (;=0;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        i32.load8_u offset=28
        i32.const 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 2
          call $fn_1498
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        br_if 1 (;@1;)
        local.get 4
        local.get 0
        local.get 2
        i32.const 0
        i32.const 4
        call $fn_1494
        local.get 4
        i32.load8_u offset=60
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 0
        local.get 4
        local.get 0
        i32.load
        i32.load offset=124
        call_indirect (type 2)
        local.get 4
        i32.load8_u offset=60
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        call $fn_427
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2628
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 0
      local.get 2
      local.get 5
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=72
      call_indirect (type 1)
      i32.const 1
      i32.xor
      call $fn_761
      local.tee 2
      i32.const 1
      i32.store8 offset=60
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=156
      call_indirect (type 4)
      local.get 2
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      call $fn_427
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9169
  ;; Initial table slot: 3588
  (func $fn_9169 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 3
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2628
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 0
      local.get 3
      local.get 1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=72
      call_indirect (type 1)
      i32.const 1
      i32.xor
      call $fn_761
      local.tee 3
      i32.const 1
      i32.store8 offset=60
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 6)
      local.get 3
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      call $fn_427
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9170
  ;; Initial table slot: 3587
  (func $fn_9170 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=48
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 1
          f32.load
          local.set 5
          local.get 1
          f32.load offset=8
          local.set 6
          local.get 3
          local.get 1
          f32.load offset=12
          local.tee 7
          local.get 1
          f32.load offset=4
          local.tee 8
          local.get 7
          local.get 8
          f32.gt
          select
          f32.store offset=76
          local.get 3
          local.get 6
          local.get 5
          local.get 5
          local.get 6
          f32.lt
          select
          f32.store offset=72
          local.get 3
          local.get 7
          local.get 8
          local.get 7
          local.get 8
          f32.lt
          select
          f32.store offset=68
          local.get 3
          local.get 6
          local.get 5
          local.get 5
          local.get 6
          f32.gt
          select
          f32.store offset=64
          local.get 0
          local.get 3
          i32.const -64
          i32.sub
          local.get 2
          local.get 0
          i32.load
          i32.load offset=96
          call_indirect (type 4)
          br 2 (;@1;)
        end
        local.get 1
        f32.load
        local.set 5
        local.get 1
        f32.load offset=8
        local.set 6
        local.get 3
        local.get 1
        f32.load offset=12
        local.tee 7
        local.get 1
        f32.load offset=4
        local.tee 8
        local.get 7
        local.get 8
        f32.gt
        select
        f32.store offset=76
        local.get 3
        local.get 6
        local.get 5
        local.get 5
        local.get 6
        f32.lt
        select
        f32.store offset=72
        local.get 3
        local.get 7
        local.get 8
        local.get 7
        local.get 8
        f32.lt
        select
        f32.store offset=68
        local.get 3
        local.get 6
        local.get 5
        local.get 5
        local.get 6
        f32.gt
        select
        f32.store offset=64
        local.get 0
        local.get 3
        i32.const -64
        i32.sub
        local.get 2
        local.get 0
        i32.load
        i32.load offset=108
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store8 offset=124
      local.get 3
      i32.const 0
      i32.store8 offset=64
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          f32.const 0x1p+0 (;=1;)
          call $via_path_make_stroked_791
          call $fn_263
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          local.get 1
          local.get 4
          local.get 2
          i32.const 0
          call $fn_2472
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=124
            local.tee 2
            local.get 3
            i32.load8_u offset=60
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.const -64
              i32.sub
              local.get 3
              call $fn_1385
              br 1 (;@4;)
            end
            local.get 2
            if  ;; label = @5
              local.get 3
              i32.const -64
              i32.sub
              call $fn_427
              local.get 3
              i32.const 0
              i32.store8 offset=124
              br 1 (;@4;)
            end
            local.get 3
            i32.const -64
            i32.sub
            local.get 3
            call $fn_1242
            local.get 3
            i32.const 1
            i32.store8 offset=124
          end
          local.get 3
          i32.load8_u offset=60
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          call $fn_427
          br 1 (;@2;)
        end
        local.get 3
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=2628
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            call $fn_510
            br_if 0 (;@4;)
            local.get 3
            i32.const 0
            i32.store8
            i32.const 0
            br 1 (;@3;)
          end
          local.get 3
          local.get 0
          local.get 2
          local.get 1
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.const 1
          i32.xor
          call $fn_761
          drop
          i32.const 1
        end
        local.tee 4
        i32.store8 offset=60
        block  ;; label = @3
          local.get 4
          local.get 3
          i32.load8_u offset=124
          local.tee 2
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const -64
            i32.sub
            local.get 3
            call $fn_1385
            br 1 (;@3;)
          end
          local.get 2
          if  ;; label = @4
            local.get 3
            i32.const -64
            i32.sub
            call $fn_427
            local.get 3
            i32.const 0
            i32.store8 offset=124
            br 1 (;@3;)
          end
          local.get 3
          i32.const -64
          i32.sub
          local.get 3
          call $fn_1242
          local.get 3
          i32.const 1
          i32.store8 offset=124
        end
        local.get 3
        i32.load8_u offset=60
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        call $fn_427
      end
      local.get 3
      i32.load8_u offset=124
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 3
      i32.const -64
      i32.sub
      local.tee 1
      local.get 0
      i32.load
      i32.load offset=148
      call_indirect (type 4)
      local.get 3
      i32.load8_u offset=124
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_427
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9171
  ;; Initial table slot: 3590
  (func $fn_9171 (type 44) (param i32 i32 f32 f32 i32 i32)
    (local i32 i32 i32 i32 v128)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 5
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 6
      i32.const 0
      i32.store8 offset=188
      local.get 6
      i32.const 0
      i32.store8 offset=128
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 7
          local.get 7
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load
          br_if 0 (;@3;)
          local.get 6
          i32.const -64
          i32.sub
          local.tee 8
          local.get 5
          f32.const 0x1p+0 (;=1;)
          call $via_path_make_stroked_791
          call $fn_263
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=8
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 7
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 3
          f32.abs
          f32.const 0x1.68p+8 (;=360;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 6
          i32.const 0
          i32.store offset=56
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=40 align=8
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=24 align=8
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 6
          i32.const 8
          i32.add
          local.tee 9
          local.get 1
          call $fn_875
          local.get 8
          local.get 0
          local.get 9
          local.get 7
          local.get 5
          i32.const 0
          call $fn_2472
          block  ;; label = @4
            local.get 6
            i32.load8_u offset=188
            local.tee 5
            local.get 6
            i32.load8_u offset=124
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              i32.const 128
              i32.add
              local.get 8
              call $fn_1385
              br 1 (;@4;)
            end
            local.get 5
            if  ;; label = @5
              local.get 6
              i32.const 128
              i32.add
              call $fn_427
              local.get 6
              i32.const 0
              i32.store8 offset=188
              br 1 (;@4;)
            end
            local.get 6
            i32.const 128
            i32.add
            local.get 6
            i32.const -64
            i32.sub
            call $fn_1242
            local.get 6
            i32.const 1
            i32.store8 offset=188
          end
          local.get 6
          i32.load8_u offset=124
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 6
          i32.const -64
          i32.sub
          call $fn_427
          br 1 (;@2;)
        end
        local.get 6
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=2628
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const 1
            call $fn_510
            br_if 0 (;@4;)
            local.get 6
            i32.const 0
            i32.store8 offset=64
            i32.const 0
            br 1 (;@3;)
          end
          local.get 6
          i32.const -64
          i32.sub
          local.get 0
          local.get 5
          local.get 1
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 5
          local.get 5
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.const 1
          i32.xor
          call $fn_761
          drop
          i32.const 1
        end
        local.tee 7
        i32.store8 offset=124
        block  ;; label = @3
          local.get 7
          local.get 6
          i32.load8_u offset=188
          local.tee 5
          i32.eq
          if  ;; label = @4
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            i32.const 128
            i32.add
            local.get 6
            i32.const -64
            i32.sub
            call $fn_1385
            br 1 (;@3;)
          end
          local.get 5
          if  ;; label = @4
            local.get 6
            i32.const 128
            i32.add
            call $fn_427
            local.get 6
            i32.const 0
            i32.store8 offset=188
            br 1 (;@3;)
          end
          local.get 6
          i32.const 128
          i32.add
          local.get 6
          i32.const -64
          i32.sub
          call $fn_1242
          local.get 6
          i32.const 1
          i32.store8 offset=188
        end
        local.get 6
        i32.load8_u offset=124
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        i32.const -64
        i32.sub
        call $fn_427
      end
      local.get 6
      i32.load8_u offset=188
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.set 0
      local.get 1
      v128.load align=4
      local.set 10
      local.get 6
      local.get 4
      i32.store8 offset=88
      local.get 6
      local.get 3
      f32.store offset=84
      local.get 6
      local.get 2
      f32.store offset=80
      local.get 6
      local.get 10
      v128.store offset=64 align=8
      local.get 0
      local.get 6
      i32.const -64
      i32.sub
      local.get 6
      i32.const 128
      i32.add
      local.tee 1
      local.get 0
      i32.load
      i32.load offset=144
      call_indirect (type 4)
      local.get 6
      i32.load8_u offset=188
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_427
    end
    local.get 6
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 9172
  ;; Initial table slot: 3589
  (func $fn_9172 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store8 offset=188
      local.get 3
      i32.const 0
      i32.store8 offset=128
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load
          br_if 0 (;@3;)
          local.get 3
          i32.const -64
          i32.sub
          local.tee 5
          local.get 2
          f32.const 0x1p+0 (;=1;)
          call $via_path_make_stroked_791
          call $fn_263
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 3
          i32.const 0
          i32.store offset=56
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=40 align=8
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=24 align=8
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 3
          i32.const 8
          i32.add
          local.tee 6
          local.get 1
          call $fn_875
          local.get 5
          local.get 0
          local.get 6
          local.get 4
          local.get 2
          i32.const 0
          call $fn_2472
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=188
            local.tee 2
            local.get 3
            i32.load8_u offset=124
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.const 128
              i32.add
              local.get 5
              call $fn_1385
              br 1 (;@4;)
            end
            local.get 2
            if  ;; label = @5
              local.get 3
              i32.const 128
              i32.add
              call $fn_427
              local.get 3
              i32.const 0
              i32.store8 offset=188
              br 1 (;@4;)
            end
            local.get 3
            i32.const 128
            i32.add
            local.get 3
            i32.const -64
            i32.sub
            call $fn_1242
            local.get 3
            i32.const 1
            i32.store8 offset=188
          end
          local.get 3
          i32.load8_u offset=124
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.const -64
          i32.sub
          call $fn_427
          br 1 (;@2;)
        end
        local.get 3
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=2628
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            call $fn_510
            br_if 0 (;@4;)
            local.get 3
            i32.const 0
            i32.store8 offset=64
            i32.const 0
            br 1 (;@3;)
          end
          local.get 3
          i32.const -64
          i32.sub
          local.get 0
          local.get 2
          local.get 1
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.const 1
          i32.xor
          call $fn_761
          drop
          i32.const 1
        end
        local.tee 4
        i32.store8 offset=124
        block  ;; label = @3
          local.get 4
          local.get 3
          i32.load8_u offset=188
          local.tee 2
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const 128
            i32.add
            local.get 3
            i32.const -64
            i32.sub
            call $fn_1385
            br 1 (;@3;)
          end
          local.get 2
          if  ;; label = @4
            local.get 3
            i32.const 128
            i32.add
            call $fn_427
            local.get 3
            i32.const 0
            i32.store8 offset=188
            br 1 (;@3;)
          end
          local.get 3
          i32.const 128
          i32.add
          local.get 3
          i32.const -64
          i32.sub
          call $fn_1242
          local.get 3
          i32.const 1
          i32.store8 offset=188
        end
        local.get 3
        i32.load8_u offset=124
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.const -64
        i32.sub
        call $fn_427
      end
      local.get 3
      i32.load8_u offset=188
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 3
      i32.const 128
      i32.add
      local.tee 1
      local.get 0
      i32.load
      i32.load offset=140
      call_indirect (type 4)
      local.get 3
      i32.load8_u offset=188
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_427
    end
    local.get 3
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 9173
  ;; Initial table slot: 3585
  (func $fn_9173 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 v128 v128 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 68
      i32.add
      local.get 0
      i32.const 2564
      i32.add
      i32.const 1
      call $fn_3551
      local.set 5
      loop  ;; label = @2
        local.get 5
        call $fn_1798
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=8
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 4
      i32.load
      local.tee 5
      i32.load offset=8
      local.set 6
      local.get 5
      i32.load offset=16
      local.set 7
      local.get 5
      i32.load offset=12
      local.set 8
      local.get 5
      i32.load offset=20
      local.set 9
      local.get 4
      i32.load offset=4
      local.set 5
      local.get 4
      i32.load offset=8
      local.set 4
      local.get 2
      local.get 2
      i32.load
      i32.load offset=20
      call_indirect (type 0)
      local.get 2
      i32.const 1
      i32.store8 offset=276
      local.get 2
      i32.const 362324
      v128.load align=4
      v128.store offset=44 align=4
      local.get 2
      i32.const 362340
      v128.load align=4
      v128.store offset=60 align=4
      local.get 2
      i32.const 362356
      v128.load align=4
      v128.store offset=76 align=4
      local.get 2
      i32.const 362372
      v128.load align=4
      v128.store offset=92 align=4
      local.get 2
      f32.load offset=268
      local.set 13
      local.get 2
      i64.const 550821167104
      i64.store offset=268 align=4
      local.get 3
      local.get 4
      f32.convert_i32_s
      f32.store offset=8
      local.get 3
      local.get 5
      f32.convert_i32_s
      f32.store offset=4
      local.get 3
      i64.const -2147483647
      i64.const 2147483647
      local.get 9
      local.get 8
      i32.sub
      i64.extend_i32_s
      local.get 4
      i64.extend_i32_s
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
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=16
      local.get 3
      i64.const -2147483647
      i64.const 2147483647
      local.get 7
      local.get 6
      i32.sub
      i64.extend_i32_s
      local.get 5
      i64.extend_i32_s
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
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=12
      local.get 2
      v128.load offset=236 align=4
      local.set 11
      local.get 2
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=236 align=4
      local.get 2
      v128.load offset=252 align=4
      local.set 12
      local.get 2
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=252 align=4
      local.get 2
      local.get 3
      i32.const 4
      i32.add
      i32.const 1
      i32.const 0
      local.get 2
      i32.load
      i32.load offset=28
      call_indirect (type 6)
      local.get 2
      i32.const 1
      i32.store8 offset=276
      local.get 2
      i32.const 128
      i32.store offset=272
      local.get 2
      local.get 13
      f32.store offset=268
      local.get 2
      local.get 12
      v128.store offset=252 align=4
      local.get 2
      local.get 11
      v128.store offset=236 align=4
      local.get 2
      local.get 13
      f32.store offset=104
      local.get 2
      i32.const 0
      i32.store offset=100
      local.get 2
      local.get 12
      f32x4.extract_lane 1
      f32.store offset=96
      local.get 2
      local.get 11
      f32x4.extract_lane 2
      f32.store offset=92
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
      v128.store offset=76 align=4
      local.get 2
      local.get 12
      f32x4.extract_lane 3
      f32.store offset=72
      local.get 2
      i32.const 0
      i32.store offset=68
      local.get 2
      local.get 12
      f32x4.extract_lane 0
      f32.store offset=64
      local.get 2
      local.get 11
      f32x4.extract_lane 1
      f32.store offset=60
      local.get 2
      local.get 12
      f32x4.extract_lane 2
      f32.store offset=56
      local.get 2
      i32.const 0
      i32.store offset=52
      local.get 2
      local.get 11
      f32x4.extract_lane 3
      f32.store offset=48
      local.get 2
      local.get 11
      f32x4.extract_lane 0
      f32.store offset=44
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2628
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          call $fn_510
          br_if 0 (;@3;)
          local.get 3
          i32.const 0
          i32.store8 offset=64
          local.get 3
          i32.const 0
          i32.store8 offset=4
          local.get 3
          i32.const -64
          i32.sub
          br 1 (;@2;)
        end
        local.get 3
        i32.const 4
        i32.add
        local.get 0
        local.get 1
        i32.const 0
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        i32.const 1
        i32.xor
        call $fn_761
        local.tee 1
        i32.const 1
        i32.store8 offset=60
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 0
        local.get 1
        local.get 0
        i32.load
        i32.load offset=124
        call_indirect (type 2)
        local.get 1
        i32.const 60
        i32.add
      end
      local.get 2
      local.get 2
      i32.load
      i32.load offset=24
      call_indirect (type 0)
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.const 4
      i32.add
      call $fn_427
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9174
  ;; Initial table slot: 3592
  (func $fn_9174 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store offset=64
    block  ;; label = @1
      local.get 0
      local.get 3
      i32.const -64
      i32.sub
      local.get 2
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2628
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 0
      local.get 2
      local.get 3
      i32.const -64
      i32.sub
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=72
      call_indirect (type 1)
      i32.const 1
      i32.xor
      call $fn_761
      local.tee 2
      i32.const 1
      i32.store8 offset=60
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=136
      call_indirect (type 4)
      local.get 2
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      call $fn_427
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9175
  ;; Initial table slot: 3586
  (func $fn_9175 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.const 0
      call $fn_715
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.store8 offset=188
      local.get 3
      i32.const 0
      i32.store8 offset=128
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load
          br_if 0 (;@3;)
          local.get 3
          i32.const -64
          i32.sub
          local.get 2
          f32.const 0x1p+0 (;=1;)
          call $via_path_make_stroked_791
          call $fn_263
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 3
          i32.const 0
          i32.store offset=56
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=40 align=8
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=24 align=8
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 3
          i32.const 8
          i32.add
          local.get 1
          call $fn_793
          if  ;; label = @4
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=40 align=8
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=24 align=8
            local.get 3
            i32.const 1
            i32.store offset=56
          end
          local.get 3
          i32.const -64
          i32.sub
          local.tee 5
          local.get 0
          local.get 3
          i32.const 8
          i32.add
          local.get 4
          local.get 2
          i32.const 4
          call $fn_2472
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=188
            local.tee 2
            local.get 3
            i32.load8_u offset=124
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.const 128
              i32.add
              local.get 5
              call $fn_1385
              br 1 (;@4;)
            end
            local.get 2
            if  ;; label = @5
              local.get 3
              i32.const 128
              i32.add
              call $fn_427
              local.get 3
              i32.const 0
              i32.store8 offset=188
              br 1 (;@4;)
            end
            local.get 3
            i32.const 128
            i32.add
            local.get 3
            i32.const -64
            i32.sub
            call $fn_1242
            local.get 3
            i32.const 1
            i32.store8 offset=188
          end
          local.get 3
          i32.load8_u offset=124
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.const -64
          i32.sub
          call $fn_427
          br 1 (;@2;)
        end
        local.get 3
        i32.const -64
        i32.sub
        local.tee 4
        local.get 0
        local.get 2
        local.get 1
        i32.const 4
        call $fn_1494
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=188
          local.tee 2
          local.get 3
          i32.load8_u offset=124
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const 128
            i32.add
            local.get 4
            call $fn_1385
            br 1 (;@3;)
          end
          local.get 2
          if  ;; label = @4
            local.get 3
            i32.const 128
            i32.add
            call $fn_427
            local.get 3
            i32.const 0
            i32.store8 offset=188
            br 1 (;@3;)
          end
          local.get 3
          i32.const 128
          i32.add
          local.get 3
          i32.const -64
          i32.sub
          call $fn_1242
          local.get 3
          i32.const 1
          i32.store8 offset=188
        end
        local.get 3
        i32.load8_u offset=124
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.const -64
        i32.sub
        call $fn_427
      end
      local.get 3
      i32.load8_u offset=188
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 3
      i32.const 128
      i32.add
      local.tee 1
      local.get 0
      i32.load
      i32.load offset=132
      call_indirect (type 4)
      local.get 3
      i32.load8_u offset=188
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_427
    end
    local.get 3
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 9176
  ;; Initial table slot: 3595
  (func $fn_9176 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        i32.load8_u offset=28
        i32.const 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 4
          call $fn_1498
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 124
        i32.add
        local.get 4
        call $fn_286
        local.tee 6
        local.get 6
        i32.load offset=48
        i32.const -193
        i32.and
        i32.const 64
        i32.or
        i32.store offset=48
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=104 align=8
        block  ;; label = @3
          local.get 4
          i32.load offset=16
          local.get 4
          i32.load offset=8
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 2
            i32.store offset=100
            local.get 5
            local.get 3
            i32.store offset=96
            local.get 5
            local.get 5
            i64.load offset=96 align=4
            i64.store offset=16
            local.get 5
            i32.const 32
            i32.add
            local.tee 4
            local.get 5
            i32.const 16
            i32.add
            call $fn_458
            local.get 5
            i32.load8_u offset=48
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 4
            local.get 6
            i32.const 0
            call $fn_715
            br_if 1 (;@3;)
            local.get 5
            i32.load8_u offset=48
            i32.eqz
            br_if 3 (;@1;)
            local.get 5
            local.get 5
            v128.load offset=32 align=4
            v128.store offset=104 align=8
            local.get 5
            i32.const 104
            i32.add
            local.set 7
          end
          local.get 0
          i32.load offset=2628
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            call $fn_510
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 5
          i32.const 32
          i32.add
          local.get 0
          local.get 6
          local.get 7
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=72
          call_indirect (type 1)
          i32.const 1
          i32.xor
          call $fn_761
          local.tee 4
          i32.const 1
          i32.store8 offset=60
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          local.set 0
          local.get 5
          local.get 2
          i32.store offset=28
          local.get 5
          local.get 3
          i32.store offset=24
          local.get 0
          i32.load
          i32.load offset=128
          local.set 2
          local.get 5
          local.get 5
          i64.load offset=24 align=4
          i64.store offset=8
          local.get 0
          local.get 1
          local.get 5
          i32.const 8
          i32.add
          local.get 4
          local.get 2
          call_indirect (type 6)
          local.get 4
          i32.load8_u offset=60
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          call $fn_427
        end
        local.get 6
        call $fn_249
        drop
      end
      local.get 5
      i32.const 176
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 9177
  ;; Initial table slot: 3584
  (func $fn_9177 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      i32.load8_u offset=28
      i32.const 8
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        call $fn_1498
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2628
      local.tee 2
      if  ;; label = @2
        i32.const 1
        local.set 4
        block  ;; label = @3
          local.get 2
          i32.load offset=44
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
            i32.atomic.load offset=4
            i32.const 1
            i32.ne
          else
            i32.const 0
          end
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 0
          i32.load offset=2600
          local.tee 2
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=60
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=48
          i32.const 64
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          br_if 0 (;@3;)
          local.get 1
          i32.load
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=16
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          call $fn_5151
          i32.const 1
          i32.xor
          local.set 4
        end
        local.get 0
        i32.load offset=2628
        local.get 4
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 0
      local.get 1
      i32.const 0
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=72
      call_indirect (type 1)
      i32.const 1
      i32.xor
      call $fn_761
      local.tee 1
      i32.const 1
      i32.store8 offset=60
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=124
      call_indirect (type 2)
      local.get 1
      i32.load8_u offset=60
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      call $fn_427
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 9178
  ;; Public source: SkCanvas::onDiscard() | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 1325
  (func $fn_9178 (type 0) (param i32)
    local.get 0
    i32.load offset=2628
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      call $fn_510
      drop
    end)
  ;; Function 9179
  ;; Public source: SkCanvas::onDrawShadowRec(SkPath const&, SkDrawShadowRec const&) | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 3603
  (func $fn_9179 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=2628
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.tee 3
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      i32.load
      i32.load offset=184
      call_indirect (type 6)
    end)
  ;; Function 9180
  ;; Public source: SkCanvas::baseRecorder() const | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 1277
  (func $fn_9180 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=92
    call_indirect (type 1))
  ;; Function 9181
  ;; Public source: SkCanvas::recorder() const | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 1276
  (func $fn_9181 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=88
    call_indirect (type 1))
  ;; Function 9182
  ;; Public source: SkCanvas::recordingContext() const | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 1275
  (func $fn_9182 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=84
    call_indirect (type 1))
  ;; Function 9183
  ;; Public source: SkCanvas::isClipRect() const | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 1279
  (func $fn_9183 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 1))
  ;; Function 9184
  ;; Public source: SkCanvas::isClipEmpty() const | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 1278
  (func $fn_9184 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=2596
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 1))
  ;; Function 9185
  ;; Public source: SkCanvas::onAccessTopLayerPixels(SkPixmap*) | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 1282
  (func $fn_9185 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const 0
    i64.store offset=4 align=4
    local.get 3
    i32.const 12
    i32.add
    local.tee 4
    local.tee 2
    i64.const 0
    i64.store offset=4 align=4
    local.get 2
    i32.const 0
    i32.store
    local.get 2
    i64.const 0
    i64.store offset=12 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=2596
      i32.load offset=4
      local.get 3
      i32.const 4
      i32.add
      call $fn_3340
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=2600
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=2628
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=2596
        i32.load offset=4
        local.set 2
      end
      local.get 2
      local.get 1
      call $fn_1509
      local.set 6
    end
    local.get 4
    call $fn_211
    drop
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 9186
  ;; Initial table slot: 2803
  (func $fn_9186 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=2600
    local.get 1
    call $fn_3340)
  ;; Function 9187
  ;; Initial table slot: 1284
  (func $fn_9187 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      block (result i32)  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 0
          i32.load offset=2596
          i32.load offset=4
          i32.const 28
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.const 2604
        i32.add
      end
      v128.load align=4
      v128.store align=4
    end
    i32.const 1)
  ;; Function 9188
  ;; Initial table slot: 1283
  (func $fn_9188 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=2600
    local.tee 2
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 2
    i64.load offset=12 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 2
    i64.load offset=20 align=4
    i64.store offset=12 align=4)
  ;; Function 9189
  ;; Initial table slot: 3575
  (func $fn_9189 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=2600
    local.tee 0
    local.get 2
    local.get 3
    local.get 0
    i32.load
    i32.load offset=108
    call_indirect (type 6))
  ;; Function 9190
  ;; Public source: SkCanvas::getBaseLayerSize() const | src/core/SkCanvas.cpp | match: exact
  ;; Initial table slot: 1274
  (func $fn_9190 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=2600
    i64.load offset=20 align=4
    i64.store align=4)
  ;; Function 9191
  ;; Public source: SkRefCntSet::decPtr(void*) | src/core/SkFlattenable.cpp | match: likely
  ;; Initial table slot: 3567
  (func $fn_9191 (type 2) (param i32 i32)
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
    end)
  ;; Function 9192
  ;; Initial table slot: 3566
  (func $fn_9192 (type 2) (param i32 i32)
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop)
  ;; Function 9193
  ;; Public source: SkRefCntSet::~SkRefCntSet() | match: likely
  ;; Initial table slot: 3565
  (func $fn_9193 (type 0) (param i32)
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
    local.get 0
    call $free)
  ;; Function 9194
  ;; Initial table slot: 5107
  (func $fn_9194 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    local.tee 0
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
  ;; Function 9195
  ;; Public source: SkPtrSet::~SkPtrSet() | src/core/SkFlattenable.cpp (shared by several files) | match: exact
  ;; Initial table slot: 3568
  (func $fn_9195 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 942236
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_264
    drop
    local.get 0)
  ;; Function 9196
  ;; Initial table slot: 3562
  (func $fn_9196 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      i32.const 1
      i32.sub
      i32.const 99
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      global.get 0
      i32.const 48
      i32.sub
      local.tee 3
      global.set 0
      local.get 3
      i32.const 0
      i32.store8 offset=24
      local.get 3
      i32.const 0
      i32.store8 offset=8
      local.get 3
      i64.const 17179869184
      i64.store offset=40 align=4
      local.get 3
      local.get 3
      i32.const 28
      i32.add
      i32.store offset=36
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 8
            i32.add
            local.get 1
            i32.const 1
            call $fn_644
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.store8 offset=76
              local.get 2
              i32.const 0
              i32.store8 offset=60
              local.get 2
              i32.const 0
              i32.store offset=56
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=40
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=36
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 2
            local.get 3
            v128.load offset=8 align=4
            v128.store offset=60 align=4
            local.get 2
            local.get 3
            i32.load offset=24
            i32.store offset=76
            local.get 2
            local.get 4
            i32.store offset=56
          end
          local.get 3
          i32.load offset=40
          local.tee 5
          if  ;; label = @4
            local.get 3
            i32.load offset=36
            local.tee 4
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.set 6
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                local.get 5
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 6
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.load8_u offset=44
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 3
            i32.load offset=36
            call $free_if_nonzero_208
          end
          local.get 3
          i32.const 48
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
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
      local.set 10
      local.get 2
      i32.const 40
      i32.add
      local.get 1
      call $fn_269
      call $fn_537
      local.get 1
      call $fn_269
      local.tee 3
      i32.const 2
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
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=32
      local.get 2
      i32.load offset=56
      local.set 4
      local.get 2
      i32.const 0
      i32.store offset=56
      local.get 2
      local.get 4
      i32.store offset=28
      local.get 2
      local.get 2
      v128.load offset=40 align=4
      v128.store offset=8 align=8
      local.get 2
      i32.const 36
      i32.add
      local.get 7
      local.get 8
      local.get 9
      local.get 10
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 32
      i32.add
      local.get 1
      i32.const 1
      i32.xor
      local.get 3
      i32.const 0
      i32.ne
      i32.and
      local.get 2
      i32.const 28
      i32.add
      local.get 2
      i32.const 60
      i32.add
      call $fn_3311
      local.get 2
      i32.load offset=36
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=36
      local.get 0
      local.get 1
      i32.store
      block  ;; label = @2
        local.get 2
        i32.load offset=28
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
        local.get 2
        i32.load offset=32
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
      local.get 2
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
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 9197
  ;; Initial table slot: 3558
  (func $fn_9197 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=88
    i32.const -1
    i32.xor
    i32.const 1
    i32.and)
  ;; Function 9198
  ;; Public source: SkRuntimeImageFilter::getTypeName() const | src/effects/imagefilters/SkRuntimeImageFilter.cpp | match: exact
  ;; Initial table slot: 3554
  (func $fn_9198 (type 1) (param i32) (result i32)
    i32.const 40688)
  ;; Function 9199
  ;; Initial table slot: 3553
  (func $fn_9199 (type 1) (param i32) (result i32)
    i32.const 3550)
