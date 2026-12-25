  ;; Function 11448
  ;; Public source: portable::lowp::xor_(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 804
  (func $fn_11448 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 7
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 6
    i16x8.sub
    local.tee 11
    i16x8.mul
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 10
    i16x8.sub
    local.tee 12
    local.get 3
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 8
    local.get 11
    i16x8.mul
    local.get 12
    local.get 4
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 9
    local.get 11
    i16x8.mul
    local.get 12
    local.get 5
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 10
    local.get 11
    i16x8.mul
    local.get 12
    local.get 6
    i16x8.mul
    i16x8.add
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11449
  ;; Initial table slot: 9026
  (func $fn_11449 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    if  ;; label = @1
      local.get 3
      local.get 1
      i64.load offset=32 align=4
      i64.store offset=40
      local.get 3
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=24 align=8
      local.get 3
      local.get 1
      v128.load align=4
      v128.store offset=8 align=8
      local.get 3
      i32.const 8
      i32.add
      local.tee 4
      local.get 2
      f32.load offset=4
      local.get 2
      i32.load offset=12
      local.tee 1
      f32.load
      f32.add
      local.get 2
      f32.load offset=8
      local.get 1
      f32.load offset=4
      f32.add
      call $fn_397
      local.get 2
      i32.load
      local.get 0
      local.get 4
      i32.const 0
      call $fn_927
    end
    local.get 2
    local.get 2
    i32.load offset=12
    i32.const 8
    i32.add
    i32.store offset=12
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 11450
  ;; Initial table slot: 9046
  (func $fn_11450 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=4
        i32.store offset=16
        local.get 1
        local.get 2
        i64.load offset=4 align=4
        i64.store offset=20 align=4
        local.get 1
        local.get 2
        i32.load offset=24
        i32.store offset=28
        local.get 2
        i32.load
        local.get 2
        i32.load offset=20
        local.set 0
        local.get 1
        local.get 2
        i32.load offset=16
        local.tee 2
        i32.store offset=12
        local.get 1
        local.get 0
        i32.store offset=8
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            call $fn_631
            unreachable
          end
          local.get 2
          i32.const 2147483647
          i32.ge_u
          br_if 2 (;@1;)
        end
        local.get 1
        local.get 1
        i64.load offset=8 align=4
        i64.store
        local.get 1
        i32.const 9026
        local.get 1
        i32.const 16
        i32.add
        call $fn_2571
      end
      local.get 1
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_613
    unreachable)
  ;; Function 11451
  ;; Initial table slot: 9043
  (func $fn_11451 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 893228
    i32.store)
  ;; Function 11452
  ;; Initial table slot: 9042
  (func $fn_11452 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 893228
    i32.store
    local.get 1)
