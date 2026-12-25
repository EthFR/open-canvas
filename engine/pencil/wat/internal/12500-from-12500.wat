  ;; Function 12500
  ;; Public source: portable::cmplt_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 667
  (func $fn_12500 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    f32x4.lt
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    f32x4.lt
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
  ;; Function 12501
  ;; Public source: portable::cmplt_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 666
  (func $fn_12501 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    f32x4.lt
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
  ;; Function 12502
  ;; Initial table slot: 8020
  (func $fn_12502 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 2
    i32.const 12
    i32.add
    local.tee 1
    i64.const 0
    i64.store align=4
    local.get 1
    i64.const 0
    i64.store offset=12 align=4
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store offset=20 align=4
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    local.get 2
    local.get 3
    i32.const 4
    i32.add
    i32.store offset=44
    local.get 2
    i32.const 48
    i32.add
    call $fn_728
    local.get 2
    i32.const 96
    i32.add
    call $fn_1390
    local.get 2
    i32.const 4
    i32.add
    local.get 0
    i32.const 8
    i32.add
    call $fn_2767
    local.set 3
    local.get 0
    i32.load offset=4
    local.set 1
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=52
      local.tee 4
      i32.load offset=4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 2
        i32.const 4
        i32.add
        local.get 4
        i32.load
        local.get 3
        i32.const 104
        i32.mul
        i32.add
        local.get 3
        i32.eqz
        call $fn_6245
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.load offset=52
        local.tee 4
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 0)
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=36
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 36
      i32.add
      i32.const 1
      call $fn_255
    end
    call $fn_567
    i32.const 916276
    i32.store
    local.get 2
    i32.const 60
    i32.add
    call $fn_211
    drop
    call $fn_790
    local.get 2
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 12503
  ;; Initial table slot: 8017
  (func $fn_12503 (type 2) (param i32 i32)
    local.get 1
    i32.const 1844160
    i32.store
    local.get 1
    local.get 0
    v128.load offset=4 align=4
    v128.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=20
    i32.store offset=20)
  ;; Function 12504
  ;; Initial table slot: 8016
  (func $fn_12504 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 24
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1844160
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
  ;; Function 12505
  ;; Initial table slot: 8013
  (func $fn_12505 (type 0) (param i32)
    local.get 0
    i32.const 1844140
    i32.store
    local.get 0
    i32.load8_u offset=49
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub offset=36
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        call $fn_253
      end
      local.get 0
      i32.const 1
      i32.store8 offset=49
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_339
    drop
    local.get 0
    i32.const 4
    i32.add
    call $fn_790
    local.get 0
    call $free)
  ;; Function 12506
  ;; Initial table slot: 8012
  (func $fn_12506 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1844140
    i32.store
    local.get 0
    i32.load8_u offset=49
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.sub offset=36
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        call $fn_253
      end
      local.get 0
      i32.const 1
      i32.store8 offset=49
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_339
    drop
    local.get 0
    i32.const 4
    i32.add
    call $fn_790
    local.get 0)
  ;; Function 12507
  ;; Public source: GrTDeferredProxyUploader<skia_private::TArray<skgpu::ganesh::ClipStack::Element, true>>::freeData() | src/gpu/ganesh/ClipStack.cpp | match: exact
  ;; Initial table slot: 8011
  (func $fn_12507 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=52
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 0
        local.get 2
        i32.const 104
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load8_u offset=52
          i32.const 4
          i32.eq
          if  ;; label = @4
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
          local.get 0
          i32.const 104
          i32.add
          local.tee 0
          local.get 2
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
    end)
  ;; Function 12508
  ;; Initial table slot: 8010
  (func $fn_12508 (type 0) (param i32)
    local.get 0
    call $fn_6244
    call $free)
  ;; Function 12509
  ;; Public source: portable::cmplt_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 665
  (func $fn_12509 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      f32x4.lt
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
  ;; Function 12510
  ;; Initial table slot: 8003
  (func $fn_12510 (type 0) (param i32)
    i32.const 1869712
    call $fn_251)
  ;; Function 12511
  ;; Initial table slot: 8007
  (func $fn_12511 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128 v128 f32 f32 f32 f32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=504
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=32
      i32.store offset=504
    end
    local.get 1
    i32.load offset=8
    i32.load offset=120
    local.set 30
    local.get 0
    i32.load8_u offset=528
    local.set 13
    local.get 7
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=96
    local.get 7
    i32.const 112
    i32.add
    local.tee 31
    local.get 6
    local.get 13
    local.get 4
    i32.const 0
    i32.ne
    i32.or
    local.tee 4
    i32.const 1
    i32.and
    i32.const 0
    call $fn_1265
    local.get 7
    local.get 4
    i32.store8 offset=128
    local.get 7
    local.get 6
    v128.load align=4
    v128.const i32x4 0x3a83126f 0x3a83126f 0xba83126f 0xba83126f
    f32x4.add
    local.tee 35
    v128.store offset=96
    local.get 35
    f32x4.extract_lane 0
    local.get 35
    f32x4.extract_lane 2
    f32.lt
    local.get 35
    f32x4.extract_lane 1
    local.get 35
    f32x4.extract_lane 3
    f32.lt
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 7
      local.get 6
      v128.load align=4
      v128.store offset=96
    end
    i32.const 2
    local.set 4
    block  ;; label = @1
      local.get 31
      local.get 31
      local.get 0
      i32.const 508
      i32.add
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 0
      v128.load offset=508 align=4
      f32x4.convert_i32x4_s
      v128.store offset=16
      local.get 6
      local.get 7
      i32.const 16
      i32.add
      call $fn_329
      drop
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      i32.const 4
                      local.get 0
                      i32.load offset=232
                      local.tee 13
                      local.get 13
                      i32.load offset=16
                      i32.add
                      local.tee 23
                      i32.load8_u offset=56
                      local.tee 13
                      local.get 13
                      select
                      local.get 13
                      local.get 23
                      i32.load offset=32
                      local.tee 13
                      select
                      i32.const 255
                      i32.and
                      br_table 8 (;@1;) 1 (;@8;) 0 (;@9;)
                    end
                    block (result i32)  ;; label = @9
                      i32.const 0
                      local.get 13
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      block  ;; label = @10
                        i32.const 1869728
                        i32.atomic.load8_u
                        i32.const 1
                        i32.and
                        br_if 0 (;@10;)
                        i32.const 1869728
                        call $fn_215
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const 0
                        i32.store offset=92
                        i32.const 1869712
                        i32.const 0
                        i32.const 2
                        local.get 7
                        i32.const 92
                        i32.add
                        call $fn_765
                        drop
                        block  ;; label = @11
                          local.get 7
                          i32.load offset=92
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          call $free
                        end
                        i32.const 1869728
                        i32.const 257
                        i32.store16 align=1
                      end
                      local.get 7
                      i32.const 0
                      i32.store offset=28
                      local.get 7
                      i32.const 1869712
                      i32.store offset=20
                      local.get 7
                      local.get 2
                      i32.store offset=16
                      local.get 7
                      local.get 2
                      i32.const 52
                      i32.add
                      i32.store offset=24
                      i32.const 0
                      local.get 23
                      i32.load offset=32
                      local.get 7
                      i32.const 16
                      i32.add
                      local.get 0
                      i32.load offset=524
                      call $fn_3722
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      local.get 4
                      call $fn_2821
                    end
                    local.set 14
                    i32.const 2
                    local.set 4
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 23
                        local.get 7
                        i32.const 96
                        i32.add
                        call $fn_6246
                        br_table 8 (;@2;) 1 (;@9;) 0 (;@10;) 1 (;@9;)
                      end
                      local.get 14
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 5
                      i32.load offset=52
                      local.tee 0
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        local.get 14
                        i32.store offset=52
                        i32.const 0
                        local.set 4
                        br 9 (;@1;)
                      end
                      i32.const 0
                      local.set 4
                      local.get 5
                      i32.const 0
                      i32.store offset=52
                      local.get 14
                      local.get 0
                      call $fn_2819
                      local.set 0
                      local.get 5
                      i32.load offset=52
                      local.set 1
                      local.get 5
                      local.get 0
                      i32.store offset=52
                      local.get 1
                      i32.eqz
                      br_if 8 (;@1;)
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                      br 8 (;@1;)
                    end
                    local.get 7
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=72 align=8
                    block  ;; label = @9
                      local.get 23
                      i32.load offset=52
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 7
                        local.get 23
                        v128.load offset=16 align=4
                        v128.store offset=72 align=8
                        br 1 (;@9;)
                      end
                      local.get 7
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16 align=8
                      local.get 7
                      local.get 7
                      i32.const 16
                      i32.add
                      local.tee 4
                      local.get 31
                      local.get 31
                      local.get 23
                      local.get 4
                      call $fn_1455
                      select
                      v128.load align=4
                      v128.store offset=72 align=8
                    end
                    local.get 23
                    i32.load offset=32
                    local.set 8
                    local.get 2
                    i32.load offset=8
                    local.tee 4
                    if (result i32)  ;; label = @9
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=20
                      call_indirect (type 1)
                    else
                      i32.const 0
                    end
                    local.set 4
                    i32.const 0
                    local.get 2
                    i32.load offset=4
                    i32.load offset=8
                    i32.load offset=120
                    i32.load offset=56
                    local.get 4
                    local.get 4
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    i32.load8_u offset=12
                    i32.const 2
                    i32.and
                    select
                    local.set 32
                    local.get 7
                    i32.const 0
                    i32.store offset=52
                    local.get 7
                    i64.const 34359738368
                    i64.store offset=36 align=4
                    local.get 7
                    local.get 7
                    i32.const 16
                    i32.add
                    i32.store offset=32
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=36
                      local.tee 19
                      i32.load offset=44
                      local.tee 4
                      br_if 0 (;@9;)
                      i32.const 52
                      call $allocate_or_abort_207
                      local.get 19
                      i32.load
                      local.get 19
                      i32.const 36
                      i32.add
                      call $fn_3733
                      local.set 4
                      local.get 19
                      i32.load offset=44
                      local.set 12
                      local.get 19
                      local.get 4
                      i32.store offset=44
                      local.get 12
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 12
                      i32.load offset=36
                      local.tee 13
                      if  ;; label = @10
                        local.get 12
                        i32.load offset=32
                        local.tee 4
                        local.get 13
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 13
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            i32.load
                            local.tee 9
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 9
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 9
                            local.get 9
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 4
                          i32.const 4
                          i32.add
                          local.tee 4
                          local.get 13
                          i32.lt_u
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 12
                      i32.load8_u offset=40
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 12
                        i32.load offset=32
                        call $free_if_nonzero_208
                      end
                      local.get 12
                      call $free
                      local.get 19
                      i32.load offset=44
                      local.set 4
                    end
                    local.get 4
                    i32.load offset=44
                    local.set 19
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=8
                      local.tee 9
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      i32.const 0
                      i32.ne
                      local.set 21
                      local.get 0
                      i32.load offset=44
                      local.set 10
                      block  ;; label = @10
                        local.get 9
                        i32.load offset=4
                        local.tee 4
                        if  ;; label = @11
                          i32.const 0
                          local.get 4
                          local.get 4
                          i32.load offset=12
                          i32.const 0
                          i32.lt_s
                          local.tee 13
                          select
                          local.set 4
                          local.get 9
                          i32.load offset=16
                          local.tee 27
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 4
                          local.set 13
                          br 5 (;@6;)
                        end
                        local.get 9
                        i32.load offset=16
                        local.tee 27
                        i32.eqz
                        br_if 1 (;@9;)
                        i32.const 0
                        local.set 13
                        br 4 (;@6;)
                      end
                      local.get 13
                      br_if 4 (;@5;)
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 4
                          i32.load offset=4
                          local.tee 13
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 13
                          i32.load offset=12
                          local.set 9
                          local.get 4
                          i32.load offset=16
                          local.tee 27
                          i32.eqz
                          if  ;; label = @12
                            local.get 13
                            local.set 4
                            local.get 9
                            i32.const 0
                            i32.lt_s
                            br_if 3 (;@9;)
                            br 1 (;@11;)
                          end
                        end
                        local.get 13
                        i32.const 0
                        local.get 9
                        i32.const 0
                        i32.ge_s
                        select
                        local.set 13
                        br 3 (;@7;)
                      end
                      local.get 4
                      i32.load offset=16
                      local.tee 27
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 13
                      br 2 (;@7;)
                    end
                    local.get 8
                    br_if 4 (;@4;)
                    i32.const 1
                    local.set 4
                    br 5 (;@3;)
                  end
                  i32.const 1
                  local.set 4
                  br 6 (;@1;)
                end
                local.get 4
                local.set 9
              end
              local.get 10
              local.get 23
              i32.load offset=44
              i32.le_s
              br_if 0 (;@5;)
              local.get 9
              local.get 27
              i32.add
              local.set 15
              i32.const 4
              local.set 29
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 15
                  i32.load offset=176
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 15
                  i32.const 160
                  i32.add
                  local.set 4
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 15
                      i32.load offset=96
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 7
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        v128.store offset=144 align=8
                        local.get 7
                        i32.const 144
                        i32.add
                        local.get 4
                        local.get 31
                        call $fn_248
                        br_if 1 (;@9;)
                        i32.const 2
                        local.set 4
                        br 7 (;@3;)
                      end
                      local.get 7
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=144 align=8
                      local.get 7
                      i32.const 144
                      i32.add
                      local.get 31
                      local.get 4
                      call $fn_248
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 15
                      local.get 7
                      i32.const 96
                      i32.add
                      call $fn_6249
                      i32.eqz
                      br_if 1 (;@8;)
                      i32.const 2
                      local.set 4
                      br 6 (;@3;)
                    end
                    local.get 15
                    local.get 7
                    i32.const 96
                    i32.add
                    call $fn_6249
                    br_if 1 (;@7;)
                  end
                  i32.const 1
                  local.set 21
                  i32.const 2
                  local.set 4
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      local.get 2
                      local.get 15
                      i32.load offset=96
                      local.get 15
                      i32.const 56
                      i32.add
                      local.tee 8
                      local.get 15
                      local.get 15
                      i32.load8_u offset=100
                      local.get 0
                      i32.load8_u offset=528
                      i32.or
                      i32.const 1
                      i32.and
                      local.get 3
                      i32.load
                      i32.load offset=36
                      call_indirect (type 12)
                      br_table 1 (;@8;) 0 (;@9;) 2 (;@7;) 6 (;@3;) 2 (;@7;)
                    end
                    local.get 7
                    local.get 15
                    v128.load offset=160 align=4
                    f32x4.convert_i32x4_s
                    v128.store offset=144
                    local.get 6
                    local.get 7
                    i32.const 144
                    i32.add
                    call $fn_329
                    drop
                    br 1 (;@7;)
                  end
                  local.get 15
                  i32.const 144
                  i32.add
                  local.set 22
                  block  ;; label = @8
                    local.get 15
                    i32.load offset=96
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 15
                        i32.load offset=144
                        local.get 15
                        i32.load offset=160
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 15
                        i32.load offset=148
                        local.get 15
                        i32.load offset=164
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 15
                        i32.load offset=152
                        local.get 15
                        i32.load offset=168
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 15
                        i32.load offset=156
                        local.get 15
                        i32.load offset=172
                        i32.eq
                        br_if 3 (;@7;)
                      end
                      local.get 22
                      local.get 7
                      i32.const 72
                      i32.add
                      call $fn_1526
                      local.set 4
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 4
                    local.get 15
                    i64.load32_s offset=152
                    local.get 15
                    i64.load32_s offset=144
                    i64.sub
                    local.tee 34
                    i64.const 0
                    i64.le_s
                    br_if 0 (;@8;)
                    local.get 15
                    i64.load32_s offset=156
                    local.get 15
                    i64.load32_s offset=148
                    i64.sub
                    local.tee 33
                    i64.const 0
                    i64.le_s
                    br_if 0 (;@8;)
                    local.get 33
                    local.get 34
                    i64.or
                    i64.const 2147483647
                    i64.gt_u
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load offset=52
                    local.get 32
                    i32.ge_s
                    br_if 0 (;@8;)
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 7
                                i32.const 52
                                i32.add
                                local.tee 11
                                i32.load
                                local.tee 18
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;)
                              end
                              local.get 11
                              i32.const 1
                              i32.store
                              local.get 11
                              i32.const 4
                              i32.add
                              br 4 (;@9;)
                            end
                            i32.const 132
                            call $allocate_or_abort_207
                            local.tee 24
                            i32.const 1
                            i32.store
                            local.get 24
                            i32.const 20
                            i32.add
                            i32.const 0
                            i32.const 112
                            memory.fill
                            local.get 24
                            local.get 11
                            v128.load offset=4 align=4
                            v128.store offset=4 align=4
                            br 1 (;@11;)
                          end
                          local.get 11
                          i32.load offset=4
                          local.tee 24
                          i32.load
                          local.tee 12
                          i32.const 1
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 24
                          local.get 12
                          i32.const 1
                          i32.sub
                          i32.store
                          i32.const 132
                          call $allocate_or_abort_207
                          local.set 24
                          local.get 11
                          i32.load offset=4
                          local.set 20
                          local.get 24
                          i32.const 1
                          i32.store
                          local.get 24
                          i32.const 4
                          i32.add
                          local.tee 17
                          i32.const 0
                          i32.const 128
                          memory.fill
                          local.get 18
                          i32.const 4
                          i32.shl
                          local.tee 12
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 17
                          local.get 20
                          i32.const 4
                          i32.add
                          local.get 12
                          memory.copy
                        end
                        local.get 11
                        local.get 24
                        i32.store offset=4
                      end
                      local.get 11
                      local.get 18
                      i32.const 1
                      i32.add
                      i32.store
                      local.get 24
                      local.get 18
                      i32.const 4
                      i32.shl
                      i32.add
                      i32.const 4
                      i32.add
                    end
                    local.get 22
                    v128.load align=4
                    v128.store align=4
                    local.get 15
                    i32.load offset=144
                    local.get 15
                    i32.load offset=160
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 15
                    i32.load offset=148
                    local.get 15
                    i32.load offset=164
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 15
                    i32.load offset=152
                    local.get 15
                    i32.load offset=168
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 15
                    i32.load offset=156
                    local.get 15
                    i32.load offset=172
                    i32.eq
                    local.set 4
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      br_if 0 (;@9;)
                      local.get 29
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      i32.const 3
                      i32.const 2
                      local.get 15
                      i32.load8_u offset=100
                      local.tee 22
                      select
                      local.set 20
                      local.get 15
                      i32.load offset=96
                      i32.const 1
                      i32.eq
                      local.set 17
                      local.get 30
                      i32.load offset=12
                      local.set 12
                      local.get 15
                      i32.load offset=92
                      local.tee 4
                      i32.const 128
                      i32.and
                      if  ;; label = @10
                        local.get 15
                        local.get 8
                        call $fn_252
                        local.tee 4
                        i32.store offset=92
                      end
                      local.get 22
                      local.get 20
                      local.get 17
                      select
                      local.set 20
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.const 15
                          i32.and
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 15
                              i32.load8_u offset=52
                              i32.const 2
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 7
                            local.get 15
                            v128.load align=4
                            v128.store align=8
                            local.get 7
                            local.get 14
                            local.get 20
                            local.get 7
                            call $fn_2207
                            i32.store offset=140
                            local.get 7
                            i32.const 1
                            i32.store8 offset=136
                            br 2 (;@10;)
                          end
                          local.get 7
                          i32.const 136
                          i32.add
                          local.get 14
                          local.get 20
                          local.get 15
                          local.get 12
                          call $fn_6306
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 15
                          call $fn_3356
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 15
                          i32.const 1
                          call $fn_1033
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 136
                          i32.add
                          local.tee 26
                          local.get 15
                          i32.const 1
                          call $fn_584
                          local.get 7
                          i32.const 144
                          i32.add
                          local.tee 11
                          local.get 26
                          local.get 8
                          call $fn_652
                          local.get 26
                          call $fn_217
                          drop
                          local.get 14
                          local.set 4
                          i32.const 0
                          local.set 25
                          global.get 0
                          i32.const 208
                          i32.sub
                          local.tee 16
                          global.set 0
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 11
                              i32.load
                              i32.load8_u offset=89
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 11
                                call $fn_1134
                                br_if 1 (;@13;)
                              end
                              local.get 26
                              local.get 4
                              i32.store offset=4
                              local.get 26
                              i32.const 0
                              i32.store8
                              br 1 (;@12;)
                            end
                            local.get 11
                            call $fn_3514
                            local.tee 14
                            i32.const 2
                            i32.eq
                            if  ;; label = @13
                              local.get 20
                              i32.const -2
                              i32.and
                              i32.const 2
                              i32.eq
                              if  ;; label = @14
                                local.get 26
                                local.get 4
                                i32.const 864552
                                call $fn_2208
                                i32.store offset=4
                                local.get 26
                                i32.const 1
                                i32.store8
                                br 2 (;@12;)
                              end
                              local.get 26
                              local.get 4
                              i32.const 864568
                              call $fn_2208
                              i32.store offset=4
                              local.get 26
                              i32.const 1
                              i32.store8
                              br 1 (;@12;)
                            end
                            local.get 16
                            i32.const 24
                            i32.add
                            local.get 16
                            i32.const 44
                            i32.add
                            local.get 11
                            i32.const 1
                            call $fn_651
                            local.tee 12
                            call $fn_392
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 16
                                    i32.load8_u offset=40
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 14
                                    i32.const 1
                                    i32.eq
                                    if  ;; label = @17
                                      loop  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 16
                                            i32.load8_u offset=24
                                            br_table 1 (;@19;) 0 (;@20;) 6 (;@14;) 6 (;@14;) 6 (;@14;) 1 (;@19;) 6 (;@14;)
                                          end
                                          local.get 25
                                          i32.const 7
                                          i32.gt_s
                                          br_if 4 (;@15;)
                                          block  ;; label = @20
                                            local.get 16
                                            i32.load offset=32
                                            br_table 7 (;@13;) 7 (;@13;) 0 (;@20;)
                                          end
                                          local.get 16
                                          i32.load offset=28
                                          local.tee 17
                                          f32.load offset=12
                                          local.set 39
                                          local.get 17
                                          f32.load
                                          local.tee 40
                                          local.get 17
                                          f32.load offset=8
                                          local.tee 38
                                          f32.eq
                                          local.get 17
                                          f32.load offset=4
                                          local.tee 37
                                          local.get 39
                                          f32.eq
                                          i32.and
                                          br_if 0 (;@19;)
                                          local.get 16
                                          local.get 39
                                          local.get 37
                                          f32.sub
                                          f32.store offset=20
                                          local.get 16
                                          local.get 38
                                          local.get 40
                                          f32.sub
                                          f32.store offset=16
                                          local.get 16
                                          i32.const 16
                                          i32.add
                                          call $fn_412
                                          drop
                                          local.get 16
                                          i32.const 112
                                          i32.add
                                          local.get 25
                                          i32.const 12
                                          i32.mul
                                          i32.add
                                          local.tee 14
                                          local.get 16
                                          f32.load offset=20
                                          local.tee 38
                                          f32.store
                                          local.get 14
                                          local.get 16
                                          f32.load offset=16
                                          local.tee 37
                                          f32.neg
                                          f32.store offset=4
                                          local.get 14
                                          local.get 38
                                          local.get 17
                                          f32.load offset=8
                                          f32.mul
                                          local.get 37
                                          local.get 17
                                          f32.load offset=12
                                          f32.mul
                                          f32.sub
                                          f32.neg
                                          f32.store offset=8
                                          local.get 25
                                          i32.const 1
                                          i32.add
                                          local.set 25
                                        end
                                        local.get 16
                                        i32.const 24
                                        i32.add
                                        local.get 12
                                        call $fn_392
                                        local.get 16
                                        i32.load8_u offset=40
                                        br_if 0 (;@18;)
                                        br 2 (;@16;)
                                      end
                                      unreachable
                                    end
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 16
                                          i32.load8_u offset=24
                                          br_table 1 (;@18;) 0 (;@19;) 5 (;@14;) 5 (;@14;) 5 (;@14;) 1 (;@18;) 5 (;@14;)
                                        end
                                        local.get 25
                                        i32.const 7
                                        i32.gt_s
                                        br_if 3 (;@15;)
                                        block  ;; label = @19
                                          local.get 16
                                          i32.load offset=32
                                          br_table 6 (;@13;) 6 (;@13;) 0 (;@19;)
                                        end
                                        local.get 16
                                        i32.load offset=28
                                        local.tee 17
                                        f32.load offset=12
                                        local.set 39
                                        local.get 17
                                        f32.load
                                        local.tee 40
                                        local.get 17
                                        f32.load offset=8
                                        local.tee 38
                                        f32.eq
                                        local.get 17
                                        f32.load offset=4
                                        local.tee 37
                                        local.get 39
                                        f32.eq
                                        i32.and
                                        br_if 0 (;@18;)
                                        local.get 16
                                        local.get 39
                                        local.get 37
                                        f32.sub
                                        f32.store offset=20
                                        local.get 16
                                        local.get 38
                                        local.get 40
                                        f32.sub
                                        f32.store offset=16
                                        local.get 16
                                        i32.const 16
                                        i32.add
                                        call $fn_412
                                        drop
                                        local.get 16
                                        i32.const 112
                                        i32.add
                                        local.get 25
                                        i32.const 12
                                        i32.mul
                                        i32.add
                                        local.tee 14
                                        local.get 16
                                        f32.load offset=16
                                        local.tee 38
                                        f32.store offset=4
                                        local.get 14
                                        local.get 16
                                        f32.load offset=20
                                        local.tee 37
                                        f32.neg
                                        f32.store
                                        local.get 14
                                        local.get 38
                                        local.get 17
                                        f32.load offset=12
                                        f32.mul
                                        local.get 37
                                        local.get 17
                                        f32.load offset=8
                                        f32.mul
                                        f32.sub
                                        f32.neg
                                        f32.store offset=8
                                        local.get 25
                                        i32.const 1
                                        i32.add
                                        local.set 25
                                      end
                                      local.get 16
                                      i32.const 24
                                      i32.add
                                      local.get 12
                                      call $fn_392
                                      local.get 16
                                      i32.load8_u offset=40
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 11
                                  i32.load8_u offset=4
                                  i32.const 2
                                  i32.and
                                  if  ;; label = @16
                                    local.get 20
                                    i32.const 4
                                    i32.ge_u
                                    br_if 3 (;@13;)
                                    local.get 20
                                    i32.const 2
                                    i32.shl
                                    i32.const 864584
                                    i32.add
                                    i32.load
                                    local.set 20
                                  end
                                  i32.const 0
                                  local.set 24
                                  block  ;; label = @16
                                    local.get 25
                                    i32.const 9
                                    i32.sub
                                    i32.const -8
                                    i32.lt_u
                                    if  ;; label = @17
                                      local.get 4
                                      local.set 14
                                      br 1 (;@16;)
                                    end
                                    i32.const 148
                                    call $fn_357
                                    local.set 14
                                    local.get 4
                                    if (result i32)  ;; label = @17
                                      local.get 4
                                      i32.load offset=32
                                      i32.const 1
                                      i32.and
                                    else
                                      i32.const 1
                                    end
                                    local.set 12
                                    local.get 14
                                    i32.const 27
                                    i32.store offset=4
                                    local.get 14
                                    i32.const 0
                                    i32.store8 offset=40
                                    local.get 14
                                    i32.const 0
                                    i32.store offset=36
                                    local.get 14
                                    local.get 12
                                    i32.store offset=32
                                    local.get 14
                                    i32.const 0
                                    i32.store offset=28
                                    local.get 14
                                    i64.const 17179869184
                                    i64.store offset=20 align=4
                                    local.get 14
                                    local.get 25
                                    i32.store offset=48
                                    local.get 14
                                    local.get 20
                                    i32.store offset=44
                                    local.get 14
                                    local.get 14
                                    i32.const 8
                                    i32.add
                                    i32.store offset=16
                                    local.get 14
                                    i32.const 1842284
                                    i32.store
                                    local.get 14
                                    i32.const 52
                                    i32.add
                                    local.set 21
                                    local.get 25
                                    i32.const 12
                                    i32.mul
                                    local.tee 12
                                    if  ;; label = @17
                                      local.get 21
                                      local.get 16
                                      i32.const 112
                                      i32.add
                                      local.get 12
                                      memory.copy
                                    end
                                    local.get 25
                                    i32.const 5
                                    i32.ge_u
                                    if  ;; label = @17
                                      local.get 25
                                      local.get 25
                                      i32.const 3
                                      i32.and
                                      local.tee 12
                                      i32.const 4
                                      local.get 12
                                      select
                                      i32.sub
                                      local.set 24
                                      v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                                      local.set 36
                                      i32.const 0
                                      local.set 18
                                      loop  ;; label = @18
                                        local.get 21
                                        local.get 36
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        i32x4.mul
                                        v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                                        i32x4.add
                                        local.tee 35
                                        i32x4.extract_lane 0
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        local.tee 22
                                        local.get 21
                                        local.get 35
                                        i32x4.extract_lane 3
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        local.tee 20
                                        local.get 21
                                        local.get 35
                                        i32x4.extract_lane 2
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        local.tee 17
                                        local.get 21
                                        local.get 35
                                        i32x4.extract_lane 1
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        local.tee 12
                                        local.get 22
                                        v128.load32_zero
                                        v128.load32_lane 1
                                        v128.load32_lane 2
                                        v128.load32_lane 3
                                        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                                        f32x4.add
                                        local.tee 35
                                        f32x4.extract_lane 0
                                        f32.store
                                        local.get 12
                                        local.get 35
                                        f32x4.extract_lane 1
                                        f32.store
                                        local.get 17
                                        local.get 35
                                        f32x4.extract_lane 2
                                        f32.store
                                        local.get 20
                                        local.get 35
                                        f32x4.extract_lane 3
                                        f32.store
                                        local.get 36
                                        v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                                        i32x4.add
                                        local.set 36
                                        local.get 18
                                        i32.const 4
                                        i32.add
                                        local.tee 18
                                        local.get 24
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    loop  ;; label = @17
                                      local.get 24
                                      i32.const 12
                                      i32.mul
                                      local.get 21
                                      i32.add
                                      local.tee 12
                                      local.get 12
                                      f32.load offset=8
                                      f32.const 0x1p-1 (;=0.5;)
                                      f32.add
                                      f32.store offset=8
                                      local.get 24
                                      i32.const 1
                                      i32.add
                                      local.tee 24
                                      local.get 25
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    local.get 16
                                    i32.const 0
                                    i32.store8 offset=28
                                    i32.const 1
                                    local.set 24
                                    local.get 16
                                    i32.const 1
                                    i32.store offset=24
                                    local.get 16
                                    local.get 16
                                    i64.load offset=24 align=4
                                    i64.store offset=8
                                    local.get 14
                                    local.get 4
                                    local.get 16
                                    i32.const 8
                                    i32.add
                                    call $fn_465
                                  end
                                  local.get 26
                                  local.get 14
                                  i32.store offset=4
                                  local.get 26
                                  local.get 24
                                  i32.store8
                                  br 3 (;@12;)
                                end
                                local.get 26
                                local.get 4
                                i32.store offset=4
                                local.get 26
                                i32.const 0
                                i32.store8
                                br 2 (;@12;)
                              end
                              local.get 26
                              local.get 4
                              i32.store offset=4
                              local.get 26
                              i32.const 0
                              i32.store8
                              br 1 (;@12;)
                            end
                            unreachable
                          end
                          local.get 16
                          i32.const 208
                          i32.add
                          global.set 0
                          local.get 11
                          call $fn_217
                          drop
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.get 14
                        i32.store offset=140
                        local.get 7
                        i32.const 0
                        i32.store8 offset=136
                      end
                      local.get 7
                      i32.load offset=140
                      local.set 14
                      local.get 7
                      i32.load8_u offset=136
                      local.set 4
                      block  ;; label = @10
                        local.get 19
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 1
                        i32.and
                        br_if 0 (;@10;)
                        local.get 15
                        i32.load8_u offset=100
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 7
                        i32.const 144
                        i32.add
                        local.get 15
                        i32.const 1
                        call $fn_584
                        local.get 15
                        i32.load offset=96
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          local.get 7
                          i32.load8_u offset=148
                          i32.const 2
                          i32.xor
                          i32.store8 offset=148
                        end
                        local.get 7
                        i32.const 144
                        i32.add
                        local.tee 20
                        local.set 17
                        global.get 0
                        i32.const 160
                        i32.sub
                        local.tee 11
                        global.set 0
                        local.get 11
                        local.get 14
                        i32.store offset=156
                        local.get 8
                        i32.load offset=36
                        local.tee 21
                        i32.const 192
                        i32.and
                        i32.const 128
                        i32.eq
                        if  ;; label = @11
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
                          local.tee 21
                          i32.store offset=36
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 21
                              i32.const 8
                              i32.and
                              if  ;; label = @14
                                local.get 7
                                local.get 14
                                i32.store offset=140
                                local.get 7
                                i32.const 0
                                i32.store8 offset=136
                                br 1 (;@13;)
                              end
                              local.get 17
                              i32.load
                              i32.const 60
                              i32.add
                              local.set 4
                              local.get 11
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              v128.store offset=128
                              local.get 8
                              local.get 11
                              i32.const 128
                              i32.add
                              local.get 4
                              call $fn_259
                              drop
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 11
                                  i64.load offset=128
                                  local.tee 34
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.tee 39
                                  local.get 11
                                  i64.load offset=136
                                  local.tee 33
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.tee 40
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 34
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.tee 38
                                  local.get 33
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  local.tee 37
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 39
                                  local.get 7
                                  i64.load offset=80 align=4
                                  local.tee 33
                                  i32.wrap_i64
                                  f32.convert_i32_s
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 38
                                  local.get 33
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  f32.convert_i32_s
                                  f32.lt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 40
                                  local.get 7
                                  i64.load offset=72 align=4
                                  local.tee 33
                                  i32.wrap_i64
                                  f32.convert_i32_s
                                  f32.gt
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 37
                                  local.get 33
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  f32.convert_i32_s
                                  f32.gt
                                  br_if 1 (;@14;)
                                end
                                local.get 17
                                i32.load8_u offset=4
                                i32.const 2
                                i32.and
                                if  ;; label = @15
                                  local.get 7
                                  local.get 14
                                  i32.store offset=140
                                  local.get 7
                                  i32.const 1
                                  i32.store8 offset=136
                                  br 2 (;@13;)
                                end
                                local.get 7
                                local.get 14
                                i32.store offset=140
                                local.get 7
                                i32.const 0
                                i32.store8 offset=136
                                br 1 (;@13;)
                              end
                              f32.const 0x1p+14 (;=16384;)
                              local.set 39
                              local.get 2
                              i32.load offset=8
                              local.tee 4
                              if (result i32)  ;; label = @14
                                local.get 4
                                local.get 4
                                i32.load
                                i32.load offset=20
                                call_indirect (type 1)
                              else
                                i32.const 0
                              end
                              i32.load8_s offset=4
                              i32.const 1
                              i32.le_s
                              if  ;; label = @14
                                f32.const 0x1p+14 (;=16384;)
                                f32.const 0x1p+16 (;=65536;)
                                local.get 2
                                i32.load8_u offset=68
                                select
                                local.set 39
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 11
                                  v128.load64_zero offset=136
                                  f32x4.ceil
                                  local.get 11
                                  i32.const 128
                                  i32.add
                                  i32.const 4
                                  i32.or
                                  local.get 11
                                  v128.load offset=128
                                  v128.load32_lane 1
                                  f32x4.floor
                                  f32x4.sub
                                  local.tee 35
                                  f32x4.extract_lane 0
                                  local.tee 40
                                  local.get 19
                                  f32.load offset=16
                                  local.tee 38
                                  f32.le
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 38
                                  local.get 35
                                  f32x4.extract_lane 1
                                  local.tee 37
                                  f32.ge
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 40
                                  local.get 37
                                  f32.mul
                                  local.get 39
                                  f32.le
                                  br_if 1 (;@14;)
                                end
                                local.get 7
                                local.get 14
                                i32.store offset=140
                                local.get 7
                                i32.const 0
                                i32.store8 offset=136
                                br 1 (;@13;)
                              end
                              local.get 2
                              i32.load offset=4
                              local.set 4
                              local.get 11
                              local.get 3
                              i32.store offset=68
                              local.get 11
                              i32.const 1843716
                              i32.store offset=64
                              local.get 11
                              local.get 11
                              i32.const -64
                              i32.sub
                              local.tee 12
                              i32.store offset=80
                              local.get 11
                              local.get 11
                              i32.const 156
                              i32.add
                              i32.store offset=72
                              local.get 19
                              local.get 4
                              local.get 8
                              local.get 17
                              local.get 11
                              i32.const 128
                              i32.add
                              local.get 11
                              i32.const 112
                              i32.add
                              local.get 11
                              i32.const 108
                              i32.add
                              local.get 11
                              i32.const 107
                              i32.add
                              local.get 12
                              call $fn_6259
                              block  ;; label = @14
                                local.get 12
                                local.get 11
                                i32.load offset=80
                                local.tee 8
                                i32.eq
                                if (result i32)  ;; label = @15
                                  i32.const 16
                                else
                                  local.get 8
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  i32.const 20
                                end
                                local.set 4
                                local.get 8
                                local.get 8
                                i32.load
                                local.get 4
                                i32.add
                                i32.load
                                call_indirect (type 0)
                              end
                              i32.eqz
                              if  ;; label = @14
                                local.get 7
                                local.get 11
                                i32.load offset=156
                                i32.store offset=140
                                local.get 7
                                i32.const 0
                                i32.store8 offset=136
                                br 1 (;@13;)
                              end
                              local.get 11
                              i32.load16_s offset=110
                              local.set 14
                              local.get 11
                              i32.load16_s offset=108
                              local.set 4
                              block  ;; label = @14
                                local.get 11
                                i32.load8_u offset=107
                                i32.eqz
                                if  ;; label = @15
                                  local.get 11
                                  i64.const 69784829952
                                  i64.store offset=48
                                  local.get 11
                                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=32
                                  local.get 11
                                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=16
                                  local.get 11
                                  i32.const 16
                                  i32.add
                                  local.get 4
                                  local.get 11
                                  i32.load offset=112
                                  local.tee 22
                                  i32.sub
                                  f32.convert_i32_s
                                  local.get 14
                                  local.get 11
                                  i32.load offset=116
                                  local.tee 21
                                  i32.sub
                                  f32.convert_i32_s
                                  call $fn_292
                                  local.get 11
                                  local.get 11
                                  i64.load offset=48
                                  i64.store offset=96
                                  local.get 11
                                  local.get 11
                                  v128.load offset=32
                                  v128.store offset=80 align=8
                                  local.get 11
                                  local.get 11
                                  v128.load offset=16
                                  v128.store offset=64 align=8
                                  br 1 (;@14;)
                                end
                                local.get 11
                                i64.const 550821167104
                                i64.store offset=96
                                local.get 11
                                i64.const 0
                                i64.store offset=88
                                local.get 11
                                i64.const 1065353216
                                i64.store offset=76 align=4
                                local.get 11
                                i64.const 4575657221408423936
                                i64.store offset=64
                                local.get 11
                                local.get 14
                                local.get 11
                                i32.load offset=112
                                local.tee 22
                                i32.sub
                                f32.convert_i32_s
                                f32.store offset=84
                                local.get 11
                                local.get 4
                                local.get 11
                                i32.load offset=116
                                local.tee 21
                                i32.sub
                                f32.convert_i32_s
                                f32.store offset=72
                              end
                              local.get 17
                              i32.load8_u offset=4
                              i32.const 1
                              i32.shr_u
                              i32.const 1
                              i32.and
                              local.set 18
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 7
                                  i32.load offset=80
                                  local.tee 17
                                  i64.extend_i32_s
                                  local.get 7
                                  i32.load offset=72
                                  local.tee 12
                                  i64.extend_i32_s
                                  i64.sub
                                  local.tee 34
                                  i64.const 0
                                  i64.le_s
                                  br_if 0 (;@15;)
                                  local.get 7
                                  i32.load offset=84
                                  local.tee 4
                                  i64.extend_i32_s
                                  local.get 7
                                  i32.load offset=76
                                  local.tee 8
                                  i64.extend_i32_s
                                  i64.sub
                                  local.tee 33
                                  i64.const 0
                                  i64.le_s
                                  br_if 0 (;@15;)
                                  local.get 33
                                  local.get 34
                                  i64.or
                                  i64.const 2147483647
                                  i64.gt_u
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 11
                                  i32.load offset=124
                                  local.tee 14
                                  i32.gt_s
                                  br_if 0 (;@15;)
                                  local.get 17
                                  local.get 11
                                  i32.load offset=120
                                  local.tee 4
                                  i32.gt_s
                                  br_if 0 (;@15;)
                                  local.get 8
                                  local.get 21
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                  local.get 12
                                  local.get 22
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                  local.get 4
                                  i64.extend_i32_s
                                  local.get 22
                                  i64.extend_i32_s
                                  i64.sub
                                  local.tee 34
                                  i64.const 0
                                  i64.le_s
                                  br_if 0 (;@15;)
                                  local.get 14
                                  i64.extend_i32_s
                                  local.get 21
                                  i64.extend_i32_s
                                  i64.sub
                                  local.tee 33
                                  i64.const 0
                                  i64.le_s
                                  br_if 0 (;@15;)
                                  local.get 33
                                  local.get 34
                                  i64.or
                                  i64.const 2147483648
                                  i64.lt_u
                                  br_if 1 (;@14;)
                                end
                                local.get 18
                                i32.const 2
                                i32.or
                                local.set 18
                              end
                              local.get 19
                              i32.load offset=44
                              local.tee 4
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 11
                              i32.const 4
                              i32.add
                              local.get 19
                              i32.load offset=40
                              local.get 4
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.const 4
                              i32.sub
                              i32.load
                              i32.load offset=2028
                              local.get 2
                              i32.load offset=4
                              i32.load offset=8
                              i32.load offset=120
                              call $fn_6264
                              i32.const 64
                              call $fn_357
                              local.set 8
                              local.get 11
                              local.get 11
                              i32.load16_u offset=12
                              i32.store16 offset=24
                              local.get 11
                              i32.load offset=156
                              local.set 4
                              local.get 11
                              i32.const 0
                              i32.store offset=156
                              local.get 11
                              i64.load offset=4 align=4
                              local.set 33
                              local.get 11
                              i32.const 0
                              i32.store offset=4
                              local.get 11
                              local.get 33
                              i64.store offset=16 align=4
                              local.get 11
                              i32.const -64
                              i32.sub
                              local.set 14
                              global.get 0
                              i32.const 48
                              i32.sub
                              local.tee 12
                              global.set 0
                              local.get 8
                              i32.const 60
                              i32.store offset=4
                              local.get 8
                              i32.const 0
                              i32.store8 offset=40
                              local.get 8
                              i32.const 0
                              i32.store offset=36
                              local.get 8
                              i64.const 4294967296
                              i64.store offset=28 align=4
                              local.get 8
                              i64.const 17179869184
                              i64.store offset=20 align=4
                              local.get 8
                              local.get 18
                              i32.store offset=44
                              local.get 8
                              local.get 8
                              i32.const 8
                              i32.add
                              i32.store offset=16
                              local.get 8
                              i32.const 1843444
                              i32.store
                              block  ;; label = @14
                                local.get 18
                                i32.const 2
                                i32.and
                                if  ;; label = @15
                                  local.get 8
                                  local.get 11
                                  v128.load offset=112 align=4
                                  v128.store offset=48 align=4
                                  br 1 (;@14;)
                                end
                                local.get 8
                                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                v128.store offset=48 align=4
                              end
                              local.get 12
                              i32.const 0
                              i32.store8 offset=44
                              local.get 12
                              i32.const 1
                              i32.store offset=40
                              local.get 12
                              local.get 12
                              i64.load offset=40 align=4
                              i64.store offset=8
                              local.get 8
                              local.get 4
                              local.get 12
                              i32.const 8
                              i32.add
                              call $fn_465
                              local.get 11
                              i32.load offset=16
                              local.set 4
                              local.get 11
                              i32.const 0
                              i32.store offset=16
                              local.get 12
                              local.get 4
                              i32.store offset=28
                              local.get 12
                              local.get 11
                              i32.load16_u offset=24
                              i32.store16 offset=36
                              local.get 12
                              local.get 11
                              i32.load offset=20
                              i32.store offset=32
                              local.get 12
                              i32.const 28
                              i32.add
                              i32.const 0
                              local.get 14
                              i32.const 0
                              call $fn_535
                              local.set 4
                              local.get 12
                              i32.const 0
                              i32.store8 offset=24
                              local.get 12
                              i32.const 4
                              i32.store offset=20
                              local.get 12
                              local.get 12
                              i64.load offset=20 align=4
                              i64.store
                              local.get 8
                              local.get 4
                              local.get 12
                              call $fn_465
                              block  ;; label = @14
                                local.get 12
                                i32.load offset=28
                                local.tee 4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 4
                                i32.const -1
                                i32.atomic.rmw.add offset=4
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 4
                                local.get 4
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                              end
                              local.get 12
                              i32.const 48
                              i32.add
                              global.set 0
                              block  ;; label = @14
                                local.get 11
                                i32.load offset=16
                                local.tee 4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 4
                                i32.const -1
                                i32.atomic.rmw.add offset=4
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 4
                                local.get 4
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                              end
                              local.get 7
                              local.get 8
                              i32.store offset=140
                              local.get 7
                              i32.const 1
                              i32.store8 offset=136
                              block  ;; label = @14
                                local.get 11
                                i32.load offset=4
                                local.tee 4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 4
                                i32.const -1
                                i32.atomic.rmw.add offset=4
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 4
                                local.get 4
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                              end
                              local.get 11
                              i32.load offset=156
                              local.set 4
                              local.get 11
                              i32.const 0
                              i32.store offset=156
                              local.get 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 4
                              local.get 4
                              i32.load
                              i32.load offset=4
                              call_indirect (type 0)
                            end
                            local.get 11
                            i32.const 160
                            i32.add
                            global.set 0
                            br 1 (;@11;)
                          end
                          unreachable
                        end
                        local.get 20
                        call $fn_217
                        drop
                        local.get 29
                        local.get 7
                        i32.load8_u offset=136
                        local.tee 4
                        i32.sub
                        local.set 29
                        i32.const 1
                        local.set 21
                        local.get 7
                        i32.load offset=140
                        local.set 14
                        local.get 4
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 2 (;@8;)
                        br 3 (;@7;)
                      end
                      i32.const 1
                      local.set 21
                      local.get 29
                      local.get 4
                      i32.const 1
                      i32.and
                      local.tee 4
                      i32.sub
                      local.set 29
                      local.get 4
                      i32.eqz
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 4
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 7
                    i32.load offset=36
                    local.tee 4
                    local.get 7
                    i32.load offset=40
                    i32.const 1
                    i32.shr_u
                    i32.lt_s
                    if  ;; label = @9
                      local.get 7
                      i32.load offset=32
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 15
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.const 1073741823
                    i32.ge_u
                    if  ;; label = @9
                      call $fn_230
                      local.get 7
                      i32.load offset=36
                      local.set 4
                    end
                    local.get 7
                    i64.const 1073741823
                    i64.store offset=152
                    local.get 7
                    i32.const 4
                    i32.store offset=144
                    local.get 7
                    i32.const 136
                    i32.add
                    local.get 7
                    i32.const 144
                    i32.add
                    local.get 4
                    i32.const 1
                    i32.add
                    f64.const 0x1.8p+0 (;=1.5;)
                    call $fn_220
                    local.get 7
                    i32.load offset=36
                    i32.const 2
                    i32.shl
                    local.tee 8
                    local.get 7
                    i32.load offset=136
                    i32.add
                    local.get 15
                    i32.store
                    local.get 7
                    i64.load offset=136
                    local.set 33
                    block  ;; label = @9
                      local.get 8
                      i32.eqz
                      local.tee 4
                      br_if 0 (;@9;)
                      local.get 4
                      br_if 0 (;@9;)
                      local.get 33
                      i32.wrap_i64
                      local.get 7
                      i32.load offset=32
                      local.get 8
                      memory.copy
                    end
                    local.get 7
                    i32.load8_u offset=40
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 7
                      i32.load offset=32
                      call $free_if_nonzero_208
                    end
                    local.get 7
                    local.get 33
                    i64.store32 offset=32
                    local.get 7
                    local.get 33
                    i64.const 33
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 1
                    i32.or
                    i32.store offset=40
                    local.get 7
                    i32.load offset=36
                    local.set 4
                  end
                  i32.const 1
                  local.set 21
                  local.get 7
                  local.get 4
                  i32.const 1
                  i32.add
                  i32.store offset=36
                  local.get 28
                  local.get 15
                  i32.load8_u offset=100
                  i32.or
                  local.set 28
                end
                block  ;; label = @7
                  local.get 27
                  i32.const 180
                  i32.sub
                  local.tee 27
                  i32.const 23
                  i32.gt_s
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 13
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 13
                      i32.load offset=4
                      local.tee 9
                      if  ;; label = @10
                        local.get 9
                        i32.load offset=12
                        i32.const 0
                        i32.lt_s
                        local.set 4
                        local.get 13
                        i32.load offset=16
                        local.tee 27
                        i32.eqz
                        br_if 1 (;@9;)
                        i32.const 0
                        local.get 9
                        local.get 4
                        select
                        local.get 13
                        local.set 9
                        local.set 13
                        br 3 (;@7;)
                      end
                      local.get 13
                      i32.load offset=16
                      local.tee 27
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 13
                      local.set 9
                      i32.const 0
                      local.set 13
                      br 2 (;@7;)
                    end
                    local.get 4
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 9
                      i32.load offset=4
                      local.tee 4
                      if  ;; label = @10
                        i32.const 0
                        local.get 4
                        local.get 4
                        i32.load offset=12
                        i32.const 0
                        i32.lt_s
                        local.tee 4
                        select
                        local.set 13
                        local.get 9
                        i32.load offset=16
                        local.tee 27
                        br_if 3 (;@7;)
                        local.get 13
                        local.set 9
                        local.get 4
                        i32.eqz
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    local.get 9
                    i32.load offset=16
                    local.tee 27
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 13
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.set 4
                  local.get 21
                  i32.eqz
                  br_if 4 (;@3;)
                  br 3 (;@4;)
                end
                local.get 9
                local.get 27
                i32.add
                local.set 15
                local.get 10
                i32.const 1
                i32.sub
                local.tee 10
                local.get 23
                i32.load offset=44
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            i32.const 1
            local.set 4
            local.get 21
            i32.eqz
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 23
            i32.load offset=52
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i32.load offset=36
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const 72
            i32.add
            local.tee 3
            local.get 3
            local.get 31
            call $fn_248
            drop
          end
          local.get 7
          i32.const 144
          i32.add
          local.get 6
          local.get 7
          i32.load8_u offset=128
          i32.const 0
          call $fn_1265
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load offset=152
              local.tee 8
              i64.extend_i32_s
              local.get 7
              i32.load offset=144
              local.tee 19
              i64.extend_i32_s
              i64.sub
              local.tee 34
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=156
              local.tee 4
              i64.extend_i32_s
              local.get 7
              i32.load offset=148
              local.tee 3
              i64.extend_i32_s
              i64.sub
              local.tee 33
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 33
              local.get 34
              i64.or
              i64.const 2147483648
              i64.ge_u
              br_if 0 (;@5;)
              local.get 4
              local.get 7
              i32.load offset=84
              local.tee 9
              i32.gt_s
              br_if 0 (;@5;)
              local.get 8
              local.get 7
              i32.load offset=80
              local.tee 13
              i32.gt_s
              br_if 0 (;@5;)
              local.get 3
              local.get 7
              i32.load offset=76
              local.tee 4
              i32.lt_s
              br_if 0 (;@5;)
              local.get 19
              local.get 7
              i32.load offset=72
              local.tee 3
              i32.lt_s
              br_if 0 (;@5;)
              local.get 13
              i64.extend_i32_s
              local.get 3
              i64.extend_i32_s
              i64.sub
              local.tee 34
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 9
              i64.extend_i32_s
              local.get 4
              i64.extend_i32_s
              i64.sub
              local.tee 33
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 33
              local.get 34
              i64.or
              i64.const 2147483648
              i64.lt_u
              br_if 1 (;@4;)
            end
            global.get 0
            i32.const 16
            i32.sub
            local.tee 4
            global.set 0
            block  ;; label = @5
              local.get 5
              i32.const 8
              i32.add
              local.tee 3
              local.get 3
              local.get 7
              i32.const 72
              i32.add
              call $fn_248
              i32.eqz
              if  ;; label = @6
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                br 1 (;@5;)
              end
              local.get 4
              local.get 7
              v128.load offset=72 align=4
              f32x4.convert_i32x4_s
              v128.store
              local.get 6
              local.get 4
              call $fn_329
              drop
            end
            local.get 4
            i32.const 16
            i32.add
            global.set 0
          end
          local.get 7
          i32.load offset=52
          if  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 0
              i32.store8 offset=24
              block  ;; label = @6
                local.get 5
                i32.load offset=28
                i32.const 2
                i32.lt_s
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=32
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load
                i32.const 1
                i32.sub
                local.tee 3
                i32.store
                local.get 3
                br_if 0 (;@6;)
                local.get 4
                call $free
              end
              local.get 5
              local.get 7
              i32.load offset=52
              local.tee 3
              i32.store offset=28
              local.get 3
              i32.const 1
              i32.le_s
              if  ;; label = @6
                local.get 5
                local.get 7
                v128.load offset=56 align=4
                v128.store offset=32 align=4
                br 1 (;@5;)
              end
              local.get 7
              i32.load offset=56
              local.tee 3
              local.get 3
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 5
              local.get 3
              i32.store offset=32
            end
          end
          block  ;; label = @4
            local.get 7
            i32.load offset=36
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.tee 6
            i32.load offset=8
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
            local.get 1
            i32.load offset=8
            i32.load offset=120
            call $fn_3780
            local.set 32
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.load offset=8
                  local.tee 2
                  if (result i32)  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=20
                    call_indirect (type 1)
                  else
                    i32.const 0
                  end
                  i32.load8_s offset=4
                  i32.const 1
                  i32.le_s
                  if  ;; label = @8
                    local.get 6
                    i32.load8_u offset=68
                    i32.const -1
                    i32.xor
                    local.get 28
                    i32.and
                    i32.const 1
                    i32.and
                    br_if 1 (;@7;)
                    local.get 32
                    i32.const 1
                    i32.xor
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 32
                  br_if 2 (;@5;)
                end
                local.get 7
                i32.const 72
                i32.add
                local.set 18
                local.get 7
                i32.load offset=32
                local.set 17
                local.get 7
                i32.load offset=36
                local.set 22
                i32.const 0
                local.set 4
                global.get 0
                i32.const 288
                i32.sub
                local.tee 10
                global.set 0
                local.get 1
                i32.load offset=32
                local.set 20
                local.get 10
                i32.const 12816
                i32.store16 offset=92
                local.get 10
                i64.const 0
                i64.store offset=84 align=4
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.const 400
                      i32.add
                      local.tee 30
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=4
                          local.tee 0
                          if  ;; label = @12
                            i32.const 0
                            local.get 0
                            local.get 0
                            i32.load offset=12
                            i32.const 0
                            i32.lt_s
                            local.tee 2
                            select
                            local.set 0
                            local.get 3
                            i32.load offset=16
                            local.tee 9
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 0
                            local.set 4
                            br 2 (;@10;)
                          end
                          local.get 3
                          i32.load offset=16
                          local.tee 9
                          i32.eqz
                          br_if 2 (;@9;)
                          br 1 (;@10;)
                        end
                        local.get 2
                        br_if 1 (;@9;)
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            loop  ;; label = @13
                              local.get 0
                              i32.load offset=4
                              local.tee 2
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 2
                              i32.load offset=12
                              local.set 3
                              local.get 0
                              i32.load offset=16
                              local.tee 9
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                local.set 0
                                local.get 3
                                i32.const 0
                                i32.lt_s
                                br_if 5 (;@9;)
                                br 1 (;@13;)
                              end
                            end
                            local.get 2
                            i32.const 0
                            local.get 3
                            i32.const 0
                            i32.ge_s
                            select
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.load offset=16
                          local.tee 9
                          i32.eqz
                          br_if 2 (;@9;)
                          i32.const 0
                        end
                        local.set 4
                        local.get 0
                        local.set 3
                      end
                      loop  ;; label = @10
                        local.get 4
                        local.set 2
                        block  ;; label = @11
                          block  ;; label = @12
                            loop  ;; label = @13
                              i32.const 1
                              local.set 4
                              local.get 3
                              local.get 9
                              i32.add
                              local.tee 28
                              i32.load offset=60
                              local.set 13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 23
                                    i32.load8_u offset=56
                                    local.tee 0
                                    br_table 2 (;@14;) 0 (;@16;) 1 (;@15;)
                                  end
                                  i32.const 2
                                  local.set 4
                                  br 1 (;@14;)
                                end
                                local.get 23
                                i32.load offset=60
                                local.set 4
                              end
                              local.get 4
                              local.get 13
                              i32.ne
                              br_if 4 (;@9;)
                              i32.const 1
                              local.set 4
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 0
                                    br_table 2 (;@14;) 0 (;@16;) 1 (;@15;)
                                  end
                                  i32.const 2
                                  local.set 4
                                  br 1 (;@14;)
                                end
                                local.get 23
                                i32.load offset=60
                                local.set 4
                              end
                              block  ;; label = @14
                                local.get 4
                                local.get 13
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 18
                                i32.load offset=8
                                local.tee 12
                                i64.extend_i32_s
                                local.get 18
                                i32.load
                                local.tee 8
                                i64.extend_i32_s
                                i64.sub
                                local.tee 34
                                i64.const 0
                                i64.le_s
                                br_if 0 (;@14;)
                                local.get 18
                                i32.load offset=12
                                local.tee 4
                                i64.extend_i32_s
                                local.get 18
                                i32.load offset=4
                                local.tee 0
                                i64.extend_i32_s
                                i64.sub
                                local.tee 33
                                i64.const 0
                                i64.le_s
                                br_if 0 (;@14;)
                                local.get 33
                                local.get 34
                                i64.or
                                i64.const 2147483647
                                i64.gt_u
                                br_if 0 (;@14;)
                                local.get 4
                                local.get 28
                                i32.load offset=56
                                local.tee 19
                                i32.gt_s
                                br_if 0 (;@14;)
                                local.get 12
                                local.get 28
                                i32.load offset=52
                                local.tee 13
                                i32.gt_s
                                br_if 0 (;@14;)
                                local.get 28
                                i32.load offset=48
                                local.tee 4
                                local.get 0
                                i32.gt_s
                                br_if 0 (;@14;)
                                local.get 8
                                local.get 28
                                i32.load offset=44
                                local.tee 0
                                i32.lt_s
                                br_if 0 (;@14;)
                                local.get 13
                                i64.extend_i32_s
                                local.get 0
                                i64.extend_i32_s
                                i64.sub
                                local.tee 34
                                i64.const 0
                                i64.le_s
                                br_if 0 (;@14;)
                                local.get 19
                                i64.extend_i32_s
                                local.get 4
                                i64.extend_i32_s
                                i64.sub
                                local.tee 33
                                i64.const 0
                                i64.le_s
                                br_if 0 (;@14;)
                                local.get 33
                                local.get 34
                                i64.or
                                i64.const 2147483647
                                i64.gt_u
                                br_if 0 (;@14;)
                                i32.const 1
                                local.set 29
                                global.get 0
                                i32.const 224
                                i32.sub
                                local.tee 8
                                global.set 0
                                local.get 8
                                i32.const 220
                                i32.add
                                local.get 20
                                local.get 28
                                call $fn_1831
                                block  ;; label = @15
                                  local.get 8
                                  i32.load offset=220
                                  local.tee 13
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 10
                                    i32.const 0
                                    i32.store offset=104
                                    local.get 10
                                    i64.const 0
                                    i64.store offset=96 align=4
                                    local.get 10
                                    i32.const 12816
                                    i32.store16 offset=104
                                    br 1 (;@15;)
                                  end
                                  local.get 20
                                  i32.load
                                  i32.load offset=8
                                  i32.load offset=120
                                  local.set 4
                                  local.get 13
                                  local.get 13
                                  i32.load
                                  i32.const 12
                                  i32.sub
                                  i32.load
                                  i32.add
                                  local.tee 0
                                  local.get 0
                                  i32.load
                                  i32.load offset=20
                                  call_indirect (type 1)
                                  if  ;; label = @16
                                    local.get 8
                                    i32.const 112
                                    i32.add
                                    local.tee 19
                                    i32.const 0
                                    i32.store8 offset=96
                                    local.get 19
                                    i64.const 5
                                    i64.store offset=88
                                    local.get 19
                                    i32.const 0
                                    i32.store8 offset=80
                                    local.get 8
                                    local.get 4
                                    i32.const 1
                                    i32.const 1
                                    call $fn_2225
                                    local.get 8
                                    i32.load
                                    local.set 29
                                    local.get 19
                                    local.get 8
                                    i32.const 8
                                    i32.add
                                    local.tee 0
                                    call $fn_1428
                                    local.get 0
                                    i32.load8_u offset=80
                                    i32.const 1
                                    i32.eq
                                    if  ;; label = @17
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
                                    local.get 19
                                    i32.load8_u offset=80
                                    i32.const 1
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 19
                                      local.get 19
                                      i32.load
                                      i32.load
                                      call_indirect (type 1)
                                      drop
                                    end
                                    local.get 19
                                    i32.const 0
                                    i32.store8 offset=80
                                  end
                                  local.get 13
                                  local.get 13
                                  i32.load
                                  i32.const 12
                                  i32.sub
                                  i32.load
                                  i32.add
                                  i32.const 16
                                  i32.add
                                  local.tee 0
                                  i32.load8_u offset=96
                                  i32.const 1
                                  i32.eq
                                  if (result i32)  ;; label = @16
                                    local.get 0
                                    local.get 0
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 1)
                                  else
                                    i32.const 0
                                  end
                                  if (result i32)  ;; label = @16
                                    i32.const 12816
                                  else
                                    local.get 4
                                    local.get 0
                                    local.get 29
                                    local.get 4
                                    i32.load
                                    i32.load offset=120
                                    call_indirect (type 5)
                                  end
                                  local.set 4
                                  local.get 13
                                  i32.load
                                  i32.const 12
                                  i32.sub
                                  i32.load
                                  local.set 0
                                  local.get 10
                                  local.get 4
                                  i32.store16 offset=104
                                  local.get 10
                                  i32.const 0
                                  i32.store offset=100
                                  local.get 10
                                  local.get 0
                                  local.get 13
                                  i32.add
                                  i32.store offset=96
                                end
                                local.get 8
                                i32.const 224
                                i32.add
                                global.set 0
                                local.get 10
                                i32.load offset=96
                                local.set 0
                                local.get 10
                                i32.const 0
                                i32.store offset=96
                                local.get 10
                                i32.load offset=84
                                local.set 4
                                local.get 10
                                local.get 0
                                i32.store offset=84
                                block  ;; label = @15
                                  local.get 4
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 10
                                    local.get 10
                                    i32.load offset=100
                                    i32.store offset=88
                                    local.get 10
                                    local.get 10
                                    i32.load16_u offset=104
                                    i32.store16 offset=92
                                    br 1 (;@15;)
                                  end
                                  local.get 4
                                  i32.const -1
                                  i32.atomic.rmw.add offset=4
                                  i32.const 1
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 4
                                    local.get 4
                                    i32.load
                                    i32.load offset=4
                                    call_indirect (type 0)
                                  end
                                  local.get 10
                                  local.get 10
                                  i32.load offset=100
                                  i32.store offset=88
                                  local.get 10
                                  local.get 10
                                  i32.load16_u offset=104
                                  i32.store16 offset=92
                                  local.get 10
                                  i32.load offset=96
                                  local.tee 0
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 0
                                  i32.const -1
                                  i32.atomic.rmw.add offset=4
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 0
                                  local.get 0
                                  i32.load
                                  i32.load offset=4
                                  call_indirect (type 0)
                                end
                                local.get 10
                                i32.load offset=84
                                br_if 2 (;@12;)
                              end
                              local.get 9
                              i32.const -64
                              i32.add
                              local.tee 9
                              i32.const 23
                              i32.gt_s
                              br_if 0 (;@13;)
                            end
                            local.get 2
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 2
                            i32.load offset=4
                            local.tee 0
                            i32.eqz
                            br_if 1 (;@11;)
                            i32.const 0
                            local.get 0
                            local.get 0
                            i32.load offset=12
                            i32.const 0
                            i32.lt_s
                            local.tee 13
                            select
                            local.set 4
                            local.get 2
                            local.tee 3
                            i32.load offset=16
                            local.tee 9
                            br_if 2 (;@10;)
                            local.get 13
                            br_if 3 (;@9;)
                            block  ;; label = @13
                              loop  ;; label = @14
                                local.get 0
                                i32.load offset=4
                                local.tee 2
                                i32.eqz
                                br_if 1 (;@13;)
                                i32.const 0
                                local.get 2
                                local.get 2
                                i32.load offset=12
                                i32.const 0
                                i32.lt_s
                                local.tee 2
                                select
                                local.set 4
                                local.get 0
                                i32.load offset=16
                                local.tee 9
                                i32.eqz
                                if  ;; label = @15
                                  local.get 4
                                  local.set 0
                                  local.get 2
                                  br_if 6 (;@9;)
                                  br 1 (;@14;)
                                end
                              end
                              local.get 0
                              local.set 3
                              br 3 (;@10;)
                            end
                            i32.const 0
                            local.set 4
                            local.get 0
                            local.tee 3
                            i32.load offset=16
                            local.tee 9
                            br_if 2 (;@10;)
                            br 3 (;@9;)
                          end
                          local.get 28
                          i32.const 48
                          i32.add
                          local.set 9
                          local.get 28
                          i32.const 44
                          i32.add
                          br 3 (;@8;)
                        end
                        i32.const 0
                        local.set 4
                        local.get 2
                        local.tee 3
                        i32.load offset=16
                        local.tee 9
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 10
                    local.get 22
                    i32.store offset=284
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=12
                        call_indirect (type 1)
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=52
                        local.tee 19
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=32
                        local.set 9
                        local.get 10
                        i32.const 96
                        i32.add
                        local.tee 8
                        local.get 1
                        i32.load offset=8
                        i32.load offset=120
                        i32.const 1
                        i32.const 0
                        call $fn_553
                        local.get 1
                        i32.load offset=8
                        i32.load offset=120
                        local.set 0
                        local.get 8
                        i32.load8_u offset=96
                        i32.const 1
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 8
                          local.get 8
                          i32.load
                          i32.load offset=8
                          call_indirect (type 1)
                        else
                          i32.const 0
                        end
                        if (result i32)  ;; label = @11
                          i32.const 12816
                        else
                          local.get 0
                          local.get 8
                          i32.const 1
                          local.get 0
                          i32.load
                          i32.load offset=120
                          call_indirect (type 5)
                        end
                        local.set 13
                        local.get 18
                        i32.load
                        local.set 4
                        local.get 18
                        i32.load offset=8
                        local.set 3
                        local.get 18
                        i32.load offset=4
                        local.set 2
                        local.get 18
                        i32.load offset=12
                        local.set 0
                        local.get 10
                        i32.const 22
                        i32.store offset=268
                        local.get 10
                        i32.const 52680
                        i32.store offset=264
                        local.get 10
                        local.get 0
                        local.get 2
                        i32.sub
                        i32.store offset=276
                        local.get 10
                        local.get 3
                        local.get 4
                        i32.sub
                        i32.store offset=272
                        local.get 10
                        local.get 10
                        i64.load offset=264 align=4
                        i64.store offset=16
                        local.get 10
                        local.get 10
                        i64.load offset=272 align=4
                        i64.store offset=24
                        local.get 10
                        i32.const 280
                        i32.add
                        local.get 9
                        local.get 8
                        local.get 10
                        i32.const 24
                        i32.add
                        i32.const 0
                        i32.const 1
                        i32.const 0
                        i32.const 0
                        i32.const 1
                        i32.const 0
                        local.get 10
                        i32.const 16
                        i32.add
                        i32.const 1
                        call $fn_1261
                        i32.const 56
                        call $allocate_or_abort_207
                        local.set 0
                        global.get 0
                        i32.const 32
                        i32.sub
                        local.tee 9
                        global.set 0
                        local.get 0
                        i32.const 1844140
                        i32.store
                        local.get 0
                        i32.const 4
                        i32.add
                        local.tee 2
                        i64.const 0
                        i64.store align=4
                        local.get 2
                        i64.const 0
                        i64.store offset=12 align=4
                        local.get 2
                        i32.const 0
                        i32.store offset=8
                        local.get 2
                        i64.const 0
                        i64.store offset=20 align=4
                        local.get 2
                        i32.const 0
                        i32.store offset=28
                        local.get 0
                        i32.const 0
                        i32.store16 offset=48
                        local.get 0
                        i32.const 0
                        i32.store offset=44
                        local.get 0
                        i32.const 0
                        i32.store8 offset=40
                        local.get 0
                        i32.const 0
                        i32.store offset=36
                        local.get 0
                        i32.const 1844120
                        i32.store
                        i32.const 12
                        call $allocate_or_abort_207
                        local.set 4
                        local.get 10
                        i32.load offset=284
                        local.set 2
                        local.get 4
                        i32.const 1
                        i32.store offset=8
                        local.get 4
                        i64.const 0
                        i64.store align=4
                        local.get 2
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get 2
                          i32.const 41297763
                          i32.ge_u
                          if  ;; label = @12
                            call $fn_230
                          end
                          local.get 9
                          i64.const 41297762
                          i64.store offset=24
                          local.get 9
                          i32.const 104
                          i32.store offset=16
                          local.get 9
                          i32.const 8
                          i32.add
                          local.get 9
                          i32.const 16
                          i32.add
                          local.get 2
                          f64.const 0x1p+0 (;=1;)
                          call $fn_220
                          local.get 9
                          i32.load offset=12
                          local.set 3
                          local.get 9
                          i32.load offset=8
                          local.set 2
                          i32.const 0
                          call $free_if_nonzero_208
                          local.get 4
                          local.get 2
                          i32.store
                          local.get 4
                          local.get 3
                          i32.const 104
                          i32.div_u
                          i32.const 1
                          i32.shl
                          i32.const 1
                          i32.or
                          i32.store offset=8
                        end
                        local.get 0
                        local.get 4
                        i32.store offset=52
                        local.get 9
                        i32.const 32
                        i32.add
                        global.set 0
                        local.get 10
                        i32.load offset=284
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 9
                          loop  ;; label = @12
                            local.get 0
                            i32.load offset=52
                            local.set 12
                            local.get 17
                            local.get 9
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            local.set 8
                            global.get 0
                            i32.const 32
                            i32.sub
                            local.tee 3
                            global.set 0
                            block  ;; label = @13
                              local.get 12
                              i32.load offset=4
                              local.tee 4
                              local.get 12
                              i32.load offset=8
                              i32.const 1
                              i32.shr_u
                              i32.lt_s
                              if  ;; label = @14
                                local.get 12
                                i32.load
                                local.get 4
                                i32.const 104
                                i32.mul
                                i32.add
                                local.tee 2
                                i32.const 0
                                i32.store8 offset=52
                                local.get 2
                                local.get 8
                                call $fn_1218
                                local.get 2
                                local.get 8
                                i64.load offset=93 align=1
                                i64.store offset=93 align=1
                                local.get 2
                                local.get 8
                                i64.load offset=88 align=4
                                i64.store offset=88 align=4
                                local.get 2
                                local.get 8
                                v128.load offset=72 align=4
                                v128.store offset=72 align=4
                                local.get 2
                                local.get 8
                                v128.load offset=56 align=4
                                v128.store offset=56 align=4
                                br 1 (;@13;)
                              end
                              local.get 4
                              i32.const 41297762
                              i32.ge_u
                              if  ;; label = @14
                                call $fn_230
                                local.get 12
                                i32.load offset=4
                                local.set 4
                              end
                              local.get 3
                              i64.const 41297762
                              i64.store offset=24
                              local.get 3
                              i32.const 104
                              i32.store offset=16
                              local.get 3
                              i32.const 8
                              i32.add
                              local.get 3
                              i32.const 16
                              i32.add
                              local.get 4
                              i32.const 1
                              i32.add
                              f64.const 0x1.8p+0 (;=1.5;)
                              call $fn_220
                              local.get 3
                              i32.load offset=8
                              local.get 12
                              i32.load offset=4
                              i32.const 104
                              i32.mul
                              i32.add
                              local.tee 2
                              i32.const 0
                              i32.store8 offset=52
                              local.get 2
                              local.get 8
                              call $fn_1218
                              local.get 2
                              local.get 8
                              i64.load offset=93 align=1
                              i64.store offset=93 align=1
                              local.get 2
                              local.get 8
                              i64.load offset=88 align=4
                              i64.store offset=88 align=4
                              local.get 2
                              local.get 8
                              v128.load offset=72 align=4
                              v128.store offset=72 align=4
                              local.get 2
                              local.get 8
                              v128.load offset=56 align=4
                              v128.store offset=56 align=4
                              local.get 3
                              i64.load offset=8
                              local.set 33
                              block  ;; label = @14
                                local.get 12
                                i32.load offset=4
                                i32.const 104
                                i32.mul
                                local.tee 2
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 2
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 33
                                i32.wrap_i64
                                local.get 12
                                i32.load
                                local.get 2
                                memory.copy
                              end
                              local.get 12
                              i32.load8_u offset=8
                              i32.const 1
                              i32.and
                              if  ;; label = @14
                                local.get 12
                                i32.load
                                call $free_if_nonzero_208
                              end
                              local.get 12
                              local.get 33
                              i64.store32
                              local.get 12
                              local.get 33
                              i64.const 32
                              i64.shr_u
                              i32.wrap_i64
                              i32.const 104
                              i32.div_u
                              i32.const 1
                              i32.shl
                              i32.const 1
                              i32.or
                              i32.store offset=8
                            end
                            local.get 12
                            local.get 12
                            i32.load offset=4
                            i32.const 1
                            i32.add
                            i32.store offset=4
                            local.get 3
                            i32.const 32
                            i32.add
                            global.set 0
                            local.get 9
                            i32.const 1
                            i32.add
                            local.tee 9
                            local.get 10
                            i32.load offset=284
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        i32.const 24
                        call $allocate_or_abort_207
                        local.tee 2
                        local.get 0
                        i32.store offset=4
                        local.get 2
                        i32.const 1844160
                        i32.store
                        local.get 2
                        local.get 18
                        v128.load align=4
                        v128.store offset=8 align=4
                        local.get 10
                        local.get 2
                        i32.store offset=256
                        local.get 19
                        local.get 10
                        i32.const 240
                        i32.add
                        local.tee 2
                        call $fn_6416
                        block  ;; label = @11
                          local.get 2
                          local.get 10
                          i32.load offset=256
                          local.tee 3
                          i32.eq
                          if (result i32)  ;; label = @12
                            i32.const 16
                          else
                            local.get 3
                            i32.eqz
                            br_if 1 (;@11;)
                            i32.const 20
                          end
                          local.set 2
                          local.get 3
                          local.get 3
                          i32.load
                          local.get 2
                          i32.add
                          i32.load
                          call_indirect (type 0)
                        end
                        local.get 10
                        local.get 10
                        i32.load offset=280
                        i32.store offset=64
                        local.get 10
                        i32.const -64
                        i32.sub
                        i32.load
                        local.tee 2
                        i32.load offset=64
                        local.set 3
                        local.get 2
                        local.get 0
                        i32.store offset=64
                        local.get 3
                        if  ;; label = @11
                          local.get 3
                          local.get 3
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                        end
                        local.get 10
                        i32.load offset=280
                        local.set 0
                        local.get 10
                        i32.const 0
                        i32.store offset=280
                        i32.const 0
                        local.set 9
                        local.get 0
                        if  ;; label = @11
                          local.get 0
                          local.get 0
                          i32.load
                          i32.const 12
                          i32.sub
                          i32.load
                          i32.add
                          local.set 9
                        end
                        local.get 10
                        local.get 13
                        i32.store16 offset=72
                        local.get 10
                        i32.const 0
                        i32.store offset=68
                        local.get 10
                        i32.const 96
                        i32.add
                        local.tee 0
                        i32.load8_u offset=80
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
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
                        br 1 (;@9;)
                      end
                      local.get 10
                      i32.const 104
                      i32.add
                      local.tee 3
                      i64.const 0
                      i64.store align=4
                      local.get 3
                      i64.const 0
                      i64.store offset=12 align=4
                      local.get 3
                      i32.const 0
                      i32.store offset=8
                      local.get 3
                      i64.const 0
                      i64.store offset=20 align=4
                      local.get 3
                      i32.const 0
                      i32.store offset=28
                      local.get 10
                      local.get 3
                      i32.store offset=136
                      local.get 10
                      i32.const 140
                      i32.add
                      call $fn_728
                      local.get 10
                      i32.const 188
                      i32.add
                      call $fn_1390
                      block  ;; label = @10
                        local.get 10
                        i32.const 96
                        i32.add
                        local.get 18
                        call $fn_2767
                        if  ;; label = @11
                          i32.const 0
                          local.set 9
                          local.get 22
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 10
                              i32.const 96
                              i32.add
                              local.get 17
                              local.get 9
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              local.get 9
                              i32.eqz
                              call $fn_6245
                              local.get 9
                              i32.const 1
                              i32.add
                              local.tee 9
                              local.get 22
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 10
                          i32.const -64
                          i32.sub
                          local.get 10
                          i32.const 96
                          i32.add
                          local.get 1
                          i32.const 0
                          call $fn_6253
                          br 1 (;@10;)
                        end
                        local.get 10
                        i32.const 0
                        i32.store offset=72
                        local.get 10
                        i32.const 12816
                        i32.store16 offset=72
                        local.get 10
                        i64.const 0
                        i64.store offset=64
                      end
                      call $fn_567
                      i32.const 916276
                      i32.store
                      local.get 10
                      i32.const 152
                      i32.add
                      call $fn_211
                      drop
                      local.get 3
                      call $fn_790
                      local.get 10
                      i32.load offset=64
                      local.set 9
                    end
                    local.get 10
                    local.get 9
                    i32.store offset=84
                    local.get 10
                    local.get 10
                    i32.load offset=68
                    i32.store offset=88
                    local.get 10
                    local.get 10
                    i32.load16_u offset=72
                    i32.store16 offset=92
                    local.get 9
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      local.get 14
                      i32.store offset=148
                      local.get 7
                      i32.const 0
                      i32.store8 offset=144
                      br 2 (;@7;)
                    end
                    local.get 30
                    i32.load
                    local.tee 9
                    i32.load offset=12
                    i32.const 3
                    i32.add
                    i32.const -4
                    i32.and
                    local.tee 0
                    i32.const -64
                    i32.sub
                    local.tee 4
                    local.get 9
                    i32.load offset=8
                    i32.gt_s
                    if  ;; label = @9
                      local.get 30
                      i32.const 88
                      i32.const 536870936
                      call $fn_604
                      local.get 30
                      i32.load
                      local.tee 9
                      i32.load offset=12
                      i32.const 3
                      i32.add
                      i32.const -4
                      i32.and
                      local.tee 0
                      i32.const -64
                      i32.sub
                      local.set 4
                    end
                    local.get 9
                    local.get 0
                    i32.store offset=16
                    local.get 9
                    local.get 4
                    i32.store offset=12
                    local.get 30
                    local.get 30
                    i32.load offset=36
                    i32.const 1
                    i32.add
                    i32.store offset=36
                    local.get 0
                    local.get 9
                    i32.add
                    local.tee 4
                    i64.const 0
                    i64.store offset=36 align=4
                    local.get 4
                    i64.const 0
                    i64.store offset=4 align=4
                    local.get 4
                    local.get 4
                    i32.const 4
                    i32.add
                    local.tee 3
                    i32.store
                    local.get 4
                    local.get 18
                    v128.load align=4
                    v128.store offset=44 align=4
                    i32.const 1
                    local.set 2
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 23
                          i32.load8_u offset=56
                          br_table 2 (;@9;) 0 (;@11;) 1 (;@10;)
                        end
                        i32.const 2
                        local.set 2
                        br 1 (;@9;)
                      end
                      local.get 23
                      i32.load offset=60
                      local.set 2
                    end
                    local.get 4
                    local.get 2
                    i32.store offset=60
                    block  ;; label = @9
                      i32.const 1869708
                      i32.atomic.load8_u
                      i32.const 1
                      i32.and
                      br_if 0 (;@9;)
                      i32.const 1869708
                      call $fn_215
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1869704
                      call $fn_514
                      i32.store16
                      i32.const 1869708
                      i32.const 257
                      i32.store16 align=1
                    end
                    i32.const 1869704
                    i32.load16_u
                    local.set 2
                    local.get 4
                    i32.load
                    local.tee 0
                    local.get 3
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      call $free_if_nonzero_208
                    end
                    local.get 4
                    local.get 3
                    i32.store
                    local.get 4
                    i32.const 52634
                    i32.store offset=40
                    local.get 4
                    local.get 2
                    i32.const 327680
                    i32.or
                    i32.store offset=8
                    local.get 4
                    local.get 4
                    i32.load offset=60
                    i32.store offset=12
                    local.get 4
                    local.get 18
                    i32.load
                    i32.store offset=16
                    local.get 4
                    local.get 18
                    i32.load offset=8
                    i32.store offset=20
                    local.get 4
                    local.get 18
                    i32.load offset=4
                    i32.store offset=24
                    local.get 4
                    local.get 18
                    i32.load offset=12
                    i32.store offset=28
                    local.get 4
                    local.get 4
                    i32.const 8
                    i32.add
                    i32.const 24
                    i32.const 0
                    call $fn_250
                    i32.store offset=4
                    local.get 20
                    local.get 4
                    local.get 10
                    i32.load offset=84
                    local.tee 0
                    if (result i32)  ;; label = @9
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=12
                      call_indirect (type 1)
                    else
                      i32.const 0
                    end
                    call $fn_1262
                    local.get 18
                    i32.const 4
                    i32.add
                    local.set 9
                    local.get 18
                  end
                  local.set 0
                  local.get 9
                  local.get 0
                  v128.load32_zero
                  v128.load32_lane 1
                  local.set 35
                  local.get 10
                  i64.const 69784829952
                  i64.store offset=128
                  local.get 10
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=112
                  local.get 10
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=96
                  local.get 10
                  i32.const 96
                  i32.add
                  local.tee 2
                  local.get 35
                  i32x4.neg
                  f32x4.convert_i32x4_s
                  local.tee 36
                  f32x4.extract_lane 0
                  local.get 36
                  f32x4.extract_lane 1
                  call $fn_292
                  local.get 18
                  v128.load align=4
                  local.set 35
                  local.get 10
                  i32.load offset=84
                  local.set 0
                  local.get 10
                  i32.const 0
                  i32.store offset=84
                  local.get 10
                  local.get 0
                  i32.store offset=52
                  local.get 10
                  local.get 36
                  local.get 36
                  i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
                  local.get 35
                  f32x4.convert_i32x4_s
                  f32x4.add
                  local.tee 35
                  v128.store offset=240 align=4
                  local.get 10
                  local.get 35
                  v128.const i32x4 0x3f000000 0x3f000000 0xbf000000 0xbf000000
                  f32x4.add
                  v128.store offset=64
                  local.get 10
                  local.get 10
                  i32.load16_u offset=92
                  i32.store16 offset=60
                  local.get 10
                  local.get 10
                  i32.load offset=88
                  i32.store offset=56
                  local.get 10
                  i32.const 1
                  i32.store offset=48
                  local.get 10
                  i64.const 0
                  i64.store offset=40 align=4
                  local.get 10
                  i32.const 771
                  i32.store16 offset=36
                  local.get 1
                  i32.load offset=8
                  i32.load offset=120
                  local.set 0
                  local.get 10
                  local.get 10
                  v128.load offset=36 align=4
                  v128.store align=8
                  local.get 10
                  i32.const 52
                  i32.add
                  i32.const 2
                  local.get 2
                  local.get 10
                  local.get 10
                  i32.const 240
                  i32.add
                  local.get 10
                  i32.const -64
                  i32.sub
                  local.get 0
                  i32.const 874240
                  call $fn_1073
                  local.set 0
                  block  ;; label = @8
                    local.get 10
                    i32.load offset=52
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
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 7
                  local.get 0
                  call $fn_2818
                  local.get 14
                  i32.const 6
                  i32.const 0
                  call $fn_766
                  i32.store offset=148
                  local.get 7
                  i32.const 1
                  i32.store8 offset=144
                  local.get 10
                  i32.load offset=84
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
                local.get 10
                i32.const 288
                i32.add
                global.set 0
                local.get 7
                i32.load offset=148
                local.set 14
                local.get 7
                i32.load8_u offset=144
                br_if 2 (;@4;)
              end
              local.get 32
              br_if 0 (;@5;)
              i32.const 120824
              i32.const 0
              call $fn_423
              i32.const 2
              local.set 4
              br 2 (;@3;)
            end
            i32.const 1
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 23
                  i32.load8_u offset=56
                  br_table 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                i32.const 2
                local.set 0
                br 1 (;@5;)
              end
              local.get 23
              i32.load offset=60
              local.set 0
            end
            local.get 7
            i32.load offset=32
            local.set 17
            local.get 7
            i32.load offset=36
            local.set 12
            global.get 0
            i32.const 80
            i32.sub
            local.tee 19
            global.set 0
            local.get 19
            i32.const 8
            i32.add
            local.tee 3
            local.get 6
            i32.store offset=4
            local.get 3
            local.get 1
            i32.store
            local.get 6
            i32.load offset=8
            i64.load offset=120
            local.set 33
            local.get 3
            i32.const 0
            i32.store offset=64
            local.get 3
            i32.const 0
            i32.store offset=44
            local.get 3
            i32.const 0
            i32.store8 offset=40
            local.get 3
            local.get 33
            i64.store32 offset=32
            local.get 3
            i64.const 0
            i64.store offset=24 align=4
            local.get 3
            local.get 33
            i64.store offset=16 align=4
            local.get 3
            i32.const 1843824
            i32.store offset=12
            local.get 3
            i32.const 1843856
            i32.store offset=8
            local.get 3
            local.get 33
            i64.const 32
            i64.shr_u
            i64.store32 offset=36
            local.get 7
            i32.const 72
            i32.add
            local.set 22
            i32.const 1
            local.set 8
            block  ;; label = @5
              local.get 3
              i32.load offset=4
              call $fn_1161
              local.tee 20
              i32.load offset=140
              local.get 0
              i32.ne
              br_if 0 (;@5;)
              local.get 22
              i32.load offset=8
              local.tee 9
              i64.extend_i32_s
              local.get 22
              i32.load
              local.tee 13
              i64.extend_i32_s
              i64.sub
              local.tee 34
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 22
              i32.load offset=12
              local.tee 2
              i64.extend_i32_s
              local.get 22
              i32.load offset=4
              local.tee 1
              i64.extend_i32_s
              i64.sub
              local.tee 33
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 33
              local.get 34
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 0 (;@5;)
              local.get 2
              local.get 20
              i32.load offset=156
              local.tee 6
              i32.gt_s
              br_if 0 (;@5;)
              local.get 9
              local.get 20
              i32.load offset=152
              local.tee 4
              i32.gt_s
              br_if 0 (;@5;)
              local.get 1
              local.get 20
              i32.load offset=148
              local.tee 2
              i32.lt_s
              br_if 0 (;@5;)
              local.get 13
              local.get 20
              i32.load offset=144
              local.tee 1
              i32.lt_s
              br_if 0 (;@5;)
              local.get 4
              i64.extend_i32_s
              local.get 1
              i64.extend_i32_s
              i64.sub
              local.tee 34
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 6
              i64.extend_i32_s
              local.get 2
              i64.extend_i32_s
              i64.sub
              local.tee 33
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 33
              local.get 34
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 0 (;@5;)
              local.get 20
              i32.load offset=160
              i32.const 0
              i32.ne
              local.set 8
            end
            local.get 8
            if  ;; label = @5
              local.get 3
              local.get 0
              i32.store offset=64
              local.get 3
              i64.const 0
              i64.store offset=24 align=4
              local.get 3
              local.get 3
              i64.load offset=16 align=4
              i64.store offset=32 align=4
              local.get 3
              i32.const 24
              i32.add
              local.tee 1
              local.get 1
              local.get 22
              call $fn_248
              i32.eqz
              if  ;; label = @6
                local.get 1
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
              end
              block  ;; label = @6
                local.get 5
                i32.load offset=28
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 0
                i32.store8 offset=40
                block  ;; label = @7
                  local.get 3
                  i32.load offset=44
                  i32.const 2
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=48
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.sub
                  local.tee 1
                  i32.store
                  local.get 1
                  br_if 0 (;@7;)
                  local.get 2
                  call $free
                  local.get 5
                  i32.load offset=28
                  local.set 4
                end
                local.get 3
                local.get 4
                i32.store offset=44
                local.get 4
                i32.const 1
                i32.le_s
                if  ;; label = @7
                  local.get 3
                  local.get 5
                  v128.load offset=32 align=4
                  v128.store offset=48 align=4
                  br 1 (;@6;)
                end
                local.get 5
                i32.load offset=32
                local.tee 1
                local.get 1
                i32.load
                i32.const 1
                i32.add
                i32.store
                local.get 3
                local.get 1
                i32.store offset=48
              end
              local.get 3
              i32.const 0
              i32.store offset=68
            end
            local.get 8
            if  ;; label = @5
              local.get 17
              i32.load
              i32.load offset=96
              i32.eqz
              local.set 1
              global.get 0
              i32.const 160
              i32.sub
              local.tee 9
              global.set 0
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load8_u offset=40
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=44
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 3
                  i32.load offset=4
                  local.get 9
                  local.get 3
                  v128.load offset=24 align=4
                  f32x4.convert_i32x4_s
                  v128.store
                  local.get 9
                  i64.const 0
                  i64.store offset=24 align=4
                  local.get 9
                  i32.const 865824
                  v128.load align=4
                  v128.store offset=36 align=4
                  local.get 9
                  i32.const 0
                  i32.store8 offset=32
                  local.get 9
                  i32.const 1845624
                  i32.store offset=20
                  local.get 9
                  i32.const 52
                  i32.add
                  local.tee 2
                  local.get 9
                  i32.const 908636
                  call $fn_446
                  local.get 9
                  i64.const 0
                  i64.store offset=152 align=4
                  local.get 9
                  v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                  v128.store offset=136 align=4
                  local.get 9
                  local.get 9
                  f32.load
                  local.tee 37
                  f32.store offset=108
                  local.get 9
                  local.get 37
                  f32.store offset=104
                  local.get 9
                  local.get 9
                  f32.load offset=8
                  local.tee 37
                  f32.store offset=116
                  local.get 9
                  local.get 37
                  f32.store offset=112
                  local.get 9
                  local.get 9
                  f32.load offset=4
                  local.tee 38
                  f32.store offset=120
                  local.get 9
                  local.get 9
                  f32.load offset=12
                  local.tee 37
                  f32.store offset=132
                  local.get 9
                  local.get 38
                  f32.store offset=128
                  local.get 9
                  local.get 37
                  f32.store offset=124
                  local.get 3
                  i32.const 12
                  i32.add
                  local.get 9
                  i32.const 20
                  i32.add
                  local.get 2
                  i32.const 860310
                  i32.const 860338
                  local.get 1
                  select
                  call $fn_705
                  local.get 9
                  i32.load offset=28
                  local.set 1
                  local.get 9
                  i32.const 0
                  i32.store offset=28
                  local.get 1
                  if  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 9
                  i32.load offset=24
                  local.set 1
                  local.get 9
                  i32.const 0
                  i32.store offset=24
                  local.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                  br 1 (;@6;)
                end
                local.get 3
                i32.load offset=4
                local.set 13
                global.get 0
                i32.const 112
                i32.sub
                local.tee 8
                global.set 0
                local.get 13
                call $fn_6314
                local.get 8
                i32.const 56
                i32.add
                local.get 13
                i32.load offset=8
                call $fn_486
                local.get 8
                i64.const 0
                i64.store offset=96
                local.get 8
                local.get 8
                i64.load offset=56
                local.tee 33
                i64.store offset=88
                local.get 8
                local.get 33
                i32.wrap_i64
                local.tee 6
                i32.store offset=104
                local.get 8
                local.get 33
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 2
                i32.store offset=108
                block  ;; label = @7
                  local.get 3
                  i32.const 24
                  i32.add
                  local.tee 4
                  if  ;; label = @8
                    local.get 8
                    local.get 2
                    i32.store offset=108
                    local.get 8
                    local.get 6
                    i32.store offset=104
                    local.get 8
                    i64.const 0
                    i64.store offset=96
                    local.get 8
                    i32.const 96
                    i32.add
                    local.tee 2
                    local.get 2
                    local.get 4
                    call $fn_248
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 13
                    i32.load offset=4
                    i32.load offset=8
                    i32.load offset=120
                    i32.load offset=16
                    i32.const 0
                    i32.ge_s
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i32.load offset=96
                        i32.const 0
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 8
                        i32.load offset=100
                        i32.const 0
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 8
                        i32.load offset=104
                        local.get 8
                        i32.load offset=88
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 8
                        i32.load offset=108
                        local.get 8
                        i32.load offset=92
                        i32.ge_s
                        br_if 2 (;@8;)
                      end
                      local.get 13
                      i32.load offset=4
                      i32.load offset=8
                      i32.load offset=120
                      i32.load8_u offset=19
                      i32.const 48
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 8
                    i64.const 0
                    i64.store offset=60 align=4
                    local.get 8
                    i32.const 864388
                    v128.load align=4
                    v128.store offset=72 align=4
                    local.get 8
                    i32.const 0
                    i32.store8 offset=68
                    local.get 8
                    i32.const 1845624
                    i32.store offset=56
                    local.get 13
                    i32.load offset=4
                    drop
                    local.get 8
                    local.get 8
                    v128.load offset=96 align=8
                    f32x4.convert_i32x4_s
                    v128.store offset=32
                    local.get 8
                    i32.const 56
                    i32.add
                    i32.const 908636
                    local.get 8
                    i32.const 32
                    i32.add
                    i32.const 860310
                    i32.const 860338
                    local.get 1
                    select
                    call $fn_2783
                    local.set 1
                    local.get 8
                    i32.const 0
                    i32.store offset=24
                    local.get 13
                    i32.const 0
                    local.get 1
                    local.get 8
                    i32.const 8
                    i32.add
                    call $fn_454
                    local.get 8
                    i32.load offset=64
                    local.set 1
                    local.get 8
                    i32.const 0
                    i32.store offset=64
                    local.get 1
                    if  ;; label = @9
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 8
                    i32.load offset=60
                    local.set 1
                    local.get 8
                    i32.const 0
                    i32.store offset=60
                    local.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                    br 1 (;@7;)
                  end
                  local.get 13
                  i32.load offset=4
                  drop
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 2
                  global.set 0
                  local.get 2
                  local.get 1
                  i32.store8 offset=31
                  local.get 2
                  i32.const 2
                  i32.store offset=24
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=8 align=8
                  local.get 2
                  i32.const 24
                  i32.add
                  local.get 8
                  i32.const 88
                  i32.add
                  local.get 2
                  i32.const 8
                  i32.add
                  local.get 2
                  i32.const 31
                  i32.add
                  call $fn_6381
                  local.set 1
                  local.get 2
                  i32.const 32
                  i32.add
                  global.set 0
                  local.get 13
                  local.get 1
                  call $fn_6378
                end
                local.get 8
                i32.const 112
                i32.add
                global.set 0
              end
              local.get 9
              i32.const 160
              i32.add
              global.set 0
              i32.const 1
              local.set 2
              block  ;; label = @6
                local.get 12
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 17
                i32.load
                local.tee 1
                i32.load8_u offset=100
                drop
                local.get 3
                local.get 1
                local.get 1
                i32.const 56
                i32.add
                i32.const 5
                i32.const 0
                local.get 1
                i32.load offset=96
                i32.const 1
                i32.eq
                select
                call $fn_6250
                drop
                local.get 12
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 17
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 1
                  i32.load8_u offset=100
                  drop
                  local.get 3
                  local.get 1
                  local.get 1
                  i32.const 56
                  i32.add
                  local.get 1
                  i32.load offset=96
                  i32.const 1
                  i32.eq
                  call $fn_6250
                  drop
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 12
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.load offset=64
              local.set 2
              local.get 3
              i32.load offset=68
              local.set 1
              local.get 3
              i32.load offset=4
              call $fn_1161
              local.tee 4
              local.get 2
              i32.store offset=140
              local.get 4
              local.get 3
              v128.load offset=24 align=4
              v128.store offset=144 align=4
              local.get 4
              local.get 1
              i32.store offset=160
            end
            local.get 5
            local.get 0
            i32.store offset=48
            block  ;; label = @5
              local.get 3
              i32.load offset=44
              i32.const 2
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=48
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.const 1
              i32.sub
              local.tee 0
              i32.store
              local.get 0
              br_if 0 (;@5;)
              local.get 1
              call $free
            end
            local.get 19
            i32.const 80
            i32.add
            global.set 0
          end
          local.get 14
          if  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load offset=52
              local.tee 0
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 14
                i32.store offset=52
                br 1 (;@5;)
              end
              local.get 5
              i32.const 0
              i32.store offset=52
              local.get 14
              local.get 0
              call $fn_2819
              local.set 0
              local.get 5
              i32.load offset=52
              local.set 1
              local.get 5
              local.get 0
              i32.store offset=52
              local.get 1
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
            end
          end
          i32.const 0
          local.set 14
          i32.const 0
          local.set 4
        end
        local.get 7
        i32.load8_u offset=40
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 7
          i32.load offset=32
          call $free_if_nonzero_208
        end
        local.get 7
        i32.load offset=52
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=56
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.const 1
        i32.sub
        local.tee 0
        i32.store
        local.get 0
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      local.get 14
      i32.eqz
      br_if 0 (;@1;)
      local.get 14
      local.get 14
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 7
    i32.const 160
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12512
  ;; Public source: skgpu::ganesh::ClipStack::preApply(SkRect const&, GrAA) const | src/gpu/ganesh/ClipStack.cpp | match: exact
  ;; Initial table slot: 8008
  (func $fn_12512 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 v128 v128 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load8_u offset=528
    local.set 6
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 4
    i32.const 16
    i32.add
    local.tee 5
    local.get 2
    local.get 3
    local.get 6
    i32.or
    local.tee 3
    i32.const 1
    i32.and
    i32.const 0
    call $fn_1265
    local.get 4
    local.get 3
    i32.store8 offset=32
    local.get 4
    local.get 2
    v128.load align=4
    v128.const i32x4 0x3a83126f 0x3a83126f 0xba83126f 0xba83126f
    f32x4.add
    local.tee 7
    v128.store
    local.get 7
    f32x4.extract_lane 0
    local.get 7
    f32x4.extract_lane 2
    f32.lt
    local.get 7
    f32x4.extract_lane 1
    local.get 7
    f32x4.extract_lane 3
    f32.lt
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 4
      local.get 2
      v128.load align=4
      v128.store
    end
    block  ;; label = @1
      local.get 5
      local.get 5
      local.get 1
      i32.const 508
      i32.add
      call $fn_248
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.store
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 0
        i32.const 0
        i32.store8 offset=57
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=20 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=36 align=4
        local.get 0
        i32.const 0
        i32.store offset=52
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 4
            local.get 1
            i32.load offset=232
            local.tee 2
            local.get 2
            i32.load offset=16
            i32.add
            local.tee 2
            i32.load8_u offset=56
            local.tee 3
            local.get 3
            select
            local.get 3
            local.get 2
            i32.load offset=32
            select
            i32.const 255
            i32.and
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          i32.const 2
          i32.store
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=4 align=4
          local.get 0
          i32.const 0
          i32.store8 offset=57
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=20 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=36 align=4
          local.get 0
          i32.const 0
          i32.store offset=52
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 0
        i32.const 0
        i32.store8 offset=57
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=20 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=36 align=4
        local.get 0
        i32.const 0
        i32.store offset=52
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 4
            call $fn_6246
            i32.const 1
            i32.sub
            br_table 2 (;@2;) 1 (;@3;) 2 (;@2;) 0 (;@4;)
          end
          local.get 0
          i32.const 2
          i32.store
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=4 align=4
          local.get 0
          i32.const 0
          i32.store8 offset=57
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=20 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=36 align=4
          local.get 0
          i32.const 0
          i32.store offset=52
          br 2 (;@1;)
        end
        local.get 2
        i32.load offset=32
        local.set 1
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=20 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=36 align=4
        local.get 0
        i32.const 0
        i32.store offset=52
        local.get 0
        i32.const 0
        i32.store8 offset=57
        local.get 0
        local.get 1
        i32.eqz
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.tee 1
      local.get 1
      i32.load offset=16
      i32.add
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 4
            local.get 2
            i32.load8_u offset=56
            local.tee 3
            local.get 3
            select
            local.get 3
            local.get 2
            i32.load offset=32
            select
            i32.const 255
            i32.and
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 4
          local.get 1
          v128.load align=4
          v128.store offset=40 align=8
          local.get 1
          i32.load8_u offset=100
          local.set 1
          local.get 4
          i32.const 0
          i32.store offset=104
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=88 align=8
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=72 align=8
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=56 align=8
          local.get 4
          i32.const 56
          i32.add
          local.get 4
          i32.const 40
          i32.add
          call $fn_793
          if  ;; label = @4
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=88 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=72 align=8
            local.get 4
            i32.const 1
            i32.store offset=104
          end
          local.get 0
          i32.const 0
          i32.store
          local.get 4
          i32.load offset=104
          local.set 2
          local.get 4
          v128.load offset=88 align=8
          local.set 7
          local.get 4
          v128.load offset=72 align=8
          local.set 8
          local.get 4
          v128.load offset=56 align=8
          local.set 9
          local.get 0
          i32.const 1
          i32.store8 offset=57
          local.get 0
          local.get 1
          i32.store8 offset=56
          local.get 0
          local.get 9
          v128.store offset=4 align=4
          local.get 0
          local.get 8
          v128.store offset=20 align=4
          local.get 0
          local.get 7
          v128.store offset=36 align=4
          local.get 0
          local.get 2
          i32.store offset=52
          br 2 (;@1;)
        end
        local.get 1
        i32.load8_u offset=100
        local.set 2
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=48
        local.set 3
        local.get 1
        v128.load offset=32 align=4
        local.set 7
        local.get 1
        v128.load offset=16 align=4
        local.set 8
        local.get 1
        v128.load align=4
        local.set 9
        local.get 0
        i32.const 1
        i32.store8 offset=57
        local.get 0
        local.get 2
        i32.store8 offset=56
        local.get 0
        local.get 9
        v128.store offset=4 align=4
        local.get 0
        local.get 8
        v128.store offset=20 align=4
        local.get 0
        local.get 7
        v128.store offset=36 align=4
        local.get 0
        local.get 3
        i32.store offset=52
        br 1 (;@1;)
      end
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 0
      i32.const 0
      i32.store8 offset=57
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=40 align=4
    end
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 12513
  ;; Initial table slot: 8005
  (func $fn_12513 (type 0) (param i32)
    local.get 0
    call $fn_2765
    call $free)
  ;; Function 12514
  ;; Public source: portable::cmplt_imm_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 664
  (func $fn_12514 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    f32x4.lt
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
  ;; Function 12515
  ;; Public source: skgpu::ganesh::StencilClip::apply(GrAppliedHardClip*, SkIRect*) const | src/gpu/ganesh/StencilMaskHelper.cpp | match: exact
  ;; Initial table slot: 8002
  (func $fn_12515 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      i32.const 2
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      local.get 2
      call $fn_6251
      local.tee 2
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 0
      i32.load offset=56
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 1
      local.get 0
      i32.store offset=48
      i32.const 0
    end)
  ;; Function 12516
  ;; Public source: portable::mix_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 663
  (func $fn_12516 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=128
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load
    v128.bitselect
    v128.store
    local.get 12
    local.get 12
    v128.load offset=144
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=16
    v128.bitselect
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=160
    local.get 12
    v128.load offset=96
    local.get 12
    v128.load offset=32
    v128.bitselect
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=176
    local.get 12
    v128.load offset=112
    local.get 12
    v128.load offset=48
    v128.bitselect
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
  ;; Function 12517
  ;; Public source: skgpu::ganesh::StencilClip::preApply(SkRect const&, GrAA) const | src/gpu/ganesh/StencilMaskHelper.cpp | match: exact
  ;; Initial table slot: 8001
  (func $fn_12517 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=56
      if  ;; label = @2
        local.get 4
        i32.const 16
        i32.add
        local.tee 5
        local.get 2
        local.get 3
        i32.const 0
        call $fn_1265
        local.get 4
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=8
        local.get 0
        i32.const 0
        i32.const 2
        local.get 4
        i32.const 32
        i32.add
        local.get 5
        local.get 4
        call $fn_248
        select
        i32.store
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=20 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=36 align=4
        local.get 0
        i32.const 0
        i32.store offset=52
        local.get 0
        i32.const 0
        i32.store8 offset=57
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.const 4
      i32.add
      local.get 2
      local.get 3
      call $fn_6252
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12518
  ;; Public source: GrHardClip::apply(GrRecordingContext*, skgpu::ganesh::SurfaceDrawContext*, GrDrawOp*, GrAAType, GrAppliedClip*, SkRect*) const | src/gpu/ganesh/GrFixedClip.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7994
  (func $fn_12518 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 16
    i32.add
    local.tee 2
    local.get 6
    local.get 4
    i32.const 0
    i32.ne
    i32.const 0
    call $fn_1265
    local.get 0
    local.get 5
    local.get 2
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 5)
    local.get 1
    local.get 1
    v128.load offset=16
    f32x4.convert_i32x4_s
    v128.store
    local.get 6
    local.get 1
    call $fn_329
    drop
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12519
  ;; Initial table slot: 8000
  (func $fn_12519 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    v128.load offset=16 align=4
    v128.store align=4)
  ;; Function 12520
  ;; Public source: skgpu::ganesh::StencilClip::~StencilClip() | match: likely
  ;; Initial table slot: 7999
  (func $fn_12520 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 12521
  ;; Public source: skgpu::ganesh::StencilClip::~StencilClip() | src/gpu/ganesh/StencilMaskHelper.cpp | match: exact
  ;; Initial table slot: 7998
  (func $fn_12521 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 12522
  ;; Public source: GrFixedClip::~GrFixedClip() | match: likely
  ;; Initial table slot: 7992
  (func $fn_12522 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 12523
  ;; Public source: GrFixedClip::~GrFixedClip() | src/gpu/ganesh/GrFixedClip.cpp | match: exact
  ;; Initial table slot: 7991
  (func $fn_12523 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 12524
  ;; Public source: portable::mix_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 662
  (func $fn_12524 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=96
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load
    v128.bitselect
    v128.store
    local.get 12
    local.get 12
    v128.load offset=112
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load offset=16
    v128.bitselect
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=128
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=32
    v128.bitselect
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
  ;; Function 12525
  ;; Initial table slot: 7993
  (func $fn_12525 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    v128.load offset=12 align=4
    v128.store align=4)
  ;; Function 12526
  ;; Public source: std::__2::__function::__func<bool (anonymous namespace)::refs_atlas<GrFragmentProcessor>(GrFragmentProcessor const*, GrSurfaceProxy const*)::'lambda'(GrSurfaceProxy*, skgpu::Mipmapped), std::__2::allocator<bool (anonymous namespace)::refs_atlas<GrFragmentProcessor>(GrFragmentProcessor const*, GrSurfaceProxy const*)::'lambda'(GrSurfaceProxy*, skgpu::Mipmapped)>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone(std::__2::__function::__base<void (GrSurfaceProxy*, skgpu::Mipmapped)>*) const | src/gpu/ganesh/ops/AtlasPathRenderer.cpp | match: exact
  ;; Initial table slot: 7986
  (func $fn_12526 (type 2) (param i32 i32)
    local.get 1
    i32.const 1843788
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 12527
  ;; Public source: std::__2::__function::__func<bool (anonymous namespace)::refs_atlas<GrFragmentProcessor>(GrFragmentProcessor const*, GrSurfaceProxy const*)::'lambda'(GrSurfaceProxy*, skgpu::Mipmapped), std::__2::allocator<bool (anonymous namespace)::refs_atlas<GrFragmentProcessor>(GrFragmentProcessor const*, GrSurfaceProxy const*)::'lambda'(GrSurfaceProxy*, skgpu::Mipmapped)>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone() const | src/gpu/ganesh/ops/AtlasPathRenderer.cpp | match: exact
  ;; Initial table slot: 7985
  (func $fn_12527 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1843788
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 12528
  ;; Public source: portable::mix_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 661
  (func $fn_12528 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load
    v128.bitselect
    v128.store
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=16
    v128.bitselect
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
  ;; Function 12529
  ;; Public source: std::__2::__function::__func<bool (anonymous namespace)::refs_atlas<GrOp>(GrOp const*, GrSurfaceProxy const*)::'lambda'(GrSurfaceProxy*, skgpu::Mipmapped), std::__2::allocator<bool (anonymous namespace)::refs_atlas<GrOp>(GrOp const*, GrSurfaceProxy const*)::'lambda'(GrSurfaceProxy*, skgpu::Mipmapped)>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone(std::__2::__function::__base<void (GrSurfaceProxy*, skgpu::Mipmapped)>*) const | src/gpu/ganesh/ops/AtlasPathRenderer.cpp | match: exact
  ;; Initial table slot: 7980
  (func $fn_12529 (type 2) (param i32 i32)
    local.get 1
    i32.const 1843752
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 12530
  ;; Public source: std::__2::__function::__func<bool (anonymous namespace)::refs_atlas<GrOp>(GrOp const*, GrSurfaceProxy const*)::'lambda'(GrSurfaceProxy*, skgpu::Mipmapped), std::__2::allocator<bool (anonymous namespace)::refs_atlas<GrOp>(GrOp const*, GrSurfaceProxy const*)::'lambda'(GrSurfaceProxy*, skgpu::Mipmapped)>, void (GrSurfaceProxy*, skgpu::Mipmapped)>::__clone() const | src/gpu/ganesh/ops/AtlasPathRenderer.cpp | match: exact
  ;; Initial table slot: 7979
  (func $fn_12530 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1843752
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 12531
  ;; Public source: std::__2::__function::__func<skgpu::ganesh::AtlasPathRenderer::makeAtlasClipEffect(skgpu::ganesh::SurfaceDrawContext const*, GrOp const*, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, SkIRect const&, SkMatrix const&, SkPath const&)::$_0, std::__2::allocator<skgpu::ganesh::AtlasPathRenderer::makeAtlasClipEffect(skgpu::ganesh::SurfaceDrawContext const*, GrOp const*, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, SkIRect const&, SkMatrix const&, SkPath const&)::$_0>, bool (GrSurfaceProxy const*)>::operator()(GrSurfaceProxy const*&&) | src/gpu/ganesh/ops/AtlasPathRenderer.cpp | match: exact
  ;; Initial table slot: 7977
  (func $fn_12531 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 1
    i32.load
    local.set 4
    local.get 2
    i32.const 0
    i32.store8 offset=31
    block (result i32)  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.store offset=4
        local.get 2
        i32.const 1843752
        i32.store
        local.get 2
        local.get 2
        i32.store offset=16
        local.get 2
        local.get 2
        i32.const 31
        i32.add
        i32.store offset=8
        local.get 3
        local.get 2
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        block  ;; label = @3
          local.get 2
          local.get 2
          i32.load offset=16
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
          local.set 3
          local.get 1
          local.get 1
          i32.load
          local.get 3
          i32.add
          i32.load
          call_indirect (type 0)
        end
        i32.const 1
        local.get 2
        i32.load8_u offset=31
        i32.const 1
        i32.and
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      i32.load offset=8
      i32.load
      local.set 0
      local.get 2
      i32.const 0
      i32.store8 offset=31
      i32.const 0
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 4
      i32.store offset=4
      local.get 2
      i32.const 1843788
      i32.store
      local.get 2
      local.get 2
      i32.store offset=16
      local.get 2
      local.get 2
      i32.const 31
      i32.add
      i32.store offset=8
      local.get 0
      local.get 2
      call $fn_1615
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.load offset=16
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
      local.get 2
      i32.load8_u offset=31
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    i32.const 1
    i32.and)
  ;; Function 12532
  ;; Initial table slot: 7974
  (func $fn_12532 (type 2) (param i32 i32)
    local.get 1
    i32.const 1843716
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 12533
  ;; Initial table slot: 7973
  (func $fn_12533 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1843716
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 12534
  ;; Initial table slot: 7968
  (func $fn_12534 (type 41) (param i32 i64))
  ;; Function 12535
  ;; Initial table slot: 7966
  (func $fn_12535 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=52
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.sub
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const 56
        i32.mul
        local.tee 3
        i32.add
        local.set 1
        local.get 3
        i32.const 56
        i32.sub
        local.tee 3
        i32.const 56
        i32.div_u
        local.set 4
        local.get 3
        i32.const 168
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 224
          i32.sub
          local.set 7
          local.get 1
          i32.const 168
          i32.sub
          local.set 8
          local.get 1
          i32.const 112
          i32.sub
          local.set 9
          local.get 1
          i32.const 56
          i32.sub
          local.set 10
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          local.tee 11
          i32.const 268435452
          i32.and
          local.tee 5
          i32.const -56
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const -56
            i32.mul
            local.tee 4
            i32.add
            local.tee 12
            local.get 4
            local.get 8
            i32.add
            local.tee 13
            local.get 4
            local.get 9
            i32.add
            local.tee 14
            local.get 4
            local.get 10
            i32.add
            local.tee 4
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 56
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      call $free
    end
    local.get 0
    i32.load offset=36
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=32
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
    i32.load8_u offset=40
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=32
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 8
    i32.sub
    call $free)
  ;; Function 12536
  ;; Initial table slot: 7965
  (func $fn_12536 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=52
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.sub
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const 56
        i32.mul
        local.tee 3
        i32.add
        local.set 1
        local.get 3
        i32.const 56
        i32.sub
        local.tee 3
        i32.const 56
        i32.div_u
        local.set 4
        local.get 3
        i32.const 168
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 224
          i32.sub
          local.set 7
          local.get 1
          i32.const 168
          i32.sub
          local.set 8
          local.get 1
          i32.const 112
          i32.sub
          local.set 9
          local.get 1
          i32.const 56
          i32.sub
          local.set 10
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          local.tee 11
          i32.const 268435452
          i32.and
          local.tee 5
          i32.const -56
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const -56
            i32.mul
            local.tee 4
            i32.add
            local.tee 12
            local.get 4
            local.get 8
            i32.add
            local.tee 13
            local.get 4
            local.get 9
            i32.add
            local.tee 14
            local.get 4
            local.get 10
            i32.add
            local.tee 4
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 56
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      call $free
    end
    local.get 0
    i32.load offset=36
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=32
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
    i32.load8_u offset=40
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=32
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 8
    i32.sub)
  ;; Function 12537
  ;; Public source: skgpu::ganesh::AtlasPathRenderer::name() const | src/gpu/ganesh/ops/AtlasPathRenderer.cpp | match: exact
  ;; Initial table slot: 7959
  (func $fn_12537 (type 1) (param i32) (result i32)
    i32.const 40903)
  ;; Function 12538
  ;; Initial table slot: 7958
  (func $fn_12538 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=60
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=60
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.sub
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const 56
        i32.mul
        local.tee 3
        i32.add
        local.set 1
        local.get 3
        i32.const 56
        i32.sub
        local.tee 3
        i32.const 56
        i32.div_u
        local.set 4
        local.get 3
        i32.const 168
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 224
          i32.sub
          local.set 7
          local.get 1
          i32.const 168
          i32.sub
          local.set 8
          local.get 1
          i32.const 112
          i32.sub
          local.set 9
          local.get 1
          i32.const 56
          i32.sub
          local.set 10
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          local.tee 11
          i32.const 268435452
          i32.and
          local.tee 5
          i32.const -56
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const -56
            i32.mul
            local.tee 4
            i32.add
            local.tee 12
            local.get 4
            local.get 8
            i32.add
            local.tee 13
            local.get 4
            local.get 9
            i32.add
            local.tee 14
            local.get 4
            local.get 10
            i32.add
            local.tee 4
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 56
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      call $free
    end
    local.get 0
    i32.load offset=44
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=40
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
    i32.load8_u offset=48
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=40
      call $free_if_nonzero_208
    end
    local.get 0
    call $free)
  ;; Function 12539
  ;; Public source: portable::mix_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 660
  (func $fn_12539 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load
    v128.bitselect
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
  ;; Function 12540
  ;; Initial table slot: 7957
  (func $fn_12540 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=60
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=60
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.sub
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const 56
        i32.mul
        local.tee 3
        i32.add
        local.set 1
        local.get 3
        i32.const 56
        i32.sub
        local.tee 3
        i32.const 56
        i32.div_u
        local.set 4
        local.get 3
        i32.const 168
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 224
          i32.sub
          local.set 7
          local.get 1
          i32.const 168
          i32.sub
          local.set 8
          local.get 1
          i32.const 112
          i32.sub
          local.set 9
          local.get 1
          i32.const 56
          i32.sub
          local.set 10
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          local.tee 11
          i32.const 268435452
          i32.and
          local.tee 5
          i32.const -56
          i32.mul
          i32.add
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const -56
            i32.mul
            local.tee 4
            i32.add
            local.tee 12
            local.get 4
            local.get 8
            i32.add
            local.tee 13
            local.get 4
            local.get 9
            i32.add
            local.tee 14
            local.get 4
            local.get 10
            i32.add
            local.tee 4
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 56
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      call $free
    end
    local.get 0
    i32.load offset=44
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=40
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
    i32.load8_u offset=48
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=40
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 12541
  ;; Initial table slot: 7967
  (func $fn_12541 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 8
    i32.sub
    local.get 1
    call $fn_6258)
  ;; Function 12542
  ;; Initial table slot: 7961
  (func $fn_12542 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 100
    i32.add
    local.get 1
    i32.load offset=28
    local.tee 3
    local.get 3
    i32.const 56
    i32.add
    call $fn_263
    i32.const 1
    i32.eq
    local.get 3
    i32.load offset=72
    i32.eqz
    i32.and
    call $fn_584
    local.get 1
    i32.load offset=24
    local.get 2
    i32.const 32
    i32.add
    local.tee 3
    local.get 1
    i32.load offset=28
    call $fn_718
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=80 align=8
    local.get 2
    i32.const 80
    i32.add
    local.get 3
    call $fn_259
    drop
    local.get 3
    local.get 1
    i32.load offset=16
    local.tee 3
    local.get 3
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i64.load offset=80
            local.tee 12
            i32.wrap_i64
            f32.reinterpret_i32
            local.tee 15
            local.get 2
            i64.load offset=88
            local.tee 13
            i32.wrap_i64
            f32.reinterpret_i32
            local.tee 16
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 12
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.reinterpret_i32
            local.tee 17
            local.get 13
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.reinterpret_i32
            local.tee 18
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 15
            local.get 2
            i64.load offset=40
            local.tee 12
            i32.wrap_i64
            f32.convert_i32_s
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 17
            local.get 12
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 16
            local.get 2
            i64.load offset=32
            local.tee 12
            i32.wrap_i64
            f32.convert_i32_s
            f32.gt
            i32.eqz
            br_if 0 (;@4;)
            local.get 18
            local.get 12
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            f32.gt
            br_if 1 (;@3;)
          end
          local.get 2
          i32.load8_u offset=104
          i32.const 2
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=16
          local.get 1
          i32.load offset=4
          local.get 1
          i32.load offset=24
          call $fn_2774
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=24
        local.set 3
        local.get 1
        i32.load
        local.set 4
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 0
        local.get 4
        local.get 3
        local.get 2
        i32.const 100
        i32.add
        local.get 2
        i32.const 80
        i32.add
        local.get 2
        i32.const -64
        i32.sub
        local.get 2
        i32.const 60
        i32.add
        local.get 2
        i32.const 59
        i32.add
        local.get 2
        i32.const 32
        i32.add
        call $fn_6259
        drop
        block  ;; label = @3
          local.get 1
          i32.load offset=28
          local.tee 3
          i32.load8_u offset=4
          i32.const 1
          i32.shr_u
          local.get 3
          i32.load8_u offset=55
          local.get 3
          i32.load8_u offset=52
          i32.const 4
          i32.eq
          select
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=16
            local.tee 3
            if  ;; label = @5
              local.get 2
              i32.const 16
              i32.add
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 32
            i32.add
            local.get 1
            i32.load offset=12
            i32.load offset=8
            call $fn_486
            local.get 2
            i64.const 0
            i64.store offset=16
            local.get 2
            local.get 2
            i64.load offset=32 align=4
            i64.store offset=24
            br 1 (;@3;)
          end
          local.get 2
          local.get 2
          v128.load offset=64 align=4
          v128.store offset=16 align=8
        end
        local.get 1
        i32.load offset=12
        local.tee 6
        i32.load offset=4
        i32.load offset=8
        i32.load offset=120
        local.set 5
        local.get 2
        i32.const 32
        i32.add
        local.get 6
        i32.load offset=36
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        call $fn_1067
        local.get 2
        i32.load offset=32
        local.tee 3
        i32.const 4
        i32.add
        local.set 4
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.const 20
          i32.add
          call $fn_438
          drop
          local.get 4
          call $fn_280
          drop
          local.get 3
          call $free
        end
        local.get 0
        i32.load offset=44
        local.tee 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        local.set 7
        local.get 1
        i32.load offset=24
        local.set 3
        local.get 2
        i32.const 4
        i32.add
        local.get 0
        i32.load offset=40
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        i32.load
        i32.load offset=2028
        local.get 5
        call $fn_6264
        local.get 1
        i32.load offset=28
        local.tee 0
        i32.load8_u offset=55
        local.set 8
        local.get 0
        i32.load8_u offset=4
        local.set 9
        local.get 0
        i32.load8_u offset=52
        local.set 10
        i32.const 96
        call $allocate_or_abort_207
        local.set 0
        local.get 2
        local.get 2
        i32.load16_u offset=12
        i32.store16 offset=40
        local.get 2
        local.get 2
        i32.load offset=60
        local.tee 5
        i32.store offset=108
        local.get 2
        i64.load offset=4 align=4
        local.set 12
        local.get 2
        i32.const 0
        i32.store offset=4
        local.get 2
        local.get 12
        i64.store offset=32 align=4
        local.get 2
        local.get 5
        i32.store
        local.get 2
        i32.load8_u offset=59
        local.set 11
        block  ;; label = @3
          i32.const 1869700
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869700
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869696
          call $fn_445
          i32.store
          i32.const 1869700
          i32.const 257
          i32.store16 align=1
        end
        local.get 0
        i32.const 1869696
        i32.load
        i32.store16 offset=12
        local.get 0
        i64.const 0
        i64.store offset=4 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 0
        i32.const 0
        i32.store offset=32
        local.get 0
        i32.const 1837944
        i32.store
        local.get 0
        i32.const 1843508
        i32.store
        i32.const 0
        local.get 4
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.const 3
        i32.and
        local.tee 6
        i32.const 84
        i32.or
        local.get 4
        i32.load offset=8
        local.get 5
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 4
          i32.const 84
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 4
          i32.load offset=4
          local.tee 5
          i32.sub
          i32.const 3
          i32.and
          local.set 6
        end
        local.get 4
        local.get 5
        local.get 6
        i32.add
        local.tee 4
        i32.const 84
        i32.add
        i32.store offset=4
        local.get 2
        i32.load align=2
        local.set 5
        local.get 4
        local.get 2
        v128.load offset=16 align=4
        v128.store align=4
        local.get 4
        local.get 3
        f32.load
        f32.store offset=16
        local.get 4
        local.get 3
        f32.load offset=12
        f32.store offset=20
        local.get 4
        local.get 3
        f32.load offset=4
        f32.store offset=24
        local.get 4
        local.get 3
        f32.load offset=16
        f32.store offset=28
        local.get 4
        local.get 3
        f32.load offset=8
        f32.store offset=32
        local.get 4
        local.get 3
        f32.load offset=20
        f32.store offset=36
        local.get 7
        v128.load offset=16 align=4
        local.set 14
        local.get 4
        local.get 5
        i32.store offset=56
        local.get 4
        local.get 14
        v128.store offset=40 align=4
        local.get 2
        i32.const -64
        i32.sub
        v128.load align=4
        local.set 14
        local.get 4
        i32.const 0
        i32.store offset=80
        local.get 4
        local.get 11
        i32.store8 offset=76
        local.get 4
        local.get 14
        v128.store offset=60 align=4
        local.get 0
        local.get 4
        i32.const 80
        i32.add
        i32.store offset=40
        local.get 0
        local.get 4
        i32.store offset=36
        local.get 2
        i32.load offset=32
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.load16_u offset=40
        local.set 4
        local.get 0
        i32.const 0
        i32.store offset=76
        local.get 0
        i32.const 0
        i32.store offset=68
        local.get 0
        i64.const 1
        i64.store offset=60 align=4
        local.get 0
        i32.const 0
        i32.store8 offset=56
        local.get 0
        i32.const 3
        i32.const 0
        local.get 9
        i32.const 1
        i32.shr_u
        local.get 8
        local.get 10
        i32.const 4
        i32.eq
        select
        i32.const 1
        i32.and
        select
        i32.store offset=52
        local.get 0
        local.get 4
        i32.store16 offset=48
        local.get 0
        local.get 3
        i32.store offset=44
        local.get 0
        i32.const 80
        i32.add
        local.get 7
        call $fn_488
        drop
        local.get 2
        v128.load offset=16 align=4
        local.set 14
        local.get 0
        i32.const 1
        i32.store16 offset=14
        local.get 0
        local.get 14
        f32x4.convert_i32x4_s
        v128.store offset=20 align=4
        block  ;; label = @3
          local.get 2
          i32.load offset=32
          local.tee 3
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
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 3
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
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=16
        local.set 3
        local.get 1
        i32.load offset=12
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 3
        local.get 0
        local.get 2
        i32.const 32
        i32.add
        local.tee 1
        call $fn_454
        local.get 1
        local.get 2
        i32.load offset=48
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
        local.set 1
        local.get 0
        local.get 0
        i32.load
        local.get 1
        i32.add
        i32.load
        call_indirect (type 0)
      end
      local.get 2
      i32.const 100
      i32.add
      call $fn_217
      drop
      local.get 2
      i32.const 112
      i32.add
      global.set 0
      i32.const 1
      return
    end
    unreachable)
  ;; Function 12543
  ;; Public source: skgpu::ganesh::AtlasPathRenderer::onCanDrawPath(skgpu::ganesh::PathRenderer::CanDrawPathArgs const&) const | src/gpu/ganesh/ops/AtlasPathRenderer.cpp | match: exact
  ;; Initial table slot: 7962
  (func $fn_12543 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.const 56
      i32.add
      call $fn_263
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=72
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=28
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.load8_u offset=4
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 2
        local.get 2
        i32.const 56
        i32.add
        call $fn_263
        i32.const 1
        i32.eq
        local.get 2
        i32.load offset=72
        i32.eqz
        i32.and
        call $fn_1033
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=16
      i32.load offset=72
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.load offset=36
      local.tee 4
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 2
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 2
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 2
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
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.get 3
      local.get 1
      i32.load offset=16
      call $fn_718
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      call $fn_259
      drop
      local.get 3
      i64.load offset=24
      local.tee 6
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ceil
      local.get 3
      i64.load offset=16
      local.tee 7
      i32.wrap_i64
      f32.reinterpret_i32
      f32.floor
      f32.sub
      local.tee 8
      local.get 0
      f32.load offset=16
      local.tee 9
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      local.get 6
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ceil
      local.get 7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      f32.floor
      f32.sub
      local.tee 10
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      i32.const 2
      i32.const 0
      local.get 8
      local.get 10
      f32.mul
      f32.const 0x1p+14 (;=16384;)
      f32.const 0x1p+16 (;=65536;)
      local.get 1
      i32.load offset=28
      i32.const 2
      i32.eq
      select
      f32.le
      select
      local.set 5
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 12544
  ;; Public source: (anonymous namespace)::DrawAtlasPathShader::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: close
  ;; Initial table slot: 7956
  (func $fn_12544 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load offset=20
    local.tee 6
    call $fn_597
    local.get 1
    i32.load offset=16
    i32.load8_u offset=74
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load
      i32.const 100070
      i32.const 0
      call $fn_213
    end
    local.get 1
    i32.load
    i32.const 97199
    i32.const 0
    call $fn_213
    local.get 2
    i32.const 14
    i32.store8
    local.get 2
    i32.const 12
    i32.add
    i32.const 63817
    call $fn_382
    local.get 6
    i32.load8_u offset=44
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load
      i32.const 96882
      i32.const 0
      call $fn_213
      local.get 2
      i32.const 14
      i32.store8 offset=24
      local.get 2
      i32.const 36
      i32.add
      i32.const 63857
      call $fn_382
    end
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 5
    local.get 4
    local.get 1
    i32.load offset=28
    i32.store offset=16
    local.get 3
    local.get 5
    i32.add
    i32.const 100034
    local.get 4
    i32.const 16
    i32.add
    call $fn_213
    local.get 6
    i32.load offset=48
    local.set 5
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=92
    local.get 3
    i64.const 0
    i64.store offset=84 align=4
    local.get 3
    i32.const 14
    i32.store8 offset=80
    local.get 1
    i32.load offset=8
    i32.const 63836
    local.get 3
    i32.const 80
    i32.add
    i32.const 0
    call $fn_431
    local.get 0
    local.get 1
    i32.load offset=12
    local.tee 0
    i32.const 0
    i32.const 1
    i32.const 14
    i32.const 28779
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 76
    i32.add
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=24
    local.get 1
    i32.load
    local.get 2
    i32.load offset=12
    local.set 2
    local.get 3
    local.get 3
    i32.load offset=88
    i32.store offset=52
    local.get 3
    local.get 3
    i32.load offset=76
    i32.store offset=56
    local.get 3
    local.get 2
    i32.const 8
    i32.add
    i32.store offset=48
    i32.const 84241
    local.get 3
    i32.const 48
    i32.add
    call $fn_213
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=8
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=72
        local.get 3
        i64.const 0
        i64.store offset=64 align=4
        local.get 3
        i32.const 16
        i32.store8 offset=60
        local.get 1
        i32.load offset=8
        i32.const 37024
        local.get 3
        i32.const 60
        i32.add
        i32.const 1
        call $fn_431
        local.get 1
        i32.load
        local.get 3
        local.get 3
        i32.load offset=68
        i32.store offset=32
        local.get 3
        local.get 3
        i32.load offset=76
        i32.store offset=36
        i32.const 81076
        local.get 3
        i32.const 32
        i32.add
        call $fn_213
        local.get 1
        i32.load offset=4
        local.tee 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 2
        local.get 3
        local.get 3
        i32.load offset=92
        i32.store offset=16
        local.get 3
        local.get 3
        i32.load offset=72
        i32.store offset=20
        local.get 0
        local.get 2
        i32.add
        i32.const 115290
        local.get 3
        i32.const 16
        i32.add
        call $fn_213
        local.get 1
        i32.load offset=4
        local.tee 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.get 1
        i32.load offset=32
        i32.load
        i32.const 63836
        call $fn_940
        local.get 1
        i32.load offset=4
        local.tee 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 8016
        i32.const 0
        call $fn_213
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 115472
      i32.const 0
      call $fn_213
      local.get 1
      i32.load offset=4
      local.tee 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 1
      i32.load offset=32
      i32.load
      local.get 3
      i32.load offset=92
      call $fn_940
      local.get 1
      i32.load offset=4
      local.tee 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 86685
      i32.const 0
      call $fn_213
    end
    local.get 1
    i32.load offset=4
    local.tee 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 2
    local.get 5
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 1
    i32.load offset=28
    i32.store
    local.get 0
    local.get 2
    i32.add
    i32.const 97120
    i32.const 85754
    local.get 5
    i32.const 1
    i32.and
    select
    local.get 3
    call $fn_213
    local.get 3
    i32.const 96
    i32.add
    global.set 0
    local.get 1
    i32.load offset=4
    local.tee 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 2
    local.get 4
    local.get 1
    i32.load offset=24
    i32.store
    local.get 0
    local.get 2
    i32.add
    i32.const 84103
    local.get 4
    call $fn_213
    i32.const 3
    i32.const 1
    local.get 6
    i32.load8_u offset=44
    select
    local.tee 0
    local.get 6
    i32.load offset=284
    i32.ge_s
    if  ;; label = @1
      unreachable
    end
    local.get 1
    i32.load offset=8
    local.get 6
    i32.load offset=280
    local.get 0
    i32.const 4
    i32.shl
    i32.add
    local.tee 0
    i32.load8_u offset=8
    local.set 3
    local.get 4
    i32.const 44
    i32.add
    local.get 0
    i32.load
    call $fn_236
    local.set 0
    local.get 4
    i64.const 2
    i64.store offset=24 align=4
    local.get 4
    local.get 3
    i32.store8 offset=20
    local.get 4
    i32.const 32
    i32.add
    local.get 0
    call $fn_234
    local.set 3
    local.get 4
    i32.const 36
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    local.get 4
    i32.const 40
    i32.add
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 0
    call $fn_209
    drop
    local.get 4
    i32.const 20
    i32.add
    local.get 1
    i32.load offset=24
    i32.const 1
    call $fn_525
    local.get 5
    call $fn_209
    drop
    local.get 6
    call $fn_209
    drop
    local.get 3
    call $fn_209
    drop
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12545
  ;; Public source: (anonymous namespace)::DrawAtlasPathShader::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7955
  (func $fn_12545 (type 6) (param i32 i32 i32 i32)
    local.get 3
    i32.load offset=48
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    local.get 3
    i32.load
    call $fn_486
    local.get 1
    local.get 0
    i32.load offset=24
    f32.const 0x1p+0 (;=1;)
    local.get 2
    i32.load offset=8
    f32.convert_i32_s
    f32.div
    f32.const 0x1p+0 (;=1;)
    local.get 2
    i32.load offset=12
    f32.convert_i32_s
    f32.div
    local.get 1
    i32.load
    i32.load offset=32
    call_indirect (type 30)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12546
  ;; Public source: (anonymous namespace)::DrawAtlasPathShader::onTextureSampler(int) const | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7953
  (func $fn_12546 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 56
    i32.add)
  ;; Function 12547
  ;; Public source: (anonymous namespace)::DrawAtlasPathShader::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7952
  (func $fn_12547 (type 3) (param i32 i32) (result i32)
    i32.const 28
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i32.const -1
    i32.store offset=24
    local.get 0
    i32.const 1843616
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12548
  ;; Public source: portable::mix_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 659
  (func $fn_12548 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    i32.add
    local.tee 12
    local.get 13
    i32.load offset=4
    local.tee 15
    i32.add
    local.tee 13
    local.get 15
    i32.add
    local.set 14
    local.get 15
    i32.const 16
    i32.ne
    if  ;; label = @1
      local.get 15
      i32.const 4
      i32.shr_s
      i32.const 2147483646
      i32.and
      local.set 17
      loop  ;; label = @2
        local.get 12
        local.get 14
        v128.load
        local.get 13
        v128.load
        local.get 12
        v128.load
        v128.bitselect
        v128.store
        local.get 12
        local.get 14
        v128.load offset=16
        local.get 13
        v128.load offset=16
        local.get 12
        v128.load offset=16
        v128.bitselect
        v128.store offset=16
        local.get 14
        i32.const 32
        i32.add
        local.set 14
        local.get 13
        i32.const 32
        i32.add
        local.set 13
        local.get 12
        i32.const 32
        i32.add
        local.set 12
        local.get 16
        i32.const 2
        i32.add
        local.tee 16
        local.get 17
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 15
    i32.const 16
    i32.and
    if  ;; label = @1
      local.get 12
      local.get 14
      v128.load
      local.get 13
      v128.load
      local.get 12
      v128.load
      v128.bitselect
      v128.store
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
  ;; Function 12549
  ;; Public source: (anonymous namespace)::DrawAtlasPathShader::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7951
  (func $fn_12549 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load8_u offset=44
    local.set 3
    local.get 1
    i32.const 11
    i32.store offset=12
    local.get 1
    i32.const 36903
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 1
    local.get 3
    local.get 1
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load offset=48
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i32.load offset=8
    local.set 3
    local.get 0
    i32.const 10
    i32.store offset=12
    local.get 0
    i32.const 35637
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 0
    local.get 0
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 2
    local.get 3
    local.get 0
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12550
  ;; Public source: (anonymous namespace)::DrawAtlasPathShader::name() const | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7950
  (func $fn_12550 (type 1) (param i32) (result i32)
    i32.const 42013)
  ;; Function 12551
  ;; Public source: (anonymous namespace)::DrawAtlasPathShader::~DrawAtlasPathShader() | match: likely
  ;; Initial table slot: 7949
  (func $fn_12551 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1843568
    i32.store
    local.get 0
    i32.load8_u offset=288
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=280
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 72
    i32.add
    local.tee 1
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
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
    local.get 0
    call $fn_676)
  ;; Function 12552
  ;; Public source: (anonymous namespace)::DrawAtlasPathShader::~DrawAtlasPathShader() | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7948
  (func $fn_12552 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1843568
    i32.store
    local.get 0
    i32.load8_u offset=288
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=280
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 72
    i32.add
    local.tee 1
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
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
    local.get 0)
  ;; Function 12553
  ;; Public source: skgpu::ganesh::DrawAtlasPathOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7941
  (func $fn_12553 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=44
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.store8 offset=11
    local.get 1
    i32.load offset=16
    local.tee 3
    i32.eqz
    if  ;; label = @1
      call $fn_237
      unreachable
    end
    local.get 3
    local.get 2
    i32.const 12
    i32.add
    local.get 2
    i32.const 11
    i32.add
    local.get 3
    i32.load
    i32.load offset=24
    call_indirect (type 4)
    local.get 0
    i32.const 80
    i32.add
    local.get 1
    call $fn_596
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12554
  ;; Public source: skgpu::ganesh::DrawAtlasPathOp::name() const | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7940
  (func $fn_12554 (type 1) (param i32) (result i32)
    i32.const 46018)
  ;; Function 12555
  ;; Initial table slot: 7939
  (func $fn_12555 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 80
    i32.add
    call $fn_633
    block  ;; label = @1
      local.get 0
      i32.load offset=76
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
    local.get 0
    i32.load offset=68
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=44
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
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1837944
    i32.store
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
  ;; Function 12556
  ;; Initial table slot: 7938
  (func $fn_12556 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 80
    i32.add
    call $fn_633
    block  ;; label = @1
      local.get 0
      i32.load offset=76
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
    local.get 0
    i32.load offset=68
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=44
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
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1837944
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 12557
  ;; Initial table slot: 7945
  (func $fn_12557 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=64
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=132
      i32.load offset=16
      if  ;; label = @2
        local.get 0
        i32.load offset=76
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=216
      local.get 3
      local.get 0
      i32.const 20
      i32.add
      call $fn_481
      local.get 3
      i32.load offset=124
      i32.load8_u offset=64
      i32.const 32
      i32.and
      if  ;; label = @2
        local.get 1
        i32.load offset=196
        i32.load offset=16
        i32.const 8
        i32.add
        local.set 4
        local.get 1
        i32.load offset=216
        local.tee 3
        i32.load offset=24
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 3
          i32.load
          i32.load offset=28
          call_indirect (type 2)
        end
      end
      local.get 0
      i32.load offset=64
      local.tee 3
      i32.load offset=124
      local.set 4
      local.get 3
      i32.load offset=132
      local.set 5
      local.get 2
      local.get 0
      i32.load offset=44
      i32.store offset=12
      local.get 2
      i32.const 12
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 1
        i32.load offset=216
        local.tee 3
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 3
        local.get 5
        local.get 6
        local.get 4
        local.get 3
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        br_if 0 (;@2;)
        local.get 3
        i32.const 2
        i32.store offset=24
      end
      local.get 0
      i32.load offset=68
      local.set 4
      local.get 0
      i32.const 0
      i32.store offset=68
      local.get 0
      i32.load offset=76
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      i32.load offset=216
      local.get 2
      local.get 4
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 2
      local.get 3
      i32.const 140
      i32.add
      i32.const 0
      local.get 3
      select
      i32.store offset=4
      local.get 2
      i32.const 12
      i32.add
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 4
      i32.add
      i32.const 0
      call $fn_937
      local.get 2
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=8
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=12
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 1
      i32.load offset=216
      local.get 0
      i32.load offset=60
      local.get 0
      i32.load offset=72
      i32.const 4
      call $fn_2197
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12558
  ;; Initial table slot: 7944
  (func $fn_12558 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=64
        local.tee 2
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=204
        i32.load offset=8
        local.set 2
        local.get 1
        i32.load offset=196
        local.tee 3
        i32.load8_u offset=12
        local.set 5
        local.get 3
        i32.load offset=4
        local.set 3
        local.get 4
        i32.const 8
        i32.add
        local.tee 6
        local.get 1
        call $fn_1412
        local.get 0
        local.get 2
        local.get 1
        i32.const 8
        i32.add
        local.get 3
        local.get 5
        local.get 6
        local.get 1
        i32.load offset=196
        local.tee 2
        i32.const 20
        i32.add
        local.get 2
        i32.load offset=60
        local.get 2
        i32.load offset=64
        call $fn_6260
        local.get 4
        i32.load offset=60
        local.set 2
        local.get 4
        i32.const 0
        i32.store offset=60
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 4
          i32.load offset=36
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=40
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.const 1
          i32.sub
          local.tee 3
          i32.store
          local.get 3
          br_if 0 (;@3;)
          local.get 2
          call $free
        end
        local.get 0
        i32.load offset=64
        local.tee 2
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      i32.const 4
      i32.add
      local.get 2
      i32.load offset=132
      i32.load offset=36
      local.get 0
      i32.load offset=60
      local.get 0
      i32.const 68
      i32.add
      local.get 0
      i32.const 72
      i32.add
      local.get 1
      i32.load offset=4
      i32.load offset=12
      call_indirect (type 10)
      i32.store offset=8
      local.get 4
      i32.load offset=8
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=36
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 4
          i32.load offset=8
          local.tee 5
          i32.const 16
          i32.add
          local.tee 3
          i32.store offset=8
          local.get 5
          local.get 2
          v128.load align=4
          f32x4.convert_i32x4_s
          v128.store align=1
          local.get 0
          i32.load8_u offset=56
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            v128.load offset=16 align=1
            local.set 9
            local.get 3
            local.get 2
            i64.load offset=32 align=1
            i64.store offset=16 align=1
            local.get 3
            local.get 9
            v128.store align=1
            local.get 5
            i32.const 40
            i32.add
            local.set 3
          end
          local.get 4
          local.get 3
          i32.const 16
          i32.add
          i32.store offset=8
          local.get 3
          local.get 2
          v128.load offset=40 align=1
          v128.store align=1
          local.get 2
          i32.load8_u offset=76
          local.set 5
          local.get 2
          i32.load16_s offset=56
          local.set 3
          local.get 4
          local.get 4
          i32.load offset=8
          local.tee 6
          i32.const 4
          i32.add
          i32.store offset=8
          local.get 6
          local.get 3
          i32.const -1
          i32.xor
          local.get 3
          i32.const 1
          i32.add
          local.get 5
          select
          f32.convert_i32_s
          f32.store align=1
          local.get 2
          i32.load16_s offset=58
          local.set 3
          local.get 4
          local.get 4
          i32.load offset=8
          local.tee 5
          i32.const 4
          i32.add
          i32.store offset=8
          local.get 5
          local.get 3
          f32.convert_i32_s
          f32.store align=1
          local.get 2
          i32.load offset=60
          local.set 3
          local.get 4
          local.get 4
          i32.load offset=8
          local.tee 5
          i32.const 4
          i32.add
          i32.store offset=8
          local.get 5
          local.get 3
          f32.convert_i32_s
          f32.store align=1
          local.get 2
          i32.load offset=64
          local.set 3
          local.get 4
          local.get 4
          i32.load offset=8
          local.tee 5
          i32.const 4
          i32.add
          i32.store offset=8
          local.get 5
          local.get 3
          f32.convert_i32_s
          f32.store align=1
          local.get 0
          i32.load8_u offset=52
          i32.const 2
          i32.and
          if  ;; label = @4
            local.get 2
            i32.load offset=60
            local.set 3
            local.get 2
            i32.load offset=68
            local.set 5
            local.get 2
            i32.load offset=64
            local.set 6
            local.get 2
            i32.load offset=72
            local.set 7
            local.get 4
            local.get 4
            i32.load offset=8
            local.tee 8
            i32.const 8
            i32.add
            i32.store offset=8
            local.get 8
            local.get 5
            local.get 3
            i32.sub
            f32.convert_i32_s
            i32.reinterpret_f32
            i64.extend_i32_u
            local.get 7
            local.get 6
            i32.sub
            f32.convert_i32_s
            i32.reinterpret_f32
            i64.extend_i32_u
            i64.const 32
            i64.shl
            i64.or
            i64.store align=1
          end
          local.get 2
          i32.load offset=80
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load offset=204
      i32.load offset=8
      i32.load offset=12
      i32.load8_u offset=74
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          i32.const 1869680
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869680
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869680
          i32.const 257
          i32.store16 align=1
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1869692
              i32.atomic.load8_u
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            i32.const 1869692
            i32.const 0
            i32.const 1
            i32.atomic.rmw8.cmpxchg_u
            br_if 0 (;@4;)
            i32.const 1869672
            i64.const 0
            i64.store align=4
            i32.const 1869640
            i64.const 0
            i64.store align=4
            i32.const 1869636
            i32.const 1869640
            i32.store
            call $fn_514
            local.set 2
            i32.const 1869636
            i32.load
            local.tee 3
            i32.const 1869640
            i32.ne
            if  ;; label = @5
              local.get 3
              call $free_if_nonzero_208
            end
            i32.const 1869676
            i32.const 0
            i32.store
            i32.const 1869644
            local.get 2
            i32.store
            i32.const 1869636
            i32.const 1869640
            i32.store
            i32.const 1869640
            i32.const 1869644
            i32.const 4
            i32.const 0
            call $fn_250
            i32.store
            i32.const 1869692
            i32.const 2
            i32.atomic.store8
            br 1 (;@3;)
          end
          loop  ;; label = @4
            i32.const 1869692
            i32.atomic.load8_u
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          i32.const 1869688
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869688
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869684
          i32.const 1869636
          i32.store
          i32.const 1869688
          i32.const 257
          i32.store16 align=1
        end
        i32.const 0
        local.set 2
        local.get 4
        i32.const 8
        i32.add
        local.get 1
        i32.load offset=208
        i32.const 0
        i32.const 32
        i32.const 865328
        i32.const 1869684
        i32.load
        call $fn_1853
        local.get 4
        i32.load offset=8
        local.set 3
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.load offset=76
        local.set 1
        local.get 0
        local.get 3
        i32.store offset=76
        local.get 1
        if (result i32)  ;; label = @3
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            call $fn_241
          end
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
            call $fn_241
          end
          local.get 0
          i32.load offset=76
        else
          local.get 3
        end
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 2
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0
    local.get 2)
  ;; Function 12559
  ;; Public source: portable::mix_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 658
  (func $fn_12559 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=64
    local.tee 13
    local.get 12
    v128.load offset=128
    local.get 13
    f32x4.sub
    local.get 12
    v128.load
    f32x4.mul
    f32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=80
    local.tee 13
    local.get 12
    v128.load offset=144
    local.get 13
    f32x4.sub
    local.get 12
    v128.load offset=16
    f32x4.mul
    f32x4.add
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=96
    local.tee 13
    local.get 12
    v128.load offset=160
    local.get 13
    f32x4.sub
    local.get 12
    v128.load offset=32
    f32x4.mul
    f32x4.add
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=112
    local.tee 13
    local.get 12
    v128.load offset=176
    local.get 13
    f32x4.sub
    local.get 12
    v128.load offset=48
    f32x4.mul
    f32x4.add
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
  ;; Function 12560
  ;; Public source: skgpu::ganesh::DrawAtlasPathOp::onPrePrepare(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7943
  (func $fn_12560 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 2
    i32.load
    local.tee 7
    if (result i32)  ;; label = @1
      local.get 7
      local.get 7
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 7
    local.get 1
    i32.load offset=8
    i32.load offset=120
    local.set 9
    local.get 8
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 0
    local.get 9
    local.get 8
    i32.load offset=8
    local.get 2
    local.get 7
    i32.const 1
    i32.gt_s
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $fn_6260
    local.get 1
    local.get 0
    i32.load offset=64
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12561
  ;; Initial table slot: 7936
  (func $fn_12561 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 301
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12562
  ;; Public source: skgpu::ganesh::DrawAtlasPathOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7942
  (func $fn_12562 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.get 1
      i32.load offset=44
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.get 1
      i32.load offset=52
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 80
      i32.add
      local.get 1
      i32.const 80
      i32.add
      call $fn_1849
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.get 1
      i32.load offset=36
      i32.store
      local.get 0
      local.get 1
      i32.load offset=40
      i32.store offset=40
      local.get 0
      local.get 0
      i32.load offset=60
      local.get 1
      i32.load offset=60
      i32.add
      i32.store offset=60
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 12563
  ;; Public source: skgpu::ganesh::DrawAtlasPathOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/DrawAtlasPathOp.cpp | match: exact
  ;; Initial table slot: 7946
  (func $fn_12563 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.load offset=36
    local.tee 6
    v128.load offset=40 align=4
    v128.store offset=12 align=4
    local.get 5
    i32.const 3
    i32.const 1
    local.get 6
    f32.load offset=52
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    i32.store offset=8
    i32.const 1838316
    i32.load
    local.set 7
    local.get 5
    i32.const 28
    i32.add
    local.get 1
    i32.const 80
    i32.add
    local.get 5
    i32.const 8
    i32.add
    i32.const 1
    local.get 3
    local.get 2
    local.get 4
    local.get 6
    i32.const 40
    i32.add
    call $fn_1269
    local.get 1
    local.get 5
    i32.load8_u offset=28
    i32.const 1
    i32.and
    i32.store8 offset=56
    local.get 0
    local.get 5
    i32.load offset=28
    i32.store
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12564
  ;; Public source: GrModulateAtlasCoverageEffect::onMakeProgramImpl() const::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrModulateAtlasCoverageEffect.cpp | match: exact
  ;; Initial table slot: 7935
  (func $fn_12564 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.load offset=44
    local.tee 3
    i32.const 2
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=20
      local.set 3
      local.get 4
      local.get 2
      v128.load offset=48 align=4
      f32x4.convert_i32x4_s
      v128.store
      local.get 1
      local.get 3
      i32.const 1
      local.get 4
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
      local.get 2
      i32.load offset=44
      local.set 3
    end
    local.get 0
    i32.load offset=24
    local.set 0
    local.get 1
    i32.load
    i32.load offset=32
    local.set 2
    block  ;; label = @1
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 0
        f32.const -0x1p+0 (;=-1;)
        f32.const 0x1p+0 (;=1;)
        local.get 2
        call_indirect (type 30)
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      f32.const 0x1p+0 (;=1;)
      f32.const 0x0p+0 (;=0;)
      local.get 2
      call_indirect (type 30)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12565
  ;; Public source: GrModulateAtlasCoverageEffect::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrModulateAtlasCoverageEffect.cpp | match: close
  ;; Initial table slot: 7934
  (func $fn_12565 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=12
    local.tee 3
    i32.load offset=4
    local.set 4
    local.get 2
    local.get 2
    i32.const 80
    i32.add
    i32.store offset=88
    local.get 2
    i32.const 1837784
    i32.store offset=72
    local.get 2
    local.get 4
    i32.store offset=76
    local.get 2
    i32.const 0
    i32.store offset=100
    local.get 2
    i64.const 17179869184
    i64.store offset=92 align=4
    local.get 3
    i32.load offset=32
    local.set 4
    local.get 2
    i32.const 0
    i32.store8 offset=112
    local.get 2
    i32.const 0
    i32.store offset=108
    local.get 2
    local.get 4
    i32.store offset=104
    local.get 2
    i32.const 72
    i32.add
    local.tee 7
    local.get 3
    call $fn_800
    local.get 2
    i32.const 1843444
    i32.store offset=72
    local.get 2
    local.get 3
    i32.load offset=44
    i32.store offset=116
    local.get 2
    local.get 3
    v128.load offset=48 align=4
    v128.store offset=120 align=4
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 1
    i32.load
    local.set 3
    local.get 2
    i64.const 0
    i64.store offset=56
    local.get 2
    i64.const 0
    i64.store offset=136 align=4
    local.get 2
    i32.const 68
    i32.add
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 56
    i32.add
    call $fn_430
    block  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 5
      i32.load offset=300
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 5
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=84
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 90599
      call $fn_224
      local.get 2
      i32.load8_u offset=116
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 7
        i32.const 2
        i32.const 16
        i32.const 37054
        i32.const 1
        i32.const 0
        local.get 2
        i32.const 136
        i32.add
        local.get 4
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=20
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 5
        local.get 2
        local.get 2
        i32.load offset=136
        local.tee 6
        i32.store offset=48
        local.get 2
        local.get 6
        i32.store offset=52
        local.get 3
        local.get 5
        i32.add
        i32.const 115862
        local.get 2
        i32.const 48
        i32.add
        call $fn_213
      end
      local.get 3
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 24235
      i32.const 0
      call $fn_213
      local.get 2
      i32.const 15
      i32.store offset=140
      local.get 2
      i32.const 24525
      i32.store offset=136
      local.get 2
      local.get 2
      i64.load offset=136 align=4
      i64.store offset=40
      local.get 2
      i32.const -64
      i32.sub
      local.tee 5
      local.get 0
      i32.const 1
      i32.const 0
      i32.const 0
      local.get 1
      local.get 2
      i32.const 40
      i32.add
      call $fn_430
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 2
      local.get 2
      i32.load offset=64
      i32.const 8
      i32.add
      i32.store offset=32
      local.get 3
      i32.add
      i32.const 86634
      local.get 2
      i32.const 32
      i32.add
      call $fn_213
      local.get 3
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 23794
      i32.const 0
      call $fn_213
      local.get 0
      local.get 4
      local.get 2
      i32.const 72
      i32.add
      i32.const 2
      i32.const 21
      i32.const 29249
      i32.const 1
      i32.const 0
      local.get 2
      i32.const 136
      i32.add
      local.get 4
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      i32.store offset=24
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 2
      local.get 2
      i32.load offset=136
      local.tee 1
      i32.store offset=16
      local.get 2
      local.get 1
      i32.store offset=20
      local.get 3
      i32.add
      i32.const 81866
      local.get 2
      i32.const 16
      i32.add
      call $fn_213
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 2
      local.get 2
      i32.load offset=68
      i32.const 8
      i32.add
      i32.store
      local.get 3
      i32.add
      i32.const 85732
      local.get 2
      call $fn_213
      local.get 5
      call $fn_209
      drop
      local.get 2
      i32.const 68
      i32.add
      call $fn_209
      drop
      local.get 2
      i32.const 1837784
      i32.store offset=72
      local.get 2
      i32.load offset=92
      local.tee 1
      if  ;; label = @2
        local.get 2
        i32.load offset=88
        local.tee 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 0
          i32.load
          local.set 1
          local.get 0
          i32.const 0
          i32.store
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=4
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
      i32.load8_u offset=96
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=88
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 144
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12566
  ;; Public source: GrModulateAtlasCoverageEffect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrModulateAtlasCoverageEffect.cpp | match: exact
  ;; Initial table slot: 7932
  (func $fn_12566 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 2
    local.get 2
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 2
    local.get 4
    i32.store offset=4
    i32.const 0
    local.set 4
    local.get 2
    i32.const 0
    i32.store offset=28
    local.get 2
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 2
    i32.const 1837784
    i32.store
    local.get 1
    i32.load offset=32
    local.set 3
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i32.const 0
    i32.store offset=36
    local.get 2
    local.get 3
    i32.store offset=32
    local.get 2
    local.get 1
    call $fn_800
    local.get 2
    local.get 1
    i32.load offset=44
    local.tee 3
    i32.store offset=44
    local.get 2
    local.get 1
    v128.load offset=48 align=4
    v128.store offset=48 align=4
    block  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=44
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 2
      i32.load offset=48
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.get 2
      i32.load offset=52
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=56
      local.get 2
      i32.load offset=56
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      local.get 2
      i32.load offset=60
      i32.eq
      local.set 4
    end
    local.get 2
    i32.const 1837784
    i32.store
    local.get 2
    i32.load offset=20
    local.tee 0
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      local.tee 1
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 0
        local.get 1
        i32.const 0
        i32.store
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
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
    local.get 2
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 4)
  ;; Function 12567
  ;; Public source: GrModulateAtlasCoverageEffect::clone() const | src/gpu/ganesh/effects/GrModulateAtlasCoverageEffect.cpp | match: exact
  ;; Initial table slot: 7929
  (func $fn_12567 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 64
    call $fn_357
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 1
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 1
    i32.const 1837784
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 1
    i32.const 0
    i32.store8 offset=40
    local.get 1
    i32.const 0
    i32.store offset=36
    local.get 1
    local.get 2
    i32.store offset=32
    local.get 1
    local.get 0
    call $fn_800
    local.get 1
    i32.const 1843444
    i32.store
    local.get 1
    local.get 0
    i32.load offset=44
    i32.store offset=44
    local.get 1
    local.get 0
    v128.load offset=48 align=4
    v128.store offset=48 align=4
    local.get 1)
  ;; Function 12568
  ;; Public source: GrModulateAtlasCoverageEffect::name() const | src/gpu/ganesh/effects/GrModulateAtlasCoverageEffect.cpp | match: exact
  ;; Initial table slot: 7928
  (func $fn_12568 (type 1) (param i32) (result i32)
    i32.const 74964)
  ;; Function 12569
  ;; Public source: portable::mix_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 657
  (func $fn_12569 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=48
    local.tee 13
    local.get 12
    v128.load offset=96
    local.get 13
    f32x4.sub
    local.get 12
    v128.load
    f32x4.mul
    f32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=64
    local.tee 13
    local.get 12
    v128.load offset=112
    local.get 13
    f32x4.sub
    local.get 12
    v128.load offset=16
    f32x4.mul
    f32x4.add
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=80
    local.tee 13
    local.get 12
    v128.load offset=128
    local.get 13
    f32x4.sub
    local.get 12
    v128.load offset=32
    f32x4.mul
    f32x4.add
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
  ;; Function 12570
  ;; Public source: GrModulateAtlasCoverageEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrModulateAtlasCoverageEffect.cpp | match: exact
  ;; Initial table slot: 7930
  (func $fn_12570 (type 1) (param i32) (result i32)
    i32.const 28
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000001 0xffffffff 0xffffffff
    v128.store offset=12 align=4
    local.get 0
    i32.const 1843484
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0)
  ;; Function 12571
  ;; Public source: GrModulateAtlasCoverageEffect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrModulateAtlasCoverageEffect.cpp | match: exact
  ;; Initial table slot: 7931
  (func $fn_12571 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=44
    local.set 0
    local.get 1
    i32.const 7
    i32.store offset=12
    local.get 1
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 3
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.and
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12572
  ;; Initial table slot: 7924
  (func $fn_12572 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 2032
    i32.add
    local.tee 1
    call $fn_6261
    local.get 1
    call $fn_520
    local.get 0
    i32.load offset=2028
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=2028
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_2792
    call $free)
  ;; Function 12573
  ;; Initial table slot: 7923
  (func $fn_12573 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 2032
    i32.add
    local.tee 1
    call $fn_6261
    local.get 1
    call $fn_520
    local.get 0
    i32.load offset=2028
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=2028
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_2792)
  ;; Function 12574
  ;; Public source: skgpu::ganesh::AtlasRenderTask::onExecute(GrOpFlushState*) | src/gpu/ganesh/ops/AtlasRenderTask.cpp | match: exact
  ;; Initial table slot: 7926
  (func $fn_12574 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    call $fn_6403
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=1
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=24
        i32.load
        local.tee 4
        i32.load8_u offset=12
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 8
        i32.add
        local.get 4
        call $fn_486
        local.get 1
        i32.load offset=2028
        local.tee 5
        i32.load offset=28
        local.set 4
        local.get 5
        i32.load offset=32
        local.set 5
        local.get 3
        i64.const 0
        i64.store offset=16 align=4
        local.get 3
        i32.const -2147483647
        local.get 5
        local.get 5
        i32.const -2147483647
        i32.le_s
        select
        i32.store offset=28
        local.get 3
        i32.const -2147483647
        local.get 4
        local.get 4
        i32.const -2147483647
        i32.le_s
        select
        i32.store offset=24
        i32.const 0
        local.set 4
        local.get 1
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=204
        local.get 1
        i32.load offset=24
        i32.load
        i32.load offset=8
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=56
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.get 3
        i32.const 16
        i32.add
        call $fn_2836
        local.get 0
        i32.const 1
        i32.store8
      end
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12575
  ;; Initial table slot: 7925
  (func $fn_12575 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=8
    i32.load offset=120
    local.set 6
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      i32.load
      local.get 0
      i32.load offset=2028
      i64.load offset=28 align=4
      i64.store offset=120
      local.get 0
      i32.load offset=28
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      i32.load
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      i32.const 1
      i32.store8 offset=5
      local.get 0
      i32.load offset=28
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      i32.load
      i64.load offset=120
      local.set 10
      local.get 4
      i64.const 0
      i64.store offset=96
      local.get 4
      local.get 10
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=104
      local.get 4
      local.get 10
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.convert_i32_s
      f32.store offset=108
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=19
        i32.const 160
        i32.and
        if  ;; label = @3
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=80 align=8
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=8
          local.get 0
          i32.const 2
          local.get 4
          i32.const 16
          i32.add
          call $fn_2791
          local.get 0
          i32.const 0
          i32.store offset=132
          local.get 0
          local.get 1
          local.get 4
          i32.const 96
          i32.add
          i32.const 865092
          i32.const 865064
          call $fn_6262
          br 1 (;@2;)
        end
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=64 align=8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 0
        i32.const 1
        local.get 4
        call $fn_2791
        local.get 0
        i32.const 1
        i32.store offset=132
      end
      local.get 0
      i32.load offset=3168
      local.tee 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=3164
        local.set 7
        local.get 0
        i32.load offset=3160
        local.set 8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=8
        i32.const 865136
        v128.load align=4
        local.set 9
        local.get 4
        i32.const 1
        i32.store8 offset=44
        local.get 4
        local.get 9
        v128.store offset=48 align=4
        i32.const 128
        call $allocate_or_abort_207
        local.set 3
        block  ;; label = @3
          i32.const 1869624
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869624
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869620
          call $fn_445
          i32.store
          i32.const 1869624
          i32.const 257
          i32.store16 align=1
        end
        local.get 3
        i32.const 1869620
        i32.load
        i32.store16 offset=12
        local.get 3
        i64.const 0
        i64.store offset=4 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 3
        i32.const 0
        i32.store offset=32
        local.get 3
        i32.const 1837944
        i32.store
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000001 0x00000002
        local.get 7
        i32x4.replace_lane 0
        local.get 5
        i32x4.replace_lane 1
        v128.store offset=40 align=4
        local.get 3
        local.get 8
        i32.store offset=36
        local.get 3
        i32.const 1843004
        i32.store
        local.get 3
        local.get 4
        v128.load offset=48 align=4
        v128.store offset=56 align=4
        local.get 3
        i32.const 72
        i32.add
        local.get 4
        i32.const 32
        i32.add
        call $fn_488
        drop
        local.get 3
        i64.const 0
        i64.store offset=120 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=104 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=88 align=4
        local.get 3
        local.get 4
        v128.load offset=96
        v128.store offset=20 align=4
        local.get 3
        i32.const 0
        i32.store16 offset=14
        local.get 4
        i32.load offset=40
        local.set 5
        local.get 4
        i32.const 0
        i32.store offset=40
        local.get 5
        if  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=36
        local.set 5
        local.get 4
        i32.const 0
        i32.store offset=36
        local.get 5
        if  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        local.get 3
        local.get 6
        call $fn_3754
      end
      local.get 0
      i32.load offset=3180
      local.tee 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=3176
        local.set 7
        local.get 0
        i32.load offset=3172
        local.set 8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=8
        i32.const 865136
        v128.load align=4
        local.set 9
        local.get 4
        i32.const 1
        i32.store8 offset=44
        local.get 4
        local.get 9
        v128.store offset=48 align=4
        i32.const 128
        call $allocate_or_abort_207
        local.set 3
        block  ;; label = @3
          i32.const 1869624
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869624
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869620
          call $fn_445
          i32.store
          i32.const 1869624
          i32.const 257
          i32.store16 align=1
        end
        local.get 3
        i32.const 1869620
        i32.load
        i32.store16 offset=12
        local.get 3
        i64.const 0
        i64.store offset=4 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 3
        i32.const 0
        i32.store offset=32
        local.get 3
        i32.const 1837944
        i32.store
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000001 0x00000002
        local.get 7
        i32x4.replace_lane 0
        local.get 5
        i32x4.replace_lane 1
        v128.store offset=40 align=4
        local.get 3
        local.get 8
        i32.store offset=36
        local.get 3
        i32.const 1843004
        i32.store
        local.get 3
        local.get 4
        v128.load offset=48 align=4
        v128.store offset=56 align=4
        local.get 3
        i32.const 72
        i32.add
        local.get 4
        i32.const 32
        i32.add
        call $fn_488
        drop
        local.get 3
        i64.const 0
        i64.store offset=120 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=104 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=88 align=4
        local.get 3
        local.get 4
        v128.load offset=96
        v128.store offset=20 align=4
        local.get 3
        i32.const 0
        i32.store16 offset=14
        local.get 4
        i32.load offset=40
        local.set 5
        local.get 4
        i32.const 0
        i32.store offset=40
        local.get 5
        if  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=36
        local.set 5
        local.get 4
        i32.const 0
        i32.store offset=36
        local.get 5
        if  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        local.get 3
        local.get 6
        call $fn_3754
      end
      local.get 4
      local.get 4
      v128.load offset=96
      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
      f32x4.add
      v128.store offset=96
      local.get 0
      local.get 1
      local.get 4
      i32.const 96
      i32.add
      i32.const 865136
      i32.const 865108
      call $fn_6262
      local.get 0
      local.get 1
      local.get 2
      call $fn_6401
      drop
      local.get 4
      i32.const 112
      i32.add
      global.set 0
      i32.const 0
      return
    end
    unreachable)
  ;; Function 12576
  ;; Public source: portable::mix_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 656
  (func $fn_12576 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=32
    local.tee 13
    local.get 12
    v128.load offset=64
    local.get 13
    f32x4.sub
    local.get 12
    v128.load
    f32x4.mul
    f32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=48
    local.tee 13
    local.get 12
    v128.load offset=80
    local.get 13
    f32x4.sub
    local.get 12
    v128.load offset=16
    f32x4.mul
    f32x4.add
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
  ;; Function 12577
  ;; Initial table slot: 7922
  (func $fn_12577 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.load offset=584
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 4
        i32.const 36
        i32.add
        local.get 5
        i32.load offset=580
        local.tee 2
        local.get 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        call $fn_486
        local.get 3
        i32.load8_u offset=28
        local.set 2
        local.get 3
        i32.load8_u offset=29
        local.set 6
        local.get 3
        i32.load8_u offset=13
        local.set 7
        local.get 3
        i32.load offset=16
        local.set 8
        local.get 3
        i32.load8_u offset=12
        local.set 9
        local.get 3
        i32.load offset=24
        local.set 10
        local.get 3
        i32.load offset=20
        local.set 11
        local.get 4
        local.get 3
        i64.load offset=32 align=4
        local.tee 12
        i64.store offset=24
        local.get 4
        local.get 4
        i64.load offset=36 align=4
        i64.store offset=16
        local.get 4
        local.get 12
        i64.store offset=8
        local.get 4
        i32.const 44
        i32.add
        local.get 1
        local.get 4
        i32.const 16
        i32.add
        local.get 11
        local.get 10
        local.get 9
        local.get 8
        local.get 7
        local.get 6
        local.get 2
        local.get 4
        i32.const 8
        i32.add
        call $fn_3856
        local.get 4
        i32.load offset=44
        local.set 1
        i32.const 0
        local.set 3
        local.get 4
        i32.const 0
        i32.store offset=44
        local.get 5
        i32.load offset=584
        local.set 2
        local.get 5
        local.get 1
        i32.store offset=584
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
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
          i32.eq
          if  ;; label = @4
            local.get 1
            call $fn_241
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=44
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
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
            br_if 0 (;@4;)
            local.get 1
            call $fn_241
          end
          local.get 5
          i32.load offset=584
          local.set 1
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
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
      local.get 1
      local.set 3
    end
    local.get 4
    local.get 3
    i32.store offset=44
    local.get 0
    local.get 4
    i32.const 44
    i32.add
    call $fn_2739
    block  ;; label = @1
      local.get 4
      i32.load offset=44
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 0
      call $fn_241
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12578
  ;; Initial table slot: 7919
  (func $fn_12578 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1843344
    i32.store)
  ;; Function 12579
  ;; Initial table slot: 7918
  (func $fn_12579 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1843344
    i32.store
    local.get 1)
  ;; Function 12580
  ;; Initial table slot: 7913
  (func $fn_12580 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 153
    i32.sub)
  ;; Function 12581
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<skgpu::RectanizerSkyline* SkArenaAlloc::make<skgpu::RectanizerSkyline, int&, int&>(int&, int&)::'lambda'(void*)>(skgpu::RectanizerSkyline&&)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/GrDynamicAtlas.cpp | match: exact
  ;; Initial table slot: 7912
  (func $fn_12581 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 25
    i32.sub
    call $fn_264
    drop
    local.get 0
    i32.const 37
    i32.sub)
  ;; Function 12582
  ;; Initial table slot: 7915
  (func $fn_12582 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1843328
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=584
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=580
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 548
    i32.add
    call $fn_280
    drop
    local.get 0
    call $free)
  ;; Function 12583
  ;; Initial table slot: 7914
  (func $fn_12583 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1843328
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=584
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=580
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 548
    i32.add
    call $fn_280
    drop
    local.get 0)
  ;; Function 12584
  ;; Public source: portable::mix_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 655
  (func $fn_12584 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=16
    local.tee 13
    local.get 12
    v128.load offset=32
    local.get 13
    f32x4.sub
    local.get 12
    v128.load
    f32x4.mul
    f32x4.add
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
  ;; Function 12585
  ;; Public source: skgpu::RectanizerPow2::percentFull() const | src/gpu/RectanizerPow2.cpp | match: exact
  ;; Initial table slot: 7911
  (func $fn_12585 (type 24) (param i32) (result f32)
    local.get 0
    i32.load offset=144
    f32.convert_i32_s
    local.get 0
    i32.load offset=4
    f32.convert_i32_s
    local.get 0
    i32.load offset=8
    f32.convert_i32_s
    f32.mul
    f32.div)
  ;; Function 12586
  ;; Initial table slot: 7909
  (func $fn_12586 (type 0) (param i32)
    local.get 0
    i32.const 12
    i32.add
    i32.const 0
    i32.const 136
    memory.fill)
  ;; Function 12587
  ;; Public source: skgpu::RectanizerPow2::addRect(int, int, SkIPoint16*) | src/gpu/RectanizerPow2.cpp | match: exact
  ;; Initial table slot: 7910
  (func $fn_12587 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 6
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 5
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.const 32
        i32.const 2
        i32.const 1
        i32.const 32
        local.get 2
        i32.const 1
        i32.sub
        i32.clz
        i32.sub
        i32.shl
        local.get 2
        i32.const 2
        i32.lt_s
        select
        local.tee 7
        i32.const 1
        i32.sub
        i32.clz
        i32.sub
        i32.const 3
        i32.shl
        i32.add
        local.tee 4
        i32.load offset=16
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 0
          i32.load offset=140
          local.tee 5
          local.get 7
          i32.add
          local.tee 6
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 7
          i32.store offset=16
          local.get 4
          local.get 5
          i32.store16 offset=14
          local.get 4
          i32.const 0
          i32.store16 offset=12
          local.get 0
          local.get 6
          i32.store offset=140
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.load16_s offset=12
        i32.add
        local.get 6
        i32.le_s
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        i32.load offset=140
        local.tee 5
        local.get 7
        i32.add
        local.tee 6
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 7
        i32.store offset=16
        local.get 4
        local.get 5
        i32.store16 offset=14
        local.get 4
        i32.const 0
        i32.store16 offset=12
        local.get 0
        local.get 6
        i32.store offset=140
      end
      local.get 3
      local.get 4
      i32.load offset=12
      i32.store align=2
      local.get 4
      local.get 4
      i32.load16_u offset=12
      local.get 1
      i32.add
      i32.store16 offset=12
      local.get 0
      local.get 0
      i32.load offset=144
      local.get 1
      local.get 2
      i32.mul
      i32.add
      i32.store offset=144
      i32.const 1
      local.set 8
    end
    local.get 8)
  ;; Function 12588
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<skgpu::ganesh::PathTessellator::PathDrawList* SkArenaAlloc::make<skgpu::ganesh::PathTessellator::PathDrawList, SkMatrix const&, SkPath const&, SkRGBA4f<(SkAlphaType)2> const&>(SkMatrix const&, SkPath const&, SkRGBA4f<(SkAlphaType)2> const&)::'lambda'(void*)>(skgpu::ganesh::PathTessellator::PathDrawList&&)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/ops/TessellationPathRenderer.cpp | match: exact
  ;; Initial table slot: 7900
  (func $fn_12588 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 33
    i32.sub
    call $fn_217
    drop
    local.get 0
    i32.const 73
    i32.sub)
  ;; Function 12589
  ;; Public source: skgpu::ganesh::TessellationPathRenderer::name() const | src/gpu/ganesh/ops/TessellationPathRenderer.cpp | match: exact
  ;; Initial table slot: 7902
  (func $fn_12589 (type 1) (param i32) (result i32)
    i32.const 48087)
  ;; Function 12590
  ;; Initial table slot: 7906
  (func $fn_12590 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load8_u offset=24
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=80 align=8
    local.get 1
    i32.load offset=16
    local.get 0
    i32.const 32
    i32.add
    local.tee 2
    local.get 1
    i32.load offset=20
    call $fn_718
    local.get 0
    i32.const 80
    i32.add
    local.get 2
    call $fn_259
    drop
    local.get 0
    i32.const 72
    i32.add
    local.tee 4
    local.get 1
    i32.load offset=20
    local.tee 3
    local.get 3
    i32.const 56
    i32.add
    call $fn_263
    i32.const 1
    i32.eq
    local.get 3
    i32.load offset=72
    i32.eqz
    i32.and
    call $fn_584
    local.get 0
    i32.const 88
    i32.add
    v128.load64_zero
    local.get 0
    v128.load64_zero offset=80
    f32x4.sub
    local.tee 7
    local.get 7
    f32x4.mul
    local.tee 7
    f32x4.extract_lane 0
    local.get 7
    f32x4.extract_lane 1
    f32.add
    f32.const 0x1.2p+5 (;=36;)
    f32.mul
    f32.const 0x1p+40 (;=1.09951e+12;)
    f32.gt
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=12
      v128.load align=4
      f32x4.convert_i32x4_s
      v128.store offset=32
      local.get 0
      i32.const 8
      i32.add
      local.tee 3
      local.get 4
      local.get 1
      i32.load offset=16
      local.get 2
      call $fn_6303
      local.get 4
      local.get 3
      call $fn_533
      local.get 3
      call $fn_217
      drop
    end
    i32.const 1
    i32.shl
    i32.const 2
    i32.and
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.const 72
      i32.add
      call $fn_1134
      if  ;; label = @2
        local.get 0
        i64.const 0
        i64.store offset=36 align=4
        local.get 0
        i32.const 0
        i32.store8 offset=44
        local.get 0
        i32.const 1845624
        i32.store offset=32
        local.get 0
        i32.const 865048
        v128.load align=4
        v128.store offset=48 align=4
        local.get 0
        i32.const 8
        i32.add
        local.get 1
        i32.load offset=4
        i32.load offset=36
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        call $fn_1067
        local.get 0
        i32.load offset=8
        local.tee 2
        i32.const 4
        i32.add
        local.set 3
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.const 20
          i32.add
          call $fn_438
          drop
          local.get 3
          call $fn_280
          drop
          local.get 2
          call $free
        end
        local.get 1
        i32.load offset=16
        local.set 2
        i32.const 124
        call $allocate_or_abort_207
        local.get 3
        local.get 4
        i32.const 865020
        local.get 2
        local.get 0
        i32.const 72
        i32.add
        local.get 0
        i32.const 32
        i32.add
        local.get 0
        i32.const 80
        i32.add
        call $fn_6267
        local.set 2
        local.get 1
        i32.load offset=8
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=24
        local.get 6
        local.get 1
        local.get 2
        local.get 0
        i32.const 8
        i32.add
        local.tee 2
        call $fn_454
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=24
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
          local.set 2
          local.get 1
          local.get 1
          i32.load
          local.get 2
          i32.add
          i32.load
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=40
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=40
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=36
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=36
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 32
      i32.add
      local.get 1
      i32.load offset=4
      i32.load offset=36
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      call $fn_1067
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 4
      i32.add
      local.set 3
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
        i32.const 20
        i32.add
        call $fn_438
        drop
        local.get 3
        call $fn_280
        drop
        local.get 2
        call $free
      end
      local.get 1
      i32.load offset=16
      local.set 2
      local.get 1
      i32.load offset=12
      local.set 5
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
      local.get 0
      i32.const 865048
      v128.load align=4
      v128.store offset=48 align=8
      local.get 0
      i32.const 1
      i32.store8 offset=44
      local.get 3
      i32.const 1
      local.get 4
      local.get 0
      i32.const 80
      i32.add
      local.get 5
      local.get 2
      local.get 0
      i32.const 72
      i32.add
      local.get 0
      i32.const 32
      i32.add
      call $fn_6266
      local.set 4
      local.get 0
      i32.load offset=40
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=36
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=36
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 1
      i32.load offset=8
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 6
      local.get 1
      local.get 4
      local.get 0
      i32.const 32
      i32.add
      local.tee 2
      call $fn_454
      local.get 2
      local.get 0
      i32.load offset=48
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
      local.set 2
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.const 72
    i32.add
    call $fn_217
    drop
    local.get 0
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12591
  ;; Initial table slot: 7904
  (func $fn_12591 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 8
    local.get 0
    i32.const 56
    i32.add
    local.tee 5
    local.get 1
    i32.load offset=28
    local.tee 2
    local.get 2
    i32.const 56
    i32.add
    call $fn_263
    i32.const 1
    i32.eq
    local.get 2
    i32.load offset=72
    i32.eqz
    i32.and
    call $fn_584
    local.get 1
    i32.load offset=24
    local.get 1
    i32.load offset=28
    local.tee 2
    local.get 1
    i32.load offset=20
    local.get 2
    i32.const 56
    i32.add
    local.get 5
    call $fn_6268
    drop
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=28
        local.tee 2
        i32.const 56
        i32.add
        call $fn_263
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load offset=72
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=28
        local.get 1
        i32.load offset=4
        local.set 5
        local.get 1
        i32.load offset=24
        local.set 2
        i32.const 172
        call $allocate_or_abort_207
        local.set 3
        local.get 1
        i32.load offset=32
        local.set 6
        i32.const 56
        i32.add
        local.set 7
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        block  ;; label = @3
          i32.const 1869260
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1869260
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1869256
          call $fn_445
          i32.store
          i32.const 1869260
          i32.const 257
          i32.store16 align=1
        end
        local.get 3
        i32.const 1869256
        i32.load
        i32.store16 offset=12
        local.get 3
        i64.const 0
        i64.store offset=4 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 3
        i32.const 0
        i32.store offset=32
        local.get 3
        i32.const 1837944
        i32.store
        local.get 3
        local.get 6
        i32.store offset=36
        local.get 3
        i32.const 1842452
        i32.store
        local.get 3
        local.get 2
        i64.load align=4
        i64.store offset=40 align=4
        local.get 3
        local.get 2
        v128.load offset=8 align=4
        v128.store offset=48 align=4
        local.get 3
        i32.const -64
        i32.sub
        local.get 2
        v128.load offset=24 align=4
        v128.store align=4
        local.get 3
        i32.const 0
        i32.store offset=80
        local.get 0
        i32.load offset=56
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 6
        i32.store offset=84
        local.get 3
        local.get 0
        i32.load16_u offset=60
        i32.store16 offset=88
        local.get 3
        local.get 7
        v128.load align=4
        v128.store offset=92 align=4
        local.get 5
        v128.load offset=16 align=4
        local.set 10
        local.get 3
        local.get 3
        i32.const 124
        i32.add
        i32.store offset=128
        local.get 3
        i32.const 0
        i32.store offset=124
        local.get 3
        local.get 10
        v128.store offset=108 align=4
        local.get 4
        local.get 0
        i32.load offset=56
        i64.load offset=52 align=4
        i64.store align=4
        local.get 3
        local.get 4
        i32.load offset=4
        i32.store offset=132
        local.get 3
        i32.const 136
        i32.add
        local.get 5
        call $fn_488
        drop
        local.get 3
        i64.const 0
        i64.store offset=164 align=4
        local.get 3
        i32.const 0
        i32.store offset=156
        local.get 3
        i32.const 92
        i32.add
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            f32.load offset=108
            local.tee 9
            f32.const 0x0p+0 (;=0;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            f32.const 0x1p+0 (;=1;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            f32.load offset=112
            local.tee 9
            f32.const 0x0p+0 (;=0;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            f32.const 0x1p+0 (;=1;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            f32.load offset=116
            local.tee 9
            f32.const 0x0p+0 (;=0;)
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            f32.const 0x1p+0 (;=1;)
            f32.le
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load offset=80
          i32.const 64
          i32.or
          i32.store offset=80
        end
        local.get 4
        local.get 0
        i32.load offset=56
        v128.load offset=60 align=4
        v128.store align=8
        local.get 5
        call $fn_263
        if  ;; label = @3
          local.get 7
          call $fn_3560
          local.set 9
          local.get 4
          local.get 4
          f32.load
          local.get 9
          f32.sub
          f32.store
          local.get 4
          local.get 4
          f32.load offset=4
          local.get 9
          f32.sub
          f32.store offset=4
          local.get 4
          local.get 9
          local.get 4
          f32.load offset=8
          f32.add
          f32.store offset=8
          local.get 4
          local.get 9
          local.get 4
          f32.load offset=12
          f32.add
          f32.store offset=12
        end
        local.get 2
        local.get 4
        local.get 4
        call $fn_259
        drop
        local.get 5
        call $fn_263
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.load offset=12
          local.tee 2
          i32.const 16
          i32.shr_u
          i32.const 255
          i32.and
          local.get 7
          f32.load offset=8
          local.get 2
          i32.const 65535
          i32.and
          call $fn_5774
          local.set 9
          local.get 4
          local.get 4
          f32.load
          local.get 9
          f32.sub
          f32.store
          local.get 4
          local.get 4
          f32.load offset=4
          local.get 9
          f32.sub
          f32.store offset=4
          local.get 4
          local.get 9
          local.get 4
          f32.load offset=8
          f32.add
          f32.store offset=8
          local.get 4
          local.get 9
          local.get 4
          f32.load offset=12
          f32.add
          f32.store offset=12
        end
        local.get 3
        local.get 4
        v128.load align=8
        v128.store offset=20 align=4
        local.get 3
        i32.const 0
        i32.store16 offset=14
        local.get 4
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        i32.load offset=16
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 8
        local.get 1
        local.get 3
        local.get 0
        i32.const 32
        i32.add
        local.tee 2
        call $fn_454
        local.get 2
        local.get 0
        i32.load offset=48
        local.tee 1
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          i32.const 20
        end
        local.set 2
        local.get 1
        local.get 1
        i32.load
        local.get 2
        i32.add
        i32.load
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=24
      local.get 0
      i32.const 32
      i32.add
      local.tee 5
      local.get 1
      i32.load offset=28
      call $fn_718
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 0
      i32.const 16
      i32.add
      local.get 5
      call $fn_259
      drop
      block  ;; label = @2
        local.get 0
        f32.load offset=16
        local.get 0
        f32.load offset=24
        f32.lt
        if  ;; label = @3
          local.get 0
          f32.load offset=20
          local.get 0
          f32.load offset=28
          f32.lt
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=60
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load offset=4
        local.get 1
        i32.load offset=24
        call $fn_2774
        br 1 (;@1;)
      end
      local.get 0
      i32.const 56
      i32.add
      call $fn_1134
      local.set 5
      local.get 0
      i32.load8_u offset=60
      i32.const 2
      i32.and
      local.set 2
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        i32.const 32
        i32.add
        local.get 1
        i32.load offset=12
        i32.load offset=36
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        call $fn_1067
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.const 4
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.const 20
          i32.add
          call $fn_438
          drop
          local.get 5
          call $fn_280
          drop
          local.get 2
          call $free
        end
        local.get 1
        i32.load offset=4
        local.set 2
        local.get 1
        i32.load offset=24
        local.set 3
        i32.const 124
        call $allocate_or_abort_207
        local.get 5
        local.get 1
        i32.load offset=32
        local.get 1
        i32.load offset=8
        local.get 3
        local.get 0
        i32.const 56
        i32.add
        local.get 2
        local.get 0
        i32.const 16
        i32.add
        call $fn_6267
        local.set 2
        local.get 1
        i32.load offset=16
        local.set 1
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 8
        local.get 1
        local.get 2
        local.get 0
        i32.const 32
        i32.add
        local.tee 2
        call $fn_454
        local.get 2
        local.get 0
        i32.load offset=48
        local.tee 1
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          i32.const 20
        end
        local.set 2
        local.get 1
        local.get 1
        i32.load
        local.get 2
        i32.add
        i32.load
        call_indirect (type 0)
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 0
          i32.const 32
          i32.add
          local.get 1
          i32.load offset=12
          i32.load offset=8
          call $fn_486
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          local.get 0
          i32.load offset=36
          f32.convert_i32_s
          f32.store offset=12
          local.get 0
          local.get 0
          i32.load offset=32
          f32.convert_i32_s
          f32.store offset=8
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        v128.load offset=16 align=8
        v128.store align=8
      end
      local.get 0
      i32.const 32
      i32.add
      local.get 1
      i32.load offset=12
      i32.load offset=36
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      call $fn_1067
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 4
      i32.add
      local.set 5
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
        i32.const 20
        i32.add
        call $fn_438
        drop
        local.get 5
        call $fn_280
        drop
        local.get 2
        call $free
      end
      local.get 5
      i32.const 0
      local.get 1
      i32.load offset=32
      local.get 0
      local.get 1
      i32.load offset=20
      local.get 1
      i32.load offset=24
      local.get 0
      i32.const 56
      i32.add
      local.get 1
      i32.load offset=4
      call $fn_6266
      local.set 2
      local.get 1
      i32.load offset=16
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 8
      local.get 1
      local.get 2
      local.get 0
      i32.const 32
      i32.add
      local.tee 2
      call $fn_454
      local.get 2
      local.get 0
      i32.load offset=48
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
      local.set 2
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.const 56
    i32.add
    call $fn_217
    drop
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    i32.const 1)
  ;; Function 12592
  ;; Public source: portable::mix_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 654
  (func $fn_12592 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    i32.add
    local.tee 12
    local.get 13
    i32.load offset=4
    local.tee 15
    i32.add
    local.tee 13
    local.get 15
    i32.add
    local.set 14
    local.get 15
    i32.const 16
    i32.ne
    if  ;; label = @1
      local.get 15
      i32.const 4
      i32.shr_s
      i32.const 2147483646
      i32.and
      local.set 17
      loop  ;; label = @2
        local.get 12
        local.get 13
        v128.load
        local.tee 18
        local.get 14
        v128.load
        local.get 18
        f32x4.sub
        local.get 12
        v128.load
        f32x4.mul
        f32x4.add
        v128.store
        local.get 12
        local.get 13
        v128.load offset=16
        local.tee 18
        local.get 14
        v128.load offset=16
        local.get 18
        f32x4.sub
        local.get 12
        v128.load offset=16
        f32x4.mul
        f32x4.add
        v128.store offset=16
        local.get 14
        i32.const 32
        i32.add
        local.set 14
        local.get 13
        i32.const 32
        i32.add
        local.set 13
        local.get 12
        i32.const 32
        i32.add
        local.set 12
        local.get 16
        i32.const 2
        i32.add
        local.tee 16
        local.get 17
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 15
    i32.const 16
    i32.and
    if  ;; label = @1
      local.get 12
      local.get 13
      v128.load
      local.tee 18
      local.get 14
      v128.load
      local.get 18
      f32x4.sub
      local.get 12
      v128.load
      f32x4.mul
      f32x4.add
      v128.store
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
  ;; Function 12593
  ;; Public source: skgpu::ganesh::TessellationPathRenderer::onCanDrawPath(skgpu::ganesh::PathRenderer::CanDrawPathArgs const&) const | src/gpu/ganesh/ops/TessellationPathRenderer.cpp | match: exact
  ;; Initial table slot: 7905
  (func $fn_12593 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=28
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.tee 0
      i32.load offset=72
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.load offset=36
      local.tee 3
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 2
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 2
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 2
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 3
        i32.store offset=36
      end
      local.get 3
      i32.const 8
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 56
      i32.add
      local.tee 2
      call $fn_263
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.get 1
      i32.load
      call $fn_3780
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        call $fn_263
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load8_u offset=55
        local.get 0
        i32.load8_u offset=52
        i32.const 4
        i32.eq
        select
        i32.const 1
        i32.and
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=60
        local.get 1
        i32.load offset=12
        call $fn_829
        f32.mul
        f32.const 0x1.388p+13 (;=10000;)
        f32.gt
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=32
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        call $fn_263
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=72
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.const 56
        i32.add
        call $fn_263
        i32.const 1
        i32.eq
        local.get 0
        i32.load offset=72
        i32.eqz
        i32.and
        call $fn_1033
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load8_u offset=55
        local.get 0
        i32.load8_u offset=52
        i32.const 4
        i32.eq
        select
        i32.const 1
        i32.and
        br_if 1 (;@1;)
      end
      i32.const 2
      i32.const 0
      local.get 1
      i32.load offset=12
      local.get 0
      local.get 1
      i32.load offset=8
      local.get 2
      i32.const 0
      call $fn_6268
      select
      local.set 4
    end
    local.get 4)
  ;; Function 12594
  ;; Public source: skgpu::ganesh::TessellationPathRenderer::onGetStencilSupport(GrStyledShape const&) const | src/gpu/ganesh/ops/TessellationPathRenderer.cpp | match: exact
  ;; Initial table slot: 7903
  (func $fn_12594 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.const 56
      i32.add
      local.tee 2
      call $fn_263
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=72
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      local.get 1
      i32.load8_u offset=55
      local.get 1
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      select
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 2
      i32.const 1
      local.get 1
      local.get 2
      call $fn_263
      i32.const 1
      i32.eq
      local.get 1
      i32.load offset=72
      i32.eqz
      i32.and
      call $fn_1033
      select
      local.set 0
    end
    local.get 0)
  ;; Function 12595
  ;; Initial table slot: 7899
  (func $fn_12595 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=40
    i32.const 1838316
    i32.load
    i32.ne)
  ;; Function 12596
  ;; Public source: skgpu::ganesh::PathTessellateOp::name() const | src/gpu/ganesh/ops/PathTessellateOp.cpp | match: exact
  ;; Initial table slot: 7891
  (func $fn_12596 (type 1) (param i32) (result i32)
    i32.const 46103)
  ;; Function 12597
  ;; Public source: skgpu::ganesh::PathTessellateOp::~PathTessellateOp() | match: likely
  ;; Initial table slot: 7890
  (func $fn_12597 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 60
    i32.add
    call $fn_633
    local.get 0
    i32.const 1837944
    i32.store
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
  ;; Function 12598
  ;; Public source: skgpu::ganesh::PathTessellateOp::~PathTessellateOp() | src/gpu/ganesh/ops/PathTessellateOp.cpp | match: exact
  ;; Initial table slot: 7889
  (func $fn_12598 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 60
    i32.add
    call $fn_633
    local.get 0
    i32.const 1837944
    i32.store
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
  ;; Function 12599
  ;; Public source: skgpu::ganesh::PathTessellateOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/PathTessellateOp.cpp | match: exact
  ;; Initial table slot: 7896
  (func $fn_12599 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load offset=216
    local.get 0
    i32.load offset=120
    local.tee 2
    local.get 0
    i32.const 20
    i32.add
    call $fn_481
    local.get 2
    i32.load offset=124
    i32.load8_u offset=64
    i32.const 32
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load offset=196
      i32.load offset=16
      i32.const 8
      i32.add
      local.set 3
      local.get 1
      i32.load offset=216
      local.tee 2
      i32.load offset=24
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 3
        local.get 2
        i32.load
        i32.load offset=28
        call_indirect (type 2)
      end
    end
    local.get 0
    i32.load offset=120
    local.tee 2
    i32.load offset=132
    local.set 3
    local.get 2
    i32.load offset=124
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.load offset=216
      local.tee 2
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.const 0
      local.get 4
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.store offset=24
    end
    local.get 0
    i32.load offset=116
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 3))
