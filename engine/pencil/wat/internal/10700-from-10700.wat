  ;; Function 10700
  ;; Public source: SkSpriteBlitter::~SkSpriteBlitter() | match: likely
  ;; Initial table slot: 1374
  (func $fn_10700 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 916084
    i32.store
    local.get 0
    i32.const 48
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    call $fn_410)
  ;; Function 10701
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<SkSpriteBlitter_Memcpy* SkArenaAlloc::make<SkSpriteBlitter_Memcpy, SkPixmap const&>(SkPixmap const&)::'lambda'(void*)>(SkSpriteBlitter_Memcpy&&)::'lambda'(char*)::__invoke(char*) | src/core/SkBlitter_Sprite.cpp | match: exact
  ;; Initial table slot: 1382
  (func $fn_10701 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 85
    i32.sub
    local.tee 1
    i32.const 916084
    i32.store
    local.get 0
    i32.const 37
    i32.sub
    call $fn_211
    drop
    local.get 0
    i32.const 65
    i32.sub
    call $fn_211
    drop
    local.get 1
    call $fn_410)
  ;; Function 10702
  ;; Public source: SkSpriteBlitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkBlitter_Sprite.cpp | match: exact
  ;; Initial table slot: 1380
  (func $fn_10702 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_1809)
  ;; Function 10703
  ;; Public source: SkSpriteBlitter::blitV(int, int, int, unsigned char) | src/core/SkBlitter_Sprite.cpp | match: exact
  ;; Initial table slot: 1378
  (func $fn_10703 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_5871)
  ;; Function 10704
  ;; Public source: SkSpriteBlitter::blitH(int, int, int) | src/core/SkBlitter_Sprite.cpp | match: exact
  ;; Initial table slot: 1376
  (func $fn_10704 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i32.const 1
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 9))
  ;; Function 10705
  ;; Public source: SkSpriteBlitter::setup(SkPixmap const&, int, int, SkPaint const&) | src/core/SkBlitter_Sprite.cpp | match: likely
  ;; Initial table slot: 1381
  (func $fn_10705 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i64)
    local.get 0
    local.get 1
    i64.load align=4
    i64.store offset=12 align=4
    local.get 0
    i32.const 20
    i32.add
    local.get 1
    i32.const 8
    i32.add
    call $fn_360
    local.get 1
    i64.load offset=20 align=4
    local.set 5
    local.get 0
    local.get 4
    i32.store offset=76
    local.get 0
    local.get 3
    i32.store offset=72
    local.get 0
    local.get 2
    i32.store offset=68
    local.get 0
    local.get 5
    i64.store offset=32 align=4
    i32.const 1)
  ;; Function 10706
  ;; Public source: Sprite_D32_S32::blitRect(int, int, int, int) | src/core/SkSpriteBlitter_ARGB32.cpp | match: exact
  ;; Initial table slot: 1379
  (func $fn_10706 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    local.tee 6
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.set 5
    local.get 0
    i32.load offset=40
    local.get 0
    i32.load offset=44
    local.tee 7
    local.get 2
    local.get 0
    i32.load offset=72
    i32.sub
    i32.mul
    i32.add
    local.get 1
    local.get 0
    i32.load offset=68
    i32.sub
    i32.const 2
    i32.shl
    i32.add
    local.set 1
    local.get 0
    i32.load offset=84
    local.set 2
    local.get 0
    i32.load offset=80
    local.set 8
    local.get 4
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 5
      local.get 1
      local.get 3
      local.get 2
      local.get 8
      call_indirect (type 6)
      local.get 1
      local.get 7
      i32.add
      local.set 1
      local.get 5
      local.get 6
      i32.add
      local.set 5
      local.get 4
      i32.const 1
      i32.sub
    else
      local.get 4
    end
    local.set 0
    local.get 4
    i32.const 1
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 5
        local.get 1
        local.get 3
        local.get 2
        local.get 8
        call_indirect (type 6)
        local.get 5
        local.get 6
        i32.add
        local.tee 4
        local.get 1
        local.get 7
        i32.add
        local.tee 1
        local.get 3
        local.get 2
        local.get 8
        call_indirect (type 6)
        local.get 1
        local.get 7
        i32.add
        local.set 1
        local.get 4
        local.get 6
        i32.add
        local.set 5
        local.get 0
        i32.const 2
        i32.sub
        local.tee 0
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10707
  ;; Initial table slot: 1373
  (func $fn_10707 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 93
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 10708
  ;; Initial table slot: 1372
  (func $fn_10708 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 3
    i32.const 32768
    i32.add
    local.set 3
    loop  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 3
      i32.const 16
      i32.shr_s
      i32.const 1
      i32.sub
      local.get 1
      local.get 3
      i32.const 8
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 6
      i32.const 255
      i32.xor
      local.get 6
      local.get 5
      i32.load
      i32.load offset=32
      call_indirect (type 9)
      local.get 3
      local.get 4
      i32.add
      local.set 3
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      local.get 2
      i32.lt_s
      br_if 0 (;@1;)
    end
    local.get 3
    i32.const 32768
    i32.sub)
  ;; Function 10709
  ;; Initial table slot: 1371
  (func $fn_10709 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 2
    i32.const 32768
    i32.add
    local.tee 5
    i32.const 16
    i32.shr_s
    i32.const 1
    i32.sub
    local.get 1
    local.get 5
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 1
    i32.const 255
    i32.xor
    local.get 4
    i32.mul
    i32.const 6
    i32.shr_u
    local.get 1
    local.get 4
    i32.mul
    i32.const 6
    i32.shr_u
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 9)
    local.get 2
    local.get 3
    i32.add)
  ;; Function 10710
  ;; Initial table slot: 1369
  (func $fn_10710 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 3
    i32.const 32768
    i32.add
    local.tee 5
    i32.const 16
    i32.shr_s
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 8
        i32.shr_u
        local.tee 5
        i32.const 255
        i32.and
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.sub
          local.set 2
          i32.const 0
          local.set 5
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=4
        local.tee 7
        local.get 4
        local.get 1
        local.get 2
        local.get 1
        i32.sub
        local.tee 2
        local.get 6
        local.get 7
        i32.load
        i32.load offset=16
        call_indirect (type 9)
        local.get 6
        i32.const 255
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      local.tee 0
      local.get 4
      i32.const 1
      i32.sub
      local.get 1
      local.get 2
      local.get 5
      i32.const -1
      i32.xor
      i32.const 255
      i32.and
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 9)
    end
    local.get 3)
  ;; Function 10711
  ;; Initial table slot: 1368
  (func $fn_10711 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 32768
    i32.add
    local.tee 5
    i32.const 16
    i32.shr_s
    local.set 3
    local.get 5
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 5
    local.get 4
    i32.mul
    local.tee 6
    i32.const 64
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 7
      local.get 3
      local.get 1
      i32.const 1
      local.get 6
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.and
      local.get 7
      i32.load
      i32.load offset=16
      call_indirect (type 9)
    end
    local.get 5
    i32.const 255
    i32.xor
    local.get 4
    i32.mul
    local.tee 4
    i32.const 64
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      local.get 3
      i32.const 1
      i32.sub
      local.get 1
      i32.const 1
      local.get 4
      i32.const 6
      i32.shr_u
      i32.const 255
      i32.and
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 9)
    end
    local.get 2)
  ;; Function 10712
  ;; Initial table slot: 1366
  (func $fn_10712 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 3
    i32.const 32768
    i32.add
    local.set 3
    local.get 0
    i32.load offset=4
    local.set 0
    loop  ;; label = @1
      local.get 0
      local.get 1
      local.get 3
      i32.const 16
      i32.shr_s
      i32.const 1
      i32.sub
      local.get 3
      i32.const 8
      i32.shr_u
      i32.const 255
      i32.and
      local.tee 5
      i32.const 255
      i32.xor
      local.get 5
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 9)
      local.get 3
      local.get 4
      i32.add
      local.set 3
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      local.get 2
      i32.lt_s
      br_if 0 (;@1;)
    end
    local.get 3
    i32.const 32768
    i32.sub)
  ;; Function 10713
  ;; Initial table slot: 1365
  (func $fn_10713 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 1
    local.get 2
    i32.const 32768
    i32.add
    local.tee 1
    i32.const 16
    i32.shr_s
    i32.const 1
    i32.sub
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 1
    i32.const 255
    i32.xor
    local.get 4
    i32.mul
    i32.const 6
    i32.shr_u
    local.get 1
    local.get 4
    i32.mul
    i32.const 6
    i32.shr_u
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 9)
    local.get 2
    local.get 3
    i32.add)
  ;; Function 10714
  ;; Initial table slot: 1363
  (func $fn_10714 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    local.get 1
    i32.sub
    local.set 2
    local.get 3
    i32.const 32768
    i32.add
    local.tee 6
    i32.const 16
    i32.shr_s
    local.set 9
    i32.const 0
    local.set 4
    block  ;; label = @1
      local.get 6
      i32.const 8
      i32.shr_u
      local.tee 8
      i32.const 255
      i32.and
      local.tee 11
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 10
        local.get 2
        local.set 4
        local.get 1
        local.set 6
        loop  ;; label = @3
          local.get 5
          i32.const 100
          local.get 4
          local.get 4
          i32.const 100
          i32.ge_s
          select
          local.tee 7
          i32.store16 offset=112
          local.get 5
          i32.const 112
          i32.add
          local.tee 12
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.const 0
          i32.store16
          local.get 5
          local.get 8
          i32.store8
          local.get 10
          local.get 6
          local.get 9
          local.get 5
          local.get 12
          local.get 10
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 6
          local.get 7
          i32.add
          local.set 6
          local.get 4
          local.get 7
          i32.sub
          local.tee 4
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 8
        local.set 4
        local.get 11
        i32.const 255
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const -1
      i32.xor
      local.set 6
      local.get 9
      i32.const 1
      i32.sub
      local.set 8
      local.get 0
      i32.load offset=4
      local.set 4
      loop  ;; label = @2
        local.get 5
        i32.const 100
        local.get 2
        local.get 2
        i32.const 100
        i32.ge_s
        select
        local.tee 0
        i32.store16 offset=112
        local.get 5
        i32.const 112
        i32.add
        local.tee 7
        local.get 0
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        i32.store16
        local.get 5
        local.get 6
        i32.store8
        local.get 4
        local.get 1
        local.get 8
        local.get 5
        local.get 7
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 9)
        local.get 0
        local.get 1
        i32.add
        local.set 1
        local.get 2
        local.get 0
        i32.sub
        local.tee 2
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 320
    i32.add
    global.set 0
    local.get 3)
  ;; Function 10715
  ;; Initial table slot: 1362
  (func $fn_10715 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.const 32768
    i32.add
    local.tee 5
    i32.const 16
    i32.shr_s
    local.set 6
    local.get 5
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 7
    local.get 4
    i32.mul
    local.tee 8
    i32.const 64
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.set 5
      local.get 3
      i32.const 1
      i32.store offset=112
      local.get 3
      local.get 8
      i32.const 6
      i32.shr_u
      i32.store8
      local.get 5
      local.get 1
      local.get 6
      local.get 3
      local.get 3
      i32.const 112
      i32.add
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 9)
    end
    local.get 7
    i32.const 255
    i32.xor
    local.get 4
    i32.mul
    local.tee 4
    i32.const 64
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.set 0
      local.get 3
      i32.const 1
      i32.store offset=112
      local.get 3
      local.get 4
      i32.const 6
      i32.shr_u
      i32.store8
      local.get 0
      local.get 1
      local.get 6
      i32.const 1
      i32.sub
      local.get 3
      local.get 3
      i32.const 112
      i32.add
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 9)
    end
    local.get 3
    i32.const 320
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10716
  ;; Initial table slot: 1398
  (func $fn_10716 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1359
    call $fn_5769)
  ;; Function 10717
  ;; Initial table slot: 1401
  (func $fn_10717 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1358
    call $fn_5769)
  ;; Function 10718
  ;; Initial table slot: 1397
  (func $fn_10718 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1359
    call $fn_5770)
  ;; Function 10719
  ;; Initial table slot: 1400
  (func $fn_10719 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1358
    call $fn_5770)
  ;; Function 10720
  ;; Initial table slot: 1396
  (func $fn_10720 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1359
    call $fn_3557)
  ;; Function 10721
  ;; Initial table slot: 1399
  (func $fn_10721 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1358
    call $fn_3557)
  ;; Function 10722
  ;; Public source: SkSumPathEffect::computeFastBounds(SkRect*) const | src/core/SkPathEffect.cpp | match: exact
  ;; Initial table slot: 1357
  (func $fn_10722 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 3
    local.get 1
    local.get 3
    i32.load
    i32.load offset=44
    call_indirect (type 3)
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 3)
    else
      i32.const 0
    end)
  ;; Function 10723
  ;; Public source: SkSumPathEffect::onFilterPath(SkPathBuilder*, SkPath const&, SkStrokeRec*, SkRect const*, SkMatrix const&) const | src/core/SkPathEffect.cpp | match: exact
  ;; Initial table slot: 1356
  (func $fn_10723 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.tee 6
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    i32.load
    i32.load offset=28
    call_indirect (type 12)
    local.get 0
    i32.load offset=12
    local.tee 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 12)
    i32.or)
  ;; Function 10724
  ;; Public source: SkSumPathEffect::getTypeName() const | src/core/SkPathEffect.cpp | match: exact
  ;; Initial table slot: 1355
  (func $fn_10724 (type 1) (param i32) (result i32)
    i32.const 31471)
  ;; Function 10725
  ;; Initial table slot: 1354
  (func $fn_10725 (type 1) (param i32) (result i32)
    i32.const 1340)
  ;; Function 10726
  ;; Initial table slot: 1341
  (func $fn_10726 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 915812
    i32.store
    block  ;; label = @1
      local.get 0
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
  ;; Function 10727
  ;; Public source: SkComposePathEffect::computeFastBounds(SkRect*) const | src/core/SkPathEffect.cpp | match: exact
  ;; Initial table slot: 1351
  (func $fn_10727 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 3
    local.get 1
    local.get 3
    i32.load
    i32.load offset=44
    call_indirect (type 3)
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 3)
    else
      i32.const 0
    end)
  ;; Function 10728
  ;; Public source: SkPathEffectBase::asADash() const | src/core/SkPathEffect.cpp (shared by several files) | match: exact
  ;; Initial table slot: 1350
  (func $fn_10728 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=12
    local.get 0
    i32.const 0
    i32.store8)
  ;; Function 10729
  ;; Initial table slot: 1347
  (func $fn_10729 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 8
    i32.add
    i32.const 0
    call $fn_524
    local.set 7
    local.get 0
    i32.load offset=12
    local.tee 8
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 8
    i32.load
    i32.load offset=28
    call_indirect (type 12)
    if  ;; label = @1
      local.get 6
      local.get 1
      i32.const 0
      call $fn_391
      local.get 7
      local.get 6
      call $fn_533
      local.get 6
      call $fn_217
      drop
      local.get 7
      local.set 2
    end
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 12)
    local.get 7
    call $fn_217
    drop
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10730
  ;; Public source: SkComposePathEffect::getTypeName() const | src/core/SkPathEffect.cpp | match: exact
  ;; Initial table slot: 1344
  (func $fn_10730 (type 1) (param i32) (result i32)
    i32.const 31508)
  ;; Function 10731
  ;; Initial table slot: 1343
  (func $fn_10731 (type 1) (param i32) (result i32)
    i32.const 1339)
  ;; Function 10732
  ;; Initial table slot: 1340
  (func $fn_10732 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 6
    call $fn_459
    local.set 2
    local.get 1
    i32.const 6
    call $fn_459
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 1
                br_if 1 (;@5;)
                local.get 0
                i32.const 0
                i32.store
                return
              end
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              i32.const 16
              call $allocate_or_abort_207
              local.set 3
              local.get 2
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 3
              local.get 1
              i32.store offset=12
              local.get 3
              local.get 2
              i32.store offset=8
              local.get 3
              i32.const 1
              i32.store offset=4
              local.get 3
              i32.const 915868
              i32.store
              local.get 0
              local.get 3
              i32.store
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
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 0
            local.get 1
            i32.store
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
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.store
      end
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
    end)
  ;; Function 10733
  ;; Initial table slot: 1339
  (func $fn_10733 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 6
    call $fn_459
    local.set 2
    local.get 1
    i32.const 6
    call $fn_459
    local.set 1
    block  ;; label = @1
      local.get 0
      local.get 2
      if (result i32)  ;; label = @2
        local.get 1
        br_if 1 (;@1;)
        local.get 2
      else
        local.get 1
      end
      i32.store
      return
    end
    i32.const 16
    call $allocate_or_abort_207
    local.set 3
    local.get 2
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    i32.const 1
    i32.store offset=4
    local.get 3
    i32.const 915756
    i32.store
    local.get 0
    local.get 3
    i32.store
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
    local.get 2
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end)
  ;; Function 10734
  ;; Public source: BluntJoiner(SkPathBuilder*, SkPathBuilder*, SkPoint const&, SkPoint const&, SkPoint const&, float, float, bool, bool) | src/core/SkStrokerPriv.cpp | match: exact
  ;; Initial table slot: 1338
  (func $fn_10734 (type 85) (param i32 i32 i32 i32 i32 f32 f32 i32 i32)
    (local f32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    local.get 4
    f32.load
    local.set 6
    local.get 7
    local.get 5
    local.get 4
    f32.load offset=4
    f32.mul
    f32.store offset=36
    local.get 7
    local.get 5
    local.get 6
    f32.mul
    f32.store offset=32
    local.get 7
    f32.load offset=32
    local.set 5
    block  ;; label = @1
      local.get 2
      f32.load
      local.get 4
      f32.load offset=4
      f32.mul
      local.get 2
      f32.load offset=4
      local.get 4
      f32.load
      f32.mul
      f32.gt
      if  ;; label = @2
        local.get 7
        f32.load offset=36
        local.set 6
        local.get 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 7
      local.get 5
      f32.neg
      local.tee 5
      f32.store offset=32
      local.get 7
      local.get 7
      f32.load offset=36
      f32.neg
      local.tee 6
      f32.store offset=36
      local.get 1
      local.set 4
      local.get 0
      local.set 1
    end
    local.get 3
    f32.load
    local.set 9
    local.get 7
    local.get 3
    f32.load offset=4
    local.get 6
    f32.add
    f32.store offset=44
    local.get 7
    local.get 9
    local.get 5
    f32.add
    f32.store offset=40
    local.get 7
    local.get 7
    i64.load offset=40 align=4
    i64.store offset=24
    local.get 4
    local.get 7
    i32.const 24
    i32.add
    call $fn_325
    drop
    local.get 7
    local.get 3
    i64.load align=4
    local.tee 10
    i64.store offset=16
    local.get 7
    local.get 10
    i64.store offset=40 align=4
    local.get 1
    local.get 7
    i32.const 16
    i32.add
    call $fn_325
    drop
    local.get 3
    f32.load
    local.set 5
    local.get 7
    f32.load offset=32
    local.set 6
    local.get 7
    local.get 3
    f32.load offset=4
    local.get 7
    f32.load offset=36
    f32.sub
    f32.store offset=44
    local.get 7
    local.get 5
    local.get 6
    f32.sub
    f32.store offset=40
    local.get 7
    local.get 7
    i64.load offset=40 align=4
    i64.store offset=8
    local.get 1
    local.get 7
    i32.const 8
    i32.add
    call $fn_325
    drop
    local.get 7
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 10735
  ;; Public source: RoundJoiner(SkPathBuilder*, SkPathBuilder*, SkPoint const&, SkPoint const&, SkPoint const&, float, float, bool, bool) | src/core/SkStrokerPriv.cpp | match: close
  ;; Initial table slot: 1337
  (func $fn_10735 (type 85) (param i32 i32 i32 i32 i32 f32 f32 i32 i32)
    (local i64 i64 f32 f32 f32)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 2
      f32.load
      local.get 4
      f32.load
      f32.mul
      local.get 2
      f32.load offset=4
      local.get 4
      f32.load offset=4
      f32.mul
      f32.add
      local.tee 6
      f32.const 0x0p+0 (;=0;)
      f32.ge
      if  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.get 6
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        br_if 1 (;@1;)
      end
      local.get 8
      local.get 2
      i64.load align=4
      local.tee 9
      i64.store offset=240
      local.get 8
      local.get 4
      i64.load align=4
      local.tee 10
      i64.store offset=232
      i32.const 0
      local.set 4
      block (result i32)  ;; label = @2
        local.get 9
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 6
        local.get 10
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 11
        f32.mul
        local.get 9
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 12
        local.get 10
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 13
        f32.mul
        f32.gt
        if  ;; label = @3
          local.get 0
          local.set 7
          local.get 1
          local.set 0
          i32.const 0
          br 1 (;@2;)
        end
        local.get 8
        local.get 12
        f32.neg
        f32.store offset=244
        local.get 8
        local.get 6
        f32.neg
        f32.store offset=240
        local.get 8
        local.get 11
        f32.neg
        f32.store offset=236
        local.get 8
        local.get 13
        f32.neg
        f32.store offset=232
        local.get 1
        local.set 7
        i32.const 1
      end
      local.set 2
      local.get 8
      i64.const 69784829952
      i64.store offset=224
      local.get 8
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=208
      local.get 8
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=192
      local.get 8
      i32.const 192
      i32.add
      local.tee 1
      local.get 5
      local.get 5
      call $fn_462
      local.get 1
      local.get 3
      f32.load
      local.get 3
      f32.load offset=4
      call $fn_397
      local.get 8
      i32.const 240
      i32.add
      local.get 8
      i32.const 232
      i32.add
      local.get 2
      local.get 1
      local.get 8
      i32.const 52
      i32.add
      call $fn_6257
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 8
        local.get 8
        i32.const 52
        i32.add
        local.get 4
        i32.const 28
        i32.mul
        i32.add
        local.tee 1
        i64.load offset=8 align=4
        local.tee 9
        i64.store offset=40
        local.get 8
        local.get 1
        i64.load offset=16 align=4
        local.tee 10
        i64.store offset=32
        local.get 1
        f32.load offset=24
        local.set 6
        local.get 8
        local.get 9
        i64.store offset=24
        local.get 8
        local.get 10
        i64.store offset=16
        local.get 7
        local.get 8
        i32.const 24
        i32.add
        local.get 8
        i32.const 16
        i32.add
        local.get 6
        call $fn_607
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 8
      i32.const 232
      i32.add
      local.tee 1
      f32.load
      local.set 6
      local.get 1
      local.get 5
      local.get 1
      f32.load offset=4
      f32.mul
      f32.store offset=4
      local.get 1
      local.get 5
      local.get 6
      f32.mul
      f32.store
      local.get 8
      local.get 3
      i64.load align=4
      local.tee 9
      i64.store offset=8
      local.get 8
      local.get 9
      i64.store offset=248 align=4
      local.get 0
      local.get 8
      i32.const 8
      i32.add
      call $fn_325
      drop
      local.get 3
      f32.load
      local.set 5
      local.get 8
      f32.load offset=232
      local.set 6
      local.get 8
      local.get 3
      f32.load offset=4
      local.get 8
      f32.load offset=236
      f32.sub
      f32.store offset=252
      local.get 8
      local.get 5
      local.get 6
      f32.sub
      f32.store offset=248
      local.get 8
      local.get 8
      i64.load offset=248 align=4
      i64.store
      local.get 0
      local.get 8
      call $fn_325
      drop
    end
    local.get 8
    i32.const 256
    i32.add
    global.set 0)
  ;; Function 10736
  ;; Public source: MiterJoiner(SkPathBuilder*, SkPathBuilder*, SkPoint const&, SkPoint const&, SkPoint const&, float, float, bool, bool) | src/core/SkStrokerPriv.cpp | match: exact
  ;; Initial table slot: 1336
  (func $fn_10736 (type 85) (param i32 i32 i32 i32 i32 f32 f32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              f32.load
              local.tee 10
              local.get 4
              f32.load
              f32.mul
              local.get 2
              f32.load offset=4
              local.tee 11
              local.get 4
              f32.load offset=4
              f32.mul
              f32.add
              local.tee 12
              f32.const 0x0p+0 (;=0;)
              f32.ge
              if  ;; label = @6
                f32.const 0x1p+0 (;=1;)
                local.get 12
                f32.sub
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                br_if 5 (;@1;)
                local.get 9
                local.get 4
                i64.load align=4
                local.tee 15
                i64.store offset=64
                br 1 (;@5;)
              end
              local.get 9
              local.get 4
              i64.load align=4
              local.tee 15
              i64.store offset=64
              local.get 12
              f32.const 0x1p+0 (;=1;)
              f32.add
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.set 4
              local.get 0
              local.set 1
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 10
              local.get 15
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              f32.reinterpret_i32
              local.tee 13
              f32.mul
              local.get 11
              local.get 15
              i32.wrap_i64
              f32.reinterpret_i32
              local.tee 14
              f32.mul
              f32.gt
              local.tee 2
              if  ;; label = @6
                local.get 1
                local.set 4
                local.get 0
                local.set 1
                br 1 (;@5;)
              end
              local.get 9
              local.get 13
              f32.neg
              local.tee 13
              f32.store offset=68
              local.get 9
              local.get 14
              f32.neg
              local.tee 14
              f32.store offset=64
              local.get 11
              f32.neg
              local.set 11
              local.get 10
              f32.neg
              local.set 10
              local.get 0
              local.set 4
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                f32.const 0x1.6a09e6p-1 (;=0.707107;)
                f32.le
                i32.eqz
                br_if 0 (;@6;)
                local.get 12
                f32.const 0x0p+0 (;=0;)
                f32.ne
                br_if 0 (;@6;)
                local.get 9
                local.get 5
                local.get 11
                local.get 13
                f32.add
                f32.mul
                f32.store offset=60
                local.get 9
                local.get 5
                local.get 10
                local.get 14
                f32.add
                f32.mul
                f32.store offset=56
                br 1 (;@5;)
              end
              local.get 6
              local.get 12
              f32.const 0x1p+0 (;=1;)
              f32.add
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              f32.sqrt
              local.tee 6
              f32.gt
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 9
                block (result f32)  ;; label = @7
                  local.get 12
                  f32.const 0x0p+0 (;=0;)
                  f32.ge
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    local.get 10
                    local.get 14
                    f32.sub
                    local.tee 10
                    f32.store offset=60
                    local.get 9
                    local.get 13
                    local.get 11
                    f32.sub
                    local.tee 11
                    f32.store offset=56
                    local.get 2
                    br_if 2 (;@6;)
                    local.get 9
                    local.get 11
                    f32.neg
                    f32.store offset=56
                    local.get 10
                    f32.neg
                    br 1 (;@7;)
                  end
                  local.get 9
                  local.get 10
                  local.get 14
                  f32.add
                  f32.store offset=56
                  local.get 11
                  local.get 13
                  f32.add
                end
                f32.store offset=60
              end
              local.get 9
              i32.const 56
              i32.add
              local.get 5
              local.get 6
              f32.div
              call $fn_636
              drop
            end
            block  ;; label = @5
              local.get 7
              if  ;; label = @6
                local.get 3
                f32.load
                local.set 6
                local.get 9
                f32.load offset=56
                local.set 10
                local.get 1
                i32.load offset=260
                local.set 0
                local.get 9
                local.get 3
                f32.load offset=4
                local.get 9
                f32.load offset=60
                f32.add
                f32.store offset=76
                local.get 9
                local.get 6
                local.get 10
                f32.add
                f32.store offset=72
                local.get 9
                local.get 9
                i64.load offset=72 align=4
                i64.store offset=32
                local.get 1
                local.get 0
                i32.const 1
                i32.sub
                local.get 9
                i32.const 32
                i32.add
                call $fn_5572
                br 1 (;@5;)
              end
              local.get 9
              local.get 3
              f32.load
              local.get 9
              f32.load offset=56
              f32.add
              f32.store offset=48
              local.get 9
              local.get 3
              f32.load offset=4
              local.get 9
              f32.load offset=60
              f32.add
              f32.store offset=52
              local.get 9
              local.get 9
              i64.load offset=48 align=4
              i64.store offset=40
              local.get 1
              local.get 9
              i32.const 40
              i32.add
              call $fn_325
              drop
            end
            local.get 9
            i32.const -64
            i32.sub
            local.tee 0
            f32.load
            local.set 6
            local.get 0
            local.get 5
            local.get 0
            f32.load offset=4
            f32.mul
            f32.store offset=4
            local.get 0
            local.get 5
            local.get 6
            f32.mul
            f32.store
            local.get 8
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 9
          i32.const -64
          i32.sub
          local.tee 0
          f32.load
          local.set 6
          local.get 0
          local.get 5
          local.get 0
          f32.load offset=4
          f32.mul
          f32.store offset=4
          local.get 0
          local.get 5
          local.get 6
          f32.mul
          f32.store
        end
        local.get 3
        f32.load
        local.set 5
        local.get 9
        f32.load offset=64
        local.set 6
        local.get 9
        local.get 3
        f32.load offset=4
        local.get 9
        f32.load offset=68
        f32.add
        f32.store offset=76
        local.get 9
        local.get 5
        local.get 6
        f32.add
        f32.store offset=72
        local.get 9
        local.get 9
        i64.load offset=72 align=4
        i64.store offset=24
        local.get 1
        local.get 9
        i32.const 24
        i32.add
        call $fn_325
        drop
      end
      local.get 9
      local.get 3
      i64.load align=4
      local.tee 15
      i64.store offset=16
      local.get 9
      local.get 15
      i64.store offset=72 align=4
      local.get 4
      local.get 9
      i32.const 16
      i32.add
      call $fn_325
      drop
      local.get 3
      f32.load
      local.set 5
      local.get 9
      f32.load offset=64
      local.set 6
      local.get 9
      local.get 3
      f32.load offset=4
      local.get 9
      f32.load offset=68
      f32.sub
      f32.store offset=76
      local.get 9
      local.get 5
      local.get 6
      f32.sub
      f32.store offset=72
      local.get 9
      local.get 9
      i64.load offset=72 align=4
      i64.store offset=8
      local.get 4
      local.get 9
      i32.const 8
      i32.add
      call $fn_325
      drop
    end
    local.get 9
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 10737
  ;; Public source: SquareCapper(SkPathBuilder*, SkPoint const&, SkPoint const&, SkPoint const&, bool) | src/core/SkStrokerPriv.cpp | match: exact
  ;; Initial table slot: 1335
  (func $fn_10737 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    f32.load offset=4
    local.tee 9
    local.get 1
    f32.load offset=4
    f32.add
    local.set 6
    local.get 2
    f32.load
    local.tee 8
    local.get 1
    f32.load
    f32.add
    local.get 9
    f32.sub
    local.set 7
    local.get 5
    block (result i32)  ;; label = @1
      local.get 4
      if  ;; label = @2
        local.get 0
        i32.load offset=260
        local.set 3
        local.get 5
        local.get 8
        local.get 6
        f32.add
        f32.store offset=76
        local.get 5
        local.get 7
        f32.store offset=72
        local.get 5
        local.get 5
        i64.load offset=72 align=4
        i64.store offset=16
        local.get 0
        local.get 3
        i32.const 1
        i32.sub
        local.get 5
        i32.const 16
        i32.add
        call $fn_5572
        local.get 2
        f32.load
        local.set 6
        local.get 1
        f32.load
        local.set 7
        local.get 5
        local.get 8
        local.get 1
        f32.load offset=4
        local.get 2
        f32.load offset=4
        f32.sub
        f32.add
        f32.store offset=68
        local.get 5
        local.get 7
        local.get 6
        f32.sub
        local.get 9
        f32.sub
        f32.store offset=64
        local.get 5
        i32.const -64
        i32.sub
        br 1 (;@1;)
      end
      local.get 5
      local.get 7
      f32.store offset=56
      local.get 5
      local.get 8
      local.get 6
      f32.add
      f32.store offset=60
      local.get 5
      local.get 5
      i64.load offset=56 align=4
      i64.store offset=32
      local.get 0
      local.get 5
      i32.const 32
      i32.add
      call $fn_325
      drop
      local.get 2
      f32.load
      local.set 6
      local.get 1
      f32.load
      local.set 7
      local.get 5
      local.get 8
      local.get 1
      f32.load offset=4
      local.get 2
      f32.load offset=4
      f32.sub
      f32.add
      f32.store offset=52
      local.get 5
      local.get 7
      local.get 6
      f32.sub
      local.get 9
      f32.sub
      f32.store offset=48
      local.get 5
      local.get 5
      i64.load offset=48 align=4
      i64.store offset=24
      local.get 0
      local.get 5
      i32.const 24
      i32.add
      call $fn_325
      drop
      local.get 5
      local.get 3
      i64.load align=4
      i64.store offset=40
      local.get 5
      i32.const 40
      i32.add
    end
    i64.load align=4
    i64.store offset=8
    local.get 0
    local.get 5
    i32.const 8
    i32.add
    call $fn_325
    drop
    local.get 5
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 10738
  ;; Public source: RoundCapper(SkPathBuilder*, SkPoint const&, SkPoint const&, SkPoint const&, bool) | src/core/SkStrokerPriv.cpp | match: close
  ;; Initial table slot: 1334
  (func $fn_10738 (type 9) (param i32 i32 i32 i32 i32)
    (local f32 f32 f32 f32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 1
    f32.load
    local.set 7
    local.get 2
    f32.load offset=4
    local.set 5
    local.get 4
    local.get 2
    f32.load
    local.tee 8
    local.get 1
    f32.load offset=4
    f32.add
    local.tee 6
    f32.store offset=52
    local.get 4
    local.get 5
    local.get 6
    f32.add
    f32.store offset=60
    local.get 4
    local.get 7
    local.get 5
    f32.sub
    local.tee 5
    f32.store offset=48
    local.get 4
    local.get 8
    local.get 5
    f32.add
    f32.store offset=56
    local.get 4
    local.get 4
    i64.load offset=48 align=4
    i64.store offset=16
    local.get 4
    local.get 4
    i64.load offset=56 align=4
    i64.store offset=24
    local.get 0
    local.get 4
    i32.const 24
    i32.add
    local.get 4
    i32.const 16
    i32.add
    f32.const 0x1.6a09e6p-1 (;=0.707107;)
    call $fn_607
    local.get 4
    local.get 5
    local.get 2
    f32.load
    f32.sub
    f32.store offset=40
    local.get 4
    local.get 6
    local.get 2
    f32.load offset=4
    f32.sub
    f32.store offset=44
    local.get 4
    local.get 3
    i64.load align=4
    local.tee 9
    i64.store offset=32
    local.get 4
    local.get 4
    i64.load offset=40 align=4
    i64.store offset=8
    local.get 4
    local.get 9
    i64.store
    local.get 0
    local.get 4
    i32.const 8
    i32.add
    local.get 4
    f32.const 0x1.6a09e6p-1 (;=0.707107;)
    call $fn_607
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10739
  ;; Public source: ButtCapper(SkPathBuilder*, SkPoint const&, SkPoint const&, SkPoint const&, bool) | src/core/SkStrokerPriv.cpp | match: exact
  ;; Initial table slot: 1333
  (func $fn_10739 (type 9) (param i32 i32 i32 i32 i32)
    (local i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 3
    i64.load align=4
    local.tee 5
    i64.store
    local.get 1
    local.get 5
    i64.store offset=8 align=4
    local.get 0
    local.get 1
    call $fn_325
    drop
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10740
  ;; Initial table slot: 1332
  (func $fn_10740 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.const 13
      i32.sub
      i32.load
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
    i32.const 17
    i32.sub)
  ;; Function 10741
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<SkGlyph::PathData* SkArenaAlloc::make<SkGlyph::PathData>()::'lambda'(void*)>(SkGlyph::PathData&&)::'lambda'(char*)::__invoke(char*) | src/core/SkGlyph.cpp | match: exact
  ;; Initial table slot: 1331
  (func $fn_10741 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 17
    i32.sub
    call $fn_217
    drop
    local.get 0
    i32.const 21
    i32.sub)
  ;; Function 10742
  ;; Initial table slot: 1330
  (func $fn_10742 (type 0) (param i32)
    local.get 0
    call $fn_5785
    call $free)
  ;; Function 10743
  ;; Initial table slot: 1273
  (func $fn_10743 (type 0) (param i32)
    local.get 0
    call $via_picture_serialize_2650
    call $free)
  ;; Function 10744
  ;; Initial table slot: 1311
  (func $fn_10744 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 1
    local.get 2
    local.get 10
    i32.const 8
    i32.add
    local.get 10
    i32.const 4
    i32.add
    call $fn_5800
    local.get 10
    local.get 2
    i32.const 52
    i32.mul
    local.get 10
    i32.load offset=8
    i32.const 3
    i32.shl
    i32.add
    local.get 10
    i32.load offset=4
    i32.const 36
    i32.mul
    i32.add
    i32.const 4
    i32.const 16
    local.get 5
    i32.load
    select
    i32.add
    i32.const 24
    i32.add
    i32.store
    local.get 0
    i32.const 75
    local.get 10
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 11
    i32.const 4
    i32.add
    local.tee 8
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 8
      call $fn_247
    end
    local.get 0
    local.get 8
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 11
    i32.add
    local.get 2
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        if  ;; label = @3
          local.get 0
          i32.const 2724
          i32.add
          local.get 6
          call $fn_593
          local.get 0
          i32.load offset=2728
          local.set 9
          local.get 0
          i32.load offset=2760
          local.tee 8
          i32.const 4
          i32.add
          local.tee 6
          local.get 0
          i32.load offset=2756
          i32.gt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 11
        i32.const 8
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=2756
        i32.le_u
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 2748
      i32.add
      local.get 6
      call $fn_247
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 8
    i32.add
    local.get 9
    i32.store
    local.get 0
    i32.const 2748
    i32.add
    local.tee 11
    local.get 5
    call $fn_2119
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 4
    i32.add
    local.tee 9
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 11
      local.get 9
      call $fn_247
    end
    local.get 0
    local.get 9
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 8
    local.get 5
    i32.add
    local.get 7
    i32.store
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 2768
      i32.add
      local.set 15
      loop  ;; label = @2
        local.get 1
        local.get 14
        i32.const 52
        i32.mul
        i32.add
        local.tee 7
        i32.load
        local.set 5
        block  ;; label = @3
          local.get 0
          i32.load offset=2772
          local.tee 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 5
            i32.load offset=28
            local.set 12
            local.get 15
            i32.load
            local.set 13
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 13
              local.get 8
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.load offset=28
              local.get 12
              i32.eq
              br_if 2 (;@3;)
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 10
          local.get 5
          i32.store offset=12
          local.get 15
          local.get 10
          i32.const 12
          i32.add
          call $fn_311
          drop
          block  ;; label = @4
            local.get 10
            i32.load offset=12
            local.tee 5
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
          local.get 0
          i32.load offset=2772
          i32.const 1
          i32.sub
          local.set 8
          local.get 0
          i32.load offset=2760
          local.set 9
        end
        local.get 9
        i32.const 4
        i32.add
        local.tee 12
        local.get 0
        i32.load offset=2756
        local.tee 6
        i32.gt_u
        if  ;; label = @3
          local.get 11
          local.get 12
          call $fn_247
          local.get 0
          i32.load offset=2756
          local.set 6
        end
        local.get 0
        local.get 12
        i32.store offset=2760
        local.get 0
        i32.load offset=2752
        local.tee 5
        local.get 9
        i32.add
        local.get 8
        i32.store
        local.get 6
        local.get 9
        i32.const 20
        i32.add
        local.tee 8
        i32.lt_u
        if  ;; label = @3
          local.get 11
          local.get 8
          call $fn_247
          local.get 0
          i32.load offset=2752
          local.set 5
        end
        local.get 0
        local.get 8
        i32.store offset=2760
        local.get 5
        local.get 12
        i32.add
        local.get 7
        v128.load offset=4 align=4
        v128.store align=4
        local.get 0
        i32.load offset=2760
        local.tee 6
        i32.const 16
        i32.add
        local.tee 5
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 11
          local.get 5
          call $fn_247
        end
        local.get 0
        local.get 5
        i32.store offset=2760
        local.get 0
        i32.load offset=2752
        local.get 6
        i32.add
        local.get 7
        v128.load offset=20 align=4
        v128.store align=4
        local.get 7
        i32.load offset=36
        local.set 12
        local.get 0
        i32.load offset=2760
        local.tee 6
        i32.const 4
        i32.add
        local.tee 9
        local.get 0
        i32.load offset=2756
        local.tee 5
        i32.gt_u
        if  ;; label = @3
          local.get 11
          local.get 9
          call $fn_247
          local.get 0
          i32.load offset=2756
          local.set 5
        end
        local.get 0
        local.get 9
        i32.store offset=2760
        local.get 0
        i32.load offset=2752
        local.tee 8
        local.get 6
        i32.add
        local.get 12
        i32.store
        local.get 7
        f32.load offset=40
        local.set 16
        local.get 5
        local.get 6
        i32.const 8
        i32.add
        local.tee 12
        i32.lt_u
        if  ;; label = @3
          local.get 11
          local.get 12
          call $fn_247
          local.get 0
          i32.load offset=2752
          local.set 8
          local.get 0
          i32.load offset=2756
          local.set 5
        end
        local.get 0
        local.get 12
        i32.store offset=2760
        local.get 8
        local.get 9
        i32.add
        local.get 16
        f32.store
        local.get 7
        i32.load offset=44
        local.set 9
        local.get 5
        local.get 6
        i32.const 12
        i32.add
        local.tee 13
        i32.lt_u
        if  ;; label = @3
          local.get 11
          local.get 13
          call $fn_247
          local.get 0
          i32.load offset=2752
          local.set 8
          local.get 0
          i32.load offset=2756
          local.set 5
        end
        local.get 0
        local.get 13
        i32.store offset=2760
        local.get 8
        local.get 12
        i32.add
        local.get 9
        i32.store
        local.get 7
        i32.load8_u offset=48
        local.set 7
        local.get 5
        local.get 6
        i32.const 16
        i32.add
        local.tee 9
        i32.lt_u
        if  ;; label = @3
          local.get 11
          local.get 9
          call $fn_247
          local.get 0
          i32.load offset=2752
          local.set 8
        end
        local.get 0
        local.get 9
        i32.store offset=2760
        local.get 8
        local.get 13
        i32.add
        local.get 7
        i32.store
        local.get 14
        i32.const 1
        i32.add
        local.tee 14
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 10
    i32.load offset=8
    local.set 2
    local.get 9
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      local.get 11
      local.get 1
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 8
      local.get 0
      i32.load offset=2756
      local.set 5
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 8
    local.get 9
    i32.add
    local.get 2
    i32.store
    local.get 5
    local.get 10
    i32.load offset=8
    i32.const 3
    i32.shl
    local.tee 2
    local.get 1
    i32.add
    local.tee 8
    i32.lt_u
    if  ;; label = @1
      local.get 11
      local.get 8
      call $fn_247
    end
    local.get 0
    local.get 8
    i32.store offset=2760
    local.get 2
    if  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load offset=2752
        local.get 1
        i32.add
        local.get 3
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load offset=2760
      local.set 8
    end
    local.get 10
    i32.load offset=4
    local.set 2
    local.get 8
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 11
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 8
    i32.add
    local.get 2
    i32.store
    i32.const 0
    local.set 8
    local.get 10
    i32.load offset=4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 11
        local.get 4
        local.get 8
        i32.const 40
        i32.mul
        i32.add
        call $fn_2657
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 10
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10745
  ;; Initial table slot: 1318
  (func $fn_10745 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 80
    i32.const 48
    local.get 2
    select
    i32.store offset=12
    local.get 0
    i32.const 66
    local.get 8
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 6
    i32.const 16
    i32.add
    local.tee 7
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 7
      call $fn_247
    end
    local.get 0
    local.get 7
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 6
    i32.add
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.load offset=2760
    local.tee 6
    i32.const 4
    i32.add
    local.tee 7
    local.get 0
    i32.load offset=2756
    local.tee 1
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 7
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 1
    end
    local.get 0
    local.get 7
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 9
    local.get 6
    i32.add
    local.get 3
    i32.store
    local.get 0
    i32.const 2748
    i32.add
    local.set 3
    local.get 1
    local.get 6
    i32.const 20
    i32.add
    local.tee 6
    i32.lt_u
    if  ;; label = @1
      local.get 3
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 9
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 7
    local.get 9
    i32.add
    local.get 4
    v128.load align=1
    v128.store align=1
    local.get 0
    i32.load offset=2760
    local.tee 7
    i32.const 4
    i32.add
    local.tee 6
    local.get 0
    i32.load offset=2756
    local.tee 4
    i32.gt_u
    if  ;; label = @1
      local.get 3
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 4
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 1
    local.get 7
    i32.add
    local.get 5
    i32.store
    local.get 4
    local.get 7
    i32.const 8
    i32.add
    local.tee 5
    i32.lt_u
    if  ;; label = @1
      local.get 3
      local.get 5
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 1
    end
    local.get 0
    local.get 5
    i32.store offset=2760
    local.get 1
    local.get 6
    i32.add
    local.get 2
    i32.const 0
    i32.ne
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 7
      i32.const 40
      i32.add
      local.tee 4
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 3
        local.get 4
        call $fn_247
        local.get 0
        i32.load offset=2752
        local.set 1
      end
      local.get 0
      local.get 4
      i32.store offset=2760
      local.get 1
      local.get 5
      i32.add
      local.tee 0
      local.get 2
      v128.load offset=16 align=1
      v128.store offset=16 align=1
      local.get 0
      local.get 2
      v128.load align=1
      v128.store align=1
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10746
  ;; Initial table slot: 1314
  (func $fn_10746 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 2
    call $fn_218
    i32.const -4
    i32.and
    i32.const 8
    i32.add
    local.set 4
    local.get 6
    local.get 3
    if (result i32)  ;; label = @1
      local.get 3
      i32.load offset=16
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      i32.const 4
      i32.add
    else
      i32.const 4
    end
    local.get 4
    i32.add
    i32.const 20
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 53
    local.get 6
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 16
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 4
      call $fn_247
    end
    local.get 0
    local.get 4
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 5
    i32.add
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.const 2748
    i32.add
    local.tee 4
    local.get 2
    i32.const -1
    call $fn_5816
    local.get 3
    if (result i32)  ;; label = @1
      local.get 3
      i32.load offset=16
    else
      i32.const 0
    end
    local.set 1
    local.get 0
    i32.load offset=2760
    local.tee 7
    i32.const 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 4
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 7
    local.get 0
    i32.load offset=2752
    local.tee 5
    i32.add
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=12
      local.set 7
      local.get 2
      local.get 1
      i32.const 3
      i32.add
      local.tee 8
      i32.const -4
      i32.and
      local.tee 9
      i32.add
      local.tee 3
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 4
        local.get 3
        call $fn_247
        local.get 0
        i32.load offset=2752
        local.set 5
      end
      local.get 0
      local.get 3
      i32.store offset=2760
      local.get 2
      local.get 5
      i32.add
      local.set 0
      local.get 1
      local.get 9
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 8
        i32.const -4
        i32.and
        i32.add
        i32.const 4
        i32.sub
        i32.const 0
        i32.store
      end
      local.get 1
      i32.eqz
      local.tee 2
      br_if 0 (;@1;)
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 7
      local.get 1
      memory.copy
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10747
  ;; Initial table slot: 1315
  (func $fn_10747 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 48
    i32.store offset=12
    local.get 0
    i32.const 58
    local.get 8
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    local.get 1
    call $fn_3572
    local.set 5
    local.get 0
    i32.load offset=2760
    local.tee 3
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    local.tee 6
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 6
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 4
    local.get 3
    i32.add
    local.get 5
    i32.store
    local.get 0
    i32.const 2748
    i32.add
    local.set 5
    local.get 6
    local.get 3
    i32.const 16
    i32.add
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 5
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 4
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 1
    local.get 4
    i32.add
    local.tee 1
    local.get 2
    i32.load offset=8
    i32.store offset=8
    local.get 1
    local.get 2
    i64.load align=4
    i64.store align=4
    local.get 0
    i32.load offset=2760
    local.tee 3
    i32.const 12
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 5
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 3
    i32.add
    local.tee 1
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    i64.load align=4
    i64.store align=4
    local.get 1
    local.get 3
    i32.load offset=8
    i32.store offset=8
    local.get 2
    f32.load offset=24
    local.set 10
    local.get 0
    i32.load offset=2760
    local.tee 6
    i32.const 4
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=2756
    local.tee 1
    i32.gt_u
    if  ;; label = @1
      local.get 5
      local.get 4
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 1
    end
    local.get 0
    local.get 4
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 3
    local.get 6
    i32.add
    local.get 10
    f32.store
    local.get 2
    i32.load offset=28
    local.set 9
    local.get 1
    local.get 6
    i32.const 8
    i32.add
    local.tee 7
    i32.lt_u
    if  ;; label = @1
      local.get 5
      local.get 7
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 3
      local.get 0
      i32.load offset=2756
      local.set 1
    end
    local.get 0
    local.get 7
    i32.store offset=2760
    local.get 3
    local.get 4
    i32.add
    local.get 9
    i32.store
    local.get 2
    i32.load offset=32
    local.set 9
    local.get 1
    local.get 6
    i32.const 12
    i32.add
    local.tee 4
    i32.lt_u
    if  ;; label = @1
      local.get 5
      local.get 4
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 3
      local.get 0
      i32.load offset=2756
      local.set 1
    end
    local.get 0
    local.get 4
    i32.store offset=2760
    local.get 3
    local.get 7
    i32.add
    local.get 9
    i32.store
    local.get 2
    i32.load offset=36
    local.set 7
    local.get 1
    local.get 6
    i32.const 16
    i32.add
    local.tee 2
    i32.lt_u
    if  ;; label = @1
      local.get 5
      local.get 2
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 3
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 3
    local.get 4
    i32.add
    local.get 7
    i32.store
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10748
  ;; Initial table slot: 1310
  (func $fn_10748 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    local.get 12
    local.get 5
    i32.const 5
    i32.shl
    i32.const 4
    i32.const 16
    local.get 7
    i32.load
    select
    i32.or
    local.get 5
    i32.const 2
    i32.shl
    local.tee 15
    i32.const 4
    i32.add
    i32.const 0
    local.get 4
    select
    i32.add
    local.tee 10
    i32.const 36
    i32.add
    local.get 10
    i32.const 20
    i32.add
    local.get 8
    select
    i32.store offset=8
    local.get 0
    i32.const 48
    local.get 12
    i32.const 8
    i32.add
    call $fn_437
    block  ;; label = @1
      local.get 9
      if  ;; label = @2
        local.get 0
        i32.const 2724
        i32.add
        local.get 9
        call $fn_593
        local.get 0
        i32.load offset=2728
        local.set 9
        local.get 0
        i32.load offset=2760
        local.tee 11
        i32.const 4
        i32.add
        local.tee 10
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 2748
          i32.add
          local.get 10
          call $fn_247
        end
        local.get 0
        local.get 10
        i32.store offset=2760
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2760
      local.tee 11
      i32.const 4
      i32.add
      local.tee 10
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 10
        call $fn_247
      end
      local.get 0
      local.get 10
      i32.store offset=2760
      i32.const 0
      local.set 9
    end
    local.get 0
    i32.load offset=2752
    local.get 11
    i32.add
    local.get 9
    i32.store
    local.get 0
    i32.const 2768
    i32.add
    local.set 11
    block  ;; label = @1
      local.get 0
      i32.load offset=2772
      local.tee 13
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=28
        local.set 14
        local.get 11
        i32.load
        local.set 16
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 16
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.load offset=28
          local.get 14
          i32.eq
          br_if 2 (;@1;)
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 12
      local.get 1
      i32.store offset=12
      local.get 11
      local.get 12
      i32.const 12
      i32.add
      call $fn_311
      drop
      block  ;; label = @2
        local.get 12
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
      local.get 0
      i32.load offset=2772
      i32.const 1
      i32.sub
      local.set 9
      local.get 0
      i32.load offset=2760
      local.set 10
    end
    local.get 10
    i32.const 4
    i32.add
    local.tee 13
    local.get 0
    i32.load offset=2756
    local.tee 11
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 13
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 11
    end
    local.get 0
    local.get 13
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 1
    local.get 10
    i32.add
    local.get 9
    i32.store
    local.get 11
    local.get 10
    i32.const 8
    i32.add
    local.tee 14
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 14
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 11
      local.get 0
      i32.load offset=2752
      local.set 1
    end
    local.get 0
    local.get 14
    i32.store offset=2760
    local.get 1
    local.get 13
    i32.add
    local.get 4
    i32.const 0
    i32.ne
    local.tee 9
    i32.const 2
    i32.or
    local.get 9
    local.get 8
    select
    i32.const 4
    i32.or
    i32.store
    local.get 11
    local.get 10
    i32.const 12
    i32.add
    local.tee 9
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 9
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 11
      local.get 0
      i32.load offset=2752
      local.set 1
    end
    local.get 0
    local.get 9
    i32.store offset=2760
    local.get 1
    local.get 14
    i32.add
    local.get 5
    i32.store
    local.get 0
    i32.const 2748
    i32.add
    local.set 10
    local.get 11
    local.get 9
    local.get 5
    i32.const 4
    i32.shl
    local.tee 5
    i32.add
    local.tee 1
    i32.lt_u
    if  ;; label = @1
      local.get 10
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 5
    if  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 0
        i32.load offset=2752
        local.get 9
        i32.add
        local.get 2
        local.get 5
        memory.copy
      end
      local.get 0
      i32.load offset=2760
      local.set 1
    end
    local.get 1
    local.get 5
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 10
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    block  ;; label = @1
      local.get 5
      i32.eqz
      local.tee 2
      br_if 0 (;@1;)
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2752
      local.get 1
      i32.add
      local.get 3
      local.get 5
      memory.copy
    end
    local.get 4
    if  ;; label = @1
      local.get 0
      i32.load offset=2760
      local.tee 1
      local.get 15
      i32.add
      local.tee 9
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 10
        local.get 9
        call $fn_247
      end
      local.get 0
      local.get 9
      i32.store offset=2760
      local.get 15
      if  ;; label = @2
        local.get 15
        if  ;; label = @3
          local.get 0
          i32.load offset=2752
          local.get 1
          i32.add
          local.get 4
          local.get 15
          memory.copy
        end
        local.get 0
        i32.load offset=2760
        local.set 9
      end
      local.get 9
      i32.const 4
      i32.add
      local.tee 1
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 10
        local.get 1
        call $fn_247
      end
      local.get 0
      local.get 1
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 9
      i32.add
      local.get 6
      i32.store
    end
    local.get 8
    if  ;; label = @1
      local.get 0
      i32.load offset=2760
      local.tee 2
      i32.const 16
      i32.add
      local.tee 1
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 10
        local.get 1
        call $fn_247
      end
      local.get 0
      local.get 1
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 2
      i32.add
      local.get 8
      v128.load align=1
      v128.store align=1
    end
    local.get 10
    local.get 7
    call $fn_2119
    local.get 12
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10749
  ;; Initial table slot: 1305
  (func $fn_10749 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 124
    i32.const 108
    local.get 2
    select
    local.tee 6
    i32.const 32
    i32.add
    local.get 6
    local.get 3
    select
    local.tee 6
    local.get 6
    i32.const 4
    i32.add
    local.get 4
    i32.const 13
    i32.eq
    local.tee 10
    select
    i32.store offset=12
    local.get 0
    i32.const 43
    local.get 8
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 5
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 11
    local.get 0
    i32.load offset=2760
    local.tee 7
    i32.const 4
    i32.add
    local.tee 6
    local.get 0
    i32.load offset=2756
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 5
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 9
    local.get 7
    i32.add
    local.get 11
    i32.store
    local.get 5
    local.get 7
    i32.const 100
    i32.add
    local.tee 7
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 7
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 9
    end
    local.get 0
    local.get 7
    i32.store offset=2760
    local.get 6
    local.get 9
    i32.add
    local.get 1
    i32.const 96
    memory.copy
    local.get 0
    i32.load offset=2760
    local.tee 6
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 5
    local.get 6
    i32.add
    local.get 3
    i32.const 0
    i32.ne
    i32.const 2
    i32.const 0
    local.get 2
    select
    i32.or
    local.tee 7
    local.get 7
    i32.const 8
    i32.or
    local.get 10
    select
    local.tee 7
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 6
      i32.const 20
      i32.add
      local.tee 6
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 6
        call $fn_247
        local.get 0
        i32.load offset=2752
        local.set 5
      end
      local.get 0
      local.get 6
      i32.store offset=2760
      local.get 1
      local.get 5
      i32.add
      local.get 2
      v128.load align=1
      v128.store align=1
    end
    local.get 3
    if  ;; label = @1
      local.get 0
      i32.load offset=2760
      local.tee 2
      i32.const 32
      i32.add
      local.tee 1
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 1
        call $fn_247
      end
      local.get 0
      local.get 1
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 2
      i32.add
      local.tee 1
      local.get 3
      v128.load align=1
      v128.store align=1
      local.get 1
      local.get 3
      v128.load offset=16 align=1
      v128.store offset=16 align=1
    end
    local.get 7
    i32.const 8
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load offset=2760
      local.tee 2
      i32.const 4
      i32.add
      local.tee 1
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 1
        call $fn_247
      end
      local.get 0
      local.get 1
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 2
      i32.add
      local.get 4
      i32.store
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10750
  ;; Initial table slot: 1312
  (func $fn_10750 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 20
    i32.store offset=12
    local.get 0
    i32.const 62
    local.get 6
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 3
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 5
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.get 5
    i32.store
    i32.const 0
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 2816
    i32.add
    local.set 7
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=2820
      local.tee 8
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 9
        local.get 7
        i32.load
        local.set 10
        loop  ;; label = @3
          local.get 3
          i32.const 1
          i32.add
          local.tee 5
          local.get 10
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.load offset=4
          local.get 9
          i32.eq
          br_if 2 (;@1;)
          drop
          local.get 8
          local.get 5
          local.tee 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 4
      local.get 1
      i32.store offset=12
      local.get 7
      local.get 4
      i32.const 12
      i32.add
      call $fn_311
      drop
      block  ;; label = @2
        local.get 4
        i32.load offset=12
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
        call $free
      end
      local.get 0
      i32.load offset=2820
    end
    local.set 3
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 5
    i32.add
    local.get 3
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.load offset=2760
    local.tee 3
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 5
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 4
    local.get 3
    i32.add
    i32.const 0
    i32.store
    local.get 5
    local.get 3
    i32.const 8
    i32.add
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 4
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 1
    local.get 4
    i32.add
    local.get 2
    i32.store
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10751
  ;; Initial table slot: 1316
  (func $fn_10751 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 54
        local.get 3
        i32.const 4
        i32.add
        call $fn_437
        local.get 0
        i32.const 2792
        i32.add
        local.set 5
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=2796
          local.tee 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 5
            i32.load
            local.set 7
            loop  ;; label = @5
              local.get 4
              i32.const 1
              i32.add
              local.tee 2
              local.get 7
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 1
              i32.eq
              br_if 2 (;@3;)
              drop
              local.get 6
              local.get 2
              local.tee 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 1
          i32.store offset=8
          local.get 5
          local.get 3
          i32.const 8
          i32.add
          call $fn_311
          drop
          block  ;; label = @4
            local.get 3
            i32.load offset=8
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
          i32.load offset=2796
        end
        local.set 2
        local.get 0
        i32.load offset=2760
        local.tee 4
        i32.const 4
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 2748
          i32.add
          local.get 1
          call $fn_247
        end
        br 1 (;@1;)
      end
      local.get 3
      i32.const 44
      i32.store offset=4
      local.get 0
      i32.const 55
      local.get 3
      i32.const 4
      i32.add
      call $fn_437
      local.get 0
      i32.const 2748
      i32.add
      local.tee 6
      local.get 2
      call $fn_2657
      local.get 0
      i32.const 2792
      i32.add
      local.set 5
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=2796
        local.tee 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 5
          i32.load
          local.set 8
          loop  ;; label = @4
            local.get 4
            i32.const 1
            i32.add
            local.tee 2
            local.get 8
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 1
            i32.eq
            br_if 2 (;@2;)
            drop
            local.get 7
            local.get 2
            local.tee 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 1
        i32.store offset=12
        local.get 5
        local.get 3
        i32.const 12
        i32.add
        call $fn_311
        drop
        block  ;; label = @3
          local.get 3
          i32.load offset=12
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
        local.get 0
        i32.load offset=2796
      end
      local.set 2
      local.get 0
      i32.load offset=2760
      local.tee 4
      i32.const 4
      i32.add
      local.tee 1
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 6
        local.get 1
        call $fn_247
      end
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.get 2
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10752
  ;; Initial table slot: 1317
  (func $fn_10752 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 8
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 15
        local.get 4
        i32.const 4
        i32.add
        call $fn_437
        local.get 0
        i32.const 2780
        i32.add
        local.set 5
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=2784
          local.tee 6
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.set 7
            local.get 5
            i32.load
            local.set 8
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
              local.tee 2
              local.get 8
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.load offset=8
              local.get 7
              i32.eq
              br_if 2 (;@3;)
              drop
              local.get 6
              local.get 2
              local.tee 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 4
          local.get 1
          i32.store offset=8
          local.get 5
          local.get 4
          i32.const 8
          i32.add
          call $fn_311
          drop
          block  ;; label = @4
            local.get 4
            i32.load offset=8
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
          i32.load offset=2784
        end
        local.set 2
        local.get 0
        i32.load offset=2760
        local.tee 3
        i32.const 4
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 2748
          i32.add
          local.get 1
          call $fn_247
        end
        br 1 (;@1;)
      end
      local.get 2
      i32.const 908636
      local.get 2
      select
      local.set 2
      local.get 4
      i32.const 48
      i32.store offset=4
      local.get 0
      i32.const 44
      local.get 4
      i32.const 4
      i32.add
      call $fn_437
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.const 2724
          i32.add
          local.get 3
          call $fn_593
          local.get 0
          i32.load offset=2728
          local.set 3
          local.get 0
          i32.load offset=2760
          local.tee 5
          i32.const 4
          i32.add
          local.tee 6
          local.get 0
          i32.load offset=2756
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 2748
            i32.add
            local.get 6
            call $fn_247
          end
          local.get 0
          local.get 6
          i32.store offset=2760
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=2760
        local.tee 5
        i32.const 4
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 2748
          i32.add
          local.get 3
          call $fn_247
        end
        local.get 0
        local.get 3
        i32.store offset=2760
        i32.const 0
        local.set 3
      end
      local.get 0
      i32.load offset=2752
      local.get 5
      i32.add
      local.get 3
      i32.store
      local.get 0
      i32.const 2748
      i32.add
      local.tee 6
      local.get 2
      call $fn_2657
      local.get 0
      i32.const 2780
      i32.add
      local.set 5
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=2784
        local.tee 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          local.set 8
          local.get 5
          i32.load
          local.set 9
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.const 1
            i32.add
            local.tee 2
            local.get 9
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.load offset=8
            local.get 8
            i32.eq
            br_if 2 (;@2;)
            drop
            local.get 7
            local.get 2
            local.tee 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 4
        local.get 1
        i32.store offset=12
        local.get 5
        local.get 4
        i32.const 12
        i32.add
        call $fn_311
        drop
        block  ;; label = @3
          local.get 4
          i32.load offset=12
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
        local.get 0
        i32.load offset=2784
      end
      local.set 2
      local.get 0
      i32.load offset=2760
      local.tee 3
      i32.const 4
      i32.add
      local.tee 1
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 6
        local.get 1
        call $fn_247
      end
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 3
    i32.add
    local.get 2
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10753
  ;; Initial table slot: 1327
  (func $fn_10753 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.store offset=8
    local.get 0
    i32.const 77
    local.get 3
    i32.const 8
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 2
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 2
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 5
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 5
      call $fn_247
    end
    local.get 0
    local.get 5
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.get 2
    i32.store
    local.get 0
    i32.const 2828
    i32.add
    local.set 6
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=2832
      local.tee 7
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.set 8
        local.get 6
        i32.load
        local.set 9
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
          local.tee 2
          local.get 9
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.load offset=8
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          drop
          local.get 7
          local.get 2
          local.tee 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 3
      local.get 1
      i32.store offset=12
      local.get 6
      local.get 3
      i32.const 12
      i32.add
      call $fn_311
      drop
      block  ;; label = @2
        local.get 3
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
      local.get 0
      i32.load offset=2760
      local.set 5
      local.get 0
      i32.load offset=2832
    end
    local.set 2
    local.get 5
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 5
    i32.add
    local.get 2
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10754
  ;; Initial table slot: 1303
  (func $fn_10754 (type 50) (param i32 i32 f32 f32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 20
    i32.store offset=12
    local.get 0
    i32.const 45
    local.get 7
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 4
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 6
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 4
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 4
      call $fn_247
    end
    local.get 0
    local.get 4
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 5
    i32.add
    local.get 6
    i32.store
    i32.const 0
    local.set 4
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.const 2804
    i32.add
    local.set 8
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=2808
      local.tee 9
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=20
        local.set 10
        local.get 8
        i32.load
        local.set 11
        loop  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
          local.tee 6
          local.get 11
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.load offset=20
          local.get 10
          i32.eq
          br_if 2 (;@1;)
          drop
          local.get 9
          local.get 6
          local.tee 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 5
      local.get 1
      i32.store offset=12
      local.get 8
      local.get 5
      i32.const 12
      i32.add
      call $fn_311
      drop
      block  ;; label = @2
        local.get 5
        i32.load offset=12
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
        call $fn_756
        call $free_if_nonzero_208
      end
      local.get 0
      i32.load offset=2808
    end
    local.set 4
    local.get 0
    i32.load offset=2760
    local.tee 6
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 6
    i32.add
    local.get 4
    i32.store
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    local.tee 6
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 6
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 5
    local.get 4
    i32.add
    local.get 2
    f32.store
    local.get 6
    local.get 4
    i32.const 8
    i32.add
    local.tee 4
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 4
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 5
    end
    local.get 0
    local.get 4
    i32.store offset=2760
    local.get 1
    local.get 5
    i32.add
    local.get 3
    f32.store
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10755
  ;; Initial table slot: 1309
  (func $fn_10755 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 0
    local.get 2
    call $fn_5801
    local.tee 12
    i32.const 32
    i32.add
    i32.store offset=8
    local.get 0
    i32.const 74
    local.get 8
    i32.const 8
    i32.add
    call $fn_437
    block  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 0
        i32.const 2724
        i32.add
        local.get 5
        call $fn_593
        local.get 0
        i32.load offset=2728
        local.set 5
        local.get 0
        i32.load offset=2760
        local.tee 7
        i32.const 4
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 2748
          i32.add
          local.get 6
          call $fn_247
        end
        local.get 0
        local.get 6
        i32.store offset=2760
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2760
      local.tee 7
      i32.const 4
      i32.add
      local.tee 6
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 6
        call $fn_247
      end
      local.get 0
      local.get 6
      i32.store offset=2760
      i32.const 0
      local.set 5
    end
    local.get 0
    i32.load offset=2752
    local.get 7
    i32.add
    local.get 5
    i32.store
    local.get 0
    i32.const 2768
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load offset=2772
      local.tee 9
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=28
        local.set 10
        local.get 7
        i32.load
        local.set 11
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 11
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.load offset=28
          local.get 10
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 8
      local.get 1
      i32.store offset=12
      local.get 7
      local.get 8
      i32.const 12
      i32.add
      call $fn_311
      drop
      block  ;; label = @2
        local.get 8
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
      local.get 0
      i32.load offset=2772
      i32.const 1
      i32.sub
      local.set 5
      local.get 0
      i32.load offset=2760
      local.set 6
    end
    local.get 6
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    local.tee 7
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 7
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 6
    local.get 0
    i32.load offset=2752
    local.tee 6
    i32.add
    local.get 5
    i32.store
    local.get 0
    i32.const 2748
    i32.add
    local.set 5
    local.get 7
    local.get 1
    local.get 12
    i32.const 3
    i32.add
    local.tee 10
    i32.const -4
    i32.and
    local.tee 11
    i32.add
    local.tee 9
    i32.lt_u
    if  ;; label = @1
      local.get 5
      local.get 9
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 6
    end
    local.get 0
    local.get 9
    i32.store offset=2760
    local.get 1
    local.get 6
    i32.add
    local.set 1
    local.get 11
    local.get 12
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 10
      i32.const -4
      i32.and
      i32.add
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
    end
    local.get 1
    local.get 2
    call $fn_5801
    drop
    local.get 0
    i32.load offset=2760
    local.tee 2
    i32.const 16
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 5
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 2
    i32.add
    local.get 3
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.load offset=2760
    local.tee 2
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 5
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 2
    i32.add
    local.get 4
    i32.store
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10756
  ;; Initial table slot: 1308
  (func $fn_10756 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 52
    i32.const 64
    local.get 4
    i32.load
    select
    i32.store offset=8
    local.get 0
    i32.const 73
    local.get 9
    i32.const 8
    i32.add
    call $fn_437
    block  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 0
        i32.const 2724
        i32.add
        local.get 5
        call $fn_593
        local.get 0
        i32.load offset=2728
        local.set 5
        local.get 0
        i32.load offset=2760
        local.tee 7
        i32.const 4
        i32.add
        local.tee 8
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 2748
          i32.add
          local.get 8
          call $fn_247
        end
        local.get 0
        local.get 8
        i32.store offset=2760
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2760
      local.tee 7
      i32.const 4
      i32.add
      local.tee 8
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 8
        call $fn_247
      end
      local.get 0
      local.get 8
      i32.store offset=2760
      i32.const 0
      local.set 5
    end
    local.get 0
    i32.load offset=2752
    local.get 7
    i32.add
    local.get 5
    i32.store
    local.get 0
    i32.const 2768
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load offset=2772
      local.tee 10
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=28
        local.set 11
        local.get 7
        i32.load
        local.set 12
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 12
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.load offset=28
          local.get 11
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 9
      local.get 1
      i32.store offset=12
      local.get 7
      local.get 9
      i32.const 12
      i32.add
      call $fn_311
      drop
      block  ;; label = @2
        local.get 9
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
      local.get 0
      i32.load offset=2772
      i32.const 1
      i32.sub
      local.set 5
      local.get 0
      i32.load offset=2760
      local.set 8
    end
    local.get 8
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    local.tee 7
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 7
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 10
    local.get 8
    i32.add
    local.get 5
    i32.store
    local.get 7
    local.get 8
    i32.const 20
    i32.add
    local.tee 5
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 5
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 10
    end
    local.get 0
    local.get 5
    i32.store offset=2760
    local.get 1
    local.get 10
    i32.add
    local.get 2
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.load offset=2760
    local.tee 2
    i32.const 16
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 2
    i32.add
    local.get 3
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.const 2748
    i32.add
    local.tee 2
    local.get 4
    call $fn_2119
    local.get 0
    i32.load offset=2760
    local.tee 3
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 2
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 3
    i32.add
    local.get 6
    i32.store
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10757
  ;; Initial table slot: 1307
  (func $fn_10757 (type 44) (param i32 i32 f32 f32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 24
    i32.const 36
    local.get 4
    i32.load
    select
    i32.store offset=8
    local.get 0
    i32.const 72
    local.get 8
    i32.const 8
    i32.add
    call $fn_437
    block  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 0
        i32.const 2724
        i32.add
        local.get 5
        call $fn_593
        local.get 0
        i32.load offset=2728
        local.set 5
        local.get 0
        i32.load offset=2760
        local.tee 7
        i32.const 4
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 2748
          i32.add
          local.get 6
          call $fn_247
        end
        local.get 0
        local.get 6
        i32.store offset=2760
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=2760
      local.tee 7
      i32.const 4
      i32.add
      local.tee 6
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 6
        call $fn_247
      end
      local.get 0
      local.get 6
      i32.store offset=2760
      i32.const 0
      local.set 5
    end
    local.get 0
    i32.load offset=2752
    local.get 7
    i32.add
    local.get 5
    i32.store
    local.get 0
    i32.const 2768
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load offset=2772
      local.tee 9
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=28
        local.set 10
        local.get 7
        i32.load
        local.set 11
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 11
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.load offset=28
          local.get 10
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 8
      local.get 1
      i32.store offset=12
      local.get 7
      local.get 8
      i32.const 12
      i32.add
      call $fn_311
      drop
      block  ;; label = @2
        local.get 8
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
      local.get 0
      i32.load offset=2772
      i32.const 1
      i32.sub
      local.set 5
      local.get 0
      i32.load offset=2760
      local.set 6
    end
    local.get 6
    i32.const 4
    i32.add
    local.tee 9
    local.get 0
    i32.load offset=2756
    local.tee 7
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 9
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 7
    end
    local.get 0
    local.get 9
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 1
    local.get 6
    i32.add
    local.get 5
    i32.store
    local.get 7
    local.get 6
    i32.const 8
    i32.add
    local.tee 5
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 5
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 7
      local.get 0
      i32.load offset=2752
      local.set 1
    end
    local.get 0
    local.get 5
    i32.store offset=2760
    local.get 1
    local.get 9
    i32.add
    local.get 2
    f32.store
    local.get 7
    local.get 6
    i32.const 12
    i32.add
    local.tee 6
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 1
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 1
    local.get 5
    i32.add
    local.get 3
    f32.store
    local.get 0
    i32.const 2748
    i32.add
    local.get 4
    call $fn_2119
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10758
  ;; Initial table slot: 1301
  (func $fn_10758 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.store offset=12
    local.get 0
    i32.const 14
    local.get 3
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 2
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 4
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 5
    i32.add
    local.get 4
    i32.store
    local.get 0
    local.get 1
    call $fn_3572
    local.set 2
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.get 2
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10759
  ;; Initial table slot: 1298
  (func $fn_10759 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 104
    i32.store offset=12
    local.get 0
    i32.const 40
    local.get 5
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 3
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 8
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=2756
    local.tee 6
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 6
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 7
    local.get 4
    i32.add
    local.get 8
    i32.store
    local.get 6
    local.get 4
    i32.const 52
    i32.add
    local.tee 4
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 4
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 7
    end
    local.get 0
    local.get 4
    i32.store offset=2760
    local.get 3
    local.get 7
    i32.add
    local.tee 3
    local.get 1
    v128.load align=1
    v128.store align=1
    local.get 3
    local.get 1
    v128.load offset=32 align=1
    v128.store offset=32 align=1
    local.get 3
    local.get 1
    v128.load offset=16 align=1
    v128.store offset=16 align=1
    local.get 0
    i32.load offset=2760
    local.tee 3
    i32.const 48
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 3
    i32.add
    local.tee 0
    local.get 2
    v128.load align=1
    v128.store align=1
    local.get 0
    local.get 2
    v128.load offset=32 align=1
    v128.store offset=32 align=1
    local.get 0
    local.get 2
    v128.load offset=16 align=1
    v128.store offset=16 align=1
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10760
  ;; Initial table slot: 1297
  (func $fn_10760 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 56
    i32.store offset=12
    local.get 0
    i32.const 22
    local.get 4
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 2
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 7
    local.get 0
    i32.load offset=2760
    local.tee 3
    i32.const 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 2
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 5
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 6
    local.get 3
    i32.add
    local.get 7
    i32.store
    local.get 5
    local.get 3
    i32.const 52
    i32.add
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 6
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 2
    local.get 6
    i32.add
    local.tee 0
    local.get 1
    v128.load align=1
    v128.store align=1
    local.get 0
    local.get 1
    v128.load offset=32 align=1
    v128.store offset=32 align=1
    local.get 0
    local.get 1
    v128.load offset=16 align=1
    v128.store offset=16 align=1
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10761
  ;; Initial table slot: 1302
  (func $fn_10761 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.const 0
    call $fn_1367
    i32.const 8
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 61
    local.get 3
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 2
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 4
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 5
    i32.add
    local.get 4
    i32.store
    local.get 1
    i32.const 0
    call $fn_1367
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 1
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    call $fn_1367
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10762
  ;; Initial table slot: 1296
  (func $fn_10762 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 24
    i32.store offset=12
    local.get 0
    i32.const 21
    local.get 4
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 2
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 7
    local.get 0
    i32.load offset=2760
    local.tee 3
    i32.const 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 2
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 5
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 6
    local.get 3
    i32.add
    local.get 7
    i32.store
    local.get 5
    local.get 3
    i32.const 20
    i32.add
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 6
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 2
    local.get 6
    i32.add
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10763
  ;; Initial table slot: 1300
  (func $fn_10763 (type 44) (param i32 i32 f32 f32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 36
    i32.store offset=12
    local.get 0
    i32.const 60
    local.get 9
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 5
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 10
    local.get 0
    i32.load offset=2760
    local.tee 7
    i32.const 4
    i32.add
    local.tee 6
    local.get 0
    i32.load offset=2756
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 5
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 8
    local.get 7
    i32.add
    local.get 10
    i32.store
    local.get 5
    local.get 7
    i32.const 20
    i32.add
    local.tee 7
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 7
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 8
    end
    local.get 0
    local.get 7
    i32.store offset=2760
    local.get 6
    local.get 8
    i32.add
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.load offset=2760
    local.tee 6
    i32.const 4
    i32.add
    local.tee 7
    local.get 0
    i32.load offset=2756
    local.tee 1
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 7
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 1
    end
    local.get 0
    local.get 7
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 5
    local.get 6
    i32.add
    local.get 2
    f32.store
    local.get 1
    local.get 6
    i32.const 8
    i32.add
    local.tee 8
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 8
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 5
      local.get 0
      i32.load offset=2756
      local.set 1
    end
    local.get 0
    local.get 8
    i32.store offset=2760
    local.get 5
    local.get 7
    i32.add
    local.get 3
    f32.store
    local.get 1
    local.get 6
    i32.const 12
    i32.add
    local.tee 6
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 5
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 5
    local.get 8
    i32.add
    local.get 4
    i32.store
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10764
  ;; Initial table slot: 1299
  (func $fn_10764 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 24
    i32.store offset=12
    local.get 0
    i32.const 12
    local.get 4
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 2
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 7
    local.get 0
    i32.load offset=2760
    local.tee 3
    i32.const 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 2
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 5
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 6
    local.get 3
    i32.add
    local.get 7
    i32.store
    local.get 5
    local.get 3
    i32.const 20
    i32.add
    local.tee 3
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 6
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 2
    local.get 6
    i32.add
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10765
  ;; Initial table slot: 1306
  (func $fn_10765 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 2
    i32.const 3
    i32.shl
    local.tee 8
    i32.const 16
    i32.add
    i32.store offset=12
    local.get 0
    i32.const 16
    local.get 7
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 4
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 5
    local.get 0
    i32.load offset=2760
    local.tee 9
    i32.const 4
    i32.add
    local.tee 10
    local.get 0
    i32.load offset=2756
    local.tee 4
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 10
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 4
    end
    local.get 0
    local.get 10
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 6
    local.get 9
    i32.add
    local.get 5
    i32.store
    local.get 4
    local.get 9
    i32.const 8
    i32.add
    local.tee 5
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 5
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 6
      local.get 0
      i32.load offset=2756
      local.set 4
    end
    local.get 0
    local.get 5
    i32.store offset=2760
    local.get 6
    local.get 10
    i32.add
    local.get 1
    i32.store
    local.get 4
    local.get 9
    i32.const 12
    i32.add
    local.tee 1
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 6
      local.get 0
      i32.load offset=2756
      local.set 4
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 5
    local.get 6
    i32.add
    local.get 2
    i32.store
    local.get 4
    local.get 1
    local.get 8
    i32.add
    local.tee 2
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    block  ;; label = @1
      local.get 8
      i32.eqz
      local.tee 2
      br_if 0 (;@1;)
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2752
      local.get 1
      i32.add
      local.get 3
      local.get 8
      memory.copy
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10766
  ;; Initial table slot: 1295
  (func $fn_10766 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.store offset=12
    local.get 0
    i32.const 67
    local.get 2
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 1
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 3
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.get 3
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10767
  ;; Initial table slot: 1294
  (func $fn_10767 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.store offset=12
    local.get 0
    i32.const 13
    local.get 2
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 1
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 3
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 1
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 1
      call $fn_247
    end
    local.get 0
    local.get 1
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.get 3
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10768
  ;; Public source: SkPictureRecord::onResetClip() | src/core/SkPictureRecord.cpp | match: exact
  ;; Initial table slot: 1324
  (func $fn_10768 (type 0) (param i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=2704
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2696
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.load
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=2752
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 3
        i32.add
        local.tee 4
        i32.load
        local.set 1
        local.get 4
        i32.const 0
        i32.store
        local.get 1
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 4
    i32.store offset=12
    local.get 0
    i32.const 76
    local.get 2
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    call $fn_3303
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10769
  ;; Initial table slot: 1323
  (func $fn_10769 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.const 0
    call $fn_1367
    local.tee 3
    i32.const 8
    i32.add
    i32.store offset=12
    local.get 0
    i32.load offset=2704
    if  ;; label = @1
      local.get 5
      local.get 3
      i32.const 12
      i32.add
      i32.store offset=12
    end
    local.get 0
    i32.const 2
    local.get 5
    i32.const 12
    i32.add
    call $fn_437
    local.get 1
    i32.const 0
    call $fn_1367
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 1
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    call $fn_1367
    drop
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 6
    local.get 4
    i32.add
    local.get 2
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=2704
        local.tee 7
        if  ;; label = @3
          local.get 0
          i32.load offset=2696
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.set 7
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 0
          i32.load offset=2756
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 2748
            i32.add
            local.get 4
            call $fn_247
            local.get 0
            i32.load offset=2752
            local.set 6
          end
          local.get 0
          local.get 4
          i32.store offset=2760
          local.get 3
          local.get 6
          i32.add
          local.get 7
          i32.store
          local.get 0
          i32.load offset=2704
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=2696
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 3
          i32.store
        end
        local.get 5
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_3298)
  ;; Function 10770
  ;; Initial table slot: 1322
  (func $fn_10770 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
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
    local.get 1
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    local.get 3
    i32.store offset=8
    local.get 5
    local.get 4
    i32.const 8
    i32.add
    call $fn_436
    block  ;; label = @1
      local.get 4
      i32.load offset=8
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
    local.get 4
    i32.const 12
    i32.store offset=4
    local.get 0
    i32.const 69
    local.get 4
    i32.const 4
    i32.add
    call $fn_437
    local.get 0
    i32.const 2724
    i32.add
    local.get 5
    call $fn_593
    local.get 0
    i32.load offset=2728
    local.set 9
    local.get 0
    i32.load offset=2760
    local.tee 6
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=2756
    local.tee 7
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 7
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 8
    local.get 6
    i32.add
    local.get 9
    i32.store
    local.get 7
    local.get 6
    i32.const 8
    i32.add
    local.tee 6
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 8
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 3
    local.get 8
    i32.add
    local.get 2
    i32.store
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 4
    local.get 3
    i32.store
    local.get 0
    local.get 4
    local.get 2
    call $fn_3299
    block  ;; label = @1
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
    local.get 5
    call $fn_249
    drop
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10771
  ;; Initial table slot: 1321
  (func $fn_10771 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    call $fn_3572
    local.set 6
    local.get 3
    i32.const 1
    i32.eq
    local.set 10
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 16
    i32.const 12
    local.get 0
    i32.load offset=2704
    select
    i32.store offset=12
    local.get 0
    i32.const 1
    local.get 8
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 7
    i32.const 4
    i32.add
    local.tee 5
    local.get 0
    i32.load offset=2756
    local.tee 9
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 5
      call $fn_247
      local.get 0
      i32.load offset=2756
      local.set 9
    end
    local.get 0
    local.get 5
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 4
    local.get 7
    i32.add
    local.get 6
    i32.store
    local.get 9
    local.get 7
    i32.const 8
    i32.add
    local.tee 6
    i32.lt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=2752
      local.set 4
    end
    local.get 0
    local.get 6
    i32.store offset=2760
    local.get 4
    local.get 5
    i32.add
    i32.const 16
    i32.const 0
    local.get 10
    select
    local.get 2
    i32.or
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=2704
        local.tee 5
        if  ;; label = @3
          local.get 0
          i32.load offset=2696
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.set 5
          local.get 7
          i32.const 12
          i32.add
          local.tee 7
          local.get 0
          i32.load offset=2756
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 2748
            i32.add
            local.get 7
            call $fn_247
            local.get 0
            i32.load offset=2752
            local.set 4
          end
          local.get 0
          local.get 7
          i32.store offset=2760
          local.get 4
          local.get 6
          i32.add
          local.get 5
          i32.store
          local.get 0
          i32.load offset=2704
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=2696
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 6
          i32.store
        end
        local.get 8
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_3300)
  ;; Function 10772
  ;; Initial table slot: 1320
  (func $fn_10772 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 60
    i32.const 56
    local.get 0
    i32.load offset=2704
    select
    i32.store offset=12
    local.get 0
    i32.const 4
    local.get 6
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 48
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 4
      call $fn_247
    end
    local.get 0
    local.get 4
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 5
    i32.add
    local.tee 4
    local.get 1
    v128.load align=1
    v128.store align=1
    local.get 4
    local.get 1
    v128.load offset=32 align=1
    v128.store offset=32 align=1
    local.get 4
    local.get 1
    v128.load offset=16 align=1
    v128.store offset=16 align=1
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 4
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 4
      call $fn_247
    end
    local.get 0
    local.get 4
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 7
    local.get 5
    i32.add
    i32.const 16
    i32.const 0
    local.get 3
    i32.const 1
    i32.eq
    select
    local.get 2
    i32.or
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=2704
        local.tee 8
        if  ;; label = @3
          local.get 0
          i32.load offset=2696
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.set 8
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=2756
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 2748
            i32.add
            local.get 5
            call $fn_247
            local.get 0
            i32.load offset=2752
            local.set 7
          end
          local.get 0
          local.get 5
          i32.store offset=2760
          local.get 4
          local.get 7
          i32.add
          local.get 8
          i32.store
          local.get 0
          i32.load offset=2704
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=2696
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 4
          i32.store
        end
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_3301)
  ;; Function 10773
  ;; Initial table slot: 1319
  (func $fn_10773 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 3
    i32.const 1
    i32.eq
    local.set 6
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 28
    i32.const 24
    local.get 0
    i32.load offset=2704
    select
    i32.store offset=12
    local.get 0
    i32.const 3
    local.get 7
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 16
    i32.add
    local.tee 5
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 5
      call $fn_247
    end
    local.get 0
    local.get 5
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const 4
    i32.add
    local.tee 5
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 5
      call $fn_247
    end
    local.get 0
    local.get 5
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 8
    local.get 4
    i32.add
    i32.const 16
    i32.const 0
    local.get 6
    select
    local.get 2
    i32.or
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=2704
        local.tee 6
        if  ;; label = @3
          local.get 0
          i32.load offset=2696
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.set 6
          local.get 4
          i32.const 8
          i32.add
          local.tee 4
          local.get 0
          i32.load offset=2756
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 2748
            i32.add
            local.get 4
            call $fn_247
            local.get 0
            i32.load offset=2752
            local.set 8
          end
          local.get 0
          local.get 4
          i32.store offset=2760
          local.get 5
          local.get 8
          i32.add
          local.get 6
          i32.store
          local.get 0
          i32.load offset=2704
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=2696
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 5
          i32.store
        end
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_3305)
  ;; Function 10774
  ;; Public source: SkPictureRecord::didTranslate(float, float) | src/core/SkPictureRecord.cpp | match: exact
  ;; Initial table slot: 1292
  (func $fn_10774 (type 31) (param i32 f32 f32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    i32.const 1065353216
    i32.store
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 3
    i32.const 1065353216
    i32.store offset=20
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 3
    i64.const 4575657221408423936
    i64.store offset=56 align=4
    local.get 3
    local.get 2
    f32.store offset=52
    local.get 3
    local.get 1
    f32.store offset=48
    local.get 3
    i64.const 1065353216
    i64.store offset=40 align=4
    local.get 0
    local.get 3
    local.get 0
    i32.load
    i32.load offset=72
    call_indirect (type 2)
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10775
  ;; Public source: SkPictureRecord::didScale(float, float) | src/core/SkPictureRecord.cpp | match: exact
  ;; Initial table slot: 1293
  (func $fn_10775 (type 31) (param i32 f32 f32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    f32.store
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 3
    local.get 2
    f32.store offset=20
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 3
    i32.const 1065353216
    i32.store offset=40
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=44 align=4
    local.get 3
    i32.const 1065353216
    i32.store offset=60
    local.get 0
    local.get 3
    local.get 0
    i32.load
    i32.load offset=72
    call_indirect (type 2)
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10776
  ;; Initial table slot: 1291
  (func $fn_10776 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 68
    i32.store offset=12
    local.get 0
    i32.const 71
    local.get 2
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const -64
    i32.sub
    local.tee 3
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.tee 0
    local.get 1
    v128.load align=1
    v128.store align=1
    local.get 0
    local.get 1
    v128.load offset=48 align=1
    v128.store offset=48 align=1
    local.get 0
    local.get 1
    v128.load offset=32 align=1
    v128.store offset=32 align=1
    local.get 0
    local.get 1
    v128.load offset=16 align=1
    v128.store offset=16 align=1
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10777
  ;; Initial table slot: 1290
  (func $fn_10777 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 68
    i32.store offset=12
    local.get 0
    i32.const 68
    local.get 2
    i32.const 12
    i32.add
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 4
    i32.const -64
    i32.sub
    local.tee 3
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 3
      call $fn_247
    end
    local.get 0
    local.get 3
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.get 4
    i32.add
    local.tee 0
    local.get 1
    v128.load align=1
    v128.store align=1
    local.get 0
    local.get 1
    v128.load offset=48 align=1
    v128.store offset=48 align=1
    local.get 0
    local.get 1
    v128.load offset=32 align=1
    v128.store offset=32 align=1
    local.get 0
    local.get 1
    v128.load offset=16 align=1
    v128.store offset=16 align=1
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10778
  ;; Public source: SkPictureRecord::willRestore() | src/core/SkPictureRecord.cpp | match: exact
  ;; Initial table slot: 1288
  (func $fn_10778 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=2704
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2696
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.load
      local.tee 1
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=2760
        local.set 3
        local.get 0
        i32.load offset=2752
        local.set 4
        loop  ;; label = @3
          local.get 1
          local.get 4
          i32.add
          local.tee 5
          i32.load
          local.set 1
          local.get 5
          local.get 3
          i32.store
          local.get 1
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 4
      i32.store offset=12
      local.get 0
      i32.const 28
      local.get 2
      i32.const 12
      i32.add
      call $fn_437
      local.get 0
      local.get 0
      i32.load offset=2704
      i32.const 1
      i32.sub
      i32.store offset=2704
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10779
  ;; Initial table slot: 1287
  (func $fn_10779 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=2760
    local.set 3
    local.get 0
    i32.const 2692
    i32.add
    call $fn_238
    local.get 0
    i32.load offset=2704
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.set 6
      local.get 0
      i32.load offset=2696
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.const 0
      local.get 3
      i32.sub
      i32.store
      local.get 4
      i32.const 24
      i32.const 8
      local.get 1
      select
      i32.store offset=12
      local.get 0
      i32.const 65
      local.get 4
      i32.const 12
      i32.add
      call $fn_437
      local.get 0
      i32.load offset=2760
      local.tee 2
      i32.const 4
      i32.add
      local.tee 3
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 6
        local.get 3
        call $fn_247
      end
      local.get 0
      local.get 3
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.tee 5
      local.get 2
      i32.add
      local.get 1
      i32.const 0
      i32.ne
      i32.store
      local.get 1
      if  ;; label = @2
        local.get 2
        i32.const 20
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 6
          local.get 2
          call $fn_247
          local.get 0
          i32.load offset=2752
          local.set 5
        end
        local.get 0
        local.get 2
        i32.store offset=2760
        local.get 3
        local.get 5
        i32.add
        local.get 1
        v128.load align=4
        v128.store align=4
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      i32.const 0
      return
    end
    unreachable)
  ;; Function 10780
  ;; Initial table slot: 1286
  (func $fn_10780 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    local.get 0
    i32.load offset=2760
    local.set 3
    local.get 0
    i32.const 2692
    i32.add
    call $fn_238
    local.get 0
    i32.load offset=2704
    local.tee 5
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=2696
    local.get 5
    i32.const 2
    i32.shl
    i32.add
    i32.const 4
    i32.sub
    i32.const 0
    local.get 3
    i32.sub
    i32.store
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 7
    local.get 5
    i32.const 24
    i32.const 8
    local.get 1
    i32.load
    local.tee 3
    select
    local.tee 2
    i32.store offset=60
    local.get 3
    i32.const 0
    i32.ne
    local.set 3
    local.get 1
    i32.load offset=4
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.const 4
      i32.or
      local.tee 2
      i32.store offset=60
      local.get 3
      i32.const 2
      i32.or
      local.set 3
    end
    local.get 1
    i32.load offset=16
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.const 4
      i32.add
      local.tee 2
      i32.store offset=60
      local.get 3
      i32.const 4
      i32.or
      local.set 3
    end
    local.get 1
    i32.load offset=28
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.const 4
      i32.add
      local.tee 2
      i32.store offset=60
      local.get 3
      i32.const 8
      i32.or
      local.set 3
    end
    local.get 1
    f32.load offset=32
    f32.const 0x1p+0 (;=1;)
    f32.ne
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.const 4
      i32.add
      local.tee 2
      i32.store offset=60
      local.get 3
      i32.const 64
      i32.or
      local.set 3
    end
    local.get 7
    if  ;; label = @1
      local.get 5
      local.get 7
      i32.const 2
      i32.shl
      local.get 2
      i32.add
      i32.const 4
      i32.add
      local.tee 2
      i32.store offset=60
      local.get 3
      i32.const 128
      i32.or
      local.set 3
    end
    local.get 1
    i32.load offset=20
    if  ;; label = @1
      local.get 5
      local.get 2
      i32.const 4
      i32.add
      i32.store offset=60
      local.get 3
      i32.const 256
      i32.or
      local.set 3
    end
    local.get 0
    i32.const 52
    local.get 5
    i32.const 60
    i32.add
    call $fn_437
    local.get 0
    i32.load offset=2760
    local.tee 6
    i32.const 4
    i32.add
    local.tee 2
    local.get 0
    i32.load offset=2756
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 2748
      i32.add
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=2760
    local.get 0
    i32.load offset=2752
    local.tee 4
    local.get 6
    i32.add
    local.get 3
    i32.store
    local.get 3
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 8
      local.get 6
      i32.const 20
      i32.add
      local.tee 6
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 6
        call $fn_247
        local.get 0
        i32.load offset=2752
        local.set 4
      end
      local.get 0
      local.get 6
      i32.store offset=2760
      local.get 2
      local.get 4
      i32.add
      local.get 8
      v128.load align=4
      v128.store align=4
    end
    local.get 3
    i32.const 2
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.const 2724
            i32.add
            local.get 2
            call $fn_593
            local.get 0
            i32.load offset=2728
            local.set 6
            local.get 0
            i32.load offset=2760
            local.tee 4
            i32.const 4
            i32.add
            local.tee 2
            local.get 0
            i32.load offset=2756
            i32.gt_u
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          i32.const 0
          local.set 6
          local.get 0
          i32.load offset=2760
          local.tee 4
          i32.const 4
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=2756
          i32.le_u
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 2748
        i32.add
        local.get 2
        call $fn_247
      end
      local.get 0
      local.get 2
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 4
      i32.add
      local.get 6
      i32.store
    end
    local.get 3
    i32.const 4
    i32.and
    if  ;; label = @1
      local.get 5
      i32.const 8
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
      i32.load offset=16
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 5
      local.get 4
      i32.store offset=4
      local.get 2
      local.get 5
      i32.const 4
      i32.add
      call $fn_1029
      block  ;; label = @2
        local.get 5
        i32.load offset=4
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
      local.get 0
      i32.const 2724
      i32.add
      local.get 2
      call $fn_593
      local.get 0
      i32.load offset=2728
      local.set 6
      local.get 0
      i32.load offset=2760
      local.tee 8
      i32.const 4
      i32.add
      local.tee 4
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 4
        call $fn_247
      end
      local.get 0
      local.get 4
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 8
      i32.add
      local.get 6
      i32.store
      local.get 2
      call $fn_249
      drop
    end
    local.get 3
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load offset=28
      local.set 4
      local.get 0
      i32.load offset=2760
      local.tee 6
      i32.const 4
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 2
        call $fn_247
      end
      local.get 0
      local.get 2
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 6
      i32.add
      local.get 4
      i32.store
    end
    local.get 3
    i32.const 64
    i32.and
    if  ;; label = @1
      local.get 1
      f32.load offset=32
      local.set 11
      local.get 0
      i32.load offset=2760
      local.tee 4
      i32.const 4
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=2756
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 2748
        i32.add
        local.get 2
        call $fn_247
      end
      local.get 0
      local.get 2
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 4
      i32.add
      local.get 11
      f32.store
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 128
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=2760
          local.tee 2
          i32.const 4
          i32.add
          local.tee 3
          local.get 0
          i32.load offset=2756
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 2748
            i32.add
            local.get 3
            call $fn_247
          end
          local.get 0
          local.get 3
          i32.store offset=2760
          local.get 0
          i32.load offset=2752
          local.get 2
          i32.add
          local.get 7
          i32.store
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 2748
          i32.add
          local.set 6
          local.get 0
          i32.const 2724
          i32.add
          local.set 8
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            i32.const 8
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
            local.get 3
            local.get 1
            i32.load offset=12
            i32.ge_u
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=8
            local.get 3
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
            local.get 5
            local.get 4
            i32.store
            local.get 2
            local.get 5
            call $fn_1029
            block  ;; label = @5
              local.get 5
              i32.load
              local.tee 4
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
            local.get 8
            local.get 2
            call $fn_593
            local.get 0
            i32.load offset=2728
            local.set 9
            local.get 0
            i32.load offset=2760
            local.tee 10
            i32.const 4
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=2756
            i32.gt_u
            if  ;; label = @5
              local.get 6
              local.get 4
              call $fn_247
            end
            local.get 0
            local.get 4
            i32.store offset=2760
            local.get 0
            i32.load offset=2752
            local.get 10
            i32.add
            local.get 9
            i32.store
            local.get 2
            call $fn_249
            drop
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load offset=20
        local.tee 3
        if  ;; label = @3
          local.get 0
          i32.load offset=2760
          local.tee 2
          i32.const 4
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=2756
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 2748
            i32.add
            local.get 1
            call $fn_247
          end
          local.get 0
          local.get 1
          i32.store offset=2760
          local.get 0
          i32.load offset=2752
          local.get 2
          i32.add
          local.get 3
          i32.store
        end
        local.get 5
        i32.const -64
        i32.sub
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    i32.const 1)
  ;; Function 10781
  ;; Initial table slot: 1285
  (func $fn_10781 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=2760
    local.set 2
    local.get 0
    i32.const 2692
    i32.add
    call $fn_238
    local.get 0
    i32.load offset=2704
    local.tee 3
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=2696
    local.get 3
    i32.const 2
    i32.shl
    i32.add
    i32.const 4
    i32.sub
    i32.const 0
    local.get 2
    i32.sub
    i32.store
    local.get 1
    i32.const 4
    i32.store offset=12
    local.get 0
    i32.const 30
    local.get 1
    i32.const 12
    i32.add
    call $fn_437
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10782
  ;; Public source: SkComposeColorFilter::getTypeName() const | src/effects/colorfilters/SkComposeColorFilter.cpp | match: exact
  ;; Initial table slot: 1262
  (func $fn_10782 (type 1) (param i32) (result i32)
    i32.const 40076)
  ;; Function 10783
  ;; Initial table slot: 1261
  (func $fn_10783 (type 1) (param i32) (result i32)
    i32.const 1258)
  ;; Function 10784
  ;; Initial table slot: 1258
  (func $fn_10784 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 0
    call $fn_459
    local.set 2
    local.get 1
    i32.const 0
    call $fn_459
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 3
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 2
            local.set 1
            br 2 (;@2;)
          end
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            return
          end
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          local.get 3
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
          return
        end
        i32.const 16
        call $allocate_or_abort_207
        local.set 1
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 1
        local.get 3
        i32.store offset=12
        local.get 1
        local.get 2
        i32.store offset=8
        local.get 1
        i32.const 915408
        i32.store
        local.get 1
        i32.const 1
        i32.store offset=4
      end
      local.get 0
      local.get 1
      i32.store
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
    end)
  ;; Function 10785
  ;; Public source: SkComposeColorFilter::appendStages(SkStageRec const&, bool) const | src/effects/colorfilters/SkComposeColorFilter.cpp | match: exact
  ;; Initial table slot: 1265
  (func $fn_10785 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 3
    local.get 3
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    local.set 3
    local.get 0
    i32.load offset=12
    local.tee 4
    local.get 1
    local.get 2
    local.get 4
    i32.load
    i32.load offset=28
    call_indirect (type 5)
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      i32.and
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 5)
    else
      i32.const 0
    end)
  ;; Function 10786
  ;; Public source: SkComposeColorFilter::onIsAlphaUnchanged() const | src/effects/colorfilters/SkComposeColorFilter.cpp | match: exact
  ;; Initial table slot: 1266
  (func $fn_10786 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 1)
    else
      i32.const 0
    end)
  ;; Function 10787
  ;; Initial table slot: 1269
  (func $fn_10787 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 2208
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 88
    i32.add
    local.tee 5
    local.get 4
    i32.const 2192
    i32.add
    local.get 4
    i32.const 144
    i32.add
    i32.const 2048
    i32.const 2048
    call $fn_375
    local.tee 7
    i32.store
    local.get 5
    i64.const 17179869184
    i64.store offset=48 align=4
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 5
    local.get 5
    i32.const 20
    i32.add
    i32.store offset=44
    local.get 5
    local.tee 6
    local.get 7
    local.get 2
    call $fn_1397
    local.get 4
    i32.const 72
    i32.add
    local.tee 8
    i64.const 1056964608
    i64.store offset=8 align=4
    local.get 8
    i64.const 0
    i64.store align=4
    local.get 4
    local.get 3
    i32.store offset=32
    local.get 4
    i32.const 18
    i32.store offset=28
    local.get 4
    local.get 7
    i32.store offset=24
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 2
    f32.load offset=12
    local.tee 10
    f32.const 0x0p+0 (;=0;)
    f32.ne
    if  ;; label = @1
      f32.const 0x1p+0 (;=1;)
      local.get 10
      f32.div
      local.tee 9
      local.get 2
      f32.load offset=8
      f32.mul
      local.set 11
      local.get 9
      local.get 2
      f32.load offset=4
      f32.mul
      local.set 12
      local.get 9
      local.get 2
      f32.load
      f32.mul
      local.set 13
      local.get 10
      local.set 9
    end
    local.get 4
    local.get 8
    i32.store offset=52
    local.get 4
    local.get 9
    f32.store offset=48
    local.get 4
    local.get 11
    f32.store offset=44
    local.get 4
    local.get 12
    f32.store offset=40
    local.get 4
    local.get 13
    f32.store offset=36
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=56 align=4
    block  ;; label = @1
      local.get 1
      local.get 4
      i32.const 20
      i32.add
      local.get 10
      f32.const 0x1p+0 (;=1;)
      f32.eq
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 5)
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.store offset=16
        local.get 4
        local.get 0
        i32.store offset=12
        local.get 6
        i32.const 152
        local.get 4
        i32.const 12
        i32.add
        call $via_image_encode_to_bytes_227
        local.get 6
        i32.const 1
        i32.const 1
        call $via_image_encode_to_bytes_1054
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
    end
    local.get 6
    i32.load8_u offset=52
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 6
      i32.load offset=44
      call $free_if_nonzero_208
    end
    local.get 7
    call $fn_280
    drop
    local.get 4
    i32.const 2208
    i32.add
    global.set 0)
  ;; Function 10788
  ;; Public source: SkBinaryWriteBuffer::writePad32(void const*, unsigned long) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1224
  (func $fn_10788 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=48
    local.tee 4
    local.get 2
    i32.const 3
    i32.add
    local.tee 5
    i32.const -4
    i32.and
    local.tee 6
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=44
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 36
      i32.add
      local.get 3
      call $fn_247
    end
    local.get 0
    local.get 3
    i32.store offset=48
    local.get 0
    i32.load offset=40
    local.get 4
    i32.add
    local.set 0
    local.get 2
    local.get 6
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 5
      i32.const -4
      i32.and
      i32.add
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
    end
    block  ;; label = @1
      local.get 2
      i32.eqz
      local.tee 3
      br_if 0 (;@1;)
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      memory.copy
    end)
  ;; Function 10789
  ;; Public source: SkBinaryWriteBuffer::writeFlattenable(SkFlattenable const*) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1233
  (func $fn_10789 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=28
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          local.get 2
          call $fn_5898
          local.get 0
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          br 1 (;@2;)
        end
        i32.const 1
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 1)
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
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=60
            local.tee 4
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 7
            local.get 4
            i32.const 1
            i32.sub
            i32.and
            local.set 2
            local.get 0
            i32.load offset=64
            local.set 8
            loop  ;; label = @5
              local.get 8
              local.get 2
              i32.const 12
              i32.mul
              i32.add
              local.tee 5
              i32.load
              local.tee 10
              i32.eqz
              br_if 1 (;@4;)
              local.get 7
              local.get 10
              i32.eq
              if  ;; label = @6
                local.get 5
                i32.load offset=4
                local.get 3
                i32.eq
                br_if 3 (;@3;)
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
              local.get 9
              i32.const 1
              i32.add
              local.tee 9
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.const 56
          i32.add
          local.set 8
          local.get 6
          local.get 3
          i32.store offset=8
          local.get 6
          local.get 3
          call $fn_218
          i32.store offset=12
          local.get 0
          i32.load
          i32.load offset=40
          local.set 2
          local.get 6
          local.get 6
          i64.load offset=8 align=4
          i64.store
          local.get 0
          local.get 6
          local.get 2
          call_indirect (type 2)
          local.get 0
          i32.load offset=60
          local.tee 4
          i32.const 3
          i32.mul
          local.get 0
          i32.load offset=56
          local.tee 2
          i32.const 2
          i32.shl
          i32.le_s
          if  ;; label = @4
            local.get 8
            i32.const 4
            local.get 4
            i32.const 1
            i32.shl
            local.get 4
            i32.const 0
            i32.le_s
            select
            call $fn_1387
            local.get 0
            i32.load offset=60
            local.set 4
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          i32.const 1
          i32.add
          local.set 10
          local.get 4
          i32.const 1
          i32.sub
          local.get 7
          i32.and
          local.set 2
          local.get 0
          i32.load offset=64
          local.set 11
          i32.const 0
          local.set 9
          loop  ;; label = @4
            local.get 11
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 5
            i32.load
            local.tee 12
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 10
              i32.store offset=8
              local.get 5
              local.get 3
              i32.store offset=4
              local.get 5
              local.get 7
              i32.store
              local.get 8
              local.get 8
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 3 (;@2;)
            end
            block  ;; label = @5
              local.get 7
              local.get 12
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=4
              local.get 3
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              local.get 10
              i32.store offset=8
              local.get 5
              local.get 3
              i32.store offset=4
              local.get 5
              local.get 7
              i32.store
              br 3 (;@2;)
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
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        i32.load offset=8
        i32.const 8
        i32.shl
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 2)
      end
      local.get 0
      i32.load offset=48
      local.tee 3
      i32.const 4
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=44
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        local.get 2
        call $fn_247
      end
      local.get 0
      local.get 2
      i32.store offset=48
      local.get 1
      local.get 0
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 2)
      local.get 0
      i32.load offset=40
      local.get 3
      i32.add
      local.get 0
      i32.load offset=48
      local.get 2
      i32.sub
      i32.store
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10790
  ;; Initial table slot: 1251
  (func $fn_10790 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        v128.load align=4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i32x4.ne
        v128.any_true
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 3
          if  ;; label = @4
            local.get 2
            local.get 3
            local.get 3
            i32.load
            i32.load offset=28
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 2
          i32.const 1
          i32.store8 offset=4
          local.get 2
          i32.const 3
          i32.store
        end
        local.get 2
        i32.load8_u offset=4
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 4
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 33554432
    end
    local.set 5
    local.get 0
    local.get 1
    f32.load offset=40
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 0
    local.get 1
    f32.load offset=44
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 2
    local.get 1
    v128.load offset=24 align=4
    v128.store align=8
    local.get 0
    local.get 2
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 2)
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      local.tee 3
      if  ;; label = @2
        local.get 2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.store8 offset=4
      local.get 2
      i32.const 3
      i32.store
    end
    local.get 0
    local.get 1
    i32.load offset=48
    local.tee 3
    i32.const 3
    i32.and
    local.get 2
    i32.load
    i32.const 8
    i32.shl
    i32.const 65280
    local.get 2
    i32.load8_u offset=4
    select
    local.get 5
    i32.or
    i32.or
    local.get 3
    i32.const 14
    i32.shl
    i32.const 4128768
    i32.and
    i32.or
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 4
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 0
      local.get 1
      i32.load offset=4
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 0
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 0
      local.get 1
      i32.load offset=12
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 0
      local.get 1
      i32.load offset=16
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 0
      local.get 1
      i32.load offset=20
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10791
  ;; Public source: SkBinaryWriteBuffer::writeTypeface(SkTypeface*) | src/core/SkWriteBuffer.cpp | match: likely
  ;; Initial table slot: 1250
  (func $fn_10791 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=48
          local.tee 3
          i32.const 4
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=44
          i32.gt_u
          if  ;; label = @4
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
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 12
        i32.add
        local.get 1
        local.get 0
        i32.load offset=24
        local.get 2
        call_indirect (type 4)
        local.get 4
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.get 2
        i32.load offset=16
        local.tee 1
        i32.const 0
        local.get 1
        i32.const 0
        i32.gt_s
        select
        local.tee 5
        i32.sub
        local.set 6
        local.get 0
        i32.load offset=48
        local.tee 7
        i32.const 4
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=44
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 36
          i32.add
          local.get 3
          call $fn_247
          local.get 4
          i32.load offset=12
          local.set 2
        end
        local.get 0
        local.get 3
        i32.store offset=48
        local.get 0
        i32.load offset=40
        local.get 7
        i32.add
        local.get 6
        i32.store
        local.get 1
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.load offset=12
          local.get 5
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 4)
          local.get 4
          i32.load offset=12
          local.set 2
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=4
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=8
          local.get 0
          call_indirect (type 2)
        end
        local.get 2
        call $free
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 2
        local.get 1
        call $fn_5898
      else
        i32.const 0
      end
      local.set 2
      local.get 0
      i32.load offset=48
      local.tee 3
      i32.const 4
      i32.add
      local.tee 1
      local.get 0
      i32.load offset=44
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        call $fn_247
      end
      local.get 0
      local.get 1
      i32.store offset=48
      local.get 0
      i32.load offset=40
      local.get 3
      i32.add
      local.get 2
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10792
  ;; Public source: SkBinaryWriteBuffer::writeImage(SkImage const*) | src/core/SkWriteBuffer.cpp | match: likely
  ;; Initial table slot: 1249
  (func $fn_10792 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 512
    i32.const 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=64
    call_indirect (type 1)
    local.tee 4
    select
    local.tee 3
    i32.const 1024
    i32.or
    local.get 3
    local.get 1
    i32.load offset=16
    i32.const 3
    i32.eq
    select
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 2
          i32.const 56
          i32.add
          local.get 1
          local.get 0
          i32.load offset=16
          local.get 3
          call_indirect (type 4)
          local.get 2
          i32.load offset=56
          local.tee 3
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 56
        i32.add
        local.get 1
        local.get 1
        i32.load
        i32.load offset=96
        call_indirect (type 2)
        local.get 2
        i32.load offset=56
        local.tee 3
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        local.get 0
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        i32.const 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.load offset=12
      local.get 3
      i32.load offset=16
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      i32.const 0
    end
    local.set 12
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.set 11
      local.get 0
      i32.load offset=12
      local.set 8
      local.get 4
      i32.load offset=48
      local.set 5
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=76 align=4
      local.get 2
      i32.const 92
      i32.add
      local.tee 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=108 align=4
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=60 align=4
      local.get 2
      i32.const 915120
      i32.store offset=56
      local.get 9
      i32.const 4
      call $fn_247
      local.get 2
      i32.const 4
      i32.store offset=104
      local.get 2
      i32.load offset=96
      local.get 5
      i32.store
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.const 24
            i32.add
            local.set 6
            loop  ;; label = @5
              local.get 2
              i64.const 0
              i64.store offset=16
              local.get 6
              i64.const 0
              i64.store offset=4 align=4
              local.get 6
              i32.const 0
              i32.store
              local.get 6
              i64.const 0
              i64.store offset=12 align=4
              local.get 4
              local.get 10
              local.get 2
              i32.const 16
              i32.add
              local.tee 1
              call $fn_1201
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i32.const 12
              i32.add
              local.get 1
              i32.const 0
              call $fn_3580
              local.get 2
              i32.load offset=12
              local.set 7
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  if  ;; label = @8
                    local.get 2
                    i32.const 124
                    i32.add
                    local.get 7
                    local.get 11
                    local.get 8
                    call_indirect (type 4)
                    local.get 2
                    i32.load offset=124
                    local.tee 1
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  i32.const 124
                  i32.add
                  local.get 7
                  local.get 7
                  i32.load
                  i32.load offset=96
                  call_indirect (type 2)
                  local.get 2
                  i32.load offset=124
                  local.tee 1
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 56
                  i32.add
                  i32.const 0
                  local.get 2
                  i32.load offset=56
                  i32.load offset=28
                  call_indirect (type 2)
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 56
                i32.add
                local.get 1
                i32.load offset=12
                local.get 1
                i32.load offset=16
                local.get 2
                i32.load offset=56
                i32.load offset=12
                call_indirect (type 4)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=4
                local.tee 7
                if  ;; label = @7
                  local.get 1
                  i32.load offset=12
                  local.get 1
                  i32.load offset=8
                  local.get 7
                  call_indirect (type 2)
                end
                local.get 1
                call $free
              end
              block  ;; label = @6
                local.get 2
                i32.load offset=12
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
              local.get 6
              call $fn_211
              drop
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 124
          i32.add
          local.get 9
          call $via_picture_serialize_2656
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store offset=124
        local.get 6
        call $fn_211
        drop
      end
      local.get 2
      i32.load offset=120
      local.set 6
      local.get 2
      i32.const 0
      i32.store offset=120
      local.get 2
      i32.const 915120
      i32.store offset=56
      local.get 6
      if  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.const 4
          i32.sub
          local.tee 8
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 1
          i32.const 12
          i32.mul
          local.tee 4
          i32.add
          local.set 1
          local.get 4
          i32.const 12
          i32.sub
          local.tee 4
          i32.const 12
          i32.div_u
          local.set 5
          local.get 4
          i32.const 36
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 48
            i32.sub
            local.set 9
            local.get 1
            i32.const 36
            i32.sub
            local.set 10
            local.get 1
            i32.const 24
            i32.sub
            local.set 11
            local.get 1
            i32.const 12
            i32.sub
            local.set 13
            local.get 1
            local.get 5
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
            local.set 4
            loop  ;; label = @5
              local.get 9
              local.get 4
              i32.const -12
              i32.mul
              local.tee 5
              i32.add
              local.tee 15
              local.get 5
              local.get 10
              i32.add
              local.tee 16
              local.get 5
              local.get 11
              i32.add
              local.tee 17
              local.get 5
              local.get 13
              i32.add
              local.tee 5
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
                local.get 5
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 17
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 16
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 15
                i32.const 0
                i32.store
              end
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 7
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
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        call $free
      end
      local.get 2
      i32.load offset=92
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=92
      local.get 1
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=88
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
        local.get 2
        i32.load offset=84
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
        local.get 2
        i32.load offset=124
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 0
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=16
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 4)
      end
      local.get 2
      i32.load offset=124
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
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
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
    block  ;; label = @1
      local.get 12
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
    local.get 2
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 10793
  ;; Public source: SkBinaryWriteBuffer::writeStream(SkStream*, unsigned long) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1248
  (func $fn_10793 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.set 7
    local.get 0
    i32.load offset=48
    local.tee 4
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=44
    local.tee 5
    i32.gt_u
    if  ;; label = @1
      local.get 7
      local.get 3
      call $fn_247
      local.get 0
      i32.load offset=44
      local.set 5
    end
    local.get 0
    local.get 3
    i32.store offset=48
    local.get 4
    local.get 0
    i32.load offset=40
    local.tee 4
    i32.add
    local.get 2
    i32.store
    local.get 5
    local.get 3
    local.get 2
    i32.const 3
    i32.add
    local.tee 8
    i32.const -4
    i32.and
    local.tee 9
    i32.add
    local.tee 6
    i32.lt_u
    if  ;; label = @1
      local.get 7
      local.get 6
      call $fn_247
      local.get 0
      i32.load offset=40
      local.set 4
    end
    local.get 0
    local.get 6
    i32.store offset=48
    local.get 3
    local.get 4
    i32.add
    local.set 3
    local.get 2
    local.get 9
    i32.ne
    if  ;; label = @1
      local.get 3
      local.get 8
      i32.const -4
      i32.and
      i32.add
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
    end
    block  ;; label = @1
      local.get 2
      local.get 1
      local.get 3
      local.get 2
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      local.tee 1
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.tee 3
      local.get 2
      local.get 1
      i32.sub
      local.tee 5
      i32.const 3
      i32.add
      local.tee 4
      i32.const -4
      i32.and
      local.tee 6
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=44
      i32.gt_u
      if  ;; label = @2
        local.get 7
        local.get 2
        call $fn_247
      end
      local.get 0
      local.get 2
      i32.store offset=48
      local.get 5
      local.get 6
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.get 3
      i32.add
      local.get 4
      i32.const -4
      i32.and
      i32.add
      i32.const 4
      i32.sub
      i32.const 0
      i32.store
    end
    local.get 1)
  ;; Function 10794
  ;; Public source: SkBinaryWriteBuffer::writePath(SkPath const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1247
  (func $fn_10794 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 0
    call $via_path_write_to_memory_2500
    local.get 0
    i32.load offset=48
    local.tee 3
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
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 3
    i32.add
    call $via_path_write_to_memory_2500
    drop)
  ;; Function 10795
  ;; Public source: SkBinaryWriteBuffer::writeSampling(SkSamplingOptions const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1246
  (func $fn_10795 (type 2) (param i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    call $fn_2119)
  ;; Function 10796
  ;; Public source: SkBinaryWriteBuffer::writeRegion(SkRegion const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1245
  (func $fn_10796 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 0
    call $fn_1367
    local.get 0
    i32.load offset=48
    local.tee 3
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
    local.get 1
    local.get 0
    i32.load offset=40
    local.get 3
    i32.add
    call $fn_1367
    drop)
  ;; Function 10797
  ;; Public source: SkBinaryWriteBuffer::writeRect(SkRect const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1244
  (func $fn_10797 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=48
    local.tee 3
    i32.const 16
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
    v128.load align=4
    v128.store align=4)
  ;; Function 10798
  ;; Public source: SkBinaryWriteBuffer::writeMatrix(SkMatrix const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1242
  (func $fn_10798 (type 2) (param i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    call $fn_2657)
  ;; Function 10799
  ;; Public source: SkBinaryWriteBuffer::write(SkM44 const&) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1241
  (func $fn_10799 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=48
    local.tee 3
    i32.const -64
    i32.sub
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
    local.tee 0
    local.get 1
    v128.load align=1
    v128.store align=1
    local.get 0
    local.get 1
    v128.load offset=48 align=1
    v128.store offset=48 align=1
    local.get 0
    local.get 1
    v128.load offset=32 align=1
    v128.store offset=32 align=1
    local.get 0
    local.get 1
    v128.load offset=16 align=1
    v128.store offset=16 align=1)
