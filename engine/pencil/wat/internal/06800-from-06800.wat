  ;; Function 6800
  ;; Public source: portable::cast_to_uint_from_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 492
  (func $fn_6800 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    i32x4.trunc_sat_f32x4_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    i32x4.trunc_sat_f32x4_u
    v128.store offset=16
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
  ;; Function 6801
  ;; Public source: portable::cast_to_uint_from_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 491
  (func $fn_6801 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    i32x4.trunc_sat_f32x4_u
    v128.store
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
  ;; Function 6802
  ;; Public source: portable::cast_to_int_from_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 490
  (func $fn_6802 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    i32x4.trunc_sat_f32x4_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    i32x4.trunc_sat_f32x4_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    i32x4.trunc_sat_f32x4_s
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    i32x4.trunc_sat_f32x4_s
    v128.store offset=48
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
  ;; Function 6803
  ;; Public source: portable::cast_to_int_from_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 489
  (func $fn_6803 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    i32x4.trunc_sat_f32x4_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    i32x4.trunc_sat_f32x4_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    i32x4.trunc_sat_f32x4_s
    v128.store offset=32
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
  ;; Function 6804
  ;; Public source: portable::cast_to_int_from_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 488
  (func $fn_6804 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    i32x4.trunc_sat_f32x4_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    i32x4.trunc_sat_f32x4_s
    v128.store offset=16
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
  ;; Function 6805
  ;; Public source: portable::cast_to_int_from_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 487
  (func $fn_6805 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    i32x4.trunc_sat_f32x4_s
    v128.store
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
  ;; Function 6806
  ;; Public source: portable::cast_to_float_from_4_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 486
  (func $fn_6806 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    f32x4.convert_i32x4_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    f32x4.convert_i32x4_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    f32x4.convert_i32x4_u
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    f32x4.convert_i32x4_u
    v128.store offset=48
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
  ;; Function 6807
  ;; Public source: OT::item_variations_t::_cmp_row(void const*, void const*) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  ;; Initial table slot: 6515
  (func $fn_6807 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 1
    i32.load offset=4
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=8
    local.set 4
    local.get 0
    i32.load
    i32.load offset=8
    local.set 0
    i32.const 0
    local.set 1
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        i32.load
        local.tee 5
        local.get 2
        local.get 4
        i32.add
        i32.load
        local.tee 2
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    i32.const -1
    i32.const 1
    local.get 2
    local.get 5
    i32.gt_s
    select)
  ;; Function 6808
  ;; Public source: portable::cast_to_float_from_3_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 485
  (func $fn_6808 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    f32x4.convert_i32x4_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    f32x4.convert_i32x4_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    f32x4.convert_i32x4_u
    v128.store offset=32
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
  ;; Function 6809
  ;; Public source: OT::delta_row_encoding_t::cmp(void const*, void const*) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  ;; Initial table slot: 6514
  (func $fn_6809 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 2
    local.get 1
    i32.load offset=12
    local.tee 3
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 3
      i32.sub
      return
    end
    local.get 0
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load offset=4
    local.tee 2
    i32.ne
    if  ;; label = @1
      local.get 3
      local.get 2
      i32.sub
      return
    end
    local.get 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load offset=8
    local.get 2
    call $fn_219)
  ;; Function 6810
  ;; Public source: portable::cast_to_float_from_2_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 484
  (func $fn_6810 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    f32x4.convert_i32x4_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    f32x4.convert_i32x4_u
    v128.store offset=16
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
  ;; Function 6811
  ;; Public source: portable::cast_to_float_from_uint(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 483
  (func $fn_6811 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    f32x4.convert_i32x4_u
    v128.store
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
  ;; Function 6812
  ;; Public source: portable::cast_to_float_from_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 482
  (func $fn_6812 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    f32x4.convert_i32x4_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    f32x4.convert_i32x4_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    f32x4.convert_i32x4_s
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    f32x4.convert_i32x4_s
    v128.store offset=48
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
  ;; Function 6813
  ;; Public source: OT::StatAxisRecord::get_name_id() const | third_party/externals/harfbuzz/src/hb-subset-plan.cc | match: exact
  ;; Initial table slot: 6512
  (func $fn_6813 (type 1) (param i32) (result i32)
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
    i32.and)
  ;; Function 6814
  ;; Public source: portable::cast_to_float_from_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 481
  (func $fn_6814 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    f32x4.convert_i32x4_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    f32x4.convert_i32x4_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    f32x4.convert_i32x4_s
    v128.store offset=32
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
  ;; Function 6815
  ;; Public source: portable::cast_to_float_from_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 480
  (func $fn_6815 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    f32x4.convert_i32x4_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    f32x4.convert_i32x4_s
    v128.store offset=16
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
  ;; Function 6816
  ;; Public source: hb_pair_t<unsigned int, unsigned int>::cmp(void const*, void const*) | third_party/externals/harfbuzz/src/hb-subset-plan.cc | match: exact
  ;; Initial table slot: 6507
  (func $fn_6816 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      i32.const -1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.load
      local.tee 3
      i32.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 2
      local.get 3
      i32.gt_u
      br_if 0 (;@1;)
      drop
      i32.const -1
      local.get 0
      i32.load offset=4
      local.tee 0
      local.get 1
      i32.load offset=4
      local.tee 1
      i32.lt_u
      br_if 0 (;@1;)
      drop
      local.get 0
      local.get 1
      i32.gt_u
    end)
  ;; Function 6817
  ;; Public source: portable::cast_to_float_from_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 479
  (func $fn_6817 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    f32x4.convert_i32x4_s
    v128.store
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
  ;; Function 6818
  ;; Initial table slot: 6503
  (func $fn_6818 (type 2) (param i32 i32)
    (local i32 i32)
    i32.const 810032
    local.tee 3
    local.get 0
    i32.load offset=4
    i32.atomic.load offset=164
    i32.load
    local.tee 2
    i32.const 810032
    local.get 2
    select
    local.tee 2
    i32.load offset=12
    local.get 2
    i32.load offset=16
    i32.const 4
    i32.lt_u
    select
    local.tee 2
    i32.load16_u align=1
    i32.const 256
    i32.eq
    if (result i32)  ;; label = @1
      local.get 2
      i32.load16_u offset=8 align=1
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 2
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
      local.tee 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.get 1
      i32.le_u
      if  ;; label = @2
        i32.const 810032
        local.get 0
        local.get 1
        call $fn_2268
        return
      end
      local.get 3
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u offset=2 align=1
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 810032
        local.get 0
        local.get 1
        call $fn_2268
        return
      end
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
    local.get 0
    local.get 1
    call $fn_2268)
  ;; Function 6819
  ;; Public source: portable::bitwise_xor_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 478
  (func $fn_6819 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    v128.xor
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    v128.xor
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    v128.xor
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    v128.xor
    v128.store offset=48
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
  ;; Function 6820
  ;; Public source: portable::bitwise_xor_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 477
  (func $fn_6820 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    v128.xor
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    v128.xor
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    v128.xor
    v128.store offset=32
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
  ;; Function 6821
  ;; Initial table slot: 6502
  (func $fn_6821 (type 2) (param i32 i32)
    (local i32 i32)
    i32.const 810032
    local.tee 3
    local.get 0
    i32.load offset=4
    i32.atomic.load offset=160
    i32.load
    local.tee 2
    i32.const 810032
    local.get 2
    select
    local.tee 2
    i32.load offset=12
    local.get 2
    i32.load offset=16
    i32.const 4
    i32.lt_u
    select
    local.tee 2
    i32.load16_u align=1
    i32.const 256
    i32.eq
    if (result i32)  ;; label = @1
      local.get 2
      i32.load16_u offset=8 align=1
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 2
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
      local.tee 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.get 1
      i32.le_u
      if  ;; label = @2
        i32.const 810032
        local.get 0
        local.get 1
        call $fn_2273
        return
      end
      local.get 3
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u offset=2 align=1
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 810032
        local.get 0
        local.get 1
        call $fn_2273
        return
      end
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
    local.get 0
    local.get 1
    call $fn_2273)
  ;; Function 6822
  ;; Public source: portable::bitwise_xor_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 476
  (func $fn_6822 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    v128.xor
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    v128.xor
    v128.store offset=16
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
  ;; Function 6823
  ;; Public source: portable::bitwise_xor_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 475
  (func $fn_6823 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    v128.xor
    v128.store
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
  ;; Function 6824
  ;; Public source: portable::bitwise_xor_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 474
  (func $fn_6824 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.set 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    local.tee 14
    local.set 12
    loop  ;; label = @1
      local.get 13
      local.get 13
      v128.load
      local.get 12
      v128.load
      v128.xor
      v128.store
      local.get 12
      i32.const 16
      i32.add
      local.set 12
      local.get 13
      i32.const 16
      i32.add
      local.tee 13
      local.get 14
      i32.ne
      br_if 0 (;@1;)
    end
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
  ;; Function 6825
  ;; Public source: portable::bitwise_xor_imm_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 473
  (func $fn_6825 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i64 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 12
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    local.tee 13
    local.get 13
    v128.load
    local.get 12
    i32.wrap_i64
    i32x4.splat
    v128.xor
    v128.store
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
  ;; Function 6826
  ;; Public source: portable::bitwise_or_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 472
  (func $fn_6826 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    v128.or
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    v128.or
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    v128.or
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    v128.or
    v128.store offset=48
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
  ;; Function 6827
  ;; Public source: std::__2::__function::__func<SkPDFSerializeImage(SkImage const*, SkPDFDocument*, int)::$_0, std::__2::allocator<SkPDFSerializeImage(SkImage const*, SkPDFDocument*, int)::$_0>, void ()>::operator()() | src/pdf/SkPDFBitmap.cpp | match: likely
  ;; Initial table slot: 6501
  (func $fn_6827 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=16
    call $fn_2285
    drop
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
    i32.load offset=12
    call $fn_3943)
  ;; Function 6828
  ;; Public source: std::__2::__function::__func<SkPDFSerializeImage(SkImage const*, SkPDFDocument*, int)::$_0, std::__2::allocator<SkPDFSerializeImage(SkImage const*, SkPDFDocument*, int)::$_0>, void ()>::__clone(std::__2::__function::__base<void ()>*) const | src/pdf/SkPDFBitmap.cpp | match: likely
  ;; Initial table slot: 6498
  (func $fn_6828 (type 2) (param i32 i32)
    local.get 1
    i32.const 1833964
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4)
  ;; Function 6829
  ;; Public source: std::__2::__function::__func<SkPDFSerializeImage(SkImage const*, SkPDFDocument*, int)::$_0, std::__2::allocator<SkPDFSerializeImage(SkImage const*, SkPDFDocument*, int)::$_0>, void ()>::__clone() const | src/pdf/SkPDFBitmap.cpp | match: likely
  ;; Initial table slot: 6497
  (func $fn_6829 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1833964
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1)
  ;; Function 6830
  ;; Initial table slot: 6491
  (func $fn_6830 (type 0) (param i32)
    i32.const 1833916
    call $fn_339
    drop)
  ;; Function 6831
  ;; Public source: portable::bitwise_or_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 471
  (func $fn_6831 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    v128.or
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    v128.or
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    v128.or
    v128.store offset=32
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
  ;; Function 6832
  ;; Public source: portable::bitwise_or_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 470
  (func $fn_6832 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    v128.or
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    v128.or
    v128.store offset=16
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
  ;; Function 6833
  ;; Public source: SkClipStackDevice::~SkClipStackDevice() | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6475
  (func $fn_6833 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1833652
    i32.store
    local.get 0
    i32.const 2072
    i32.add
    call $fn_2920
    local.get 0
    i32.const 937960
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 6834
  ;; Public source: SkClipStackDevice::android_utils_clipAsRgn(SkRegion*) const | src/core/SkClipStackDevice.cpp | match: close
  ;; Initial table slot: 6489
  (func $fn_6834 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=80
    local.get 0
    i32.const 2072
    i32.add
    local.tee 3
    local.get 2
    i32.const 80
    i32.add
    local.tee 4
    local.get 2
    i32.const 108
    i32.add
    local.get 2
    i32.const 107
    i32.add
    call $fn_4185
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=107
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=108
        br_if 0 (;@2;)
        local.get 2
        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
        local.get 2
        v128.load64_zero offset=80
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 7
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.splat
        local.get 7
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 1
        local.get 4
        i32.const 8
        i32.or
        v128.load64_zero
        f64x2.promote_low_f32x4
        v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
        f64x2.add
        f64x2.floor
        local.tee 7
        f64x2.extract_lane 0
        f32.demote_f64
        f32x4.replace_lane 2
        local.get 7
        f64x2.extract_lane 1
        f32.demote_f64
        f32x4.replace_lane 3
        f32x4.pmin
        local.tee 7
        f32x4.extract_lane 3
        i32.trunc_sat_f32_s
        i32.const -2147483520
        local.get 7
        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
        f32x4.gt
        local.tee 8
        i32x4.extract_lane 3
        i32.const 1
        i32.and
        select
        i32.store offset=72
        local.get 2
        local.get 7
        f32x4.extract_lane 2
        i32.trunc_sat_f32_s
        i32.const -2147483520
        local.get 8
        i32x4.extract_lane 2
        i32.const 1
        i32.and
        select
        i32.store offset=68
        local.get 2
        local.get 7
        f32x4.extract_lane 1
        i32.trunc_sat_f32_s
        i32.const -2147483520
        local.get 8
        i32x4.extract_lane 1
        i32.const 1
        i32.and
        select
        i32.store offset=64
        local.get 2
        local.get 7
        f32x4.extract_lane 0
        i32.trunc_sat_f32_s
        i32.const -2147483520
        local.get 8
        i32x4.extract_lane 0
        i32.const 1
        i32.and
        select
        i32.store offset=60
        local.get 1
        local.get 2
        i32.const 60
        i32.add
        call $fn_723
        drop
        br 1 (;@1;)
      end
      local.get 2
      i64.const 0
      i64.store offset=16 align=4
      local.get 2
      local.get 0
      i32.load offset=20
      i32.store offset=24
      local.get 2
      local.get 0
      i32.load offset=24
      i32.store offset=28
      local.get 1
      local.get 2
      i32.const 60
      i32.add
      local.get 2
      i32.const 16
      i32.add
      call $fn_1126
      local.tee 4
      call $fn_1530
      local.get 2
      i32.const 44
      i32.add
      local.get 3
      call $fn_1641
      local.tee 5
      call $fn_1172
      local.tee 0
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 36
          i32.add
          local.tee 6
          local.get 0
          call $fn_2922
          local.get 2
          i32.const 16
          i32.add
          local.tee 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 3
          i32.const -1
          i32.store offset=16
          local.get 3
          local.get 6
          local.get 4
          call $fn_1564
          drop
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=81
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
              local.get 0
              i32.const 12
              i32.add
              v128.load64_zero align=4
              f64x2.promote_low_f32x4
              v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
              f64x2.add
              f64x2.floor
              local.tee 7
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.splat
              local.get 7
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 1
              local.get 0
              i32.const 20
              i32.add
              v128.load64_zero align=4
              f64x2.promote_low_f32x4
              v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
              f64x2.add
              f64x2.floor
              local.tee 7
              f64x2.extract_lane 0
              f32.demote_f64
              f32x4.replace_lane 2
              local.get 7
              f64x2.extract_lane 1
              f32.demote_f64
              f32x4.replace_lane 3
              f32x4.pmin
              local.tee 7
              f32x4.extract_lane 3
              i32.trunc_sat_f32_s
              i32.const -2147483520
              local.get 7
              v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
              f32x4.gt
              local.tee 8
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              select
              i32.store offset=12
              local.get 2
              local.get 7
              f32x4.extract_lane 2
              i32.trunc_sat_f32_s
              i32.const -2147483520
              local.get 8
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              select
              i32.store offset=8
              local.get 2
              local.get 7
              f32x4.extract_lane 1
              i32.trunc_sat_f32_s
              i32.const -2147483520
              local.get 8
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              select
              i32.store offset=4
              local.get 2
              local.get 7
              f32x4.extract_lane 0
              i32.trunc_sat_f32_s
              i32.const -2147483520
              local.get 8
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              select
              i32.store
              local.get 1
              local.get 2
              call $fn_723
              drop
              br 1 (;@4;)
            end
            local.get 1
            local.get 3
            local.get 0
            i32.load offset=72
            local.get 1
            call $fn_1368
            drop
          end
          local.get 3
          call $via_picture_recorder_finish_368
          local.get 2
          i32.const 36
          i32.add
          call $fn_217
          drop
          local.get 5
          call $fn_1172
          local.tee 0
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call $via_picture_recorder_finish_368
    end
    local.get 2
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 6835
  ;; Public source: SkClipStackDevice::isClipRect() const | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6487
  (func $fn_6835 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=60
      call_indirect (type 1)
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      local.get 0
      i32.load
      i32.load offset=52
      call_indirect (type 1)
      br_if 0 (;@1;)
      drop
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=8
      local.get 0
      i32.const 2072
      i32.add
      local.get 1
      i32.const 8
      i32.add
      local.get 1
      i32.const 28
      i32.add
      local.get 1
      i32.const 27
      i32.add
      call $fn_4185
      local.get 1
      i32.load8_u offset=27
      local.get 1
      i32.load offset=28
      i32.eqz
      i32.and
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6836
  ;; Public source: SkClipStackDevice::isClipEmpty() const | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6486
  (func $fn_6836 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i64.load offset=20 align=4
    i64.store offset=8 align=4
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 2072
    i32.add
    local.get 1
    call $fn_1003
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6837
  ;; Public source: SkClipStackDevice::isClipWideOpen() const | src/core/SkClipStackDevice.cpp | match: likely
  ;; Initial table slot: 6488
  (func $fn_6837 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    i32.load offset=24
    local.set 2
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    local.get 2
    f32.convert_i32_s
    f32.store offset=12
    local.get 3
    local.get 1
    f32.convert_i32_s
    f32.store offset=8
    i32.const 1
    local.set 2
    local.get 0
    i32.const 2072
    i32.add
    local.tee 1
    call $fn_2919
    i32.const 2
    i32.ne
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 4
      global.set 0
      local.get 4
      local.get 1
      i32.store
      local.get 4
      i32.const 4
      i32.add
      local.tee 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 4
      local.get 1
      i32.store
      local.get 0
      local.get 1
      i32.const 1
      call $fn_5760
      block  ;; label = @2
        local.get 0
        call $fn_1798
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=72
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=81
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            i32.const 0
            local.set 2
            br 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=76
              local.tee 5
              i32.const 3
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load8_u offset=4
              i32.const 2
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                i32.const 1868384
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1868384
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1868368
                v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
                v128.store
                i32.const 1868384
                i32.const 257
                i32.store16 align=1
              end
              i32.const 1868368
              local.set 2
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=76
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 0 (;@9;) 1 (;@8;) 3 (;@6;) 2 (;@7;)
                    end
                    local.get 1
                    i32.const 12
                    i32.add
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.load
                  i32.const 60
                  i32.add
                  local.set 2
                  br 1 (;@6;)
                end
                i32.const 847928
                local.set 2
              end
              local.get 2
              v128.load64_zero align=4
              local.get 3
              v128.load64_zero align=4
              f32x4.pmax
              local.get 2
              v128.load64_zero offset=8 align=4
              local.get 3
              v128.load64_zero offset=8 align=4
              f32x4.pmin
              f32x4.lt
              local.tee 11
              i64x2.extract_lane 0
              local.get 11
              i64x2.extend_low_i32x4_s
              i64x2.extract_lane 1
              i64.and
              i32.wrap_i64
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 2
              br 3 (;@2;)
            end
            i32.const 0
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 5 (;@2;)
                end
                local.get 3
                f32.load
                local.tee 7
                local.get 3
                f32.load offset=8
                local.tee 6
                f32.lt
                i32.eqz
                br_if 4 (;@2;)
                local.get 3
                f32.load offset=4
                local.tee 8
                local.get 3
                f32.load offset=12
                local.tee 9
                f32.lt
                i32.eqz
                br_if 4 (;@2;)
                local.get 6
                local.get 1
                f32.load offset=20
                local.tee 10
                f32.le
                i32.eqz
                br_if 4 (;@2;)
                local.get 7
                local.get 1
                f32.load offset=12
                local.tee 6
                f32.ge
                i32.eqz
                br_if 4 (;@2;)
                local.get 6
                local.get 10
                f32.lt
                i32.eqz
                br_if 4 (;@2;)
                local.get 1
                f32.load offset=16
                local.tee 7
                local.get 1
                f32.load offset=24
                local.tee 6
                f32.lt
                i32.eqz
                br_if 4 (;@2;)
                local.get 7
                local.get 8
                f32.le
                i32.eqz
                br_if 4 (;@2;)
                local.get 6
                local.get 9
                f32.ge
                br_if 2 (;@4;)
                br 4 (;@2;)
              end
              local.get 1
              i32.const 12
              i32.add
              local.get 3
              call $fn_5875
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 1
            local.get 3
            call $fn_3534
            i32.eqz
            br_if 2 (;@2;)
          end
          i32.const 1
          local.set 2
          local.get 1
          i32.load8_u offset=81
          br_if 1 (;@2;)
          local.get 0
          call $fn_1798
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 6838
  ;; Public source: SkClipStackDevice::isClipAntiAliased() const | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6485
  (func $fn_6838 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i32.const 2072
    i32.add
    call $fn_1641
    local.set 2
    loop  ;; label = @1
      local.get 2
      call $fn_1172
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=80
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.const 0
    i32.ne)
  ;; Function 6839
  ;; Public source: SkClipStackDevice::replaceClip(SkIRect const&) | src/core/SkClipStackDevice.cpp | match: close
  ;; Initial table slot: 6484
  (func $fn_6839 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store
    local.get 2
    i32.const 16
    i32.add
    local.tee 3
    local.get 0
    i32.const 172
    i32.add
    local.get 2
    call $fn_699
    global.get 0
    i32.const 112
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 2072
    i32.add
    local.tee 0
    i32.load offset=32
    local.set 4
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=20 align=4
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 1
    i32.const 0
    i32.store8 offset=8
    local.get 1
    i32.const 0
    i32.store8
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=88 align=4
    local.get 1
    i64.const 0
    i64.store offset=12 align=4
    local.get 1
    i32.const 12
    i32.add
    local.get 3
    call $fn_793
    if  ;; label = @1
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=44 align=4
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=28 align=4
      local.get 1
      i32.const 1
      i32.store offset=60
    end
    local.get 1
    i32.const 0
    i32.store offset=108
    local.get 1
    i32.const 1
    i32.store offset=84
    local.get 1
    i32.const 0
    i32.store8 offset=80
    local.get 1
    local.get 4
    i32.store offset=68
    local.get 1
    i64.const 4294967297
    i64.store offset=72 align=4
    local.get 1
    i32.const 0
    i32.store8 offset=104
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=88 align=4
    local.get 1
    i32.const 1
    i32.store8 offset=81
    local.get 0
    local.get 1
    call $fn_1892
    block  ;; label = @1
      local.get 1
      i32.load offset=64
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
    i32.load8_u offset=8
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      call $fn_217
      drop
    end
    local.get 1
    i32.const 112
    i32.add
    global.set 0
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6840
  ;; Public source: SkClipStackDevice::clipRegion(SkRegion const&, SkClipOp) | src/core/SkClipStackDevice.cpp | match: close
  ;; Initial table slot: 6483
  (func $fn_6840 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 480
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 472
    i32.add
    local.get 0
    call $fn_5228
    local.get 3
    i32.const 452
    i32.add
    local.tee 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 4
    i32.const -1
    i32.store offset=16
    local.get 1
    local.get 3
    i32.const 44
    i32.add
    call $fn_399
    local.tee 1
    call $fn_3589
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
    i32.const 0
    local.get 3
    i32.load offset=472
    i32.sub
    f32.convert_i32_s
    i32.const 0
    local.get 3
    i32.load offset=476
    i32.sub
    f32.convert_i32_s
    call $fn_292
    local.get 1
    local.get 3
    call $fn_1542
    drop
    local.get 3
    local.get 1
    i32.const 0
    call $fn_391
    local.get 0
    i32.const 2072
    i32.add
    local.get 3
    i32.const 908636
    local.get 2
    i32.const 0
    call $fn_4183
    local.get 3
    call $fn_217
    drop
    local.get 1
    call $fn_345
    drop
    local.get 4
    call $via_picture_recorder_finish_368
    local.get 3
    i32.const 480
    i32.add
    global.set 0)
  ;; Function 6841
  ;; Initial table slot: 6490
  (func $fn_6841 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 2
    local.get 3
    i32.store offset=12
    global.get 0
    i32.const 112
    i32.sub
    local.tee 1
    global.set 0
    local.get 2
    i32.load offset=12
    local.set 3
    local.get 0
    i32.const 2072
    i32.add
    local.tee 0
    i32.load offset=32
    local.set 4
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=44 align=4
    local.get 1
    i32.const 0
    i32.store offset=60
    local.get 1
    i32.const 0
    i32.store8 offset=104
    local.get 1
    i32.const 0
    i32.store8 offset=8
    local.get 1
    i32.const 0
    i32.store8
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=12 align=4
    local.get 1
    i32.const 0
    i32.store offset=108
    local.get 1
    i32.const 1
    i32.store offset=84
    local.get 1
    i32.const 0
    i32.store16 offset=80
    local.get 1
    i64.const 17179869185
    i64.store offset=72 align=4
    local.get 1
    local.get 4
    i32.store offset=68
    local.get 1
    local.get 3
    i32.store offset=64
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=88 align=4
    local.get 0
    local.get 1
    call $fn_1892
    block  ;; label = @1
      local.get 1
      i32.load offset=64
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
    i32.load8_u offset=8
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      call $fn_217
      drop
    end
    local.get 1
    i32.const 112
    i32.add
    global.set 0
    block  ;; label = @1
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
  ;; Function 6842
  ;; Public source: SkClipStackDevice::clipPath(SkPath const&, SkClipOp, bool) | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6482
  (func $fn_6842 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.const 2072
    i32.add
    local.get 1
    local.get 0
    i32.const 236
    i32.add
    local.get 2
    local.get 3
    call $fn_4183)
  ;; Function 6843
  ;; Public source: portable::bitwise_or_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 469
  (func $fn_6843 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    v128.or
    v128.store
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
  ;; Function 6844
  ;; Public source: SkClipStackDevice::clipRRect(SkRRect const&, SkClipOp, bool) | src/core/SkClipStackDevice.cpp | match: close
  ;; Initial table slot: 6481
  (func $fn_6844 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 2072
    i32.add
    local.tee 6
    i32.load offset=32
    local.set 5
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=28 align=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=44 align=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=60 align=4
    local.get 4
    i32.const 0
    i32.store8 offset=16
    local.get 4
    i32.const 0
    i32.store8 offset=8
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=96 align=4
    local.get 4
    i64.const 0
    i64.store offset=20 align=4
    local.get 4
    i32.const 120
    i32.add
    local.get 1
    local.get 0
    i32.const 236
    i32.add
    local.tee 7
    call $fn_1246
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=172
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 4
        v128.load offset=120 align=4
        v128.store offset=20 align=4
        local.get 4
        local.get 4
        i32.load offset=168
        i32.store offset=68
        local.get 4
        local.get 4
        v128.load offset=152 align=4
        v128.store offset=52 align=4
        local.get 4
        local.get 4
        v128.load offset=136 align=4
        v128.store offset=36 align=4
        local.get 4
        i32.const 0
        i32.store offset=116
        local.get 4
        i32.const 0
        i32.store8 offset=89
        local.get 4
        local.get 3
        i32.store8 offset=88
        local.get 4
        local.get 2
        i32.store offset=80
        local.get 4
        local.get 5
        i32.store offset=76
        local.get 4
        i32.load offset=68
        local.set 0
        local.get 4
        i32.const 1
        i32.store offset=92
        local.get 4
        i32.const 1
        i32.const 2
        local.get 0
        i32.const 2
        i32.lt_u
        select
        i32.store offset=84
        local.get 4
        i32.const 0
        i32.store8 offset=112
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=96 align=4
        br 1 (;@1;)
      end
      local.get 4
      i32.const 120
      i32.add
      local.tee 0
      local.get 1
      i32.const 0
      i32.const 6
      call $via_path_make_rrect_1557
      local.get 4
      i32.const 8
      i32.add
      local.get 5
      local.get 0
      local.get 7
      local.get 2
      local.get 3
      call $fn_2287
      local.get 0
      call $fn_217
      drop
    end
    local.get 6
    local.get 4
    i32.const 8
    i32.add
    call $fn_1892
    block  ;; label = @1
      local.get 4
      i32.load offset=72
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
    i32.load8_u offset=16
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 4
      i32.const 8
      i32.add
      call $fn_217
      drop
    end
    local.get 4
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 6845
  ;; Public source: SkClipStackDevice::clipRect(SkRect const&, SkClipOp, bool) | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6480
  (func $fn_6845 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.const 2072
    i32.add
    local.get 1
    local.get 0
    i32.const 236
    i32.add
    local.get 2
    local.get 3
    call $fn_4184)
  ;; Function 6846
  ;; Public source: SkClipStackDevice::popClipStack() | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6479
  (func $fn_6846 (type 0) (param i32)
    local.get 0
    i32.const 2072
    i32.add
    call $fn_4186)
  ;; Function 6847
  ;; Public source: SkClipStackDevice::pushClipStack() | src/core/SkClipStackDevice.cpp | match: exact
  ;; Initial table slot: 6478
  (func $fn_6847 (type 0) (param i32)
    local.get 0
    i32.const 2072
    i32.add
    local.tee 0
    local.get 0
    i32.load offset=32
    i32.const 1
    i32.add
    i32.store offset=32)
  ;; Function 6848
  ;; Public source: portable::bitwise_or_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 468
  (func $fn_6848 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.set 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    local.tee 14
    local.set 12
    loop  ;; label = @1
      local.get 13
      local.get 13
      v128.load
      local.get 12
      v128.load
      v128.or
      v128.store
      local.get 12
      i32.const 16
      i32.add
      local.set 12
      local.get 13
      i32.const 16
      i32.add
      local.tee 13
      local.get 14
      i32.ne
      br_if 0 (;@1;)
    end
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
  ;; Function 6849
  ;; Public source: portable::bitwise_and_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 467
  (func $fn_6849 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    v128.and
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    v128.and
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    v128.and
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    v128.and
    v128.store offset=48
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
  ;; Function 6850
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<1ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>>::__generic_construct[abi:nn190106]<std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>>(std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>>&, std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>&&)::'lambda'(std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>&&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPDFStructTree::Item, SkPDFStructTree::Stream>&&>(std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPDFStructTree::Item, SkPDFStructTree::Stream>&&) | src/pdf/SkPDFTag.cpp | match: exact
  ;; Initial table slot: 6474
  (func $fn_6850 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load
    local.tee 0
    i64.const 0
    i64.store align=4
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 0
        local.get 1
        i32.load
        i32.store
        local.get 0
        local.get 3
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=8
        local.get 1
        i32.const 1
        i32.store offset=8
        local.get 1
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.set 3
      local.get 2
      i64.const 1073741823
      i64.store offset=24
      local.get 2
      i32.const 4
      i32.store offset=16
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 16
      i32.add
      local.get 3
      f64.const 0x1p+0 (;=1;)
      call $fn_220
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 0
      local.get 2
      i32.load offset=8
      local.tee 5
      i32.store
      local.get 0
      local.get 3
      i32.store offset=4
      local.get 0
      local.get 4
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 1
      i32.load offset=4
      i32.const 2
      i32.shl
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 1
      i32.load
      local.get 3
      memory.copy
    end
    local.get 0
    local.get 1
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store offset=12
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6851
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>>::__generic_construct[abi:nn190106]<std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>>(std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>>&, std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>&&)::'lambda'(std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>&&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPDFStructTree::Item, SkPDFStructTree::Stream>&&>(std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPDFStructTree::Item, SkPDFStructTree::Stream>&&) | src/pdf/SkPDFTag.cpp | match: exact
  ;; Initial table slot: 6473
  (func $fn_6851 (type 2) (param i32 i32)
    local.get 0
    i32.load
    local.tee 0
    local.get 1
    i32.load
    i32.store
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    local.get 1
    i32.load offset=4
    i32.store offset=4)
  ;; Function 6852
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<1ul>::__dispatch[abi:nn190106]<std::__2::__variant_detail::__dtor<std::__2::__variant_detail::__traits<SkPDFStructTree::Item, SkPDFStructTree::Stream>, (std::__2::__variant_detail::_Trait)1>::__destroy[abi:nn190106]()::'lambda'(auto&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPDFStructTree::Item, SkPDFStructTree::Stream>&>(auto, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, SkPDFStructTree::Item, SkPDFStructTree::Stream>&) | src/pdf/SkPDFTag.cpp | match: exact
  ;; Initial table slot: 6472
  (func $fn_6852 (type 2) (param i32 i32)
    local.get 1
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load
      call $free_if_nonzero_208
    end)
  ;; Function 6853
  ;; Public source: portable::bitwise_and_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 466
  (func $fn_6853 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    v128.and
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    v128.and
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    v128.and
    v128.store offset=32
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
  ;; Function 6854
  ;; Public source: portable::bitwise_and_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 465
  (func $fn_6854 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    v128.and
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    v128.and
    v128.store offset=16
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
  ;; Function 6855
  ;; Public source: SkPDFStructElem* SkArenaAlloc::allocUninitializedArray<SkPDFStructElem>(unsigned long)::'lambda'(char*)::__invoke(char*) | src/pdf/SkPDFTag.cpp | match: exact
  ;; Initial table slot: 6470
  (func $fn_6855 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 9
    i32.sub
    local.tee 0
    local.get 0
    i32.load align=1
    local.tee 1
    i32.const -80
    i32.mul
    i32.add
    local.set 2
    local.get 1
    if  ;; label = @1
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.const 80
        i32.mul
        i32.add
        call $fn_4190
        drop
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 6856
  ;; Initial table slot: 6469
  (func $fn_6856 (type 0) (param i32)
    i32.const 1868360
    call $fn_209
    drop)
  ;; Function 6857
  ;; Initial table slot: 6468
  (func $fn_6857 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 85
    i32.sub
    call $fn_4190)
  ;; Function 6858
  ;; Public source: std::__2::__function::__func<SkPDFStreamOut(std::__2::unique_ptr<SkPDFDict, std::__2::default_delete<SkPDFDict>>, std::__2::unique_ptr<SkStreamAsset, std::__2::default_delete<SkStreamAsset>>, SkPDFDocument*, SkPDFSteamCompressionEnabled)::$_0, std::__2::allocator<SkPDFStreamOut(std::__2::unique_ptr<SkPDFDict, std::__2::default_delete<SkPDFDict>>, std::__2::unique_ptr<SkStreamAsset, std::__2::default_delete<SkStreamAsset>>, SkPDFDocument*, SkPDFSteamCompressionEnabled)::$_0>, void ()>::operator()() | src/pdf/SkPDFTypes.cpp | match: likely
  ;; Initial table slot: 6467
  (func $fn_6858 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load8_u offset=12
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load offset=20
    call $fn_4202
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      if  ;; label = @2
        local.get 1
        i32.const 4
        i32.add
        call $fn_2291
        local.get 1
        i32.load offset=12
        drop
        local.get 1
        i32.load offset=4
        call $free
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=16
    call $fn_3943)
  ;; Function 6859
  ;; Public source: std::__2::__function::__func<SkPDFStreamOut(std::__2::unique_ptr<SkPDFDict, std::__2::default_delete<SkPDFDict>>, std::__2::unique_ptr<SkStreamAsset, std::__2::default_delete<SkStreamAsset>>, SkPDFDocument*, SkPDFSteamCompressionEnabled)::$_0, std::__2::allocator<SkPDFStreamOut(std::__2::unique_ptr<SkPDFDict, std::__2::default_delete<SkPDFDict>>, std::__2::unique_ptr<SkStreamAsset, std::__2::default_delete<SkStreamAsset>>, SkPDFDocument*, SkPDFSteamCompressionEnabled)::$_0>, void ()>::__clone(std::__2::__function::__base<void ()>*) const | src/pdf/SkPDFTypes.cpp | match: likely
  ;; Initial table slot: 6464
  (func $fn_6859 (type 2) (param i32 i32)
    local.get 1
    i32.const 1833592
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=20
    i32.store offset=20)
  ;; Function 6860
  ;; Public source: std::__2::__function::__func<SkPDFStreamOut(std::__2::unique_ptr<SkPDFDict, std::__2::default_delete<SkPDFDict>>, std::__2::unique_ptr<SkStreamAsset, std::__2::default_delete<SkStreamAsset>>, SkPDFDocument*, SkPDFSteamCompressionEnabled)::$_0, std::__2::allocator<SkPDFStreamOut(std::__2::unique_ptr<SkPDFDict, std::__2::default_delete<SkPDFDict>>, std::__2::unique_ptr<SkStreamAsset, std::__2::default_delete<SkStreamAsset>>, SkPDFDocument*, SkPDFSteamCompressionEnabled)::$_0>, void ()>::__clone() const | src/pdf/SkPDFTypes.cpp | match: likely
  ;; Initial table slot: 6463
  (func $fn_6860 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 24
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1833592
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=20
    i32.store offset=20
    local.get 1)
  ;; Function 6861
  ;; Public source: portable::bitwise_and_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 464
  (func $fn_6861 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    v128.and
    v128.store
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
  ;; Function 6862
  ;; Public source: portable::bitwise_and_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 463
  (func $fn_6862 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.set 13
    local.get 3
    local.get 12
    i32.load offset=4
    i32.add
    local.tee 14
    local.set 12
    loop  ;; label = @1
      local.get 13
      local.get 13
      v128.load
      local.get 12
      v128.load
      v128.and
      v128.store
      local.get 12
      i32.const 16
      i32.add
      local.set 12
      local.get 13
      i32.const 16
      i32.add
      local.tee 13
      local.get 14
      i32.ne
      br_if 0 (;@1;)
    end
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
  ;; Function 6863
  ;; Public source: portable::bitwise_and_imm_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 462
  (func $fn_6863 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i64 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 12
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    local.tee 13
    local.get 13
    v128.load
    local.get 12
    i32.wrap_i64
    i32x4.splat
    v128.and
    v128.store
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
  ;; Function 6864
  ;; Public source: SkPDFDict::~SkPDFDict() | match: likely
  ;; Initial table slot: 6459
  (func $fn_6864 (type 0) (param i32)
    local.get 0
    i32.load offset=4
    if  ;; label = @1
      local.get 0
      i32.const 4
      i32.add
      call $fn_2291
      local.get 0
      i32.load offset=12
      drop
      local.get 0
      i32.load offset=4
      call $free
    end
    local.get 0
    call $free)
  ;; Function 6865
  ;; Public source: portable::bitwise_and_imm_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 461
  (func $fn_6865 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i64 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 13
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    local.tee 12
    local.get 12
    v128.load
    local.get 13
    i32.wrap_i64
    i32x4.splat
    local.tee 14
    v128.and
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 14
    v128.and
    v128.store offset=16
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
  ;; Function 6866
  ;; Public source: SkPDFOptionalArray::emitObject(SkWStream*) const | src/pdf/SkPDFTypes.cpp | match: exact
  ;; Initial table slot: 6460
  (func $fn_6866 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.sub
    i32.const 8
    i32.eq
    if  ;; label = @1
      local.get 2
      local.get 1
      call $fn_1646
      return
    end
    local.get 1
    i32.const 70310
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 0
    i32.load offset=4
    local.tee 3
    local.get 0
    i32.load offset=8
    i32.ne
    if  ;; label = @1
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.get 1
        call $fn_1646
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.sub
        i32.const 3
        i32.shr_s
        local.tee 4
        i32.lt_u
        if  ;; label = @3
          local.get 1
          i32.const 115968
          i32.const 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.sub
          i32.const 3
          i32.shr_s
          local.set 4
        end
        local.get 2
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 70302
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop)
  ;; Function 6867
  ;; Public source: SkPDFArray::emitObject(SkWStream*) const | src/pdf/SkPDFTypes.cpp | match: exact
  ;; Initial table slot: 6454
  (func $fn_6867 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.const 70310
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 0
    i32.load offset=4
    local.tee 3
    local.get 0
    i32.load offset=8
    i32.ne
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.get 1
        call $fn_1646
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.sub
        i32.const 3
        i32.shr_s
        local.tee 4
        i32.lt_u
        if  ;; label = @3
          local.get 1
          i32.const 115968
          i32.const 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.sub
          i32.const 3
          i32.shr_s
          local.set 4
        end
        local.get 2
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 70302
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop)
  ;; Function 6868
  ;; Public source: portable::bitwise_and_imm_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 460
  (func $fn_6868 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128 i64)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 14
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    local.tee 12
    local.get 12
    v128.load
    local.get 14
    i32.wrap_i64
    i32x4.splat
    local.tee 13
    v128.and
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 13
    v128.and
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 13
    v128.and
    v128.store offset=32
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
  ;; Function 6869
  ;; Initial table slot: 6453
  (func $fn_6869 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.load offset=4100
    local.get 0
    i32.load offset=4112
    i32.add)
  ;; Function 6870
  ;; Initial table slot: 6452
  (func $fn_6870 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 4224
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.set 7
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        i32.const 4096
        local.get 3
        i32.load offset=4100
        local.tee 4
        i32.sub
        local.tee 5
        local.get 2
        local.get 2
        local.get 5
        i32.gt_u
        select
        local.tee 5
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.add
          i32.const 4
          i32.add
          local.get 1
          local.get 5
          memory.copy
        end
        local.get 0
        i32.load offset=4
        local.tee 3
        local.get 3
        i32.load offset=4100
        local.get 5
        i32.add
        local.tee 4
        i32.store offset=4100
        local.get 2
        local.get 5
        i32.sub
        local.set 2
        local.get 4
        i32.const 4096
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 4096
          i32.store offset=4108
          local.get 3
          local.get 3
          i32.const 4
          i32.add
          i32.store offset=4104
          local.get 3
          i32.const 4104
          i32.add
          local.set 8
          local.get 3
          i32.load
          local.set 4
          loop  ;; label = @4
            local.get 3
            i32.const 4224
            i32.store offset=4120
            local.get 3
            local.get 6
            i32.store offset=4116
            local.get 8
            i32.const 0
            call $fn_2072
            drop
            local.get 4
            local.get 6
            i32.const 4224
            local.get 3
            i32.load offset=4120
            i32.sub
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            local.get 3
            i32.load offset=4108
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4120
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.store offset=4100
        end
        local.get 1
        local.get 5
        i32.add
        local.set 1
        local.get 2
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 4224
    i32.add
    global.set 0
    local.get 7
    i32.const 0
    i32.ne)
  ;; Function 6871
  ;; Initial table slot: 6451
  (func $fn_6871 (type 0) (param i32)
    local.get 0
    call $fn_1896
    call $free)
  ;; Function 6872
  ;; Public source: void* (anonymous namespace)::skia_alloc_func<unsigned int>(void*, unsigned int, unsigned int) | src/pdf/SkDeflate.cpp | match: exact
  ;; Initial table slot: 6449
  (func $fn_6872 (type 5) (param i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    local.get 2
    i64.extend_i32_u
    local.get 1
    i64.extend_i32_u
    i64.mul
    i64.const 32
    i64.shr_u
    i64.eqz
    if (result i32)  ;; label = @1
      local.get 1
      local.get 2
      i32.mul
      i32.const 3
      call $fn_313
    else
      i32.const 0
    end)
  ;; Function 6873
  ;; Public source: portable::bitwise_and_imm_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 459
  (func $fn_6873 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128 i64)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 14
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    local.tee 12
    local.get 12
    v128.load
    local.get 14
    i32.wrap_i64
    i32x4.splat
    local.tee 13
    v128.and
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 13
    v128.and
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 13
    v128.and
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 13
    v128.and
    v128.store offset=48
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
  ;; Function 6874
  ;; Public source: portable::jump(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 458
  (func $fn_6874 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    local.get 0
    i32.load offset=4
    i32.load
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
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
    i32.load
    call_indirect (type 7))
  ;; Function 6875
  ;; Public source: portable::branch_if_no_active_lanes_eq(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 457
  (func $fn_6875 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    i32.const 1
    local.set 13
    local.get 0
    local.get 7
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=8
    v128.load
    local.get 12
    v128.load32_splat offset=4
    i32x4.eq
    v128.bitselect
    v128.any_true
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 12
      i32.load
    end
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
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
    i32.load
    call_indirect (type 7))
  ;; Function 6876
  ;; Public source: fcubic_dxdy_at_t(SkPoint const*, float, double) | src/pathops/SkPathOpsAsWinding.cpp | match: exact
  ;; Initial table slot: 6445
  (func $fn_6876 (type 27) (param i32 i32 f32 f64)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 4
    local.get 1
    i32.const 16
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=48
    local.get 4
    local.get 1
    i32.const 24
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=64
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    local.get 3
    call $fn_2321
    local.get 0
    local.get 4
    f64.load
    f32.demote_f64
    f32.store
    local.get 0
    local.get 4
    f64.load offset=8
    f32.demote_f64
    f32.store offset=4
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 6877
  ;; Public source: fconic_dxdy_at_t(SkPoint const*, float, double) | src/pathops/SkPathOpsAsWinding.cpp | match: exact
  ;; Initial table slot: 6444
  (func $fn_6877 (type 27) (param i32 i32 f32 f64)
    (local i32 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 1
    i32.const 16
    i32.add
    v128.load64_zero align=4
    local.set 5
    local.get 4
    local.get 2
    f32.store offset=64
    local.get 4
    local.get 5
    f64x2.promote_low_f32x4
    v128.store offset=48
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    local.get 3
    call $fn_2980
    local.get 0
    local.get 4
    f64.load
    f32.demote_f64
    f32.store
    local.get 0
    local.get 4
    f64.load offset=8
    f32.demote_f64
    f32.store offset=4
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 6878
  ;; Public source: fquad_dxdy_at_t(SkPoint const*, float, double) | src/pathops/SkPathOpsAsWinding.cpp | match: exact
  ;; Initial table slot: 6443
  (func $fn_6878 (type 27) (param i32 i32 f32 f64)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=16
    local.get 4
    local.get 1
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=32
    local.get 4
    local.get 1
    i32.const 16
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=48
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    local.get 3
    call $fn_2962
    local.get 0
    local.get 4
    f64.load
    f32.demote_f64
    f32.store
    local.get 0
    local.get 4
    f64.load offset=8
    f32.demote_f64
    f32.store offset=4
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6879
  ;; Public source: fline_dxdy_at_t(SkPoint const*, float, double) | src/pathops/SkPathOpsAsWinding.cpp | match: exact
  ;; Initial table slot: 6442
  (func $fn_6879 (type 27) (param i32 i32 f32 f64)
    local.get 0
    local.get 1
    f32.load offset=8
    local.get 1
    f32.load
    f32.sub
    f32.store
    local.get 0
    local.get 1
    f32.load offset=12
    local.get 1
    f32.load offset=4
    f32.sub
    f32.store offset=4)
  ;; Function 6880
  ;; Public source: portable::branch_if_no_lanes_active(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 456
  (func $fn_6880 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    i32.const 1
    local.set 12
    local.get 0
    local.get 7
    v128.any_true
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 0
      i32.load offset=4
      i32.load
    end
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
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
    i32.load
    call_indirect (type 7))
  ;; Function 6881
  ;; Public source: portable::branch_if_any_lanes_active(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 455
  (func $fn_6881 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    local.get 7
    v128.any_true
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load
    else
      i32.const 1
    end
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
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
    i32.load
    call_indirect (type 7))
  ;; Function 6882
  ;; Public source: portable::branch_if_all_lanes_active(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 454
  (func $fn_6882 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 7
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.load8_u
    i32x4.splat
    v128.const i32x4 0x00000001 0x00000002 0x00000003 0x00000004
    i32x4.lt_u
    v128.bitselect
    i32x4.all_true
    if (result i32)  ;; label = @1
      local.get 12
      i32.load
    else
      i32.const 1
    end
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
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
    i32.load
    call_indirect (type 7))
  ;; Function 6883
  ;; Initial table slot: 453
  (func $fn_6883 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    v128.andnot
    local.tee 6
    local.get 6
    local.get 5
    local.get 4
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6884
  ;; Initial table slot: 452
  (func $fn_6884 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.load offset=4
    local.get 6
    v128.store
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
  ;; Function 6885
  ;; Public source: ddcubic_xy_at_t(SkDCurve const&, double) | src/pathops/SkOpSegment.cpp | match: exact
  ;; Initial table slot: 6417
  (func $fn_6885 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    local.get 2
    call $fn_659)
  ;; Function 6886
  ;; Public source: ddconic_xy_at_t(SkDCurve const&, double) | src/pathops/SkOpSegment.cpp | match: exact
  ;; Initial table slot: 6416
  (func $fn_6886 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    local.get 2
    call $fn_845)
  ;; Function 6887
  ;; Public source: ddquad_xy_at_t(SkDCurve const&, double) | src/pathops/SkOpSegment.cpp | match: exact
  ;; Initial table slot: 6415
  (func $fn_6887 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    local.get 2
    call $fn_844)
  ;; Function 6888
  ;; Public source: ddline_xy_at_t(SkDCurve const&, double) | src/pathops/SkOpSegment.cpp | match: exact
  ;; Initial table slot: 6414
  (func $fn_6888 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    local.get 2
    call $fn_1083)
  ;; Function 6889
  ;; Public source: ddcubic_dxdy_at_t(SkDCurve const&, double) | src/pathops/SkOpSegment.cpp | match: exact
  ;; Initial table slot: 6413
  (func $fn_6889 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    local.get 2
    call $fn_2321)
  ;; Function 6890
  ;; Public source: ddconic_dxdy_at_t(SkDCurve const&, double) | src/pathops/SkOpSegment.cpp | match: exact
  ;; Initial table slot: 6412
  (func $fn_6890 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    local.get 2
    call $fn_2980)
  ;; Function 6891
  ;; Public source: ddquad_dxdy_at_t(SkDCurve const&, double) | src/pathops/SkOpSegment.cpp | match: exact
  ;; Initial table slot: 6411
  (func $fn_6891 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    local.get 2
    call $fn_2962)
  ;; Function 6892
  ;; Initial table slot: 451
  (func $fn_6892 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.load offset=4
    v128.load align=1
    local.tee 6
    local.get 6
    local.get 5
    local.get 4
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6893
  ;; Public source: ddline_dxdy_at_t(SkDCurve const&, double) | src/pathops/SkOpSegment.cpp | match: exact
  ;; Initial table slot: 6410
  (func $fn_6893 (type 29) (param i32 i32 f64)
    local.get 0
    local.get 1
    v128.load offset=16 align=8
    local.get 1
    v128.load align=8
    f64x2.sub
    v128.store align=8)
  ;; Function 6894
  ;; Public source: portable::continue_op(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 450
  (func $fn_6894 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 7
    v128.or
    v128.store
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 7
    v128.andnot
    local.tee 5
    local.get 6
    local.get 5
    local.get 6
    local.get 4
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6895
  ;; Public source: portable::case_op(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 449
  (func $fn_6895 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load offset=4
    i32.add
    local.tee 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load
    local.get 13
    v128.load32_splat
    i32x4.eq
    local.tee 7
    v128.bitselect
    v128.store offset=16
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 5
    local.get 7
    v128.bitselect
    local.tee 5
    local.get 6
    local.get 5
    local.get 6
    local.get 4
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6896
  ;; Public source: portable::merge_loop_mask(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 448
  (func $fn_6896 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load
    local.get 5
    v128.and
    local.tee 5
    local.get 6
    local.get 5
    local.get 6
    local.get 4
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6897
  ;; Public source: portable::reenable_loop_mask(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 447
  (func $fn_6897 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    v128.load
    local.get 5
    v128.or
    local.tee 5
    local.get 6
    local.get 5
    local.get 6
    local.get 4
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6898
  ;; Initial table slot: 446
  (func $fn_6898 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 7
    v128.andnot
    local.tee 5
    local.get 6
    local.get 5
    local.get 6
    local.get 4
    v128.and
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 6899
  ;; Initial table slot: 445
  (func $fn_6899 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.load offset=4
    local.get 5
    v128.store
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
