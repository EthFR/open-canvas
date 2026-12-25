  ;; Function 9680
  ;; Public source: SkBlockMemoryStream::~SkBlockMemoryStream() | src/core/SkStream.cpp | match: likely
  ;; Initial table slot: 59
  (func $fn_9680 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 908948
    i32.store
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
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 9681
  ;; Initial table slot: 2852
  (func $fn_9681 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    v128.load offset=24 align=4
    v128.store align=4)
  ;; Function 9682
  ;; Public source: SkRecordedDrawable::getTypeName() const | src/core/SkRecordedDrawable.cpp | match: exact
  ;; Initial table slot: 2849
  (func $fn_9682 (type 1) (param i32) (result i32)
    i32.const 61302)
  ;; Function 9683
  ;; Initial table slot: 2848
  (func $fn_9683 (type 1) (param i32) (result i32)
    i32.const 2845)
  ;; Function 9684
  ;; Initial table slot: 2847
  (func $fn_9684 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.const 937216
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_2523
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    local.get 0
    call $free)
  ;; Function 9685
  ;; Initial table slot: 2846
  (func $fn_9685 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.const 937216
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_2523
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    local.get 0)
  ;; Function 9686
  ;; Initial table slot: 2845
  (func $fn_9686 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 96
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
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=80 align=8
      local.get 1
      local.get 2
      i32.const 80
      i32.add
      call $fn_518
      local.get 2
      local.get 1
      i32.load offset=24
      i32.store offset=60
      local.get 2
      local.get 2
      v128.load offset=80 align=8
      v128.store offset=64 align=4
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.const 52
        i32.add
        call $fn_5809
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        local.get 3
        i32.store offset=44
        local.get 2
        i32.const 44
        i32.add
        local.get 2
        i32.const 12
        i32.add
        call $via_picture_recorder_make_1746
        local.tee 4
        local.get 2
        i32.const 80
        i32.add
        call $via_picture_recorder_begin_recording_2043
        local.get 1
        call $fn_5798
        local.get 2
        i32.const 8
        i32.add
        local.get 4
        call $fn_5278
        local.get 2
        i32.load offset=8
        local.set 1
        local.get 4
        call $via_picture_recorder_dispose_1117
        drop
        local.get 3
        call $via_picture_serialize_1804
        call $free
      end
      local.get 0
      local.get 1
      i32.store
    end
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9687
  ;; Initial table slot: 2850
  (func $fn_9687 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 3056
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    local.get 0
    i32.const 24
    i32.add
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    local.get 3
    i32.const -1
    i32.store offset=3036
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=3040 align=4
    local.get 0
    f32.load offset=24
    local.set 10
    local.get 0
    f32.load offset=32
    local.set 9
    local.get 3
    local.get 0
    f32.load offset=36
    local.get 0
    f32.load offset=28
    f32.sub
    i32.trunc_sat_f32_s
    i32.store offset=4
    local.get 3
    local.get 9
    local.get 10
    f32.sub
    i32.trunc_sat_f32_s
    i32.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 0
    i64.store align=4
    local.get 4
    local.get 3
    i32.load
    i32.store offset=8
    local.get 4
    local.get 3
    i32.load offset=4
    i32.store offset=12
    local.get 3
    i32.const 180
    i32.add
    local.get 4
    call $fn_3310
    local.tee 2
    i32.const 915472
    i32.store
    local.get 2
    i32.const 2692
    i32.add
    local.tee 5
    i32.const 0
    i32.store offset=12
    local.get 5
    i64.const 0
    i64.store offset=4 align=4
    local.get 5
    i32.const 4
    i32.store
    local.get 2
    i32.const 2708
    i32.add
    local.tee 5
    i32.const 0
    i32.store offset=12
    local.get 5
    i64.const 0
    i64.store offset=4 align=4
    local.get 5
    i32.const 4
    i32.store
    local.get 2
    i64.const 0
    i64.store offset=2736 align=4
    local.get 2
    i32.const 1
    i32.store offset=2732
    local.get 2
    i64.const 0
    i64.store offset=2724 align=4
    local.get 2
    i32.const 2744
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 2
    i32.const 2760
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 2
    i32.const -1
    i32.store offset=2844
    local.get 2
    i32.const 0
    i32.store offset=2840
    local.get 2
    i64.const 4294967296
    i64.store offset=2832 align=4
    local.get 2
    i64.const 1
    i64.store offset=2824 align=4
    local.get 2
    i64.const 0
    i64.store offset=2816 align=4
    local.get 2
    i64.const 4294967296
    i64.store offset=2808 align=4
    local.get 2
    i64.const 1
    i64.store offset=2800 align=4
    local.get 2
    i64.const 0
    i64.store offset=2792 align=4
    local.get 2
    i64.const 4294967296
    i64.store offset=2784 align=4
    local.get 2
    i64.const 1
    i64.store offset=2776 align=4
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    local.get 2
    call $fn_2021
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        f32.load offset=24
        local.tee 10
        local.get 0
        f32.load offset=32
        local.tee 9
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=28
        local.tee 11
        local.get 0
        f32.load offset=36
        local.tee 12
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 3
        f32.load offset=8
        local.tee 13
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 3
        f32.load
        local.tee 9
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 13
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=4
        local.tee 10
        local.get 3
        f32.load offset=12
        local.tee 9
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 11
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.get 9
        local.get 12
        f32.ge
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      i32.load offset=16
    end
    local.set 5
    local.get 0
    i32.load offset=20
    local.tee 4
    if (result i32)  ;; label = @1
      local.get 4
      i32.load offset=12
      local.set 6
      local.get 4
      i32.load offset=4
    else
      i32.const 0
    end
    local.set 4
    local.get 2
    local.get 2
    i32.load offset=2620
    local.tee 7
    i32.const 1
    i32.add
    i32.store offset=2620
    local.get 2
    i32.load offset=2596
    local.tee 8
    local.get 8
    i32.load offset=76
    i32.const 1
    i32.add
    i32.store offset=76
    local.get 2
    local.get 7
    i32.store offset=2844
    local.get 0
    i32.load offset=12
    local.get 2
    i32.const 0
    local.get 4
    local.get 6
    local.get 5
    call $fn_2651
    local.get 2
    call $via_picture_serialize_5791
    local.get 3
    local.get 2
    local.get 3
    i32.const 3028
    i32.add
    call $via_picture_serialize_5813
    local.tee 0
    local.get 1
    call $fn_5810
    local.get 0
    call $via_picture_serialize_1804
    drop
    local.get 2
    call $via_picture_serialize_2650
    drop
    local.get 3
    i32.const 3056
    i32.add
    global.set 0)
  ;; Function 9688
  ;; Initial table slot: 2857
  (func $fn_9688 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        call $via_picture_recorder_finish_5282
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 4
          i32.load
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          call $via_picture_recorder_finish_3566
          local.get 5
          i32.add
          local.set 5
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 4
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
    end
    local.get 1
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 1
    i32.load offset=16
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i32.const 24
    i32.add
    local.get 3
    i32.const 12
    i32.add
    local.get 4
    local.get 3
    i32.const 8
    i32.add
    local.get 5
    call $via_picture_recorder_finish_5782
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
  ;; Function 9689
  ;; Initial table slot: 2854
  (func $fn_9689 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.get 1
    i32.const 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=12
      local.set 2
      local.get 1
      i32.load offset=4
    end
    local.get 2
    local.get 0
    i32.load offset=16
    call $fn_2651)
  ;; Function 9690
  ;; Public source: SkRecordedDrawable::onApproximateBytesUsed() | src/core/SkRecordedDrawable.cpp | match: exact
  ;; Initial table slot: 2853
  (func $fn_9690 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.load
        local.tee 4
        local.get 4
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        local.get 3
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=12
    local.tee 1
    if (result i32)  ;; label = @1
      local.get 1
      i32.load offset=36
      i32.const 80
      i32.add
    else
      i32.const 40
    end
    local.set 1
    local.get 0
    i32.load offset=16
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.get 1
    local.get 3
    i32.add
    i32.add)
  ;; Function 9691
  ;; Public source: SkBlockMemoryRefCnt::~SkBlockMemoryRefCnt() | match: likely
  ;; Initial table slot: 58
  (func $fn_9691 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 908928
    i32.store
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        call $free_if_nonzero_208
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    call $free)
  ;; Function 9692
  ;; Initial table slot: 2800
  (func $fn_9692 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2700
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=2700
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=4
        local.tee 4
        local.set 2
        local.get 1
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          i32.load
          local.tee 2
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
          local.get 4
          i32.const 4
          i32.add
          local.set 2
        end
        local.get 1
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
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
          i32.load offset=4
          local.tee 1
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
          i32.const 8
          i32.add
          local.tee 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      call $fn_838
      local.get 3
      call $fn_264
      call $free
    end
    local.get 0
    call $fn_542
    call $free)
  ;; Function 9693
  ;; Initial table slot: 2799
  (func $fn_9693 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=2700
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=2700
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=4
        local.tee 4
        local.set 2
        local.get 1
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          i32.load
          local.tee 2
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
          local.get 4
          i32.const 4
          i32.add
          local.set 2
        end
        local.get 1
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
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
          i32.load offset=4
          local.tee 1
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
          i32.const 8
          i32.add
          local.tee 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      call $fn_838
      local.get 3
      call $fn_264
      call $free
    end
    local.get 0
    call $fn_542)
  ;; Function 9694
  ;; Public source: SkRecordCanvas::onResetClip() | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2843
  (func $fn_9694 (type 0) (param i32)
    (local i32)
    local.get 0
    call $fn_3303
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 1
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    i32.load offset=16
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
    i32.const 1854473
    i32.store offset=4
    local.get 0
    i32.const 16
    i32.store)
  ;; Function 9695
  ;; Public source: SkRecordCanvas::onClipRegion(SkRegion const&, SkClipOp) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2842
  (func $fn_9695 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_3298
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 28
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 5
    i32.const 24
    i32.or
    local.get 0
    i32.load offset=28
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 24
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 5
    end
    local.get 0
    local.get 4
    local.get 5
    i32.add
    local.tee 0
    i32.const 24
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 14
    i32.store
    local.get 0
    local.get 1
    call $fn_2561
    local.get 2
    i32.store offset=20)
  ;; Function 9696
  ;; Initial table slot: 2841
  (func $fn_9696 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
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
    i32.store offset=12
    local.get 0
    local.get 4
    i32.const 12
    i32.add
    local.get 2
    call $fn_3299
    block  ;; label = @1
      local.get 4
      i32.load offset=12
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
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 3
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 3
    end
    local.get 0
    local.get 3
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 12
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 8
    i32.or
    local.get 0
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 8
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 0
    local.get 5
    local.get 6
    i32.add
    local.tee 0
    i32.const 8
    i32.add
    i32.store offset=24
    local.get 3
    i32.const 3
    i32.shl
    i32.add
    local.tee 3
    local.get 0
    i32.store offset=4
    local.get 3
    i32.const 15
    i32.store
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9697
  ;; Initial table slot: 2840
  (func $fn_9697 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_3300
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 4
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 16
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 12
    i32.or
    local.get 0
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 0
    local.get 5
    local.get 6
    i32.add
    local.tee 0
    i32.const 12
    i32.add
    i32.store offset=24
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    local.tee 4
    local.get 0
    i32.store offset=4
    local.get 4
    i32.const 11
    i32.store
    local.get 1
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 4
    i32.store
    local.get 0
    local.get 1
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 0
    local.get 2
    i32.const 2147483647
    i32.and
    i32.const -2147483648
    i32.const 0
    local.get 3
    i32.const 1
    i32.eq
    select
    i32.or
    i32.store offset=8)
  ;; Function 9698
  ;; Public source: SkRecordCanvas::onClipRRect(SkRRect const&, SkClipOp, SkCanvas::ClipEdgeStyle) | src/core/SkRecordCanvas.cpp | match: exact
  ;; Initial table slot: 2839
  (func $fn_9698 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_3301
    local.get 0
    i32.load offset=2696
    local.tee 0
    i32.load offset=8
    local.tee 4
    local.get 0
    i32.load offset=12
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_419
      local.get 0
      i32.load offset=8
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=36
    i32.const 60
    i32.add
    i32.store offset=36
    local.get 0
    i32.load offset=16
    i32.const 0
    local.get 0
    i32.load offset=24
    local.tee 5
    i32.sub
    i32.const 3
    i32.and
    local.tee 6
    i32.const 56
    i32.or
    local.get 0
    i32.load offset=28
    local.get 5
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      i32.const 56
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 0
      i32.load offset=24
      local.tee 5
      i32.sub
      i32.const 3
      i32.and
      local.set 6
    end
    local.get 0
    local.get 5
    local.get 6
    i32.add
    local.tee 0
    i32.const 56
    i32.add
    i32.store offset=24
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    local.tee 4
    local.get 0
    i32.store offset=4
    local.get 4
    i32.const 12
    i32.store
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
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 0
    local.get 2
    i32.const 2147483647
    i32.and
    i32.const -2147483648
    i32.const 0
    local.get 3
    i32.const 1
    i32.eq
    select
    i32.or
    i32.store offset=52)
  ;; Function 9699
  ;; Public source: SkBlockMemoryRefCnt::~SkBlockMemoryRefCnt() | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 57
  (func $fn_9699 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 908928
    i32.store
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 1
        call $free_if_nonzero_208
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0)
