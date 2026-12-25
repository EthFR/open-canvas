  ;; Function 8100
  ;; Initial table slot: 4894
  (func $fn_8100 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=24
    local.get 1
    i64.const 0
    i64.store offset=16 align=4
    local.get 1
    i32.const 908872
    i32.store offset=12
    local.get 1
    i32.const 0
    i32.store16 offset=30
    local.get 1
    i32.const 12
    i32.add
    local.tee 2
    local.get 1
    i32.const 30
    i32.add
    local.tee 3
    i32.const 2
    i32.const 908880
    i32.load
    call_indirect (type 5)
    drop
    local.get 1
    i32.const 0
    i32.store16 offset=30
    local.get 2
    local.get 3
    i32.const 2
    local.get 1
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 0
    local.get 2
    call $fn_492
    local.get 2
    call $fn_341
    drop
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8101
  ;; Public source: portable::screen(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 273
  (func $fn_8101 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 8
    f32x4.add
    local.get 4
    local.get 8
    f32x4.mul
    f32x4.sub
    local.get 5
    local.get 9
    f32x4.add
    local.get 5
    local.get 9
    f32x4.mul
    f32x4.sub
    local.get 6
    local.get 10
    f32x4.add
    local.get 6
    local.get 10
    f32x4.mul
    f32x4.sub
    local.get 7
    local.get 11
    f32x4.add
    local.get 7
    local.get 11
    f32x4.mul
    f32x4.sub
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8102
  ;; Public source: skhdr::Metadata::getMasteringDisplayColorVolume(skhdr::MasteringDisplayColorVolume*) const | src/codec/SkHdrMetadata.cpp | match: exact
  ;; Initial table slot: 4892
  (func $fn_8102 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=52
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      v128.load offset=12 align=4
      v128.store align=4
      local.get 1
      local.get 0
      i64.load offset=44 align=4
      i64.store offset=32 align=4
      local.get 1
      local.get 0
      v128.load offset=28 align=4
      v128.store offset=16 align=4
    end
    local.get 2
    i32.const 1
    i32.and)
  ;; Function 8103
  ;; Public source: skhdr::Metadata::getContentLightLevelInformation(skhdr::ContentLightLevelInformation*) const | src/codec/SkHdrMetadata.cpp | match: exact
  ;; Initial table slot: 4889
  (func $fn_8103 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=8
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i64.load align=4
      i64.store align=4
    end
    local.get 2
    i32.const 1
    i32.and)
  ;; Function 8104
  ;; Initial table slot: 4893
  (func $fn_8104 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    i64.const 0
    i64.store offset=16 align=4
    local.get 2
    i32.const 908872
    i32.store offset=12
    local.get 2
    local.get 1
    f32.load
    f32.const 0x1.86ap+15 (;=50000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 8
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.or
    i32.store16 offset=28
    local.get 2
    i32.const 12
    i32.add
    local.tee 4
    local.get 2
    i32.const 28
    i32.add
    local.tee 5
    i32.const 2
    i32.const 908880
    i32.load
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=4
    f32.const 0x1.86ap+15 (;=50000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 8
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.or
    i32.store16 offset=28
    local.get 4
    local.get 5
    i32.const 2
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=8
    f32.const 0x1.86ap+15 (;=50000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 8
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.or
    i32.store16 offset=28
    local.get 4
    local.get 5
    i32.const 2
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=12
    f32.const 0x1.86ap+15 (;=50000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 8
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.or
    i32.store16 offset=28
    local.get 4
    local.get 5
    i32.const 2
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=16
    f32.const 0x1.86ap+15 (;=50000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 8
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.or
    i32.store16 offset=28
    local.get 4
    local.get 5
    i32.const 2
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=20
    f32.const 0x1.86ap+15 (;=50000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 8
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.or
    i32.store16 offset=28
    local.get 4
    local.get 5
    i32.const 2
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=24
    f32.const 0x1.86ap+15 (;=50000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 8
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.or
    i32.store16 offset=28
    local.get 4
    local.get 5
    i32.const 2
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=28
    f32.const 0x1.86ap+15 (;=50000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 8
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shr_u
    i32.or
    i32.store16 offset=28
    local.get 4
    local.get 5
    i32.const 2
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=32
    f32.const 0x1.388p+13 (;=10000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 24
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 3
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 3
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    i32.store offset=28
    local.get 4
    local.get 5
    i32.const 4
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=36
    f32.const 0x1.388p+13 (;=10000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 1
    i32.const 24
    i32.shl
    local.get 1
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 1
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    i32.store offset=28
    local.get 4
    local.get 5
    i32.const 4
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 0
    local.get 4
    call $fn_492
    local.get 4
    call $fn_341
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8105
  ;; Initial table slot: 4890
  (func $fn_8105 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    i64.const 0
    i64.store offset=16 align=4
    local.get 2
    i32.const 908872
    i32.store offset=12
    local.get 2
    local.get 1
    f32.load
    f32.const 0x1.388p+13 (;=10000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 3
    i32.const 24
    i32.shl
    local.get 3
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 3
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 3
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    i32.store offset=28
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    local.get 2
    i32.const 28
    i32.add
    local.tee 4
    i32.const 4
    i32.const 908880
    i32.load
    call_indirect (type 5)
    drop
    local.get 2
    local.get 1
    f32.load offset=4
    f32.const 0x1.388p+13 (;=10000;)
    f32.mul
    call $fn_987
    i32.wrap_i64
    local.tee 1
    i32.const 24
    i32.shl
    local.get 1
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 1
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    i32.store offset=28
    local.get 3
    local.get 4
    i32.const 4
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 0
    local.get 3
    call $fn_492
    local.get 3
    call $fn_341
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8106
  ;; Public source: portable::plus_(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 272
  (func $fn_8106 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 4
    local.get 8
    f32x4.add
    f32x4.pmin
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 5
    local.get 9
    f32x4.add
    f32x4.pmin
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 6
    local.get 10
    f32x4.add
    f32x4.pmin
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    local.get 11
    f32x4.add
    f32x4.pmin
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8107
  ;; Public source: SkDataTable::at(int, unsigned long*) const | src/core/SkDataTable.cpp | match: exact
  ;; Initial table slot: 4874
  (func $fn_8107 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 3
    if  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.store
        local.get 0
        i32.load offset=12
        local.set 3
      end
      local.get 0
      i32.load offset=16
      local.get 1
      local.get 3
      i32.mul
      i32.add
      return
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=16
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      i32.load offset=4
      i32.store
    end
    local.get 0
    i32.load offset=16
    local.get 1
    i32.const 3
    i32.shl
    i32.add
    i32.load)
  ;; Function 8108
  ;; Initial table slot: 4860
  (func $fn_8108 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i32.const 24
    call $allocate_or_abort_207
    local.get 0
    i32.const 12
    i32.add
    local.tee 1
    i32.const 1853300
    i32.store
    local.get 1
    call $fn_3087
    local.set 3
    local.get 1
    call $fn_209
    drop
    local.get 2
    i32.const 1
    call $fn_408
    local.get 3
    i32.store
    local.get 0
    i32.const 128
    call $allocate_or_abort_207
    call $fn_4573
    i32.store offset=8
    local.get 3
    local.get 0
    i32.const 8
    i32.add
    call $fn_3086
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
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8109
  ;; Initial table slot: 4846
  (func $fn_8109 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 1827060
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=20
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
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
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
  ;; Function 8110
  ;; Initial table slot: 4845
  (func $fn_8110 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 1827060
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=20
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
    i32.load offset=12
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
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
    i32.load8_u offset=16
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 8111
  ;; Public source: SkFontStyleSet_Custom::~SkFontStyleSet_Custom() | match: close
  ;; Initial table slot: 4840
  (func $fn_8111 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1827024
    i32.store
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
  ;; Function 8112
  ;; Public source: portable::multiply(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 271
  (func $fn_8112 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 8
    f32x4.mul
    local.get 8
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.tee 12
    f32x4.mul
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 11
    f32x4.sub
    local.tee 4
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 5
    local.get 9
    f32x4.mul
    local.get 12
    local.get 9
    f32x4.mul
    local.get 5
    local.get 4
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 6
    local.get 10
    f32x4.mul
    local.get 12
    local.get 10
    f32x4.mul
    local.get 6
    local.get 4
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 7
    local.get 11
    f32x4.mul
    local.get 12
    local.get 11
    f32x4.mul
    local.get 7
    local.get 4
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8113
  ;; Public source: SkFontStyleSet_Custom::~SkFontStyleSet_Custom() | src/ports/SkFontMgr_custom.cpp | match: close
  ;; Initial table slot: 4839
  (func $fn_8113 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1827024
    i32.store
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
  ;; Function 8114
  ;; Public source: SkTypeface_Empty::~SkTypeface_Empty() | src/ports/SkFontMgr_custom.cpp | match: exact
  ;; Initial table slot: 4835
  (func $fn_8114 (type 0) (param i32)
    local.get 0
    i32.const 1826728
    i32.store
    local.get 0
    i32.const 116
    i32.add
    call $fn_209
    drop
    local.get 0
    call $fn_2065
    call $free)
  ;; Function 8115
  ;; Public source: SkTypeface_Custom::~SkTypeface_Custom() | match: exact
  ;; Initial table slot: 4831
  (func $fn_8115 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1826728
    i32.store
    local.get 0
    i32.const 116
    i32.add
    call $fn_209
    drop
    local.get 0
    call $fn_2065)
  ;; Function 8116
  ;; Initial table slot: 4857
  (func $fn_8116 (type 6) (param i32 i32 i32 i32)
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
        local.get 4
        i32.const 8
        i32.add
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
        local.get 4
        i32.load offset=8
        local.tee 2
        i32.store
        local.get 2
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.add
      local.get 1
      i32.load offset=20
      local.tee 1
      local.get 4
      i32.const 12
      i32.add
      local.get 1
      i32.load
      i32.load offset=24
      call_indirect (type 4)
      local.get 0
      local.get 4
      i32.load offset=4
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8117
  ;; Initial table slot: 4856
  (func $fn_8117 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.tee 6
        call $fn_5436
        local.tee 13
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.const 0
          i32.store offset=12
          br 1 (;@2;)
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 11
        global.set 0
        global.get 0
        i32.const 96
        i32.sub
        local.tee 9
        global.set 0
        local.get 13
        i32.load offset=60
        local.tee 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i32.const 1870720
          i32.const 8
          i32.store
          i32.const -1
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.lt_s
          local.tee 12
          br_if 0 (;@3;)
          local.get 9
          i32.const 0
          i32.const 96
          memory.fill
          block (result i32)  ;; label = @4
            local.get 12
            if  ;; label = @5
              i32.const 1870720
              i32.const 8
              i32.store
              i32.const -1
              br 1 (;@4;)
            end
            local.get 2
            i32.const 126303
            local.get 9
            i32.const 4096
            call $fn_6014
          end
          br_if 0 (;@3;)
          local.get 9
          i32.load offset=4
          i32.const 61440
          i32.and
          i32.const 32768
          i32.ne
          br_if 0 (;@3;)
          local.get 9
          i64.load offset=24
          local.tee 14
          i64.const 4294967295
          i64.gt_u
          br_if 0 (;@3;)
          local.get 14
          i32.wrap_i64
          local.tee 12
          i32.const 2
          local.get 2
          call $fn_6011
          local.tee 2
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 11
          local.get 12
          i32.store offset=12
          local.get 2
          local.set 4
        end
        local.get 9
        i32.const 96
        i32.add
        global.set 0
        local.get 4
        if  ;; label = @3
          local.get 11
          i32.load offset=12
          local.set 2
          i32.const 20
          call $allocate_or_abort_207
          local.tee 7
          local.get 2
          i32.store offset=16
          local.get 7
          local.get 4
          i32.store offset=12
          local.get 7
          local.get 2
          i32.store offset=8
          local.get 7
          i32.const 74
          i32.store offset=4
          local.get 7
          i32.const 1
          i32.store
        end
        local.get 8
        local.get 7
        i32.store offset=12
        local.get 11
        i32.const 16
        i32.add
        global.set 0
        local.get 13
        call $fn_5431
        local.get 8
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 12
        call $allocate_or_abort_207
        local.set 5
        local.get 8
        i32.const 0
        i32.store offset=12
        local.get 5
        i32.const 0
        i32.store offset=8
        local.get 5
        local.get 2
        i32.store offset=4
        local.get 5
        i32.const 908796
        i32.store
        br 1 (;@1;)
      end
      i32.const 24
      call $allocate_or_abort_207
      local.set 2
      local.get 6
      if  ;; label = @2
        local.get 6
        call $fn_5436
        local.set 5
      end
      i32.const 20
      call $allocate_or_abort_207
      local.tee 4
      i32.const 15
      i32.store offset=16
      local.get 4
      local.get 5
      i32.store offset=12
      local.get 4
      i64.const 0
      i64.store offset=4 align=4
      local.get 4
      i32.const 908900
      i32.store
      i32.const 0
      local.set 6
      local.get 5
      if  ;; label = @2
        local.get 5
        call $fn_5432
        local.set 10
        local.get 5
        call $fn_2711
        local.tee 6
        i32.const 0
        local.get 6
        i32.const 0
        i32.gt_s
        select
        local.set 6
      end
      local.get 2
      local.get 10
      i32.store offset=12
      local.get 2
      local.get 4
      i32.store offset=8
      local.get 2
      local.get 5
      i32.store offset=4
      local.get 2
      local.get 10
      local.get 6
      local.get 6
      local.get 10
      i32.gt_u
      select
      local.tee 6
      i32.store offset=20
      local.get 2
      local.get 6
      i32.store offset=16
      local.get 2
      i32.const 908724
      i32.store
      local.get 5
      if  ;; label = @2
        local.get 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 2
      i64.const 0
      i64.store offset=4 align=4
      local.get 4
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 5
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      i32.const 0
      local.set 5
      local.get 2
      i32.const 0
      i32.store offset=20
      local.get 2
      i64.const 0
      i64.store offset=12 align=4
      block  ;; label = @2
        local.get 2
        i32.load offset=8
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 4
          i32.load offset=8
          local.tee 6
          if  ;; label = @4
            local.get 4
            local.get 6
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 6
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 8
      i32.load offset=12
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
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 5
    local.tee 2
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 6)
      end
      return
    end
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 8118
  ;; Initial table slot: 4854
  (func $fn_8118 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 0
    i64.store offset=24 align=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 4
    local.get 3
    i32.store offset=4
    local.get 4
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 6)
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8119
  ;; Initial table slot: 4853
  (func $fn_8119 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 12
    call $allocate_or_abort_207
    local.get 2
    i32.load
    local.set 6
    local.get 2
    i32.const 0
    i32.store
    local.get 4
    local.get 6
    i32.store offset=12
    local.get 4
    i32.const 12
    i32.add
    call $fn_3394
    local.set 5
    block  ;; label = @1
      local.get 4
      i32.load offset=12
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
      i32.load offset=4
      local.tee 6
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=8
        local.get 6
        call_indirect (type 2)
      end
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 5
      local.get 3
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 6)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8120
  ;; Initial table slot: 4851
  (func $fn_8120 (type 6) (param i32 i32 i32 i32)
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
    local.get 0
    local.get 4
    i32.load offset=12
    local.tee 0
    local.get 3
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 4)
    block  ;; label = @1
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
  ;; Function 8121
  ;; Initial table slot: 4850
  (func $fn_8121 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 6
          i32.const 12
          i32.add
          local.set 5
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.load offset=20
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 5
          local.get 3
          i32.store
          local.get 5
          local.get 2
          call $fn_3503
          local.get 5
          call $fn_209
          drop
          if  ;; label = @4
            local.get 4
            local.get 1
            i32.load offset=12
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=8
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 1
            local.set 7
            br 2 (;@2;)
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 1
          i32.load offset=12
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 7
      i32.store
      local.get 6
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 8122
  ;; Initial table slot: 4848
  (func $fn_8122 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=12
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 2
    local.get 3
    i32.const 12
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.load offset=20
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 0
    i32.store
    local.get 2
    call $fn_550
    local.get 2
    call $fn_209
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8123
  ;; Public source: portable::modulate(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 270
  (func $fn_8123 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 8
    f32x4.mul
    local.get 5
    local.get 9
    f32x4.mul
    local.get 6
    local.get 10
    f32x4.mul
    local.get 7
    local.get 11
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8124
  ;; Public source: SkFontStyleSet_Custom::getStyle(int, SkFontStyle*, SkString*) | src/ports/SkFontMgr_custom.cpp | match: exact
  ;; Initial table slot: 4842
  (func $fn_8124 (type 6) (param i32 i32 i32 i32)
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
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.store
      end
      local.get 3
      if  ;; label = @2
        local.get 3
        call $fn_1375
      end
      return
    end
    unreachable)
  ;; Function 8125
  ;; Public source: SkTypeface_Custom::onGetFontDescriptor(SkFontDescriptor*, bool*) const | src/ports/SkFontMgr_custom.cpp | match: exact
  ;; Initial table slot: 4833
  (func $fn_8125 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    local.get 0
    i32.load offset=116
    i32.const 8
    i32.add
    call $fn_1775
    local.get 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    local.set 3
    local.get 1
    i32.const 1718773093
    i32.store offset=80
    local.get 1
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 0
    i32.load8_u offset=114
    i32.const 1
    i32.xor
    i32.store8)
  ;; Function 8126
  ;; Public source: portable::clear(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 269
  (func $fn_8126 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8127
  ;; Public source: portable::srcover(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 268
  (func $fn_8127 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 8
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 5
    local.get 4
    local.get 9
    f32x4.mul
    f32x4.add
    local.get 6
    local.get 4
    local.get 10
    f32x4.mul
    f32x4.add
    local.get 7
    local.get 4
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8128
  ;; Initial table slot: 4830
  (func $fn_8128 (type 0) (param i32)
    local.get 0
    call $fn_4587
    call $free)
  ;; Function 8129
  ;; Public source: portable::srcout(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 267
  (func $fn_8129 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 11
    f32x4.sub
    local.tee 4
    f32x4.mul
    local.get 5
    local.get 4
    f32x4.mul
    local.get 6
    local.get 4
    f32x4.mul
    local.get 7
    local.get 4
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8130
  ;; Public source: (anonymous namespace)::SkUnicodeHbScriptRunIterator::currentScript() const | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  ;; Initial table slot: 4828
  (func $fn_8130 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.extend8_s
    local.get 0
    i32.const -16777216
    i32.and
    i32.or
    local.get 0
    i32.const 8
    i32.shl
    i32.const 8
    i32.shr_s
    i32.const -65536
    i32.and
    i32.or
    local.get 0
    i32.extend16_s
    i32.const -256
    i32.and
    i32.or)
  ;; Function 8131
  ;; Public source: (anonymous namespace)::SkUnicodeHbScriptRunIterator::consume() | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: close
  ;; Initial table slot: 4825
  (func $fn_8131 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=12
    call $fn_573
    local.set 1
    local.get 0
    call $fn_2400
    local.tee 2
    i32.const 65533
    local.get 1
    local.get 1
    i32.const 0
    i32.lt_s
    select
    local.get 2
    i32.load offset=64
    local.get 2
    i32.load offset=32
    call_indirect (type 5)
    local.tee 1
    i32.store offset=16
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 4
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 2
          call $fn_573
          local.set 1
          block  ;; label = @4
            call $fn_2400
            local.tee 2
            i32.const 65533
            local.get 1
            local.get 1
            i32.const 0
            i32.lt_s
            select
            local.get 2
            i32.load offset=64
            local.get 2
            i32.load offset=32
            call_indirect (type 5)
            local.tee 1
            local.get 0
            i32.load offset=16
            local.tee 2
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            i32.const 1517910393
            i32.ne
            local.get 2
            i32.const 1516858984
            i32.ne
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1516858984
            i32.ne
            local.get 1
            i32.const 1517910393
            i32.ne
            i32.and
            br_if 1 (;@3;)
            local.get 2
            local.set 1
          end
          local.get 0
          i32.load offset=4
          local.tee 4
          local.get 0
          i32.load offset=12
          local.tee 2
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 3
      local.get 4
      i32.store
      local.get 2
      local.set 1
    end
    local.get 1
    i32.const 1516858984
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 1517910393
      i32.store offset=16
    end)
  ;; Function 8132
  ;; Initial table slot: 4823
  (func $fn_8132 (type 87) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f32 f32 f32 f64 f64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 17
    global.set 0
    local.get 17
    i32.const 1
    i32.store offset=76
    local.get 17
    i64.const 0
    i64.store offset=68 align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          call $fn_4590
          if  ;; label = @4
            local.get 1
            local.set 29
            loop  ;; label = @5
              local.get 7
              i32.load offset=12
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 29
              local.set 13
              local.get 7
              i32.load offset=4
              i32.load
              local.tee 29
              local.get 29
              i32.load
              i32.load offset=12
              call_indirect (type 1)
              local.get 1
              i32.add
              local.set 29
              local.get 8
              local.set 22
              f32.const 0x0p+0 (;=0;)
              local.set 34
              global.get 0
              i32.const 1248
              i32.sub
              local.tee 15
              global.set 0
              local.get 6
              local.get 6
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              local.set 20
              local.get 3
              local.get 3
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              local.set 18
              local.get 5
              local.get 5
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              local.set 16
              local.get 4
              local.get 4
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              local.set 14
              local.get 17
              i32.const 12
              i32.add
              local.tee 26
              local.get 13
              local.get 1
              i32.sub
              local.tee 30
              i64.extend_i32_u
              local.get 29
              local.get 13
              i32.sub
              i64.extend_i32_u
              i64.const 32
              i64.shl
              i64.or
              local.tee 33
              i64.store align=4
              local.get 20
              i32.load
              local.tee 28
              if  ;; label = @6
                local.get 28
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 26
              local.get 28
              i32.store offset=8
              local.get 26
              local.get 20
              i64.load offset=4 align=4
              i64.store offset=12 align=4
              local.get 26
              local.get 20
              i64.load offset=11 align=1
              i64.store offset=19 align=1
              local.get 26
              local.get 14
              i32.store offset=36
              local.get 26
              local.get 16
              i32.store offset=32
              local.get 26
              local.get 18
              i32.store8 offset=28
              local.get 26
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=40 align=4
              local.get 0
              i32.load offset=12
              local.tee 21
              i32.atomic.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 21
                i32.const 1
                i32.store offset=40
              end
              local.get 21
              i32.atomic.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 21
                i32.const 1
                i32.store offset=20
              end
              local.get 21
              local.get 1
              local.get 30
              local.get 30
              call $fn_4602
              local.get 15
              local.get 13
              i32.store offset=1220
              local.get 13
              local.get 29
              i32.lt_u
              if  ;; label = @6
                loop  ;; label = @7
                  i32.const 65533
                  local.get 15
                  i32.const 1220
                  i32.add
                  local.get 29
                  call $fn_573
                  local.tee 14
                  local.get 14
                  i32.const 0
                  i32.lt_s
                  select
                  local.set 14
                  local.get 13
                  local.get 1
                  i32.sub
                  local.set 13
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 21
                      i32.load offset=72
                      local.tee 24
                      i32.const 1
                      i32.add
                      local.tee 16
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 16
                      local.get 21
                      i32.load offset=80
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 21
                      local.get 16
                      call $fn_290
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 21
                      i32.load offset=72
                      local.set 24
                    end
                    local.get 21
                    i32.load offset=84
                    local.get 24
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 16
                    local.get 13
                    i32.store offset=8
                    local.get 16
                    i32.const 0
                    i32.store offset=4
                    local.get 16
                    local.get 14
                    i32.store
                    local.get 16
                    i64.const 0
                    i64.store offset=12 align=1
                    local.get 21
                    local.get 21
                    i32.load offset=72
                    i32.const 1
                    i32.add
                    i32.store offset=72
                  end
                  local.get 21
                  i32.const 0
                  i32.store offset=140
                  local.get 15
                  i32.load offset=1220
                  local.tee 13
                  local.get 29
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 21
              local.get 13
              local.get 1
              local.get 2
              i32.add
              local.get 13
              i32.sub
              i32.const 0
              call $fn_4602
              i32.const 5
              i32.const 4
              local.get 3
              local.get 3
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              i32.const 1
              i32.and
              local.tee 31
              select
              local.set 13
              local.get 21
              i32.atomic.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 21
                local.get 13
                i32.store offset=44
              end
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 5
                local.get 5
                i32.load
                i32.load offset=20
                call_indirect (type 1)
                local.tee 13
                i32.eqz
                br_if 0 (;@6;)
                drop
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 13
                              i32.const -538976289
                              i32.and
                              i32.const 2105376
                              i32.or
                              local.tee 14
                              i32.const 1281455205
                              i32.le_s
                              if  ;; label = @14
                                local.get 14
                                i32.const 1214344818
                                i32.le_s
                                if  ;; label = @15
                                  local.get 14
                                  i32.const 1098015086
                                  i32.eq
                                  br_if 2 (;@13;)
                                  local.get 14
                                  i32.const 1132032627
                                  i32.eq
                                  br_if 3 (;@12;)
                                  local.get 14
                                  i32.const 1197829995
                                  i32.ne
                                  br_if 7 (;@8;)
                                  i32.const 1197830002
                                  br 9 (;@6;)
                                end
                                local.get 14
                                i32.const 1214344819
                                i32.sub
                                i32.const 2
                                i32.lt_u
                                br_if 3 (;@11;)
                                local.get 14
                                i32.const 1247898991
                                i32.ne
                                br_if 6 (;@8;)
                                i32.const 1214344807
                                br 8 (;@6;)
                              end
                              local.get 14
                              i32.const 1400468069
                              i32.sub
                              local.tee 13
                              i32.const 9
                              i32.le_u
                              br_if 3 (;@10;)
                              br 4 (;@9;)
                            end
                            i32.const 1098015074
                            br 6 (;@6;)
                          end
                          i32.const 1132032620
                          br 5 (;@6;)
                        end
                        i32.const 1214344809
                        br 4 (;@6;)
                      end
                      i32.const 1
                      local.get 13
                      i32.shl
                      i32.const 545
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1400468067
                      br 3 (;@6;)
                    end
                    local.get 14
                    i32.const 1281455206
                    i32.sub
                    i32.const 2
                    i32.ge_u
                    if  ;; label = @9
                      i32.const 1516858984
                      local.set 18
                      block  ;; label = @10
                        local.get 14
                        i32.const 1365336419
                        i32.sub
                        br_table 0 (;@10;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 3 (;@7;) 2 (;@8;)
                      end
                      i32.const 1131376756
                      br 3 (;@6;)
                    end
                    i32.const 1281455214
                    br 2 (;@6;)
                  end
                  i32.const 1517976186
                  local.get 14
                  local.get 14
                  i32.const -1059004192
                  i32.and
                  i32.const 1080057952
                  i32.ne
                  select
                  local.set 18
                end
                local.get 18
              end
              local.set 13
              local.get 21
              i32.atomic.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 21
                local.get 13
                i32.store offset=48
              end
              local.get 4
              local.get 4
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              i32.const -1
              call $fn_2458
              local.tee 13
              local.get 0
              i32.load offset=16
              local.get 13
              select
              local.set 13
              local.get 21
              i32.atomic.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 21
                local.get 13
                i32.store offset=52
              end
              i32.const 0
              local.set 16
              block  ;; label = @6
                local.get 21
                i32.load offset=48
                br_if 0 (;@6;)
                local.get 21
                i32.load offset=72
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 21
                    i32.load offset=12
                    local.tee 13
                    local.get 21
                    i32.load offset=84
                    local.get 16
                    i32.const 20
                    i32.mul
                    i32.add
                    i32.load
                    local.get 13
                    i32.load offset=64
                    local.get 13
                    i32.load offset=32
                    call_indirect (type 5)
                    local.tee 13
                    i32.const 1516858984
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 13
                    i32.const 1517910393
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 13
                    i32.const 1517976186
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 21
                    local.get 13
                    i32.store offset=48
                    br 2 (;@6;)
                  end
                  local.get 16
                  i32.const 1
                  i32.add
                  local.tee 16
                  local.get 21
                  i32.load offset=72
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 21
              i32.load offset=44
              i32.eqz
              if  ;; label = @6
                local.get 21
                local.get 21
                i32.load offset=48
                call $fn_3270
                local.tee 13
                i32.const 4
                local.get 13
                select
                i32.store offset=44
              end
              local.get 21
              i32.load offset=52
              i32.eqz
              if  ;; label = @6
                i32.const 1856400
                i32.atomic.load
                local.tee 16
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 16
                  i32.const 79487
                  call $fn_3271
                  local.tee 13
                  if  ;; label = @8
                    local.get 13
                    i32.load offset=4
                    local.set 16
                  end
                  i32.const 1856400
                  i32.const 0
                  local.get 16
                  i32.atomic.rmw.cmpxchg
                  drop
                end
                local.get 21
                local.get 16
                i32.store offset=52
              end
              local.get 15
              i32.const 44
              i32.add
              call $via_font_collection_clear_caches_4592
              local.get 6
              local.get 6
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              i32.load
              i32.load offset=12
              local.set 25
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 15
                            i32.load offset=44
                            local.tee 24
                            i32.load offset=8
                            local.tee 23
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            i32.const 1
                            local.get 25
                            i32.const 16
                            i32.shr_u
                            local.get 25
                            i32.xor
                            i32.const -2048144789
                            i32.mul
                            local.tee 13
                            i32.const 13
                            i32.shr_u
                            local.get 13
                            i32.xor
                            i32.const -1028477387
                            i32.mul
                            local.tee 13
                            i32.const 16
                            i32.shr_u
                            local.get 13
                            i32.xor
                            local.tee 13
                            local.get 13
                            i32.const 1
                            i32.le_u
                            select
                            local.tee 20
                            local.get 23
                            i32.const 1
                            i32.sub
                            i32.and
                            local.set 13
                            local.get 24
                            i32.load offset=12
                            local.set 28
                            i32.const 0
                            local.set 16
                            loop  ;; label = @13
                              local.get 28
                              local.get 13
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 18
                              i32.load
                              local.tee 14
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 14
                              local.get 20
                              i32.eq
                              if  ;; label = @14
                                local.get 25
                                local.get 18
                                i32.load offset=4
                                local.tee 19
                                i32.load
                                i32.eq
                                br_if 3 (;@11;)
                              end
                              local.get 13
                              local.get 23
                              i32.const 0
                              local.get 13
                              i32.const 0
                              i32.le_s
                              select
                              i32.add
                              i32.const 1
                              i32.sub
                              local.set 13
                              local.get 16
                              i32.const 1
                              i32.add
                              local.tee 16
                              local.get 23
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 6
                          local.get 6
                          i32.load
                          i32.load offset=20
                          call_indirect (type 1)
                          i32.load
                          local.set 20
                          i32.const 0
                          local.set 16
                          local.get 15
                          i32.const 0
                          i32.store offset=696
                          i32.const 0
                          local.set 18
                          local.get 20
                          local.get 15
                          i32.const 696
                          i32.add
                          call $fn_5496
                          local.tee 13
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 13
                          local.get 13
                          i32.load
                          i32.load offset=48
                          call_indirect (type 1)
                          br_if 1 (;@10;)
                          local.get 13
                          local.set 18
                          br 2 (;@9;)
                        end
                        block  ;; label = @11
                          local.get 19
                          local.get 24
                          i32.load offset=16
                          local.tee 14
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 19
                          i32.load offset=12
                          local.tee 18
                          local.set 13
                          local.get 19
                          i32.load offset=8
                          local.tee 16
                          if  ;; label = @12
                            local.get 16
                            local.get 18
                            i32.store offset=12
                            local.get 14
                            local.set 13
                          end
                          block  ;; label = @12
                            local.get 18
                            if  ;; label = @13
                              local.get 18
                              local.get 16
                              i32.store offset=8
                              br 1 (;@12;)
                            end
                            local.get 24
                            local.get 16
                            i32.store offset=20
                          end
                          local.get 19
                          local.get 13
                          i32.store offset=12
                          local.get 19
                          i32.const 0
                          i32.store offset=8
                          local.get 13
                          if  ;; label = @12
                            local.get 13
                            local.get 19
                            i32.store offset=8
                          end
                          local.get 24
                          local.get 19
                          i32.store offset=16
                          local.get 24
                          i32.load offset=20
                          br_if 0 (;@11;)
                          local.get 24
                          local.get 19
                          i32.store offset=20
                        end
                        br 4 (;@6;)
                      end
                      local.get 13
                      local.get 13
                      i32.load
                      i32.load offset=44
                      call_indirect (type 1)
                      local.set 18
                      block  ;; label = @10
                        local.get 13
                        local.get 13
                        i32.load
                        i32.load offset=48
                        call_indirect (type 1)
                        local.tee 14
                        if  ;; label = @11
                          local.get 14
                          local.get 18
                          i32.const 1
                          local.get 13
                          i32.const 4805
                          call $fn_953
                          local.tee 18
                          i32.atomic.load8_u offset=4
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 18
                            i32.const 0
                            i32.atomic.store8 offset=4
                          end
                          br 1 (;@10;)
                        end
                        local.get 13
                        local.get 18
                        if (result i32)  ;; label = @11
                          local.get 18
                          i32.const 2
                          call $fn_313
                        else
                          i32.const 0
                        end
                        local.tee 14
                        local.get 18
                        local.get 13
                        i32.load
                        i32.load offset=8
                        call_indirect (type 5)
                        drop
                        local.get 14
                        local.get 18
                        i32.const 1
                        local.get 14
                        i32.const 4806
                        call $fn_953
                        local.tee 18
                        i32.atomic.load8_u offset=4
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 18
                          i32.const 0
                          i32.atomic.store8 offset=4
                        end
                        local.get 13
                        local.get 13
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      i32.const 0
                      local.set 13
                      block  ;; label = @10
                        local.get 18
                        call $fn_4620
                        local.tee 28
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 28
                        local.get 15
                        i32.load offset=696
                        local.tee 14
                        i32.le_u
                        br_if 0 (;@10;)
                        local.get 18
                        local.get 14
                        call $fn_4618
                        local.tee 14
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 14
                        call $fn_324
                        if  ;; label = @11
                          local.get 14
                          local.set 13
                          br 1 (;@10;)
                        end
                        local.get 14
                        call $via_font_collection_clear_caches_897
                      end
                      local.get 18
                      if  ;; label = @10
                        local.get 18
                        call $via_font_collection_clear_caches_210
                      end
                      i32.const 0
                      local.set 18
                      local.get 13
                      br_if 1 (;@8;)
                    end
                    local.get 20
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                    i32.const 4807
                    local.get 20
                    i32.const 4808
                    call $fn_3105
                    local.set 13
                    local.get 15
                    i32.load offset=696
                    local.set 14
                    local.get 13
                    i32.atomic.load8_u offset=4
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 13
                      local.get 14
                      i32.store offset=12
                    end
                    local.get 13
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 20
                  local.get 20
                  i32.load
                  i32.load offset=92
                  call_indirect (type 1)
                  local.set 14
                  local.get 13
                  i32.atomic.load8_u offset=4
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 13
                    local.get 14
                    i32.atomic.store offset=16
                  end
                  local.get 13
                  local.set 16
                end
                local.get 18
                if  ;; label = @7
                  local.get 18
                  local.get 18
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 16
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 18
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 16
                    call $fn_3131
                    local.tee 18
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 18
                    call $fn_1959
                    local.get 15
                    i64.const 0
                    i64.store offset=32
                    local.get 15
                    i64.const 0
                    i64.store offset=96 align=4
                    local.get 20
                    local.get 15
                    i32.const 32
                    i32.add
                    call $fn_5498
                    local.tee 14
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 15
                    block (result i32)  ;; label = @9
                      local.get 14
                      i32.const 5
                      i32.ge_u
                      if  ;; label = @10
                        local.get 14
                        i32.const 8
                        call $fn_277
                        br 1 (;@9;)
                      end
                      local.get 15
                      i32.const 700
                      i32.add
                    end
                    local.tee 13
                    i32.store offset=616
                    local.get 15
                    local.get 13
                    i32.store offset=696
                    local.get 15
                    local.get 14
                    i32.store offset=620
                    local.get 15
                    local.get 15
                    i64.load offset=616 align=4
                    i64.store offset=24
                    local.get 20
                    local.get 15
                    i32.const 24
                    i32.add
                    call $fn_5498
                    local.get 14
                    i32.eq
                    if  ;; label = @9
                      local.get 18
                      local.get 15
                      i32.load offset=696
                      local.get 14
                      call $fn_2377
                    end
                    local.get 15
                    i32.load offset=696
                    local.tee 13
                    local.get 15
                    i32.const 700
                    i32.add
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 13
                    call $free_if_nonzero_208
                  end
                  local.get 16
                  call $via_font_collection_clear_caches_897
                end
                local.get 15
                i32.load offset=44
                local.set 27
                i32.const 16
                call $allocate_or_abort_207
                local.tee 19
                i64.const 0
                i64.store offset=8 align=4
                local.get 19
                local.get 18
                i32.store offset=4
                local.get 19
                local.get 25
                i32.store
                i32.const 0
                local.set 24
                local.get 27
                i32.const 4
                i32.add
                local.set 20
                local.get 27
                i32.load offset=8
                local.tee 18
                i32.const 3
                i32.mul
                local.get 27
                i32.load offset=4
                i32.const 2
                i32.shl
                i32.le_s
                if  ;; label = @7
                  local.get 20
                  i32.const 4
                  local.get 18
                  i32.const 1
                  i32.shl
                  local.get 18
                  i32.const 0
                  i32.le_s
                  select
                  call $fn_3091
                  local.get 27
                  i32.load offset=8
                  local.set 18
                end
                block  ;; label = @7
                  local.get 18
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 19
                  i32.load
                  local.tee 16
                  i32.const 16
                  i32.shr_u
                  local.get 16
                  i32.xor
                  i32.const -2048144789
                  i32.mul
                  local.tee 13
                  i32.const 13
                  i32.shr_u
                  local.get 13
                  i32.xor
                  i32.const -1028477387
                  i32.mul
                  local.tee 13
                  i32.const 16
                  i32.shr_u
                  local.get 13
                  i32.xor
                  local.tee 13
                  local.get 13
                  i32.const 1
                  i32.le_u
                  select
                  local.tee 28
                  local.get 18
                  i32.const 1
                  i32.sub
                  i32.and
                  local.set 23
                  local.get 27
                  i32.load offset=12
                  local.set 14
                  loop  ;; label = @8
                    local.get 14
                    local.get 23
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 25
                    i32.load
                    local.tee 13
                    i32.eqz
                    if  ;; label = @9
                      local.get 25
                      local.get 28
                      i32.store
                      local.get 25
                      local.get 19
                      i32.store offset=4
                      local.get 20
                      local.get 20
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                      br 2 (;@7;)
                    end
                    block  ;; label = @9
                      local.get 13
                      local.get 28
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 16
                      local.get 25
                      i32.load offset=4
                      i32.load
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 25
                      local.get 28
                      i32.store
                      local.get 25
                      local.get 19
                      i32.store offset=4
                      br 2 (;@7;)
                    end
                    local.get 23
                    local.get 18
                    i32.const 0
                    local.get 23
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.set 23
                    local.get 24
                    i32.const 1
                    i32.add
                    local.tee 24
                    local.get 18
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 19
                i32.const 0
                i32.store offset=8
                local.get 19
                local.get 27
                i32.load offset=16
                local.tee 13
                i32.store offset=12
                local.get 13
                if  ;; label = @7
                  local.get 13
                  local.get 19
                  i32.store offset=8
                end
                local.get 27
                local.get 19
                i32.store offset=16
                local.get 27
                i32.load offset=20
                i32.eqz
                if  ;; label = @7
                  local.get 27
                  local.get 19
                  i32.store offset=20
                end
                local.get 27
                i32.load offset=4
                local.get 27
                i32.load
                i32.gt_s
                if  ;; label = @7
                  loop  ;; label = @8
                    i32.const 1
                    local.get 27
                    i32.load offset=20
                    local.tee 28
                    i32.load
                    local.tee 20
                    i32.const 16
                    i32.shr_u
                    local.get 20
                    i32.xor
                    i32.const -2048144789
                    i32.mul
                    local.tee 13
                    i32.const 13
                    i32.shr_u
                    local.get 13
                    i32.xor
                    i32.const -1028477387
                    i32.mul
                    local.tee 13
                    i32.const 16
                    i32.shr_u
                    local.get 13
                    i32.xor
                    local.tee 13
                    local.get 13
                    i32.const 1
                    i32.le_u
                    select
                    local.tee 18
                    local.get 27
                    i32.load offset=8
                    local.tee 16
                    i32.const 1
                    i32.sub
                    i32.and
                    local.set 24
                    local.get 27
                    i32.load offset=12
                    local.set 14
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 14
                        local.get 24
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 13
                        i32.load
                        local.get 18
                        i32.eq
                        if  ;; label = @11
                          local.get 20
                          local.get 13
                          i32.load offset=4
                          local.tee 23
                          i32.load
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        local.get 24
                        local.get 16
                        i32.const 0
                        local.get 24
                        i32.const 0
                        i32.le_s
                        select
                        i32.add
                        i32.const 1
                        i32.sub
                        local.set 24
                        br 1 (;@9;)
                      end
                    end
                    local.get 27
                    i32.const 4
                    i32.add
                    local.get 28
                    call $fn_4588
                    local.get 23
                    i32.load offset=12
                    local.set 14
                    block  ;; label = @9
                      local.get 23
                      i32.load offset=8
                      local.tee 13
                      if  ;; label = @10
                        local.get 13
                        local.get 14
                        i32.store offset=12
                        br 1 (;@9;)
                      end
                      local.get 27
                      local.get 14
                      i32.store offset=16
                    end
                    block  ;; label = @9
                      local.get 14
                      if  ;; label = @10
                        local.get 14
                        local.get 13
                        i32.store offset=8
                        br 1 (;@9;)
                      end
                      local.get 27
                      local.get 13
                      i32.store offset=20
                    end
                    local.get 23
                    i32.const 0
                    i32.store offset=12
                    local.get 23
                    i32.load offset=4
                    local.set 13
                    local.get 23
                    i64.const 0
                    i64.store offset=4 align=4
                    local.get 13
                    if  ;; label = @9
                      local.get 13
                      call $via_font_collection_clear_caches_951
                    end
                    local.get 23
                    call $free
                    local.get 27
                    i32.load offset=4
                    local.get 27
                    i32.load
                    i32.gt_s
                    br_if 0 (;@8;)
                  end
                end
              end
              local.get 19
              i32.const 4
              i32.add
              local.get 6
              local.get 6
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              local.set 18
              i32.load
              call $fn_4729
              local.set 24
              block  ;; label = @6
                i32.const 1859624
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1859624
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                call $fn_4738
                local.tee 16
                i32.const 4811
                call $fn_4737
                local.get 16
                i32.const 4812
                call $fn_4736
                block  ;; label = @7
                  local.get 16
                  i32.atomic.load8_u offset=4
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 16
                    i32.load offset=16
                    local.tee 13
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 13
                    i32.load offset=20
                    local.tee 14
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 16
                    i32.load offset=12
                    local.tee 13
                    if (result i32)  ;; label = @9
                      local.get 13
                      i32.load offset=20
                    else
                      i32.const 0
                    end
                    local.get 14
                    call_indirect (type 0)
                  end
                  local.get 16
                  i32.const 4813
                  i32.store offset=40
                  local.get 16
                  i32.load offset=12
                  local.tee 13
                  if  ;; label = @8
                    local.get 13
                    i32.const 0
                    i32.store offset=20
                  end
                  local.get 16
                  i32.load offset=16
                  local.tee 13
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 13
                  i32.const 0
                  i32.store offset=20
                end
                local.get 16
                i32.const 4814
                call $fn_4735
                local.get 16
                i32.const 4815
                call $fn_4734
                local.get 16
                i32.atomic.load8_u offset=4
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 16
                  i32.const 0
                  i32.atomic.store8 offset=4
                end
                i32.const 1859620
                local.get 16
                i32.store
                i32.const 1859624
                i32.const 257
                i32.store16 align=1
              end
              i32.const 1859620
              i32.load
              local.set 13
              i32.const 20
              call $allocate_or_abort_207
              local.set 16
              local.get 18
              i32.load
              local.tee 14
              if  ;; label = @6
                local.get 14
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 16
              local.get 14
              i32.store
              local.get 16
              local.get 18
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 16
              local.get 18
              i64.load offset=11 align=1
              i64.store offset=11 align=1
              local.get 24
              local.get 13
              local.get 16
              i32.const 4809
              call $fn_4728
              local.get 18
              f32.load offset=4
              f32.const 0x1p+16 (;=65536;)
              f32.mul
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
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
              local.set 13
              block  ;; label = @6
                local.get 24
                i32.atomic.load8_u offset=4
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 13
                local.get 24
                i32.load offset=28
                i32.eq
                if  ;; label = @7
                  local.get 24
                  i32.load offset=32
                  local.get 13
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 24
                local.get 13
                i32.store offset=32
                local.get 24
                local.get 13
                i32.store offset=28
                local.get 24
                call $fn_1462
              end
              local.get 15
              i32.load offset=48
              local.tee 13
              i32.const 1
              i32.atomic.rmw.add
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 13
                i32.const 1
                call $fn_255
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 24
                  if  ;; label = @8
                    local.get 15
                    i64.const 274877906944
                    i64.store offset=1212 align=4
                    local.get 15
                    local.get 15
                    i32.const 696
                    i32.add
                    local.tee 16
                    i32.store offset=1208
                    block  ;; label = @9
                      local.get 9
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 19
                        br 1 (;@9;)
                      end
                      local.get 22
                      local.get 9
                      i32.const 4
                      i32.shl
                      i32.add
                      local.set 13
                      local.get 29
                      local.get 1
                      i32.sub
                      local.set 18
                      i32.const 0
                      local.set 19
                      local.get 15
                      i32.const 696
                      i32.add
                      local.set 16
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 22
                          i32.load offset=12
                          local.tee 20
                          local.get 30
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 18
                          local.get 22
                          i32.load offset=8
                          local.tee 28
                          i32.le_u
                          br_if 0 (;@11;)
                          local.get 15
                          i32.load offset=1216
                          i32.const 1
                          i32.shr_u
                          local.set 14
                          local.get 22
                          i32.load offset=4
                          local.set 25
                          local.get 22
                          i32.load
                          local.set 23
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 18
                              local.get 20
                              i32.gt_u
                              br_if 0 (;@13;)
                              local.get 28
                              local.get 30
                              i32.gt_u
                              br_if 0 (;@13;)
                              local.get 14
                              local.get 19
                              i32.gt_s
                              if  ;; label = @14
                                local.get 16
                                local.get 19
                                i32.const 4
                                i32.shl
                                i32.add
                                local.tee 14
                                i64.const -4294967296
                                i64.store offset=8 align=4
                                local.get 14
                                local.get 25
                                i32.store offset=4
                                local.get 14
                                local.get 23
                                i32.store
                                br 2 (;@12;)
                              end
                              local.get 19
                              i32.const 268435455
                              i32.ge_u
                              if  ;; label = @14
                                call $fn_230
                                local.get 15
                                i32.load offset=1212
                                local.set 19
                              end
                              local.get 15
                              i64.const 268435455
                              i64.store offset=104
                              local.get 15
                              i32.const 16
                              i32.store offset=96
                              local.get 15
                              i32.const 616
                              i32.add
                              local.get 15
                              i32.const 96
                              i32.add
                              local.get 19
                              i32.const 1
                              i32.add
                              f64.const 0x1.8p+0 (;=1.5;)
                              call $fn_220
                              local.get 15
                              i32.load offset=616
                              local.get 15
                              i32.load offset=1212
                              i32.const 4
                              i32.shl
                              i32.add
                              local.tee 14
                              i64.const -4294967296
                              i64.store offset=8 align=4
                              local.get 14
                              local.get 25
                              i32.store offset=4
                              local.get 14
                              local.get 23
                              i32.store
                              local.get 15
                              i64.load offset=616
                              local.set 32
                              block  ;; label = @14
                                local.get 15
                                i32.load offset=1212
                                i32.const 4
                                i32.shl
                                local.tee 14
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 14
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 32
                                i32.wrap_i64
                                local.get 15
                                i32.load offset=1208
                                local.get 14
                                memory.copy
                              end
                              local.get 15
                              i32.load8_u offset=1216
                              i32.const 1
                              i32.and
                              if  ;; label = @14
                                local.get 15
                                i32.load offset=1208
                                call $free_if_nonzero_208
                              end
                              local.get 15
                              local.get 32
                              i32.wrap_i64
                              local.tee 16
                              i32.store offset=1208
                              local.get 15
                              local.get 32
                              i64.const 35
                              i64.shr_u
                              i32.wrap_i64
                              i32.const 1
                              i32.or
                              i32.store offset=1216
                              br 1 (;@12;)
                            end
                            local.get 14
                            local.get 19
                            i32.gt_s
                            if  ;; label = @13
                              local.get 16
                              local.get 19
                              i32.const 4
                              i32.shl
                              i32.add
                              local.tee 14
                              local.get 20
                              i32.store offset=12
                              local.get 14
                              local.get 28
                              i32.store offset=8
                              local.get 14
                              local.get 25
                              i32.store offset=4
                              local.get 14
                              local.get 23
                              i32.store
                              br 1 (;@12;)
                            end
                            local.get 19
                            i32.const 268435455
                            i32.ge_u
                            if  ;; label = @13
                              call $fn_230
                              local.get 15
                              i32.load offset=1212
                              local.set 19
                            end
                            local.get 15
                            i64.const 268435455
                            i64.store offset=104
                            local.get 15
                            i32.const 16
                            i32.store offset=96
                            local.get 15
                            i32.const 616
                            i32.add
                            local.get 15
                            i32.const 96
                            i32.add
                            local.get 19
                            i32.const 1
                            i32.add
                            f64.const 0x1.8p+0 (;=1.5;)
                            call $fn_220
                            local.get 15
                            i32.load offset=616
                            local.get 15
                            i32.load offset=1212
                            i32.const 4
                            i32.shl
                            i32.add
                            local.tee 14
                            local.get 20
                            i32.store offset=12
                            local.get 14
                            local.get 28
                            i32.store offset=8
                            local.get 14
                            local.get 25
                            i32.store offset=4
                            local.get 14
                            local.get 23
                            i32.store
                            local.get 15
                            i64.load offset=616
                            local.set 32
                            block  ;; label = @13
                              local.get 15
                              i32.load offset=1212
                              i32.const 4
                              i32.shl
                              local.tee 14
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 14
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 32
                              i32.wrap_i64
                              local.get 15
                              i32.load offset=1208
                              local.get 14
                              memory.copy
                            end
                            local.get 15
                            i32.load8_u offset=1216
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              local.get 15
                              i32.load offset=1208
                              call $free_if_nonzero_208
                            end
                            local.get 15
                            local.get 32
                            i32.wrap_i64
                            local.tee 16
                            i32.store offset=1208
                            local.get 15
                            local.get 32
                            i64.const 35
                            i64.shr_u
                            i32.wrap_i64
                            i32.const 1
                            i32.or
                            i32.store offset=1216
                          end
                          local.get 15
                          local.get 15
                          i32.load offset=1212
                          i32.const 1
                          i32.add
                          local.tee 19
                          i32.store offset=1212
                        end
                        local.get 22
                        i32.const 16
                        i32.add
                        local.tee 22
                        local.get 13
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 24
                    local.get 21
                    local.get 16
                    local.get 19
                    i32.const 0
                    call $fn_2362
                    drop
                    block  ;; label = @9
                      local.get 21
                      i32.load offset=72
                      local.tee 19
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 31
                      if  ;; label = @10
                        local.get 21
                        call $fn_1189
                      end
                      local.get 21
                      i32.load offset=84
                      local.set 30
                      local.get 21
                      i32.const 0
                      call $fn_4603
                      local.set 28
                      local.get 6
                      local.get 6
                      i32.load
                      i32.load offset=20
                      call_indirect (type 1)
                      local.set 20
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=20
                      call_indirect (type 1)
                      local.set 16
                      local.get 5
                      local.get 5
                      i32.load
                      i32.load offset=20
                      call_indirect (type 1)
                      local.set 22
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=20
                      call_indirect (type 1)
                      local.set 14
                      i32.const -1
                      local.get 19
                      i32.const 5
                      i32.shl
                      local.get 19
                      i32.const 134217727
                      i32.gt_u
                      select
                      call $allocate_or_abort_207
                      local.set 13
                      local.get 20
                      i32.load
                      local.tee 18
                      if  ;; label = @10
                        local.get 18
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 15
                      local.get 20
                      i64.load offset=4 align=4
                      i64.store offset=96
                      local.get 15
                      local.get 20
                      i64.load offset=11 align=1
                      i64.store offset=103 align=1
                      local.get 26
                      local.get 33
                      i64.store align=4
                      local.get 26
                      i32.load offset=8
                      local.set 20
                      local.get 26
                      local.get 18
                      i32.store offset=8
                      block  ;; label = @10
                        local.get 20
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 20
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 20
                        local.get 20
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 26
                      local.get 15
                      i64.load offset=96
                      i64.store offset=12 align=4
                      local.get 26
                      local.get 15
                      i64.load offset=103 align=1
                      i64.store offset=19 align=1
                      local.get 26
                      local.get 16
                      i32.store8 offset=28
                      local.get 26
                      local.get 15
                      i32.load16_u offset=616 align=1
                      i32.store16 offset=29 align=1
                      local.get 26
                      local.get 15
                      i32.load8_u offset=618
                      i32.store8 offset=31
                      local.get 26
                      local.get 14
                      i32.store offset=36
                      local.get 26
                      local.get 22
                      i32.store offset=32
                      local.get 26
                      i32.load offset=40
                      local.set 14
                      local.get 26
                      local.get 13
                      i32.store offset=40
                      local.get 14
                      if  ;; label = @10
                        local.get 14
                        call $free
                      end
                      local.get 26
                      i64.const 0
                      i64.store offset=48 align=4
                      local.get 26
                      local.get 19
                      i32.store offset=44
                      i32.const 0
                      call $free_if_nonzero_208
                      local.get 15
                      block (result i32)  ;; label = @10
                        local.get 19
                        i32.const 35
                        i32.ge_s
                        if  ;; label = @11
                          local.get 19
                          i32.const 2
                          call $fn_277
                          br 1 (;@10;)
                        end
                        local.get 15
                        i32.const 620
                        i32.add
                        i32.const 0
                        local.get 19
                        i32.const 0
                        i32.gt_s
                        select
                      end
                      local.tee 23
                      i32.store offset=616
                      local.get 15
                      local.get 19
                      i32.store offset=688
                      i32.const 0
                      local.set 22
                      local.get 19
                      i32.const 0
                      local.get 19
                      i32.const 0
                      i32.gt_s
                      select
                      local.tee 20
                      i32.const 1
                      local.get 19
                      local.get 19
                      i32.const 1
                      i32.le_u
                      select
                      local.tee 31
                      i32.const 1
                      i32.sub
                      local.tee 13
                      local.get 13
                      local.get 20
                      i32.gt_u
                      select
                      local.tee 13
                      i32.const 3
                      i32.gt_u
                      if  ;; label = @10
                        local.get 13
                        i32.const 1
                        i32.add
                        local.tee 13
                        local.get 13
                        i32.const 3
                        i32.and
                        local.tee 13
                        i32.const 4
                        local.get 13
                        select
                        i32.sub
                        local.set 22
                        local.get 30
                        i32.const 60
                        i32.add
                        local.set 18
                        local.get 30
                        i32.const 40
                        i32.add
                        local.set 16
                        local.get 30
                        i32.const 20
                        i32.add
                        local.set 14
                        i32.const 0
                        local.set 13
                        loop  ;; label = @11
                          local.get 23
                          local.get 13
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 30
                          local.get 13
                          i32.const 20
                          i32.mul
                          local.tee 25
                          i32.add
                          i32.load
                          i16x8.splat
                          local.get 14
                          local.get 25
                          i32.add
                          i32.load
                          i16x8.replace_lane 1
                          local.get 16
                          local.get 25
                          i32.add
                          i32.load
                          i16x8.replace_lane 2
                          local.get 18
                          local.get 25
                          i32.add
                          i32.load
                          i16x8.replace_lane 3
                          v128.store64_lane align=2 0
                          local.get 13
                          i32.const 4
                          i32.add
                          local.tee 13
                          local.get 22
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 26
                      i32.const 8
                      i32.add
                      loop  ;; label = @10
                        local.get 20
                        local.get 22
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 23
                        local.get 22
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 30
                        local.get 22
                        i32.const 20
                        i32.mul
                        i32.add
                        i32.load
                        i32.store16
                        local.get 22
                        i32.const 1
                        i32.add
                        local.tee 22
                        local.get 31
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      i32.const 0
                      call $free_if_nonzero_208
                      local.get 15
                      block (result i32)  ;; label = @10
                        local.get 19
                        i32.const 33
                        i32.ge_u
                        if  ;; label = @11
                          local.get 19
                          i32.const 16
                          call $fn_277
                          br 1 (;@10;)
                        end
                        local.get 15
                        i32.const 100
                        i32.add
                      end
                      local.tee 22
                      i32.store offset=96
                      local.get 15
                      local.get 19
                      i32.store offset=612
                      local.get 22
                      i32.const -1
                      i32.xor
                      local.get 19
                      i32.const 4
                      i32.shl
                      local.get 22
                      i32.add
                      local.tee 14
                      local.get 22
                      i32.const 16
                      i32.add
                      local.tee 13
                      local.get 13
                      local.get 14
                      i32.lt_u
                      select
                      i32.add
                      i32.const -16
                      i32.and
                      i32.const 16
                      i32.add
                      local.tee 13
                      if  ;; label = @10
                        local.get 22
                        i32.const 0
                        local.get 13
                        memory.fill
                      end
                      local.get 15
                      i32.const 44
                      i32.add
                      local.tee 23
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store align=4
                      local.get 23
                      i32.const 0
                      i32.store offset=48
                      local.get 23
                      i64.const 4647714815446351872
                      i64.store offset=40 align=4
                      local.get 23
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16 align=4
                      local.get 23
                      i64.const 4575657221408423936
                      i64.store offset=32 align=4
                      local.get 15
                      i32.load offset=96
                      local.set 22
                      local.get 15
                      i32.load offset=612
                      local.set 14
                      local.get 15
                      i32.load offset=616
                      local.set 13
                      local.get 15
                      local.get 15
                      i32.load offset=688
                      i32.store offset=1244
                      local.get 15
                      local.get 13
                      i32.store offset=1240
                      local.get 15
                      local.get 14
                      i32.store offset=1228
                      local.get 15
                      local.get 22
                      i32.store offset=1224
                      local.get 15
                      i64.const 0
                      i64.store offset=8
                      local.get 15
                      i64.const 0
                      i64.store offset=1232 align=4
                      local.get 15
                      local.get 15
                      i64.load offset=1240 align=4
                      i64.store offset=16
                      local.get 15
                      local.get 15
                      i64.load offset=1224 align=4
                      i64.store
                      local.get 15
                      i32.const 16
                      i32.add
                      local.get 15
                      i32.const 8
                      i32.add
                      local.get 15
                      local.get 23
                      call $fn_924
                      local.get 15
                      i32.load offset=612
                      local.tee 13
                      i32.const 0
                      local.get 13
                      i32.const 0
                      i32.gt_s
                      select
                      local.set 18
                      local.get 26
                      f32.load offset=16
                      local.tee 10
                      f64.promote_f32
                      f64.const 0x1p-16 (;=1.52588e-05;)
                      f64.mul
                      local.set 37
                      local.get 10
                      local.get 11
                      local.get 26
                      f32.load offset=12
                      f32.mul
                      f32.mul
                      f64.promote_f32
                      local.set 38
                      local.get 26
                      i32.load offset=40
                      local.set 16
                      local.get 15
                      i32.load offset=96
                      local.set 22
                      i32.const 0
                      local.set 13
                      f32.const 0x0p+0 (;=0;)
                      local.set 35
                      loop  ;; label = @10
                        local.get 16
                        local.get 13
                        i32.const 5
                        i32.shl
                        i32.add
                        local.tee 25
                        local.get 30
                        local.get 13
                        i32.const 20
                        i32.mul
                        local.tee 14
                        i32.add
                        local.tee 20
                        i32.load
                        i32.store16
                        local.get 25
                        local.get 20
                        i32.load offset=8
                        i32.store offset=4
                        local.get 25
                        local.get 37
                        local.get 14
                        local.get 28
                        i32.add
                        local.tee 14
                        i32.load offset=8
                        f64.convert_i32_s
                        f64.mul
                        f32.demote_f64
                        f32.store offset=8
                        local.get 25
                        local.get 14
                        i32.load offset=12
                        f64.convert_i32_s
                        f64.const -0x1p-16 (;=-1.52588e-05;)
                        f64.mul
                        f32.demote_f64
                        f32.store offset=12
                        local.get 25
                        local.get 37
                        local.get 14
                        i32.load
                        f64.convert_i32_s
                        f64.mul
                        local.get 38
                        f64.add
                        f32.demote_f64
                        local.tee 36
                        f32.store offset=16
                        local.get 25
                        local.get 14
                        i32.load offset=4
                        f64.convert_i32_s
                        f64.const -0x1p-16 (;=-1.52588e-05;)
                        f64.mul
                        f32.demote_f64
                        local.tee 10
                        f32.store offset=20
                        local.get 13
                        local.get 18
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 25
                        local.get 22
                        local.get 13
                        i32.const 4
                        i32.shl
                        i32.add
                        local.tee 14
                        f32.load
                        local.get 14
                        f32.load offset=8
                        f32.lt
                        local.get 14
                        f32.load offset=4
                        local.get 14
                        f32.load offset=12
                        f32.lt
                        i32.and
                        i32.store8 offset=26
                        local.get 20
                        i32.load8_u offset=4
                        local.set 14
                        local.get 25
                        i32.const 0
                        i32.store8 offset=25
                        local.get 25
                        local.get 14
                        i32.const 1
                        i32.and
                        i32.store8 offset=28
                        local.get 35
                        local.get 10
                        f32.add
                        local.set 35
                        local.get 34
                        local.get 36
                        f32.add
                        local.set 34
                        local.get 13
                        i32.const 1
                        i32.add
                        local.tee 13
                        local.get 31
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 26
                      local.get 35
                      f32.store offset=52
                      local.get 26
                      local.get 34
                      f32.store offset=48
                      local.get 23
                      call $fn_249
                      drop
                      block  ;; label = @10
                        local.get 15
                        i32.load offset=612
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 15
                        i32.load offset=96
                        local.tee 13
                        local.get 15
                        i32.const 100
                        i32.add
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 13
                        call $free_if_nonzero_208
                      end
                      local.get 15
                      i32.load offset=688
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 15
                      i32.load offset=616
                      local.tee 13
                      local.get 15
                      i32.const 620
                      i32.add
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 13
                      call $free_if_nonzero_208
                    end
                    local.get 15
                    i32.load8_u offset=1216
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 15
                      i32.load offset=1208
                      call $free_if_nonzero_208
                    end
                    local.get 24
                    call $via_font_collection_clear_caches_951
                  end
                  local.get 21
                  if  ;; label = @8
                    local.get 21
                    call $fn_4605
                  end
                  local.get 15
                  i32.const 1248
                  i32.add
                  global.set 0
                  br 1 (;@6;)
                end
                unreachable
              end
              global.get 0
              i32.const 32
              i32.sub
              local.tee 22
              global.set 0
              block  ;; label = @6
                local.get 17
                i32.load offset=72
                local.tee 13
                local.get 17
                i32.load offset=76
                i32.const 1
                i32.shr_u
                i32.lt_s
                if  ;; label = @7
                  local.get 17
                  i32.load offset=68
                  local.get 13
                  i32.const 56
                  i32.mul
                  i32.add
                  local.tee 14
                  local.get 17
                  i64.load offset=12 align=4
                  i64.store align=4
                  local.get 17
                  i32.load offset=20
                  local.set 13
                  local.get 17
                  i32.const 0
                  i32.store offset=20
                  local.get 14
                  local.get 13
                  i32.store offset=8
                  local.get 14
                  local.get 17
                  i64.load offset=31 align=1
                  i64.store offset=19 align=1
                  local.get 14
                  local.get 17
                  i64.load offset=24 align=4
                  i64.store offset=12 align=4
                  local.get 14
                  local.get 17
                  i64.load offset=40 align=4
                  i64.store offset=28 align=4
                  local.get 14
                  local.get 17
                  i32.load offset=48
                  i32.store offset=36
                  local.get 17
                  i32.load offset=52
                  local.set 13
                  local.get 17
                  i32.const 0
                  i32.store offset=52
                  local.get 14
                  local.get 13
                  i32.store offset=40
                  local.get 14
                  local.get 17
                  i64.load offset=56 align=4
                  i64.store offset=44 align=4
                  local.get 14
                  local.get 17
                  i32.load offset=64
                  i32.store offset=52
                  br 1 (;@6;)
                end
                local.get 13
                i32.const 76695844
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                  local.get 17
                  i32.load offset=72
                  local.set 13
                end
                local.get 22
                i64.const 76695844
                i64.store offset=24
                local.get 22
                i32.const 56
                i32.store offset=16
                local.get 22
                i32.const 8
                i32.add
                local.get 22
                i32.const 16
                i32.add
                local.get 13
                i32.const 1
                i32.add
                f64.const 0x1.8p+0 (;=1.5;)
                call $fn_220
                local.get 22
                i32.load offset=8
                local.get 17
                i32.load offset=72
                i32.const 56
                i32.mul
                i32.add
                local.tee 14
                local.get 17
                i64.load offset=12 align=4
                i64.store align=4
                local.get 17
                i32.load offset=20
                local.set 13
                local.get 17
                i32.const 0
                i32.store offset=20
                local.get 14
                local.get 13
                i32.store offset=8
                local.get 14
                local.get 17
                i64.load offset=31 align=1
                i64.store offset=19 align=1
                local.get 14
                local.get 17
                i64.load offset=24 align=4
                i64.store offset=12 align=4
                local.get 14
                local.get 17
                i64.load offset=40 align=4
                i64.store offset=28 align=4
                local.get 14
                local.get 17
                i32.load offset=48
                i32.store offset=36
                local.get 17
                i32.load offset=52
                local.set 13
                local.get 17
                i32.const 0
                i32.store offset=52
                local.get 14
                local.get 13
                i32.store offset=40
                local.get 14
                local.get 17
                i32.load offset=64
                i32.store offset=52
                local.get 14
                local.get 17
                i64.load offset=56 align=4
                i64.store offset=44 align=4
                local.get 22
                i64.load offset=8
                local.tee 32
                i64.const 32
                i64.shr_u
                local.set 33
                local.get 32
                i32.wrap_i64
                local.set 14
                block  ;; label = @7
                  local.get 17
                  i32.load offset=72
                  i32.const 56
                  i32.mul
                  local.tee 13
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 13
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 14
                  local.get 17
                  i32.load offset=68
                  local.get 13
                  memory.copy
                end
                local.get 17
                i32.load8_u offset=76
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 17
                  i32.load offset=68
                  call $free_if_nonzero_208
                end
                local.get 17
                local.get 14
                i32.store offset=68
                local.get 17
                local.get 33
                i32.wrap_i64
                i32.const 56
                i32.div_u
                i32.const 1
                i32.shl
                i32.const 1
                i32.or
                i32.store offset=76
              end
              local.get 17
              local.get 17
              i32.load offset=72
              i32.const 1
              i32.add
              i32.store offset=72
              local.get 22
              i32.const 32
              i32.add
              global.set 0
              local.get 17
              i32.load offset=52
              local.set 13
              local.get 17
              i32.const 0
              i32.store offset=52
              local.get 13
              if  ;; label = @6
                local.get 13
                call $free
              end
              block  ;; label = @6
                local.get 17
                i32.load offset=20
                local.tee 13
                i32.eqz
                br_if 0 (;@6;)
                local.get 13
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 13
                local.get 13
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 7
              call $fn_4590
              br_if 0 (;@5;)
            end
            local.get 17
            i32.load offset=72
            local.set 29
            local.get 17
            i32.load offset=68
            local.set 13
          end
          local.get 12
          local.get 12
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          local.get 29
          i32.eqz
          br_if 1 (;@2;)
          local.get 13
          local.get 29
          i32.const 56
          i32.mul
          i32.add
          local.set 5
          local.get 13
          local.set 7
          loop  ;; label = @4
            local.get 17
            local.get 7
            i32.const 8
            i32.add
            i32.store offset=12
            local.get 17
            local.get 7
            i32.load8_u offset=28
            i32.store8 offset=16
            local.get 17
            local.get 7
            i32.load offset=32
            i32.store offset=20
            local.get 17
            local.get 7
            i32.load offset=36
            i32.store offset=24
            local.get 17
            local.get 7
            i64.load offset=48 align=4
            i64.store offset=28 align=4
            local.get 17
            local.get 7
            i32.load offset=44
            i32.store offset=36
            local.get 17
            local.get 7
            i64.load align=4
            i64.store offset=40 align=4
            local.get 12
            local.get 17
            i32.const 12
            i32.add
            local.get 12
            i32.load
            i32.load offset=12
            call_indirect (type 2)
            local.get 7
            i32.const 56
            i32.add
            local.tee 7
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 12
          local.get 12
          i32.load
          i32.load offset=16
          call_indirect (type 0)
          local.get 13
          local.set 7
          loop  ;; label = @4
            local.get 17
            local.get 7
            i32.const 8
            i32.add
            i32.store offset=12
            local.get 17
            local.get 7
            i32.load8_u offset=28
            i32.store8 offset=16
            local.get 17
            local.get 7
            i32.load offset=32
            i32.store offset=20
            local.get 17
            local.get 7
            i32.load offset=36
            i32.store offset=24
            local.get 17
            local.get 7
            i64.load offset=48 align=4
            i64.store offset=28 align=4
            local.get 17
            local.get 7
            i32.load offset=44
            local.tee 4
            i32.store offset=36
            local.get 17
            local.get 7
            i64.load align=4
            i64.store offset=40 align=4
            i32.const 0
            local.set 2
            f32.const 0x0p+0 (;=0;)
            local.set 10
            f32.const 0x0p+0 (;=0;)
            local.set 11
            global.get 0
            i32.const 32
            i32.sub
            local.tee 8
            global.set 0
            local.get 8
            i32.const 8
            i32.add
            local.get 12
            local.get 17
            i32.const 12
            i32.add
            local.tee 3
            local.get 12
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 4
            if  ;; label = @5
              loop  ;; label = @6
                local.get 8
                i32.load offset=8
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.get 7
                i32.load offset=40
                local.get 4
                local.get 2
                i32.const -1
                i32.xor
                i32.add
                local.get 2
                local.get 7
                i32.load8_u offset=28
                i32.const 1
                i32.and
                select
                i32.const 5
                i32.shl
                i32.add
                local.tee 6
                i32.load16_u
                i32.store16
                local.get 10
                local.get 8
                f32.load offset=28
                f32.add
                local.set 34
                local.get 11
                local.get 8
                f32.load offset=24
                f32.add
                local.set 35
                block  ;; label = @7
                  local.get 8
                  i32.load offset=16
                  if  ;; label = @8
                    local.get 2
                    i32.const 3
                    i32.shl
                    local.tee 1
                    local.get 8
                    i32.load offset=12
                    i32.add
                    local.tee 0
                    local.get 34
                    f32.store offset=4
                    local.get 0
                    local.get 35
                    f32.store
                    local.get 8
                    i32.load offset=16
                    local.get 1
                    i32.add
                    local.get 6
                    i64.load offset=8 align=4
                    i64.store align=4
                    br 1 (;@7;)
                  end
                  local.get 6
                  f32.load offset=8
                  local.set 36
                  local.get 8
                  i32.load offset=12
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 0
                  local.get 34
                  local.get 6
                  f32.load offset=12
                  f32.add
                  f32.store offset=4
                  local.get 0
                  local.get 35
                  local.get 36
                  f32.add
                  f32.store
                end
                local.get 8
                i32.load offset=20
                local.tee 0
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 6
                  i32.load offset=4
                  i32.store
                end
                local.get 10
                local.get 6
                f32.load offset=20
                f32.add
                local.set 10
                local.get 11
                local.get 6
                f32.load offset=16
                f32.add
                local.set 11
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 12
            local.get 3
            local.get 12
            i32.load
            i32.load offset=24
            call_indirect (type 2)
            local.get 8
            i32.const 32
            i32.add
            global.set 0
            local.get 7
            i32.const 56
            i32.add
            local.tee 7
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 12
          local.get 12
          i32.load
          i32.load offset=28
          call_indirect (type 0)
          loop  ;; label = @4
            local.get 13
            i32.load offset=40
            local.set 0
            local.get 13
            i32.const 0
            i32.store offset=40
            local.get 0
            if  ;; label = @5
              local.get 0
              call $free
            end
            block  ;; label = @5
              local.get 13
              i32.load offset=8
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
            local.get 13
            i32.const 56
            i32.add
            local.tee 13
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 12
      local.get 12
      i32.load
      i32.load offset=16
      call_indirect (type 0)
      local.get 12
      local.get 12
      i32.load
      i32.load offset=28
      call_indirect (type 0)
    end
    local.get 17
    i32.load8_u offset=76
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 17
      i32.load offset=68
      call $free_if_nonzero_208
    end
    local.get 17
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 8133
  ;; Initial table slot: 4822
  (func $fn_8133 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 1826604
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_1310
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
    local.get 0
    call $free)
  ;; Function 8134
  ;; Initial table slot: 4816
  (func $fn_8134 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 1826604
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_1310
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
  ;; Function 8135
  ;; Public source: (anonymous namespace)::skhb_glyph_extents(hb_font_t*, void*, unsigned int, hb_glyph_extents_t*, void*) | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  ;; Initial table slot: 4815
  (func $fn_8135 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local v128 v128 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 0
    local.get 2
    i32.store16 offset=38
    local.get 0
    i32.const 1
    i32.store offset=76
    local.get 0
    i32.const 1
    i32.store offset=60
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=64 align=4
    local.get 0
    local.get 0
    i32.const 38
    i32.add
    i32.store offset=72
    local.get 0
    local.get 0
    i64.load offset=72 align=4
    i64.store offset=24
    local.get 0
    local.get 0
    i32.const 40
    i32.add
    local.tee 2
    i32.store offset=56
    local.get 0
    local.get 0
    i64.load offset=56 align=4
    i64.store offset=8
    local.get 1
    local.get 0
    i32.const 24
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.const 8
    i32.add
    i32.const 0
    call $fn_924
    local.get 0
    f32.load offset=40
    local.set 7
    local.get 3
    v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
    v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
    block (result v128)  ;; label = @1
      local.get 1
      i32.load8_u offset=16
      i32.const 4
      i32.and
      if  ;; label = @2
        local.get 0
        v128.load64_zero offset=48
        local.set 6
        local.get 2
        i32.const 4
        i32.or
        local.get 7
        f32x4.splat
        v128.load32_lane 1
        br 1 (;@1;)
      end
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 0
      v128.load64_zero offset=48
      f32x4.ceil
      f32x4.pmin
      f32x4.pmax
      i32x4.trunc_sat_f32x4_s
      f32x4.convert_i32x4_s
      local.set 6
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 0
      i32.const 40
      i32.add
      i32.const 4
      i32.or
      local.get 7
      f32x4.splat
      v128.load32_lane 1
      f32x4.floor
      f32x4.pmin
      f32x4.pmax
      i32x4.trunc_sat_f32x4_s
      f32x4.convert_i32x4_s
    end
    local.tee 5
    local.get 6
    local.get 5
    f32x4.sub
    i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
    v128.const i32x4 0x47800000 0xc7800000 0x47800000 0xc7800000
    f32x4.mul
    local.tee 5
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
    local.get 5
    local.get 5
    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
    f64x2.promote_low_f32x4
    v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
    f64x2.add
    f64x2.floor
    local.tee 5
    f64x2.extract_lane 0
    f32.demote_f64
    f32x4.replace_lane 2
    local.get 5
    f64x2.extract_lane 1
    f32.demote_f64
    f32x4.replace_lane 3
    f32x4.pmin
    f32x4.pmax
    i32x4.trunc_sat_f32x4_s
    v128.store align=4
    local.get 0
    i32.const 80
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 8136
  ;; Public source: (anonymous namespace)::skhb_glyph_h_advances(hb_font_t*, void*, unsigned int, unsigned int const*, unsigned int, int*, unsigned int, void*) | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  ;; Initial table slot: 4814
  (func $fn_8136 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 v128)
    global.get 0
    i32.const 1600
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 257
          i32.ge_u
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.const 2
            call $fn_277
            local.tee 8
            i32.store offset=1060
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.const 1064
          i32.add
          i32.const 0
          local.get 2
          select
          local.tee 8
          i32.store offset=1060
          local.get 2
          br_if 0 (;@3;)
          i32.const 1
          local.set 9
          br 1 (;@2;)
        end
        local.get 2
        i32.const 3
        i32.and
        local.set 11
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.sub
          i32.const 3
          i32.lt_u
          if  ;; label = @4
            i32.const 0
            local.set 7
            br 1 (;@3;)
          end
          local.get 8
          i32.const 6
          i32.add
          local.set 13
          local.get 8
          i32.const 4
          i32.add
          local.set 14
          local.get 8
          i32.const 2
          i32.add
          local.set 15
          local.get 2
          i32.const -4
          i32.and
          local.set 16
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 8
            local.get 7
            i32.const 1
            i32.shl
            local.tee 10
            i32.add
            local.get 3
            i32.load
            i32.store16
            local.get 10
            local.get 15
            i32.add
            local.get 3
            local.get 4
            i32.add
            local.tee 3
            i32.load
            i32.store16
            local.get 10
            local.get 14
            i32.add
            local.get 3
            local.get 4
            i32.add
            local.tee 3
            i32.load
            i32.store16
            local.get 10
            local.get 13
            i32.add
            local.get 3
            local.get 4
            i32.add
            local.tee 3
            i32.load
            i32.store16
            local.get 7
            i32.const 4
            i32.add
            local.set 7
            local.get 3
            local.get 4
            i32.add
            local.set 3
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 16
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 11
        if  ;; label = @3
          loop  ;; label = @4
            local.get 8
            local.get 7
            i32.const 1
            i32.shl
            i32.add
            local.get 3
            i32.load
            i32.store16
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            local.get 3
            local.get 4
            i32.add
            local.set 3
            local.get 12
            i32.const 1
            i32.add
            local.tee 12
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 9
        local.get 2
        i32.const 257
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 4
        call $fn_277
        local.set 3
        local.get 0
        i32.load offset=1060
        local.set 8
        br 1 (;@1;)
      end
      i32.const 0
      local.get 0
      i32.const 36
      i32.add
      local.get 9
      select
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store offset=32
    local.get 0
    local.get 2
    i32.store offset=1596
    local.get 0
    local.get 8
    i32.store offset=1592
    local.get 0
    local.get 2
    i32.store offset=1588
    local.get 0
    local.get 3
    i32.store offset=1584
    local.get 0
    i64.const 0
    i64.store offset=8
    local.get 0
    i64.const 0
    i64.store offset=1576 align=4
    local.get 0
    local.get 0
    i64.load offset=1592 align=4
    i64.store offset=24
    local.get 0
    local.get 0
    i64.load offset=1584 align=4
    i64.store offset=16
    i32.const 0
    local.set 3
    local.get 1
    local.get 0
    i32.const 24
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.const 8
    i32.add
    i32.const 0
    call $fn_924
    local.get 0
    i32.load offset=32
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=16
      i32.const 4
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 7
      local.get 2
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const -4
        i32.and
        local.set 7
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 4
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 8
          v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
          v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
          local.get 8
          v128.load64_zero align=4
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
          local.get 8
          i32.const 8
          i32.add
          v128.load64_zero align=4
          f64x2.promote_low_f32x4
          v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
          f64x2.add
          f64x2.floor
          local.tee 18
          f64x2.extract_lane 0
          f32.demote_f64
          f32x4.replace_lane 2
          local.get 18
          f64x2.extract_lane 1
          f32.demote_f64
          f32x4.replace_lane 3
          f32x4.pmin
          f32x4.pmax
          i32x4.trunc_sat_f32x4_s
          f32x4.convert_i32x4_s
          v128.store align=4
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 4
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        local.get 1
        f32.load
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
        f32.convert_i32_s
        f32.store
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 9
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 5
        local.get 4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        f32.load
        f32.const 0x1p+16 (;=65536;)
        f32.mul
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
        i32.store
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 36
    i32.add
    local.get 4
    i32.ne
    if  ;; label = @1
      local.get 4
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=1060
    local.tee 1
    local.get 0
    i32.const 1064
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1600
    i32.add
    global.set 0)
  ;; Function 8137
  ;; Public source: (anonymous namespace)::skhb_glyph_h_advance(hb_font_t*, void*, unsigned int, void*) | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  ;; Initial table slot: 4813
  (func $fn_8137 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 0
    i32.const 1
    i32.store offset=52
    local.get 0
    i32.const 1
    i32.store offset=44
    local.get 0
    local.get 2
    i32.store16 offset=62
    local.get 0
    i64.const 0
    i64.store offset=8
    local.get 0
    i64.const 0
    i64.store offset=32 align=4
    local.get 0
    local.get 0
    i32.const 62
    i32.add
    i32.store offset=48
    local.get 0
    local.get 0
    i64.load offset=48 align=4
    i64.store offset=24
    local.get 0
    local.get 0
    i32.const 56
    i32.add
    i32.store offset=40
    local.get 0
    local.get 0
    i64.load offset=40 align=4
    i64.store offset=16
    local.get 1
    local.get 0
    i32.const 24
    i32.add
    local.get 0
    i32.const 16
    i32.add
    local.get 0
    i32.const 8
    i32.add
    i32.const 0
    call $fn_924
    local.get 0
    f32.load offset=56
    local.set 4
    local.get 1
    i32.load8_u offset=16
    i32.const 4
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 4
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
      f32.convert_i32_s
      local.set 4
    end
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 4
    f32.const 0x1p+16 (;=65536;)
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
    i32.trunc_sat_f32_s)
  ;; Function 8138
  ;; Public source: (anonymous namespace)::skhb_nominal_glyphs(hb_font_t*, void*, unsigned int, unsigned int const*, unsigned int, unsigned int*, unsigned int, void*) | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  ;; Initial table slot: 4812
  (func $fn_8138 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 1568
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 257
          i32.ge_u
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.const 4
            call $fn_277
            local.tee 8
            i32.store offset=540
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.const 544
          i32.add
          i32.const 0
          local.get 2
          select
          local.tee 8
          i32.store offset=540
          local.get 2
          br_if 0 (;@3;)
          i32.const 1
          local.set 7
          br 1 (;@2;)
        end
        local.get 2
        i32.const 3
        i32.and
        local.set 10
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.sub
          i32.const 3
          i32.lt_u
          if  ;; label = @4
            i32.const 0
            local.set 7
            br 1 (;@3;)
          end
          local.get 8
          i32.const 12
          i32.add
          local.set 13
          local.get 8
          i32.const 8
          i32.add
          local.set 14
          local.get 8
          i32.const 4
          i32.add
          local.set 15
          local.get 2
          i32.const -4
          i32.and
          local.set 16
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 8
            local.get 7
            i32.const 2
            i32.shl
            local.tee 9
            i32.add
            local.get 3
            i32.load
            i32.store
            local.get 9
            local.get 15
            i32.add
            local.get 3
            local.get 4
            i32.add
            local.tee 3
            i32.load
            i32.store
            local.get 9
            local.get 14
            i32.add
            local.get 3
            local.get 4
            i32.add
            local.tee 3
            i32.load
            i32.store
            local.get 9
            local.get 13
            i32.add
            local.get 3
            local.get 4
            i32.add
            local.tee 3
            i32.load
            i32.store
            local.get 7
            i32.const 4
            i32.add
            local.set 7
            local.get 3
            local.get 4
            i32.add
            local.set 3
            local.get 12
            i32.const 4
            i32.add
            local.tee 12
            local.get 16
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        if  ;; label = @3
          loop  ;; label = @4
            local.get 8
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.get 3
            i32.load
            i32.store
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            local.get 3
            local.get 4
            i32.add
            local.set 3
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 7
        local.get 2
        i32.const 257
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        call $fn_277
        local.set 3
        local.get 0
        i32.load offset=540
        local.set 8
        br 1 (;@1;)
      end
      i32.const 0
      local.get 0
      i32.const 28
      i32.add
      local.get 7
      select
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    local.get 3
    i32.store offset=24
    local.get 0
    local.get 2
    i32.store offset=20
    local.get 0
    local.get 0
    i64.load offset=16 align=4
    i64.store offset=8
    local.get 1
    local.get 8
    local.get 2
    i32.const 2
    i32.shl
    i32.const 2
    local.get 0
    i32.const 8
    i32.add
    call $fn_1128
    drop
    i32.const 0
    local.set 3
    local.get 0
    i32.load offset=24
    local.set 1
    block  ;; label = @1
      local.get 7
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        local.get 4
        i32.store
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 2
      local.set 3
    end
    local.get 0
    i32.const 28
    i32.add
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=540
    local.tee 1
    local.get 0
    i32.const 544
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1568
    i32.add
    global.set 0
    local.get 3)
  ;; Function 8139
  ;; Public source: portable::srcin(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 266
  (func $fn_8139 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 11
    f32x4.mul
    local.get 5
    local.get 11
    f32x4.mul
    local.get 6
    local.get 11
    f32x4.mul
    local.get 7
    local.get 11
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8140
  ;; Initial table slot: 4811
  (func $fn_8140 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 3
    local.get 1
    local.get 2
    call $fn_1041
    local.tee 0
    i32.store
    local.get 0
    i32.const 0
    i32.ne)
  ;; Function 8141
  ;; Initial table slot: 4809
  (func $fn_8141 (type 0) (param i32)
    (local i32)
    local.get 0
    if  ;; label = @1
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
      call $free
    end)
  ;; Function 8142
  ;; Initial table slot: 4807
  (func $fn_8142 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 12
    i32.add
    local.get 2
    local.get 1
    local.get 2
    i32.load
    i32.load offset=124
    call_indirect (type 4)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.load offset=12
      local.get 1
      i32.load offset=16
      i32.const 1
      local.get 1
      i32.const 4810
      call $fn_953
      local.set 1
      local.get 0
      i32.load offset=12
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
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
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
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8143
  ;; Public source: (anonymous namespace)::ShaperHarfBuzz::shape(SkSpan<char const, 4294967295ul>, SkShaper::FontRunIterator&, SkShaper::BiDiRunIterator&, SkShaper::ScriptRunIterator&, SkShaper::LanguageRunIterator&, SkSpan<SkShaper::Feature const, 4294967295ul>, SkShaper::Options const&, SkShaper::RunHandler*) const | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  ;; Initial table slot: 4821
  (func $fn_8143 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=12
    local.get 9
    i64.const 0
    i64.store offset=4 align=4
    local.get 9
    i32.const 8
    i32.store
    local.get 9
    local.get 2
    i64.extend_i32_u
    i64.const 12884901888
    i64.or
    call $fn_748
    local.get 9
    local.get 3
    i64.extend_i32_u
    i64.const 8589934592
    i64.or
    call $fn_748
    local.get 9
    local.get 4
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    call $fn_748
    local.get 9
    local.get 5
    i64.extend_i32_u
    call $fn_748
    local.get 0
    local.get 1
    i32.load
    local.get 1
    i32.load offset=4
    local.get 3
    local.get 5
    local.get 4
    local.get 2
    local.get 9
    local.get 6
    i32.load
    local.get 6
    i32.load offset=4
    local.get 7
    f32.load
    local.get 7
    f32.load offset=4
    local.get 8
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 87)
    local.get 9
    call $fn_264
    drop
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8144
  ;; Public source: (anonymous namespace)::ShaperHarfBuzz::shape(char const*, unsigned long, SkShaper::FontRunIterator&, SkShaper::BiDiRunIterator&, SkShaper::ScriptRunIterator&, SkShaper::LanguageRunIterator&, SkShaper::Feature const*, unsigned long, float, SkShaper::RunHandler*) const | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  ;; Initial table slot: 4820
  (func $fn_8144 (type 256) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    i32.const 0
    i32.store offset=12
    local.get 11
    i64.const 0
    i64.store offset=4 align=4
    local.get 11
    i32.const 8
    i32.store
    local.get 11
    local.get 3
    i64.extend_i32_u
    i64.const 12884901888
    i64.or
    call $fn_748
    local.get 11
    local.get 4
    i64.extend_i32_u
    i64.const 8589934592
    i64.or
    call $fn_748
    local.get 11
    local.get 5
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    call $fn_748
    local.get 11
    local.get 6
    i64.extend_i32_u
    call $fn_748
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    local.get 6
    local.get 5
    local.get 3
    local.get 11
    local.get 7
    local.get 8
    local.get 9
    f32.const 0x0p+0 (;=0;)
    local.get 10
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 87)
    local.get 11
    call $fn_264
    drop
    local.get 11
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8145
  ;; Public source: portable::srcatop(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 265
  (func $fn_8145 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.tee 12
    f32x4.mul
    local.get 4
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 9
    f32x4.mul
    local.get 5
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 10
    f32x4.mul
    local.get 6
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 11
    f32x4.mul
    local.get 7
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8146
  ;; Public source: (anonymous namespace)::ShaperHarfBuzz::shape(char const*, unsigned long, SkShaper::FontRunIterator&, SkShaper::BiDiRunIterator&, SkShaper::ScriptRunIterator&, SkShaper::LanguageRunIterator&, float, SkShaper::RunHandler*) const | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  ;; Initial table slot: 4819
  (func $fn_8146 (type 257) (param i32 i32 i32 i32 i32 i32 i32 f32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=12
    local.get 9
    i64.const 0
    i64.store offset=4 align=4
    local.get 9
    i32.const 8
    i32.store
    local.get 9
    local.get 3
    i64.extend_i32_u
    i64.const 12884901888
    i64.or
    call $fn_748
    local.get 9
    local.get 4
    i64.extend_i32_u
    i64.const 8589934592
    i64.or
    call $fn_748
    local.get 9
    local.get 5
    i64.extend_i32_u
    i64.const 4294967296
    i64.or
    call $fn_748
    local.get 9
    local.get 6
    i64.extend_i32_u
    call $fn_748
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    local.get 6
    local.get 5
    local.get 3
    local.get 9
    i32.const 0
    i32.const 0
    local.get 7
    f32.const 0x0p+0 (;=0;)
    local.get 8
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 87)
    local.get 9
    call $fn_264
    drop
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8147
  ;; Initial table slot: 4818
  (func $fn_8147 (type 258) (param i32 i32 i32 i32 i32 f32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 9
    if  ;; label = @1
      local.get 9
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 8
    local.get 9
    i32.store offset=12
    local.get 8
    i32.const 12
    i32.add
    local.get 1
    local.get 2
    local.get 4
    i32.const 1
    i32.xor
    call $fn_4598
    local.set 9
    block  ;; label = @1
      local.get 8
      i32.load offset=12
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
    local.get 9
    if  ;; label = @1
      local.get 2
      call $fn_4596
      local.tee 10
      if  ;; label = @2
        i32.const 20
        call $allocate_or_abort_207
        local.tee 4
        i32.const 1517976186
        i32.store offset=16
        local.get 4
        local.get 1
        local.get 2
        i32.add
        i32.store offset=12
        local.get 4
        local.get 1
        i32.store offset=8
        local.get 4
        local.get 1
        i32.store offset=4
        local.get 4
        i32.const 1826676
        i32.store
        local.get 0
        i32.load offset=8
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 8
        local.get 7
        i32.store offset=8
        local.get 1
        local.get 2
        local.get 3
        local.get 8
        i32.const 8
        i32.add
        call $fn_4597
        local.set 3
        block  ;; label = @3
          local.get 8
          i32.load offset=8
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
        local.get 3
        if  ;; label = @3
          local.get 8
          i32.const 16
          i32.add
          local.tee 7
          i32.const 0
          i32.store offset=12
          local.get 7
          i64.const 0
          i64.store offset=4 align=4
          local.get 7
          i32.const 8
          i32.store
          local.get 7
          local.get 3
          i64.extend_i32_u
          i64.const 12884901888
          i64.or
          call $fn_748
          local.get 7
          local.get 9
          i64.extend_i32_u
          i64.const 8589934592
          i64.or
          call $fn_748
          local.get 7
          local.get 4
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
          call $fn_748
          local.get 7
          local.get 10
          i64.extend_i32_u
          call $fn_748
          local.get 0
          local.get 1
          local.get 2
          local.get 9
          local.get 10
          local.get 4
          local.get 3
          local.get 7
          i32.const 0
          i32.const 0
          local.get 5
          f32.const 0x0p+0 (;=0;)
          local.get 6
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 87)
          local.get 7
          call $fn_264
          drop
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        local.get 4
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        local.get 10
        local.get 10
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 9
      local.get 9
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8148
  ;; Public source: __cxx_global_array_dtor.1 | modules/skshaper/src/SkShaper_harfbuzz.cpp (shared by several files) | match: exact
  ;; Initial table slot: 4804
  (func $fn_8148 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    i32.const 1859604
    i32.load
    local.tee 0
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.store offset=12
            br 1 (;@3;)
          end
          i32.const 1859604
          local.get 1
          i32.store
        end
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.store offset=8
            br 1 (;@3;)
          end
          i32.const 1859608
          local.get 2
          i32.store
        end
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 0
        i32.load offset=4
        local.set 1
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        local.get 1
        if  ;; label = @3
          local.get 1
          call $via_font_collection_clear_caches_951
        end
        local.get 0
        call $free
        i32.const 1859604
        i32.load
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    i32.const 1859600
    i32.load
    local.set 1
    i32.const 1859600
    i32.const 0
    i32.store
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 32
          i32.sub
          local.set 6
          local.get 0
          i32.const 24
          i32.sub
          local.set 7
          local.get 0
          i32.const 16
          i32.sub
          local.set 8
          local.get 0
          i32.const 8
          i32.sub
          local.set 9
          local.get 0
          local.get 2
          i32.const 1
          i32.add
          local.tee 10
          i32.const 1073741820
          i32.and
          local.tee 4
          i32.const 3
          i32.shl
          i32.sub
          local.set 0
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 11
            local.get 7
            local.get 3
            i32.sub
            local.tee 12
            local.get 8
            local.get 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 3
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
              local.get 3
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
              local.get 11
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 10
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 0
          i32.const 8
          i32.sub
          local.tee 0
          i32.load
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
          end
          local.get 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end)
  ;; Function 8149
  ;; Initial table slot: 4803
  (func $fn_8149 (type 0) (param i32)
    i32.const 1826584
    call $fn_339
    drop)
  ;; Function 8150
  ;; Public source: portable::dstover(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 264
  (func $fn_8150 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 11
    f32x4.sub
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 9
    local.get 5
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 10
    local.get 6
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 11
    local.get 7
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8151
  ;; Public source: SkShaper::TrivialLanguageRunIterator::currentLanguage() const | modules/skshaper/src/SkShaper.cpp (shared by several files) | match: exact
  ;; Initial table slot: 4802
  (func $fn_8151 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=12
    i32.const 8
    i32.add)
  ;; Function 8152
  ;; Public source: SkShaper::TrivialLanguageRunIterator::~TrivialLanguageRunIterator() | match: likely
  ;; Initial table slot: 4798
  (func $fn_8152 (type 0) (param i32)
    local.get 0
    i32.const 1826560
    i32.store
    local.get 0
    i32.const 12
    i32.add
    call $fn_209
    drop
    local.get 0
    call $free)
  ;; Function 8153
  ;; Public source: SkShaper::TrivialLanguageRunIterator::~TrivialLanguageRunIterator() | modules/skshaper/src/SkShaper.cpp (shared by several files) | match: exact
  ;; Initial table slot: 4797
  (func $fn_8153 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1826560
    i32.store
    local.get 0
    i32.const 12
    i32.add
    call $fn_209
    drop
    local.get 0)
  ;; Function 8154
  ;; Initial table slot: 4796
  (func $fn_8154 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=60)
  ;; Function 8155
  ;; Initial table slot: 4793
  (func $fn_8155 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 20
      i32.add
      local.tee 6
      i32.const 65533
      local.get 0
      i32.const 4
      i32.add
      local.tee 7
      local.get 0
      i32.load offset=12
      call $fn_573
      local.tee 3
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 4
      call $fn_1041
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.store offset=60
        br 1 (;@1;)
      end
      local.get 0
      i32.const 40
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        call $fn_1041
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.store offset=60
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=72
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        local.set 1
        local.get 0
        i32.load offset=72
        i32.const 0
        i32.ne
      else
        i32.const 0
      end
      local.set 5
      local.get 2
      local.get 1
      i32.store offset=12
      local.get 2
      i32.const 8
      i32.add
      local.get 0
      i32.load offset=16
      local.tee 1
      local.get 0
      i32.load offset=64
      local.get 0
      i32.const 68
      i32.add
      local.get 2
      i32.const 12
      i32.add
      local.get 5
      local.get 4
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 13)
      local.get 2
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 2
        i32.const 4
        i32.add
        call $via_font_set_typeface_1537
        block  ;; label = @3
          local.get 2
          i32.load offset=4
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
        local.get 3
        i32.store offset=60
        local.get 2
        i32.load offset=8
        local.tee 1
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
      local.get 6
      i32.store offset=60
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 68
      i32.add
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          i32.const 65533
          local.get 7
          local.get 1
          call $fn_573
          local.tee 1
          local.get 1
          i32.const 0
          i32.lt_s
          select
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.load offset=60
            local.tee 1
            i32.load
            local.get 0
            i32.load offset=20
            i32.ne
            if (result i32)  ;; label = @5
              local.get 6
              local.get 4
              call $fn_1041
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=60
            else
              local.get 1
            end
            local.get 4
            call $fn_1041
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 0
              i32.load offset=72
              local.tee 1
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 1
                i32.const 0
                br 1 (;@5;)
              end
              local.get 1
              local.get 1
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              local.set 1
              local.get 0
              i32.load offset=72
              i32.const 0
              i32.ne
            end
            local.set 8
            local.get 2
            local.get 1
            i32.store offset=12
            local.get 2
            i32.const 8
            i32.add
            local.get 0
            i32.load offset=16
            local.tee 1
            local.get 0
            i32.load offset=64
            local.get 5
            local.get 2
            i32.const 12
            i32.add
            local.get 8
            local.get 4
            local.get 1
            i32.load
            i32.load offset=32
            call_indirect (type 13)
            local.get 2
            i32.load offset=8
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 3
            i32.store
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=4
          local.tee 3
          local.get 0
          i32.load offset=12
          local.tee 1
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 7
      local.get 3
      i32.store
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8156
  ;; Initial table slot: 4792
  (func $fn_8156 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=40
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
      i32.load offset=20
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
    local.get 0
    call $free)
  ;; Function 8157
  ;; Initial table slot: 4791
  (func $fn_8157 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=40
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
      i32.load offset=20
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
    local.get 0)
  ;; Function 8158
  ;; Initial table slot: 4790
  (func $fn_8158 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=9)
  ;; Function 8159
  ;; Public source: portable::dstout(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 263
  (func $fn_8159 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.tee 4
    f32x4.mul
    local.get 4
    local.get 9
    f32x4.mul
    local.get 4
    local.get 10
    f32x4.mul
    local.get 4
    local.get 11
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8160
  ;; Initial table slot: 4782
  (func $fn_8160 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=24)
  ;; Function 8161
  ;; Initial table slot: 4781
  (func $fn_8161 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    i32.eq)
  ;; Function 8162
  ;; Initial table slot: 4780
  (func $fn_8162 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    i32.sub)
  ;; Function 8163
  ;; Initial table slot: 4779
  (func $fn_8163 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    local.set 2
    local.get 0
    local.get 0
    i32.load offset=4
    local.tee 1
    local.get 0
    i32.load offset=20
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 3)
    i32.store8 offset=24
    local.get 0
    i32.const 65533
    local.get 0
    i32.const 8
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=16
    call $fn_573
    local.tee 1
    local.get 1
    i32.const 0
    i32.lt_s
    select
    i32.const 0
    call $fn_1071
    local.get 0
    i32.load offset=20
    i32.add
    local.tee 1
    i32.store offset=20
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.ge_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 4
        local.get 1
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        local.get 0
        i32.load8_u offset=24
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.const 65533
        local.get 3
        local.get 0
        i32.load offset=16
        call $fn_573
        local.tee 1
        local.get 1
        i32.const 0
        i32.lt_s
        select
        i32.const 0
        call $fn_1071
        local.get 0
        i32.load offset=20
        i32.add
        local.tee 1
        i32.store offset=20
        local.get 1
        local.get 2
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8164
  ;; Public source: SkUnicodeBidiRunIterator::~SkUnicodeBidiRunIterator() | match: likely
  ;; Initial table slot: 4778
  (func $fn_8164 (type 0) (param i32)
    (local i32)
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 8165
  ;; Public source: portable::dstin(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 262
  (func $fn_8165 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 7
    local.get 8
    f32x4.mul
    local.get 7
    local.get 9
    f32x4.mul
    local.get 7
    local.get 10
    f32x4.mul
    local.get 7
    local.get 11
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8166
  ;; Public source: SkUnicodeBidiRunIterator::~SkUnicodeBidiRunIterator() | modules/skshaper/src/SkShaper_skunicode.cpp | match: exact
  ;; Initial table slot: 4777
  (func $fn_8166 (type 1) (param i32) (result i32)
    (local i32)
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 8167
  ;; Public source: portable::dstatop(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 261
  (func $fn_8167 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 7
    local.get 8
    f32x4.mul
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 11
    f32x4.sub
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 7
    local.get 9
    f32x4.mul
    local.get 5
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 7
    local.get 10
    f32x4.mul
    local.get 6
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 7
    local.get 11
    f32x4.mul
    local.get 7
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8168
  ;; Public source: portable::lerp_native(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 260
  (func $fn_8168 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    local.get 4
    local.get 8
    f32x4.sub
    local.get 0
    i32.load offset=4
    v128.load align=1
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 9
    local.get 5
    local.get 9
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 10
    local.get 6
    local.get 10
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 11
    local.get 7
    local.get 11
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8169
  ;; Initial table slot: 4773
  (func $fn_8169 (type 5) (param i32 i32 i32) (result i32)
    i32.const 1517976186)
  ;; Function 8170
  ;; Initial table slot: 4771
  (func $fn_8170 (type 5) (param i32 i32 i32) (result i32)
    i32.const 7)
  ;; Function 8171
  ;; Public source: portable::lerp_1_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 259
  (func $fn_8171 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    local.get 4
    local.get 8
    f32x4.sub
    local.get 0
    i32.load offset=4
    v128.load32_splat
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 9
    local.get 5
    local.get 9
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 10
    local.get 6
    local.get 10
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 11
    local.get 7
    local.get 11
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8172
  ;; Initial table slot: 4767
  (func $fn_8172 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      i32.const 810691
      local.get 0
      i32.load offset=12 align=1
      local.tee 3
      i32.const 24
      i32.shl
      local.get 3
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 3
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 3
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.const 16
      i32.add
      local.set 6
      local.get 3
      i32.const 1
      i32.sub
      local.set 0
      i32.const 0
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 0
          local.get 3
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 4
          i32.const 12
          i32.mul
          i32.add
          local.tee 7
          i32.load align=1
          local.tee 5
          i32.const 24
          i32.shl
          local.get 5
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 5
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 5
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          local.get 1
          i32.le_u
          if  ;; label = @4
            local.get 7
            i32.load offset=4 align=1
            local.tee 3
            i32.const 24
            i32.shl
            local.get 3
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 3
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 3
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            local.get 1
            i32.lt_u
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.add
              local.set 3
              br 2 (;@3;)
            end
            local.get 6
            local.get 4
            i32.const 12
            i32.mul
            i32.add
            br 3 (;@1;)
          end
          local.get 4
          i32.const 1
          i32.sub
          local.set 0
        end
        local.get 0
        local.get 3
        i32.ge_s
        br_if 0 (;@2;)
      end
      i32.const 810691
    end
    local.set 0
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load align=1
      local.tee 4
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
      local.tee 5
      local.get 0
      i32.load offset=4 align=1
      local.tee 4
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
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.sub
      local.get 0
      i32.load offset=8 align=1
      local.tee 0
      i32.const 24
      i32.shl
      local.get 0
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 0
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 0
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.add
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.store
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 8173
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_ascii<OT::CmapSubtable>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4766
  (func $fn_8173 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 127
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_1093
    else
      i32.const 0
    end)
  ;; Function 8174
  ;; Public source: portable::lerp_565(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 258
  (func $fn_8174 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    local.get 4
    local.get 8
    f32x4.sub
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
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
    v128.load16x4_u align=1
    local.tee 4
    v128.const i32x4 0x0000f800 0x0000f800 0x0000f800 0x0000f800
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x37842108 0x37842108 0x37842108 0x37842108
    f32x4.mul
    local.tee 12
    f32x4.mul
    f32x4.add
    local.get 9
    local.get 5
    local.get 9
    f32x4.sub
    local.get 4
    v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a020821 0x3a020821 0x3a020821 0x3a020821
    f32x4.mul
    local.tee 5
    f32x4.mul
    f32x4.add
    local.get 10
    local.get 6
    local.get 10
    f32x4.sub
    local.get 4
    v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3d042108 0x3d042108 0x3d042108 0x3d042108
    f32x4.mul
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 11
    local.get 7
    local.get 11
    f32x4.sub
    local.get 4
    local.get 5
    f32x4.pmin
    local.get 12
    f32x4.pmin
    local.get 4
    local.get 5
    f32x4.pmax
    local.get 12
    f32x4.pmax
    local.get 7
    local.get 11
    f32x4.lt
    v128.bitselect
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8175
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_ascii<OT::CmapSubtableFormat4::accelerator_t>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4765
  (func $fn_8175 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 127
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_1094
    else
      i32.const 0
    end)
  ;; Function 8176
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_macroman<OT::CmapSubtable>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4764
  (func $fn_8176 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 127
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.const 127
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      call $fn_1093
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      return
    end
    local.get 1
    i32.const 65535
    i32.and
    local.set 1
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 3
          local.get 4
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 5
          i32.const 2
          i32.shl
          local.tee 6
          i32.const 809520
          i32.add
          i32.load16_u
          local.tee 7
          i32.lt_u
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.sub
            local.set 3
            br 1 (;@3;)
          end
          local.get 1
          local.get 7
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          i32.const 1
          i32.add
          local.set 4
        end
        local.get 3
        local.get 4
        i32.ge_s
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 6
    i32.const 809522
    i32.add
    i32.load8_u
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_1093)
  ;; Function 8177
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_macroman<OT::CmapSubtableFormat4::accelerator_t>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4763
  (func $fn_8177 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 127
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.const 127
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      call $fn_1094
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      return
    end
    local.get 1
    i32.const 65535
    i32.and
    local.set 1
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.get 3
          local.get 4
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 5
          i32.const 2
          i32.shl
          local.tee 6
          i32.const 809520
          i32.add
          i32.load16_u
          local.tee 7
          i32.lt_u
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.sub
            local.set 3
            br 1 (;@3;)
          end
          local.get 1
          local.get 7
          i32.eq
          br_if 2 (;@1;)
          local.get 5
          i32.const 1
          i32.add
          local.set 4
        end
        local.get 3
        local.get 4
        i32.ge_s
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 6
    i32.const 809522
    i32.add
    i32.load8_u
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_1094)
  ;; Function 8178
  ;; Initial table slot: 4762
  (func $fn_8178 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    call $fn_1093)
  ;; Function 8179
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_symbol<OT::CmapSubtable, &_hb_arabic_pua_trad_map(unsigned int)>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4760
  (func $fn_8179 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 3
    local.get 0
    local.get 1
    local.get 2
    call $fn_1093
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 1
      call $fn_4609
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_1093
      else
        i32.const 1
      end
      local.get 1
      i32.const 0
      i32.ne
      i32.and
    end)
  ;; Function 8180
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_symbol<OT::CmapSubtableFormat4::accelerator_t, &_hb_arabic_pua_trad_map(unsigned int)>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4759
  (func $fn_8180 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 3
    local.get 0
    local.get 1
    local.get 2
    call $fn_1094
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 1
      call $fn_4609
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_1094
      else
        i32.const 1
      end
      local.get 1
      i32.const 0
      i32.ne
      i32.and
    end)
  ;; Function 8181
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_symbol<OT::CmapSubtable, &_hb_arabic_pua_simp_map(unsigned int)>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4758
  (func $fn_8181 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 3
    local.get 0
    local.get 1
    local.get 2
    call $fn_1093
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 1
      call $fn_4610
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_1093
      else
        i32.const 1
      end
      local.get 1
      i32.const 0
      i32.ne
      i32.and
    end)
  ;; Function 8182
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_symbol<OT::CmapSubtableFormat4::accelerator_t, &_hb_arabic_pua_simp_map(unsigned int)>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4757
  (func $fn_8182 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 3
    local.get 0
    local.get 1
    local.get 2
    call $fn_1094
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 1
      call $fn_4610
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_1094
      else
        i32.const 1
      end
      local.get 1
      i32.const 0
      i32.ne
      i32.and
    end)
  ;; Function 8183
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_symbol<OT::CmapSubtable, &OT::_hb_symbol_pua_map(unsigned int)>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4756
  (func $fn_8183 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 3
    local.get 0
    local.get 1
    local.get 2
    call $fn_1093
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 1
      i32.const 255
      i32.le_u
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        i32.const 61440
        i32.or
        local.get 2
        call $fn_1093
      else
        i32.const 1
      end
      local.get 1
      i32.const 256
      i32.lt_u
      i32.and
    end)
  ;; Function 8184
  ;; Public source: portable::lerp_u8(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 257
  (func $fn_8184 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    local.get 4
    local.get 8
    f32x4.sub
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
    v128.load32_zero align=1
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
    f32x4.mul
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 9
    local.get 5
    local.get 9
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 10
    local.get 6
    local.get 10
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 11
    local.get 7
    local.get 11
    f32x4.sub
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8185
  ;; Public source: bool OT::cmap::accelerator_t::get_glyph_from_symbol<OT::CmapSubtableFormat4::accelerator_t, &OT::_hb_symbol_pua_map(unsigned int)>(void const*, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: exact
  ;; Initial table slot: 4755
  (func $fn_8185 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 3
    local.get 0
    local.get 1
    local.get 2
    call $fn_1094
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 1
      i32.const 255
      i32.le_u
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        i32.const 61440
        i32.or
        local.get 2
        call $fn_1094
      else
        i32.const 1
      end
      local.get 1
      i32.const 256
      i32.lt_u
      i32.and
    end)
  ;; Function 8186
  ;; Public source: portable::scale_native(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 256
  (func $fn_8186 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load align=1
    local.tee 4
    f32x4.mul
    local.get 5
    local.get 4
    f32x4.mul
    local.get 6
    local.get 4
    f32x4.mul
    local.get 7
    local.get 4
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8187
  ;; Public source: portable::scale_1_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 255
  (func $fn_8187 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load32_splat
    local.tee 4
    f32x4.mul
    local.get 5
    local.get 4
    f32x4.mul
    local.get 6
    local.get 4
    f32x4.mul
    local.get 7
    local.get 4
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8188
  ;; Initial table slot: 4754
  (func $fn_8188 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 810032
    local.get 4
    i32.load
    local.tee 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    i32.const 4
    i32.lt_u
    select
    local.get 4
    i32.load16_u offset=4
    i32.const 0
    call $fn_4617
    local.tee 4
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
    local.set 5
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      local.get 1
      i32.sub
      local.tee 0
      i32.const 0
      local.get 0
      local.get 5
      i32.le_u
      select
      local.tee 0
      local.get 2
      i32.load
      local.tee 2
      local.get 0
      local.get 2
      i32.lt_u
      select
      local.tee 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.const 4
      i32.shl
      i32.add
      i32.const 12
      i32.add
      local.set 4
      local.get 0
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 3
        local.get 4
        i32.load align=1
        local.tee 1
        i32.const 24
        i32.shl
        local.get 1
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get 1
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 1
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        i32.store
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 0
        i32.const 1
        i32.sub
      else
        local.get 0
      end
      local.set 2
      local.get 0
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      i32.const 810032
      i32.load
      local.set 9
      local.get 2
      local.set 1
      loop  ;; label = @2
        local.get 4
        i32.load align=1
        local.tee 0
        i32.const 24
        i32.shl
        local.get 0
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get 0
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 0
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        local.set 6
        i32.const 4
        local.set 7
        i32.const 4
        local.set 8
        local.get 3
        local.set 0
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 1858944
          local.tee 0
          local.get 9
          i32.store
          i32.const 0
          local.set 8
        end
        local.get 0
        local.get 6
        i32.store
        local.get 4
        i32.load offset=16 align=1
        local.tee 0
        i32.const 24
        i32.shl
        local.get 0
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get 0
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 0
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        local.set 6
        local.get 3
        local.get 8
        i32.add
        local.tee 3
        local.set 0
        local.get 2
        i32.const 1
        i32.le_u
        if  ;; label = @3
          i32.const 1858944
          local.tee 0
          local.get 9
          i32.store
          i32.const 0
          local.set 7
        end
        local.get 0
        local.get 6
        i32.store
        local.get 2
        i32.const 2
        i32.sub
        local.tee 0
        i32.const 0
        local.get 0
        local.get 2
        i32.le_u
        select
        local.set 2
        local.get 4
        i32.const 32
        i32.add
        local.set 4
        local.get 3
        local.get 7
        i32.add
        local.set 3
        local.get 1
        i32.const 2
        i32.sub
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 5)
  ;; Function 8189
  ;; Initial table slot: 4753
  (func $fn_8189 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load
    local.set 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.atomic.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        br 1 (;@1;)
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
      local.get 1
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 1
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      local.set 7
      i32.const 810032
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      i32.const 4
      i32.lt_u
      select
      local.get 2
      i32.load16_u offset=4
      local.get 3
      i32.const 12
      i32.add
      call $fn_4617
      local.tee 0
      i32.const 12
      i32.add
      local.set 4
      local.get 2
      i32.load
      local.get 3
      i32.load offset=12
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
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
          local.tee 5
          i32.const 15
          i32.le_u
          if  ;; label = @4
            i32.const 810032
            local.get 0
            i32.eqz
            br_if 2 (;@2;)
            drop
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 7
              local.get 4
              local.get 0
              i32.const 4
              i32.shl
              i32.add
              i32.load align=1
              i32.eq
              br_if 2 (;@3;)
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 810032
            br 2 (;@2;)
          end
          i32.const 810032
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 5
          i32.const 1
          i32.sub
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 6
              local.get 8
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 0
              i32.const 4
              i32.shl
              i32.add
              i32.load align=1
              local.tee 2
              i32.const 24
              i32.shl
              local.get 2
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 2
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 2
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              local.get 1
              i32.gt_u
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.sub
                local.set 6
                br 1 (;@5;)
              end
              local.get 2
              local.get 7
              i32.eq
              br_if 2 (;@3;)
              local.get 0
              i32.const 1
              i32.add
              local.set 8
            end
            local.get 6
            local.get 8
            i32.ge_s
            br_if 0 (;@4;)
          end
          i32.const 810032
          br 1 (;@2;)
        end
        i32.const 810032
        local.get 0
        local.get 5
        i32.ge_u
        br_if 0 (;@2;)
        drop
        local.get 4
        local.get 0
        i32.const 4
        i32.shl
        i32.add
      end
      local.tee 1
      i32.load offset=8 align=1
      local.tee 0
      i32.const 24
      i32.shl
      local.get 0
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 0
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 0
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.add
      local.get 1
      i32.load offset=12 align=1
      local.tee 0
      i32.const 24
      i32.shl
      local.get 0
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 0
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 0
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      call $fn_1698
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8190
  ;; Initial table slot: 4752
  (func $fn_8190 (type 0) (param i32)
    local.get 0
    i32.load
    call $via_font_collection_clear_caches_210
    local.get 0
    call $free)
  ;; Function 8191
  ;; Public source: portable::scale_565(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 254
  (func $fn_8191 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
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
    v128.load16x4_u align=1
    local.tee 4
    v128.const i32x4 0x0000f800 0x0000f800 0x0000f800 0x0000f800
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x37842108 0x37842108 0x37842108 0x37842108
    f32x4.mul
    local.tee 12
    f32x4.mul
    local.get 5
    local.get 4
    v128.const i32x4 0x000007e0 0x000007e0 0x000007e0 0x000007e0
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a020821 0x3a020821 0x3a020821 0x3a020821
    f32x4.mul
    local.tee 5
    f32x4.mul
    local.get 6
    local.get 4
    v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3d042108 0x3d042108 0x3d042108 0x3d042108
    f32x4.mul
    local.tee 4
    f32x4.mul
    local.get 7
    local.get 4
    local.get 5
    f32x4.pmin
    local.get 12
    f32x4.pmin
    local.get 4
    local.get 5
    f32x4.pmax
    local.get 12
    f32x4.pmax
    local.get 7
    local.get 11
    f32x4.lt
    v128.bitselect
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8192
  ;; Initial table slot: 4750
  (func $fn_8192 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load align=1
    local.tee 0
    i32.const 24
    i32.shl
    local.get 0
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 0
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    local.tee 2
    local.get 1
    i32.load align=1
    local.tee 0
    i32.const 24
    i32.shl
    local.get 0
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 0
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    local.tee 0
    i32.gt_u
    local.get 0
    local.get 2
    i32.gt_u
    i32.sub)
  ;; Function 8193
  ;; Public source: compare_entries(void const*, void const*) | third_party/externals/harfbuzz/src/hb-face-builder.cc | match: exact
  ;; Initial table slot: 4749
  (func $fn_8193 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 1
      i32.load offset=8
      local.tee 3
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.load offset=16
      local.tee 2
      local.get 1
      i32.load offset=4
      i32.load offset=16
      local.tee 3
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 0
      local.get 1
      i32.load
      local.tee 1
      i32.gt_u
      local.get 0
      local.get 1
      i32.lt_u
      i32.sub
      return
    end
    i32.const -1
    i32.const 1
    local.get 2
    local.get 3
    i32.lt_u
    select)
  ;; Function 8194
  ;; Initial table slot: 4748
  (func $fn_8194 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 4
    i32.load offset=16
    local.set 11
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 11
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store
        local.get 11
        return
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=24
        i32.const 1
        i32.add
        local.tee 6
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=32
        local.set 4
        block  ;; label = @3
          loop  ;; label = @4
            local.get 4
            i32.load8_u offset=4
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 16
            i32.add
            local.set 4
            local.get 6
            i32.const 1
            i32.sub
            local.tee 6
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        i32.const 810032
        i32.load
        local.set 12
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 10
          i32.const 1
          i32.add
          local.set 5
          local.get 4
          i32.load
          local.set 13
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 10
                i32.gt_s
                br_if 0 (;@6;)
                local.get 0
                i32.const 0
                i32.lt_s
                if (result i32)  ;; label = @7
                  local.get 0
                else
                  local.get 0
                  local.set 7
                  local.get 0
                  local.get 5
                  i32.ge_u
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    local.get 5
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
                    i32.const 1073741824
                    i32.ge_u
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 0
                      if (result i32)  ;; label = @10
                        local.get 8
                      else
                        local.get 8
                        br_if 1 (;@9;)
                        i32.const 0
                      end
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $fn_229
                      local.tee 9
                      br_if 4 (;@5;)
                      br 1 (;@8;)
                    end
                    local.get 7
                    i32.const 2
                    i32.shl
                    call $malloc
                    local.tee 9
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    i32.const 2
                    i32.shl
                    local.tee 0
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 0
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 9
                    local.get 8
                    local.get 0
                    memory.copy
                    br 3 (;@5;)
                  end
                  local.get 0
                  i32.const -1
                  i32.xor
                end
                local.set 7
                i32.const 1858944
                local.get 12
                i32.store
                local.get 8
                local.set 9
                local.get 10
                local.set 5
                br 2 (;@4;)
              end
              local.get 8
              local.set 9
              local.get 0
              local.set 7
            end
            local.get 9
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            local.get 13
            i32.store
          end
          block  ;; label = @4
            loop  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.load8_u offset=20
              local.get 4
              i32.const 16
              i32.add
              local.set 4
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
            end
            local.get 9
            local.set 8
            local.get 5
            local.set 10
            local.get 7
            local.set 0
            br 1 (;@3;)
          end
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 5
          br 1 (;@2;)
        end
        local.get 9
        local.get 5
        i32.const 4
        i32.const 4751
        call $fn_2365
      end
      local.get 2
      local.get 5
      local.get 1
      i32.sub
      local.tee 0
      i32.const 0
      local.get 0
      local.get 5
      i32.le_u
      select
      local.tee 0
      local.get 2
      i32.load
      local.tee 2
      local.get 0
      local.get 2
      i32.lt_u
      select
      local.tee 0
      i32.store
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 6
        local.get 0
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 3
          local.get 6
          i32.load
          i32.store
          local.get 6
          i32.const 4
          i32.add
          local.set 6
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          local.get 0
          i32.const 1
          i32.sub
        else
          local.get 0
        end
        local.set 4
        local.get 0
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        i32.const 810032
        i32.load
        local.set 1
        local.get 4
        local.set 0
        loop  ;; label = @3
          local.get 6
          i32.load
          local.set 10
          i32.const 4
          local.set 8
          i32.const 4
          local.set 2
          local.get 3
          local.set 5
          local.get 4
          i32.eqz
          if  ;; label = @4
            i32.const 1858944
            local.tee 5
            local.get 1
            i32.store
            i32.const 0
            local.set 2
          end
          local.get 5
          local.get 10
          i32.store
          local.get 6
          i32.load offset=4
          local.set 5
          local.get 2
          local.get 3
          i32.add
          local.tee 2
          local.set 3
          local.get 4
          i32.const 1
          i32.le_u
          if  ;; label = @4
            i32.const 1858944
            local.tee 3
            local.get 1
            i32.store
            i32.const 0
            local.set 8
          end
          local.get 3
          local.get 5
          i32.store
          local.get 4
          i32.const 2
          i32.sub
          local.tee 3
          i32.const 0
          local.get 3
          local.get 4
          i32.le_u
          select
          local.set 4
          local.get 6
          i32.const 8
          i32.add
          local.set 6
          local.get 2
          local.get 8
          i32.add
          local.set 3
          local.get 0
          i32.const 2
          i32.sub
          local.tee 0
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 1
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 9
      call $free
    end
    local.get 11)
  ;; Function 8195
  ;; Public source: portable::scale_u8(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 253
  (func $fn_8195 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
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
    v128.load32_zero align=1
    i16x8.extend_low_i8x16_u
    i32x4.extend_low_i16x8_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3b808081 0x3b808081 0x3b808081 0x3b808081
    f32x4.mul
    local.tee 4
    f32x4.mul
    local.get 5
    local.get 4
    f32x4.mul
    local.get 6
    local.get 4
    f32x4.mul
    local.get 7
    local.get 4
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8196
  ;; Initial table slot: 4747
  (func $fn_8196 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      i32.const 1
      i32.add
      local.tee 2
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.set 1
      loop  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 16
          i32.add
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 1
      local.get 2
      i32.const 4
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 1
        local.set 3
        local.get 2
        i32.eqz
        if  ;; label = @3
          i32.const 1858944
          local.tee 3
          i32.const 810032
          v128.load
          v128.store
        end
        local.get 3
        i32.load offset=8
        call $via_font_collection_clear_caches_210
        local.get 1
        local.get 2
        i32.const 4
        i32.shl
        i32.add
        local.set 5
        local.get 1
        local.set 3
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load8_u offset=20
              local.get 3
              i32.const 16
              i32.add
              local.tee 1
              local.set 3
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 5
          local.set 1
          i32.const 0
          local.set 2
        end
        local.get 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        br_if 0 (;@2;)
      end
    end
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
    call $free)
  ;; Function 8197
  ;; Initial table slot: 4746
  (func $fn_8197 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          i32.const 4
          i32.shl
          i32.const 12
          i32.or
          local.set 14
          local.get 2
          i32.load offset=24
          i32.const 1
          i32.add
          local.tee 1
          i32.const 2
          i32.lt_u
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=32
          local.set 5
          loop  ;; label = @4
            local.get 5
            i32.load8_u offset=4
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.const 16
              i32.add
              local.set 5
              local.get 1
              i32.const 1
              i32.sub
              local.tee 1
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 5
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 5
            local.set 6
            local.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 1858944
              local.tee 6
              i32.const 810032
              v128.load
              v128.store
            end
            local.get 5
            local.get 1
            i32.const 4
            i32.shl
            i32.add
            local.set 0
            local.get 14
            local.get 6
            i32.load offset=8
            i32.load offset=16
            i32.const 1
            i32.sub
            i32.const 3
            i32.or
            i32.add
            i32.const 1
            i32.add
            local.set 14
            local.get 5
            local.set 6
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load8_u offset=20
                  local.get 6
                  i32.const 16
                  i32.add
                  local.tee 5
                  local.set 6
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 0
              local.set 5
              i32.const 0
              local.set 1
            end
            local.get 4
            local.get 5
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 810032
            local.get 2
            i32.load offset=32
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 810032
            local.get 5
            local.get 1
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 2
            i32.load offset=28
            i32.rem_u
            local.tee 6
            i32.const 4
            i32.shl
            i32.add
            local.tee 4
            i32.load offset=4
            local.tee 0
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              local.get 1
              local.get 4
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.load offset=24
                local.set 2
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 5
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 6
                  i32.add
                  local.get 2
                  i32.and
                  local.tee 6
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 7
                  i32.load offset=4
                  local.tee 0
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 7
                  i32.load
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 6
              i32.const 4
              i32.shl
              i32.add
              i32.const 8
              i32.add
              i32.const 810032
              local.get 0
              i32.const 1
              i32.and
              select
              br 1 (;@4;)
            end
            i32.const 810032
          end
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.atomic.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 14
      call $malloc
      local.tee 13
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=44 align=4
      local.get 3
      local.get 13
      i32.store
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=28 align=4
      local.get 3
      local.get 13
      local.get 14
      i32.add
      local.tee 0
      i32.store offset=12
      local.get 3
      i32.const 1
      i32.atomic.store offset=60
      local.get 3
      i32.const 1
      i32.atomic.store8 offset=64
      local.get 3
      i32.const 0
      i32.atomic.store offset=68
      local.get 3
      i64.const 0
      i64.store offset=88 align=2
      local.get 3
      i32.const 1
      i32.store8 offset=72
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=74 align=2
      local.get 3
      i32.const 0
      i32.store offset=24
      local.get 3
      i64.const 0
      i64.store offset=16 align=4
      local.get 3
      local.get 0
      i32.store offset=8
      local.get 3
      local.get 13
      i32.store offset=4
      local.get 3
      call $fn_310
      block  ;; label = @2
        local.get 3
        i32.load offset=52
        local.tee 1
        local.get 3
        i32.load offset=48
        local.tee 4
        i32.ge_s
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
              local.tee 0
              local.get 4
              i32.le_u
              br_if 1 (;@4;)
              local.get 4
              local.set 5
              loop  ;; label = @6
                local.get 0
                local.get 5
                local.get 5
                i32.const 1
                i32.shr_u
                i32.add
                i32.const 8
                i32.add
                local.tee 5
                i32.gt_u
                br_if 0 (;@6;)
              end
              local.get 5
              i32.const 1073741823
              i32.le_u
              if  ;; label = @6
                local.get 3
                i32.load offset=56
                local.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      if (result i32)  ;; label = @10
                        local.get 0
                      else
                        local.get 0
                        br_if 1 (;@9;)
                        i32.const 0
                      end
                      local.get 5
                      i32.const 2
                      i32.shl
                      call $fn_229
                      local.tee 1
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.const 2
                    i32.shl
                    call $malloc
                    local.tee 1
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 3
                    i32.load offset=52
                    i32.const 2
                    i32.shl
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 3
                    i32.load offset=56
                    local.get 0
                    memory.copy
                  end
                  local.get 3
                  local.get 5
                  i32.store offset=48
                  local.get 3
                  local.get 1
                  i32.store offset=56
                  br 3 (;@4;)
                end
                local.get 5
                local.get 3
                i32.load offset=48
                local.tee 4
                i32.le_u
                br_if 2 (;@4;)
              end
              local.get 3
              local.get 4
              i32.const -1
              i32.xor
              i32.store offset=48
            end
            i32.const 1858944
            i32.const 810032
            i32.load
            i32.store
            br 2 (;@2;)
          end
          local.get 3
          i32.load offset=52
          local.set 1
        end
        local.get 3
        local.get 1
        i32.const 1
        i32.add
        i32.store offset=52
        local.get 3
        i32.load offset=56
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.const 0
        i32.store
      end
      local.get 3
      i32.const 1
      i32.atomic.store offset=60
      local.get 3
      i32.const 1
      i32.atomic.store8 offset=64
      local.get 3
      i32.const 0
      i32.atomic.store offset=68
      local.get 3
      i32.const 1
      i32.store8 offset=72
      local.get 3
      i64.const 0
      i64.store offset=88 align=2
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=74 align=2
      block  ;; label = @2
        local.get 3
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=12
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.store offset=24
      end
      local.get 3
      call $fn_239
      local.set 10
      block  ;; label = @2
        local.get 2
        i32.load offset=32
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=24
          local.set 6
          i32.const 65536
          local.set 8
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=24
        local.set 6
        block  ;; label = @3
          local.get 1
          i32.const 194747424
          local.get 2
          i32.load offset=28
          local.tee 0
          i32.rem_u
          local.tee 4
          i32.const 4
          i32.shl
          i32.add
          local.tee 5
          i32.load offset=4
          local.tee 2
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load
          i32.const 1128678944
          i32.ne
          if  ;; label = @4
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 1
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 4
              i32.add
              local.get 6
              i32.and
              local.tee 4
              i32.const 4
              i32.shl
              i32.add
              local.tee 7
              i32.load offset=4
              local.tee 2
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 7
              i32.load
              i32.const 1128678944
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.const 1330926671
          local.set 8
          local.get 2
          i32.const 1
          i32.and
          br_if 1 (;@2;)
        end
        i32.const 65536
        local.set 8
        local.get 1
        i32.const 729950866
        local.get 0
        i32.rem_u
        local.tee 4
        i32.const 4
        i32.shl
        i32.add
        local.tee 2
        i32.load offset=4
        local.tee 0
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        i32.const 1128678962
        i32.ne
        if  ;; label = @3
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 1
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.add
            local.get 6
            i32.and
            local.tee 4
            i32.const 4
            i32.shl
            i32.add
            local.tee 2
            i32.load offset=4
            local.tee 0
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i32.load
            i32.const 1128678962
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 1330926671
        i32.const 65536
        local.get 0
        i32.const 1
        i32.and
        select
        local.set 8
      end
      i32.const 0
      local.set 7
      i32.const 0
      local.set 5
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 1
              i32.load8_u offset=4
              i32.const 1
              i32.and
              if  ;; label = @6
                i32.const 0
                local.set 0
                i32.const 0
                local.set 2
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 5
                  local.get 1
                  i64.load offset=8 align=4
                  local.set 25
                  local.get 1
                  i32.load
                  local.set 12
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 4
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 0
                        i32.lt_s
                        if (result i32)  ;; label = @11
                          local.get 4
                        else
                          local.get 4
                          local.set 11
                          local.get 4
                          local.get 5
                          i32.ge_u
                          br_if 1 (;@10;)
                          loop  ;; label = @12
                            local.get 5
                            local.get 11
                            local.get 11
                            i32.const 1
                            i32.shr_u
                            i32.add
                            i32.const 8
                            i32.add
                            local.tee 11
                            i32.gt_u
                            br_if 0 (;@12;)
                          end
                          block  ;; label = @12
                            local.get 11
                            i32.const 357913942
                            i32.ge_u
                            br_if 0 (;@12;)
                            block  ;; label = @13
                              local.get 4
                              if (result i32)  ;; label = @14
                                local.get 0
                              else
                                local.get 0
                                br_if 1 (;@13;)
                                i32.const 0
                              end
                              local.get 11
                              i32.const 12
                              i32.mul
                              call $fn_229
                              local.tee 7
                              br_if 4 (;@9;)
                              br 1 (;@12;)
                            end
                            local.get 11
                            i32.const 12
                            i32.mul
                            call $malloc
                            local.tee 7
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 2
                            i32.const 12
                            i32.mul
                            local.tee 4
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 7
                            local.get 0
                            local.get 4
                            memory.copy
                            br 3 (;@9;)
                          end
                          local.get 4
                          i32.const -1
                          i32.xor
                        end
                        local.set 11
                        i32.const 1858944
                        i32.const 810032
                        i64.load
                        i64.store
                        i32.const 1858952
                        i32.const 810040
                        i32.load
                        i32.store
                        local.get 0
                        local.set 7
                        local.get 2
                        local.set 5
                        br 2 (;@8;)
                      end
                      local.get 0
                      local.set 7
                      local.get 4
                      local.set 11
                    end
                    local.get 7
                    local.get 2
                    i32.const 12
                    i32.mul
                    i32.add
                    local.tee 0
                    local.get 25
                    i64.store offset=4 align=4
                    local.get 0
                    local.get 12
                    i32.store
                  end
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.sub
                      local.tee 6
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 1
                      i32.load8_u offset=20
                      local.get 1
                      i32.const 16
                      i32.add
                      local.set 1
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                    local.get 7
                    local.set 0
                    local.get 5
                    local.set 2
                    local.get 11
                    local.set 4
                    br 1 (;@7;)
                  end
                end
                local.get 11
                i32.const 0
                i32.lt_s
                br_if 3 (;@3;)
                local.get 5
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 5
                  br 3 (;@4;)
                end
                local.get 7
                local.get 5
                i32.const 12
                i32.const 4749
                call $fn_2365
                br 2 (;@4;)
              end
              local.get 1
              i32.const 16
              i32.add
              local.set 1
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=24
              local.tee 6
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        i32.const 4
                        i32.add
                        local.tee 16
                        local.get 3
                        i32.load offset=4
                        local.tee 6
                        i32.sub
                        local.tee 0
                        i32.const 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load offset=8
                        local.get 6
                        i32.sub
                        local.get 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 16
                        i32.ne
                        if  ;; label = @11
                          local.get 0
                          if  ;; label = @12
                            local.get 6
                            i32.const 0
                            local.get 0
                            memory.fill
                          end
                          local.get 3
                          i32.load offset=4
                          local.set 6
                        end
                        local.get 3
                        local.get 0
                        local.get 6
                        i32.add
                        local.tee 1
                        i32.store offset=4
                        local.get 6
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 3
                        i32.load offset=24
                        local.tee 6
                        br_if 5 (;@5;)
                        local.get 10
                        i32.const 12
                        i32.add
                        local.tee 12
                        local.get 1
                        i32.sub
                        local.tee 0
                        i32.const 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load offset=8
                        local.get 1
                        i32.sub
                        local.get 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 12
                        i32.ne
                        if  ;; label = @11
                          local.get 0
                          if  ;; label = @12
                            local.get 1
                            i32.const 0
                            local.get 0
                            memory.fill
                          end
                          local.get 3
                          i32.load offset=4
                          local.set 1
                        end
                        local.get 3
                        local.get 0
                        local.get 1
                        i32.add
                        i32.store offset=4
                        local.get 1
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 10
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
                        i32.store align=1
                        local.get 3
                        i32.load offset=24
                        br_if 4 (;@6;)
                        block  ;; label = @11
                          local.get 12
                          local.get 3
                          i32.load offset=4
                          local.tee 1
                          i32.sub
                          local.tee 0
                          i32.const 0
                          i32.ge_s
                          if  ;; label = @12
                            local.get 3
                            i32.load offset=8
                            local.get 1
                            i32.sub
                            local.get 0
                            i32.ge_s
                            br_if 1 (;@11;)
                          end
                          local.get 3
                          i32.const 4
                          i32.store offset=24
                          br 5 (;@6;)
                        end
                        local.get 1
                        local.get 12
                        i32.ne
                        if  ;; label = @11
                          local.get 0
                          if  ;; label = @12
                            local.get 1
                            i32.const 0
                            local.get 0
                            memory.fill
                          end
                          local.get 3
                          i32.load offset=4
                          local.set 1
                        end
                        local.get 3
                        local.get 0
                        local.get 1
                        i32.add
                        i32.store offset=4
                        local.get 1
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 10
                        local.get 5
                        i32.const 8
                        i32.shl
                        local.get 5
                        i32.const 65280
                        i32.and
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.store16 offset=4 align=1
                        local.get 10
                        local.get 5
                        i32.clz
                        i32.const 31
                        i32.xor
                        i32.const 0
                        local.get 5
                        select
                        local.tee 0
                        i32.const 8
                        i32.shl
                        i32.store16 offset=8 align=1
                        local.get 10
                        i32.const 16
                        local.get 0
                        i32.shl
                        local.tee 0
                        i32.const 8
                        i32.shl
                        local.get 0
                        i32.const 65280
                        i32.and
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.store16 offset=6 align=1
                        local.get 10
                        local.get 5
                        i32.const 4
                        i32.shl
                        local.tee 1
                        local.get 0
                        i32.sub
                        local.tee 2
                        i32.const 8
                        i32.shl
                        local.get 2
                        i32.const 65280
                        i32.and
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 0
                        local.get 1
                        local.get 0
                        i32.const 65520
                        i32.and
                        i32.gt_u
                        select
                        i32.store16 offset=10 align=1
                        local.get 3
                        i32.load offset=24
                        local.set 0
                        local.get 5
                        i32.const 65536
                        i32.ge_u
                        if  ;; label = @11
                          local.get 3
                          local.get 0
                          i32.const 16
                          i32.or
                          i32.store offset=24
                          br 5 (;@6;)
                        end
                        local.get 0
                        br_if 4 (;@6;)
                        block  ;; label = @11
                          local.get 1
                          local.get 16
                          i32.add
                          i32.const 8
                          i32.add
                          local.tee 2
                          local.get 3
                          i32.load offset=4
                          local.tee 1
                          i32.sub
                          local.tee 0
                          i32.const 0
                          i32.ge_s
                          if  ;; label = @12
                            local.get 3
                            i32.load offset=8
                            local.get 1
                            i32.sub
                            local.get 0
                            i32.ge_s
                            br_if 1 (;@11;)
                          end
                          local.get 3
                          i32.const 4
                          i32.store offset=24
                          br 5 (;@6;)
                        end
                        local.get 1
                        local.get 2
                        i32.ne
                        if  ;; label = @11
                          local.get 0
                          if  ;; label = @12
                            local.get 1
                            i32.const 0
                            local.get 0
                            memory.fill
                          end
                          local.get 3
                          i32.load offset=4
                          local.set 1
                        end
                        local.get 3
                        local.get 0
                        local.get 1
                        i32.add
                        local.tee 20
                        i32.store offset=4
                        local.get 1
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 5
                        if  ;; label = @11
                          local.get 7
                          local.get 5
                          i32.const 12
                          i32.mul
                          i32.add
                          local.set 21
                          local.get 5
                          local.set 0
                          local.get 7
                          local.set 8
                          loop  ;; label = @12
                            local.get 3
                            i32.load offset=24
                            local.tee 6
                            br_if 7 (;@5;)
                            local.get 8
                            i32.const 810032
                            local.get 0
                            select
                            local.tee 4
                            i32.load offset=4
                            local.tee 15
                            i32.load offset=16
                            local.tee 1
                            i32.const 0
                            i32.lt_s
                            br_if 2 (;@10;)
                            local.get 3
                            i32.load offset=8
                            local.get 3
                            i32.load offset=4
                            local.tee 2
                            i32.sub
                            local.get 1
                            i32.lt_s
                            br_if 2 (;@10;)
                            local.get 4
                            i32.load
                            local.set 4
                            local.get 3
                            local.get 1
                            local.get 2
                            i32.add
                            i32.store offset=4
                            local.get 2
                            i32.eqz
                            br_if 6 (;@6;)
                            local.get 12
                            local.get 17
                            i32.const 4
                            i32.shl
                            i32.add
                            local.tee 6
                            local.get 1
                            i32.const 24
                            i32.shl
                            local.get 1
                            i32.const 65280
                            i32.and
                            i32.const 8
                            i32.shl
                            i32.or
                            local.get 1
                            i32.const 8
                            i32.shr_u
                            i32.const 65280
                            i32.and
                            local.get 1
                            i32.const 24
                            i32.shr_u
                            i32.or
                            i32.or
                            i32.store offset=12 align=1
                            local.get 6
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
                            i32.store align=1
                            local.get 6
                            local.get 2
                            local.get 10
                            i32.sub
                            local.tee 9
                            i32.const 24
                            i32.shl
                            local.get 9
                            i32.const 65280
                            i32.and
                            i32.const 8
                            i32.shl
                            i32.or
                            local.get 9
                            i32.const 8
                            i32.shr_u
                            i32.const 65280
                            i32.and
                            local.get 9
                            i32.const 24
                            i32.shr_u
                            i32.or
                            i32.or
                            i32.store offset=8 align=1
                            block  ;; label = @13
                              local.get 1
                              i32.eqz
                              local.tee 9
                              br_if 0 (;@13;)
                              local.get 9
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 15
                              i32.load offset=12
                              local.get 1
                              memory.copy
                            end
                            local.get 3
                            i32.load offset=4
                            local.set 1
                            block  ;; label = @13
                              local.get 3
                              i32.load offset=44
                              local.tee 9
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 9
                              i32.load
                              i32.sub
                              i32.const 3
                              i32.and
                              local.tee 9
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 3
                              i32.load offset=24
                              br_if 0 (;@13;)
                              i32.const 4
                              local.get 9
                              i32.sub
                              local.tee 9
                              local.get 3
                              i32.load offset=8
                              local.get 1
                              i32.sub
                              i32.gt_s
                              if  ;; label = @14
                                local.get 3
                                i32.const 4
                                i32.store offset=24
                                br 1 (;@13;)
                              end
                              local.get 9
                              if  ;; label = @14
                                local.get 1
                                i32.const 0
                                local.get 9
                                memory.fill
                              end
                              local.get 3
                              local.get 3
                              i32.load offset=4
                              local.get 9
                              i32.add
                              local.tee 1
                              i32.store offset=4
                            end
                            local.get 1
                            local.get 2
                            i32.sub
                            local.set 1
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 4
                                  i32.const 1751474532
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 1
                                  i32.const 54
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=8 align=1
                                  local.get 6
                                  i32.const 4
                                  i32.add
                                  local.set 9
                                  local.get 2
                                  i32.const 8
                                  i32.add
                                  local.set 18
                                  br 1 (;@14;)
                                end
                                local.get 6
                                i32.const 4
                                i32.add
                                local.set 9
                                i32.const 0
                                local.set 4
                                local.get 1
                                i32.const 4
                                i32.lt_u
                                br_if 1 (;@13;)
                              end
                              i32.const 0
                              local.set 4
                              block  ;; label = @14
                                local.get 2
                                i32.const -1
                                i32.xor
                                local.get 2
                                local.get 1
                                i32.const -4
                                i32.and
                                i32.add
                                local.tee 15
                                local.get 2
                                i32.const 4
                                i32.add
                                local.tee 1
                                local.get 1
                                local.get 15
                                i32.lt_u
                                select
                                i32.add
                                local.tee 1
                                i32.const 12
                                i32.lt_u
                                if  ;; label = @15
                                  local.get 2
                                  local.set 6
                                  br 1 (;@14;)
                                end
                                local.get 2
                                local.get 1
                                i32.const 2
                                i32.shr_u
                                i32.const 1
                                i32.add
                                local.tee 22
                                i32.const 2147483644
                                i32.and
                                local.tee 19
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 6
                                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                local.set 24
                                i32.const 0
                                local.set 1
                                loop  ;; label = @15
                                  local.get 2
                                  local.get 1
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  v128.load align=1
                                  local.get 24
                                  i8x16.shuffle 3 2 1 0 7 6 5 4 11 10 9 8 15 14 13 12
                                  local.get 24
                                  i32x4.add
                                  local.set 24
                                  local.get 1
                                  i32.const 4
                                  i32.add
                                  local.tee 1
                                  local.get 19
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 24
                                local.get 24
                                local.get 24
                                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                i32x4.add
                                local.tee 24
                                local.get 24
                                local.get 24
                                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                i32x4.add
                                i32x4.extract_lane 0
                                local.set 4
                                local.get 19
                                local.get 22
                                i32.eq
                                br_if 1 (;@13;)
                              end
                              loop  ;; label = @14
                                local.get 6
                                i32.load align=1
                                local.tee 1
                                i32.const 24
                                i32.shl
                                local.get 1
                                i32.const 65280
                                i32.and
                                i32.const 8
                                i32.shl
                                i32.or
                                local.get 1
                                i32.const 8
                                i32.shr_u
                                i32.const 65280
                                i32.and
                                local.get 1
                                i32.const 24
                                i32.shr_u
                                i32.or
                                i32.or
                                local.get 4
                                i32.add
                                local.set 4
                                local.get 6
                                i32.const 4
                                i32.add
                                local.tee 6
                                local.get 15
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 9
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
                            i32.store align=1
                            local.get 8
                            i32.const 12
                            i32.const 0
                            local.get 0
                            select
                            i32.add
                            local.set 8
                            local.get 17
                            i32.const 1
                            i32.add
                            local.set 17
                            local.get 0
                            i32.const 1
                            i32.gt_u
                            local.get 0
                            i32.const 1
                            i32.sub
                            local.tee 2
                            i32.const 0
                            local.get 0
                            local.get 2
                            i32.ge_u
                            select
                            local.set 0
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 21
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 16
                        i32.load16_u align=1
                        local.tee 0
                        if  ;; label = @11
                          local.get 12
                          local.get 0
                          i32.const 8
                          i32.shl
                          local.get 0
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          i32.const 16
                          i32.const 4750
                          call $fn_2365
                        end
                        i32.const 1
                        local.set 23
                        local.get 18
                        i32.eqz
                        br_if 4 (;@6;)
                        i32.const 0
                        local.set 4
                        block  ;; label = @11
                          local.get 20
                          local.get 10
                          i32.sub
                          local.tee 0
                          i32.const 4
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 10
                          local.tee 6
                          i32.const -1
                          i32.xor
                          local.get 6
                          local.get 0
                          i32.const -4
                          i32.and
                          i32.add
                          local.tee 2
                          local.get 6
                          i32.const 4
                          i32.add
                          local.tee 0
                          local.get 0
                          local.get 2
                          i32.lt_u
                          select
                          i32.add
                          local.tee 0
                          i32.const 12
                          i32.ge_u
                          if  ;; label = @12
                            local.get 6
                            local.get 0
                            i32.const 2
                            i32.shr_u
                            i32.const 1
                            i32.add
                            local.tee 8
                            i32.const 2147483644
                            i32.and
                            local.tee 0
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 6
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            local.set 24
                            i32.const 0
                            local.set 1
                            loop  ;; label = @13
                              local.get 10
                              local.get 1
                              i32.const 2
                              i32.shl
                              i32.add
                              v128.load align=1
                              local.get 24
                              i8x16.shuffle 3 2 1 0 7 6 5 4 11 10 9 8 15 14 13 12
                              local.get 24
                              i32x4.add
                              local.set 24
                              local.get 1
                              i32.const 4
                              i32.add
                              local.tee 1
                              local.get 0
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 24
                            local.get 24
                            local.get 24
                            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                            i32x4.add
                            local.tee 24
                            local.get 24
                            local.get 24
                            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                            i32x4.add
                            i32x4.extract_lane 0
                            local.set 4
                            local.get 0
                            local.get 8
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          loop  ;; label = @12
                            local.get 6
                            i32.load align=1
                            local.tee 0
                            i32.const 24
                            i32.shl
                            local.get 0
                            i32.const 65280
                            i32.and
                            i32.const 8
                            i32.shl
                            i32.or
                            local.get 0
                            i32.const 8
                            i32.shr_u
                            i32.const 65280
                            i32.and
                            local.get 0
                            i32.const 24
                            i32.shr_u
                            i32.or
                            i32.or
                            local.get 4
                            i32.add
                            local.set 4
                            local.get 6
                            i32.const 4
                            i32.add
                            local.tee 6
                            local.get 2
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                        end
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
                        local.set 1
                        local.get 5
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 5
                        i32.const 1
                        i32.and
                        local.set 6
                        local.get 10
                        i32.const 16
                        i32.add
                        local.set 0
                        i32.const 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 2 (;@8;)
                        drop
                        local.get 0
                        i32.const 16
                        i32.add
                        local.set 10
                        local.get 5
                        i32.const 65534
                        i32.and
                        local.set 8
                        i32.const 0
                        local.set 4
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 10
                          local.get 4
                          i32.const 4
                          i32.shl
                          local.tee 12
                          i32.add
                          i32.load align=1
                          local.tee 2
                          i32.const 24
                          i32.shl
                          local.get 2
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 2
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 2
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          local.get 0
                          local.get 12
                          i32.add
                          i32.load align=1
                          local.tee 2
                          i32.const 24
                          i32.shl
                          local.get 2
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 2
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 2
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          local.get 1
                          i32.const 24
                          i32.shl
                          local.get 1
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 1
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 1
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          i32.add
                          i32.add
                          local.tee 1
                          i32.const 24
                          i32.shl
                          local.get 1
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 1
                          i32.const 8
                          i32.shr_u
                          i32.const 65280
                          i32.and
                          local.get 1
                          i32.const 24
                          i32.shr_u
                          i32.or
                          i32.or
                          local.set 1
                          local.get 4
                          i32.const 2
                          i32.add
                          local.set 4
                          local.get 5
                          i32.const 2
                          i32.add
                          local.tee 5
                          local.get 8
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 4
                      i32.store offset=24
                      br 6 (;@3;)
                    end
                    local.get 4
                    i32.const 4
                    i32.shl
                  end
                  local.set 2
                  local.get 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 2
                  i32.add
                  i32.load align=1
                  local.tee 0
                  i32.const 24
                  i32.shl
                  local.get 0
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  i32.const 65280
                  i32.and
                  local.get 0
                  i32.const 24
                  i32.shr_u
                  i32.or
                  i32.or
                  local.get 1
                  i32.const 24
                  i32.shl
                  local.get 1
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 1
                  i32.const 8
                  i32.shr_u
                  i32.const 65280
                  i32.and
                  local.get 1
                  i32.const 24
                  i32.shr_u
                  i32.or
                  i32.or
                  i32.add
                  local.tee 0
                  i32.const 24
                  i32.shl
                  local.get 0
                  i32.const 65280
                  i32.and
                  i32.const 8
                  i32.shl
                  i32.or
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  i32.const 65280
                  i32.and
                  local.get 0
                  i32.const 24
                  i32.shr_u
                  i32.or
                  i32.or
                  local.set 1
                end
                local.get 18
                i32.const -1313820742
                local.get 1
                i32.const 24
                i32.shl
                local.get 1
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 1
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 1
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.sub
                local.tee 0
                i32.const 24
                i32.shl
                local.get 0
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 0
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 0
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.store align=1
              end
              local.get 3
              i32.load offset=24
              local.tee 6
              br_if 0 (;@5;)
              local.get 3
              i32.load8_u offset=72
              local.get 3
              i32.load offset=48
              i32.const 0
              i32.ge_s
              i32.and
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.store offset=24
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=44
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              if  ;; label = @6
                local.get 6
                i32.const 2
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                local.get 6
                i32.const 1
                i32.or
                i32.store offset=24
                br 2 (;@4;)
              end
              local.get 3
              i32.load offset=52
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              i32.const 0
              call $fn_240
              drop
              local.get 3
              call $fn_387
            end
          end
          local.get 23
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          local.get 14
          i32.const 2
          local.get 13
          i32.const 4475
          call $fn_953
          br 1 (;@2;)
        end
        local.get 13
        call $free
        i32.const 0
      end
      local.set 1
      local.get 11
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 7
        call $free
      end
      local.get 3
      call $fn_351
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0
    local.get 1)
  ;; Function 8198
  ;; Public source: portable::store_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 252
  (func $fn_8198 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 11
    v128.store offset=48 align=4
    local.get 12
    local.get 10
    v128.store offset=32 align=4
    local.get 12
    local.get 9
    v128.store offset=16 align=4
    local.get 12
    local.get 8
    v128.store align=4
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
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8199
  ;; Public source: portable::load_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 251
  (func $fn_8199 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    call_indirect (type 7))
