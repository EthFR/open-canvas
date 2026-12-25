  ;; Function 12300
  ;; Initial table slot: 8216
  (func $fn_12300 (type 0) (param i32)
    local.get 0
    call $fn_2757
    call $free)
  ;; Function 12301
  ;; Initial table slot: 8273
  (func $fn_12301 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=200
    i32.load offset=16
    call $fn_6206)
  ;; Function 12302
  ;; Initial table slot: 8246
  (func $fn_12302 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204
    i32.load offset=16
    call $fn_6206)
  ;; Function 12303
  ;; Public source: portable::cmple_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 690
  (func $fn_12303 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.le_s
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
  ;; Function 12304
  ;; Initial table slot: 8272
  (func $fn_12304 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=200
    i32.load offset=16
    i32.load offset=88)
  ;; Function 12305
  ;; Initial table slot: 8245
  (func $fn_12305 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204
    i32.load offset=16
    i32.load offset=88)
  ;; Function 12306
  ;; Initial table slot: 8271
  (func $fn_12306 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=200
    i32.load offset=16
    i32.load offset=56)
  ;; Function 12307
  ;; Initial table slot: 8244
  (func $fn_12307 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204
    i32.load offset=16
    i32.load offset=56)
  ;; Function 12308
  ;; Public source: non-virtual thunk to GrOpFlushState::detachAppliedClip() | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8264
  (func $fn_12308 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=192
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 1
      i64.load offset=16 align=4
      i64.store offset=16 align=4
      local.get 0
      local.get 1
      i32.load8_u offset=24
      i32.store8 offset=24
      local.get 0
      local.get 1
      i32.load offset=28
      local.tee 2
      i32.store offset=28
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 0
          local.get 1
          v128.load offset=32 align=4
          v128.store offset=32 align=4
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=32
        local.tee 2
        local.get 2
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 0
        local.get 2
        i32.store offset=32
      end
      local.get 0
      local.get 1
      i32.load offset=48
      i32.store offset=48
      local.get 1
      i32.load offset=52
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=52
      local.get 0
      local.get 2
      i32.store offset=52
      return
    end
    local.get 0
    i64.const 0
    i64.store offset=48 align=4
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i32.const 0
    i32.store8 offset=24
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
    v128.store offset=8 align=4
    local.get 0
    i64.const 2305843009750564864
    i64.store align=4)
  ;; Function 12309
  ;; Initial table slot: 8258
  (func $fn_12309 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 32
    i32.add
    local.get 1
    local.get 2
    i32.mul
    call $fn_1609)
  ;; Function 12310
  ;; Initial table slot: 8229
  (func $fn_12310 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 2
    i32.mul
    call $fn_1609)
  ;; Function 12311
  ;; Public source: non-virtual thunk to GrOpFlushState::putBackIndices(int) | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8257
  (func $fn_12311 (type 2) (param i32 i32)
    local.get 0
    i32.const 72
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    call $fn_1609)
  ;; Function 12312
  ;; Public source: GrOpFlushState::putBackIndices(int) | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8228
  (func $fn_12312 (type 2) (param i32 i32)
    local.get 0
    i32.const 76
    i32.add
    local.get 1
    i32.const 1
    i32.shl
    call $fn_1609)
  ;; Function 12313
  ;; Public source: portable::cmple_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 689
  (func $fn_12313 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.le_s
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
  ;; Function 12314
  ;; Initial table slot: 8254
  (func $fn_12314 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 72
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_3830)
  ;; Function 12315
  ;; Initial table slot: 8225
  (func $fn_12315 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 76
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_3830)
  ;; Function 12316
  ;; Initial table slot: 8253
  (func $fn_12316 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 32
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $fn_3832)
  ;; Function 12317
  ;; Initial table slot: 8224
  (func $fn_12317 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $fn_3832)
  ;; Function 12318
  ;; Initial table slot: 8252
  (func $fn_12318 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 72
    i32.add
    local.get 1
    local.get 2
    local.get 3
    call $fn_3831)
  ;; Function 12319
  ;; Initial table slot: 8223
  (func $fn_12319 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 76
    i32.add
    local.get 1
    local.get 2
    local.get 3
    call $fn_3831)
  ;; Function 12320
  ;; Initial table slot: 8251
  (func $fn_12320 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 32
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_3833)
  ;; Function 12321
  ;; Initial table slot: 8222
  (func $fn_12321 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    call $fn_3833)
  ;; Function 12322
  ;; Initial table slot: 8250
  (func $fn_12322 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=168
    local.get 0
    i32.const 4
    i32.add
    local.tee 7
    i32.const 33
    i32.const 4
    call $fn_261
    local.set 6
    local.get 0
    i32.load offset=8
    local.set 9
    local.get 0
    local.get 6
    i32.const 28
    i32.add
    i32.store offset=8
    local.get 7
    i32.const 8214
    local.get 6
    local.get 9
    i32.sub
    call $fn_262
    local.get 6
    i32.const 0
    i32.store offset=24
    local.get 6
    i64.const 0
    i64.store offset=16 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=172
      local.tee 7
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.store offset=168
        br 1 (;@1;)
      end
      local.get 7
      local.get 6
      i32.store offset=24
    end
    local.get 0
    local.get 6
    i32.store offset=172
    local.get 0
    i32.load offset=208
    local.tee 7
    local.get 7
    i64.load
    i64.const 1
    i64.add
    local.tee 10
    i64.store
    i32.const 0
    local.set 7
    local.get 1
    i32.load offset=40
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 4
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=40
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 6
    local.get 3
    i32.store offset=16
    local.get 6
    local.get 2
    i32.store offset=8
    local.get 6
    local.get 4
    i32.store offset=4
    local.get 6
    local.get 1
    i32.store
    local.get 0
    i32.load offset=192
    i32.load
    local.set 1
    local.get 6
    local.get 5
    i32.store8 offset=20
    local.get 6
    local.get 1
    i32.store offset=12
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 10
      i64.store offset=180
    end)
  ;; Function 12323
  ;; Initial table slot: 8214
  (func $fn_12323 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 33
    i32.sub
    local.tee 1
    i32.load
    i32.load offset=40
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 29
      i32.sub
      local.set 3
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 3
        i32.load
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 1
        i32.load
        i32.load offset=40
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1)
  ;; Function 12324
  ;; Public source: portable::cmple_imm_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 688
  (func $fn_12324 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    i32x4.le_s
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
  ;; Function 12325
  ;; Initial table slot: 8221
  (func $fn_12325 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=172
    local.get 0
    i32.const 8
    i32.add
    local.tee 7
    i32.const 33
    i32.const 4
    call $fn_261
    local.set 6
    local.get 0
    i32.load offset=12
    local.set 9
    local.get 0
    local.get 6
    i32.const 28
    i32.add
    i32.store offset=12
    local.get 7
    i32.const 8214
    local.get 6
    local.get 9
    i32.sub
    call $fn_262
    local.get 6
    i32.const 0
    i32.store offset=24
    local.get 6
    i64.const 0
    i64.store offset=16 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=176
      local.tee 7
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.store offset=172
        br 1 (;@1;)
      end
      local.get 7
      local.get 6
      i32.store offset=24
    end
    local.get 0
    local.get 6
    i32.store offset=176
    local.get 0
    i32.load offset=212
    local.tee 7
    local.get 7
    i64.load
    i64.const 1
    i64.add
    local.tee 10
    i64.store
    i32.const 0
    local.set 7
    local.get 1
    i32.load offset=40
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 4
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=40
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 6
    local.get 3
    i32.store offset=16
    local.get 6
    local.get 2
    i32.store offset=8
    local.get 6
    local.get 4
    i32.store offset=4
    local.get 6
    local.get 1
    i32.store
    local.get 0
    i32.load offset=196
    i32.load
    local.set 1
    local.get 6
    local.get 5
    i32.store8 offset=20
    local.get 6
    local.get 1
    i32.store offset=12
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 10
      i64.store offset=184
    end)
  ;; Function 12326
  ;; Initial table slot: 8218
  (func $fn_12326 (type 58) (param i32 i32) (result i64)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 8
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 5
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=24
        br 1 (;@1;)
      end
      local.get 1
      local.get 5
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.const 8
        i32.add
        local.tee 1
        i32.store offset=24
        local.get 5
        local.get 1
        local.get 5
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 3
      local.get 5
      i32.store offset=24
      local.get 1
      i32.const 0
      i32.store offset=16
    end
    local.get 3
    local.get 0
    i32.load offset=212
    i64.load
    i64.const 1
    i64.add
    i64.store offset=32
    local.get 3
    local.get 3
    i32.const 32
    i32.add
    i32.store offset=44
    local.get 3
    local.get 3
    i32.const 8
    i32.add
    i32.store offset=40
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.const 45
    i32.const 8
    call $fn_261
    local.set 4
    local.get 2
    i32.load offset=4
    local.set 1
    local.get 2
    local.get 4
    i32.const 40
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 8212
    local.get 4
    local.get 1
    i32.sub
    call $fn_262
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load offset=40
          local.tee 1
          i32.load offset=16
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load offset=44
            i64.load
            local.set 6
            br 1 (;@3;)
          end
          local.get 1
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 5
            local.get 2
            i32.store offset=24
            local.get 1
            i32.const 0
            i32.store offset=16
            local.get 3
            i32.load offset=44
            i64.load
            local.set 6
            br 2 (;@2;)
          end
          local.get 5
          local.get 5
          i32.const 8
          i32.add
          local.tee 1
          i32.store offset=24
          local.get 2
          local.get 1
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 2)
          local.get 3
          i32.load offset=44
          i64.load
          local.set 6
          local.get 5
          i32.load offset=24
          local.tee 2
          br_if 1 (;@2;)
        end
        local.get 4
        i32.const 0
        i32.store offset=32
        local.get 4
        local.get 6
        i64.store offset=24
        local.get 4
        i32.const 0
        i32.store offset=16
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 8
          i32.add
          local.tee 1
          local.get 2
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.store offset=16
            local.get 2
            local.get 4
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 2)
            local.get 5
            i32.load offset=24
            local.set 2
            local.get 4
            i32.const 0
            i32.store offset=32
            local.get 4
            local.get 6
            i64.store offset=24
            local.get 1
            local.get 2
            i32.ne
            br_if 1 (;@3;)
            i32.const 16
            br 2 (;@2;)
          end
          local.get 4
          i32.const 0
          i32.store offset=32
          local.get 4
          local.get 6
          i64.store offset=24
          local.get 4
          local.get 2
          i32.store offset=16
          br 2 (;@1;)
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 1
      local.get 2
      local.get 2
      i32.load
      local.get 1
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 4
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=168
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.store offset=164
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.store offset=32
    end
    local.get 0
    local.get 2
    i32.store offset=168
    local.get 2
    i64.load offset=24
    block  ;; label = @1
      local.get 3
      i32.load offset=24
      local.tee 1
      local.get 3
      i32.const 8
      i32.add
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 0
      local.get 1
      local.get 1
      i32.load
      local.get 0
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12327
  ;; Initial table slot: 8239
  (func $fn_12327 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=196
    i32.load offset=64)
  ;; Function 12328
  ;; Initial table slot: 8238
  (func $fn_12328 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=196
    i32.load offset=60)
  ;; Function 12329
  ;; Initial table slot: 8234
  (func $fn_12329 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=196
    i32.load8_u offset=12)
  ;; Function 12330
  ;; Initial table slot: 8232
  (func $fn_12330 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=196
    i32.load offset=4)
  ;; Function 12331
  ;; Public source: portable::cmple_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 687
  (func $fn_12331 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    f32x4.le
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    f32x4.le
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    f32x4.le
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    f32x4.le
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
  ;; Function 12332
  ;; Initial table slot: 8269
  (func $fn_12332 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=200
    i32.load offset=16
    i32.load offset=8
    i32.load offset=128)
  ;; Function 12333
  ;; Initial table slot: 8242
  (func $fn_12333 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204
    i32.load offset=16
    i32.load offset=8
    i32.load offset=128)
  ;; Function 12334
  ;; Initial table slot: 8275
  (func $fn_12334 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=200
    i32.load offset=8)
  ;; Function 12335
  ;; Initial table slot: 8241
  (func $fn_12335 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=204
    i32.load offset=8)
  ;; Function 12336
  ;; Initial table slot: 8206
  (func $fn_12336 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=60
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.load offset=8
        i32.store offset=12
        local.get 1
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 0
          i32.load offset=60
          local.set 1
        end
        local.get 5
        local.get 2
        i32.store offset=8
        local.get 5
        i32.const 4
        i32.add
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 2)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 5
        i32.load offset=12
        local.set 4
        local.get 5
        i32.load offset=8
        local.set 1
        local.get 5
        i32.const 0
        i32.store offset=8
        local.get 2
        local.get 1
        i32.store offset=12
        local.get 5
        i32.load offset=4
        local.set 1
        local.get 5
        i32.const 0
        i32.store offset=4
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 2
        i32.load offset=12
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 4
        i32.load offset=120
        local.set 1
        local.get 4
        local.get 3
        i32.store offset=120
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
        i32.const 64
        call $allocate_or_abort_207
        local.set 1
        local.get 4
        i32.load offset=116
        local.set 3
        local.get 1
        i32.const 0
        i32.store8
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 1
        local.get 3
        i32.store offset=32
        local.get 1
        i64.const 4194304
        i64.store offset=24 align=4
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        local.get 3
        i32.store offset=60
        local.get 1
        i32.const 0
        i32.store offset=56
        local.get 1
        i32.const 0
        i32.store8 offset=52
        local.get 1
        i64.const 4294967297
        i64.store offset=44 align=4
        local.get 1
        i64.const 0
        i64.store offset=36 align=4
        block  ;; label = @3
          i32.const 1868560
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1868560
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 28
          call $allocate_or_abort_207
          local.tee 3
          i32.const 0
          i32.store offset=12
          local.get 3
          i64.const 0
          i64.store offset=4 align=4
          local.get 3
          i32.const 4
          i32.store
          local.get 3
          i32.const 0
          i32.store offset=24
          local.get 3
          i32.const 0
          i32.store8 offset=20
          local.get 3
          i32.const 1
          i32.store offset=16
          i32.const 1868556
          local.get 3
          i32.store
          i32.const 1868560
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1868556
        i32.load
        local.tee 3
        i32.const 16
        i32.add
        local.set 6
        local.get 3
        i32.const 1
        i32.atomic.rmw.sub offset=16
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 6
          call $fn_253
        end
        local.get 1
        i32.const 36
        i32.add
        local.set 7
        local.get 3
        call $fn_238
        block  ;; label = @3
          local.get 3
          i32.load offset=12
          local.tee 8
          if  ;; label = @4
            local.get 3
            i32.load offset=4
            local.get 8
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 7
            i32.store
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=16
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.const 1
              call $fn_255
            end
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 4
        i32.load offset=124
        local.set 3
        local.get 4
        local.get 1
        i32.store offset=124
        local.get 3
        if  ;; label = @3
          local.get 3
          call $fn_3697
        end
        i32.const 5164
        call $allocate_or_abort_207
        local.tee 1
        i32.const 0
        i32.store8
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.const 5144
        i32.add
        local.get 1
        i32.const 24
        i32.add
        i32.const 5120
        i32.const 5120
        call $fn_375
        drop
        local.get 1
        i32.const 0
        i32.store offset=5160
        local.get 4
        i32.load offset=128
        local.set 3
        local.get 4
        local.get 1
        i32.store offset=128
        local.get 3
        if  ;; label = @3
          local.get 3
          call $fn_3700
          call $free
        end
        local.get 2
        i32.load offset=8
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 4
        i32.load offset=132
        local.set 1
        local.get 4
        local.get 3
        i32.store offset=132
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
        block  ;; label = @3
          local.get 2
          i32.load offset=8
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 5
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
        block  ;; label = @3
          local.get 5
          i32.load offset=8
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
        call $fn_6129
        i32.eqz
        br_if 0 (;@2;)
        i32.const 36
        call $allocate_or_abort_207
        local.tee 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 1
        v128.const i32x4 0x00200000 0x00000000 0x00000800 0x00000000
        v128.store offset=20 align=4
        local.get 1
        i32.const 0
        i32.store offset=16
        local.get 0
        i32.load offset=56
        local.set 2
        local.get 0
        local.get 1
        i32.store offset=56
        local.get 2
        if  ;; label = @3
          local.get 2
          call $fn_6419
          call $free
        end
        local.get 0
        i32.load offset=48
        local.set 4
        local.get 0
        i32.load offset=8
        i32.load offset=116
        local.set 3
        i32.const 160
        call $allocate_or_abort_207
        local.tee 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 1
        i32.const 12
        i32.add
        i32.const 0
        i32.store offset=12
        local.get 1
        i64.const 0
        i64.store offset=16 align=4
        local.get 1
        i32.const 4
        i32.store offset=12
        local.get 1
        i32.const 28
        i32.add
        i32.const 0
        i32.store offset=12
        local.get 1
        i64.const 0
        i64.store offset=32 align=4
        local.get 1
        i32.const 4
        i32.store offset=28
        local.get 1
        i64.const 0
        i64.store offset=60 align=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=44 align=4
        local.get 1
        i64.const 1152921504606846976
        i64.store offset=68 align=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=76 align=4
        local.get 1
        local.get 3
        i32.store offset=116
        local.get 1
        i32.const 0
        i32.store offset=112
        local.get 1
        i32.const 0
        i32.store8 offset=108
        local.get 1
        i64.const 4294967297
        i64.store offset=100 align=4
        local.get 1
        i64.const 0
        i64.store offset=92 align=4
        block  ;; label = @3
          i32.const 1870676
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1870676
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 28
          call $allocate_or_abort_207
          local.tee 2
          i32.const 0
          i32.store offset=12
          local.get 2
          i64.const 0
          i64.store offset=4 align=4
          local.get 2
          i32.const 4
          i32.store
          local.get 2
          i32.const 0
          i32.store offset=24
          local.get 2
          i32.const 0
          i32.store8 offset=20
          local.get 2
          i32.const 1
          i32.store offset=16
          i32.const 1870672
          local.get 2
          i32.store
          i32.const 1870676
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1870672
        i32.load
        local.tee 2
        i32.const 16
        i32.add
        local.set 6
        local.get 2
        i32.const 1
        i32.atomic.rmw.sub offset=16
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 6
          call $fn_253
        end
        local.get 1
        i32.const 92
        i32.add
        local.set 7
        local.get 2
        call $fn_238
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee 8
          if  ;; label = @4
            local.get 2
            i32.load offset=4
            local.get 8
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 7
            i32.store
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=16
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.const 1
              call $fn_255
            end
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 1
        local.get 4
        i32.store offset=144
        local.get 1
        i32.const 0
        i32.store offset=140
        local.get 1
        i32.const 0
        i32.store8 offset=136
        local.get 1
        i64.const 4294967297
        i64.store offset=128 align=4
        local.get 1
        i64.const 0
        i64.store offset=120 align=4
        block  ;; label = @3
          i32.const 1870684
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1870684
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 28
          call $allocate_or_abort_207
          local.tee 2
          i32.const 0
          i32.store offset=12
          local.get 2
          i64.const 0
          i64.store offset=4 align=4
          local.get 2
          i32.const 4
          i32.store
          local.get 2
          i32.const 0
          i32.store offset=24
          local.get 2
          i32.const 0
          i32.store8 offset=20
          local.get 2
          i32.const 1
          i32.store offset=16
          i32.const 1870680
          local.get 2
          i32.store
          i32.const 1870684
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1870680
        i32.load
        local.tee 2
        i32.const 16
        i32.add
        local.set 6
        local.get 2
        i32.const 1
        i32.atomic.rmw.sub offset=16
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 6
          call $fn_253
        end
        local.get 1
        i32.const 120
        i32.add
        local.set 7
        local.get 2
        call $fn_238
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee 8
          if  ;; label = @4
            local.get 2
            i32.load offset=4
            local.get 8
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 7
            i32.store
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=16
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.const 1
              call $fn_255
            end
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 1
        local.get 0
        i32.const 12
        i32.add
        i32.store offset=156
        local.get 1
        local.get 3
        i32.store offset=152
        local.get 1
        local.get 4
        i32.store offset=148
        local.get 0
        i32.load offset=64
        local.set 2
        local.get 0
        local.get 1
        i32.store offset=64
        local.get 2
        if  ;; label = @3
          local.get 2
          call $fn_6115
          call $free
          local.get 0
          i32.load offset=64
          local.set 1
        end
        local.get 1
        local.get 0
        i32.load offset=32
        i32.store
        local.get 1
        local.get 0
        i32.load offset=8
        i32.load offset=128
        i32.store offset=4
        local.get 0
        i32.load offset=64
        local.set 4
        local.get 0
        i32.load offset=60
        local.set 2
        i32.const 20
        call $allocate_or_abort_207
        local.tee 1
        i32.const 0
        i32.store offset=16
        local.get 1
        i64.const 0
        i64.store offset=8 align=4
        local.get 1
        local.get 2
        i32.store offset=4
        local.get 1
        local.get 4
        i32.store
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 4
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 1
          i32.load offset=8
          local.set 2
          local.get 1
          local.get 4
          i32.store offset=8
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
        end
        local.get 0
        i32.load offset=68
        local.set 2
        local.get 0
        local.get 1
        i32.store offset=68
        local.get 2
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=16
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
            call $fn_241
          end
          block  ;; label = @4
            local.get 2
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
            call $fn_241
          end
          block  ;; label = @4
            local.get 2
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
          local.get 2
          call $free
        end
        local.get 0
        i32.load offset=48
        local.set 2
        i32.const 36
        call $allocate_or_abort_207
        local.tee 1
        local.get 2
        i32.store offset=24
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.const 0
        i32.store8 offset=16
        local.get 1
        i64.const 4294967297
        i64.store offset=8 align=4
        local.get 1
        i64.const 0
        i64.store align=4
        call $fn_3798
        local.tee 2
        i32.const 16
        i32.add
        local.set 4
        local.get 2
        i32.const 1
        i32.atomic.rmw.sub offset=16
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 4
          call $fn_253
        end
        local.get 2
        call $fn_238
        local.get 2
        i32.load offset=12
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.get 1
        i32.store
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=16
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          i32.const 1
          call $fn_255
        end
        local.get 1
        i32.const 0
        i32.store8 offset=32
        local.get 1
        i32.const 0
        i32.store offset=28
        local.get 0
        i32.load offset=84
        local.set 2
        local.get 0
        local.get 1
        i32.store offset=84
        local.get 2
        if  ;; label = @3
          local.get 2
          call $fn_3742
          call $free
        end
        local.get 0
        i32.const 0
        i32.store8 offset=76
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          i32.load offset=20
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          i32.const 8
          call $allocate_or_abort_207
          local.tee 2
          local.get 1
          i32.store offset=4
          local.get 2
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=52
          local.set 1
          local.get 0
          local.get 2
          i32.store offset=52
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          call $fn_6415
          local.get 1
          call $free
        end
        local.get 0
        local.get 0
        i32.load offset=8
        i32.load offset=24
        i32.store offset=80
        i32.const 0
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          i32.load offset=44
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          i32.load offset=120
          i32.load offset=12
          local.tee 2
          i32.load8_u
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load8_u offset=13
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 1
        end
        local.get 0
        i32.load offset=32
        local.set 4
        local.get 0
        i32.load offset=8
        local.set 3
        i32.const 56
        call $allocate_or_abort_207
        local.set 2
        local.get 3
        i32.load offset=36
        local.set 6
        local.get 3
        i32.load8_u offset=109
        local.set 3
        local.get 2
        i64.const 0
        i64.store offset=20 align=4
        local.get 2
        local.get 1
        i32.store8 offset=16
        local.get 2
        i64.const 1
        i64.store offset=8
        local.get 2
        local.get 4
        i32.store offset=36
        local.get 2
        local.get 3
        i32.store8 offset=32
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 2
        i32.const 1839096
        i32.store
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        local.get 4
        i32.load
        i32.store offset=12
        local.get 1
        i32.load offset=12
        i32.load offset=8
        i32.load offset=120
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 4
        i32.store offset=40
        local.get 1
        i32.const 16
        i32.add
        global.set 0
        local.get 2
        i32.const 44
        i32.add
        local.get 2
        i32.load offset=40
        i32.load offset=52
        local.get 6
        call $fn_3817
        drop
        local.get 2
        local.set 1
        local.get 0
        i32.load offset=88
        local.set 2
        local.get 0
        local.get 1
        i32.store offset=88
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          local.get 0
          i32.load offset=88
          local.set 1
        end
        local.get 5
        local.get 0
        i32.store offset=12
        local.get 5
        i32.const 12
        i32.add
        local.get 1
        call $fn_3714
        i32.const 1
        local.set 9
      end
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      local.get 9
      return
    end
    unreachable)
  ;; Function 12337
  ;; Initial table slot: 8209
  (func $fn_12337 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.atomic.load8_u offset=136
      br_if 0 (;@1;)
      i32.const 0
      local.set 1
      local.get 0
      i32.load offset=60
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=28
      call_indirect (type 0)
      i32.const 1
      local.set 1
    end
    local.get 1)
  ;; Function 12338
  ;; Public source: portable::cmple_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 686
  (func $fn_12338 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    f32x4.le
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    f32x4.le
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    f32x4.le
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
  ;; Function 12339
  ;; Initial table slot: 8208
  (func $fn_12339 (type 0) (param i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.atomic.load8_u offset=136
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      br_if 0 (;@1;)
      local.get 0
      call $fn_3715
      local.get 0
      i32.load offset=8
      i32.load offset=120
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load offset=60
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=20
        i32.const 128
        i32.and
        i32.const 1
        local.get 0
        local.get 0
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        select
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=60
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=72
        call_indirect (type 0)
        local.get 0
        i32.load offset=60
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=68
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=56
      call $via_gr_context_free_gpu_resources_6418
      local.get 0
      i32.load offset=84
      local.tee 3
      i32.const 1
      i32.store8 offset=32
      local.get 3
      i32.load offset=28
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          local.tee 2
          i32.load
          local.set 1
          block  ;; label = @4
            local.get 2
            i32.load offset=4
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
            call $fn_241
          end
          local.get 2
          call $free
          local.get 1
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 0
      i32.store offset=28
      local.get 0
      i32.load offset=68
      i64.const 0
      i64.store align=4
      local.get 0
      i32.load offset=64
      local.tee 1
      i32.load offset=40
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load offset=32
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          i32.load
          local.tee 2
          call $fn_6103
          block  ;; label = @4
            local.get 2
            i32.atomic.load offset=4
            br_if 0 (;@4;)
            local.get 2
            i32.atomic.load offset=8
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=16
            call_indirect (type 0)
          end
          local.get 1
          i32.load offset=40
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          local.tee 2
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              i32.const 0
              i32.le_s
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=16
              i32.load
              local.tee 2
              call $fn_6103
              block  ;; label = @6
                local.get 2
                i32.atomic.load offset=4
                br_if 0 (;@6;)
                local.get 2
                i32.atomic.load offset=8
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load
                i32.load offset=16
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=24
              local.tee 2
              br_if 0 (;@5;)
            end
          end
          local.get 1
          i32.load offset=4
          call $fn_3699
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 0
      i32.load offset=60
      local.tee 1
      i32.const 0
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 2)
      local.get 0
      i32.load offset=92
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_1419
      end
      local.get 0
      i32.load offset=88
      call $fn_2795
    end)
  ;; Function 12340
  ;; Initial table slot: 8204
  (func $fn_12340 (type 0) (param i32)
    local.get 0
    call $fn_6209
    call $free)
  ;; Function 12341
  ;; Public source: GrOpsRenderPass::onDrawIndexedIndirect(GrBuffer const*, unsigned long, int) | src/gpu/ganesh/gl/GrGLOpsRenderPass.cpp (shared by several files) | match: likely
  ;; Initial table slot: 8201
  (func $fn_12341 (type 6) (param i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 215
    i32.store offset=4
    local.get 0
    i32.const 56321
    i32.store
    i32.const 125648
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 12342
  ;; Public source: GrOpsRenderPass::onDrawIndirect(GrBuffer const*, unsigned long, int) | src/gpu/ganesh/gl/GrGLOpsRenderPass.cpp (shared by several files) | match: likely
  ;; Initial table slot: 8200
  (func $fn_12342 (type 6) (param i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 212
    i32.store offset=4
    local.get 0
    i32.const 56321
    i32.store
    i32.const 125648
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 12343
  ;; Public source: GrOpsRenderPass::onExecuteDrawable(std::__2::unique_ptr<SkDrawable::GpuDrawHandler, std::__2::default_delete<SkDrawable::GpuDrawHandler>>) | src/gpu/ganesh/gl/GrGLOpsRenderPass.cpp (shared by several files) | match: exact
  ;; Initial table slot: 8202
  (func $fn_12343 (type 3) (param i32 i32) (result i32)
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    i32.const 1)
  ;; Function 12344
  ;; Public source: GrOpsRenderPass::~GrOpsRenderPass() | src/gpu/ganesh/gl/GrGLOpsRenderPass.cpp (shared by several files) | match: exact
  ;; Initial table slot: 8196
  (func $fn_12344 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1845840
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 12345
  ;; Public source: skgpu::StringKeyBuilder::appendComment(char const*) | src/gpu/ganesh/GrProgramDesc.cpp | match: exact
  ;; Initial table slot: 8195
  (func $fn_12345 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store
    local.get 0
    i32.const 16
    i32.add
    i32.const 116820
    local.get 2
    call $fn_291
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12346
  ;; Public source: portable::cmple_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 685
  (func $fn_12346 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    f32x4.le
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    f32x4.le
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
  ;; Function 12347
  ;; Public source: skgpu::StringKeyBuilder::addBits(unsigned int, unsigned int, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/gpu/ganesh/GrProgramDesc.cpp | match: exact
  ;; Initial table slot: 8194
  (func $fn_12347 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 5
    local.get 1
    i32.add
    local.tee 6
    i32.store offset=12
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 5
    i32.shl
    i32.or
    i32.store offset=8
    local.get 6
    i32.const 32
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.const 8
      i32.add
      call $fn_645
      local.get 0
      local.get 0
      i32.load offset=12
      i32.const 32
      i32.sub
      local.tee 5
      i32.store offset=12
      local.get 0
      local.get 2
      local.get 1
      local.get 5
      i32.sub
      i32.shr_u
      i32.const 0
      local.get 5
      select
      i32.store offset=8
    end
    local.get 3
    i64.load align=4
    local.set 7
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 7
    i64.const 32
    i64.rotl
    i64.store
    local.get 0
    i32.const 16
    i32.add
    i32.const 116315
    local.get 4
    call $fn_291
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12348
  ;; Public source: skgpu::StringKeyBuilder::~StringKeyBuilder() | match: likely
  ;; Initial table slot: 8193
  (func $fn_12348 (type 0) (param i32)
    local.get 0
    i32.const 1845816
    i32.store
    local.get 0
    i32.const 16
    i32.add
    call $fn_209
    drop
    local.get 0
    call $free)
  ;; Function 12349
  ;; Public source: skgpu::KeyBuilder::addBits(unsigned int, unsigned int, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/gpu/ganesh/GrProgramDesc.cpp | match: exact
  ;; Initial table slot: 8190
  (func $fn_12349 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 3
    local.get 1
    i32.add
    local.tee 4
    i32.store offset=12
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 3
    i32.shl
    i32.or
    i32.store offset=8
    local.get 4
    i32.const 32
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.const 8
      i32.add
      call $fn_645
      local.get 0
      local.get 0
      i32.load offset=12
      i32.const 32
      i32.sub
      local.tee 3
      i32.store offset=12
      local.get 0
      local.get 2
      local.get 1
      local.get 3
      i32.sub
      i32.shr_u
      i32.const 0
      local.get 3
      select
      i32.store offset=8
    end)
  ;; Function 12350
  ;; Public source: skgpu::StringKeyBuilder::~StringKeyBuilder() | src/gpu/ganesh/GrProgramDesc.cpp | match: exact
  ;; Initial table slot: 8192
  (func $fn_12350 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1845816
    i32.store
    local.get 0
    i32.const 16
    i32.add
    call $fn_209
    drop
    local.get 0
    i32.const 1845792
    i32.store
    local.get 0)
  ;; Function 12351
  ;; Public source: skgpu::KeyBuilder::~KeyBuilder() | src/gpu/ganesh/GrProgramDesc.cpp | match: exact
  ;; Initial table slot: 8188
  (func $fn_12351 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1845792
    i32.store
    local.get 0)
  ;; Function 12352
  ;; Initial table slot: 8172
  (func $fn_12352 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 352
    i32.sub
    local.tee 9
    global.set 0
    local.get 4
    if  ;; label = @1
      i32.const 48
      call $allocate_or_abort_207
      local.tee 6
      local.get 5
      i32.store offset=24
      local.get 6
      i32.const 1
      i32.store
      local.get 6
      i32.const 1
      i32.store8 offset=28
      local.get 6
      i32.const 0
      i32.store offset=20
      local.get 6
      i64.const 0
      i64.store offset=12 align=4
      local.get 6
      local.get 4
      i32.store offset=8
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      i32.load offset=280
      local.tee 10
      local.get 10
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.get 0
      i32.load offset=24
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.get 0
      i32.load offset=28
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      call $fn_1593
      local.tee 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 4
      local.get 4
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 13
      i32.eqz
      br_if 0 (;@1;)
      local.get 13
      local.get 13
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 4
      i32.add
      i32.const 1
      i32.atomic.rmw.add
      drop
      block  ;; label = @2
        local.get 13
        local.get 13
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=8
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 7
        i32.load8_u offset=121
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 9
        i32.const 24
        i32.add
        local.tee 4
        local.get 7
        local.get 7
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 9
        i32.const 248
        i32.add
        local.tee 12
        local.get 1
        call $fn_1077
        local.get 4
        local.get 12
        call $fn_2228
        local.get 12
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 12
          local.get 12
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 12
        i32.const 0
        i32.store8 offset=80
        local.get 4
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 4
        i32.const 0
        i32.store8 offset=80
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        i32.const 0
        local.set 7
        block  ;; label = @3
          local.get 4
          i32.load8_u
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=28
          local.get 1
          i32.load offset=28
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 40
          i32.add
          local.get 1
          i32.const 40
          i32.add
          local.get 4
          i32.load offset=40
          i32.load offset=12
          call_indirect (type 3)
          local.set 7
        end
        local.get 4
        call $fn_1869
        local.get 7
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=56
        call_indirect (type 1)
        i32.load offset=12
        local.set 8
        local.get 4
        local.get 0
        call $via_surface_get_canvas_860
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 9
        i32.load offset=28
        local.tee 5
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 5
        i32.const 2
        i32.shl
        i32.const 872392
        i32.add
        i32.load
        local.set 15
        local.get 4
        call $fn_211
        drop
        local.get 10
        i32.load offset=8
        i32.load offset=120
        local.set 5
        global.get 0
        i32.const 112
        i32.sub
        local.tee 7
        global.set 0
        local.get 1
        i32.load8_u
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 7
          i32.const 8
          i32.add
          local.tee 11
          local.get 1
          call $fn_1077
          block  ;; label = @4
            local.get 7
            i32.load8_u offset=104
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 15
            local.get 11
            call $fn_2839
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 15
            local.get 11
            local.get 8
            local.get 5
            i32.load
            i32.load offset=28
            call_indirect (type 8)
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 11
            local.get 1
            i32.load offset=32
            local.get 5
            i32.load
            i32.load offset=16
            call_indirect (type 5)
            local.set 14
          end
          local.get 7
          i32.const 8
          i32.add
          local.tee 5
          i32.load8_u offset=80
          i32.const 1
          i32.eq
          if  ;; label = @4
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
        end
        local.get 7
        i32.const 112
        i32.add
        global.set 0
        local.get 14
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=52
        i32.load offset=8
        local.tee 5
        if  ;; label = @3
          local.get 5
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 4
        local.get 5
        i32.store
        local.get 10
        i32.load offset=32
        local.set 14
        local.get 9
        local.get 6
        i32.store offset=20
        global.get 0
        i32.const 128
        i32.sub
        local.tee 7
        global.set 0
        block  ;; label = @3
          local.get 14
          i32.load
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          if  ;; label = @4
            local.get 12
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 14
          i32.load
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 12
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 14
          i32.load
          i32.load offset=8
          i32.load offset=120
          local.get 4
          i32.load offset=68
          local.set 5
          local.get 7
          i32.const 24
          i32.add
          local.tee 6
          local.get 1
          call $fn_1077
          local.get 7
          local.get 1
          i32.load offset=4
          i32.store offset=16
          local.get 7
          local.get 1
          i32.load offset=8
          i32.store offset=20
          local.get 7
          local.get 7
          i64.load offset=16 align=4
          i64.store
          local.get 8
          local.get 6
          local.get 7
          call $fn_2227
          local.set 4
          local.get 6
          i32.load8_u offset=80
          i32.const 1
          i32.eq
          if  ;; label = @4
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
          local.get 4
          i32.eqz
          if  ;; label = @4
            local.get 12
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 7
          i32.const 24
          i32.add
          local.set 6
          block  ;; label = @4
            local.get 5
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 5
            i32.load offset=4
            local.set 10
            global.get 0
            i32.const 224
            i32.sub
            local.tee 5
            global.set 0
            local.get 10
            i32.load offset=12
            local.tee 11
            if  ;; label = @5
              local.get 10
              local.get 11
              local.get 10
              i32.load
              i32.load offset=152
              call_indirect (type 2)
              local.get 10
              i32.const 0
              i32.store offset=12
            end
            block  ;; label = @5
              local.get 4
              i32.const 0
              i32.le_s
              if  ;; label = @6
                local.get 6
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              local.get 10
              i32.load offset=8
              local.set 11
              local.get 5
              i32.const 120
              i32.add
              local.tee 8
              local.get 1
              call $fn_1077
              block  ;; label = @6
                block  ;; label = @7
                  local.get 11
                  local.get 8
                  local.get 1
                  i32.load offset=32
                  local.get 11
                  i32.load
                  i32.load offset=16
                  call_indirect (type 5)
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.load8_u offset=80
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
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
                    br 1 (;@7;)
                  end
                  local.get 5
                  i32.const 16
                  i32.add
                  local.tee 8
                  local.get 1
                  call $fn_1077
                  local.get 11
                  local.get 8
                  local.get 4
                  local.get 11
                  i32.load
                  i32.load offset=32
                  call_indirect (type 5)
                  local.get 8
                  i32.load8_u offset=80
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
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
                  local.get 5
                  i32.const 120
                  i32.add
                  local.tee 8
                  i32.load8_u offset=80
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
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
                  br_if 1 (;@6;)
                end
                local.get 6
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 11
                i32.load offset=40
                local.tee 8
                local.get 1
                i32.load offset=4
                i32.ge_s
                if  ;; label = @7
                  local.get 1
                  i32.load offset=8
                  local.get 8
                  i32.le_s
                  br_if 1 (;@6;)
                end
                local.get 6
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              local.get 5
              i32.const 120
              i32.add
              local.tee 8
              local.get 1
              call $fn_1077
              local.get 5
              local.get 1
              i32.load offset=4
              i32.store offset=8
              local.get 5
              local.get 1
              i32.load offset=8
              i32.store offset=12
              local.get 5
              local.get 5
              i64.load offset=8 align=4
              i64.store
              local.get 11
              local.get 4
              local.get 8
              local.get 5
              call $fn_2227
              local.set 4
              local.get 8
              i32.load8_u offset=80
              i32.const 1
              i32.eq
              if  ;; label = @6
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
              local.get 4
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              local.get 6
              local.get 10
              local.get 1
              local.get 4
              i32.const 0
              i32.const 0
              local.get 10
              i32.load
              i32.load offset=176
              call_indirect (type 11)
              local.get 4
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              local.get 6
              i32.load
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              i32.load8_u offset=17
              i32.const 64
              i32.and
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 1
              local.get 1
              i32.load
              i32.load offset=56
              call_indirect (type 1)
              local.tee 1
              local.get 1
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 1
              local.get 1
              i32.load offset=148
              i32.const 4
              i32.or
              i32.store offset=148
            end
            local.get 5
            i32.const 224
            i32.add
            global.set 0
          end
          local.get 7
          i32.load offset=24
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 12
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.load offset=20
              local.tee 4
              i32.eqz
              if  ;; label = @6
                i32.const 296
                call $allocate_or_abort_207
                local.set 4
                local.get 7
                i32.const 0
                i32.store offset=24
                br 1 (;@5;)
              end
              local.get 1
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 5
              i32.const 0
              local.set 6
              local.get 9
              i32.const 0
              i32.store offset=20
              local.get 7
              local.get 4
              i32.store offset=12
              local.get 1
              local.get 5
              i32.add
              local.get 7
              i32.const 12
              i32.add
              call $fn_2838
              block  ;; label = @6
                local.get 7
                i32.load offset=12
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 1
                  i32.load offset=20
                  local.tee 4
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.get 1
                    i32.load8_u offset=28
                    local.get 1
                    i32.const 32
                    i32.add
                    local.get 4
                    call_indirect (type 4)
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=12
                  local.tee 4
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.get 1
                    i32.const 32
                    i32.add
                    local.get 4
                    call_indirect (type 2)
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=16
                  local.tee 4
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.get 1
                    i32.load8_u offset=28
                    local.get 4
                    call_indirect (type 2)
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=8
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=24
                  local.get 4
                  call_indirect (type 0)
                end
                local.get 1
                call $free
              end
              local.get 7
              i32.load offset=24
              local.set 1
              i32.const 296
              call $allocate_or_abort_207
              local.set 4
              local.get 7
              i32.const 0
              i32.store offset=24
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.set 6
          end
          local.get 7
          local.get 6
          i32.store offset=8
          local.get 12
          local.get 4
          local.get 7
          i32.const 8
          i32.add
          i32.const 0
          local.get 14
          i32.load
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          i32.eqz
          call $fn_6122
          i32.const 32
          i32.add
          i32.store
          block  ;; label = @4
            local.get 7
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
            call $fn_241
          end
          local.get 7
          i32.load offset=24
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 1
          i32.const 4
          i32.add
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $fn_241
        end
        local.get 7
        i32.const 128
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 9
          i32.load offset=20
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            i32.load offset=20
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              local.get 1
              i32.load8_u offset=28
              local.get 1
              i32.const 32
              i32.add
              local.get 4
              call_indirect (type 4)
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=12
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              local.get 1
              i32.const 32
              i32.add
              local.get 4
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=16
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              local.get 1
              i32.load8_u offset=28
              local.get 4
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=8
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=24
            local.get 4
            call_indirect (type 0)
          end
          local.get 1
          call $free
        end
        block  ;; label = @3
          local.get 9
          i32.load offset=248
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=52
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 1
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          local.tee 1
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.const 4
            i32.add
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 9
          local.get 1
          i32.store offset=16
          local.get 9
          i32.load offset=24
          local.set 1
          local.get 9
          i32.const 0
          i32.store offset=24
          local.get 9
          local.get 1
          i32.store offset=12
          local.get 3
          local.get 9
          i32.const 16
          i32.add
          local.get 15
          local.get 9
          i32.const 12
          i32.add
          local.get 2
          local.get 0
          i32.const 8
          i32.add
          call $fn_6212
          local.set 17
          block  ;; label = @4
            local.get 9
            i32.load offset=12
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
            call $free
          end
          block  ;; label = @4
            local.get 9
            i32.load offset=16
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 0
            i32.const 4
            i32.add
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 9
          i32.load offset=248
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.const 4
          i32.add
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 9
          i32.load offset=24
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
        i32.const 0
        local.set 6
      end
      local.get 13
      local.get 13
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.const 4
      i32.add
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.load offset=20
        local.tee 0
        if  ;; label = @3
          local.get 6
          i32.load offset=24
          local.get 6
          i32.load8_u offset=28
          local.get 6
          i32.const 32
          i32.add
          local.get 0
          call_indirect (type 4)
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=12
        local.tee 0
        if  ;; label = @3
          local.get 6
          i32.load offset=24
          local.get 6
          i32.const 32
          i32.add
          local.get 0
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=16
        local.tee 0
        if  ;; label = @3
          local.get 6
          i32.load offset=24
          local.get 6
          i32.load8_u offset=28
          local.get 0
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=8
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=24
        local.get 0
        call_indirect (type 0)
      end
      local.get 6
      call $free
    end
    local.get 9
    i32.const 352
    i32.add
    global.set 0
    local.get 17)
  ;; Function 12353
  ;; Initial table slot: 8187
  (func $fn_12353 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=52
    i32.load offset=280
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    i32.load offset=8
    i32.load offset=120
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12354
  ;; Initial table slot: 8186
  (func $fn_12354 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      i32.load offset=280
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=148
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 4
      i32.const 120
      i32.add
      local.set 7
      local.get 0
      i32.load offset=52
      local.tee 2
      i32.load offset=8
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 7
      local.get 3
      i32.store
      local.get 7
      local.get 2
      i64.load offset=12 align=4
      i64.store offset=4 align=4
      local.get 7
      local.tee 6
      local.get 2
      i64.load offset=20 align=4
      i64.store offset=12 align=4
      block  ;; label = @2
        local.get 6
        i32.load offset=4
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 4
        i32.const 108
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=52
        call $fn_1835
        local.get 5
        i32.load offset=64
        i32.load offset=72
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=144
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load
            local.tee 2
            if (result i32)  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 1)
            else
              i32.const 0
            end
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load8_u offset=145
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load
            local.tee 2
            if (result i32)  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 1)
            else
              i32.const 0
            end
            call $fn_595
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load8_u offset=146
          local.get 4
          i32.load offset=108
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load8_u offset=12
          i32.const 2
          i32.and
          i32.const 1
          i32.shr_u
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=146
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=140
            i32.const 1
            i32.gt_s
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.const 108
          i32.add
          local.tee 3
          i32.load
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 16
          i32.add
          call $fn_841
          local.set 2
          local.get 3
          i32.load
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=20
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.set 3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 10
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load8_s offset=4
            local.set 7
            local.get 4
            i32.load offset=108
            i32.load8_u offset=171
            local.set 3
            local.get 5
            i32.load offset=8
            local.tee 5
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 4
            local.get 5
            i32.store offset=140
            block  ;; label = @5
              local.get 4
              i32.load offset=140
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              local.get 5
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 5
            local.get 10
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.get 9
            i32.gt_u
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=136
            local.get 4
            i32.load offset=112
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 32
            i32.add
            local.get 2
            call $fn_2228
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=20
            local.get 6
            i32.load offset=12
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=24
            local.get 6
            i32.load offset=16
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.get 6
            i32.load offset=4
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=140
            local.get 7
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            local.get 6
            i32.load
            call $via_image_reinterpret_color_space_1028
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=149
            local.get 3
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=152
            local.get 0
            i32.load offset=52
            local.tee 0
            i32.load offset=28
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=156
            local.get 0
            i32.load offset=32
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            f32.load offset=160
            local.get 0
            f32.load offset=36
            f32.ne
            br_if 0 (;@4;)
            local.get 1
            f32.load offset=164
            local.get 0
            f32.load offset=40
            f32.eq
            local.set 8
          end
          local.get 2
          i32.load8_u offset=80
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load
            call_indirect (type 1)
            drop
          end
          local.get 2
          i32.const 0
          i32.store8 offset=80
        end
        local.get 4
        i32.load offset=108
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
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 6
      call $fn_211
      drop
    end
    local.get 4
    i32.const 144
    i32.add
    global.set 0
    local.get 8)
  ;; Function 12355
  ;; Public source: portable::cmple_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 684
  (func $fn_12355 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    f32x4.le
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
  ;; Function 12356
  ;; Initial table slot: 8181
  (func $fn_12356 (type 44) (param i32 i32 f32 f32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=52
    i32.load offset=280
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 8
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 9
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        i32.load offset=8
        i32.load offset=116
        local.get 6
        i32.load offset=8
        i32.load offset=116
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.const 24
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=52
        call $fn_1835
        local.get 7
        i32.const 4
        i32.add
        local.get 6
        call $fn_2830
        local.get 7
        i32.load offset=4
        local.tee 11
        if  ;; label = @3
          local.get 11
          local.get 11
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 6
          i32.const 4
          i32.add
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 6
            local.get 6
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 7
          i32.const 4
          i32.add
          local.set 6
          local.get 0
          i32.load offset=52
          local.tee 8
          i32.load offset=8
          local.tee 10
          if  ;; label = @4
            local.get 10
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 6
          local.get 10
          i32.store
          local.get 6
          local.get 8
          i64.load offset=12 align=4
          i64.store offset=4 align=4
          local.get 6
          local.tee 10
          local.get 8
          i64.load offset=20 align=4
          i64.store offset=12 align=4
          local.get 9
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          i32.const 88
          call $allocate_or_abort_207
          local.get 7
          local.get 7
          i32.load16_u offset=32
          i32.store16 offset=56
          local.get 7
          local.get 9
          i32.store offset=60
          local.get 7
          i64.load offset=24 align=4
          local.set 12
          local.get 7
          i32.const 0
          i32.store offset=24
          local.get 7
          local.get 12
          i64.store offset=48 align=4
          local.get 7
          i32.const 60
          i32.add
          i32.const 0
          local.get 7
          i32.const 48
          i32.add
          local.get 7
          i32.const 36
          i32.add
          local.set 9
          local.get 6
          i32.load
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 9
          local.get 8
          i32.store
          local.get 9
          local.get 6
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 9
          call $fn_1594
          local.set 8
          local.get 9
          call $fn_211
          drop
          block  ;; label = @4
            local.get 7
            i32.load offset=48
            local.tee 6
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
            i32.load offset=4
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 7
            i32.load offset=60
            local.tee 6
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
          local.get 1
          local.get 8
          local.get 2
          local.get 3
          local.get 4
          local.get 5
          call $fn_624
          local.get 8
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 8
            local.get 8
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 10
          call $fn_211
          drop
        end
        block  ;; label = @3
          local.get 7
          i32.load offset=24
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
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 11
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      call $fn_5209
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12357
  ;; Initial table slot: 8185
  (func $fn_12357 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=52
    i32.load offset=280
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 2
      i32.load offset=8
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 5
      i32.const 124
      i32.add
      local.tee 6
      local.get 4
      i32.store
      local.get 6
      local.get 2
      i64.load offset=12 align=4
      i64.store offset=4 align=4
      local.get 6
      local.get 2
      i64.load offset=20 align=4
      i64.store offset=12 align=4
      block  ;; label = @2
        local.get 6
        i32.load offset=4
        local.tee 11
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 112
        i32.add
        local.get 0
        i32.load offset=52
        call $fn_1835
        local.get 3
        i32.load offset=64
        i32.load offset=72
        local.set 9
        local.get 5
        i32.load offset=112
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 1)
        else
          i32.const 0
        end
        if  ;; label = @3
          local.get 5
          i32.load offset=112
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 1)
          else
            i32.const 0
          end
          call $fn_595
          local.set 7
        end
        local.get 5
        i32.load offset=112
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=12
        local.get 5
        i32.load offset=112
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=12
        local.set 10
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        i32.load offset=112
        i32.const 16
        i32.add
        call $fn_841
        local.set 2
        local.get 5
        i32.load offset=112
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        i32.load8_s offset=4
        local.set 12
        local.get 5
        i32.load offset=112
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load8_u offset=171
        local.set 13
        local.get 3
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 3
        i32.store offset=4
        local.get 5
        i32.load offset=116
        local.set 14
        local.get 5
        i32.load offset=112
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 1)
        else
          i32.const 0
        end
        i32.const 0
        i32.ne
        local.set 15
        i32.const 2
        i32.and
        i32.const 1
        i32.shr_u
        local.set 8
        local.get 10
        i32.const 16
        i32.and
        i32.const 4
        i32.shr_u
        local.set 10
        global.get 0
        i32.const 176
        i32.sub
        local.tee 3
        global.set 0
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=8
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 3
            i64.const 0
            i64.store offset=8
            local.get 3
            i32.const 16
            i32.add
            local.tee 0
            i32.const 0
            i32.store offset=8
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            local.set 7
            local.get 3
            i64.const 0
            i64.store offset=28 align=4
            local.get 3
            i32.const 40
            i32.add
            local.tee 0
            i32.const 0
            i32.store8 offset=96
            local.get 0
            i64.const 5
            i64.store offset=88
            local.get 0
            i32.const 0
            i32.store8 offset=80
            local.get 3
            i32.const 0
            i32.store16 offset=156
            local.get 3
            i32.const 0
            i32.store8 offset=154
            local.get 3
            i32.const 257
            i32.store16 offset=152
            local.get 3
            i64.const 1
            i64.store offset=144
            local.get 3
            i32.const 160
            i32.add
            local.tee 4
            i64.const 1056964608
            i64.store offset=8 align=4
            local.get 4
            i64.const 0
            i64.store align=4
            local.get 4
            local.set 9
            local.get 3
            i32.load offset=8
            local.set 8
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 1
            i32.load
            local.set 4
            local.get 1
            local.get 8
            i32.store
            block  ;; label = @5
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
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 1
            local.get 3
            i32.load offset=12
            i32.store offset=4
            local.get 1
            i32.const 8
            i32.add
            local.get 7
            call $fn_390
            local.get 1
            local.get 3
            i64.load offset=28 align=4
            i64.store offset=20 align=4
            local.get 1
            i32.const 32
            i32.add
            local.get 0
            call $fn_1428
            local.get 1
            local.get 3
            i64.load offset=150 align=2
            i64.store offset=142 align=2
            local.get 1
            local.get 3
            i64.load offset=144
            i64.store offset=136
            local.get 1
            local.get 9
            v128.load align=8
            v128.store offset=152 align=8
            local.get 0
            i32.load8_u offset=80
            i32.const 1
            i32.eq
            if  ;; label = @5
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
            local.get 7
            call $fn_211
            drop
            local.get 3
            i32.load offset=8
            local.tee 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            br 1 (;@3;)
          end
          local.get 5
          i32.load offset=4
          local.set 16
          local.get 5
          i32.const 0
          i32.store offset=4
          local.get 1
          i32.load
          local.set 4
          local.get 1
          local.get 16
          i32.store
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
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          local.get 9
          i32.store offset=4
          local.get 1
          i32.const 8
          i32.add
          local.get 6
          call $fn_360
          local.get 1
          local.get 6
          i64.load offset=12 align=4
          i64.store offset=20 align=4
          local.get 1
          i32.const 32
          i32.add
          local.get 2
          call $fn_1428
          local.get 1
          local.get 13
          i32.store8 offset=149
          local.get 1
          i32.const 0
          i32.store8 offset=148
          local.get 1
          local.get 10
          i32.store8 offset=147
          local.get 1
          local.get 8
          i32.store8 offset=146
          local.get 1
          local.get 7
          i32.store8 offset=145
          local.get 1
          local.get 15
          i32.store8 offset=144
          local.get 1
          local.get 12
          i32.store offset=140
          local.get 1
          local.get 14
          i32.store offset=136
          local.get 1
          local.get 0
          v128.load offset=8 align=4
          v128.store offset=152 align=4
        end
        local.get 3
        i32.const 176
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 5
          i32.load offset=4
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
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 2
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 2
        i32.const 0
        i32.store8 offset=80
        local.get 5
        i32.load offset=112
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
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 6
      call $fn_211
      drop
      local.get 11
      i32.const 0
      i32.ne
    else
      i32.const 0
    end
    local.get 5
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 12358
  ;; Initial table slot: 8184
  (func $fn_12358 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=52
    i32.load offset=296
    local.set 5
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.load offset=4
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=4
      i32.load offset=16
      local.tee 0
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 48
        i32.add
        local.get 8
        i32.const 12
        i32.add
        i32.const 35866
        call $fn_236
        local.tee 0
        call $fn_352
        local.get 0
        call $fn_209
        drop
      end
      local.get 1
      if  ;; label = @2
        local.get 5
        i32.load offset=4
        i32.load offset=8
        i32.load offset=120
        i32.load8_u offset=22
        i32.const 8
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 5
      i32.load offset=4
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      local.set 7
      i32.const -1
      i32.const -1
      local.get 1
      i32.const 2
      i32.shl
      local.tee 0
      i32.const 4
      i32.add
      local.tee 6
      local.get 0
      local.get 6
      i32.gt_u
      select
      local.get 1
      i32.const 1073741823
      i32.gt_u
      select
      call $allocate_or_abort_207
      local.tee 6
      local.get 1
      i32.store
      local.get 6
      i32.const 4
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        if  ;; label = @3
          local.get 6
          i32.const 0
          local.get 0
          memory.fill
        end
        local.get 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 7
          i32.load
          if (result i32)  ;; label = @4
            local.get 7
            i32.load offset=4
            local.tee 0
            local.get 2
            local.get 4
            i32.const 40
            i32.mul
            i32.add
            i32.const 1
            local.get 3
            local.get 0
            i32.load
            i32.load offset=44
            call_indirect (type 8)
          else
            i32.const 0
          end
          local.set 9
          local.get 6
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 10
          i32.load
          local.set 0
          local.get 10
          local.get 9
          i32.store
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.load offset=4
      i32.load offset=36
      local.set 0
      local.get 5
      i32.load offset=8
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 8
      local.get 2
      i32.store offset=8
      global.get 0
      i32.const 16
      i32.sub
      local.tee 3
      global.set 0
      local.get 8
      i32.load offset=8
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      i32.const 120
      call $allocate_or_abort_207
      call $fn_1611
      local.tee 2
      i32.const 12816
      i32.store16 offset=116
      local.get 2
      i32.const 0
      i32.store offset=112
      local.get 2
      local.get 4
      i32.store offset=108
      local.get 2
      local.get 1
      i32.store offset=104
      local.get 2
      local.get 6
      i32.store offset=100
      local.get 2
      i32.const 1846300
      i32.store
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.load offset=8
            local.set 4
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=28
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 8
            i32.load offset=8
            local.tee 4
            local.get 1
            i32.load offset=24
            i32.load
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 3
            local.get 2
            i32.store offset=12
            local.get 0
            i32.const 8
            i32.add
            local.set 1
            block  ;; label = @5
              local.get 0
              i32.load offset=12
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 3
                i32.const 12
                i32.add
                call $fn_311
                drop
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=24
                local.tee 5
                local.get 0
                i32.load offset=20
                i32.eq
                br_if 0 (;@6;)
                local.get 5
                i32.const 4
                i32.sub
                local.tee 5
                i32.load
                local.get 4
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                local.get 4
                i32.const 1
                i32.add
                i32.store
              end
              local.get 1
              local.get 3
              i32.const 12
              i32.add
              call $fn_311
              drop
              local.get 0
              i32.load offset=12
              local.tee 4
              i32.const 1
              i32.le_s
              br_if 1 (;@4;)
              local.get 1
              i32.load
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              local.tee 1
              i32.const 4
              i32.sub
              local.tee 4
              i32.load
              local.set 5
              local.get 4
              local.get 1
              i32.const 8
              i32.sub
              local.tee 1
              i32.load
              i32.store
              local.get 1
              local.get 5
              i32.store
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=12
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
            i32.load offset=32
            local.set 4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 1
            global.set 0
            local.get 4
            i32.load offset=68
            local.tee 5
            if  ;; label = @5
              local.get 4
              i32.load offset=64
              local.tee 4
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.set 9
              local.get 2
              i32.const -64
              i32.sub
              local.set 6
              loop  ;; label = @6
                local.get 4
                i32.load
                local.set 7
                block  ;; label = @7
                  local.get 2
                  i32.load offset=68
                  local.tee 10
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 6
                    i32.load
                    local.set 11
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 11
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 7
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 1
                  local.get 7
                  i32.store offset=8
                  local.get 6
                  local.get 1
                  i32.const 8
                  i32.add
                  call $fn_403
                  local.get 1
                  i32.load offset=8
                  local.get 1
                  local.get 2
                  i32.store offset=12
                  i32.const 84
                  i32.add
                  local.get 1
                  i32.const 12
                  i32.add
                  call $fn_403
                end
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            i32.const 16
            i32.add
            global.set 0
            local.get 0
            i32.load offset=32
            local.get 2
            call $fn_2808
            br 2 (;@2;)
          end
          unreachable
        end
        block  ;; label = @3
          local.get 4
          i32.load offset=140
          local.tee 7
          local.get 0
          i32.load offset=100
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=104
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          local.get 7
          i32.store offset=100
          i32.const 0
          local.set 6
          block  ;; label = @4
            local.get 0
            i32.load offset=92
            local.tee 9
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.get 7
            i32.const 16
            i32.shr_u
            local.get 7
            i32.xor
            i32.const -2048144789
            i32.mul
            local.tee 1
            i32.const 16
            i32.shr_u
            local.get 1
            i32.xor
            local.tee 1
            local.get 1
            i32.const 1
            i32.le_u
            select
            local.tee 10
            local.get 9
            i32.const 1
            i32.sub
            i32.and
            local.set 1
            local.get 0
            i32.load offset=96
            local.set 11
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 11
              local.get 1
              i32.const 12
              i32.mul
              i32.add
              local.tee 6
              i32.load
              local.tee 12
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 6
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 10
                local.get 12
                i32.eq
                if  ;; label = @7
                  local.get 7
                  local.get 6
                  i32.load offset=4
                  i32.eq
                  br_if 1 (;@6;)
                end
                i32.const 0
                local.set 6
                local.get 1
                local.get 9
                i32.const 0
                local.get 1
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.set 1
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 9
                i32.ne
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 6
            i32.const 4
            i32.add
            local.set 6
          end
          local.get 0
          local.get 6
          i32.const 4
          i32.add
          i32.const 0
          local.get 6
          select
          local.tee 1
          i32.store offset=104
        end
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          call $fn_2808
          local.get 8
          i32.load offset=8
          local.set 4
        end
        local.get 0
        i32.const 88
        i32.add
        local.get 4
        i32.load offset=140
        local.get 2
        call $fn_6158
        local.get 0
        i32.load offset=32
        local.tee 1
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load
          call $fn_799
          local.get 0
          i32.const 0
          i32.store offset=32
        end
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 3
        local.get 2
        i32.store offset=8
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        call $fn_2173
        drop
        local.get 3
        i32.load offset=8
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
      local.get 0
      i32.load
      call $fn_799
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 8
        i32.load offset=8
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
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 1
      local.set 4
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12359
  ;; Initial table slot: 8182
  (func $fn_12359 (type 0) (param i32)
    local.get 0
    i32.load offset=52
    call $fn_6213)
  ;; Function 12360
  ;; Initial table slot: 8183
  (func $fn_12360 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 0
    i32.load offset=52
    call $fn_1835
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 5
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        local.tee 5
        local.get 0
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 2)
      end
      local.get 6
      i32.const 12
      i32.add
      local.get 0
      i32.const 0
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 4)
      local.get 6
      i32.load offset=12
      local.set 5
      local.get 6
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=44
      local.set 3
      local.get 0
      local.get 5
      i32.store offset=44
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
      block  ;; label = @2
        local.get 6
        i32.load offset=12
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=44
      local.set 5
    end
    local.get 5
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 6
    i32.load
    local.set 3
    local.get 5
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 5
      i32.const 60
      i32.add
      call $fn_435
    end
    local.get 3
    i32.load offset=8
    local.tee 2
    i32.const 124
    i32.add
    local.get 3
    i32.const 140
    i32.add
    local.get 2
    select
    i32.load
    local.set 3
    local.get 5
    i32.load offset=64
    local.tee 2
    i32.load offset=8
    local.tee 4
    i32.const 124
    i32.add
    local.get 2
    i32.const 140
    i32.add
    local.get 4
    select
    i32.load
    local.set 2
    local.get 5
    i32.const 0
    i32.atomic.store8 offset=60
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.eq
        if  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=52
            local.set 3
            global.get 0
            i32.const 176
            i32.sub
            local.tee 0
            global.set 0
            local.get 3
            i32.load offset=296
            local.tee 2
            i32.load offset=8
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 0
            local.get 4
            i32.store offset=56
            local.get 0
            i32.const -64
            i32.sub
            local.get 2
            i32.load16_u offset=16
            i32.store16
            local.get 0
            local.get 2
            i32.load offset=12
            i32.store offset=60
            local.get 0
            i32.load offset=56
            local.tee 2
            if (result i32)  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=20
              call_indirect (type 1)
            else
              i32.const 0
            end
            local.set 2
            block  ;; label = @5
              local.get 0
              i32.load offset=56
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
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 3
            i32.load offset=296
            local.tee 4
            i32.load offset=8
            local.tee 7
            if  ;; label = @5
              local.get 7
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 0
            local.get 7
            i32.store offset=164
            local.get 0
            local.get 4
            i32.load16_u offset=16
            i32.store16 offset=172
            local.get 0
            local.get 4
            i32.load offset=12
            i32.store offset=168
            local.get 3
            i32.load offset=12
            local.tee 4
            i32.const 30
            i32.lt_u
            if  ;; label = @5
              local.get 0
              i32.const 56
              i32.add
              local.tee 7
              local.get 3
              i32.load offset=280
              i32.load offset=8
              i32.load offset=120
              local.get 4
              i32.const 2
              i32.shl
              i32.const 872272
              i32.add
              i32.load
              local.tee 9
              i32.const 1
              call $fn_553
              i32.const 0
              local.set 4
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=280
                i32.load offset=32
                local.set 10
                local.get 0
                local.get 3
                i64.load offset=20 align=4
                i64.store offset=40
                local.get 2
                i32.load8_s offset=4
                local.set 11
                local.get 0
                i32.const 164
                i32.add
                call $fn_1425
                local.set 12
                local.get 2
                local.get 2
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.tee 2
                i32.load8_u offset=171
                local.set 13
                local.get 2
                i32.load8_u offset=132
                local.set 2
                local.get 0
                i32.const 30
                i32.store offset=36
                local.get 0
                i32.const 24494
                i32.store offset=32
                local.get 0
                local.get 0
                i64.load offset=40
                i64.store offset=16
                local.get 0
                local.get 0
                i64.load offset=32 align=4
                i64.store offset=8
                local.get 0
                i32.const 52
                i32.add
                local.get 10
                local.get 7
                local.get 0
                i32.const 16
                i32.add
                i32.const 1
                local.get 11
                local.get 12
                i32.const 1
                local.get 2
                local.get 13
                local.get 0
                i32.const 8
                i32.add
                i32.const 1
                call $fn_1261
                local.get 0
                i32.load offset=52
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=20
                call_indirect (type 1)
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  i32.const 4
                  i32.add
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 0
                local.get 2
                i32.store offset=28
                local.get 3
                i32.load offset=8
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 0
                i32.const 24
                i32.add
                local.tee 4
                local.get 2
                i32.store
                local.get 3
                local.get 1
                local.get 0
                i32.const 28
                i32.add
                local.get 9
                local.get 4
                local.get 0
                i32.load offset=168
                local.get 3
                i32.const 28
                i32.add
                call $fn_6212
                local.set 4
                block  ;; label = @7
                  local.get 0
                  i32.load offset=24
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
                  call $free
                end
                block  ;; label = @7
                  local.get 0
                  i32.load offset=28
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.tee 1
                  i32.const 4
                  i32.add
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 0
                i32.load offset=52
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.tee 1
                i32.const 4
                i32.add
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 0
              i32.const 56
              i32.add
              local.tee 1
              i32.load8_u offset=80
              i32.const 1
              i32.eq
              if  ;; label = @6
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
              block  ;; label = @6
                local.get 0
                i32.load offset=164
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
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 0
              i32.const 176
              i32.add
              global.set 0
              local.get 4
              br 1 (;@4;)
            end
            unreachable
          end
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=52
        call $fn_6213
      end
      i32.const 1
      local.set 8
    end
    local.get 5
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 6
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 8)
  ;; Function 12361
  ;; Initial table slot: 8180
  (func $fn_12361 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    local.get 0
    i32.load offset=52
    local.set 11
    local.get 3
    i32.load
    local.set 0
    local.get 3
    i32.const 0
    i32.store
    local.get 10
    local.get 0
    i32.store offset=28
    local.get 10
    local.get 5
    i64.load align=4
    local.tee 12
    i64.store offset=8
    local.get 10
    local.get 12
    i64.store offset=16
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 11
      i32.load offset=296
      local.tee 3
      i32.load offset=4
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 5
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 0
        local.get 8
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 10
      i32.load offset=28
      local.set 11
      local.get 10
      i32.const 0
      i32.store offset=28
      local.get 0
      local.get 11
      i32.store offset=28
      local.get 0
      local.get 10
      i64.load offset=8 align=4
      local.tee 12
      i64.store offset=8
      local.get 0
      local.get 12
      i64.store offset=16
      local.get 3
      local.get 5
      local.get 1
      local.get 2
      local.get 0
      i32.const 28
      i32.add
      local.get 4
      local.get 0
      i32.const 8
      i32.add
      local.get 6
      local.get 7
      local.get 8
      local.get 9
      call $fn_6142
      local.get 0
      i32.load offset=28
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
      call $free
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 10
      i32.load offset=28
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
    local.get 10
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12362
  ;; Initial table slot: 8179
  (func $fn_12362 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      i32.load offset=296
      local.tee 0
      i32.load offset=4
      local.tee 7
      local.get 7
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 7
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 0
        local.get 5
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      local.get 7
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      call $fn_6145
    end)
  ;; Function 12363
  ;; Initial table slot: 8178
  (func $fn_12363 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=52
    local.tee 0
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load
    i32.load offset=244
    call_indirect (type 8)
    drop)
  ;; Function 12364
  ;; Initial table slot: 8177
  (func $fn_12364 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=52
      call $fn_1593
      local.tee 6
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=52
      local.tee 5
      i32.load offset=280
      local.set 4
      local.get 3
      i32.const 120
      i32.add
      local.get 5
      call $fn_1835
      local.get 6
      local.get 6
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load8_u offset=132
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          block (result v128)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=120
                local.tee 2
                if (result i32)  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                if  ;; label = @7
                  local.get 6
                  local.get 6
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  i32.load offset=8
                  local.tee 2
                  if (result i32)  ;; label = @8
                    local.get 2
                    i32.load8_u offset=121
                  else
                    i32.const 0
                  end
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 4 (;@3;)
                end
                local.get 3
                i32.load offset=120
                local.tee 2
                if (result i32)  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                i32.eqz
                br_if 1 (;@5;)
                local.get 4
                if  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 3
                local.get 4
                i32.store offset=116
                local.get 3
                i32.load offset=120
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 3
                local.get 3
                i32.load16_u offset=128
                i32.store16 offset=112
                local.get 3
                local.get 3
                i32.load offset=124
                i32.store offset=108
                local.get 3
                local.get 2
                i32.store offset=104
                local.get 0
                local.set 2
                local.get 3
                i32.const 92
                i32.add
                local.set 6
                local.get 1
                i32.load offset=52
                local.tee 1
                i32.load offset=8
                local.tee 0
                if  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 6
                local.get 0
                i32.store
                local.get 6
                local.get 1
                i64.load offset=12 align=4
                i64.store offset=4 align=4
                local.get 6
                local.set 4
                global.get 0
                i32.const 96
                i32.sub
                local.tee 1
                global.set 0
                local.get 3
                i32.load offset=104
                local.tee 0
                local.get 0
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                call $fn_595
                local.set 5
                local.get 1
                i32.const 0
                i32.store offset=44
                local.get 3
                i32.load offset=116
                local.set 7
                local.get 3
                i32.load offset=104
                local.tee 0
                if  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 1
                local.get 0
                i32.store offset=36
                local.get 3
                i32.load offset=108
                local.set 0
                local.get 1
                i32.const 28
                i32.store offset=32
                local.get 1
                i32.const 68609
                i32.store offset=28
                local.get 1
                local.get 1
                i64.load offset=28 align=4
                i64.store offset=8
                local.get 1
                i32.const 40
                i32.add
                local.get 7
                local.get 1
                i32.const 36
                i32.add
                local.get 0
                local.get 5
                i32.const 1
                local.get 1
                i32.const 8
                i32.add
                local.get 1
                i32.const 44
                i32.add
                call $fn_2170
                block  ;; label = @7
                  local.get 1
                  i32.load offset=36
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 1
                  i32.load offset=40
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.store
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=116
                    local.tee 0
                    local.get 0
                    i32.load
                    i32.load offset=12
                    call_indirect (type 1)
                    local.tee 5
                    if  ;; label = @9
                      local.get 5
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                      local.get 3
                      i32.load offset=104
                      local.tee 7
                      i32.load offset=172
                      local.set 8
                      i32.const 88
                      call $allocate_or_abort_207
                      local.get 3
                      i32.const 0
                      i32.store offset=104
                      local.get 3
                      i32.load16_u offset=112
                      local.set 10
                      local.get 3
                      i32.load offset=108
                      local.set 11
                      local.get 1
                      i32.load offset=44
                      local.set 12
                      local.get 1
                      i32.const 0
                      i32.store offset=44
                      local.get 1
                      i32.load offset=40
                      local.set 13
                      local.get 1
                      i32.const 0
                      i32.store offset=40
                      local.get 4
                      i32.load
                      local.set 14
                      local.get 4
                      i32.const 0
                      i32.store
                      local.get 1
                      i32.const 16
                      i32.add
                      local.tee 0
                      local.get 14
                      i32.store
                      local.get 0
                      local.get 4
                      i64.load offset=4 align=4
                      i64.store offset=4 align=4
                      local.get 1
                      local.get 5
                      i32.store offset=64
                      local.get 1
                      i32.const 48
                      i32.add
                      local.get 7
                      call $fn_486
                      local.get 1
                      i64.load offset=48
                      local.set 15
                      local.get 0
                      i32.load
                      local.set 4
                      local.get 0
                      i32.const 0
                      i32.store
                      local.get 1
                      i32.const 72
                      i32.add
                      local.tee 5
                      local.get 4
                      i32.store
                      local.get 5
                      local.get 0
                      i64.load offset=4 align=4
                      i64.store offset=4 align=4
                      local.get 5
                      local.get 15
                      i64.store offset=12 align=4
                      local.get 1
                      i32.const -64
                      i32.sub
                      local.get 5
                      i32.const 0
                      call $fn_2178
                      local.set 4
                      local.get 5
                      call $fn_211
                      drop
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=64
                        local.tee 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 5
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 5
                        local.get 5
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 4
                      local.get 11
                      i32.store offset=84
                      local.get 4
                      local.get 10
                      i32.store16 offset=80
                      local.get 4
                      local.get 8
                      i32.store offset=76
                      local.get 4
                      local.get 12
                      i32.store offset=72
                      local.get 4
                      local.get 7
                      i32.store offset=68
                      local.get 4
                      local.get 13
                      i32.store offset=64
                      local.get 4
                      i32.const 0
                      i32.store8 offset=60
                      local.get 4
                      i32.const 1844836
                      i32.store
                      local.get 2
                      local.get 4
                      i32.store
                      local.get 0
                      call $fn_211
                      drop
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.load offset=40
                    local.set 7
                    local.get 1
                    i32.const 0
                    i32.store offset=40
                    local.get 3
                    i32.load16_u offset=112
                    local.set 8
                    local.get 3
                    i32.load offset=108
                    local.set 9
                    i32.const 88
                    call $allocate_or_abort_207
                    local.get 3
                    i32.load offset=116
                    local.set 5
                    local.get 3
                    i32.const 0
                    i32.store offset=116
                    local.get 4
                    i32.load
                    local.set 11
                    local.get 4
                    i32.const 0
                    i32.store
                    local.get 1
                    i32.const 48
                    i32.add
                    local.tee 0
                    local.get 11
                    i32.store
                    local.get 0
                    local.get 4
                    i64.load offset=4 align=4
                    i64.store offset=4 align=4
                    local.get 1
                    local.get 5
                    i32.store offset=92
                    local.get 1
                    i32.const -64
                    i32.sub
                    local.get 7
                    call $fn_486
                    local.get 1
                    i64.load offset=64
                    local.set 15
                    local.get 0
                    i32.load
                    local.set 4
                    local.get 0
                    i32.const 0
                    i32.store
                    local.get 1
                    i32.const 72
                    i32.add
                    local.tee 5
                    local.get 4
                    i32.store
                    local.get 5
                    local.get 0
                    i64.load offset=4 align=4
                    i64.store offset=4 align=4
                    local.get 5
                    local.get 15
                    i64.store offset=12 align=4
                    local.get 1
                    i32.const 92
                    i32.add
                    local.get 5
                    i32.const 0
                    call $fn_2178
                    local.set 4
                    local.get 5
                    call $fn_211
                    drop
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=92
                      local.tee 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 5
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 4
                    local.get 9
                    i32.store offset=84
                    local.get 4
                    local.get 8
                    i32.store16 offset=80
                    local.get 4
                    i32.const 0
                    i32.store offset=76
                    local.get 4
                    i64.const 0
                    i64.store offset=68 align=4
                    local.get 4
                    local.get 7
                    i32.store offset=64
                    local.get 4
                    i32.const 0
                    i32.store8 offset=60
                    local.get 4
                    i32.const 1844836
                    i32.store
                    local.get 0
                    call $fn_211
                    drop
                    local.get 2
                    local.get 4
                    i32.store
                  end
                  local.get 1
                  i32.load offset=40
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 1
                  i32.load offset=44
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 1
                i32.const 96
                i32.add
                global.set 0
                local.get 6
                call $fn_211
                drop
                block  ;; label = @7
                  local.get 3
                  i32.load offset=104
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                i32.load offset=116
                local.tee 0
                i32.eqz
                br_if 4 (;@2;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 4 (;@2;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                br 4 (;@2;)
              end
              local.get 2
              v128.load align=4
              br 1 (;@4;)
            end
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 3
            i32.load offset=120
            i64.load offset=120
            local.tee 15
            i32.wrap_i64
            i32x4.replace_lane 2
            local.get 15
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32x4.replace_lane 3
          end
          local.set 16
          local.get 3
          i32.const 120
          i32.add
          call $fn_1425
          local.set 2
          local.get 3
          local.get 3
          i32.load16_u offset=128
          i32.store16 offset=88
          local.get 3
          local.get 16
          v128.store offset=64
          local.get 3
          i32.const 27
          i32.store offset=60
          local.get 3
          i32.const 29452
          i32.store offset=56
          local.get 3
          i64.load offset=120 align=4
          local.set 15
          local.get 3
          i32.const 0
          i32.store offset=120
          local.get 3
          local.get 15
          i64.store offset=80 align=4
          local.get 3
          local.get 3
          v128.load offset=64
          v128.store offset=16 align=8
          local.get 3
          local.get 3
          i64.load offset=56 align=4
          i64.store offset=8
          local.get 3
          i32.const 36
          i32.add
          local.get 4
          local.get 3
          i32.const 80
          i32.add
          local.get 2
          local.get 3
          i32.const 16
          i32.add
          i32.const 1
          local.get 5
          i32.const 1
          i32.and
          local.get 3
          i32.const 8
          i32.add
          call $fn_1863
          local.get 3
          i32.load offset=36
          local.set 6
          local.get 3
          i32.const 0
          i32.store offset=36
          local.get 3
          i32.load offset=120
          local.set 2
          local.get 3
          local.get 6
          i32.store offset=120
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
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          local.get 3
          i32.load offset=40
          i32.store offset=124
          local.get 3
          local.get 3
          i32.load16_u offset=44
          i32.store16 offset=128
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
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.load offset=80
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
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=52
        local.tee 2
        i32.load offset=8
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        i32.const 36
        i32.add
        local.tee 1
        local.get 6
        i32.store
        local.get 1
        local.get 2
        i64.load offset=12 align=4
        i64.store offset=4 align=4
        local.get 1
        local.get 2
        i64.load offset=20 align=4
        i64.store offset=12 align=4
        block  ;; label = @3
          local.get 3
          i32.load offset=120
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 1)
          else
            i32.const 0
          end
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          i32.const 88
          call $allocate_or_abort_207
          local.get 3
          local.get 3
          i32.load16_u offset=128
          i32.store16 offset=152
          local.get 3
          local.get 4
          i32.store offset=156
          local.get 3
          i64.load offset=120 align=4
          local.set 15
          local.get 3
          i32.const 0
          i32.store offset=120
          local.get 3
          local.get 15
          i64.store offset=144 align=4
          local.get 3
          i32.const 156
          i32.add
          i32.const 0
          local.get 3
          i32.const 144
          i32.add
          local.get 3
          i32.const 132
          i32.add
          local.set 2
          local.get 1
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 1
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 2
          call $fn_1594
          local.set 4
          local.get 2
          call $fn_211
          drop
          block  ;; label = @4
            local.get 3
            i32.load offset=144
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
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.load offset=156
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
        local.get 0
        local.get 4
        i32.store
        local.get 1
        call $fn_211
        drop
      end
      local.get 3
      i32.load offset=120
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 12365
  ;; Public source: portable::cmple_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 683
  (func $fn_12365 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      f32x4.le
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
  ;; Function 12366
  ;; Initial table slot: 8176
  (func $fn_12366 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 4
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=52
    call $fn_1835
    local.get 3
    i32.load
    local.tee 5
    if (result i32)  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 5
    local.get 4
    i32.load offset=8
    local.set 6
    local.get 3
    i32.load
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.set 3
    local.get 0
    local.get 1
    i32.load offset=52
    i32.load offset=280
    i32.const 0
    local.get 2
    local.get 5
    local.get 6
    local.get 1
    i32.const 8
    i32.add
    i32.const 0
    local.get 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load8_u offset=171
    call $fn_1413
    block  ;; label = @1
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12367
  ;; Initial table slot: 8175
  (func $fn_12367 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    i32.const 2692
    call $allocate_or_abort_207
    local.get 0
    i32.load offset=52
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 0
    i32.store offset=12
    local.get 1
    i32.const 12
    i32.add
    call $fn_1208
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
  ;; Function 12368
  ;; Initial table slot: 8171
  (func $fn_12368 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=52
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
  ;; Function 12369
  ;; Initial table slot: 8174
  (func $fn_12369 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=52
    i32.load offset=280)
  ;; Function 12370
  ;; Initial table slot: 8170
  (func $fn_12370 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1845688
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 1
      local.get 1
      i32.load
      i32.load offset=84
      call_indirect (type 0)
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
      i32.load offset=52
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
    call $fn_2036
    call $free)
  ;; Function 12371
  ;; Initial table slot: 8169
  (func $fn_12371 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1845688
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 1
      local.get 1
      i32.load
      i32.load offset=84
      call_indirect (type 0)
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
      i32.load offset=52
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
    call $fn_2036)
  ;; Function 12372
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::Device::drawSlug(SkCanvas*, sktext::gpu::Slug const*, SkPaint const&)::$_0, std::__2::allocator<skgpu::ganesh::Device::drawSlug(SkCanvas*, sktext::gpu::Slug const*, SkPaint const&)::$_0>, void (sktext::gpu::AtlasSubRun const*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, sktext::gpu::RendererData)>::operator()(sktext::gpu::AtlasSubRun const*&&, SkPoint&&, SkPaint const&, sk_sp<SkRefCnt>&&, sktext::gpu::RendererData&&) | src/gpu/ganesh/Device.cpp | match: likely
  ;; Initial table slot: 8168
  (func $fn_12372 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 1
    i32.load
    local.set 1
    local.get 2
    i64.load align=4
    local.set 6
    local.get 0
    i32.load offset=4
    local.set 0
    local.get 4
    i32.load
    local.set 2
    local.get 4
    i32.const 0
    i32.store
    local.get 5
    local.get 2
    i32.store offset=20
    local.get 0
    i32.load offset=296
    local.set 2
    local.get 5
    local.get 6
    i64.store offset=8
    local.get 5
    local.get 6
    i64.store offset=48
    local.get 5
    i32.const 56
    i32.add
    local.get 2
    local.get 1
    local.get 0
    i32.const 304
    i32.add
    local.get 0
    i32.const 236
    i32.add
    local.get 5
    i32.const 8
    i32.add
    local.get 3
    local.get 5
    i32.const 20
    i32.add
    call $fn_6130
    block  ;; label = @1
      local.get 5
      i32.load offset=60
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=296
      local.get 5
      i32.const 0
      i32.store offset=60
      local.get 5
      i32.load offset=56
      local.get 5
      i32.const 0
      i32.store offset=40
      local.get 1
      local.get 5
      i32.const 24
      i32.add
      local.tee 1
      call $fn_454
      block  ;; label = @2
        local.get 1
        local.get 5
        i32.load offset=40
        local.tee 0
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 4
        local.get 0
        local.get 0
        i32.load
        local.get 4
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=60
      local.set 0
      local.get 5
      i32.const 0
      i32.store offset=60
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 5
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
    local.get 5
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12373
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::Device::drawSlug(SkCanvas*, sktext::gpu::Slug const*, SkPaint const&)::$_0, std::__2::allocator<skgpu::ganesh::Device::drawSlug(SkCanvas*, sktext::gpu::Slug const*, SkPaint const&)::$_0>, void (sktext::gpu::AtlasSubRun const*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, sktext::gpu::RendererData)>::__clone(std::__2::__function::__base<void (sktext::gpu::AtlasSubRun const*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, sktext::gpu::RendererData)>*) const | src/gpu/ganesh/Device.cpp | match: likely
  ;; Initial table slot: 8165
  (func $fn_12373 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1845652
    i32.store)
  ;; Function 12374
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::Device::drawSlug(SkCanvas*, sktext::gpu::Slug const*, SkPaint const&)::$_0, std::__2::allocator<skgpu::ganesh::Device::drawSlug(SkCanvas*, sktext::gpu::Slug const*, SkPaint const&)::$_0>, void (sktext::gpu::AtlasSubRun const*, SkPoint, SkPaint const&, sk_sp<SkRefCnt>, sktext::gpu::RendererData)>::__clone() const | src/gpu/ganesh/Device.cpp | match: likely
  ;; Initial table slot: 8164
  (func $fn_12374 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1845652
    i32.store
    local.get 1)
  ;; Function 12375
  ;; Initial table slot: 8162
  (func $fn_12375 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    i32.const 6)
  ;; Function 12376
  ;; Public source: portable::cmple_imm_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 682
  (func $fn_12376 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.tee 13
    local.get 13
    v128.load
    local.get 12
    v128.load32_splat
    f32x4.le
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
  ;; Function 12377
  ;; Initial table slot: 8161
  (func $fn_12377 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 0
    call $fn_6320)
  ;; Function 12378
  ;; Initial table slot: 8159
  (func $fn_12378 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 5
    local.get 3
    i32.store offset=12
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 304
      i32.add
      local.tee 2
      i32.load offset=232
      local.tee 0
      local.get 0
      i32.load offset=16
      i32.add
      local.tee 1
      i32.load8_u offset=56
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=48
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 0
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.const 1
        i32.sub
        i32.store offset=48
        local.get 2
        i32.load offset=44
        local.set 7
        local.get 2
        i32.load offset=436
        local.set 8
        local.get 0
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 4
        i32.const -64
        i32.sub
        local.tee 6
        local.get 0
        i32.load offset=8
        i32.gt_s
        if  ;; label = @3
          local.get 2
          i32.const 232
          i32.add
          i32.const 88
          i32.const 536870936
          call $fn_604
          local.get 2
          i32.load offset=232
          local.tee 0
          i32.load offset=12
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.tee 4
          i32.const -64
          i32.sub
          local.set 6
        end
        local.get 0
        local.get 4
        i32.store offset=16
        local.get 0
        local.get 6
        i32.store offset=12
        local.get 2
        local.get 2
        i32.load offset=268
        i32.const 1
        i32.add
        i32.store offset=268
        local.get 0
        local.get 4
        i32.add
        local.tee 0
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 0
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 1
        i32.load offset=32
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 0
        local.get 7
        i32.store offset=40
        local.get 0
        local.get 8
        i32.store offset=36
        local.get 0
        local.get 2
        i32.store offset=32
        local.get 1
        i32.load offset=44
        local.set 2
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 0
        local.get 2
        i32.store offset=44
        local.get 0
        local.get 1
        i32.load offset=52
        i32.store offset=52
        local.get 1
        i32.load8_u offset=56
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=60
        local.get 0
        local.get 1
        i32.store8 offset=56
      end
      local.get 5
      i32.load offset=12
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=12
      local.get 3
      local.get 1
      i32.store offset=12
      global.get 0
      i32.const 16
      i32.sub
      local.tee 1
      global.set 0
      block  ;; label = @2
        local.get 0
        i32.load offset=32
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.set 4
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 0
          i32.load offset=32
          local.set 2
          local.get 0
          local.get 4
          i32.store offset=32
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=12
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 1
        local.get 2
        i32.store offset=8
        local.get 0
        i32.load offset=32
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 1
        local.get 2
        i32.store offset=4
        local.get 1
        i32.const 12
        i32.add
        i32.const 5
        local.get 1
        i32.const 8
        i32.add
        local.get 1
        i32.const 4
        i32.add
        call $via_shader_make_blend_1495
        local.get 1
        i32.load offset=12
        local.set 4
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 0
        i32.load offset=32
        local.set 2
        local.get 0
        local.get 4
        i32.store offset=32
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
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
          local.get 1
          i32.load offset=12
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
          local.get 1
          i32.load offset=4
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
        i32.load offset=8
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
      i32.const 16
      i32.add
      global.set 0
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
    global.set 0
    block  ;; label = @1
      local.get 5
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
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12379
  ;; Initial table slot: 8123
  (func $fn_12379 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=280
    i32.load offset=40)
  ;; Function 12380
  ;; Public source: skgpu::ganesh::Device::isClipWideOpen() const | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8119
  (func $fn_12380 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 4
    local.get 0
    i32.load offset=536
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    local.tee 1
    i32.load8_u offset=56
    local.tee 0
    local.get 0
    select
    local.get 0
    local.get 1
    i32.load offset=32
    select
    i32.const 255
    i32.and
    i32.const 1
    i32.eq)
  ;; Function 12381
  ;; Public source: skgpu::ganesh::Device::isClipRect() const | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8118
  (func $fn_12381 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 4
    local.get 0
    i32.load offset=536
    local.tee 0
    local.tee 1
    local.get 1
    i32.load offset=16
    i32.add
    local.tee 2
    i32.load8_u offset=56
    local.tee 1
    local.get 1
    select
    local.get 1
    local.get 2
    i32.load offset=32
    select
    i32.const 255
    i32.and
    i32.const 2
    i32.ne
    if (result i32)  ;; label = @1
      i32.const 4
      local.get 0
      i32.load offset=16
      local.get 0
      i32.add
      local.tee 1
      i32.load8_u offset=56
      local.tee 0
      local.get 0
      select
      local.get 0
      local.get 1
      i32.load offset=32
      select
      i32.const 255
      i32.and
      i32.const 1
      i32.eq
    else
      i32.const 1
    end)
  ;; Function 12382
  ;; Public source: skgpu::ganesh::Device::isClipEmpty() const | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8117
  (func $fn_12382 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 4
    local.get 0
    i32.load offset=536
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    local.tee 1
    i32.load8_u offset=56
    local.tee 0
    local.get 0
    select
    local.get 0
    local.get 1
    i32.load offset=32
    select
    i32.const 255
    i32.and
    i32.eqz)
  ;; Function 12383
  ;; Initial table slot: 8115
  (func $fn_12383 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store
    local.get 4
    i32.const 16
    i32.add
    local.tee 1
    local.get 0
    i32.const 172
    i32.add
    local.get 4
    call $fn_699
    local.get 4
    v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
    local.get 4
    v128.load64_zero offset=16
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
    local.get 1
    i32.const 8
    i32.or
    v128.load64_zero
    f64x2.promote_low_f32x4
    v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
    f64x2.add
    f64x2.floor
    local.tee 9
    f64x2.extract_lane 0
    f32.demote_f64
    f32x4.replace_lane 2
    local.get 9
    f64x2.extract_lane 1
    f32.demote_f64
    f32x4.replace_lane 3
    f32x4.pmin
    local.tee 9
    f32x4.extract_lane 3
    i32.trunc_sat_f32_s
    i32.const -2147483520
    local.get 9
    v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
    f32x4.gt
    local.tee 10
    i32x4.extract_lane 3
    i32.const 1
    i32.and
    select
    i32.store offset=12
    local.get 4
    local.get 9
    f32x4.extract_lane 2
    i32.trunc_sat_f32_s
    i32.const -2147483520
    local.get 10
    i32x4.extract_lane 2
    i32.const 1
    i32.and
    select
    i32.store offset=8
    local.get 4
    local.get 9
    f32x4.extract_lane 1
    i32.trunc_sat_f32_s
    i32.const -2147483520
    local.get 10
    i32x4.extract_lane 1
    i32.const 1
    i32.and
    select
    i32.store offset=4
    local.get 4
    local.get 9
    f32x4.extract_lane 0
    i32.trunc_sat_f32_s
    i32.const -2147483520
    local.get 10
    i32x4.extract_lane 0
    i32.const 1
    i32.and
    select
    i32.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 304
      i32.add
      local.tee 2
      i32.load offset=232
      local.tee 0
      local.get 0
      i32.load offset=16
      i32.add
      local.tee 1
      i32.load offset=48
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 1
        i32.sub
        i32.store offset=48
        local.get 2
        i32.load offset=44
        local.set 5
        local.get 2
        i32.load offset=436
        local.set 8
        local.get 0
        i32.load offset=12
        i32.const 3
        i32.add
        i32.const -4
        i32.and
        local.tee 3
        i32.const -64
        i32.sub
        local.tee 6
        local.get 0
        i32.load offset=8
        i32.gt_s
        if  ;; label = @3
          local.get 2
          i32.const 232
          i32.add
          i32.const 88
          i32.const 536870936
          call $fn_604
          local.get 2
          i32.load offset=232
          local.tee 0
          i32.load offset=12
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.tee 3
          i32.const -64
          i32.sub
          local.set 6
        end
        local.get 0
        local.get 3
        i32.store offset=16
        local.get 0
        local.get 6
        i32.store offset=12
        local.get 2
        local.get 2
        i32.load offset=268
        i32.const 1
        i32.add
        i32.store offset=268
        local.get 0
        local.get 3
        i32.add
        local.tee 0
        local.get 1
        v128.load align=4
        v128.store align=4
        local.get 0
        local.get 1
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 1
        i32.load offset=32
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 0
        local.get 5
        i32.store offset=40
        local.get 0
        local.get 8
        i32.store offset=36
        local.get 0
        local.get 3
        i32.store offset=32
        local.get 1
        i32.load offset=44
        local.set 6
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 0
        local.get 6
        i32.store offset=44
        local.get 0
        local.get 1
        i32.load offset=52
        i32.store offset=52
        local.get 1
        i32.load8_u offset=56
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=60
        local.get 0
        local.get 1
        i32.store8 offset=56
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=44
      local.get 1
      i32.load offset=40
      i32.gt_s
      if  ;; label = @2
        local.get 2
        i32.const 8
        i32.add
        local.set 6
        loop  ;; label = @3
          local.get 6
          i32.load
          local.tee 0
          local.get 0
          i32.load offset=16
          local.tee 3
          i32.add
          local.tee 5
          i32.load8_u offset=52
          i32.const 4
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 5
            i32.load8_u offset=4
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.and
            i32.store8 offset=55
            local.get 5
            call $fn_217
            drop
          end
          local.get 5
          i32.const 65536
          i32.store offset=52
          block  ;; label = @4
            local.get 3
            i32.const 24
            i32.eq
            if  ;; label = @5
              local.get 6
              local.get 0
              call $fn_1215
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=12
            local.get 3
            i32.const 180
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.store offset=12
            end
            local.get 0
            local.get 3
            i32.const 180
            i32.sub
            i32.store offset=16
          end
          local.get 2
          local.get 2
          i32.load offset=44
          i32.const 1
          i32.sub
          local.tee 0
          i32.store offset=44
          local.get 0
          local.get 1
          i32.load offset=40
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 2
      i32.load offset=504
      local.get 2
      i32.const 400
      i32.add
      call $fn_3751
      local.get 1
      i32.load offset=32
      local.set 3
      local.get 1
      i32.load offset=40
      local.set 5
      local.get 1
      local.set 0
    end
    local.get 0
    local.get 5
    i32.store offset=44
    local.get 0
    local.get 2
    v128.load offset=508 align=4
    v128.store offset=16 align=4
    local.get 2
    v128.load offset=508 align=4
    local.set 9
    local.get 0
    i32.const 1
    i32.store offset=52
    local.get 0
    i32.const 1
    i32.store8 offset=56
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    local.get 9
    v128.store align=4
    block  ;; label = @1
      local.get 3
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
      block  ;; label = @2
        local.get 4
        i32.load
        local.get 2
        i32.load offset=508
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        local.get 2
        i32.load offset=512
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=8
        local.get 2
        i32.load offset=516
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=12
        local.get 2
        i32.load offset=520
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 7
      local.get 4
      v128.load align=4
      f32x4.convert_i32x4_s
      v128.store
      global.get 0
      i32.const 288
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 65538
      i32.store offset=60
      local.get 0
      local.get 7
      v128.load align=4
      v128.store offset=8 align=8
      local.get 0
      i32.const 0
      i32.store8 offset=116
      local.get 0
      i32.const -64
      i32.sub
      local.get 0
      i32.const 8
      i32.add
      call $fn_1218
      i32.const 908652
      v128.load align=4
      local.set 9
      i32.const 908668
      i64.load align=4
      local.set 11
      i32.const 908636
      v128.load align=4
      local.set 10
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=224 align=4
      local.get 0
      local.get 11
      i64.store offset=152 align=4
      local.get 0
      local.get 9
      v128.store offset=136 align=4
      local.get 0
      i64.const 69784829952
      i64.store offset=200 align=4
      local.get 0
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=184 align=4
      local.get 0
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=168 align=4
      local.get 0
      i32.const 0
      i32.store8 offset=164
      local.get 0
      i32.const 1
      i32.store offset=160
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=208 align=4
      local.get 0
      i32.const -1
      i32.store offset=240
      local.get 0
      local.get 10
      v128.store offset=120 align=4
      local.get 0
      i32.const 244
      i32.add
      i32.const 908636
      call $fn_303
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=284
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          v128.load offset=244 align=4
          v128.store offset=168 align=4
          local.get 0
          local.get 0
          i64.load offset=276 align=4
          i64.store offset=200 align=4
          local.get 0
          local.get 0
          v128.load offset=260 align=4
          v128.store offset=184 align=4
          br 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=116
        i32.const 4
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load8_u offset=68
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=119
          local.get 0
          i32.const -64
          i32.sub
          call $fn_217
          drop
        end
        local.get 0
        i32.const 65536
        i32.store offset=116
      end
      local.get 2
      local.get 0
      i32.const -64
      i32.sub
      local.tee 1
      call $fn_1838
      local.get 0
      i32.load8_u offset=116
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load8_u offset=68
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=119
        local.get 1
        call $fn_217
        drop
      end
      local.get 0
      i32.const 65536
      i32.store offset=116
      local.get 0
      i32.load8_u offset=60
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load8_u offset=12
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=63
        local.get 0
        i32.const 8
        i32.add
        call $fn_217
        drop
      end
      local.get 0
      i32.const 288
      i32.add
      global.set 0
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12384
  ;; Initial table slot: 8112
  (func $fn_12384 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 65539
    i32.store offset=52
    local.get 4
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=16 align=8
    local.get 4
    local.get 1
    v128.load offset=32 align=4
    v128.store offset=32 align=8
    local.get 4
    local.get 1
    i32.load offset=48
    i32.store offset=48
    local.get 4
    local.get 1
    v128.load align=4
    v128.store align=8
    local.get 0
    i32.const 304
    i32.add
    local.get 4
    i32.const 60
    i32.add
    local.get 0
    i32.const 236
    i32.add
    local.get 4
    local.get 3
    local.get 2
    call $fn_2180
    local.tee 0
    call $fn_1838
    local.get 0
    i32.load8_u offset=52
    i32.const 4
    i32.eq
    if  ;; label = @1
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
    local.get 4
    i32.load8_u offset=52
    i32.const 4
    i32.eq
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.and
      i32.store8 offset=55
      local.get 4
      call $fn_217
      drop
    end
    local.get 4
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 12385
  ;; Public source: skgpu::ganesh::Device::clipRect(SkRect const&, SkClipOp, bool) | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8111
  (func $fn_12385 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 65538
    i32.store offset=52
    local.get 4
    local.get 1
    v128.load align=4
    v128.store align=8
    local.get 0
    i32.const 304
    i32.add
    local.get 4
    i32.const 60
    i32.add
    local.get 0
    i32.const 236
    i32.add
    local.get 4
    local.get 3
    local.get 2
    call $fn_2180
    local.tee 0
    call $fn_1838
    local.get 0
    i32.load8_u offset=52
    i32.const 4
    i32.eq
    if  ;; label = @1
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
    local.get 4
    i32.load8_u offset=52
    i32.const 4
    i32.eq
    if  ;; label = @1
      local.get 4
      local.get 4
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.and
      i32.store8 offset=55
      local.get 4
      call $fn_217
      drop
    end
    local.get 4
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 12386
  ;; Initial table slot: 8110
  (func $fn_12386 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 304
    i32.add
    local.tee 0
    i32.load offset=232
    local.tee 1
    local.get 1
    i32.load offset=16
    i32.add
    local.tee 2
    local.get 2
    i32.load offset=48
    local.tee 1
    i32.const 1
    i32.sub
    i32.store offset=48
    local.get 1
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 8
      i32.add
      local.set 3
      local.get 0
      i32.load offset=44
      local.get 2
      i32.load offset=40
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.load
          local.tee 1
          local.get 1
          i32.load offset=16
          local.tee 4
          i32.add
          local.tee 5
          i32.load8_u offset=52
          i32.const 4
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 5
            i32.load8_u offset=4
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.and
            i32.store8 offset=55
            local.get 5
            call $fn_217
            drop
          end
          local.get 5
          i32.const 65536
          i32.store offset=52
          block  ;; label = @4
            local.get 4
            i32.const 24
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 1
              call $fn_1215
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=12
            local.get 4
            i32.const 180
            i32.add
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.store offset=12
            end
            local.get 1
            local.get 4
            i32.const 180
            i32.sub
            i32.store offset=16
          end
          local.get 0
          local.get 0
          i32.load offset=44
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=44
          local.get 1
          local.get 2
          i32.load offset=40
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=504
      local.tee 1
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 0
        i32.const 400
        i32.add
        call $fn_3751
      end
      block  ;; label = @2
        local.get 0
        i32.const 232
        i32.add
        local.tee 5
        i32.load
        local.tee 1
        local.get 1
        i32.load offset=16
        local.tee 2
        i32.add
        i32.load offset=32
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
      block  ;; label = @2
        local.get 2
        i32.const 24
        i32.eq
        if  ;; label = @3
          local.get 5
          local.get 1
          call $fn_1215
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        local.get 2
        i32.const -64
        i32.sub
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.store offset=12
        end
        local.get 1
        local.get 2
        i32.const -64
        i32.add
        i32.store offset=16
      end
      local.get 0
      local.get 0
      i32.load offset=268
      i32.const 1
      i32.sub
      i32.store offset=268
      local.get 0
      i32.load offset=232
      local.tee 0
      local.get 0
      i32.load offset=16
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=36
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
              i32.const 0
              local.set 3
              i32.const 0
              local.get 1
              local.get 1
              i32.load offset=12
              i32.const 0
              i32.lt_s
              local.tee 1
              select
              local.set 2
              i32.const 24
              local.set 5
              local.get 0
              i32.load offset=16
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              local.set 1
              local.get 4
              local.set 3
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=16
            local.tee 3
            i32.eqz
            br_if 2 (;@2;)
            i32.const 24
            local.set 5
            i32.const 0
            local.set 1
            br 1 (;@3;)
          end
          local.get 1
          if  ;; label = @4
            local.get 2
            local.tee 0
            local.set 1
            i32.const 0
            local.set 5
            br 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.load offset=4
                local.tee 0
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=12
                local.set 1
                local.get 2
                i32.load offset=16
                local.tee 3
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.set 2
                  local.get 1
                  i32.const 0
                  i32.lt_s
                  br_if 5 (;@2;)
                  br 1 (;@6;)
                end
              end
              local.get 0
              i32.const 0
              local.get 1
              i32.const 0
              i32.ge_s
              select
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=16
            local.tee 3
            i32.eqz
            br_if 2 (;@2;)
            i32.const 0
          end
          local.set 1
          local.get 2
          local.set 0
        end
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 6
        i32.load offset=44
        i32.le_s
        br_if 0 (;@2;)
        local.get 6
        i32.load offset=40
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.add
          local.tee 2
          i32.load offset=176
          local.get 4
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.const -1
            i32.store offset=176
          end
          block  ;; label = @4
            local.get 3
            i32.const 180
            i32.sub
            local.tee 3
            local.get 5
            i32.ge_s
            br_if 0 (;@4;)
            local.get 1
            i32.eqz
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 0
                if  ;; label = @7
                  local.get 0
                  i32.load offset=12
                  i32.const 0
                  i32.lt_s
                  local.set 2
                  i32.const 24
                  local.set 5
                  local.get 1
                  i32.load offset=16
                  local.tee 3
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 0
                  local.get 0
                  local.get 2
                  select
                  local.get 1
                  local.set 0
                  local.set 1
                  br 3 (;@4;)
                end
                local.get 1
                i32.load offset=16
                local.tee 3
                i32.eqz
                br_if 4 (;@2;)
                i32.const 24
                local.set 5
                local.get 1
                local.set 0
                br 1 (;@5;)
              end
              local.get 2
              br_if 3 (;@2;)
              loop  ;; label = @6
                local.get 0
                i32.load offset=4
                local.tee 1
                if  ;; label = @7
                  i32.const 0
                  local.get 1
                  local.get 1
                  i32.load offset=12
                  i32.const 0
                  i32.lt_s
                  local.tee 2
                  select
                  local.set 1
                  local.get 0
                  i32.load offset=16
                  local.tee 3
                  br_if 3 (;@4;)
                  local.get 1
                  local.set 0
                  local.get 2
                  i32.eqz
                  br_if 1 (;@6;)
                  br 5 (;@2;)
                end
              end
              local.get 0
              i32.load offset=16
              local.tee 3
              i32.eqz
              br_if 3 (;@2;)
            end
            i32.const 0
            local.set 1
          end
          local.get 7
          i32.const 1
          i32.sub
          local.tee 7
          local.get 6
          i32.load offset=44
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
    end)
  ;; Function 12387
  ;; Public source: portable::cmplt_4_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 681
  (func $fn_12387 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.lt_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.lt_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.lt_u
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.lt_u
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
  ;; Function 12388
  ;; Public source: skgpu::ganesh::Device::pushClipStack() | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8109
  (func $fn_12388 (type 0) (param i32)
    local.get 0
    i32.load offset=536
    local.tee 0
    local.get 0
    i32.load offset=16
    i32.add
    local.tee 0
    local.get 0
    i32.load offset=48
    i32.const 1
    i32.add
    i32.store offset=48)
  ;; Function 12389
  ;; Initial table slot: 8121
  (func $fn_12389 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    local.get 1
    i32.const 44
    i32.add
    local.tee 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 2
    i32.const -1
    i32.store offset=16
    local.get 0
    local.get 2
    call $fn_6218
    block  ;; label = @1
      local.get 2
      i32.load offset=16
      local.tee 3
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=296
      local.set 0
      local.get 1
      i64.const 0
      i64.store offset=16 align=4
      local.get 1
      i32.const 872108
      v128.load align=4
      v128.store offset=28 align=4
      local.get 1
      i32.const 0
      i32.store8 offset=24
      local.get 1
      i32.const 1845624
      i32.store offset=12
      local.get 0
      i32.load offset=52
      i32.const 2
      i32.and
      local.set 4
      block  ;; label = @2
        i32.const 1854540
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1854540
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1854492
        i64.const 1082130432
        i64.store align=4
        i32.const 1854484
        i32.const 1065353216
        i32.store
        i32.const 1854488
        f32.const -0x1p+0 (;=-1;)
        f32.store
        i32.const 1854536
        i32.const 0
        i32.store
        i32.const 1854500
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        i32.const 1854540
        i32.const 257
        i32.store16 align=1
      end
      local.get 0
      i32.const 0
      local.get 1
      i32.const 12
      i32.add
      local.get 4
      i32.const 0
      i32.ne
      i32.const 908636
      local.get 2
      i32.const 1854484
      i32.const 872080
      call $fn_6309
      local.get 1
      i32.load offset=20
      local.set 0
      local.get 1
      i32.const 0
      i32.store offset=20
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      i32.load offset=16
      local.set 0
      local.get 1
      i32.const 0
      i32.store offset=16
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    call $via_picture_recorder_finish_368
    local.get 1
    i32.const -64
    i32.sub
    global.set 0
    local.get 3
    i32.const -1
    i32.ne)
  ;; Function 12390
  ;; Initial table slot: 8125
  (func $fn_12390 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=296
    local.tee 4
    i32.load offset=8
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 6
    i32.store offset=4
    local.get 5
    local.get 4
    i32.load16_u offset=16
    i32.store16 offset=12
    local.get 5
    local.get 4
    i32.load offset=12
    i32.store offset=8
    local.get 5
    i32.load offset=4
    local.tee 4
    if (result i32)  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.set 6
    block  ;; label = @1
      local.get 5
      i32.load offset=4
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    local.get 6
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load8_u offset=171
    local.set 4
    local.get 0
    local.get 1
    i32.load offset=280
    i32.const 0
    local.get 2
    local.get 1
    i32.load offset=296
    i32.load offset=8
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.get 1
    i32.load offset=296
    i32.load offset=12
    local.get 3
    i32.const 0
    local.get 4
    call $fn_1413
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12391
  ;; Initial table slot: 8126
  (func $fn_12391 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=28
    local.set 6
    local.get 2
    i32.load offset=20
    local.set 4
    local.get 1
    f32.load offset=36
    local.set 10
    local.get 3
    i32.const 32
    i32.add
    local.tee 5
    local.get 1
    f32.load offset=40
    f32.store offset=12
    local.get 5
    local.get 10
    f32.store offset=8
    local.get 5
    local.get 4
    i32.store offset=4
    local.get 5
    local.get 6
    i32.store
    local.get 2
    i32.load offset=4
    local.tee 7
    i32.const 30
    i32.lt_u
    if  ;; label = @1
      local.get 1
      i32.load offset=280
      local.get 2
      i32.load
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 3
      i32.const 28
      i32.add
      local.tee 9
      local.get 4
      i32.store
      local.get 3
      local.get 2
      i64.load offset=12 align=4
      i64.store offset=16
      local.get 1
      i32.load offset=296
      i32.load offset=8
      local.tee 4
      if (result i32)  ;; label = @2
        local.get 4
        local.get 4
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      i32.load8_s offset=4
      local.set 6
      local.get 1
      i32.load offset=296
      local.tee 1
      i32.load offset=12
      local.set 4
      local.get 1
      i32.load offset=8
      i32.load8_u offset=171
      local.set 1
      local.get 3
      local.get 3
      i64.load offset=16
      i64.store
      local.get 7
      i32.const 2
      i32.shl
      i32.const 872272
      i32.add
      i32.load
      local.get 9
      i32.const 0
      local.get 3
      local.get 5
      local.get 6
      local.get 1
      local.get 4
      call $fn_2775
      local.set 5
      block  ;; label = @2
        local.get 3
        i32.load offset=28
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
      block  ;; label = @2
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        i32.const 1
        local.set 1
        local.get 3
        i32.const 12
        i32.add
        local.get 5
        local.get 2
        i32.load offset=8
        i32.const 1
        i32.ne
        if (result i32)  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          i32.const 862604837
          local.get 1
          i32.shr_u
          i32.const 1
          i32.and
          local.set 1
          local.get 2
          i32.load offset=8
        else
          i32.const 1
        end
        local.get 1
        call $fn_3744
        local.get 0
        local.get 3
        i32.load offset=12
        i32.store
      end
      local.get 3
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12392
  ;; Public source: skgpu::ganesh::Device::drawDrawable(SkCanvas*, SkDrawable*, SkMatrix const*) | src/gpu/ganesh/Device.cpp | match: likely
  ;; Initial table slot: 8148
  (func $fn_12392 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=280
        i32.load offset=8
        i32.load offset=8
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 236
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 4
            i64.const 69784829952
            i64.store offset=64
            local.get 4
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=48
            local.get 4
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=32
            local.get 4
            i32.const 32
            i32.add
            local.get 5
            local.get 3
            call $fn_406
            br 1 (;@3;)
          end
          local.get 4
          i32.const -64
          i32.sub
          local.get 5
          i64.load offset=32 align=4
          i64.store
          local.get 4
          local.get 5
          v128.load offset=16 align=4
          v128.store offset=48
          local.get 4
          local.get 5
          v128.load align=4
          v128.store offset=32
        end
        local.get 4
        i32.const 16
        i32.add
        local.tee 5
        local.get 0
        i32.const 304
        i32.add
        call $fn_2179
        local.get 2
        i32.const 1
        local.get 4
        i32.const 32
        i32.add
        local.tee 7
        local.get 5
        local.get 0
        i32.const 8
        i32.add
        local.get 2
        i32.load
        i32.load offset=40
        call_indirect (type 10)
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=296
        local.set 1
        local.get 4
        local.get 2
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 7
        local.get 5
        local.get 4
        call $fn_259
        drop
        local.get 6
        local.set 0
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 3
            i32.load offset=16
            local.tee 6
            i32.load8_u offset=64
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              local.get 6
              i32.const 48
              i32.add
              local.get 2
              i32.const 12
              i32.add
              i32.const 61269
              call $fn_236
              local.tee 3
              call $fn_352
              local.get 3
              call $fn_209
              drop
              local.get 1
              i32.load offset=4
            else
              local.get 3
            end
            drop
            local.get 1
            i32.const 40
            call $allocate_or_abort_207
            local.set 1
            block  ;; label = @5
              i32.const 1869192
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1869192
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1869188
              call $fn_445
              i32.store
              i32.const 1869192
              i32.const 257
              i32.store16 align=1
            end
            local.get 1
            i32.const 1869188
            i32.load
            i32.store16 offset=12
            local.get 1
            i64.const 0
            i64.store offset=4 align=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 1
            i32.const 0
            i32.store offset=32
            local.get 1
            i32.const 1837944
            i32.store
            local.get 1
            local.get 0
            i32.store offset=36
            local.get 1
            i32.const 1841948
            i32.store
            local.get 1
            local.get 5
            v128.load align=4
            v128.store offset=20 align=4
            local.get 1
            i32.const 0
            i32.store16 offset=14
            local.get 1
            call $fn_6378
            br 1 (;@3;)
          end
          local.get 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      local.get 3
      call $fn_2521
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 12393
  ;; Public source: skgpu::ganesh::Device::strikeDeviceInfo() const | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8107
  (func $fn_12393 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    local.get 1
    v128.load offset=28 align=4
    v128.store align=4
    local.get 1
    call $fn_2039
    local.set 2
    local.get 0
    local.get 1
    i32.const 284
    i32.add
    i32.store offset=20
    local.get 0
    local.get 2
    i32.store offset=16)
  ;; Function 12394
  ;; Public source: skgpu::ganesh::Device::drawSlug(SkCanvas*, sktext::gpu::Slug const*, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8128
  (func $fn_12394 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.const 236
      i32.add
      local.get 0
      i32.load offset=280
      i32.load offset=8
      i32.const 12
      i32.add
      i32.load8_u offset=97
      call $fn_6421
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=24
      local.get 4
      local.get 2
      i64.load offset=44 align=4
      local.tee 6
      i64.store offset=40
      local.get 4
      local.get 6
      i64.store offset=8
      local.get 4
      local.get 0
      i32.store offset=20
      local.get 4
      i32.const 1845652
      i32.store offset=16
      local.get 4
      local.get 4
      i32.const 16
      i32.add
      local.tee 0
      i32.store offset=32
      local.get 1
      local.get 4
      i32.const 8
      i32.add
      local.get 3
      local.get 2
      local.get 0
      call $fn_3802
      local.get 0
      local.get 4
      i32.load offset=32
      local.tee 1
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 0
      local.get 1
      local.get 1
      i32.load
      local.get 0
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12395
  ;; Public source: portable::cmplt_3_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 680
  (func $fn_12395 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.lt_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.lt_u
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.lt_u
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
  ;; Function 12396
  ;; Initial table slot: 8127
  (func $fn_12396 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load offset=28 align=4
    v128.store offset=32 align=8
    local.get 4
    local.get 1
    call $fn_2039
    i32.store offset=48
    local.get 4
    local.get 1
    i32.const 284
    i32.add
    i32.store offset=52
    call $fn_979
    local.set 5
    local.get 4
    local.get 4
    i64.load offset=48
    i64.store offset=24
    local.get 4
    local.get 4
    v128.load offset=32 align=8
    v128.store offset=8 align=8
    local.get 4
    i32.const 60
    i32.add
    local.get 1
    i32.const 236
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 8
    i32.add
    local.get 5
    call $fn_6420
    local.get 0
    local.get 4
    i32.load offset=60
    i32.store
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12397
  ;; Initial table slot: 8160
  (func $fn_12397 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 17
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 17
      i32.const 48
      i32.add
      local.get 11
      i32.const 80
      i32.add
      i32.const 28923
      call $fn_236
      local.tee 17
      call $fn_352
      local.get 17
      call $fn_209
      drop
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      i32.eqz
      if  ;; label = @2
        local.get 11
        local.get 0
        v128.load offset=28 align=4
        v128.store offset=80 align=8
        local.get 11
        local.get 0
        call $fn_2039
        i32.store offset=96
        local.get 11
        local.get 0
        i32.const 284
        i32.add
        i32.store offset=100
        call $fn_979
        local.set 19
        local.get 11
        local.get 11
        i64.load offset=96
        i64.store offset=24
        local.get 11
        local.get 11
        v128.load offset=80 align=8
        v128.store offset=8 align=8
        local.get 11
        i32.const 104
        i32.add
        local.get 0
        i32.const 236
        i32.add
        local.tee 17
        local.get 2
        local.get 3
        local.get 11
        i32.const 8
        i32.add
        local.get 19
        call $fn_6420
        local.get 11
        i32.load offset=104
        local.tee 19
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 19
          local.get 17
          local.get 0
          i32.load offset=280
          i32.load offset=8
          i32.load8_u offset=109
          call $fn_6421
          i32.eqz
          br_if 0 (;@3;)
          local.get 19
          i32.load offset=24
          local.get 11
          local.get 19
          i64.load offset=44 align=4
          local.tee 37
          i64.store offset=104
          local.get 11
          local.get 37
          i64.store
          local.get 11
          local.get 0
          i32.store offset=84
          local.get 11
          i32.const 1845652
          i32.store offset=80
          local.get 11
          local.get 11
          i32.const 80
          i32.add
          local.tee 0
          i32.store offset=96
          local.get 1
          local.get 11
          local.get 3
          local.get 19
          local.get 0
          call $fn_3802
          local.get 0
          local.get 11
          i32.load offset=96
          local.tee 1
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 16
          else
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
            i32.const 20
          end
          local.set 0
          local.get 1
          local.get 1
          i32.load
          local.get 0
          i32.add
          i32.load
          call_indirect (type 0)
        end
        local.get 19
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 19
        local.get 19
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=296
      local.set 17
      local.get 11
      local.get 0
      v128.load offset=28 align=4
      v128.store offset=56 align=8
      local.get 11
      local.get 0
      call $fn_2039
      i32.store offset=72
      local.get 11
      local.get 0
      i32.const 284
      i32.add
      i32.store offset=76
      local.get 11
      local.get 11
      i32.const -64
      i32.sub
      v128.load align=8
      v128.store offset=40 align=8
      local.get 11
      local.get 11
      i64.load offset=56
      i64.store offset=32
      local.get 0
      i32.const 236
      i32.add
      local.set 5
      global.get 0
      i32.const -64
      i32.add
      local.tee 16
      global.set 0
      local.get 16
      local.get 0
      i32.const 304
      i32.add
      i32.store offset=60
      block  ;; label = @2
        local.get 17
        i32.load offset=4
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 17
        i32.load offset=4
        i32.load offset=16
        local.tee 0
        i32.load8_u offset=64
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 48
          i32.add
          local.get 16
          i32.const 32
          i32.add
          i32.const 28886
          call $fn_236
          local.tee 0
          call $fn_352
          local.get 0
          call $fn_209
          drop
        end
        local.get 17
        i32.load offset=8
        local.tee 0
        if (result i32)  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        i32.load8_u offset=6
        br_if 0 (;@2;)
        local.get 17
        i32.load offset=4
        i32.load offset=8
        i32.load offset=124
        local.set 0
        local.get 16
        local.get 5
        i32.store offset=44
        local.get 16
        local.get 17
        i32.store offset=36
        local.get 16
        i32.const 1842120
        i32.store offset=32
        local.get 16
        local.get 16
        i32.const 32
        i32.add
        local.tee 17
        i32.store offset=48
        local.get 16
        local.get 16
        i32.const 60
        i32.add
        i32.store offset=40
        local.get 16
        local.get 11
        v128.load offset=40 align=4
        v128.store offset=16 align=8
        local.get 16
        local.get 11
        i64.load offset=32 align=4
        i64.store offset=8
        local.get 1
        local.set 19
        global.get 0
        i32.const 48
        i32.sub
        local.tee 14
        global.set 0
        local.get 14
        local.get 16
        v128.load offset=16 align=4
        v128.store offset=16 align=8
        local.get 14
        local.get 16
        i64.load offset=8 align=4
        i64.store offset=8
        global.get 0
        i32.const 192
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        local.get 5
        i64.load offset=32 align=4
        i64.store offset=184
        local.get 6
        local.get 5
        v128.load offset=16 align=4
        v128.store offset=168 align=8
        local.get 6
        local.get 5
        v128.load align=4
        v128.store offset=152 align=8
        local.get 6
        i32.const 152
        i32.add
        local.tee 5
        local.get 2
        f32.load offset=28
        local.get 2
        f32.load offset=32
        call $fn_867
        drop
        local.get 3
        local.set 7
        local.get 5
        local.set 8
        local.get 14
        i32.const 8
        i32.add
        local.set 1
        global.get 0
        i32.const 16
        i32.sub
        local.tee 23
        global.set 0
        i32.const 16
        local.set 21
        f32.const 0x1p+0 (;=1;)
        local.set 29
        block (result f32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.tee 4
              i32.load offset=8
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.load
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=8
              local.tee 22
              i32.eqz
              br_if 1 (;@4;)
              local.get 22
              local.get 23
              i32.const 8
              i32.add
              local.get 22
              i32.load
              i32.load offset=44
              call_indirect (type 3)
              br_if 1 (;@4;)
            end
            f32.const 0x1p+0 (;=1;)
            local.set 30
            f32.const 0x1p+0 (;=1;)
            local.set 27
            f32.const 0x0p+0 (;=0;)
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=4
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 4
              i32.load
              local.tee 21
              local.get 1
              i32.const 56
              i32.mul
              i32.add
              local.set 10
              loop  ;; label = @6
                local.get 21
                i32.load8_u offset=53
                i32.const 2
                i32.eq
                local.tee 1
                i32.eqz
                if  ;; label = @7
                  local.get 21
                  i32.const 56
                  i32.add
                  local.tee 21
                  local.get 10
                  i32.ne
                  br_if 1 (;@6;)
                end
              end
              local.get 1
            else
              i32.const 0
            end
            if  ;; label = @5
              local.get 14
              i32.load offset=12
              local.set 9
              local.get 7
              call $fn_1734
              drop
              br 1 (;@4;)
            end
            local.get 7
            call $fn_1734
            local.tee 1
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 54
            i32.mul
            local.get 1
            i32.const 255
            i32.and
            i32.const 19
            i32.mul
            i32.add
            local.get 1
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 183
            i32.mul
            i32.add
            local.tee 12
            i32.const 8
            i32.shr_u
            local.tee 1
            local.get 12
            i32.const 130816
            i32.and
            i32.add
            local.tee 10
            i32.const 13
            i32.shr_u
            i32.const 36
            i32.mul
            local.get 10
            i32.const 14
            i32.shr_u
            i32.or
            i32.const 8
            i32.shl
            local.get 10
            local.get 1
            i32.const 16
            i32.shl
            i32.add
            local.tee 1
            i32.const 21
            i32.shr_u
            i32.const 36
            i32.mul
            local.get 1
            i32.const 22
            i32.shr_u
            i32.add
            i32.const 16
            i32.shl
            i32.or
            local.get 12
            i32.const 13
            i32.shr_u
            i32.const 36
            i32.mul
            local.get 12
            i32.const 14
            i32.shr_u
            i32.add
            i32.add
            i32.const 16777216
            i32.sub
            local.set 13
          end
          local.get 4
          i32.load offset=8
          local.tee 1
          if (result i64)  ;; label = @4
            local.get 1
            i64.load32_u offset=20
          else
            i64.const 0
          end
          local.get 14
          i32.load offset=24
          local.set 15
          local.get 7
          f32.load offset=44
          local.set 33
          local.get 7
          f32.load offset=40
          local.set 34
          local.get 7
          i32.load8_u offset=48
          local.set 18
          local.get 23
          i64.load offset=8
          local.set 38
          local.get 4
          f32.load offset=16
          local.set 30
          local.get 4
          f32.load offset=24
          local.set 27
          local.get 23
          local.get 4
          f32.load offset=12
          local.get 4
          i64.load offset=28 align=4
          local.tee 37
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 26
          f32.add
          f64.promote_f32
          local.get 4
          f32.load offset=20
          local.get 26
          f32.add
          f64.promote_f32
          f64.add
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f32.demote_f64
          f32.store
          local.get 23
          local.get 30
          local.get 37
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          f32.reinterpret_i32
          local.tee 26
          f32.add
          f64.promote_f32
          local.get 27
          local.get 26
          f32.add
          f64.promote_f32
          f64.add
          f64.const 0x1p-1 (;=0.5;)
          f64.mul
          f32.demote_f64
          f32.store offset=4
          local.get 18
          i32.const 4
          i32.shr_u
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=4
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load
              local.tee 4
              local.get 1
              i32.const 56
              i32.mul
              i32.add
              local.set 10
              i32.const 0
              local.set 21
              loop  ;; label = @6
                local.get 4
                i32.const 36
                i32.add
                local.get 8
                local.get 23
                call $fn_3436
                local.set 27
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 14
                    i32.load offset=28
                    local.tee 24
                    i32.load8_u offset=8
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load offset=8
                    br_if 0 (;@8;)
                    local.get 27
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load8_u offset=48
                    local.tee 1
                    i32.const 64
                    i32.lt_u
                    local.get 1
                    i32.const 192
                    i32.and
                    i32.const 64
                    i32.eq
                    local.get 7
                    f32.load offset=40
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    i32.and
                    i32.or
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 24
                    i32.load8_u offset=9
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      i32.load offset=36
                      local.tee 20
                      i32.const 192
                      i32.and
                      i32.const 128
                      i32.eq
                      if  ;; label = @10
                        local.get 8
                        i32.const 15
                        i32.const 15
                        i32.const 15
                        i32.const 192
                        local.get 8
                        f32.load offset=32
                        f32.const 0x1p+0 (;=1;)
                        f32.ne
                        select
                        local.get 8
                        f32.load offset=28
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        select
                        local.get 8
                        f32.load offset=24
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        select
                        local.tee 20
                        i32.store offset=36
                      end
                      local.get 20
                      i32.const 8
                      i32.and
                      br_if 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 24
                      f32.load
                      local.get 27
                      f32.le
                      br_if 0 (;@9;)
                      local.get 8
                      i32.load offset=36
                      local.tee 20
                      i32.const 192
                      i32.and
                      i32.const 128
                      i32.eq
                      if  ;; label = @10
                        local.get 8
                        i32.const 15
                        i32.const 15
                        i32.const 15
                        i32.const 192
                        local.get 8
                        f32.load offset=32
                        f32.const 0x1p+0 (;=1;)
                        f32.ne
                        select
                        local.get 8
                        f32.load offset=28
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        select
                        local.get 8
                        f32.load offset=24
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        select
                        local.tee 20
                        i32.store offset=36
                      end
                      local.get 20
                      i32.const 8
                      i32.and
                      br_if 0 (;@9;)
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.get 27
                    local.get 24
                    f32.load offset=4
                    f32.le
                    br_if 1 (;@7;)
                    drop
                  end
                  f32.const 0x1.fcp+7 (;=254;)
                  f32.const 0x1p+8 (;=256;)
                  local.get 24
                  i32.load8_u offset=11
                  select
                  local.set 26
                  local.get 8
                  i32.load offset=36
                  local.tee 20
                  i32.const 192
                  i32.and
                  i32.const 128
                  i32.eq
                  if  ;; label = @8
                    local.get 8
                    i32.const 15
                    i32.const 15
                    i32.const 15
                    i32.const 192
                    local.get 8
                    f32.load offset=32
                    f32.const 0x1p+0 (;=1;)
                    f32.ne
                    select
                    local.get 8
                    f32.load offset=28
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.get 8
                    f32.load offset=24
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.tee 20
                    i32.store offset=36
                  end
                  local.get 20
                  i32.const 8
                  i32.and
                  i32.eqz
                  local.get 27
                  f32.const 0x0p+0 (;=0;)
                  f32.gt
                  i32.and
                  local.get 26
                  local.get 27
                  f32.gt
                  i32.and
                end
                local.get 21
                i32.or
                local.set 21
                local.get 4
                i32.const 56
                i32.add
                local.tee 4
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 21
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              f32.load offset=20
              local.set 29
              local.get 8
              f32.load offset=8
              local.set 28
              local.get 8
              i32.load offset=36
              local.tee 4
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 8
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 8
                f32.load offset=32
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 8
                f32.load offset=28
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 8
                f32.load offset=24
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 4
                i32.store offset=36
              end
              local.get 4
              i32.const 8
              i32.and
              if  ;; label = @6
                local.get 29
                f32.const 0x1p+0 (;=1;)
                local.get 8
                f32.load offset=32
                local.tee 26
                f32.div
                local.get 26
                local.get 26
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 26
                f32.mul
                local.set 29
                local.get 28
                local.get 26
                f32.mul
                local.set 28
              end
              local.get 29
              local.get 29
              f32.floor
              f32.sub
              local.set 31
              local.get 28
              local.get 28
              f32.floor
              f32.sub
              local.set 32
              i32.const 128
              local.set 21
              i32.const 1
              br 1 (;@4;)
            end
            i32.const 908636
            local.tee 8
            i32.load offset=36
            local.set 21
            i32.const 908656
            f32.load
            local.set 31
            i32.const 908644
            f32.load
            local.set 32
            i32.const 0
          end
          local.set 7
          local.get 22
          i32.const 0
          i32.ne
          local.set 1
          local.get 18
          i32.const 6
          i32.shr_u
          local.set 22
          i32.const 3
          i32.and
          local.set 20
          i32.wrap_i64
          local.set 4
          local.get 8
          f32.load offset=28
          local.set 28
          local.get 8
          f32.load offset=16
          local.set 29
          local.get 8
          f32.load offset=12
          local.set 35
          local.get 8
          f32.load offset=4
          local.set 36
          local.get 8
          f32.load
          local.set 30
          local.get 8
          f32.load offset=32
          local.set 27
          i32.const 1
          local.set 10
          local.get 8
          f32.load offset=24
        end
        local.set 26
        local.get 6
        local.get 20
        i32.store8 offset=151
        local.get 6
        local.get 22
        i32.store8 offset=150
        local.get 6
        local.get 1
        i32.store8 offset=149
        local.get 6
        local.get 7
        i32.store8 offset=148
        local.get 6
        local.get 21
        i32.store offset=144
        local.get 6
        local.get 27
        f32.store offset=140
        local.get 6
        local.get 28
        f32.store offset=136
        local.get 6
        local.get 26
        f32.store offset=132
        local.get 6
        local.get 31
        f32.store offset=128
        local.get 6
        local.get 29
        f32.store offset=124
        local.get 6
        local.get 35
        f32.store offset=120
        local.get 6
        local.get 32
        f32.store offset=116
        local.get 6
        local.get 36
        f32.store offset=112
        local.get 6
        local.get 30
        f32.store offset=108
        local.get 6
        local.get 15
        i32.store offset=104
        local.get 6
        local.get 38
        i64.store offset=96 align=4
        local.get 6
        local.get 9
        i32.store offset=92
        local.get 6
        local.get 33
        f32.store offset=88
        local.get 6
        local.get 34
        f32.store offset=84
        local.get 6
        local.get 13
        i32.store offset=80
        local.get 6
        local.get 4
        i32.store offset=76
        local.get 6
        local.get 10
        i32.store8 offset=72
        local.get 23
        i32.const 16
        i32.add
        global.set 0
        local.get 6
        i32.const 76
        i32.add
        local.set 18
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 6
            i32.load8_u offset=72
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 0
            i32.const 1
            i32.atomic.rmw8.xchg_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              call $fn_435
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.tee 12
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      i32.const 1
                      local.get 18
                      i32.load
                      local.tee 10
                      i32.const 16
                      i32.shr_u
                      local.get 10
                      i32.xor
                      i32.const -2048144789
                      i32.mul
                      local.tee 1
                      i32.const 13
                      i32.shr_u
                      local.get 1
                      i32.xor
                      i32.const -1028477387
                      i32.mul
                      local.tee 1
                      i32.const 16
                      i32.shr_u
                      local.get 1
                      i32.xor
                      local.tee 1
                      local.get 1
                      i32.const 1
                      i32.le_u
                      select
                      local.tee 8
                      local.get 12
                      i32.const 1
                      i32.sub
                      i32.and
                      local.set 7
                      local.get 0
                      i32.load offset=20
                      local.set 4
                      loop  ;; label = @10
                        local.get 4
                        local.get 7
                        i32.const 5
                        i32.shl
                        i32.add
                        local.tee 9
                        i32.load
                        local.tee 1
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 1
                        local.get 8
                        i32.eq
                        if  ;; label = @11
                          local.get 10
                          local.get 9
                          i32.load offset=4
                          i32.eq
                          br_if 3 (;@8;)
                        end
                        local.get 7
                        local.get 12
                        i32.const 0
                        local.get 7
                        i32.const 0
                        i32.le_s
                        select
                        i32.add
                        i32.const 1
                        i32.sub
                        local.set 7
                        local.get 25
                        i32.const 1
                        i32.add
                        local.tee 25
                        local.get 12
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 6
                    i32.const 0
                    i32.store offset=68
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      i32.load offset=24
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 7
                      loop  ;; label = @10
                        local.get 9
                        i32.load offset=20
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.const 40
                        i32.add
                        local.get 18
                        call $fn_2796
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          local.get 9
                          i32.load offset=24
                          i32.lt_s
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                      end
                      local.get 7
                      local.get 9
                      i32.load offset=24
                      i32.ge_s
                      br_if 3 (;@6;)
                      local.get 9
                      i32.load offset=20
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 10
                      br_if 1 (;@8;)
                    end
                    local.get 6
                    i32.const 0
                    i32.store offset=68
                    br 1 (;@7;)
                  end
                  local.get 10
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 6
                  local.get 10
                  i32.store offset=68
                  local.get 10
                  local.get 0
                  i32.load offset=4
                  local.tee 1
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load offset=12
                  local.tee 8
                  local.set 7
                  local.get 10
                  i32.load offset=8
                  local.tee 4
                  if  ;; label = @8
                    local.get 4
                    local.get 8
                    i32.store offset=12
                    local.get 1
                    local.set 7
                  end
                  local.get 8
                  local.get 0
                  local.get 8
                  select
                  local.get 4
                  i32.store offset=8
                  local.get 10
                  local.get 7
                  i32.store offset=12
                  local.get 10
                  i32.const 0
                  i32.store offset=8
                  local.get 7
                  if  ;; label = @8
                    local.get 7
                    local.get 10
                    i32.store offset=8
                  end
                  local.get 0
                  local.get 10
                  i32.store offset=4
                  local.get 0
                  i32.load offset=8
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 10
                  i32.store offset=8
                end
                local.get 0
                i32.const 0
                i32.atomic.store8
                br 1 (;@5;)
              end
              unreachable
            end
            local.get 14
            local.get 6
            i32.load offset=68
            local.tee 7
            i32.store offset=44
            i32.const 0
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            drop
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.load offset=28
                local.tee 1
                i32.load offset=40
                br_if 0 (;@6;)
                local.get 1
                local.get 5
                call $fn_590
                br_if 0 (;@6;)
                i32.const 0
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 7
                i32.load offset=44
                br_if 0 (;@6;)
                local.get 7
                i32.load offset=36
                local.get 3
                call $fn_1734
                i32.eq
                br_if 0 (;@6;)
                i32.const 0
                br 1 (;@5;)
              end
              local.get 7
              i32.load offset=28
              i32.load offset=40
              local.tee 4
              if (result i32)  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  local.get 3
                  local.get 5
                  local.get 4
                  i32.load
                  i32.load offset=16
                  call_indirect (type 5)
                  local.tee 1
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=4
                    local.tee 4
                    br_if 1 (;@7;)
                  end
                end
                local.get 1
              else
                i32.const 1
              end
            end
            br_if 1 (;@3;)
            local.get 0
            i32.const 1
            i32.atomic.rmw8.xchg_u
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              call $fn_435
            end
            local.get 0
            local.get 7
            call $fn_6412
            local.get 0
            i32.const 0
            i32.atomic.store8
            local.get 14
            i32.load offset=44
          end
          local.set 10
          local.get 6
          local.get 14
          v128.load offset=16 align=4
          v128.store offset=48 align=8
          local.get 6
          local.get 14
          i64.load offset=8 align=4
          i64.store offset=40
          call $fn_979
          local.set 7
          local.get 6
          local.get 6
          i64.load offset=56
          i64.store offset=24
          local.get 6
          local.get 6
          v128.load offset=40 align=8
          v128.store offset=8 align=8
          global.get 0
          i32.const -64
          i32.add
          local.tee 9
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              call $fn_6430
              local.tee 1
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                call $fn_6423
                br 1 (;@5;)
              end
              local.get 1
              i32.const 2147479551
              i32.lt_u
              br_if 1 (;@4;)
            end
            call $fn_3800
          end
          local.get 1
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.tee 1
          i32.const 4115
          i32.add
          i32.const -4096
          i32.and
          local.get 1
          i32.const 20
          i32.add
          local.get 1
          i32.const 32748
          i32.sub
          i32.const 2147446783
          i32.lt_u
          select
          local.tee 4
          i32.const 2147483531
          i32.ge_s
          if  ;; label = @4
            call $fn_6422
          end
          local.get 9
          i32.const 52
          i32.add
          local.get 4
          i32.const 116
          i32.add
          local.tee 5
          call $allocate_or_abort_207
          local.tee 1
          i32.const 116
          i32.add
          local.get 4
          local.get 4
          i32.const 1
          i32.shr_s
          call $fn_3806
          local.set 4
          local.get 9
          local.get 5
          i32.store offset=36
          local.get 9
          local.get 1
          i32.store offset=32
          local.get 4
          i32.load
          local.set 1
          local.get 4
          i32.const 0
          i32.store
          local.get 9
          local.get 1
          i32.store offset=40
          local.get 9
          local.get 4
          i32.load offset=4
          i32.store offset=44
          local.get 9
          local.get 4
          i32.load offset=8
          i32.store offset=48
          local.get 4
          call $fn_438
          drop
          local.get 9
          local.get 6
          v128.load offset=16 align=4
          v128.store offset=16 align=8
          local.get 9
          local.get 6
          i64.load offset=8 align=4
          i64.store offset=8
          local.get 2
          local.get 6
          i32.const 152
          i32.add
          local.get 3
          local.get 9
          i32.const 8
          i32.add
          local.get 7
          local.get 9
          i32.const 40
          i32.add
          local.tee 8
          call $fn_6429
          local.set 4
          local.get 3
          call $fn_1734
          local.set 7
          local.get 9
          i32.load offset=32
          local.set 12
          local.get 9
          i32.const 0
          i32.store offset=32
          local.get 9
          i32.load offset=36
          local.set 5
          local.get 12
          i32.const 0
          i32.store offset=12
          local.get 12
          i32.const 1839040
          i32.store
          local.get 12
          i64.const 1
          i64.store offset=4 align=4
          local.get 9
          i32.load offset=40
          local.set 1
          local.get 9
          i32.const 0
          i32.store offset=40
          local.get 12
          local.get 1
          i32.store offset=16
          local.get 12
          local.get 9
          i32.load offset=44
          i32.store offset=20
          local.get 9
          i32.load offset=48
          local.set 1
          local.get 12
          i64.const 69784829952
          i64.store offset=104 align=4
          local.get 12
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=88 align=4
          local.get 12
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=72 align=4
          local.get 12
          local.get 7
          i32.store offset=36
          local.get 12
          local.get 5
          i32.store offset=32
          local.get 12
          local.get 4
          i32.store offset=28
          local.get 12
          local.get 1
          i32.store offset=24
          local.get 6
          local.get 12
          i32.store offset=68
          local.get 8
          call $fn_438
          drop
          local.get 9
          i32.load offset=32
          local.set 1
          local.get 9
          i32.const 0
          i32.store offset=32
          local.get 1
          if  ;; label = @4
            local.get 1
            call $free
          end
          local.get 9
          i32.const -64
          i32.sub
          global.set 0
          local.get 6
          i32.load offset=68
          local.set 1
          local.get 6
          i32.const 0
          i32.store offset=68
          local.get 14
          local.get 1
          i32.store offset=44
          block  ;; label = @4
            local.get 10
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 10
              local.get 10
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 6
            i32.load offset=68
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
          local.get 6
          i32.load8_u offset=72
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 14
          i32.load offset=44
          local.tee 9
          i32.const 40
          i32.add
          local.get 18
          i32.const 76
          memory.copy
          local.get 9
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 6
          local.get 9
          i32.store offset=36
          i32.const 0
          local.set 4
          global.get 0
          i32.const 16
          i32.sub
          local.tee 13
          global.set 0
          local.get 0
          i32.const 1
          i32.atomic.rmw8.xchg_u
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            call $fn_435
          end
          local.get 6
          i32.load offset=36
          local.set 1
          local.get 6
          i32.const 0
          i32.store offset=36
          local.get 13
          local.get 1
          i32.store offset=8
          global.get 0
          i32.const 32
          i32.sub
          local.tee 15
          global.set 0
          local.get 13
          i32.load offset=8
          i32.load offset=40
          local.set 18
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.tee 1
                i32.load offset=16
                local.tee 12
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 1
                local.get 18
                i32.const 16
                i32.shr_u
                local.get 18
                i32.xor
                i32.const -2048144789
                i32.mul
                local.tee 0
                i32.const 13
                i32.shr_u
                local.get 0
                i32.xor
                i32.const -1028477387
                i32.mul
                local.tee 0
                i32.const 16
                i32.shr_u
                local.get 0
                i32.xor
                local.tee 0
                local.get 0
                i32.const 1
                i32.le_u
                select
                local.tee 8
                local.get 12
                i32.const 1
                i32.sub
                i32.and
                local.set 5
                local.get 1
                i32.load offset=20
                local.set 7
                loop  ;; label = @7
                  local.get 7
                  local.get 5
                  i32.const 5
                  i32.shl
                  i32.add
                  local.tee 10
                  i32.load
                  local.tee 0
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 8
                  i32.eq
                  if  ;; label = @8
                    local.get 18
                    local.get 10
                    i32.load offset=4
                    i32.eq
                    br_if 3 (;@5;)
                  end
                  local.get 5
                  local.get 12
                  i32.const 0
                  local.get 5
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 5
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  local.get 12
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 15
              local.get 18
              i32.store offset=8
              local.get 15
              i64.const 17179869184
              i64.store offset=24 align=4
              local.get 15
              local.get 15
              i32.const 12
              i32.add
              i32.store offset=20
              global.get 0
              i32.const 32
              i32.sub
              local.tee 4
              global.set 0
              local.get 4
              local.get 18
              i32.store offset=4
              local.get 15
              i32.const 8
              i32.add
              local.tee 5
              i32.load
              local.set 0
              local.get 4
              local.get 4
              i32.const 12
              i32.add
              i32.store offset=20
              local.get 4
              local.get 0
              i32.store offset=8
              local.get 4
              i64.const 17179869184
              i64.store offset=24 align=4
              local.get 4
              i32.const 20
              i32.add
              local.get 5
              i32.const 12
              i32.add
              call $fn_2794
              local.get 1
              i32.const 12
              i32.add
              local.tee 5
              i32.load offset=4
              local.tee 0
              i32.const 3
              i32.mul
              local.get 5
              i32.load
              i32.const 2
              i32.shl
              i32.le_s
              if  ;; label = @6
                local.get 5
                i32.const 4
                local.get 0
                i32.const 1
                i32.shl
                local.get 0
                i32.const 0
                i32.le_s
                select
                call $fn_3797
              end
              local.get 5
              local.get 4
              i32.const 4
              i32.add
              call $fn_6408
              local.get 4
              i32.load offset=24
              local.tee 0
              if  ;; label = @6
                local.get 4
                i32.load offset=20
                local.tee 8
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                local.set 0
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.load
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 7
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 8
                  i32.const 4
                  i32.add
                  local.tee 8
                  local.get 0
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              i32.load8_u offset=28
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 4
                i32.load offset=20
                call $free_if_nonzero_208
              end
              local.get 4
              i32.const 32
              i32.add
              global.set 0
              i32.const 4
              i32.add
              local.set 4
              local.get 15
              i32.load offset=24
              local.tee 0
              if  ;; label = @6
                local.get 15
                i32.load offset=20
                local.tee 5
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                local.set 0
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 7
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 5
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 0
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 15
              i32.load8_u offset=28
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 15
              i32.load offset=20
              call $free_if_nonzero_208
              br 1 (;@4;)
            end
            local.get 10
            i32.const 8
            i32.add
            local.set 4
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load offset=16
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 13
                i32.load offset=8
                i32.const 40
                i32.add
                local.set 0
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 4
                  i32.load offset=12
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.const 40
                  i32.add
                  local.get 0
                  call $fn_2796
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 4
                    i32.load offset=16
                    i32.lt_s
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 4
                i32.load offset=16
                local.get 5
                i32.gt_s
                if  ;; label = @7
                  local.get 4
                  i32.load offset=12
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 0
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 13
                  i32.load offset=8
                  local.set 5
                  local.get 13
                  local.get 0
                  i32.store offset=8
                  local.get 5
                  i32.eqz
                  br_if 3 (;@4;)
                  br 2 (;@5;)
                end
                unreachable
              end
              local.get 13
              i32.load offset=8
              local.tee 5
              i32.const 0
              i32.store offset=8
              local.get 5
              local.get 1
              i32.load offset=4
              local.tee 0
              i32.store offset=12
              local.get 0
              if  ;; label = @6
                local.get 0
                local.get 5
                i32.store offset=8
              end
              local.get 1
              local.get 5
              i32.store offset=4
              local.get 1
              i32.load offset=8
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 5
                i32.store offset=8
              end
              local.get 1
              local.get 1
              i32.load offset=28
              local.get 5
              i32.load offset=32
              i32.add
              i32.store offset=28
              local.get 5
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 15
              local.get 5
              i32.store offset=4
              local.get 4
              i32.const 12
              i32.add
              local.get 15
              i32.const 4
              i32.add
              call $fn_311
              drop
              local.get 15
              i32.load offset=4
              local.tee 5
              i32.eqz
              br_if 1 (;@4;)
            end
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
          local.get 13
          i32.load offset=8
          local.set 7
          local.get 1
          call $fn_6411
          block  ;; label = @4
            local.get 1
            i32.load offset=28
            local.get 1
            i32.load offset=24
            i32.le_u
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            local.set 5
            loop  ;; label = @5
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              local.get 7
              i32.eq
              br_if 1 (;@4;)
              local.get 5
              i32.load offset=8
              local.get 1
              local.get 5
              call $fn_6412
              local.set 5
              local.get 1
              i32.load offset=28
              local.get 1
              i32.load offset=24
              i32.gt_u
              br_if 0 (;@5;)
            end
          end
          local.get 13
          i32.load offset=8
          local.set 0
          local.get 13
          i32.const 0
          i32.store offset=8
          local.get 13
          local.get 0
          i32.store offset=12
          local.get 15
          i32.const 32
          i32.add
          global.set 0
          local.get 13
          i32.load offset=12
          local.set 0
          local.get 13
          i32.const 0
          i32.store offset=12
          local.get 6
          i32.load offset=36
          local.set 5
          local.get 6
          local.get 0
          i32.store offset=36
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 13
            i32.load offset=12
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
          block  ;; label = @4
            local.get 13
            i32.load offset=8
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
          local.get 2
          i32.load offset=8
          local.tee 0
          local.get 1
          i32.load offset=32
          i32.atomic.store offset=24
          local.get 0
          i32.const 7314
          i32.atomic.store offset=28
          local.get 6
          i32.load offset=36
          local.set 0
          local.get 6
          i32.const 0
          i32.store offset=36
          local.get 6
          local.get 0
          i32.store offset=68
          local.get 1
          i32.const 0
          i32.atomic.store8
          local.get 13
          i32.const 16
          i32.add
          global.set 0
          local.get 6
          i32.load offset=68
          local.set 0
          local.get 6
          i32.const 0
          i32.store offset=68
          local.get 14
          local.get 0
          i32.store offset=44
          local.get 9
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 9
            local.get 9
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 6
            i32.load offset=68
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
          local.get 6
          i32.load offset=36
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
        i32.const 192
        i32.add
        global.set 0
        local.get 14
        local.get 2
        i64.load offset=28 align=4
        local.tee 37
        i64.store offset=32
        local.get 14
        local.get 37
        i64.store
        local.get 14
        i32.load offset=44
        local.set 2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        local.get 2
        i32.load offset=28
        local.get 1
        local.get 14
        i64.load align=4
        local.tee 37
        i64.store
        local.get 1
        local.get 37
        i64.store offset=8
        local.get 19
        local.get 1
        local.get 3
        local.get 2
        local.get 17
        call $fn_3802
        local.get 1
        i32.const 16
        i32.add
        global.set 0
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
        local.get 14
        i32.const 48
        i32.add
        global.set 0
        local.get 17
        local.get 16
        i32.load offset=48
        local.tee 1
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 0
        local.get 1
        local.get 1
        i32.load
        local.get 0
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 16
      i32.const -64
      i32.sub
      global.set 0
    end
    local.get 11
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 12398
  ;; Public source: skgpu::ganesh::Device::drawAtlas(SkSpan<SkRSXform const, 4294967295ul>, SkSpan<SkRect const, 4294967295ul>, SkSpan<unsigned int const, 4294967295ul>, sk_sp<SkBlender>, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: close
  ;; Initial table slot: 8145
  (func $fn_12398 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 7
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 7
      i32.const 48
      i32.add
      local.get 6
      i32.const 48
      i32.add
      i32.const 37397
      call $fn_236
      local.tee 7
      call $fn_352
      local.get 7
      call $fn_209
      drop
    end
    local.get 6
    i32.const 1
    i32.store8 offset=60
    local.get 6
    i32.const 0
    i32.store offset=56
    local.get 6
    i64.const 0
    i64.store offset=48 align=4
    local.get 6
    i32.const 872108
    v128.load align=4
    v128.store offset=64 align=4
    local.get 0
    i32.const 236
    i32.add
    local.set 7
    local.get 0
    i32.load offset=296
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=4
        if  ;; label = @3
          local.get 8
          local.get 5
          local.get 7
          local.get 4
          i32.load
          local.get 6
          i32.const 48
          i32.add
          call $fn_3717
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 8
        local.get 5
        local.get 7
        local.get 6
        i32.const 48
        i32.add
        call $fn_740
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=296
      local.get 6
      local.get 1
      i64.load align=4
      local.tee 13
      i64.store offset=40
      local.get 6
      local.get 2
      i64.load align=4
      local.tee 14
      i64.store offset=32
      local.get 6
      local.get 3
      i64.load align=4
      local.tee 15
      i64.store offset=24
      local.get 6
      local.get 13
      i64.store offset=16
      local.get 6
      local.get 14
      i64.store offset=8
      local.get 6
      local.get 15
      i64.store
      local.get 0
      i32.const 304
      i32.add
      local.set 11
      local.get 6
      i32.const 48
      i32.add
      local.set 3
      local.get 0
      i32.const 236
      i32.add
      local.set 5
      global.get 0
      i32.const 32
      i32.sub
      local.tee 1
      global.set 0
      local.tee 0
      i32.load offset=4
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.load offset=16
        local.tee 2
        i32.load8_u offset=64
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.const 48
          i32.add
          local.get 1
          i32.const 8
          i32.add
          i32.const 37367
          call $fn_236
          local.tee 2
          call $fn_352
          local.get 2
          call $fn_209
          drop
        end
        local.get 0
        i32.load offset=8
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 2
        local.get 0
        i32.load offset=4
        drop
        i32.const 2
        i32.const 2
        i32.const 0
        local.get 0
        i32.load8_u offset=68
        i32.const 1
        i32.and
        select
        local.get 2
        i32.load8_s offset=4
        i32.const 1
        i32.gt_s
        select
        local.set 4
        local.get 6
        i32.load offset=20
        local.set 7
        local.get 6
        i32.load offset=16
        local.set 8
        local.get 6
        i32.load offset=8
        local.set 9
        local.get 6
        i32.load
        local.set 10
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        local.get 3
        v128.load offset=16 align=4
        v128.store align=8
        block (result i32)  ;; label = @3
          local.get 3
          i32.load8_u offset=12
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 156
            call $allocate_or_abort_207
            i32.const 0
            local.get 2
            local.get 5
            local.get 4
            local.get 7
            local.get 8
            local.get 9
            local.get 10
            call $fn_6327
            br 1 (;@3;)
          end
          i32.const 172
          call $allocate_or_abort_207
          local.tee 12
          local.get 12
          i32.const 156
          i32.add
          local.get 3
          call $fn_488
          local.get 2
          local.get 5
          local.get 4
          local.get 7
          local.get 8
          local.get 9
          local.get 10
          call $fn_6327
        end
        local.set 3
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 0
        local.get 11
        local.get 3
        local.get 1
        i32.const 8
        i32.add
        call $fn_454
      end
      local.get 1
      i32.const 32
      i32.add
      global.set 0
    end
    local.get 6
    i32.load offset=56
    local.set 0
    local.get 6
    i32.const 0
    i32.store offset=56
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.load offset=52
    local.set 0
    local.get 6
    i32.const 0
    i32.store offset=52
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 12399
  ;; Public source: skgpu::ganesh::Device::drawShadow(SkCanvas*, SkPath const&, SkDrawShadowRec const&) | src/gpu/ganesh/Device.cpp | match: close
  ;; Initial table slot: 8144
  (func $fn_12399 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 4
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 4
      i32.const 48
      i32.add
      local.get 11
      i32.const 12
      i32.add
      i32.const 26748
      call $fn_236
      local.tee 4
      call $fn_352
      local.get 4
      call $fn_209
      drop
    end
    local.get 0
    i32.load offset=296
    local.set 8
    local.get 0
    i32.const 304
    i32.add
    local.set 12
    local.get 0
    i32.const 236
    i32.add
    local.set 6
    global.get 0
    i32.const 352
    i32.sub
    local.tee 4
    global.set 0
    i32.const 1
    local.set 5
    block  ;; label = @1
      local.get 8
      i32.load offset=4
      local.tee 7
      local.get 7
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 8
      i32.load offset=4
      i32.load offset=16
      local.tee 5
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.add
        local.get 4
        i32.const 88
        i32.add
        i32.const 26782
        call $fn_236
        local.tee 5
        call $fn_352
        local.get 5
        call $fn_209
        drop
      end
      i32.const 0
      local.set 5
      local.get 3
      f32.load
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.load offset=4
      f32.abs
      f32.const 0x1p-12 (;=0.000244141;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=36
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=36
      local.tee 7
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 6
        local.get 6
        call $fn_252
        local.tee 7
        i32.store offset=36
      end
      local.get 7
      i32.const 16
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      call $fn_926
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store offset=336
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=320
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=304
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=288
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=272 align=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 4
          i32.const 288
          i32.add
          call $fn_3525
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 7
          block  ;; label = @4
            local.get 4
            f32.load offset=304
            local.tee 13
            local.get 4
            f32.load offset=308
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            local.get 4
            f32.load offset=312
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            local.get 4
            f32.load offset=316
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            local.get 4
            f32.load offset=320
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            local.get 4
            f32.load offset=324
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            local.get 4
            f32.load offset=328
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            local.get 4
            f32.load offset=332
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            local.set 7
          end
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          f32.load offset=304
          f32.const 0x1p-12 (;=0.000244141;)
          f32.gt
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          local.get 4
          i32.const 272
          i32.add
          local.tee 5
          call $fn_2623
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          f32.load offset=280
          local.get 4
          f32.load offset=272
          f32.sub
          local.tee 13
          local.get 4
          f32.load offset=284
          local.get 4
          f32.load offset=276
          f32.sub
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          f32.const 0x1p-12 (;=0.000244141;)
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 288
          i32.add
          local.get 5
          call $fn_875
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
        local.get 2
        local.get 4
        i32.const 272
        i32.add
        local.tee 7
        i32.const 0
        i32.const 0
        call $fn_1049
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.const 288
        i32.add
        local.get 7
        call $fn_793
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=320
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=304
        local.get 4
        i32.const 1
        i32.store offset=336
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=336
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.load offset=20
        i32.store offset=264
        local.get 4
        local.get 3
        i64.load offset=12 align=4
        i64.store offset=256
        local.get 3
        i32.load offset=36
        i32.const 4
        i32.and
        local.tee 9
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.store offset=196
          local.get 4
          local.get 4
          i32.const 256
          i32.add
          local.tee 5
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
          local.tee 24
          i64.store offset=88
          local.get 4
          local.get 24
          i64.store offset=24
          local.get 4
          local.get 5
          i32.store offset=192
          local.get 4
          local.get 4
          i64.load offset=192 align=4
          i64.store offset=16
          local.get 6
          local.get 4
          i32.const 24
          i32.add
          local.get 4
          i32.const 16
          i32.add
          call $fn_362
        end
        local.get 6
        i32.load offset=36
        local.tee 5
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 6
          local.get 6
          call $fn_252
          local.tee 5
          i32.store offset=36
        end
        local.get 6
        f32.load
        local.set 13
        f32.const 0x1p+0 (;=1;)
        local.get 5
        i32.const 12
        i32.and
        if (result f32)  ;; label = @3
          local.get 13
          local.get 13
          f32.mul
          local.get 6
          f32.load offset=4
          local.tee 13
          local.get 13
          f32.mul
          f32.add
          f32.sqrt
        else
          local.get 13
          f32.abs
        end
        f32.div
        local.set 17
        local.get 3
        i32.load offset=36
        i32.const 1
        i32.and
        local.set 7
        local.get 3
        f32.load offset=8
        local.set 14
        block  ;; label = @3
          local.get 3
          i32.load offset=28
          i32.const 16777216
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 17
          f32.const 0x1.2cp+7 (;=150;)
          local.get 14
          f32.const 0x1p-7 (;=0.0078125;)
          f32.mul
          local.tee 16
          f32.const 0x1p+6 (;=64;)
          f32.mul
          local.tee 13
          local.get 13
          f32.const 0x1.2cp+7 (;=150;)
          f32.gt
          select
          local.tee 15
          f32.mul
          local.tee 13
          local.get 4
          f32.load offset=300
          f32.add
          f32.store offset=44
          local.get 4
          local.get 13
          local.get 4
          f32.load offset=296
          f32.add
          f32.store offset=40
          local.get 4
          local.get 4
          f32.load offset=292
          local.get 13
          f32.sub
          f32.store offset=36
          local.get 4
          local.get 4
          f32.load offset=288
          local.get 13
          f32.sub
          f32.store offset=32
          local.get 15
          f32.const 0x0p+0 (;=0;)
          local.get 16
          local.get 16
          f32.const 0x0p+0 (;=0;)
          f32.lt
          select
          f32.const 0x1p+0 (;=1;)
          f32.add
          f32.mul
          local.set 16
          block  ;; label = @4
            local.get 4
            i32.load offset=336
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store offset=240
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=224 align=8
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=208 align=8
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=192 align=8
              local.get 4
              i32.const 192
              i32.add
              local.get 4
              i32.const 32
              i32.add
              call $fn_875
              br 1 (;@4;)
            end
            local.get 4
            f32.load offset=304
            local.set 18
            local.get 4
            i32.const 0
            i32.store offset=240
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=224 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=208 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=192 align=8
            local.get 4
            i32.const 192
            i32.add
            local.get 4
            i32.const 32
            i32.add
            local.get 13
            local.get 18
            f32.add
            local.tee 13
            local.get 13
            call $fn_2129
          end
          local.get 4
          local.get 4
          i32.load offset=240
          i32.store offset=136
          local.get 4
          local.get 4
          v128.load offset=224 align=8
          v128.store offset=120 align=8
          local.get 4
          local.get 4
          v128.load offset=208 align=8
          v128.store offset=104 align=8
          local.get 4
          local.get 4
          v128.load offset=192 align=8
          v128.store offset=88 align=8
          local.get 4
          i32.const 192
          i32.add
          local.tee 5
          local.get 3
          i32.load offset=28
          local.get 8
          i32.const 20
          i32.add
          call $fn_6132
          local.get 5
          call $fn_449
          local.set 10
          local.get 8
          i32.load offset=4
          local.get 10
          local.get 6
          local.get 4
          i32.const 88
          i32.add
          local.get 16
          local.get 4
          f32.load offset=96
          local.get 4
          f32.load offset=88
          f32.sub
          local.get 15
          local.get 7
          select
          call $fn_6326
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.store offset=208
          local.get 8
          local.get 12
          local.get 10
          local.get 5
          call $fn_454
        end
        local.get 3
        i32.load offset=32
        i32.const 16777216
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=24
        local.set 15
        local.get 4
        f32.load offset=264
        local.set 16
        local.get 4
        f32.load offset=260
        local.get 4
        f32.load offset=256
        local.set 19
        local.get 6
        f32.load offset=8
        local.set 20
        local.get 6
        f32.load offset=20
        local.set 21
        local.get 4
        i32.const 88
        i32.add
        local.tee 5
        local.get 6
        call $fn_303
        block (result f32)  ;; label = @3
          local.get 9
          if  ;; label = @4
            local.get 14
            local.get 15
            f32.mul
            local.set 18
            f32.const 0x1p+0 (;=1;)
            local.set 13
            f32.const 0x1p+18 (;=262144;)
            local.get 14
            local.get 16
            f32.div
            local.tee 14
            local.get 14
            f32.const 0x1p+18 (;=262144;)
            f32.gt
            select
            local.tee 14
            f32.neg
            f32.const -0x0p+0 (;=-0;)
            local.get 14
            f32.const 0x0p+0 (;=0;)
            f32.gt
            select
            br 1 (;@3;)
          end
          f32.const 0x1.f33334p+0 (;=1.95;)
          local.get 16
          local.get 16
          local.get 14
          f32.sub
          local.tee 16
          f32.div
          local.tee 13
          local.get 13
          f32.const 0x1.f33334p+0 (;=1.95;)
          f32.gt
          select
          local.tee 13
          f32.const 0x1p+0 (;=1;)
          local.get 13
          f32.const 0x1p+0 (;=1;)
          f32.gt
          select
          local.set 13
          local.get 15
          f32.const 0x1.e66666p-1 (;=0.95;)
          local.get 14
          local.get 16
          f32.div
          local.tee 14
          local.get 14
          f32.const 0x1.e66666p-1 (;=0.95;)
          f32.gt
          select
          local.tee 14
          f32.const 0x0p+0 (;=0;)
          local.get 14
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          local.tee 14
          f32.mul
          local.set 18
          local.get 14
          f32.neg
        end
        local.tee 14
        f32.mul
        local.get 13
        local.get 21
        f32.mul
        f32.add
        local.set 16
        local.get 19
        local.get 14
        f32.mul
        local.get 13
        local.get 20
        f32.mul
        f32.add
        local.set 15
        block  ;; label = @3
          local.get 4
          i32.load8_u offset=128
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 16
            f32.store offset=188
            local.get 4
            local.get 15
            f32.store offset=184
            local.get 4
            local.get 4
            i64.load offset=184 align=4
            i64.store offset=8
            local.get 4
            i32.const 192
            i32.add
            local.get 5
            local.get 4
            i32.const 8
            i32.add
            call $fn_6310
            local.get 4
            f32.load offset=196
            local.set 16
            local.get 4
            f32.load offset=192
            local.set 15
            br 1 (;@3;)
          end
          i32.const 126138
          i32.const 0
          call $fn_423
        end
        local.get 17
        local.get 18
        f32.mul
        local.set 14
        local.get 4
        i64.const 69784829952
        i64.store offset=176
        local.get 4
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=160
        local.get 4
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=144
        local.get 4
        i32.const 144
        i32.add
        local.tee 5
        local.get 13
        local.get 13
        local.get 15
        local.get 16
        call $fn_757
        local.get 4
        i32.const 88
        i32.add
        local.tee 9
        local.get 4
        i32.const 288
        i32.add
        local.get 5
        call $fn_1246
        local.get 4
        i32.const 0
        i32.store offset=80
        local.get 4
        i32.const -64
        i32.sub
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=48 align=8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=8
        local.get 4
        local.get 9
        local.get 4
        i32.const 32
        i32.add
        local.get 4
        i32.load8_u offset=140
        select
        local.tee 5
        v128.load offset=16 align=4
        v128.store offset=208
        local.get 4
        local.get 5
        v128.load offset=32 align=4
        v128.store offset=224
        local.get 4
        local.get 5
        i32.load offset=48
        i32.store offset=240
        local.get 4
        local.get 5
        v128.load align=4
        v128.store offset=192
        local.get 4
        f32.load offset=208
        local.set 20
        block (result f32)  ;; label = @3
          local.get 7
          if  ;; label = @4
            local.get 4
            f32.load offset=204
            local.set 16
            local.get 4
            f32.load offset=196
            local.set 17
            local.get 4
            f32.load offset=200
            local.tee 13
            local.get 4
            f32.load offset=192
            local.tee 19
            f32.sub
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=336
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              v128.load offset=192
              local.get 4
              v128.load offset=288
              f32x4.sub
              local.tee 23
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
              local.tee 22
              f32x4.neg
              local.get 22
              local.get 22
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              f32x4.lt
              v128.bitselect
              local.get 23
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
              local.tee 22
              f32x4.neg
              local.get 22
              local.get 22
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              f32x4.lt
              v128.bitselect
              f32x4.pmax
              local.tee 22
              f32x4.extract_lane 1
              local.tee 13
              local.get 22
              f32x4.extract_lane 0
              local.tee 16
              local.get 13
              local.get 16
              f32.gt
              select
              local.set 15
              local.get 4
              f32.load offset=192
              local.set 19
              local.get 4
              f32.load offset=196
              local.set 17
              local.get 4
              f32.load offset=200
              local.set 13
              local.get 4
              f32.load offset=204
              local.set 16
              br 1 (;@4;)
            end
            local.get 20
            local.get 4
            f32.load offset=304
            f32.sub
            local.tee 15
            local.get 4
            f32.load offset=200
            local.tee 13
            local.get 4
            f32.load offset=296
            f32.sub
            local.get 15
            f32.sub
            local.tee 16
            local.get 16
            f32.mul
            local.get 4
            f32.load offset=204
            local.tee 16
            local.get 4
            f32.load offset=300
            f32.sub
            local.get 15
            f32.sub
            local.tee 17
            local.get 17
            f32.mul
            f32.add
            local.tee 21
            local.get 15
            local.get 4
            f32.load offset=192
            local.tee 19
            local.get 4
            f32.load offset=288
            f32.sub
            f32.add
            local.tee 17
            local.get 17
            f32.mul
            local.get 15
            local.get 4
            f32.load offset=196
            local.tee 17
            local.get 4
            f32.load offset=292
            f32.sub
            f32.add
            local.tee 15
            local.get 15
            f32.mul
            f32.add
            local.tee 15
            local.get 15
            local.get 21
            f32.lt
            select
            f32.sqrt
            f32.add
            local.set 15
          end
          local.get 15
          local.get 14
          local.get 14
          local.get 15
          f32.lt
          select
        end
        local.set 15
        local.get 4
        local.get 14
        local.get 16
        f32.add
        f32.store offset=44
        local.get 4
        local.get 14
        local.get 13
        f32.add
        f32.store offset=40
        local.get 4
        local.get 17
        local.get 14
        f32.sub
        f32.store offset=36
        local.get 4
        local.get 19
        local.get 14
        f32.sub
        f32.store offset=32
        local.get 14
        local.get 15
        f32.add
        local.set 13
        block  ;; label = @3
          local.get 4
          i32.load offset=240
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.store offset=136
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=120 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=104 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=88 align=8
            local.get 4
            i32.const 88
            i32.add
            local.get 4
            i32.const 32
            i32.add
            call $fn_875
            br 1 (;@3;)
          end
          local.get 4
          i32.const 0
          i32.store offset=136
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=120 align=8
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=104 align=8
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=88 align=8
          local.get 4
          i32.const 88
          i32.add
          local.get 4
          i32.const 32
          i32.add
          local.get 14
          local.get 20
          f32.add
          local.tee 14
          local.get 14
          call $fn_2129
        end
        local.get 4
        local.get 4
        i32.load offset=136
        i32.store offset=240
        local.get 4
        local.get 4
        v128.load offset=120 align=8
        v128.store offset=224
        local.get 4
        local.get 4
        v128.load offset=104 align=8
        v128.store offset=208
        local.get 4
        local.get 4
        v128.load offset=88 align=8
        v128.store offset=192
        local.get 4
        i32.const 88
        i32.add
        local.tee 5
        local.get 3
        i32.load offset=32
        local.get 8
        i32.const 20
        i32.add
        call $fn_6132
        local.get 5
        call $fn_449
        local.set 7
        local.get 8
        i32.load offset=4
        local.get 7
        local.get 6
        local.get 4
        i32.const 192
        i32.add
        local.get 18
        local.get 18
        f32.add
        local.get 13
        call $fn_6326
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.store offset=104
        local.get 8
        local.get 12
        local.get 6
        local.get 5
        call $fn_454
      end
      i32.const 1
      local.set 5
    end
    local.get 4
    i32.const 352
    i32.add
    global.set 0
    local.get 5
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call $fn_5233
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0)
