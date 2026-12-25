  ;; Function 12900
  ;; Initial table slot: 7527
  (func $fn_12900 (type 3) (param i32 i32) (result i32)
    i32.const 72
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 72
    memory.fill
    local.get 0
    i32.const -1
    i32.store offset=68
    local.get 0
    i32.const 1840688
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12901
  ;; Public source: DIEllipseGeometryProcessor::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7526
  (func $fn_12901 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=152
    local.set 4
    local.get 3
    i32.const 5
    i32.store offset=28
    local.get 3
    i32.const 60702
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    i32.const 2
    local.get 4
    local.get 3
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.const 108
    i32.add
    local.set 5
    local.get 0
    i32.load offset=144
    local.set 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=79
        br_if 0 (;@2;)
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 4
          i32.store offset=144
        end
        i32.const 0
        local.get 4
        i32.const 15
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 4
          i32.store offset=144
        end
        local.get 4
        i32.const 12
        i32.and
        br_if 0 (;@2;)
        i32.const 1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 5
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 5
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 5
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 4
        i32.store offset=144
      end
      i32.const 3
      i32.const 2
      local.get 4
      i32.const 8
      i32.and
      select
    end
    local.set 0
    local.get 3
    i32.const 14
    i32.store offset=20
    local.get 3
    i32.const 59987
    i32.store offset=16
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=16 align=4
    i64.store
    local.get 2
    i32.const 2
    local.get 0
    local.get 3
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12902
  ;; Public source: portable::div_uint(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 613
  (func $fn_12902 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    local.get 14
    v128.load
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=16
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    i32x4.extract_lane 0
    i32.div_u
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_u
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_u
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_u
    i32x4.replace_lane 3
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
  ;; Function 12903
  ;; Public source: DIEllipseGeometryProcessor::name() const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7525
  (func $fn_12903 (type 1) (param i32) (result i32)
    i32.const 38669)
  ;; Function 12904
  ;; Public source: DIEllipseOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7523
  (func $fn_12904 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=164
          local.tee 3
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          call $fn_632
          local.get 0
          i32.load offset=164
          local.tee 3
          br_if 0 (;@3;)
          i32.const 0
          br 1 (;@2;)
        end
        local.get 10
        i32.const 4
        i32.add
        local.get 1
        local.get 3
        i32.load offset=132
        i32.load offset=20
        local.get 0
        i32.load offset=152
        call $fn_1847
        local.tee 12
        i32.load
        local.tee 11
        if  ;; label = @3
          local.get 0
          i32.load offset=152
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=148
            local.tee 3
            local.get 2
            i32.const 100
            i32.mul
            i32.add
            local.set 13
            local.get 11
            local.set 2
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 0
                i32.load8_u offset=44
                local.tee 5
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  i32.load offset=52
                  local.set 6
                  local.get 3
                  i32.load offset=48
                  local.set 7
                  local.get 3
                  i32.load offset=44
                  local.set 8
                  local.get 3
                  i32.load offset=40
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 40
                i32.add
                call $fn_449
              end
              local.set 9
              local.get 3
              f32.load offset=56
              local.set 18
              local.get 3
              f32.load offset=60
              local.set 15
              local.get 1
              local.get 1
              i32.load
              i32.load offset=72
              call_indirect (type 1)
              local.set 4
              local.get 0
              i32.load offset=152
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              f32.const 0x1.6a09e6p+0 (;=1.41421;)
              f32.const 0x1p-1 (;=0.5;)
              local.get 4
              select
              local.tee 16
              local.get 3
              f32.load offset=76
              f32.mul
              local.tee 14
              local.get 3
              f32.load offset=96
              f32.add
              local.tee 23
              local.get 3
              f32.load offset=88
              local.get 14
              f32.sub
              local.tee 24
              f32.sub
              local.tee 19
              local.get 15
              local.get 15
              f32.add
              f32.div
              local.set 21
              local.get 3
              f32.load offset=72
              local.get 16
              f32.mul
              local.tee 14
              local.get 3
              f32.load offset=92
              f32.add
              local.tee 25
              local.get 3
              f32.load offset=84
              local.get 14
              f32.sub
              local.tee 26
              f32.sub
              local.tee 16
              local.get 18
              local.get 18
              f32.add
              f32.div
              local.set 22
              f32.const 0x0p+0 (;=0;)
              local.set 17
              f32.const 0x0p+0 (;=0;)
              local.set 20
              local.get 0
              i32.load offset=148
              i32.load offset=80
              i32.eqz
              if  ;; label = @6
                local.get 19
                local.get 3
                f32.load offset=68
                local.tee 14
                local.get 14
                f32.add
                f32.div
                local.set 20
                local.get 16
                local.get 3
                f32.load offset=64
                local.tee 14
                local.get 14
                f32.add
                f32.div
                local.set 17
              end
              local.get 0
              i32.load8_u offset=45
              local.get 2
              local.get 9
              i32.store offset=8 align=1
              local.get 2
              local.get 24
              f32.store offset=4 align=1
              local.get 2
              local.get 26
              f32.store align=1
              local.get 21
              f32.neg
              local.set 27
              local.get 22
              f32.neg
              local.set 19
              local.get 15
              local.get 18
              local.get 15
              local.get 18
              f32.gt
              select
              local.set 15
              local.get 20
              f32.neg
              local.set 16
              local.get 17
              f32.neg
              local.set 14
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=20 align=1
                local.get 2
                local.get 7
                i32.store offset=16 align=1
                local.get 2
                local.get 8
                i32.store offset=12 align=1
                local.get 2
                i32.const 24
                i32.add
              else
                local.get 2
                i32.const 12
                i32.add
              end
              local.tee 2
              local.get 27
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              i32.const 1
              i32.and
              local.tee 4
              if (result i32)  ;; label = @6
                local.get 2
                local.get 15
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=16 align=1
              local.get 2
              local.get 23
              f32.store offset=12 align=1
              local.get 2
              local.get 26
              f32.store offset=8 align=1
              local.get 2
              local.get 16
              f32.store offset=4 align=1
              local.get 2
              local.get 14
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=28 align=1
                local.get 2
                local.get 7
                i32.store offset=24 align=1
                local.get 2
                local.get 8
                i32.store offset=20 align=1
                local.get 2
                i32.const 32
                i32.add
              else
                local.get 2
                i32.const 20
                i32.add
              end
              local.tee 2
              local.get 21
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 4
              if (result i32)  ;; label = @6
                local.get 2
                local.get 15
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=16 align=1
              local.get 2
              local.get 24
              f32.store offset=12 align=1
              local.get 2
              local.get 25
              f32.store offset=8 align=1
              local.get 2
              local.get 20
              f32.store offset=4 align=1
              local.get 2
              local.get 14
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=28 align=1
                local.get 2
                local.get 7
                i32.store offset=24 align=1
                local.get 2
                local.get 8
                i32.store offset=20 align=1
                local.get 2
                i32.const 32
                i32.add
              else
                local.get 2
                i32.const 20
                i32.add
              end
              local.tee 2
              local.get 27
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 4
              if (result i32)  ;; label = @6
                local.get 2
                local.get 15
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=16 align=1
              local.get 2
              local.get 23
              f32.store offset=12 align=1
              local.get 2
              local.get 25
              f32.store offset=8 align=1
              local.get 2
              local.get 16
              f32.store offset=4 align=1
              local.get 2
              local.get 17
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=28 align=1
                local.get 2
                local.get 7
                i32.store offset=24 align=1
                local.get 2
                local.get 8
                i32.store offset=20 align=1
                local.get 2
                i32.const 32
                i32.add
              else
                local.get 2
                i32.const 20
                i32.add
              end
              local.tee 2
              local.get 21
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 4
              if (result i32)  ;; label = @6
                local.get 2
                local.get 15
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 20
              f32.store offset=4 align=1
              local.get 2
              local.get 17
              f32.store align=1
              local.get 2
              i32.const 8
              i32.add
              local.set 2
              local.get 3
              i32.const 100
              i32.add
              local.tee 3
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 12
          i32.load offset=4
          i32.store offset=160
        end
        local.get 11
        i32.const 0
        i32.ne
      end
      local.get 10
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12905
  ;; Initial table slot: 7522
  (func $fn_12905 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=152
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load8_u offset=44
    local.set 12
    local.get 0
    i32.load offset=148
    local.tee 10
    i32.load offset=80
    local.set 13
    local.get 0
    i32.load8_u offset=45
    local.set 11
    local.get 2
    i32.const 161
    i32.const 4
    call $fn_261
    local.set 9
    local.get 2
    i32.load offset=4
    local.set 14
    local.get 2
    local.get 9
    i32.const 156
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 7436
    local.get 9
    local.get 14
    i32.sub
    call $fn_262
    local.get 9
    i32.const 16
    i32.store offset=4
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 9
    i32.const 0
    i32.store offset=40
    local.get 9
    i32.const 1835588
    i32.store
    local.get 9
    i64.const 0
    i64.store offset=44 align=4
    local.get 9
    i32.const 1840656
    i32.store
    local.get 9
    i64.const 0
    i64.store offset=60 align=4
    local.get 9
    i32.const 1
    i32.store offset=56
    local.get 9
    i64.const 0
    i64.store offset=76 align=4
    local.get 9
    i32.const 1
    i32.store offset=72
    local.get 9
    i64.const 0
    i64.store offset=92 align=4
    local.get 9
    i32.const 1
    i32.store offset=88
    local.get 9
    i32.const 1
    i32.store offset=104
    local.get 9
    i32.const 0
    i32.store8 offset=52
    local.get 9
    i32.const 0
    i32.store8 offset=68
    local.get 9
    i32.const 0
    i32.store8 offset=84
    local.get 9
    i32.const 0
    i32.store8 offset=100
    local.get 9
    local.get 10
    i64.load align=4
    i64.store offset=108 align=4
    local.get 9
    local.get 10
    v128.load offset=8 align=4
    v128.store offset=116 align=4
    local.get 9
    local.get 10
    v128.load offset=24 align=4
    v128.store offset=132 align=4
    local.get 9
    local.get 11
    i32.store8 offset=148
    local.get 9
    local.get 13
    i32.store offset=152
    local.get 9
    i32.const 14
    i32.store8 offset=100
    local.get 9
    i32.const 1
    i32.store offset=96
    local.get 9
    i32.const 106262
    i32.store offset=92
    local.get 9
    local.get 11
    i32.const 14
    i32.or
    i32.store8 offset=84
    local.get 9
    i32.const 2
    i32.const 1
    local.get 11
    select
    i32.store offset=80
    local.get 9
    i32.const 106463
    i32.store offset=76
    local.get 9
    i32.const 23
    i32.store8 offset=68
    local.get 9
    i32.const 3
    i32.const 17
    local.get 12
    select
    i32.store offset=64
    local.get 9
    i32.const 39275
    i32.store offset=60
    local.get 9
    i32.const 1
    i32.store offset=56
    local.get 9
    i32.const 14
    i32.store8 offset=52
    local.get 9
    i32.const 1
    i32.store offset=48
    local.get 9
    i32.const 1
    i32.store offset=104
    local.get 9
    i32.const 1
    i32.store offset=88
    local.get 9
    i32.const 1
    i32.store offset=72
    local.get 9
    i32.const 47239
    i32.store offset=44
    local.get 9
    i32.const 8
    i32.add
    local.get 9
    i32.const 44
    i32.add
    i32.const 4
    call $fn_501
    local.get 0
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 9
    i32.const 0
    local.get 7
    local.get 8
    call $fn_1162
    i32.store offset=164)
  ;; Function 12906
  ;; Public source: DIEllipseOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7519
  (func $fn_12906 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 1
    local.get 2
    i32.load offset=12
    local.tee 6
    i32.load8_u
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 6
      i32.load8_u offset=78
      i32.const 1
      i32.xor
    end
    i32.const 1
    i32.and
    i32.store8 offset=45
    local.get 1
    i32.load offset=152
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 36
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=148
    i32.const 40
    i32.add
    local.get 1
    i32.const 44
    i32.add
    call $fn_1268)
  ;; Function 12907
  ;; Public source: DIEllipseOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7518
  (func $fn_12907 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=160
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=164
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=216
    local.get 3
    local.get 2
    call $fn_481
    local.get 3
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
    i32.load offset=164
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
    local.get 1
    local.get 0
    i32.load offset=160
    call $fn_704)
  ;; Function 12908
  ;; Public source: DIEllipseOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7517
  (func $fn_12908 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    i32.const 2
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        i32.const 36
        i32.add
        i32.const 0
        call $fn_991
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=152
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=152
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=148
        local.tee 3
        i32.load offset=80
        local.get 1
        i32.load offset=148
        local.tee 2
        i32.load offset=80
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.ne
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.const 36
          call $fn_219
          br_if 1 (;@2;)
        end
        global.get 0
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
        block  ;; label = @3
          local.get 4
          local.get 0
          i32.load offset=156
          i32.const 1
          i32.shr_u
          local.get 0
          i32.load offset=152
          local.tee 3
          i32.sub
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=148
            local.set 8
            br 1 (;@3;)
          end
          i32.const 42949672
          local.get 3
          i32.sub
          local.get 4
          i32.lt_s
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=152
            local.set 3
          end
          local.get 7
          i64.const 42949672
          i64.store offset=24
          local.get 7
          i32.const 100
          i32.store offset=16
          local.get 7
          i32.const 8
          i32.add
          local.get 7
          i32.const 16
          i32.add
          local.get 3
          local.get 4
          i32.add
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 7
          i32.load offset=12
          local.set 3
          local.get 7
          i32.load offset=8
          local.set 8
          block  ;; label = @4
            local.get 0
            i32.load offset=152
            i32.const 100
            i32.mul
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            local.get 0
            i32.load offset=148
            local.get 6
            memory.copy
          end
          local.get 0
          i32.load8_u offset=156
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=148
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 8
          i32.store offset=148
          local.get 0
          local.get 3
          i32.const 100
          i32.div_u
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=156
          local.get 0
          i32.load offset=152
          local.set 3
        end
        local.get 0
        local.get 3
        local.get 4
        i32.add
        i32.store offset=152
        local.get 8
        local.get 3
        i32.const 100
        i32.mul
        i32.add
        local.set 9
        block  ;; label = @3
          local.get 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 8
          local.get 4
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 2147483644
            i32.and
            local.set 6
            loop  ;; label = @5
              local.get 9
              local.get 5
              i32.const 100
              i32.mul
              local.tee 3
              i32.add
              local.get 2
              local.get 3
              i32.add
              i32.const 100
              memory.copy
              local.get 9
              local.get 5
              i32.const 1
              i32.or
              i32.const 100
              i32.mul
              local.tee 3
              i32.add
              local.get 2
              local.get 3
              i32.add
              i32.const 100
              memory.copy
              local.get 9
              local.get 5
              i32.const 2
              i32.or
              i32.const 100
              i32.mul
              local.tee 3
              i32.add
              local.get 2
              local.get 3
              i32.add
              i32.const 100
              memory.copy
              local.get 9
              local.get 5
              i32.const 3
              i32.or
              i32.const 100
              i32.mul
              local.tee 3
              i32.add
              local.get 2
              local.get 3
              i32.add
              i32.const 100
              memory.copy
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              local.get 10
              i32.const 4
              i32.add
              local.tee 10
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 3
          i32.and
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 9
            local.get 5
            i32.const 100
            i32.mul
            local.tee 3
            i32.add
            local.get 2
            local.get 3
            i32.add
            i32.const 100
            memory.copy
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 32
        i32.add
        global.set 0
        local.get 0
        local.get 0
        i32.load8_u offset=44
        local.get 1
        i32.load8_u offset=44
        i32.or
        i32.store8 offset=44
        i32.const 0
        local.set 6
      end
      local.get 6
      return
    end
    unreachable)
  ;; Function 12909
  ;; Public source: DIEllipseOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7516
  (func $fn_12909 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=164
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=36
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12910
  ;; Initial table slot: 7515
  (func $fn_12910 (type 1) (param i32) (result i32)
    i32.const 46139)
  ;; Function 12911
  ;; Public source: portable::div_n_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 612
  (func $fn_12911 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 v128 v128)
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
      local.tee 16
      i32x4.extract_lane 0
      v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
      local.get 12
      v128.load
      local.tee 15
      local.get 15
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i32x4.eq
      v128.bitselect
      local.tee 15
      i32x4.extract_lane 0
      i32.div_u
      i32x4.splat
      local.get 16
      i32x4.extract_lane 1
      local.get 15
      i32x4.extract_lane 1
      i32.div_u
      i32x4.replace_lane 1
      local.get 16
      i32x4.extract_lane 2
      local.get 15
      i32x4.extract_lane 2
      i32.div_u
      i32x4.replace_lane 2
      local.get 16
      i32x4.extract_lane 3
      local.get 15
      i32x4.extract_lane 3
      i32.div_u
      i32x4.replace_lane 3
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
  ;; Function 12912
  ;; Public source: DIEllipseOp::~DIEllipseOp() | match: likely
  ;; Initial table slot: 7514
  (func $fn_12912 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load8_u offset=156
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=148
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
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
  ;; Function 12913
  ;; Public source: DIEllipseOp::~DIEllipseOp() | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7513
  (func $fn_12913 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=156
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=148
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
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
  ;; Function 12914
  ;; Initial table slot: 7512
  (func $fn_12914 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=152
        local.tee 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_632
        local.get 0
        i32.load offset=152
        local.tee 2
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 9
        i32.const 4
        i32.add
        local.get 1
        local.get 2
        i32.load offset=132
        i32.load offset=20
        local.get 0
        i32.load offset=140
        call $fn_1847
        local.tee 11
        i32.load
        local.tee 10
        i32.eqz
        if  ;; label = @3
          i32.const 116476
          i32.const 0
          call $fn_231
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        local.set 1
        local.get 0
        i32.load offset=140
        local.tee 2
        if  ;; label = @3
          f32.const 0x1.6a09e6p+0 (;=1.41421;)
          f32.const 0x1p-1 (;=0.5;)
          local.get 1
          select
          local.set 14
          local.get 0
          i32.load offset=136
          local.tee 1
          local.get 2
          i32.const 48
          i32.mul
          i32.add
          local.set 12
          local.get 10
          local.set 2
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 0
              i32.load8_u offset=85
              local.tee 4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.set 5
                local.get 1
                i32.load offset=8
                local.set 6
                local.get 1
                i32.load offset=4
                local.set 7
                local.get 1
                i32.load
                br 1 (;@5;)
              end
              local.get 1
              call $fn_449
            end
            local.set 8
            local.get 14
            local.get 1
            v128.load offset=16 align=4
            local.tee 25
            f32x4.extract_lane 1
            local.tee 19
            f32.add
            local.set 17
            local.get 14
            local.get 25
            f32x4.extract_lane 0
            local.tee 13
            f32.add
            local.set 15
            local.get 0
            i32.load8_u offset=84
            i32.eqz
            if  ;; label = @5
              local.get 17
              local.get 19
              f32.div
              local.set 17
              local.get 15
              local.get 13
              f32.div
              local.set 15
            end
            local.get 0
            i32.load8_u offset=86
            local.get 1
            f32.load offset=40
            local.set 22
            local.get 1
            f32.load offset=44
            local.set 23
            local.get 1
            f32.load offset=32
            local.set 18
            local.get 1
            f32.load offset=36
            local.set 16
            local.get 2
            local.get 8
            i32.store offset=8 align=1
            local.get 2
            local.get 16
            local.get 14
            f32.sub
            local.tee 24
            f32.store offset=4 align=1
            local.get 2
            local.get 18
            local.get 14
            f32.sub
            local.tee 16
            f32.store align=1
            local.get 17
            f32.neg
            local.set 20
            local.get 15
            f32.neg
            local.set 21
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            local.get 25
            f32x4.div
            local.set 25
            local.get 19
            local.get 13
            local.get 13
            local.get 19
            f32.lt
            select
            local.set 13
            local.get 14
            local.get 23
            f32.add
            local.set 18
            local.get 4
            if (result i32)  ;; label = @5
              local.get 2
              local.get 5
              i32.store offset=20 align=1
              local.get 2
              local.get 6
              i32.store offset=16 align=1
              local.get 2
              local.get 7
              i32.store offset=12 align=1
              local.get 2
              i32.const 24
              i32.add
            else
              local.get 2
              i32.const 12
              i32.add
            end
            local.tee 2
            local.get 20
            f32.store offset=4 align=1
            local.get 2
            local.get 21
            f32.store align=1
            i32.const 1
            i32.and
            local.tee 3
            if (result i32)  ;; label = @5
              local.get 2
              local.get 13
              f32.store offset=8 align=1
              local.get 2
              i32.const 12
              i32.add
            else
              local.get 2
              i32.const 8
              i32.add
            end
            local.tee 2
            local.get 8
            i32.store offset=24 align=1
            local.get 2
            local.get 18
            f32.store offset=20 align=1
            local.get 2
            local.get 16
            f32.store offset=16 align=1
            local.get 2
            local.get 25
            v128.store align=1
            local.get 14
            local.get 22
            f32.add
            local.set 16
            local.get 4
            if (result i32)  ;; label = @5
              local.get 2
              local.get 5
              i32.store offset=36 align=1
              local.get 2
              local.get 6
              i32.store offset=32 align=1
              local.get 2
              local.get 7
              i32.store offset=28 align=1
              local.get 2
              i32.const 40
              i32.add
            else
              local.get 2
              i32.const 28
              i32.add
            end
            local.tee 2
            local.get 17
            f32.store offset=4 align=1
            local.get 2
            local.get 21
            f32.store align=1
            local.get 3
            if (result i32)  ;; label = @5
              local.get 2
              local.get 13
              f32.store offset=8 align=1
              local.get 2
              i32.const 12
              i32.add
            else
              local.get 2
              i32.const 8
              i32.add
            end
            local.tee 2
            local.get 8
            i32.store offset=24 align=1
            local.get 2
            local.get 24
            f32.store offset=20 align=1
            local.get 2
            local.get 16
            f32.store offset=16 align=1
            local.get 2
            local.get 25
            v128.store align=1
            local.get 4
            if (result i32)  ;; label = @5
              local.get 2
              local.get 5
              i32.store offset=36 align=1
              local.get 2
              local.get 6
              i32.store offset=32 align=1
              local.get 2
              local.get 7
              i32.store offset=28 align=1
              local.get 2
              i32.const 40
              i32.add
            else
              local.get 2
              i32.const 28
              i32.add
            end
            local.tee 2
            local.get 20
            f32.store offset=4 align=1
            local.get 2
            local.get 15
            f32.store align=1
            local.get 3
            if (result i32)  ;; label = @5
              local.get 2
              local.get 13
              f32.store offset=8 align=1
              local.get 2
              i32.const 12
              i32.add
            else
              local.get 2
              i32.const 8
              i32.add
            end
            local.tee 2
            local.get 8
            i32.store offset=24 align=1
            local.get 2
            local.get 18
            f32.store offset=20 align=1
            local.get 2
            local.get 16
            f32.store offset=16 align=1
            local.get 2
            local.get 25
            v128.store align=1
            local.get 4
            if (result i32)  ;; label = @5
              local.get 2
              local.get 5
              i32.store offset=36 align=1
              local.get 2
              local.get 6
              i32.store offset=32 align=1
              local.get 2
              local.get 7
              i32.store offset=28 align=1
              local.get 2
              i32.const 40
              i32.add
            else
              local.get 2
              i32.const 28
              i32.add
            end
            local.tee 2
            local.get 17
            f32.store offset=4 align=1
            local.get 2
            local.get 15
            f32.store align=1
            local.get 3
            if (result i32)  ;; label = @5
              local.get 2
              local.get 13
              f32.store offset=8 align=1
              local.get 2
              i32.const 12
              i32.add
            else
              local.get 2
              i32.const 8
              i32.add
            end
            local.tee 2
            local.get 25
            v128.store align=1
            local.get 2
            i32.const 16
            i32.add
            local.set 2
            local.get 1
            i32.const 48
            i32.add
            local.tee 1
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 11
        i32.load offset=4
        i32.store offset=148
      end
      local.get 10
      i32.const 0
      i32.ne
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12915
  ;; Public source: EllipseOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7508
  (func $fn_12915 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 1
    local.get 2
    i32.load offset=12
    local.tee 6
    i32.load8_u
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 6
      i32.load8_u offset=78
      i32.const 1
      i32.xor
    end
    i32.const 1
    i32.and
    i32.store8 offset=86
    local.get 1
    i32.load offset=140
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 76
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=136
    local.get 1
    i32.const 85
    i32.add
    call $fn_1268)
  ;; Function 12916
  ;; Public source: EllipseOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7506
  (func $fn_12916 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      i32.const 76
      i32.add
      i32.const 0
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=84
      local.get 1
      i32.load8_u offset=84
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=81
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        i32.const 36
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 136
      i32.add
      local.get 1
      i32.load offset=140
      local.get 1
      i32.load offset=136
      call $fn_6358
      local.get 0
      local.get 0
      i32.load8_u offset=85
      local.get 1
      i32.load8_u offset=85
      i32.or
      i32.store8 offset=85
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 12917
  ;; Initial table slot: 7504
  (func $fn_12917 (type 1) (param i32) (result i32)
    i32.const 46141)
  ;; Function 12918
  ;; Public source: CircleOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: likely
  ;; Initial table slot: 7501
  (func $fn_12918 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 f64 f64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=212
        local.tee 4
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_632
        local.get 0
        i32.load offset=212
        local.tee 4
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store offset=28
      local.get 2
      local.get 1
      local.get 4
      i32.load offset=132
      i32.load offset=20
      local.get 0
      i32.load offset=192
      local.get 2
      i32.const 28
      i32.add
      local.get 2
      i32.const 24
      i32.add
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 10)
      i32.store offset=20
      block  ;; label = @2
        local.get 2
        i32.load offset=20
        i32.eqz
        if  ;; label = @3
          i32.const 116476
          i32.const 0
          call $fn_231
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=196
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          i32.const 12
          i32.add
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 8)
          local.tee 14
          i32.eqz
          if  ;; label = @4
            i32.const 116524
            i32.const 0
            call $fn_231
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=184
          local.tee 6
          if  ;; label = @4
            local.get 0
            i32.load offset=180
            local.tee 5
            local.get 6
            i32.const 96
            i32.mul
            i32.add
            local.set 15
            local.get 14
            local.set 6
            loop  ;; label = @5
              local.get 5
              f32.load offset=20
              local.set 26
              local.get 5
              f32.load offset=16
              block (result i32)  ;; label = @6
                local.get 0
                i32.load8_u offset=205
                local.tee 7
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.load offset=12
                  local.set 11
                  local.get 5
                  i32.load offset=8
                  local.set 12
                  local.get 5
                  i32.load offset=4
                  local.set 13
                  local.get 5
                  i32.load
                  br 1 (;@6;)
                end
                local.get 5
                call $fn_449
              end
              local.set 9
              local.get 5
              f32.load offset=80
              local.get 5
              f32.load offset=88
              local.set 19
              local.get 5
              f32.load offset=84
              local.set 20
              local.get 5
              f32.load offset=76
              local.set 21
              local.get 2
              i64.const 0
              i64.store
              local.get 20
              local.get 21
              f32.sub
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.set 22
              f64.promote_f32
              local.get 19
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              local.set 30
              local.get 21
              f64.promote_f32
              local.get 20
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              local.set 31
              f32.const 0x1p+0 (;=1;)
              local.set 23
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=92
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=201
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=202
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                f32.load offset=24
                local.tee 20
                local.get 5
                f32.load offset=36
                local.tee 21
                f32.mul
                local.get 5
                f32.load offset=28
                local.tee 19
                local.get 5
                f32.load offset=40
                local.tee 25
                f32.mul
                f32.add
                f32.const 0x0p+0 (;=0;)
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 21
                local.get 20
                f32.sub
                f32.store offset=4
                local.get 2
                local.get 19
                local.get 25
                f32.sub
                f32.store
                f32.const 0x1p-1 (;=0.5;)
                local.get 22
                f32.div
                local.set 23
                local.get 2
                call $fn_412
                drop
              end
              local.get 26
              f32.div
              local.set 20
              local.get 30
              f32.demote_f64
              local.set 21
              local.get 31
              f32.demote_f64
              local.set 24
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 3
                local.get 22
                local.get 4
                i32.const 3
                i32.shl
                i32.const 863180
                i32.add
                local.tee 10
                f32.load offset=4
                local.tee 19
                local.get 2
                f32.load offset=4
                local.tee 25
                f32.const 0x0p+0 (;=0;)
                local.get 23
                local.get 10
                f32.load
                local.tee 27
                local.get 2
                f32.load
                local.tee 28
                f32.mul
                local.get 19
                local.get 25
                f32.mul
                f32.add
                f32.add
                local.tee 19
                local.get 19
                f32.const 0x0p+0 (;=0;)
                f32.gt
                select
                local.tee 19
                f32.mul
                f32.sub
                local.tee 25
                f32.mul
                local.get 21
                f32.add
                f32.store offset=4 align=1
                local.get 3
                local.get 22
                local.get 27
                local.get 28
                local.get 19
                f32.mul
                f32.sub
                local.tee 19
                f32.mul
                local.get 24
                f32.add
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 3
                local.get 9
                i32.store align=1
                local.get 7
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 3
                  local.get 13
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 3
                  local.get 12
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 3
                  local.get 11
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 3
                local.get 25
                f32.store offset=4 align=1
                local.get 3
                local.get 19
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 3
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 3
                local.get 20
                f32.store offset=4 align=1
                local.get 3
                local.get 26
                f32.store align=1
                local.get 0
                i32.load8_u offset=201
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  i32.const 12
                  i32.add
                  i32.store offset=20
                  local.get 3
                  local.get 5
                  i32.load offset=32 align=1
                  i32.store offset=8 align=1
                  local.get 3
                  local.get 5
                  i64.load offset=24 align=1
                  i64.store align=1
                end
                local.get 0
                i32.load8_u offset=202
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  i32.const 12
                  i32.add
                  i32.store offset=20
                  local.get 3
                  local.get 5
                  i32.load offset=44 align=1
                  i32.store offset=8 align=1
                  local.get 3
                  local.get 5
                  i64.load offset=36 align=1
                  i64.store align=1
                end
                local.get 0
                i32.load8_u offset=203
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  i32.const 12
                  i32.add
                  i32.store offset=20
                  local.get 3
                  local.get 5
                  i32.load offset=56 align=1
                  i32.store offset=8 align=1
                  local.get 3
                  local.get 5
                  i64.load offset=48 align=1
                  i64.store align=1
                end
                local.get 0
                i32.load8_u offset=204
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  i32.const 16
                  i32.add
                  i32.store offset=20
                  local.get 3
                  local.get 5
                  v128.load offset=60 align=1
                  v128.store align=1
                end
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                i32.const 8
                i32.ne
                br_if 0 (;@6;)
              end
              i32.const 0
              local.set 4
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=92
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 5
                    f32.load offset=16
                    local.set 22
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 3
                    i32.const 8
                    i32.add
                    i32.store offset=20
                    local.get 3
                    local.get 22
                    local.get 4
                    i32.const 3
                    i32.shl
                    i32.const 863244
                    i32.add
                    local.tee 10
                    f32.load offset=4
                    local.tee 23
                    f32.mul
                    local.get 21
                    f32.add
                    f32.store offset=4 align=1
                    local.get 3
                    local.get 22
                    local.get 10
                    f32.load
                    local.tee 22
                    f32.mul
                    local.get 24
                    f32.add
                    f32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 3
                    i32.const 4
                    i32.add
                    i32.store offset=20
                    local.get 3
                    local.get 9
                    i32.store align=1
                    local.get 7
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      i32.const 4
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 13
                      i32.store align=1
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      i32.const 4
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 12
                      i32.store align=1
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      i32.const 4
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 11
                      i32.store align=1
                    end
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 3
                    i32.const 8
                    i32.add
                    i32.store offset=20
                    local.get 3
                    local.get 20
                    local.get 23
                    f32.mul
                    f32.store offset=4 align=1
                    local.get 3
                    local.get 20
                    local.get 22
                    f32.mul
                    f32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=20
                    local.tee 3
                    i32.const 8
                    i32.add
                    i32.store offset=20
                    local.get 3
                    local.get 20
                    f32.store offset=4 align=1
                    local.get 3
                    local.get 26
                    f32.store align=1
                    local.get 0
                    i32.load8_u offset=201
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      i32.const 12
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 5
                      i32.load offset=32 align=1
                      i32.store offset=8 align=1
                      local.get 3
                      local.get 5
                      i64.load offset=24 align=1
                      i64.store align=1
                    end
                    local.get 0
                    i32.load8_u offset=202
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      i32.const 12
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 5
                      i32.load offset=44 align=1
                      i32.store offset=8 align=1
                      local.get 3
                      local.get 5
                      i64.load offset=36 align=1
                      i64.store align=1
                    end
                    local.get 0
                    i32.load8_u offset=203
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      i32.const 12
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 5
                      i32.load offset=56 align=1
                      i32.store offset=8 align=1
                      local.get 3
                      local.get 5
                      i64.load offset=48 align=1
                      i64.store align=1
                    end
                    local.get 0
                    i32.load8_u offset=204
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 2
                      i32.load offset=20
                      local.tee 3
                      i32.const 16
                      i32.add
                      i32.store offset=20
                      local.get 3
                      local.get 5
                      v128.load offset=60 align=1
                      v128.store align=1
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.const 8
                    i32.ne
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  unreachable
                end
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 4
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 4
                local.get 21
                f32.store offset=4 align=1
                local.get 4
                local.get 24
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 4
                local.get 9
                i32.store align=1
                local.get 7
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 4
                  local.get 13
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 4
                  local.get 12
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 4
                  local.get 11
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 4
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 4
                i64.const 0
                i64.store align=1
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 4
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 4
                local.get 20
                f32.store offset=4 align=1
                local.get 4
                local.get 26
                f32.store align=1
                local.get 0
                i32.load8_u offset=201
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 4
                  i32.const 12
                  i32.add
                  i32.store offset=20
                  local.get 4
                  local.get 5
                  i32.load offset=32 align=1
                  i32.store offset=8 align=1
                  local.get 4
                  local.get 5
                  i64.load offset=24 align=1
                  i64.store align=1
                end
                local.get 0
                i32.load8_u offset=202
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 4
                  i32.const 12
                  i32.add
                  i32.store offset=20
                  local.get 4
                  local.get 5
                  i32.load offset=44 align=1
                  i32.store offset=8 align=1
                  local.get 4
                  local.get 5
                  i64.load offset=36 align=1
                  i64.store align=1
                end
                local.get 0
                i32.load8_u offset=203
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=20
                  local.tee 4
                  i32.const 12
                  i32.add
                  i32.store offset=20
                  local.get 4
                  local.get 5
                  i32.load offset=56 align=1
                  i32.store offset=8 align=1
                  local.get 4
                  local.get 5
                  i64.load offset=48 align=1
                  i64.store align=1
                end
                local.get 0
                i32.load8_u offset=204
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load offset=20
                local.tee 4
                i32.const 16
                i32.add
                i32.store offset=20
                local.get 4
                local.get 5
                v128.load offset=60 align=1
                v128.store align=1
              end
              i32.const 48
              i32.const 24
              local.get 5
              i32.load8_u offset=92
              local.tee 4
              select
              local.set 10
              block  ;; label = @6
                local.get 6
                i32.const 863312
                i32.const 863408
                local.get 4
                select
                local.tee 7
                i32.sub
                i32.const 15
                i32.le_u
                if  ;; label = @7
                  local.get 7
                  i32.const 6
                  i32.add
                  local.set 16
                  local.get 7
                  i32.const 4
                  i32.add
                  local.set 17
                  local.get 7
                  i32.const 2
                  i32.add
                  local.set 18
                  i32.const 0
                  local.set 9
                  loop  ;; label = @8
                    local.get 6
                    local.get 16
                    local.get 9
                    i32.const 1
                    i32.shl
                    local.tee 3
                    i32.add
                    i32.load16_u
                    local.get 8
                    i32.add
                    i32.store16 offset=6
                    local.get 6
                    local.get 3
                    local.get 17
                    i32.add
                    i32.load16_u
                    local.get 8
                    i32.add
                    i32.store16 offset=4
                    local.get 6
                    local.get 3
                    local.get 18
                    i32.add
                    i32.load16_u
                    local.get 8
                    i32.add
                    i32.store16 offset=2
                    local.get 6
                    local.get 3
                    local.get 7
                    i32.add
                    i32.load16_u
                    local.get 8
                    i32.add
                    i32.store16
                    local.get 6
                    i32.const 8
                    i32.add
                    local.set 6
                    local.get 9
                    i32.const 4
                    i32.add
                    local.tee 9
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 6
                v128.const i32x4 0x000a000b 0x00040003 0x0003000c 0x000b000c
                v128.const i32x4 0x00080006 0x00070006 0x00070008 0x00080000
                local.get 4
                select
                local.get 8
                i16x8.splat
                local.tee 29
                i16x8.add
                v128.store offset=32 align=2
                local.get 6
                v128.const i32x4 0x0001000a 0x0009000a 0x00030002 0x0002000b
                v128.const i32x4 0x00030008 0x00080004 0x00050004 0x00050008
                local.get 4
                select
                local.get 29
                i16x8.add
                v128.store offset=16 align=2
                local.get 6
                local.get 7
                v128.load
                local.get 29
                i16x8.add
                v128.store align=2
                local.get 4
                if  ;; label = @7
                  local.get 6
                  local.get 29
                  v128.const i32x4 0x00050004 0x0004000d 0x000c000d 0x00060005
                  i16x8.add
                  v128.store offset=48 align=2
                  local.get 6
                  i32.const 863312
                  i32.const 863408
                  local.get 4
                  select
                  local.tee 7
                  v128.load offset=80
                  local.get 29
                  i16x8.add
                  v128.store offset=80 align=2
                  local.get 6
                  i32.const -64
                  i32.sub
                  local.get 7
                  v128.load offset=64
                  local.get 29
                  i16x8.add
                  v128.store align=2
                end
                local.get 6
                local.get 10
                i32.const 1
                i32.shl
                i32.add
                local.set 6
              end
              i32.const 16
              i32.const 9
              local.get 4
              select
              local.get 8
              i32.add
              local.set 8
              local.get 5
              i32.const 96
              i32.add
              local.tee 5
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          local.tee 6
          i32.const 45
          i32.const 4
          call $fn_261
          local.set 1
          local.get 6
          i32.load offset=4
          local.set 5
          local.get 6
          local.get 1
          i32.const 40
          i32.add
          i32.store offset=4
          local.get 6
          i32.const 7383
          local.get 1
          local.get 5
          i32.sub
          call $fn_262
          local.get 1
          i64.const 0
          i64.store offset=32 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          local.get 1
          i32.store offset=208
          local.get 2
          i32.load offset=16
          local.set 5
          local.get 2
          i32.const 0
          i32.store offset=16
          local.get 0
          i32.load offset=196
          local.set 4
          local.get 0
          i32.load16_u offset=192
          local.set 8
          local.get 2
          i32.load offset=28
          local.set 7
          local.get 2
          i32.const 0
          i32.store offset=28
          local.get 1
          i32.load
          local.set 6
          local.get 2
          i32.load offset=12
          local.set 11
          local.get 2
          i32.load offset=24
          local.set 12
          local.get 1
          local.get 5
          i32.store
          i32.const 0
          local.set 0
          local.get 6
          if  ;; label = @4
            local.get 6
            local.get 6
            i32.load
            i32.load offset=12
            call_indirect (type 0)
            local.get 1
            i32.load offset=28
            local.set 0
          end
          local.get 1
          local.get 7
          i32.store offset=28
          local.get 1
          i32.const 0
          i32.store8 offset=24
          local.get 1
          local.get 8
          i32.const 1
          i32.sub
          i32.store16 offset=22
          local.get 1
          i32.const 0
          i32.store16 offset=20
          local.get 1
          local.get 11
          i32.store offset=16
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 4
          i32.store offset=4
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 1
          local.get 12
          i32.store offset=36
        end
        local.get 2
        i32.load offset=16
        local.tee 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 14
        i32.const 0
        i32.ne
        local.set 6
      end
      local.get 2
      i32.load offset=28
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 12919
  ;; Initial table slot: 7500
  (func $fn_12919 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 v128 v128)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 52
    i32.add
    local.get 0
    i32.const 36
    i32.add
    call $fn_303
    local.get 9
    i32.load8_u offset=92
    if  ;; label = @1
      local.get 9
      local.get 9
      i64.load offset=84 align=4
      i64.store offset=40
      local.get 9
      local.get 9
      v128.load offset=68 align=4
      v128.store offset=24 align=8
      local.get 9
      local.get 9
      v128.load offset=52 align=4
      v128.store offset=8 align=8
      local.get 0
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 0
      i32.load8_u offset=200
      i32.const -1
      i32.xor
      i32.const 1
      i32.and
      local.set 1
      local.get 0
      i32.load8_u offset=201
      local.get 0
      i32.load8_u offset=202
      local.set 4
      local.get 0
      i32.load8_u offset=203
      local.set 5
      local.get 0
      i32.load8_u offset=204
      local.set 6
      local.get 0
      i32.load8_u offset=205
      local.set 10
      local.get 2
      i32.const 205
      i32.const 4
      call $fn_261
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 11
      local.get 2
      local.get 0
      i32.const 200
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 7433
      local.get 0
      local.get 11
      i32.sub
      call $fn_262
      local.get 0
      i32.const 6
      i32.store offset=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=4
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 0
      i32.const 1835588
      i32.store
      local.get 0
      i32.const 1840108
      i32.store
      local.get 0
      local.get 9
      i64.load offset=8 align=4
      i64.store offset=44 align=4
      local.get 9
      v128.load offset=32 align=4
      local.set 12
      local.get 9
      v128.load offset=16 align=4
      local.set 13
      local.get 0
      i64.const 0
      i64.store offset=132 align=4
      local.get 0
      i32.const 0
      i32.store8 offset=140
      local.get 0
      i64.const 0
      i64.store offset=148 align=4
      local.get 0
      i32.const 1
      i32.store offset=144
      local.get 0
      i32.const 0
      i32.store8 offset=156
      local.get 0
      i64.const 0
      i64.store offset=164 align=4
      local.get 0
      i32.const 1
      i32.store offset=160
      local.get 0
      i32.const 0
      i32.store8 offset=172
      local.get 0
      i64.const 0
      i64.store offset=180 align=4
      local.get 0
      i32.const 1
      i32.store offset=176
      local.get 0
      i32.const 0
      i32.store8 offset=188
      local.get 0
      local.get 1
      i32.store8 offset=196
      local.get 0
      i32.const 1
      i32.store offset=192
      local.get 0
      local.get 13
      v128.store offset=52 align=4
      local.get 0
      local.get 12
      v128.store offset=68 align=4
      local.get 0
      i32.const 1
      i32.store offset=128
      local.get 0
      i32.const 16
      i32.store8 offset=124
      local.get 0
      i32.const 3
      i32.store offset=120
      local.get 0
      i32.const 61886
      i32.store offset=116
      local.get 0
      i32.const 1
      i32.store offset=112
      local.get 0
      i32.const 23
      i32.store8 offset=108
      local.get 0
      i32.const 3
      i32.const 17
      local.get 10
      select
      i32.store offset=104
      local.get 0
      i32.const 39275
      i32.store offset=100
      local.get 0
      i32.const 1
      i32.store offset=96
      local.get 0
      i32.const 14
      i32.store8 offset=92
      local.get 0
      i32.const 1
      i32.store offset=88
      local.get 0
      i32.const 47239
      i32.store offset=84
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store offset=144
        local.get 0
        i32.const 22
        i32.store8 offset=140
        local.get 0
        i32.const 2
        i32.store offset=136
        local.get 0
        i32.const 60488
        i32.store offset=132
      end
      local.get 4
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store offset=160
        local.get 0
        i32.const 22
        i32.store8 offset=156
        local.get 0
        i32.const 2
        i32.store offset=152
        local.get 0
        i32.const 60465
        i32.store offset=148
      end
      local.get 5
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store offset=176
        local.get 0
        i32.const 22
        i32.store8 offset=172
        local.get 0
        i32.const 2
        i32.store offset=168
        local.get 0
        i32.const 60511
        i32.store offset=164
      end
      local.get 6
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store offset=192
        local.get 0
        i32.const 16
        i32.store8 offset=188
        local.get 0
        i32.const 3
        i32.store offset=184
        local.get 0
        i32.const 33484
        i32.store offset=180
      end
      local.get 0
      i32.const 8
      i32.add
      local.get 0
      i32.const 84
      i32.add
      i32.const 7
      call $fn_501
      local.get 0
      i32.const 0
      local.get 7
      local.get 8
      call $fn_1162
      i32.store offset=212
    end
    local.get 9
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12920
  ;; Public source: CircleOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7497
  (func $fn_12920 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=184
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 76
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=180
    local.get 1
    i32.const 205
    i32.add
    call $fn_1268)
  ;; Function 12921
  ;; Public source: portable::div_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 611
  (func $fn_12921 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    local.get 14
    v128.load
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=64
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
    v128.store
    local.get 14
    local.get 14
    v128.load offset=16
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=80
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
    v128.store offset=16
    local.get 14
    local.get 14
    v128.load offset=32
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=96
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
    v128.store offset=32
    local.get 14
    local.get 14
    v128.load offset=48
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=112
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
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
  ;; Function 12922
  ;; Public source: CircleOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7496
  (func $fn_12922 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=208
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=212
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=216
    local.get 3
    local.get 2
    call $fn_481
    local.get 3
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
    i32.load offset=212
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
    local.get 1
    local.get 0
    i32.load offset=208
    call $fn_704)
  ;; Function 12923
  ;; Public source: CircleOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7495
  (func $fn_12923 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=192
      local.get 0
      i32.load offset=192
      i32.add
      i32.const 65536
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      i32.const 76
      i32.add
      i32.const 0
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=81
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        i32.const 36
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load8_u offset=201
      local.get 1
      i32.load8_u offset=201
      i32.or
      i32.store8 offset=201
      local.get 0
      local.get 0
      i32.load8_u offset=202
      local.get 1
      i32.load8_u offset=202
      i32.or
      i32.store8 offset=202
      local.get 0
      local.get 0
      i32.load8_u offset=203
      local.get 1
      i32.load8_u offset=203
      i32.or
      i32.store8 offset=203
      local.get 0
      local.get 0
      i32.load8_u offset=204
      local.get 1
      i32.load8_u offset=204
      i32.or
      i32.store8 offset=204
      local.get 0
      local.get 0
      i32.load8_u offset=205
      local.get 1
      i32.load8_u offset=205
      i32.or
      i32.store8 offset=205
      local.get 1
      i32.load offset=184
      local.set 3
      local.get 1
      i32.load offset=180
      local.set 8
      global.get 0
      i32.const 32
      i32.sub
      local.tee 4
      global.set 0
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=188
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=184
        local.tee 2
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=180
          local.set 5
          br 1 (;@2;)
        end
        i32.const 44739242
        local.get 2
        i32.sub
        local.get 3
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=184
          local.set 2
        end
        local.get 4
        i64.const 44739242
        i64.store offset=24
        local.get 4
        i32.const 96
        i32.store offset=16
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 16
        i32.add
        local.get 2
        local.get 3
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 4
        i32.load offset=12
        local.set 6
        local.get 4
        i32.load offset=8
        local.set 5
        block  ;; label = @3
          local.get 0
          i32.load offset=184
          i32.const 96
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.load offset=180
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=188
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=180
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 5
        i32.store offset=180
        local.get 0
        local.get 6
        i32.const 96
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=188
        local.get 0
        i32.load offset=184
        local.set 2
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      i32.store offset=184
      local.get 5
      local.get 2
      i32.const 96
      i32.mul
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 5
        i32.const 0
        local.set 2
        local.get 3
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 2147483644
          i32.and
          local.set 10
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 96
            i32.mul
            local.tee 7
            i32.add
            local.get 7
            local.get 8
            i32.add
            i32.const 96
            memory.copy
            local.get 6
            local.get 2
            i32.const 1
            i32.or
            i32.const 96
            i32.mul
            local.tee 7
            i32.add
            local.get 7
            local.get 8
            i32.add
            i32.const 96
            memory.copy
            local.get 6
            local.get 2
            i32.const 2
            i32.or
            i32.const 96
            i32.mul
            local.tee 7
            i32.add
            local.get 7
            local.get 8
            i32.add
            i32.const 96
            memory.copy
            local.get 6
            local.get 2
            i32.const 3
            i32.or
            i32.const 96
            i32.mul
            local.tee 7
            i32.add
            local.get 7
            local.get 8
            i32.add
            i32.const 96
            memory.copy
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 3
        i32.and
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 6
          local.get 2
          i32.const 96
          i32.mul
          local.tee 9
          i32.add
          local.get 8
          local.get 9
          i32.add
          i32.const 96
          memory.copy
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      local.get 0
      local.get 0
      i32.load offset=192
      local.get 1
      i32.load offset=192
      i32.add
      i32.store offset=192
      local.get 0
      local.get 0
      i32.load offset=196
      local.get 1
      i32.load offset=196
      i32.add
      i32.store offset=196
      i32.const 0
      local.set 2
      local.get 0
      local.get 0
      i32.load8_u offset=200
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=200
      else
        i32.const 0
      end
      i32.const 1
      i32.and
      i32.store8 offset=200
    end
    local.get 2)
  ;; Function 12924
  ;; Public source: CircleOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7494
  (func $fn_12924 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=212
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=76
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12925
  ;; Public source: CircleOp::name() const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7493
  (func $fn_12925 (type 1) (param i32) (result i32)
    i32.const 46190)
  ;; Function 12926
  ;; Public source: CircleOp::~CircleOp() | match: likely
  ;; Initial table slot: 7492
  (func $fn_12926 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load8_u offset=188
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=180
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 76
    i32.add
    call $fn_487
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
  ;; Function 12927
  ;; Public source: CircleOp::~CircleOp() | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7491
  (func $fn_12927 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=188
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=180
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 76
    i32.add
    call $fn_487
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
  ;; Function 12928
  ;; Public source: ButtCapDashedCircleGeometryProcessor::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  ;; Initial table slot: 7490
  (func $fn_12928 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 15
    local.get 1
    i32.load
    local.set 9
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 1
    i32.load offset=8
    local.tee 10
    local.get 1
    i32.load offset=20
    local.tee 7
    call $fn_597
    block  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 8
      i32.load offset=300
      local.tee 11
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 11
      local.get 8
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 8
      i32.load offset=84
      local.get 11
      i32.const 2
      i32.shl
      i32.add
      i32.const 85698
      call $fn_224
      local.get 7
      i32.load8_u offset=124
      local.set 8
      local.get 3
      i32.const 268
      i32.add
      local.tee 5
      local.get 7
      i32.load offset=116
      call $fn_236
      local.set 13
      local.get 3
      i64.const 2
      i64.store offset=180 align=4
      local.get 3
      local.get 8
      i32.store8 offset=176
      local.get 3
      i32.const 188
      i32.add
      local.tee 14
      local.get 13
      call $fn_234
      local.get 3
      i32.const 192
      i32.add
      local.tee 8
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 196
      i32.add
      local.tee 11
      i32.const 1853300
      i32.store
      local.get 13
      call $fn_209
      drop
      local.get 10
      local.get 3
      i32.const 176
      i32.add
      local.tee 13
      i32.const 61875
      i32.const 0
      call $fn_525
      local.get 11
      call $fn_209
      drop
      local.get 8
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 6
      i32.load offset=300
      local.tee 12
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 12
      local.get 6
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=84
      local.get 12
      i32.const 2
      i32.shl
      i32.add
      i32.const 83113
      call $fn_224
      local.get 7
      i32.load8_u offset=140
      local.set 12
      local.get 5
      local.get 7
      i32.load offset=132
      call $fn_236
      local.set 6
      local.get 3
      i64.const 2
      i64.store offset=180 align=4
      local.get 3
      local.get 12
      i32.store8 offset=176
      local.get 14
      local.get 6
      call $fn_234
      local.get 8
      i32.const 1853300
      i32.store
      local.get 11
      i32.const 1853300
      i32.store
      local.get 6
      call $fn_209
      drop
      local.get 10
      local.get 13
      i32.const 34873
      i32.const 1
      call $fn_525
      local.get 11
      call $fn_209
      drop
      local.get 8
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 3
      i32.const 0
      i32.store offset=280
      local.get 3
      i64.const 0
      i64.store offset=272 align=4
      local.get 3
      i32.const 23
      i32.store8 offset=268
      local.get 10
      i32.const 36477
      local.get 5
      i32.const 1
      call $fn_431
      local.get 3
      i32.const 0
      i32.store offset=264
      local.get 3
      i64.const 0
      i64.store offset=256 align=4
      local.get 3
      i32.const 20
      i32.store8 offset=252
      local.get 10
      i32.const 54616
      local.get 3
      i32.const 252
      i32.add
      i32.const 1
      call $fn_431
      local.get 3
      local.get 7
      i32.load offset=132
      i32.store offset=160
      local.get 9
      i32.const 83685
      local.get 3
      i32.const 160
      i32.add
      call $fn_213
      local.get 9
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 9
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 9
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 95946
      call $fn_224
      local.get 3
      local.get 3
      i32.load offset=276
      i32.store offset=144
      local.get 9
      i32.const 94172
      local.get 3
      i32.const 144
      i32.add
      call $fn_213
      local.get 3
      local.get 3
      i32.load offset=260
      i32.store offset=128
      local.get 9
      i32.const 85254
      local.get 3
      i32.const 128
      i32.add
      call $fn_213
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 5
      local.get 3
      local.get 3
      i32.load offset=280
      i32.store offset=112
      local.get 4
      local.get 5
      i32.add
      i32.const 83709
      local.get 3
      i32.const 112
      i32.add
      call $fn_213
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 5
      local.get 3
      local.get 3
      i32.load offset=264
      i32.store offset=96
      local.get 4
      local.get 5
      i32.add
      i32.const 83894
      local.get 3
      i32.const 96
      i32.add
      call $fn_213
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 5
      local.get 3
      local.get 1
      i32.load offset=24
      i32.store offset=80
      local.get 4
      local.get 5
      i32.add
      i32.const 84103
      local.get 3
      i32.const 80
      i32.add
      call $fn_213
      local.get 7
      i32.load8_u offset=108
      local.set 12
      local.get 3
      i32.const 284
      i32.add
      local.tee 5
      local.get 7
      i32.load offset=100
      call $fn_236
      local.set 6
      local.get 3
      i64.const 2
      i64.store offset=180 align=4
      local.get 3
      local.get 12
      i32.store8 offset=176
      local.get 14
      local.get 6
      call $fn_234
      local.get 8
      i32.const 1853300
      i32.store
      local.get 11
      i32.const 1853300
      i32.store
      local.get 6
      call $fn_209
      drop
      local.get 10
      local.get 13
      local.get 1
      i32.load offset=24
      i32.const 1
      call $fn_525
      local.get 11
      call $fn_209
      drop
      local.get 8
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 9
      local.get 2
      local.get 7
      i32.load offset=84
      call $fn_1278
      local.get 1
      i32.load offset=16
      local.set 14
      local.get 7
      i32.load8_u offset=92
      local.set 6
      local.get 13
      local.get 7
      i32.load offset=84
      call $fn_236
      local.set 10
      local.get 3
      i64.const 2
      i64.store offset=232 align=4
      local.get 3
      local.get 6
      i32.store8 offset=228
      local.get 3
      i32.const 240
      i32.add
      local.get 10
      call $fn_234
      local.get 3
      i32.const 244
      i32.add
      local.tee 12
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 248
      i32.add
      local.tee 16
      i32.const 1853300
      i32.store
      local.get 10
      call $fn_209
      drop
      local.get 9
      local.get 15
      local.get 14
      local.get 2
      local.get 3
      i32.const 228
      i32.add
      local.get 7
      i32.const 44
      i32.add
      local.get 0
      i32.const 68
      i32.add
      call $fn_884
      local.get 16
      call $fn_209
      drop
      local.get 12
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 5
      i32.const 61863
      call $fn_236
      local.set 0
      local.get 3
      i64.const 0
      i64.store offset=180 align=4
      local.get 3
      i32.const 13
      i32.store8 offset=176
      local.get 13
      i32.const 12
      i32.or
      local.tee 7
      local.get 0
      call $fn_234
      drop
      local.get 8
      i32.const 1853300
      i32.store
      local.get 11
      i32.const 1853300
      i32.store
      local.get 0
      call $fn_209
      drop
      local.get 5
      i32.const 40881
      call $fn_236
      local.set 0
      local.get 3
      i64.const 0
      i64.store offset=204 align=4
      local.get 3
      i32.const 13
      i32.store8 offset=200
      local.get 3
      i32.const 212
      i32.add
      local.tee 9
      local.get 0
      call $fn_234
      drop
      local.get 3
      i32.const 216
      i32.add
      local.tee 10
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 220
      i32.add
      local.tee 14
      i32.const 1853300
      i32.store
      local.get 0
      call $fn_209
      drop
      local.get 5
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 61839
      call $fn_994
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      i32.const 2
      i32.store offset=172
      local.get 3
      local.get 13
      i32.store offset=168
      local.get 3
      local.get 3
      i64.load offset=168 align=4
      i64.store offset=72
      local.get 4
      i32.add
      i32.const 13
      local.get 3
      i32.load offset=284
      i32.const 8
      i32.add
      local.get 3
      i32.const 72
      i32.add
      i32.const 99072
      call $fn_2826
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 90618
      call $fn_224
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 3
      i32.load offset=284
      i32.const 8
      i32.add
      local.tee 2
      i32.store offset=64
      local.get 3
      local.get 2
      i32.store offset=68
      local.get 4
      i32.add
      i32.const 2583
      local.get 3
      i32.const -64
      i32.sub
      call $fn_213
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 3
      i32.load offset=284
      i32.const 8
      i32.add
      local.tee 2
      i32.store offset=48
      local.get 3
      local.get 2
      i32.store offset=52
      local.get 4
      i32.add
      i32.const 3113
      local.get 3
      i32.const 48
      i32.add
      call $fn_213
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 3
      i32.load offset=284
      i32.const 8
      i32.add
      local.tee 0
      i32.store offset=32
      local.get 3
      local.get 0
      i32.store offset=36
      local.get 3
      local.get 0
      i32.store offset=16
      local.get 3
      local.get 0
      i32.store offset=20
      local.get 3
      local.get 0
      i32.store offset=24
      local.get 3
      local.get 0
      i32.store offset=28
      local.get 4
      i32.add
      i32.const 86369
      local.get 3
      i32.const 16
      i32.add
      call $fn_213
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store
      local.get 4
      i32.add
      i32.const 97859
      local.get 3
      call $fn_213
      local.get 5
      call $fn_209
      drop
      local.get 14
      call $fn_209
      drop
      local.get 10
      call $fn_209
      drop
      local.get 9
      call $fn_209
      drop
      local.get 11
      call $fn_209
      drop
      local.get 8
      call $fn_209
      drop
      local.get 7
      call $fn_209
      drop
      local.get 3
      i32.const 288
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12929
  ;; Initial table slot: 7487
  (func $fn_12929 (type 3) (param i32 i32) (result i32)
    i32.const 72
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 72
    memory.fill
    local.get 0
    i32.const -1
    i32.store offset=68
    local.get 0
    i32.const 1840404
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12930
  ;; Public source: ButtCapDashedCircleGeometryProcessor::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7486
  (func $fn_12930 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 44
    i32.add
    local.set 5
    local.get 0
    i32.load offset=80
    local.set 3
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=79
        br_if 0 (;@2;)
        local.get 3
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 3
          i32.store offset=80
        end
        i32.const 0
        local.get 3
        i32.const 15
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 3
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 3
          i32.store offset=80
        end
        local.get 3
        i32.const 12
        i32.and
        br_if 0 (;@2;)
        i32.const 1
        br 1 (;@1;)
      end
      local.get 3
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 5
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 5
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 5
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 3
        i32.store offset=80
      end
      i32.const 3
      i32.const 2
      local.get 3
      i32.const 8
      i32.and
      select
    end
    local.set 0
    local.get 4
    i32.const 15
    i32.store offset=12
    local.get 4
    i32.const 60002
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 4
    local.get 4
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 2
    local.get 0
    local.get 4
    local.get 1
    call_indirect (type 6)
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12931
  ;; Public source: portable::div_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 610
  (func $fn_12931 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    local.get 14
    v128.load
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=48
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
    v128.store
    local.get 14
    local.get 14
    v128.load offset=16
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=64
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
    v128.store offset=16
    local.get 14
    local.get 14
    v128.load offset=32
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=80
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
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
  ;; Function 12932
  ;; Public source: ButtCapDashedCircleGeometryProcessor::name() const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7485
  (func $fn_12932 (type 1) (param i32) (result i32)
    i32.const 38696)
  ;; Function 12933
  ;; Public source: ButtCapDashedCircleOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  ;; Initial table slot: 7483
  (func $fn_12933 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=168
        local.tee 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_632
        local.get 0
        i32.load offset=168
        local.tee 2
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=28
      local.get 3
      local.get 1
      local.get 2
      i32.load offset=132
      i32.load offset=20
      local.get 0
      i32.load offset=152
      local.get 3
      i32.const 28
      i32.add
      local.get 3
      i32.const 24
      i32.add
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 10)
      i32.store offset=20
      block  ;; label = @2
        local.get 3
        i32.load offset=20
        i32.eqz
        if  ;; label = @3
          i32.const 116476
          i32.const 0
          call $fn_231
          br 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.store offset=16
        local.get 3
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=156
          local.get 3
          i32.const 16
          i32.add
          local.get 3
          i32.const 12
          i32.add
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 8)
          local.tee 14
          i32.eqz
          if  ;; label = @4
            i32.const 116524
            i32.const 0
            call $fn_231
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=144
          local.tee 4
          if  ;; label = @4
            local.get 0
            i32.load offset=140
            local.tee 5
            local.get 4
            i32.const 56
            i32.mul
            i32.add
            local.set 15
            local.get 14
            local.set 4
            loop  ;; label = @5
              local.get 5
              f32.load offset=28
              local.tee 19
              f32.const 0x0p+0 (;=0;)
              f32.lt
              local.set 9
              local.get 5
              f32.load offset=32
              local.tee 23
              f32.neg
              local.set 25
              local.get 5
              f32.load offset=16
              local.set 28
              local.get 5
              f32.load offset=20
              local.set 26
              local.get 5
              f32.load offset=36
              local.set 21
              local.get 5
              f32.load offset=24
              local.set 22
              block (result i32)  ;; label = @6
                local.get 0
                i32.load8_u offset=160
                local.tee 10
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.load offset=12
                  local.set 11
                  local.get 5
                  i32.load offset=8
                  local.set 12
                  local.get 5
                  i32.load offset=4
                  local.set 13
                  local.get 5
                  i32.load
                  br 1 (;@6;)
                end
                local.get 5
                call $fn_449
              end
              local.set 7
              local.get 5
              f32.load offset=44
              local.set 17
              local.get 5
              f32.load offset=52
              local.set 24
              local.get 5
              f32.load offset=48
              local.set 18
              local.get 5
              f32.load offset=40
              local.set 20
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 17
              f64.promote_f32
              local.get 24
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              local.tee 24
              local.get 18
              local.get 20
              f32.sub
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.tee 17
              f32.sub
              local.tee 29
              f32.store offset=4 align=1
              local.get 2
              local.get 17
              f32.const -0x1.a8279ap-2 (;=-0.414214;)
              f32.mul
              local.tee 30
              local.get 20
              f64.promote_f32
              local.get 18
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              local.tee 27
              f32.add
              local.tee 31
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store align=1
              local.get 10
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 13
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 12
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 11
                i32.store align=1
              end
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              f32.const 0x1p+0 (;=1;)
              f32.const -0x1p+0 (;=-1;)
              local.get 9
              select
              local.tee 32
              f32.store offset=4 align=1
              local.get 2
              i32.const -1093397555
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 5
              i32.load offset=16
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 26
              local.get 28
              f32.div
              local.tee 18
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 16
              i32.add
              i32.store offset=20
              local.get 2
              local.get 21
              f32.store offset=12 align=1
              local.get 2
              local.get 25
              local.get 23
              local.get 9
              select
              local.tee 20
              f32.store offset=8 align=1
              local.get 2
              local.get 19
              f32.neg
              local.get 19
              local.get 9
              select
              local.tee 19
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 29
              f32.store offset=4 align=1
              local.get 2
              local.get 17
              f32.const 0x1.a8279ap-2 (;=0.414214;)
              f32.mul
              local.tee 23
              local.get 27
              f32.add
              local.tee 25
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store align=1
              local.get 10
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 13
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 12
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 11
                i32.store align=1
              end
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 32
              f32.store offset=4 align=1
              local.get 2
              i32.const 1054086093
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 5
              i32.load offset=16
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 18
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 16
              i32.add
              i32.store offset=20
              local.get 2
              local.get 21
              f32.store offset=12 align=1
              local.get 2
              local.get 20
              f32.store offset=8 align=1
              local.get 2
              local.get 19
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 30
              local.get 24
              f32.add
              local.tee 28
              f32.store offset=4 align=1
              local.get 2
              local.get 17
              local.get 27
              f32.add
              local.tee 26
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store align=1
              local.get 10
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 13
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 12
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 11
                i32.store align=1
              end
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              f32.const 0x1.a8279ap-2 (;=0.414214;)
              f32.const -0x1.a8279ap-2 (;=-0.414214;)
              local.get 9
              select
              local.tee 29
              f32.store offset=4 align=1
              local.get 2
              i32.const 1065353216
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 5
              i32.load offset=16
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 18
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 16
              i32.add
              i32.store offset=20
              local.get 2
              local.get 21
              f32.store offset=12 align=1
              local.get 2
              local.get 20
              f32.store offset=8 align=1
              local.get 2
              local.get 19
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 23
              local.get 24
              f32.add
              local.tee 23
              f32.store offset=4 align=1
              local.get 2
              local.get 26
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store align=1
              local.get 10
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 13
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 12
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 11
                i32.store align=1
              end
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              f32.const -0x1.a8279ap-2 (;=-0.414214;)
              f32.const 0x1.a8279ap-2 (;=0.414214;)
              local.get 9
              select
              local.tee 26
              f32.store offset=4 align=1
              local.get 2
              i32.const 1065353216
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 5
              i32.load offset=16
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 18
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 16
              i32.add
              i32.store offset=20
              local.get 2
              local.get 21
              f32.store offset=12 align=1
              local.get 2
              local.get 20
              f32.store offset=8 align=1
              local.get 2
              local.get 19
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 17
              local.get 24
              f32.add
              local.tee 30
              f32.store offset=4 align=1
              local.get 2
              local.get 25
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store align=1
              local.get 10
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 13
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 12
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 11
                i32.store align=1
              end
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              f32.const -0x1p+0 (;=-1;)
              f32.const 0x1p+0 (;=1;)
              local.get 9
              select
              local.tee 25
              f32.store offset=4 align=1
              local.get 2
              i32.const 1054086093
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 5
              i32.load offset=16
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 18
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 16
              i32.add
              i32.store offset=20
              local.get 2
              local.get 21
              f32.store offset=12 align=1
              local.get 2
              local.get 20
              f32.store offset=8 align=1
              local.get 2
              local.get 19
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 30
              f32.store offset=4 align=1
              local.get 2
              local.get 31
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store align=1
              local.get 10
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 13
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 12
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 11
                i32.store align=1
              end
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 25
              f32.store offset=4 align=1
              local.get 2
              i32.const -1093397555
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 5
              i32.load offset=16
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 18
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 16
              i32.add
              i32.store offset=20
              local.get 2
              local.get 21
              f32.store offset=12 align=1
              local.get 2
              local.get 20
              f32.store offset=8 align=1
              local.get 2
              local.get 19
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 23
              f32.store offset=4 align=1
              local.get 2
              local.get 27
              local.get 17
              f32.sub
              local.tee 17
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store align=1
              local.get 10
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 13
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 12
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 11
                i32.store align=1
              end
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 26
              f32.store offset=4 align=1
              local.get 2
              i32.const -1082130432
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 5
              i32.load offset=16
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 18
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 16
              i32.add
              i32.store offset=20
              local.get 2
              local.get 21
              f32.store offset=12 align=1
              local.get 2
              local.get 20
              f32.store offset=8 align=1
              local.get 2
              local.get 19
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 28
              f32.store offset=4 align=1
              local.get 2
              local.get 17
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store align=1
              local.get 10
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 13
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 12
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 2
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 2
                local.get 11
                i32.store align=1
              end
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 8
              i32.add
              i32.store offset=20
              local.get 2
              local.get 29
              f32.store offset=4 align=1
              local.get 2
              i32.const -1082130432
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 5
              i32.load offset=16
              i32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 4
              i32.add
              i32.store offset=20
              local.get 2
              local.get 18
              f32.store align=1
              local.get 3
              local.get 3
              i32.load offset=20
              local.tee 2
              i32.const 16
              i32.add
              i32.store offset=20
              local.get 2
              local.get 21
              f32.store offset=12 align=1
              local.get 2
              local.get 20
              f32.store offset=8 align=1
              local.get 2
              local.get 19
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 5
                f32.load offset=20
                local.set 17
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 6
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 6
                local.get 17
                local.get 2
                i32.const 3
                i32.shl
                i32.const 863244
                i32.add
                local.tee 16
                f32.load offset=4
                local.tee 23
                f32.mul
                local.get 24
                f32.add
                f32.store offset=4 align=1
                local.get 6
                local.get 17
                local.get 16
                f32.load
                local.tee 17
                f32.mul
                local.get 27
                f32.add
                f32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 6
                local.get 7
                i32.store align=1
                local.get 10
                if  ;; label = @7
                  local.get 3
                  local.get 3
                  i32.load offset=20
                  local.tee 6
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 6
                  local.get 13
                  i32.store align=1
                  local.get 3
                  local.get 3
                  i32.load offset=20
                  local.tee 6
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 6
                  local.get 12
                  i32.store align=1
                  local.get 3
                  local.get 3
                  i32.load offset=20
                  local.tee 6
                  i32.const 4
                  i32.add
                  i32.store offset=20
                  local.get 6
                  local.get 11
                  i32.store align=1
                end
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 6
                i32.const 8
                i32.add
                i32.store offset=20
                local.get 6
                local.get 18
                local.get 17
                f32.mul
                f32.store align=1
                local.get 6
                local.get 18
                local.get 23
                f32.neg
                local.get 23
                local.get 9
                select
                f32.mul
                f32.store offset=4 align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 6
                local.get 5
                i32.load offset=16
                i32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=20
                local.get 6
                local.get 18
                f32.store align=1
                local.get 3
                local.get 3
                i32.load offset=20
                local.tee 6
                i32.const 16
                i32.add
                i32.store offset=20
                local.get 6
                local.get 21
                f32.store offset=12 align=1
                local.get 6
                local.get 20
                f32.store offset=8 align=1
                local.get 6
                local.get 19
                f32.store offset=4 align=1
                local.get 6
                local.get 22
                f32.store align=1
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                i32.const 8
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 4
              local.get 8
              i32.store16 offset=86
              local.get 4
              local.get 8
              i32.store16 offset=6
              local.get 4
              local.get 8
              i32.store16
              local.get 4
              local.get 8
              i32.const 15
              i32.or
              local.tee 2
              i32.store16 offset=94
              local.get 4
              local.get 8
              i32.const 8
              i32.or
              local.tee 10
              i32.store16 offset=92
              local.get 4
              local.get 8
              i32.const 7
              i32.or
              local.tee 7
              i32.store16 offset=90
              local.get 4
              local.get 10
              i32.store16 offset=88
              local.get 4
              local.get 7
              i32.store16 offset=84
              local.get 4
              local.get 8
              i32.const 14
              i32.or
              local.tee 9
              i32.store16 offset=82
              local.get 4
              local.get 2
              i32.store16 offset=80
              local.get 4
              local.get 8
              i32.const 6
              i32.or
              local.tee 6
              i32.store16 offset=78
              local.get 4
              local.get 2
              i32.store16 offset=76
              local.get 4
              local.get 7
              i32.store16 offset=74
              local.get 4
              local.get 6
              i32.store16 offset=72
              local.get 4
              local.get 8
              i32.const 13
              i32.or
              local.tee 2
              i32.store16 offset=70
              local.get 4
              local.get 9
              i32.store16 offset=68
              local.get 4
              local.get 8
              i32.const 5
              i32.or
              local.tee 7
              i32.store16 offset=66
              local.get 4
              local.get 9
              i32.store16 offset=64
              local.get 4
              local.get 6
              i32.store16 offset=62
              local.get 4
              local.get 7
              i32.store16 offset=60
              local.get 4
              local.get 8
              i32.const 12
              i32.or
              local.tee 9
              i32.store16 offset=58
              local.get 4
              local.get 2
              i32.store16 offset=56
              local.get 4
              local.get 8
              i32.const 4
              i32.or
              local.tee 6
              i32.store16 offset=54
              local.get 4
              local.get 2
              i32.store16 offset=52
              local.get 4
              local.get 7
              i32.store16 offset=50
              local.get 4
              local.get 6
              i32.store16 offset=48
              local.get 4
              local.get 8
              i32.const 11
              i32.or
              local.tee 2
              i32.store16 offset=46
              local.get 4
              local.get 9
              i32.store16 offset=44
              local.get 4
              local.get 8
              i32.const 3
              i32.or
              local.tee 7
              i32.store16 offset=42
              local.get 4
              local.get 9
              i32.store16 offset=40
              local.get 4
              local.get 6
              i32.store16 offset=38
              local.get 4
              local.get 7
              i32.store16 offset=36
              local.get 4
              local.get 8
              i32.const 10
              i32.or
              local.tee 9
              i32.store16 offset=34
              local.get 4
              local.get 2
              i32.store16 offset=32
              local.get 4
              local.get 8
              i32.const 2
              i32.or
              local.tee 6
              i32.store16 offset=30
              local.get 4
              local.get 2
              i32.store16 offset=28
              local.get 4
              local.get 7
              i32.store16 offset=26
              local.get 4
              local.get 6
              i32.store16 offset=24
              local.get 4
              local.get 8
              i32.const 9
              i32.or
              local.tee 2
              i32.store16 offset=22
              local.get 4
              local.get 9
              i32.store16 offset=20
              local.get 4
              local.get 8
              i32.const 1
              i32.or
              local.tee 7
              i32.store16 offset=18
              local.get 4
              local.get 9
              i32.store16 offset=16
              local.get 4
              local.get 6
              i32.store16 offset=14
              local.get 4
              local.get 7
              i32.store16 offset=12
              local.get 4
              local.get 10
              i32.store16 offset=10
              local.get 4
              local.get 2
              i32.store16 offset=8
              local.get 4
              local.get 2
              i32.store16 offset=4
              local.get 4
              local.get 7
              i32.store16 offset=2
              local.get 8
              i32.const 16
              i32.add
              local.set 8
              local.get 4
              i32.const 96
              i32.add
              local.set 4
              local.get 5
              i32.const 56
              i32.add
              local.tee 5
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          local.tee 4
          i32.const 45
          i32.const 4
          call $fn_261
          local.set 1
          local.get 4
          i32.load offset=4
          local.set 5
          local.get 4
          local.get 1
          i32.const 40
          i32.add
          i32.store offset=4
          local.get 4
          i32.const 7383
          local.get 1
          local.get 5
          i32.sub
          call $fn_262
          local.get 1
          i64.const 0
          i64.store offset=32 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          local.get 1
          i32.store offset=164
          local.get 3
          i32.load offset=16
          local.set 4
          local.get 3
          i32.const 0
          i32.store offset=16
          local.get 0
          i32.load offset=156
          local.set 5
          local.get 0
          i32.load16_u offset=152
          local.set 8
          local.get 3
          i32.load offset=28
          local.set 10
          local.get 3
          i32.const 0
          i32.store offset=28
          local.get 1
          i32.load
          local.set 0
          local.get 3
          i32.load offset=12
          local.set 11
          local.get 3
          i32.load offset=24
          local.set 12
          local.get 1
          local.get 4
          i32.store
          i32.const 0
          local.set 2
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=12
            call_indirect (type 0)
            local.get 1
            i32.load offset=28
            local.set 2
          end
          local.get 1
          local.get 10
          i32.store offset=28
          local.get 1
          i32.const 0
          i32.store8 offset=24
          local.get 1
          local.get 8
          i32.const 1
          i32.sub
          i32.store16 offset=22
          local.get 1
          i32.const 0
          i32.store16 offset=20
          local.get 1
          local.get 11
          i32.store offset=16
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 5
          i32.store offset=4
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 1
          local.get 12
          i32.store offset=36
        end
        local.get 3
        i32.load offset=16
        local.tee 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 14
        i32.const 0
        i32.ne
        local.set 4
      end
      local.get 3
      i32.load offset=28
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12934
  ;; Public source: ButtCapDashedCircleOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  ;; Initial table slot: 7482
  (func $fn_12934 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    local.get 0
    i32.const 36
    i32.add
    call $fn_303
    local.get 10
    i32.load8_u offset=40
    if  ;; label = @1
      local.get 10
      v128.load
      local.set 14
      local.get 10
      v128.load offset=16
      local.set 15
      local.get 10
      f32.load offset=32
      local.set 16
      local.get 10
      i32.load offset=36
      local.set 11
      local.get 0
      i32.load8_u offset=160
      local.set 12
      local.get 2
      i32.const 153
      i32.const 4
      call $fn_261
      local.set 9
      local.get 2
      i32.load offset=4
      local.set 13
      local.get 2
      local.get 9
      i32.const 148
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 7435
      local.get 9
      local.get 13
      i32.sub
      call $fn_262
      local.get 9
      i32.const 5
      i32.store offset=4
      local.get 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=4
      local.get 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=4
      local.get 9
      i32.const 0
      i32.store offset=40
      local.get 9
      i32.const 1835588
      i32.store
      local.get 9
      i32.const 1
      i32.store offset=144
      local.get 9
      i32.const 16
      i32.store8 offset=140
      local.get 9
      i32.const 3
      i32.store offset=136
      local.get 9
      i32.const 34884
      i32.store offset=132
      local.get 9
      i32.const 1
      i32.store offset=128
      local.get 9
      i32.const 16
      i32.store8 offset=124
      local.get 9
      i32.const 3
      i32.store offset=120
      local.get 9
      i32.const 61886
      i32.store offset=116
      local.get 9
      i32.const 1
      i32.store offset=112
      local.get 9
      i32.const 23
      i32.store8 offset=108
      local.get 9
      i32.const 3
      i32.const 17
      local.get 12
      select
      i32.store offset=104
      local.get 9
      i32.const 39275
      i32.store offset=100
      local.get 9
      i32.const 1
      i32.store offset=96
      local.get 9
      i32.const 14
      i32.store8 offset=92
      local.get 9
      i32.const 1
      i32.store offset=88
      local.get 9
      i32.const 47239
      i32.store offset=84
      local.get 9
      local.get 11
      i32.store offset=80
      local.get 9
      local.get 16
      f32.store offset=76
      local.get 9
      local.get 15
      v128.store offset=60 align=4
      local.get 9
      local.get 14
      v128.store offset=44 align=4
      local.get 9
      i32.const 1840372
      i32.store
      local.get 9
      i32.const 8
      i32.add
      local.get 9
      i32.const 84
      i32.add
      i32.const 4
      call $fn_501
      local.get 0
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 9
      i32.const 0
      local.get 7
      local.get 8
      call $fn_1162
      i32.store offset=168
    end
    local.get 10
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12935
  ;; Public source: ButtCapDashedCircleOp::programInfo() | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7481
  (func $fn_12935 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=168)
  ;; Function 12936
  ;; Public source: ButtCapDashedCircleOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7479
  (func $fn_12936 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=144
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 76
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=140
    local.get 1
    i32.const 160
    i32.add
    call $fn_1268)
  ;; Function 12937
  ;; Public source: ButtCapDashedCircleOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7478
  (func $fn_12937 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=164
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=168
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=216
    local.get 3
    local.get 2
    call $fn_481
    local.get 3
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
    i32.load offset=168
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
    local.get 1
    local.get 0
    i32.load offset=164
    call $fn_704)
  ;; Function 12938
  ;; Public source: ButtCapDashedCircleOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7477
  (func $fn_12938 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=152
      local.get 0
      i32.load offset=152
      i32.add
      i32.const 65536
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      i32.const 76
      i32.add
      i32.const 0
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=81
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        i32.const 36
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=144
      local.set 3
      local.get 1
      i32.load offset=140
      local.set 8
      global.get 0
      i32.const 32
      i32.sub
      local.tee 7
      global.set 0
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=148
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=144
        local.tee 2
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=140
          local.set 6
          br 1 (;@2;)
        end
        i32.const 76695844
        local.get 2
        i32.sub
        local.get 3
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=144
          local.set 2
        end
        local.get 7
        i64.const 76695844
        i64.store offset=24
        local.get 7
        i32.const 56
        i32.store offset=16
        local.get 7
        i32.const 8
        i32.add
        local.get 7
        i32.const 16
        i32.add
        local.get 2
        local.get 3
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 7
        i32.load offset=12
        local.set 5
        local.get 7
        i32.load offset=8
        local.set 6
        block  ;; label = @3
          local.get 0
          i32.load offset=144
          i32.const 56
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 0
          i32.load offset=140
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=148
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=140
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 6
        i32.store offset=140
        local.get 0
        local.get 5
        i32.const 56
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=148
        local.get 0
        i32.load offset=144
        local.set 2
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      i32.store offset=144
      local.get 6
      local.get 2
      i32.const 56
      i32.mul
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 3
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 2147483644
          i32.and
          local.set 11
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 56
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            v128.load align=4
            v128.store align=4
            local.get 5
            local.get 4
            i64.load offset=48 align=4
            i64.store offset=48 align=4
            local.get 5
            local.get 4
            v128.load offset=32 align=4
            v128.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 6
            local.get 2
            i32.const 1
            i32.or
            i32.const 56
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i64.load offset=48 align=4
            i64.store offset=48 align=4
            local.get 5
            local.get 4
            v128.load offset=32 align=4
            v128.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 6
            local.get 2
            i32.const 2
            i32.or
            i32.const 56
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i64.load offset=48 align=4
            i64.store offset=48 align=4
            local.get 5
            local.get 4
            v128.load offset=32 align=4
            v128.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 6
            local.get 2
            i32.const 3
            i32.or
            i32.const 56
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i64.load offset=48 align=4
            i64.store offset=48 align=4
            local.get 5
            local.get 4
            v128.load offset=32 align=4
            v128.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 3
        i32.and
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 6
          local.get 2
          i32.const 56
          i32.mul
          local.tee 5
          i32.add
          local.tee 3
          local.get 5
          local.get 8
          i32.add
          local.tee 5
          v128.load align=4
          v128.store align=4
          local.get 3
          local.get 5
          i64.load offset=48 align=4
          i64.store offset=48 align=4
          local.get 3
          local.get 5
          v128.load offset=32 align=4
          v128.store offset=32 align=4
          local.get 3
          local.get 5
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 10
          i32.const 1
          i32.add
          local.tee 10
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 32
      i32.add
      global.set 0
      local.get 0
      local.get 0
      i32.load offset=152
      local.get 1
      i32.load offset=152
      i32.add
      i32.store offset=152
      local.get 0
      local.get 0
      i32.load offset=156
      local.get 1
      i32.load offset=156
      i32.add
      i32.store offset=156
      local.get 0
      local.get 0
      i32.load8_u offset=160
      local.get 1
      i32.load8_u offset=160
      i32.or
      i32.store8 offset=160
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 12939
  ;; Public source: ButtCapDashedCircleOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7476
  (func $fn_12939 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=168
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=76
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12940
  ;; Public source: ButtCapDashedCircleOp::name() const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7475
  (func $fn_12940 (type 1) (param i32) (result i32)
    i32.const 46174)
  ;; Function 12941
  ;; Public source: portable::div_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 609
  (func $fn_12941 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    local.get 14
    v128.load
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=32
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
    v128.store
    local.get 14
    local.get 14
    v128.load offset=16
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=48
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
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
  ;; Function 12942
  ;; Public source: EllipseGeometryProcessor::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  ;; Initial table slot: 7472
  (func $fn_12942 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 12
    local.get 1
    i32.load
    local.set 6
    local.get 1
    i32.load offset=8
    local.tee 7
    local.get 1
    i32.load offset=20
    local.tee 5
    call $fn_597
    local.get 5
    i32.load8_u offset=149
    local.set 4
    local.get 3
    i32.const 0
    i32.store offset=280
    local.get 3
    i64.const 0
    i64.store offset=272 align=4
    local.get 3
    local.get 4
    i32.const 14
    i32.or
    i32.store8 offset=268
    local.get 7
    i32.const 32986
    local.get 3
    i32.const 268
    i32.add
    i32.const 0
    call $fn_431
    local.get 5
    i32.load offset=76
    local.set 4
    local.get 3
    local.get 3
    i32.load offset=276
    i32.store offset=192
    local.get 3
    local.get 4
    i32.store offset=196
    local.get 6
    i32.const 83820
    local.get 3
    i32.const 192
    i32.add
    call $fn_213
    local.get 3
    i32.const 0
    i32.store offset=264
    local.get 3
    i64.const 0
    i64.store offset=256 align=4
    local.get 3
    i32.const 16
    i32.store8 offset=252
    local.get 7
    i32.const 54056
    local.get 3
    i32.const 252
    i32.add
    i32.const 0
    call $fn_431
    local.get 5
    i32.load offset=92
    local.set 4
    local.get 3
    local.get 3
    i32.load offset=260
    i32.store offset=176
    local.get 3
    local.get 4
    i32.store offset=180
    local.get 6
    i32.const 83820
    local.get 3
    i32.const 176
    i32.add
    call $fn_213
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 9
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=160
    local.get 4
    local.get 9
    i32.add
    i32.const 84103
    local.get 3
    i32.const 160
    i32.add
    call $fn_213
    local.get 5
    i32.load8_u offset=68
    local.set 8
    local.get 3
    i32.const 284
    i32.add
    local.get 5
    i32.load offset=60
    call $fn_236
    local.set 9
    local.get 3
    i64.const 2
    i64.store offset=232 align=4
    local.get 3
    local.get 8
    i32.store8 offset=228
    local.get 3
    i32.const 240
    i32.add
    local.get 9
    call $fn_234
    local.get 3
    i32.const 244
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 248
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 9
    call $fn_209
    drop
    local.get 7
    local.get 3
    i32.const 228
    i32.add
    local.tee 7
    local.get 1
    i32.load offset=24
    i32.const 0
    call $fn_525
    local.get 11
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 6
    local.get 2
    local.get 5
    i32.load offset=44
    call $fn_1278
    local.get 1
    i32.load offset=16
    local.set 9
    local.get 5
    i32.load8_u offset=52
    local.set 8
    local.get 7
    local.get 5
    i32.load offset=44
    call $fn_236
    local.set 7
    local.get 3
    i64.const 2
    i64.store offset=208 align=4
    local.get 3
    local.get 8
    i32.store8 offset=204
    local.get 3
    i32.const 216
    i32.add
    local.get 7
    call $fn_234
    local.get 3
    i32.const 220
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 224
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 7
    call $fn_209
    drop
    local.get 6
    local.get 12
    local.get 9
    local.get 2
    local.get 3
    i32.const 204
    i32.add
    local.get 5
    i32.const 108
    i32.add
    local.get 0
    i32.const 68
    i32.add
    call $fn_884
    local.get 11
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=280
    i32.store offset=144
    local.get 4
    i32.add
    i32.const 81474
    local.get 3
    i32.const 144
    i32.add
    call $fn_213
    local.get 5
    i32.load8_u offset=148
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 3
      i32.load offset=264
      i32.store offset=128
      local.get 4
      i32.add
      i32.const 81457
      local.get 3
      i32.const 128
      i32.add
      call $fn_213
    end
    block  ;; label = @1
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 90272
      call $fn_224
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 5
        i32.load8_u offset=149
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load offset=280
          i32.store offset=96
          local.get 3
          local.get 3
          i32.load offset=264
          i32.store offset=100
          local.get 0
          i32.const 91837
          local.get 3
          i32.const 96
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.load offset=264
        i32.store offset=112
        local.get 0
        i32.const 81425
        local.get 3
        i32.const 112
        i32.add
        call $fn_213
      end
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 97610
      call $fn_224
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.ge_s
      local.get 2
      local.get 0
      i32.load offset=88
      i32.lt_s
      i32.and
      local.set 6
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.load8_u
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.eqz
          br_if 2 (;@1;)
          i32.const 98690
          br 1 (;@2;)
        end
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
        i32.const 99304
      end
      local.set 6
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.get 6
      call $fn_224
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 5
        i32.load8_u offset=149
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load offset=280
          i32.store offset=80
          local.get 0
          i32.const 93945
          local.get 3
          i32.const 80
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 93988
        call $fn_224
      end
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 95523
      call $fn_224
      local.get 5
      i32.load8_u offset=148
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=280
        i32.store offset=64
        local.get 3
        local.get 3
        i32.load offset=264
        i32.store offset=68
        local.get 4
        i32.add
        i32.const 82427
        local.get 3
        i32.const -64
        i32.sub
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 90278
        call $fn_224
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.set 0
        block  ;; label = @3
          local.get 5
          i32.load8_u offset=149
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=280
            i32.store offset=32
            local.get 3
            local.get 3
            i32.load offset=264
            i32.store offset=36
            local.get 0
            i32.const 93746
            local.get 3
            i32.const 32
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load offset=264
          i32.store offset=48
          local.get 0
          i32.const 82449
          local.get 3
          i32.const 48
          i32.add
          call $fn_213
        end
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 97616
        call $fn_224
        local.get 1
        i32.load offset=16
        i32.load8_u
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 99304
          call $fn_224
        end
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.set 0
        block  ;; label = @3
          local.get 5
          i32.load8_u offset=149
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=280
            i32.store offset=16
            local.get 0
            i32.const 93951
            local.get 3
            i32.const 16
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 93994
          call $fn_224
        end
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 95613
        call $fn_224
      end
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store
      local.get 4
      i32.add
      i32.const 103227
      local.get 3
      call $fn_213
      local.get 3
      i32.const 288
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12943
  ;; Initial table slot: 7469
  (func $fn_12943 (type 3) (param i32 i32) (result i32)
    i32.const 72
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 72
    memory.fill
    local.get 0
    i32.const -1
    i32.store offset=68
    local.get 0
    i32.const 1840272
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12944
  ;; Public source: EllipseGeometryProcessor::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7468
  (func $fn_12944 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load8_u offset=148
    local.set 4
    local.get 3
    i32.const 7
    i32.store offset=28
    local.get 3
    i32.const 66005
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    i32.const 1
    local.get 4
    local.get 3
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.const 108
    i32.add
    local.set 5
    local.get 0
    i32.load offset=144
    local.set 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=79
        br_if 0 (;@2;)
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 4
          i32.store offset=144
        end
        i32.const 0
        local.get 4
        i32.const 15
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 4
          i32.store offset=144
        end
        local.get 4
        i32.const 12
        i32.and
        br_if 0 (;@2;)
        i32.const 1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 5
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 5
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 5
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 4
        i32.store offset=144
      end
      i32.const 3
      i32.const 2
      local.get 4
      i32.const 8
      i32.and
      select
    end
    local.set 0
    local.get 3
    i32.const 15
    i32.store offset=20
    local.get 3
    i32.const 60002
    i32.store offset=16
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=16 align=4
    i64.store
    local.get 2
    i32.const 2
    local.get 0
    local.get 3
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12945
  ;; Public source: EllipseGeometryProcessor::name() const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7467
  (func $fn_12945 (type 1) (param i32) (result i32)
    i32.const 38671)
  ;; Function 12946
  ;; Public source: EllipticalRRectOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: likely
  ;; Initial table slot: 7465
  (func $fn_12946 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=152
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_632
        local.get 0
        i32.load offset=152
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=84
      local.set 11
      local.get 1
      local.get 1
      i32.load
      i32.load offset=88
      call_indirect (type 1)
      local.set 3
      block  ;; label = @2
        i32.const 1868780
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868780
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1868780
        i32.const 257
        i32.store16 align=1
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 1868848
            i32.atomic.load8_u
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 1 (;@3;)
          end
          i32.const 1868848
          i32.const 0
          i32.const 1
          i32.atomic.rmw8.cmpxchg_u
          br_if 0 (;@3;)
          i32.const 1868772
          i64.const 0
          i64.store align=4
          i32.const 1868740
          i64.const 0
          i64.store align=4
          i32.const 1868736
          i32.const 1868740
          i32.store
          call $fn_514
          local.set 4
          i32.const 1868736
          i32.load
          local.tee 5
          i32.const 1868740
          i32.ne
          if  ;; label = @4
            local.get 5
            call $free_if_nonzero_208
          end
          i32.const 1868776
          i32.const 0
          i32.store
          i32.const 1868744
          local.get 4
          i32.store
          i32.const 1868736
          i32.const 1868740
          i32.store
          i32.const 1868740
          i32.const 1868744
          i32.const 4
          i32.const 0
          call $fn_250
          i32.store
          i32.const 1868848
          i32.const 2
          i32.atomic.store8
          br 1 (;@2;)
        end
        loop  ;; label = @3
          i32.const 1868848
          i32.atomic.load8_u
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        i32.const 1868788
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868788
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1868784
        i32.const 1868736
        i32.store
        i32.const 1868788
        i32.const 257
        i32.store16 align=1
      end
      block  ;; label = @2
        i32.const 1868836
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868836
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1868836
        i32.const 257
        i32.store16 align=1
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            i32.const 1868849
            i32.atomic.load8_u
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 1 (;@3;)
          end
          i32.const 1868849
          i32.const 0
          i32.const 1
          i32.atomic.rmw8.cmpxchg_u
          br_if 0 (;@3;)
          i32.const 1868828
          i64.const 0
          i64.store align=4
          i32.const 1868796
          i64.const 0
          i64.store align=4
          i32.const 1868792
          i32.const 1868796
          i32.store
          call $fn_514
          local.set 4
          i32.const 1868792
          i32.load
          local.tee 5
          i32.const 1868796
          i32.ne
          if  ;; label = @4
            local.get 5
            call $free_if_nonzero_208
          end
          i32.const 1868832
          i32.const 0
          i32.store
          i32.const 1868800
          local.get 4
          i32.store
          i32.const 1868792
          i32.const 1868796
          i32.store
          i32.const 1868796
          i32.const 1868800
          i32.const 4
          i32.const 0
          call $fn_250
          i32.store
          i32.const 1868849
          i32.const 2
          i32.atomic.store8
          br 1 (;@2;)
        end
        loop  ;; label = @3
          i32.const 1868849
          i32.atomic.load8_u
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        i32.const 1868844
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868844
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1868840
        i32.const 1868792
        i32.store
        i32.const 1868844
        i32.const 257
        i32.store16 align=1
      end
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 11
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 10
            i32.const 16
            i32.add
            local.get 3
            i32.const 1868840
            i32.load
            local.tee 5
            call $fn_883
            local.get 10
            local.get 10
            i32.load offset=16
            local.tee 4
            i32.store offset=28
            local.get 4
            if  ;; label = @5
              i32.const 54
              local.set 11
              local.get 4
              i32.const 140
              i32.add
              br 2 (;@3;)
            end
            i32.const 54
            local.set 11
            local.get 10
            i32.const 28
            i32.add
            local.get 3
            i32.const 863072
            i32.const 54
            i32.const 256
            i32.const 16
            local.get 5
            call $fn_992
            local.get 10
            i32.load offset=28
            local.tee 3
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            i32.const 140
            i32.add
            br 1 (;@3;)
          end
          local.get 10
          i32.const 16
          i32.add
          local.get 3
          i32.const 1868784
          i32.load
          local.tee 5
          call $fn_883
          local.get 10
          local.get 10
          i32.load offset=16
          local.tee 4
          i32.store offset=28
          local.get 4
          if  ;; label = @4
            i32.const 48
            local.set 11
            local.get 4
            i32.const 140
            i32.add
            br 1 (;@3;)
          end
          i32.const 48
          local.set 11
          local.get 10
          i32.const 28
          i32.add
          local.get 3
          i32.const 863072
          i32.const 48
          i32.const 256
          i32.const 16
          local.get 5
          call $fn_992
          local.get 10
          i32.load offset=28
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          i32.const 140
          i32.add
        end
        local.set 3
        local.get 0
        i32.load offset=152
        i32.load offset=132
        i32.load offset=20
        local.set 4
        local.get 10
        local.get 3
        i32.store offset=12
        local.get 10
        i32.const 16
        i32.add
        local.get 1
        local.get 4
        local.get 10
        i32.const 12
        i32.add
        i32.const 16
        local.get 11
        local.get 0
        i32.load offset=140
        call $fn_3792
        local.set 12
        local.get 10
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 12
          i32.load
          local.tee 11
          i32.eqz
          if  ;; label = @4
            i32.const 116476
            i32.const 0
            call $fn_231
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=140
          local.tee 3
          if  ;; label = @4
            local.get 0
            i32.load offset=136
            local.tee 4
            local.get 3
            i32.const 48
            i32.mul
            i32.add
            local.set 13
            local.get 11
            local.set 3
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 0
                i32.load8_u offset=85
                local.tee 5
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  i32.load offset=12
                  local.set 6
                  local.get 4
                  i32.load offset=8
                  local.set 7
                  local.get 4
                  i32.load offset=4
                  local.set 8
                  local.get 4
                  i32.load
                  br 1 (;@6;)
                end
                local.get 4
                call $fn_449
              end
              local.set 9
              f32.const 0x1p+0 (;=1;)
              local.get 4
              f32.load offset=28
              f32.div
              local.set 16
              f32.const 0x1p+0 (;=1;)
              local.get 4
              f32.load offset=24
              f32.div
              local.set 17
              local.get 4
              f32.load offset=20
              local.set 19
              local.get 4
              f32.load offset=16
              local.set 25
              local.get 1
              local.get 1
              i32.load
              i32.load offset=72
              call_indirect (type 1)
              local.set 2
              local.get 4
              f32.load offset=16
              local.tee 18
              f32.const 0x1.6a09e6p+0 (;=1.41421;)
              f32.const 0x1p-1 (;=0.5;)
              local.get 2
              select
              local.tee 21
              f32.add
              local.tee 24
              local.set 22
              local.get 21
              local.get 4
              f32.load offset=20
              local.tee 15
              f32.add
              local.tee 28
              local.set 23
              local.get 0
              i32.load8_u offset=84
              i32.eqz
              if  ;; label = @6
                local.get 28
                local.get 15
                f32.div
                local.set 23
                local.get 24
                local.get 18
                f32.div
                local.set 22
              end
              local.get 4
              i32.const 20
              i32.const 16
              local.get 15
              local.get 18
              f32.gt
              select
              i32.add
              f32.load
              local.set 18
              local.get 0
              i32.load8_u offset=86
              local.get 4
              f32.load offset=44
              local.set 29
              local.get 4
              f32.load offset=40
              local.set 30
              local.get 4
              f32.load offset=32
              local.set 15
              local.get 4
              f32.load offset=36
              local.set 20
              local.get 3
              local.get 9
              i32.store offset=8 align=1
              local.get 3
              local.get 20
              local.get 21
              f32.sub
              local.tee 20
              f32.store offset=4 align=1
              local.get 3
              local.get 15
              local.get 21
              f32.sub
              local.tee 26
              f32.store align=1
              f32.const 0x1.e848p+19 (;=1e+06;)
              local.get 16
              local.get 16
              f32.const 0x1.e848p+19 (;=1e+06;)
              f32.gt
              select
              local.set 16
              f32.const 0x1.e848p+19 (;=1e+06;)
              local.get 17
              local.get 17
              f32.const 0x1.e848p+19 (;=1e+06;)
              f32.gt
              select
              local.set 17
              f32.const 0x1p+0 (;=1;)
              local.get 19
              f32.div
              local.set 15
              f32.const 0x1p+0 (;=1;)
              local.get 25
              f32.div
              local.set 19
              local.get 24
              local.get 26
              f32.add
              local.set 27
              local.get 5
              if (result i32)  ;; label = @6
                local.get 3
                local.get 6
                i32.store offset=20 align=1
                local.get 3
                local.get 7
                i32.store offset=16 align=1
                local.get 3
                local.get 8
                i32.store offset=12 align=1
                local.get 3
                i32.const 24
                i32.add
              else
                local.get 3
                i32.const 12
                i32.add
              end
              local.tee 2
              local.get 23
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 21
              local.get 30
              f32.add
              local.set 25
              i32.const 1
              i32.and
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 27
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 25
              local.get 24
              f32.sub
              local.set 24
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              local.get 23
              f32.store offset=4 align=1
              local.get 2
              i32.const 964689920
              i32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 24
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              local.get 23
              f32.store offset=4 align=1
              local.get 2
              i32.const 964689920
              i32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 25
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 28
              local.get 20
              f32.add
              local.set 20
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              local.get 23
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 26
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              i32.const 964689920
              i32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 27
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              i64.const 4143311658145546240
              i64.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 24
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              i64.const 4143311658145546240
              i64.store align=1
              local.get 21
              local.get 29
              f32.add
              local.set 21
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 25
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 21
              local.get 28
              f32.sub
              local.set 20
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              i32.const 964689920
              i32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 26
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              i32.const 964689920
              i32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 27
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              i64.const 4143311658145546240
              i64.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 24
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              i64.const 4143311658145546240
              i64.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 20
              f32.store offset=20 align=1
              local.get 2
              local.get 25
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              i32.const 964689920
              i32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 21
              f32.store offset=20 align=1
              local.get 2
              local.get 26
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              local.get 23
              f32.store offset=4 align=1
              local.get 2
              local.get 22
              f32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 21
              f32.store offset=20 align=1
              local.get 2
              local.get 27
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              local.get 23
              f32.store offset=4 align=1
              local.get 2
              i32.const 964689920
              i32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 21
              f32.store offset=20 align=1
              local.get 2
              local.get 24
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 2
              local.get 23
              f32.store offset=4 align=1
              local.get 2
              i32.const 964689920
              i32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 2
                local.get 18
                f32.store offset=8 align=1
                local.get 2
                i32.const 12
                i32.add
              else
                local.get 2
                i32.const 8
                i32.add
              end
              local.tee 2
              local.get 9
              i32.store offset=24 align=1
              local.get 2
              local.get 21
              f32.store offset=20 align=1
              local.get 2
              local.get 25
              f32.store offset=16 align=1
              local.get 2
              local.get 16
              f32.store offset=12 align=1
              local.get 2
              local.get 17
              f32.store offset=8 align=1
              local.get 2
              local.get 15
              f32.store offset=4 align=1
              local.get 2
              local.get 19
              f32.store align=1
              local.get 5
              if (result i32)  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=36 align=1
                local.get 2
                local.get 7
                i32.store offset=32 align=1
                local.get 2
                local.get 8
                i32.store offset=28 align=1
                local.get 2
                i32.const 40
                i32.add
              else
                local.get 2
                i32.const 28
                i32.add
              end
              local.tee 5
              local.get 23
              f32.store offset=4 align=1
              local.get 5
              local.get 22
              f32.store align=1
              local.get 3
              if (result i32)  ;; label = @6
                local.get 5
                local.get 18
                f32.store offset=8 align=1
                local.get 5
                i32.const 12
                i32.add
              else
                local.get 5
                i32.const 8
                i32.add
              end
              local.tee 3
              local.get 16
              f32.store offset=12 align=1
              local.get 3
              local.get 17
              f32.store offset=8 align=1
              local.get 3
              local.get 15
              f32.store offset=4 align=1
              local.get 3
              local.get 19
              f32.store align=1
              local.get 3
              i32.const 16
              i32.add
              local.set 3
              local.get 4
              i32.const 48
              i32.add
              local.tee 4
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 12
          i32.load offset=4
          i32.store offset=148
        end
        local.get 11
        i32.const 0
        i32.ne
        br 1 (;@1;)
      end
      i32.const 116524
      i32.const 0
      call $fn_231
      i32.const 0
    end
    local.get 10
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12947
  ;; Initial table slot: 7434
  (func $fn_12947 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 157
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 12948
  ;; Public source: portable::div_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 608
  (func $fn_12948 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 14
    local.get 14
    v128.load
    local.tee 13
    i32x4.extract_lane 0
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    local.get 14
    v128.load offset=16
    local.tee 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i32x4.eq
    v128.bitselect
    local.tee 12
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    i32x4.eq
    local.get 12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.eq
    v128.and
    i32x4.add
    local.tee 12
    i32x4.extract_lane 0
    i32.div_s
    i32x4.splat
    local.get 13
    i32x4.extract_lane 1
    local.get 12
    i32x4.extract_lane 1
    i32.div_s
    i32x4.replace_lane 1
    local.get 13
    i32x4.extract_lane 2
    local.get 12
    i32x4.extract_lane 2
    i32.div_s
    i32x4.replace_lane 2
    local.get 13
    i32x4.extract_lane 3
    local.get 12
    i32x4.extract_lane 3
    i32.div_s
    i32x4.replace_lane 3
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
  ;; Function 12949
  ;; Public source: EllipticalRRectOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7461
  (func $fn_12949 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    local.get 2
    i32.load offset=12
    i32.load8_u
    i32.const 1
    i32.xor
    i32.store8 offset=86
    local.get 1
    i32.load offset=140
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 76
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=136
    local.get 1
    i32.const 85
    i32.add
    call $fn_1268)
  ;; Function 12950
  ;; Public source: EllipticalRRectOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7459
  (func $fn_12950 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      i32.const 76
      i32.add
      i32.const 0
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=84
      local.get 1
      i32.load8_u offset=84
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=81
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        i32.const 36
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 136
      i32.add
      local.get 1
      i32.load offset=140
      local.get 1
      i32.load offset=136
      call $fn_6358
      i32.const 1
      local.set 2
      local.get 0
      local.get 0
      i32.load8_u offset=85
      if (result i32)  ;; label = @2
        i32.const 1
      else
        local.get 1
        i32.load8_u offset=85
      end
      i32.const 1
      i32.and
      i32.store8 offset=85
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 12951
  ;; Public source: EllipticalRRectOp::name() const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7457
  (func $fn_12951 (type 1) (param i32) (result i32)
    i32.const 45904)
  ;; Function 12952
  ;; Public source: CircleGeometryProcessor::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: close
  ;; Initial table slot: 7454
  (func $fn_12952 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 12
    local.get 1
    i32.load
    local.set 11
    local.get 1
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load offset=8
    local.tee 10
    local.get 1
    i32.load offset=20
    local.tee 7
    call $fn_597
    block  ;; label = @1
      local.get 6
      local.get 6
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 4
      i32.load offset=300
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 4
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=84
      local.get 5
      i32.const 2
      i32.shl
      i32.add
      i32.const 85698
      call $fn_224
      local.get 7
      i32.load8_u offset=124
      local.set 5
      local.get 3
      i32.const 84
      i32.add
      local.tee 13
      local.get 7
      i32.load offset=116
      call $fn_236
      local.set 4
      local.get 3
      i64.const 2
      i64.store offset=104 align=4
      local.get 3
      local.get 5
      i32.store8 offset=100
      local.get 3
      i32.const 112
      i32.add
      local.tee 14
      local.get 4
      call $fn_234
      local.get 3
      i32.const 116
      i32.add
      local.tee 5
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 120
      i32.add
      local.tee 9
      i32.const 1853300
      i32.store
      local.get 4
      call $fn_209
      drop
      local.get 10
      local.get 3
      i32.const 100
      i32.add
      local.tee 15
      i32.const 61875
      i32.const 0
      call $fn_525
      local.get 9
      call $fn_209
      drop
      local.get 5
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 7
      i32.load8_u offset=140
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 4
        i32.load offset=300
        local.tee 8
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 8
        local.get 4
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=84
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        i32.const 85663
        call $fn_224
        local.get 7
        i32.load8_u offset=140
        local.set 8
        local.get 13
        local.get 7
        i32.load offset=132
        call $fn_236
        local.set 4
        local.get 3
        i64.const 2
        i64.store offset=104 align=4
        local.get 3
        local.get 8
        i32.store8 offset=100
        local.get 14
        local.get 4
        call $fn_234
        local.get 5
        i32.const 1853300
        i32.store
        local.get 9
        i32.const 1853300
        i32.store
        local.get 4
        call $fn_209
        drop
        local.get 10
        local.get 15
        i32.const 60478
        i32.const 0
        call $fn_525
        local.get 9
        call $fn_209
        drop
        local.get 5
        call $fn_209
        drop
        call $fn_209
        drop
      end
      local.get 7
      i32.load8_u offset=156
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 4
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 4
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 85645
        call $fn_224
        local.get 7
        i32.load8_u offset=156
        local.set 5
        local.get 3
        i32.const 84
        i32.add
        local.get 7
        i32.load offset=148
        call $fn_236
        local.set 4
        local.get 3
        i64.const 2
        i64.store offset=104 align=4
        local.get 3
        local.get 5
        i32.store8 offset=100
        local.get 3
        i32.const 112
        i32.add
        local.get 4
        call $fn_234
        local.get 3
        i32.const 116
        i32.add
        local.tee 9
        i32.const 1853300
        i32.store
        local.get 3
        i32.const 120
        i32.add
        local.tee 8
        i32.const 1853300
        i32.store
        local.get 4
        call $fn_209
        drop
        local.get 10
        local.get 3
        i32.const 100
        i32.add
        i32.const 60454
        i32.const 0
        call $fn_525
        local.get 8
        call $fn_209
        drop
        local.get 9
        call $fn_209
        drop
        call $fn_209
        drop
      end
      local.get 7
      i32.load8_u offset=172
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 4
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 4
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 85680
        call $fn_224
        local.get 7
        i32.load8_u offset=172
        local.set 5
        local.get 3
        i32.const 84
        i32.add
        local.get 7
        i32.load offset=164
        call $fn_236
        local.set 4
        local.get 3
        i64.const 2
        i64.store offset=104 align=4
        local.get 3
        local.get 5
        i32.store8 offset=100
        local.get 3
        i32.const 112
        i32.add
        local.get 4
        call $fn_234
        local.get 3
        i32.const 116
        i32.add
        local.tee 9
        i32.const 1853300
        i32.store
        local.get 3
        i32.const 120
        i32.add
        local.tee 8
        i32.const 1853300
        i32.store
        local.get 4
        call $fn_209
        drop
        local.get 10
        local.get 3
        i32.const 100
        i32.add
        i32.const 60500
        i32.const 0
        call $fn_525
        local.get 8
        call $fn_209
        drop
        local.get 9
        call $fn_209
        drop
        call $fn_209
        drop
      end
      local.get 3
      i32.const 0
      i32.store offset=96
      local.get 3
      i64.const 0
      i64.store offset=88 align=4
      local.get 3
      i32.const 13
      i32.store8 offset=84
      local.get 7
      i32.load8_u offset=188
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 4
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 4
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 83069
        call $fn_224
        local.get 7
        i32.load8_u offset=188
        local.set 5
        local.get 3
        i32.const 124
        i32.add
        local.get 7
        i32.load offset=180
        call $fn_236
        local.set 4
        local.get 3
        i64.const 2
        i64.store offset=104 align=4
        local.get 3
        local.get 5
        i32.store8 offset=100
        local.get 3
        i32.const 112
        i32.add
        local.get 4
        call $fn_234
        local.get 3
        i32.const 116
        i32.add
        local.tee 9
        i32.const 1853300
        i32.store
        local.get 3
        i32.const 120
        i32.add
        local.tee 8
        i32.const 1853300
        i32.store
        local.get 4
        call $fn_209
        drop
        local.get 10
        local.get 3
        i32.const 100
        i32.add
        i32.const 33468
        i32.const 0
        call $fn_525
        local.get 8
        call $fn_209
        drop
        local.get 9
        call $fn_209
        drop
        call $fn_209
        drop
        local.get 10
        i32.const 32386
        local.get 3
        i32.const 84
        i32.add
        i32.const 1
        call $fn_431
        local.get 7
        i32.load offset=116
        local.set 4
        local.get 3
        local.get 3
        i32.load offset=92
        i32.store offset=48
        local.get 3
        local.get 4
        i32.store offset=52
        local.get 11
        i32.const 90119
        local.get 3
        i32.const 48
        i32.add
        call $fn_213
      end
      local.get 6
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 1
      i32.load offset=24
      i32.store offset=32
      local.get 6
      i32.add
      i32.const 84103
      local.get 3
      i32.const 32
      i32.add
      call $fn_213
      local.get 7
      i32.load8_u offset=108
      local.set 5
      local.get 3
      i32.const 124
      i32.add
      local.get 7
      i32.load offset=100
      call $fn_236
      local.set 4
      local.get 3
      i64.const 2
      i64.store offset=104 align=4
      local.get 3
      local.get 5
      i32.store8 offset=100
      local.get 3
      i32.const 112
      i32.add
      local.get 4
      call $fn_234
      local.get 3
      i32.const 116
      i32.add
      local.tee 9
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 120
      i32.add
      local.tee 8
      i32.const 1853300
      i32.store
      local.get 4
      call $fn_209
      drop
      local.get 10
      local.get 3
      i32.const 100
      i32.add
      local.tee 10
      local.get 1
      i32.load offset=24
      i32.const 0
      call $fn_525
      local.get 8
      call $fn_209
      drop
      local.get 9
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 11
      local.get 2
      local.get 7
      i32.load offset=84
      call $fn_1278
      local.get 1
      i32.load offset=16
      local.set 4
      local.get 7
      i32.load8_u offset=92
      local.set 5
      local.get 10
      local.get 7
      i32.load offset=84
      call $fn_236
      local.set 10
      local.get 3
      i64.const 2
      i64.store offset=64 align=4
      local.get 3
      local.get 5
      i32.store8 offset=60
      local.get 3
      i32.const 72
      i32.add
      local.get 10
      call $fn_234
      local.get 3
      i32.const 76
      i32.add
      local.tee 9
      i32.const 1853300
      i32.store
      local.get 3
      i32.const 80
      i32.add
      local.tee 8
      i32.const 1853300
      i32.store
      local.get 10
      call $fn_209
      drop
      local.get 11
      local.get 12
      local.get 4
      local.get 2
      local.get 3
      i32.const 60
      i32.add
      local.get 7
      i32.const 44
      i32.add
      local.get 0
      i32.const 68
      i32.add
      call $fn_884
      local.get 8
      call $fn_209
      drop
      local.get 9
      call $fn_209
      drop
      call $fn_209
      drop
      local.get 6
      local.get 6
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 91932
      call $fn_224
      local.get 6
      local.get 6
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 103133
      call $fn_224
      local.get 6
      local.get 6
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load offset=300
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 96995
      call $fn_224
      local.get 7
      i32.load8_u offset=196
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 102553
        call $fn_224
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 97043
        call $fn_224
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 86344
        call $fn_224
      end
      block  ;; label = @2
        local.get 7
        i32.load8_u offset=140
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 101968
        call $fn_224
        local.get 7
        i32.load8_u offset=156
        if  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 101879
          call $fn_224
        end
        local.get 7
        i32.load8_u offset=172
        if  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.load offset=300
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 104297
          call $fn_224
        end
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.load offset=300
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 84974
        call $fn_224
        local.get 7
        i32.load8_u offset=188
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=96
        local.tee 2
        i32.store offset=16
        local.get 3
        local.get 2
        i32.store offset=20
        local.get 6
        i32.add
        i32.const 100371
        local.get 3
        i32.const 16
        i32.add
        call $fn_213
      end
      local.get 6
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store
      local.get 6
      i32.add
      i32.const 97859
      local.get 3
      call $fn_213
      local.get 3
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12953
  ;; Public source: portable::div_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 607
  (func $fn_12953 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 14
    i32.load
    i32.add
    local.set 15
    local.get 3
    local.get 14
    i32.load offset=4
    i32.add
    local.tee 16
    local.set 14
    loop  ;; label = @1
      local.get 15
      local.get 15
      v128.load
      local.tee 13
      i32x4.extract_lane 0
      v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
      local.get 14
      v128.load
      local.tee 12
      local.get 12
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      i32x4.eq
      v128.bitselect
      local.tee 12
      local.get 13
      v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
      i32x4.eq
      local.get 12
      v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
      i32x4.eq
      v128.and
      i32x4.add
      local.tee 12
      i32x4.extract_lane 0
      i32.div_s
      i32x4.splat
      local.get 13
      i32x4.extract_lane 1
      local.get 12
      i32x4.extract_lane 1
      i32.div_s
      i32x4.replace_lane 1
      local.get 13
      i32x4.extract_lane 2
      local.get 12
      i32x4.extract_lane 2
      i32.div_s
      i32x4.replace_lane 2
      local.get 13
      i32x4.extract_lane 3
      local.get 12
      i32x4.extract_lane 3
      i32.div_s
      i32x4.replace_lane 3
      v128.store
      local.get 14
      i32.const 16
      i32.add
      local.set 14
      local.get 15
      i32.const 16
      i32.add
      local.tee 15
      local.get 16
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
  ;; Function 12954
  ;; Initial table slot: 7451
  (func $fn_12954 (type 3) (param i32 i32) (result i32)
    i32.const 72
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 72
    memory.fill
    local.get 0
    i32.const -1
    i32.store offset=68
    local.get 0
    i32.const 1840140
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12955
  ;; Public source: CircleGeometryProcessor::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7450
  (func $fn_12955 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    i32.load8_u offset=196
    local.set 4
    local.get 3
    i32.const 7
    i32.store offset=60
    local.get 3
    i32.const 66005
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store offset=40
    local.get 2
    i32.const 1
    local.get 4
    local.get 3
    i32.const 40
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=140
    local.set 4
    local.get 3
    i32.const 9
    i32.store offset=60
    local.get 3
    i32.const 60478
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store offset=32
    local.get 2
    i32.const 1
    local.get 4
    i32.const 0
    i32.ne
    local.get 3
    i32.const 32
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=156
    local.set 4
    local.get 3
    i32.const 10
    i32.store offset=60
    local.get 3
    i32.const 60454
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store offset=24
    local.get 2
    i32.const 1
    local.get 4
    i32.const 0
    i32.ne
    local.get 3
    i32.const 24
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=172
    local.set 4
    local.get 3
    i32.const 10
    i32.store offset=60
    local.get 3
    i32.const 60500
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store offset=16
    local.get 2
    i32.const 1
    local.get 4
    i32.const 0
    i32.ne
    local.get 3
    i32.const 16
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load8_u offset=188
    local.set 4
    local.get 3
    i32.const 15
    i32.store offset=60
    local.get 3
    i32.const 33468
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store offset=8
    local.get 2
    i32.const 1
    local.get 4
    i32.const 0
    i32.ne
    local.get 3
    i32.const 8
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.const 44
    i32.add
    local.set 5
    local.get 0
    i32.load offset=80
    local.set 4
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=79
        br_if 0 (;@2;)
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 4
          i32.store offset=80
        end
        i32.const 0
        local.get 4
        i32.const 15
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 4
          i32.store offset=80
        end
        local.get 4
        i32.const 12
        i32.and
        br_if 0 (;@2;)
        i32.const 1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 5
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 5
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 5
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 4
        i32.store offset=80
      end
      i32.const 3
      i32.const 2
      local.get 4
      i32.const 8
      i32.and
      select
    end
    local.set 0
    local.get 3
    i32.const 15
    i32.store offset=52
    local.get 3
    i32.const 60002
    i32.store offset=48
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=48 align=4
    i64.store
    local.get 2
    i32.const 2
    local.get 0
    local.get 3
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12956
  ;; Public source: CircleGeometryProcessor::name() const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7449
  (func $fn_12956 (type 1) (param i32) (result i32)
    i32.const 38709)
  ;; Function 12957
  ;; Initial table slot: 7447
  (func $fn_12957 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=156
        local.tee 7
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_632
        local.get 0
        i32.load offset=156
        local.tee 7
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store offset=60
      local.get 2
      local.get 1
      local.get 7
      i32.load offset=132
      i32.load offset=20
      local.get 0
      i32.load offset=84
      local.get 2
      i32.const 60
      i32.add
      local.get 2
      i32.const 56
      i32.add
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 10)
      i32.store offset=52
      block  ;; label = @2
        local.get 2
        i32.load offset=52
        i32.eqz
        if  ;; label = @3
          i32.const 116476
          i32.const 0
          call $fn_231
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=44
        block  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=88
          local.get 2
          i32.const 48
          i32.add
          local.get 2
          i32.const 44
          i32.add
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 8)
          local.tee 14
          i32.eqz
          if  ;; label = @4
            i32.const 116524
            i32.const 0
            call $fn_231
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=144
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=140
            local.tee 8
            local.get 7
            i32.const 44
            i32.mul
            i32.add
            local.set 15
            local.get 14
            local.set 7
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=93
                local.tee 5
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 8
                  v128.load align=4
                  v128.store offset=24 align=8
                  br 1 (;@6;)
                end
                local.get 2
                local.get 8
                call $fn_449
                i32.store offset=24
              end
              local.get 2
              local.get 5
              i32.store8 offset=40
              local.get 8
              f32.load offset=20
              local.set 18
              local.get 2
              local.get 8
              f32.load offset=28
              local.tee 17
              f32.store offset=8
              local.get 2
              local.get 18
              local.get 17
              f32.add
              f32.store offset=12
              local.get 2
              local.get 8
              f32.load offset=36
              local.tee 17
              f32.store offset=20
              local.get 2
              local.get 17
              local.get 18
              f32.sub
              f32.store offset=16
              local.get 8
              i32.const 24
              i32.add
              local.set 5
              local.get 8
              i32.load offset=40
              if (result f32)  ;; label = @6
                local.get 8
                f32.load offset=16
              else
                f32.const -0x1p+0 (;=-1;)
              end
              local.get 18
              f32.div
              local.set 17
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 6
                local.get 5
                i32.load
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 6
                local.get 3
                i32.const 2
                i32.shl
                local.tee 9
                local.get 2
                i32.const 8
                i32.add
                i32.add
                i32.load
                local.tee 6
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                i32.const -1082130432
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 9
                i32.const 863008
                i32.add
                i32.load
                local.tee 9
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 18
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 17
                f32.store align=1
                local.get 5
                f32.load
                local.set 19
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 18
                local.get 19
                f32.add
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 6
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 9
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 18
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 17
                f32.store align=1
                local.get 8
                f32.load offset=32
                local.set 19
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 19
                local.get 18
                f32.sub
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 6
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 4
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 9
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 18
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 8
                i32.load offset=32
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 4
                local.get 6
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 6
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 6
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 6
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 6
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 6
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 6
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 6
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 6
                i32.const 1065353216
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 6
                local.get 9
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 6
                local.get 18
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 6
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 6
                local.get 17
                f32.store align=1
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                i32.const 4
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 8
              i32.load offset=40
              local.tee 4
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 18
                local.get 8
                f32.load offset=16
                local.tee 19
                f32.sub
                local.set 17
                local.get 19
                f32.neg
                local.get 17
                f32.div
                local.set 19
                local.get 5
                f32.load
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 18
                local.get 16
                f32.add
                f32.store align=1
                local.get 5
                f32.load offset=4
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 18
                local.get 16
                f32.add
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 19
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                f32.const 0x0p+0 (;=0;)
                f32.store align=1
                local.get 5
                f32.load offset=8
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 16
                local.get 18
                f32.sub
                f32.store align=1
                local.get 5
                f32.load offset=4
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 18
                local.get 16
                f32.add
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 19
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                f32.const 0x0p+0 (;=0;)
                f32.store align=1
                local.get 5
                f32.load
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                local.get 16
                f32.add
                f32.store align=1
                local.get 5
                f32.load offset=4
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                local.get 16
                f32.add
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                f32.const 0x0p+0 (;=0;)
                f32.store align=1
                local.get 5
                f32.load offset=8
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 16
                local.get 17
                f32.sub
                f32.store align=1
                local.get 5
                f32.load offset=4
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                local.get 16
                f32.add
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                f32.const 0x0p+0 (;=0;)
                f32.store align=1
                local.get 5
                f32.load
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                local.get 16
                f32.add
                f32.store align=1
                local.get 5
                f32.load offset=12
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 16
                local.get 17
                f32.sub
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                f32.const 0x0p+0 (;=0;)
                f32.store align=1
                local.get 5
                f32.load offset=8
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 16
                local.get 17
                f32.sub
                f32.store align=1
                local.get 5
                f32.load offset=12
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 16
                local.get 17
                f32.sub
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                f32.const 0x0p+0 (;=0;)
                f32.store align=1
                local.get 5
                f32.load
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 18
                local.get 16
                f32.add
                f32.store align=1
                local.get 5
                f32.load offset=12
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 16
                local.get 18
                f32.sub
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 3
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 3
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 19
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                f32.const 0x0p+0 (;=0;)
                f32.store align=1
                local.get 5
                f32.load offset=8
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 3
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 3
                local.get 16
                local.get 18
                f32.sub
                f32.store align=1
                local.get 5
                f32.load offset=12
                local.set 16
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 5
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 5
                local.get 16
                local.get 18
                f32.sub
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 5
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 5
                local.get 2
                i32.load offset=24
                i32.store align=1
                local.get 2
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 5
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 5
                  local.get 2
                  i32.load offset=28
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 5
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 5
                  local.get 2
                  i32.load offset=32
                  i32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=52
                  local.tee 5
                  i32.const 4
                  i32.add
                  i32.store offset=52
                  local.get 5
                  local.get 2
                  i32.load offset=36
                  i32.store align=1
                end
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 5
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 5
                local.get 19
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 5
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 5
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 5
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 5
                local.get 17
                f32.store align=1
                local.get 2
                local.get 2
                i32.load offset=52
                local.tee 5
                i32.const 4
                i32.add
                i32.store offset=52
                local.get 5
                f32.const 0x0p+0 (;=0;)
                f32.store align=1
                local.get 8
                i32.load offset=40
                local.set 4
              end
              local.get 4
              i32.const 3
              i32.lt_u
              if  ;; label = @6
                local.get 4
                i32.const 2
                i32.shl
                local.tee 5
                i32.const 863456
                i32.add
                i32.load
                local.set 11
                i32.const 0
                local.set 13
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 5
                    i32.const 1840704
                    i32.add
                    i32.load
                    local.tee 9
                    i32.sub
                    i32.const 16
                    i32.lt_u
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      local.get 7
                      local.set 5
                      br 1 (;@8;)
                    end
                    local.get 7
                    local.get 11
                    i32.const 120
                    i32.and
                    local.tee 6
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 5
                    local.get 10
                    i16x8.splat
                    local.set 20
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      local.get 7
                      local.get 3
                      i32.const 1
                      i32.shl
                      local.tee 12
                      i32.add
                      local.get 9
                      local.get 12
                      i32.add
                      v128.load align=2
                      local.get 20
                      i16x8.add
                      v128.store align=2
                      local.get 3
                      i32.const 8
                      i32.add
                      local.tee 3
                      local.get 6
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    local.set 7
                    local.get 6
                    local.get 11
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.sub
                    i32.const 2
                    i32.lt_u
                    if  ;; label = @9
                      local.get 6
                      local.set 3
                      local.get 5
                      local.set 7
                      br 1 (;@8;)
                    end
                    local.get 11
                    i32.const 3
                    i32.and
                    local.set 12
                    local.get 6
                    local.set 3
                    local.get 5
                    local.set 7
                    loop  ;; label = @9
                      local.get 7
                      local.get 9
                      local.get 3
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      local.get 10
                      i32.add
                      i32.store16
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get 7
                      i32.const 2
                      i32.add
                      local.set 7
                      local.get 13
                      i32.const 1
                      i32.add
                      local.tee 13
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 6
                  local.get 11
                  i32.sub
                  i32.const -4
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 9
                  i32.const 6
                  i32.add
                  local.set 6
                  local.get 9
                  i32.const 4
                  i32.add
                  local.set 13
                  local.get 9
                  i32.const 2
                  i32.add
                  local.set 12
                  loop  ;; label = @8
                    local.get 7
                    local.get 9
                    local.get 3
                    i32.const 1
                    i32.shl
                    local.tee 5
                    i32.add
                    i32.load16_u
                    local.get 10
                    i32.add
                    i32.store16
                    local.get 7
                    local.get 5
                    local.get 12
                    i32.add
                    i32.load16_u
                    local.get 10
                    i32.add
                    i32.store16 offset=2
                    local.get 7
                    local.get 5
                    local.get 13
                    i32.add
                    i32.load16_u
                    local.get 10
                    i32.add
                    i32.store16 offset=4
                    local.get 7
                    local.get 5
                    local.get 6
                    i32.add
                    i32.load16_u
                    local.get 10
                    i32.add
                    i32.store16 offset=6
                    local.get 7
                    i32.const 8
                    i32.add
                    local.set 7
                    local.get 3
                    i32.const 4
                    i32.add
                    local.tee 3
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.const 24
                i32.const 16
                local.get 4
                i32.const 2
                i32.eq
                select
                local.get 10
                i32.add
                local.set 10
                local.get 8
                i32.const 44
                i32.add
                local.tee 8
                local.get 15
                i32.ne
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
            end
            local.get 2
            i32.const 2568
            i32.store offset=4
            local.get 2
            i32.const 42955
            i32.store
            i32.const 122796
            local.get 2
            call $fn_231
            unreachable
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          local.tee 7
          i32.const 45
          i32.const 4
          call $fn_261
          local.set 1
          local.get 7
          i32.load offset=4
          local.set 5
          local.get 7
          local.get 1
          i32.const 40
          i32.add
          i32.store offset=4
          local.get 7
          i32.const 7383
          local.get 1
          local.get 5
          i32.sub
          call $fn_262
          local.get 1
          i64.const 0
          i64.store offset=32 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          local.get 1
          i32.store offset=152
          local.get 2
          i32.load offset=48
          local.set 7
          local.get 2
          i32.const 0
          i32.store offset=48
          local.get 0
          i32.load offset=88
          local.set 5
          local.get 0
          i32.load16_u offset=84
          local.set 3
          local.get 2
          i32.load offset=60
          local.set 6
          local.get 2
          i32.const 0
          i32.store offset=60
          local.get 1
          i32.load
          local.set 0
          local.get 2
          i32.load offset=44
          local.set 8
          local.get 2
          i32.load offset=56
          local.set 10
          local.get 1
          local.get 7
          i32.store
          i32.const 0
          local.set 7
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=12
            call_indirect (type 0)
            local.get 1
            i32.load offset=28
            local.set 7
          end
          local.get 1
          local.get 6
          i32.store offset=28
          local.get 1
          i32.const 0
          i32.store8 offset=24
          local.get 1
          local.get 3
          i32.const 1
          i32.sub
          i32.store16 offset=22
          local.get 1
          i32.const 0
          i32.store16 offset=20
          local.get 1
          local.get 8
          i32.store offset=16
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 5
          i32.store offset=4
          local.get 7
          if  ;; label = @4
            local.get 7
            local.get 7
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 1
          local.get 10
          i32.store offset=36
        end
        local.get 2
        i32.load offset=48
        local.tee 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 14
        i32.const 0
        i32.ne
        local.set 3
      end
      local.get 2
      i32.load offset=60
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 3)
  ;; Function 12958
  ;; Initial table slot: 7446
  (func $fn_12958 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    local.get 0
    i32.const 36
    i32.add
    call $fn_303
    local.get 10
    i32.load8_u offset=40
    if  ;; label = @1
      local.get 10
      v128.load
      local.set 15
      local.get 10
      v128.load offset=16
      local.set 16
      local.get 10
      f32.load offset=32
      local.set 17
      local.get 10
      i32.load offset=36
      local.set 11
      local.get 0
      i32.load8_u offset=93
      local.set 12
      local.get 0
      i32.load8_u offset=92
      local.set 13
      local.get 2
      i32.const 205
      i32.const 4
      call $fn_261
      local.set 9
      local.get 2
      i32.load offset=4
      local.set 14
      local.get 2
      local.get 9
      i32.const 200
      i32.add
      i32.store offset=4
      local.get 2
      i32.const 7433
      local.get 9
      local.get 14
      i32.sub
      call $fn_262
      local.get 9
      i32.const 6
      i32.store offset=4
      local.get 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=4
      local.get 9
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=4
      local.get 9
      i32.const 0
      i32.store offset=40
      local.get 9
      i32.const 1835588
      i32.store
      local.get 9
      i64.const 0
      i64.store offset=132 align=4
      local.get 9
      local.get 11
      i32.store offset=80
      local.get 9
      local.get 17
      f32.store offset=76
      local.get 9
      local.get 16
      v128.store offset=60 align=4
      local.get 9
      local.get 15
      v128.store offset=44 align=4
      local.get 9
      i32.const 1840108
      i32.store
      local.get 9
      i64.const 0
      i64.store offset=148 align=4
      local.get 9
      i32.const 1
      i32.store offset=144
      local.get 9
      i64.const 0
      i64.store offset=164 align=4
      local.get 9
      i32.const 1
      i32.store offset=160
      local.get 9
      i64.const 0
      i64.store offset=180 align=4
      local.get 9
      i32.const 1
      i32.store offset=176
      local.get 9
      local.get 13
      i32.const 1
      i32.xor
      i32.store8 offset=196
      local.get 9
      i32.const 1
      i32.store offset=192
      local.get 9
      i32.const 47239
      i32.store offset=84
      local.get 9
      i32.const 1
      i32.store offset=88
      local.get 9
      i32.const 14
      i32.store8 offset=92
      local.get 9
      i32.const 1
      i32.store offset=96
      local.get 9
      i32.const 39275
      i32.store offset=100
      local.get 9
      i32.const 3
      i32.const 17
      local.get 12
      select
      i32.store offset=104
      local.get 9
      i32.const 23
      i32.store8 offset=108
      local.get 9
      i32.const 1
      i32.store offset=112
      local.get 9
      i32.const 61886
      i32.store offset=116
      local.get 9
      i32.const 3
      i32.store offset=120
      local.get 9
      i32.const 16
      i32.store8 offset=124
      local.get 9
      i32.const 1
      i32.store offset=128
      local.get 9
      i32.const 0
      i32.store8 offset=140
      local.get 9
      i32.const 0
      i32.store8 offset=156
      local.get 9
      i32.const 0
      i32.store8 offset=172
      local.get 9
      i32.const 0
      i32.store8 offset=188
      local.get 9
      i32.const 8
      i32.add
      local.get 9
      i32.const 84
      i32.add
      i32.const 7
      call $fn_501
      local.get 0
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 9
      i32.const 0
      local.get 7
      local.get 8
      call $fn_1162
      i32.store offset=156
    end
    local.get 10
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12959
  ;; Public source: CircularRRectOp::programInfo() | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7445
  (func $fn_12959 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=156)
  ;; Function 12960
  ;; Public source: CircularRRectOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7443
  (func $fn_12960 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=144
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 76
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=140
    local.get 1
    i32.const 93
    i32.add
    call $fn_1268)
  ;; Function 12961
  ;; Public source: portable::div_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 606
  (func $fn_12961 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    f32x4.div
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    f32x4.div
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    f32x4.div
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    f32x4.div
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
  ;; Function 12962
  ;; Public source: CircularRRectOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7442
  (func $fn_12962 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=152
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=156
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=216
    local.get 3
    local.get 2
    call $fn_481
    local.get 3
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
    i32.load offset=156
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
    local.get 1
    local.get 0
    i32.load offset=152
    call $fn_704)
  ;; Function 12963
  ;; Public source: CircularRRectOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7441
  (func $fn_12963 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=88
      local.get 1
      i32.load offset=88
      i32.const 2147483647
      i32.xor
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.const 65535
      local.get 1
      i32.load offset=84
      i32.sub
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 76
      i32.add
      local.get 1
      i32.const 76
      i32.add
      i32.const 0
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=81
        i32.const 4
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 36
        i32.add
        local.get 1
        i32.const 36
        i32.add
        i32.const 36
        call $fn_219
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=144
      local.set 3
      local.get 1
      i32.load offset=140
      local.set 8
      global.get 0
      i32.const 32
      i32.sub
      local.tee 7
      global.set 0
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=148
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=144
        local.tee 2
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=140
          local.set 6
          br 1 (;@2;)
        end
        i32.const 97612893
        local.get 2
        i32.sub
        local.get 3
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=144
          local.set 2
        end
        local.get 7
        i64.const 97612893
        i64.store offset=24
        local.get 7
        i32.const 44
        i32.store offset=16
        local.get 7
        i32.const 8
        i32.add
        local.get 7
        i32.const 16
        i32.add
        local.get 2
        local.get 3
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 7
        i32.load offset=12
        local.set 5
        local.get 7
        i32.load offset=8
        local.set 6
        block  ;; label = @3
          local.get 0
          i32.load offset=144
          i32.const 44
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 0
          i32.load offset=140
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=148
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=140
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 6
        i32.store offset=140
        local.get 0
        local.get 5
        i32.const 44
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=148
        local.get 0
        i32.load offset=144
        local.set 2
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      i32.store offset=144
      local.get 6
      local.get 2
      i32.const 44
      i32.mul
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        local.get 3
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 2147483644
          i32.and
          local.set 11
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 44
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            v128.load align=4
            v128.store align=4
            local.get 5
            local.get 4
            i32.load offset=40
            i32.store offset=40
            local.get 5
            local.get 4
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 6
            local.get 2
            i32.const 1
            i32.or
            i32.const 44
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i32.load offset=40
            i32.store offset=40
            local.get 5
            local.get 4
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 6
            local.get 2
            i32.const 2
            i32.or
            i32.const 44
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i32.load offset=40
            i32.store offset=40
            local.get 5
            local.get 4
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 6
            local.get 2
            i32.const 3
            i32.or
            i32.const 44
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 8
            i32.add
            local.tee 4
            i32.load offset=40
            i32.store offset=40
            local.get 5
            local.get 4
            i64.load offset=32 align=4
            i64.store offset=32 align=4
            local.get 5
            local.get 4
            v128.load offset=16 align=4
            v128.store offset=16 align=4
            local.get 5
            local.get 4
            v128.load align=4
            v128.store align=4
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 3
        i32.and
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 6
          local.get 2
          i32.const 44
          i32.mul
          local.tee 5
          i32.add
          local.tee 3
          local.get 5
          local.get 8
          i32.add
          local.tee 5
          v128.load align=4
          v128.store align=4
          local.get 3
          local.get 5
          i32.load offset=40
          i32.store offset=40
          local.get 3
          local.get 5
          i64.load offset=32 align=4
          i64.store offset=32 align=4
          local.get 3
          local.get 5
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 10
          i32.const 1
          i32.add
          local.tee 10
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 32
      i32.add
      global.set 0
      local.get 0
      local.get 0
      i32.load offset=84
      local.get 1
      i32.load offset=84
      i32.add
      i32.store offset=84
      local.get 0
      local.get 0
      i32.load offset=88
      local.get 1
      i32.load offset=88
      i32.add
      i32.store offset=88
      local.get 0
      local.get 0
      i32.load8_u offset=92
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=92
      else
        i32.const 0
      end
      i32.const 1
      i32.and
      i32.store8 offset=92
      local.get 0
      local.get 0
      i32.load8_u offset=93
      if (result i32)  ;; label = @2
        i32.const 1
      else
        local.get 1
        i32.load8_u offset=93
      end
      i32.const 1
      i32.and
      i32.store8 offset=93
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 12964
  ;; Public source: CircularRRectOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7440
  (func $fn_12964 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=156
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=76
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12965
  ;; Public source: CircularRRectOp::name() const | src/gpu/ganesh/ops/GrOvalOpFactory.cpp | match: exact
  ;; Initial table slot: 7439
  (func $fn_12965 (type 1) (param i32) (result i32)
    i32.const 45876)
  ;; Function 12966
  ;; Public source: portable::div_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 605
  (func $fn_12966 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    f32x4.div
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    f32x4.div
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    f32x4.div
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
  ;; Function 12967
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Processor::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: close
  ;; Initial table slot: 7432
  (func $fn_12967 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=20
    local.tee 7
    i32.load offset=44
    local.set 9
    local.get 1
    i32.load
    local.set 0
    local.get 1
    i32.load offset=4
    local.set 5
    local.get 1
    i32.load offset=8
    local.tee 6
    local.get 7
    call $fn_597
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 4
    local.get 1
    i32.load offset=24
    i32.store offset=112
    local.get 5
    i32.add
    i32.const 84103
    local.get 4
    i32.const 112
    i32.add
    call $fn_213
    local.get 7
    i32.load offset=156
    local.tee 3
    i32.load8_u offset=8
    local.set 8
    local.get 4
    i32.const 140
    i32.add
    local.get 3
    i32.load
    call $fn_236
    local.set 3
    local.get 4
    i64.const 2
    i64.store offset=120 align=4
    local.get 4
    local.get 8
    i32.store8 offset=116
    local.get 4
    i32.const 128
    i32.add
    local.get 3
    call $fn_234
    local.get 4
    i32.const 132
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 4
    i32.const 136
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 3
    call $fn_209
    drop
    local.get 6
    local.get 4
    i32.const 116
    i32.add
    local.get 1
    i32.load offset=24
    i32.const 1
    call $fn_525
    local.get 11
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 4
    i32.const 2
    local.get 7
    i32.load offset=44
    local.tee 3
    i32.const -1
    i32.xor
    i32.const 4
    i32.shr_u
    i32.const 1
    i32.and
    local.get 3
    i32.const 8
    i32.and
    select
    i32.store offset=96
    local.get 0
    i32.const 85195
    local.get 4
    i32.const 96
    i32.add
    call $fn_213
    block  ;; label = @1
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 81340
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 82326
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 81648
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 82668
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 104478
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 81195
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 102470
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 89700
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 93152
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 81386
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 82379
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 89989
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 24172
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 95344
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 103665
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 101675
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 81034
      call $fn_224
      local.get 7
      i32.load8_u offset=44
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 89459
        i32.const 0
        call $fn_213
      end
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 24122
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 101675
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 95309
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23916
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 85043
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 90020
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23803
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 98810
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 98728
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 85114
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 104231
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 89755
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 84861
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 82973
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23916
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 24053
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 93314
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 90582
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 82206
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 89623
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23990
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 92282
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 90565
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 81953
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 89546
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 93696
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.const 81575
      call $fn_224
      local.get 2
      i32.const 14
      i32.store8
      local.get 2
      i32.const 12
      i32.add
      i32.const 63764
      call $fn_382
      local.get 7
      i32.load8_u offset=44
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=300
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 3
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 89514
        call $fn_224
        local.get 0
        i32.load offset=300
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 3
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 82059
        call $fn_224
        local.get 2
        i32.const 14
        i32.store8 offset=24
        local.get 2
        i32.const 36
        i32.add
        i32.const 63773
        call $fn_382
      end
      local.get 4
      i32.const 0
      i32.store offset=128
      local.get 4
      i64.const 0
      i64.store offset=120 align=4
      local.get 4
      i32.const 14
      i32.const 16
      local.get 9
      i32.const 1
      i32.and
      local.tee 2
      select
      i32.store8 offset=116
      local.get 6
      i32.const 63784
      local.get 4
      i32.const 116
      i32.add
      i32.const 0
      call $fn_431
      local.get 0
      i32.load offset=300
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 23858
      call $fn_224
      local.get 4
      local.get 4
      i32.load offset=124
      i32.store offset=80
      local.get 0
      i32.const 95402
      local.get 4
      i32.const 80
      i32.add
      call $fn_213
      local.get 0
      i32.load offset=300
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 23803
      call $fn_224
      local.get 0
      i32.load offset=300
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 84792
      call $fn_224
      local.get 4
      local.get 4
      i32.load offset=124
      i32.store offset=64
      local.get 0
      i32.const 92724
      local.get 4
      i32.const -64
      i32.sub
      call $fn_213
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 93253
        i32.const 0
        call $fn_213
        local.get 4
        local.get 4
        i32.load offset=124
        i32.store offset=48
        local.get 0
        i32.const 99826
        local.get 4
        i32.const 48
        i32.add
        call $fn_213
      end
      local.get 0
      i32.load offset=300
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 0
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 23794
      call $fn_224
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 4
      local.get 4
      i32.load offset=128
      local.tee 6
      i32.store offset=32
      local.get 4
      local.get 6
      i32.store offset=36
      local.get 5
      i32.add
      i32.const 81796
      local.get 4
      i32.const 32
      i32.add
      call $fn_213
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 85717
      i32.const 0
      call $fn_213
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 23937
      i32.const 0
      call $fn_213
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 93132
      i32.const 0
      call $fn_213
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 23803
      i32.const 0
      call $fn_213
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 99788
      i32.const 0
      call $fn_213
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 95504
      i32.const 0
      call $fn_213
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 0
          i32.const 95476
          i32.const 0
          call $fn_213
          br 1 (;@2;)
        end
        local.get 4
        local.get 4
        i32.load offset=128
        local.tee 2
        i32.store offset=16
        local.get 4
        local.get 2
        i32.store offset=20
        local.get 0
        i32.const 82599
        local.get 4
        i32.const 16
        i32.add
        call $fn_213
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 91965
        i32.const 0
        call $fn_213
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 96704
      i32.const 0
      call $fn_213
      local.get 7
      i32.load8_u offset=44
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 23794
        i32.const 0
        call $fn_213
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 100223
      i32.const 0
      call $fn_213
      local.get 7
      i32.load offset=44
      local.tee 0
      i32.const 8
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
      else
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 23794
        i32.const 0
        call $fn_213
        local.get 7
        i32.load offset=44
      end
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 91469
        i32.const 0
        call $fn_213
      end
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 4
      local.get 1
      i32.load offset=28
      i32.store
      local.get 5
      i32.add
      i32.const 97092
      local.get 4
      call $fn_213
      local.get 4
      i32.const 144
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12968
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Processor::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7429
  (func $fn_12968 (type 3) (param i32 i32) (result i32)
    i32.const 24
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i32.const 1840008
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12969
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Processor::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7428
  (func $fn_12969 (type 4) (param i32 i32 i32)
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
    i32.const 5
    i32.store offset=12
    local.get 1
    i32.const 35631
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
    i32.const 5
    local.get 0
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12970
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Processor::name() const | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7427
  (func $fn_12970 (type 1) (param i32) (result i32)
    i32.const 38764)
  ;; Function 12971
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Processor::~Processor() | match: likely
  ;; Initial table slot: 7426
  (func $fn_12971 (type 0) (param i32)
    local.get 0
    i32.load8_u offset=152
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=144
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_676)
  ;; Function 12972
  ;; Public source: portable::div_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 604
  (func $fn_12972 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    f32x4.div
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    f32x4.div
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
  ;; Function 12973
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Processor::~Processor() | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7425
  (func $fn_12973 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=152
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=144
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 12974
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: likely
  ;; Initial table slot: 7424
  (func $fn_12974 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=76
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_632
          local.get 0
          i32.load offset=76
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        local.get 1
        local.get 3
        i32.load offset=132
        i32.load offset=36
        local.get 0
        i32.load offset=56
        local.get 0
        i32.const 60
        i32.add
        local.get 0
        i32.const 72
        i32.add
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 10)
        i32.store offset=100
        local.get 2
        i32.load offset=100
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=48
        local.tee 3
        if  ;; label = @3
          local.get 2
          i32.const 144
          i32.add
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
          local.set 20
          loop  ;; label = @4
            local.get 3
            f32.load offset=48
            local.set 10
            local.get 3
            f32.load offset=40
            local.set 11
            local.get 3
            f32.load offset=52
            local.set 12
            local.get 3
            f32.load offset=44
            local.set 13
            local.get 2
            i64.const 69784829952
            i64.store offset=80
            local.get 2
            i32.const -64
            i32.sub
            local.tee 5
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store
            local.get 2
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=48
            local.get 2
            i32.const 104
            i32.add
            local.get 10
            local.get 11
            f32.sub
            local.tee 14
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.get 12
            local.get 13
            f32.sub
            local.tee 15
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.get 11
            local.get 10
            f32.add
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.get 13
            local.get 12
            f32.add
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            call $fn_757
            local.get 2
            local.get 2
            i64.load offset=136 align=4
            i64.store offset=80
            local.get 5
            local.get 2
            v128.load offset=120 align=4
            v128.store
            local.get 2
            local.get 2
            v128.load offset=104 align=4
            v128.store offset=48
            local.get 2
            i32.const 48
            i32.add
            local.get 3
            call $fn_545
            drop
            local.get 3
            f32.load offset=60
            local.set 11
            local.get 3
            f32.load offset=68
            local.set 12
            local.get 3
            f32.load offset=76
            local.set 13
            local.get 3
            f32.load offset=84
            local.set 16
            local.get 3
            f32.load offset=56
            local.set 17
            local.get 3
            f32.load offset=64
            local.set 18
            local.get 3
            f32.load offset=72
            local.set 19
            local.get 3
            f32.load offset=80
            local.set 10
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 4
            i32.const 16
            i32.add
            i32.store offset=100
            local.get 4
            local.get 10
            f32.const 0x1p+1 (;=2;)
            local.get 14
            f32.div
            local.tee 10
            f32.mul
            f32.store offset=12 align=1
            local.get 4
            local.get 10
            local.get 19
            f32.mul
            f32.store offset=8 align=1
            local.get 4
            local.get 10
            local.get 18
            f32.mul
            f32.store offset=4 align=1
            local.get 4
            local.get 10
            local.get 17
            f32.mul
            f32.store align=1
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 4
            i32.const 16
            i32.add
            i32.store offset=100
            local.get 4
            local.get 16
            f32.const 0x1p+1 (;=2;)
            local.get 15
            f32.div
            local.tee 10
            f32.mul
            f32.store offset=12 align=1
            local.get 4
            local.get 10
            local.get 13
            f32.mul
            f32.store offset=8 align=1
            local.get 4
            local.get 10
            local.get 12
            f32.mul
            f32.store offset=4 align=1
            local.get 4
            local.get 10
            local.get 11
            f32.mul
            f32.store align=1
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=100
            local.get 4
            local.get 2
            i32.load offset=48
            i32.store align=1
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=100
            local.get 4
            local.get 2
            i32.load offset=52
            i32.store align=1
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=100
            local.get 4
            local.get 2
            i32.load offset=60
            i32.store align=1
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=100
            local.get 4
            local.get 5
            i32.load
            i32.store align=1
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=100
            local.get 4
            local.get 2
            i32.load offset=56
            i32.store align=1
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 4
            i32.const 4
            i32.add
            i32.store offset=100
            local.get 4
            local.get 2
            i32.load offset=68
            i32.store align=1
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=44
              i32.const 2
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load8_u offset=92
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load offset=100
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=100
                local.get 4
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=100
                local.tee 4
                i32.const 4
                i32.add
                i32.store offset=100
                local.get 4
                i32.const 0
                i32.store align=1
                local.get 2
                local.get 2
                i32.load offset=100
                local.tee 4
                i32.const 16
                i32.add
                i32.store offset=100
                local.get 4
                local.get 3
                v128.load offset=96 align=1
                v128.store align=1
                br 1 (;@5;)
              end
              local.get 3
              f32.load offset=40
              local.set 10
              local.get 3
              f32.load offset=48
              local.set 11
              local.get 2
              i32.const 0
              i32.store offset=148
              local.get 2
              local.get 11
              local.get 10
              f32.sub
              f32.store offset=144
              local.get 2
              i32.const 1
              i32.store offset=156
              local.get 2
              local.get 20
              i64.store offset=40
              local.get 2
              local.get 20
              i64.store offset=104
              local.get 2
              local.get 2
              i32.const 144
              i32.add
              local.tee 5
              i32.store offset=152
              local.get 2
              local.get 2
              i64.load offset=152 align=4
              i64.store offset=32
              local.get 3
              i32.const 96
              i32.add
              local.tee 4
              local.get 2
              i32.const 40
              i32.add
              local.get 2
              i32.const 32
              i32.add
              call $via_picture_recorder_finish_587
              local.get 2
              f32.load offset=144
              local.set 10
              local.get 2
              i32.load offset=148
              local.set 8
              local.get 2
              local.get 3
              f32.load offset=52
              local.get 3
              f32.load offset=44
              f32.sub
              f32.store offset=148
              local.get 2
              i32.const 0
              i32.store offset=144
              local.get 2
              i32.const 1
              i32.store offset=156
              local.get 2
              local.get 20
              i64.store offset=24
              local.get 2
              local.get 20
              i64.store offset=104
              local.get 2
              local.get 5
              i32.store offset=152
              local.get 2
              local.get 2
              i64.load offset=152 align=4
              i64.store offset=16
              local.get 4
              local.get 2
              i32.const 24
              i32.add
              local.get 2
              i32.const 16
              i32.add
              call $via_picture_recorder_finish_587
              local.get 2
              i32.load offset=144
              local.set 9
              local.get 2
              f32.load offset=148
              local.set 11
              local.get 3
              i32.load offset=44
              local.set 5
              local.get 3
              i32.load offset=40
              local.set 6
              local.get 3
              i32.load offset=132
              local.tee 7
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 4
                f32.load offset=32
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 4
                f32.load offset=28
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 4
                f32.load offset=24
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 7
                i32.store offset=132
              end
              block  ;; label = @6
                local.get 7
                i32.const 8
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.get 6
                  i64.extend_i32_u
                  local.get 5
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  local.tee 21
                  i64.store offset=8
                  local.get 2
                  local.get 21
                  i64.store offset=104
                  local.get 2
                  i32.const 152
                  i32.add
                  local.get 4
                  local.get 2
                  i32.const 8
                  i32.add
                  call $fn_377
                  br 1 (;@6;)
                end
                local.get 2
                local.get 3
                f32.load offset=104
                local.get 3
                f32.load offset=96
                local.get 6
                f32.reinterpret_i32
                local.tee 12
                f32.mul
                local.get 3
                f32.load offset=100
                local.get 5
                f32.reinterpret_i32
                local.tee 13
                f32.mul
                f32.add
                f32.add
                f32.store offset=152
                local.get 2
                local.get 3
                f32.load offset=116
                local.get 3
                f32.load offset=108
                local.get 12
                f32.mul
                local.get 3
                f32.load offset=112
                local.get 13
                f32.mul
                f32.add
                f32.add
                f32.store offset=156
              end
              local.get 2
              local.get 2
              i32.load offset=100
              local.tee 4
              i32.const 4
              i32.add
              i32.store offset=100
              local.get 4
              local.get 9
              i32.store align=1
              local.get 2
              local.get 2
              i32.load offset=100
              local.tee 4
              i32.const 4
              i32.add
              i32.store offset=100
              local.get 4
              local.get 8
              i32.store align=1
              local.get 2
              i32.load offset=100
              local.tee 4
              local.get 2
              i64.load offset=152
              i64.store align=1
              local.get 4
              local.get 10
              local.get 2
              f32.load offset=152
              f32.add
              f32.store offset=8 align=1
              local.get 2
              local.get 4
              i32.const 16
              i32.add
              i32.store offset=100
              local.get 4
              local.get 11
              local.get 2
              f32.load offset=156
              f32.add
              f32.store offset=12 align=1
            end
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=44
              i32.const 4
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 136
                i32.add
                call $fn_449
                local.set 4
                br 1 (;@5;)
              end
              local.get 3
              i32.load offset=148
              local.set 4
              local.get 3
              i32.load offset=144
              local.set 5
              local.get 3
              i32.load offset=140
              local.set 6
              local.get 3
              i32.load offset=136
              local.set 7
              local.get 2
              local.get 2
              i32.load offset=100
              local.tee 8
              i32.const 4
              i32.add
              i32.store offset=100
              local.get 8
              local.get 7
              i32.store align=1
              local.get 2
              local.get 2
              i32.load offset=100
              local.tee 7
              i32.const 4
              i32.add
              i32.store offset=100
              local.get 7
              local.get 6
              i32.store align=1
              local.get 2
              local.get 2
              i32.load offset=100
              local.tee 6
              i32.const 4
              i32.add
              i32.store offset=100
              local.get 6
              local.get 5
              i32.store align=1
            end
            local.get 2
            local.get 2
            i32.load offset=100
            local.tee 5
            i32.const 4
            i32.add
            i32.store offset=100
            local.get 5
            local.get 4
            i32.store align=1
            local.get 3
            i32.load offset=152
            local.tee 3
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          i32.const 1868648
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1868648
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1868648
          i32.const 257
          i32.store16 align=1
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1868716
              i32.atomic.load8_u
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            i32.const 1868716
            i32.const 0
            i32.const 1
            i32.atomic.rmw8.cmpxchg_u
            br_if 0 (;@4;)
            i32.const 1868640
            i64.const 0
            i64.store align=4
            i32.const 1868608
            i64.const 0
            i64.store align=4
            i32.const 1868604
            i32.const 1868608
            i32.store
            call $fn_514
            local.set 3
            i32.const 1868604
            i32.load
            local.tee 4
            i32.const 1868608
            i32.ne
            if  ;; label = @5
              local.get 4
              call $free_if_nonzero_208
            end
            i32.const 1868644
            i32.const 0
            i32.store
            i32.const 1868612
            local.get 3
            i32.store
            i32.const 1868604
            i32.const 1868608
            i32.store
            i32.const 1868608
            i32.const 1868612
            i32.const 4
            i32.const 0
            call $fn_250
            i32.store
            i32.const 1868716
            i32.const 2
            i32.atomic.store8
            br 1 (;@3;)
          end
          loop  ;; label = @4
            i32.const 1868716
            i32.atomic.load8_u
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          i32.const 1868656
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1868656
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1868652
          i32.const 1868604
          i32.store
          i32.const 1868656
          i32.const 257
          i32.store16 align=1
        end
        local.get 2
        i32.const 104
        i32.add
        local.get 1
        local.get 1
        i32.load
        i32.load offset=88
        call_indirect (type 1)
        i32.const 1
        i32.const 180
        i32.const 860896
        i32.const 1868652
        i32.load
        call $fn_1853
        local.get 2
        i32.load offset=104
        local.set 4
        local.get 2
        i32.const 0
        i32.store offset=104
        local.get 0
        i32.load offset=68
        local.set 3
        local.get 0
        local.get 4
        i32.const 140
        i32.add
        i32.const 0
        local.get 4
        select
        i32.store offset=68
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 0)
          local.get 2
          i32.load offset=104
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
          call $fn_241
        end
        block  ;; label = @3
          i32.const 1868704
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1868704
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1868704
          i32.const 257
          i32.store16 align=1
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1868717
              i32.atomic.load8_u
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            i32.const 1868717
            i32.const 0
            i32.const 1
            i32.atomic.rmw8.cmpxchg_u
            br_if 0 (;@4;)
            i32.const 1868696
            i64.const 0
            i64.store align=4
            i32.const 1868664
            i64.const 0
            i64.store align=4
            i32.const 1868660
            i32.const 1868664
            i32.store
            call $fn_514
            local.set 3
            i32.const 1868660
            i32.load
            local.tee 4
            i32.const 1868664
            i32.ne
            if  ;; label = @5
              local.get 4
              call $free_if_nonzero_208
            end
            i32.const 1868700
            i32.const 0
            i32.store
            i32.const 1868668
            local.get 3
            i32.store
            i32.const 1868660
            i32.const 1868664
            i32.store
            i32.const 1868664
            i32.const 1868668
            i32.const 4
            i32.const 0
            call $fn_250
            i32.store
            i32.const 1868717
            i32.const 2
            i32.atomic.store8
            br 1 (;@3;)
          end
          loop  ;; label = @4
            i32.const 1868717
            i32.atomic.load8_u
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          i32.const 1868712
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1868712
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 1868708
          i32.const 1868660
          i32.store
          i32.const 1868712
          i32.const 257
          i32.store16 align=1
        end
        local.get 2
        i32.const 104
        i32.add
        local.get 1
        local.get 1
        i32.load
        i32.load offset=88
        call_indirect (type 1)
        i32.const 0
        i32.const 1920
        i32.const 861088
        i32.const 1868708
        i32.load
        call $fn_1853
        local.get 2
        i32.load offset=104
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=104
        local.get 0
        i32.load offset=64
        local.set 1
        local.get 0
        local.get 3
        i32.const 140
        i32.add
        i32.const 0
        local.get 3
        select
        i32.store offset=64
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 0)
          local.get 2
          i32.load offset=104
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
          call $fn_241
        end
        i32.const 1
        br 1 (;@1;)
      end
      i32.const 0
    end
    local.get 2
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 12975
  ;; Public source: decltype(fp(nullptr)) SkArenaAlloc::make<skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Processor::Make(SkArenaAlloc*, GrAAType, skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::ProcessorFlags)::'lambda'(void*)>(skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::Processor::Make(SkArenaAlloc*, GrAAType, skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::ProcessorFlags)::'lambda'(void*)&&)::'lambda'(char*)::__invoke(char*) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7412
  (func $fn_12975 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 13
    i32.sub
    i32.load8_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 21
      i32.sub
      i32.load
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 165
    i32.sub)
  ;; Function 12976
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: close
  ;; Initial table slot: 7423
  (func $fn_12976 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.load offset=44
    local.set 11
    local.get 4
    if  ;; label = @1
      local.get 0
      local.get 11
      i32.const 8
      i32.or
      local.tee 11
      i32.store offset=44
    end
    local.get 2
    i32.const 165
    i32.const 4
    call $fn_261
    local.set 10
    local.get 2
    i32.load offset=4
    local.set 12
    local.get 2
    local.get 10
    i32.const 160
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 7412
    local.get 10
    local.get 12
    i32.sub
    call $fn_262
    local.get 10
    i32.const 33
    i32.store offset=4
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 10
    i32.const 0
    i32.store offset=40
    local.get 10
    i32.const 1835588
    i32.store
    local.get 10
    local.get 11
    i32.store offset=44
    local.get 10
    i32.const 1839920
    i32.store
    local.get 10
    i64.const 51539607552
    i64.store offset=148 align=4
    local.get 10
    local.get 10
    i32.const 48
    i32.add
    i32.store offset=144
    local.get 10
    i32.const 8
    i32.add
    i32.const 1839952
    i32.const 3
    call $fn_501
    local.get 9
    i32.const 3
    i32.store offset=12
    local.get 9
    i32.const 16
    i32.store8 offset=31
    local.get 10
    i32.const 144
    i32.add
    local.tee 11
    i32.const 26185
    local.get 9
    i32.const 12
    i32.add
    local.tee 12
    local.get 9
    i32.const 31
    i32.add
    local.tee 13
    call $fn_552
    local.get 9
    i32.const 3
    i32.store offset=12
    local.get 9
    i32.const 16
    i32.store8 offset=31
    local.get 11
    i32.const 25535
    local.get 12
    local.get 13
    call $fn_552
    local.get 9
    i32.const 3
    i32.store offset=12
    local.get 9
    i32.const 16
    i32.store8 offset=31
    local.get 11
    i32.const 26853
    local.get 12
    local.get 13
    call $fn_552
    block  ;; label = @1
      local.get 10
      i32.load8_u offset=44
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 9
        i32.const 3
        i32.store offset=12
        local.get 9
        i32.const 16
        i32.store8 offset=31
        local.get 11
        i32.const 58832
        local.get 12
        local.get 13
        call $fn_552
        local.get 9
        i32.const 3
        i32.store offset=12
        local.get 9
        i32.const 16
        i32.store8 offset=31
        local.get 11
        i32.const 31295
        local.get 12
        local.get 13
        call $fn_552
        br 1 (;@1;)
      end
      local.get 9
      i32.const 1
      i32.store offset=12
      local.get 9
      i32.const 14
      i32.store8 offset=31
      local.get 11
      i32.const 58832
      local.get 9
      i32.const 12
      i32.add
      local.get 9
      i32.const 31
      i32.add
      call $fn_552
    end
    local.get 10
    i32.load offset=44
    local.set 12
    local.get 9
    i32.const 1
    i32.store offset=24
    local.get 9
    i32.const 23
    i32.store8 offset=20
    local.get 9
    i32.const 39168
    i32.store offset=12
    local.get 9
    i32.const 3
    i32.const 17
    local.get 12
    i32.const 4
    i32.and
    select
    i32.store offset=16
    local.get 10
    local.get 11
    local.get 9
    i32.const 12
    i32.add
    call $fn_2997
    i32.store offset=156
    local.get 10
    i32.const 24
    i32.add
    local.get 10
    i32.load offset=144
    local.get 10
    i32.load offset=148
    call $fn_501
    local.get 0
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 10
    i32.const 0
    local.get 7
    local.get 8
    call $fn_1162
    i32.store offset=76
    local.get 9
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12977
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7420
  (func $fn_12977 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    local.get 1
    i32.const 36
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=48
    i32.const 136
    i32.add
    local.get 5
    i32.const 15
    i32.add
    call $fn_1268
    local.get 5
    i32.load8_u offset=15
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=44
      i32.const 4
      i32.or
      i32.store offset=44
    end
    local.get 0
    i32.load8_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=44
      i32.const 2
      i32.or
      i32.store offset=44
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12978
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::clipToShape(skgpu::ganesh::SurfaceDrawContext*, SkClipOp, SkMatrix const&, GrShape const&, GrAA) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: close
  ;; Initial table slot: 7419
  (func $fn_12978 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 v128 i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=52
        local.tee 11
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 11
          i32.const 3
          i32.ne
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=44
      i32.const 16
      i32.and
      i32.const 4
      i32.shr_u
      local.get 5
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.store offset=152
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=136 align=8
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=120 align=8
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=104 align=8
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 0
            i32.load offset=48
            call $fn_590
            if  ;; label = @5
              local.get 4
              i32.load8_u offset=52
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.const 104
                i32.add
                local.get 4
                call $fn_793
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=136 align=8
                local.get 1
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=120 align=8
                local.get 1
                i32.const 1
                i32.store offset=152
                br 2 (;@4;)
              end
              local.get 1
              local.get 4
              i32.load offset=48
              i32.store offset=152
              local.get 1
              local.get 4
              v128.load offset=32 align=4
              v128.store offset=136 align=8
              local.get 1
              local.get 4
              v128.load offset=16 align=4
              v128.store offset=120 align=8
              local.get 1
              local.get 4
              v128.load align=4
              v128.store offset=104 align=8
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=36
            local.tee 2
            i32.const 192
            i32.and
            i32.const 128
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.const 15
              i32.const 15
              i32.const 15
              i32.const 192
              local.get 3
              f32.load offset=32
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 3
              f32.load offset=28
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 3
              f32.load offset=24
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 2
              i32.store offset=36
            end
            local.get 2
            i32.const 8
            i32.and
            br_if 3 (;@1;)
            local.get 1
            local.get 0
            i32.load offset=48
            call $fn_303
            local.get 1
            i32.load8_u offset=40
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i64.load offset=32 align=4
            i64.store offset=96
            local.get 1
            local.get 1
            v128.load offset=16 align=4
            v128.store offset=80 align=8
            local.get 1
            local.get 1
            v128.load align=4
            v128.store offset=64 align=8
            local.get 1
            i32.const -64
            i32.sub
            local.get 3
            call $via_picture_recorder_finish_589
            local.get 1
            f32.load offset=68
            local.tee 6
            f32.const 0x0p+0 (;=0;)
            f32.eq
            local.get 1
            f32.load offset=76
            local.tee 7
            f32.const 0x0p+0 (;=0;)
            f32.eq
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 6
              f32.abs
              local.tee 6
              local.get 6
              local.get 1
              f32.load offset=80
              f32.abs
              f32.add
              local.tee 6
              local.get 7
              f32.abs
              local.tee 7
              local.get 1
              f32.load offset=64
              f32.abs
              f32.add
              local.tee 8
              local.get 6
              local.get 8
              f32.gt
              select
              f32.const 0x1p-12 (;=0.000244141;)
              f32.mul
              local.tee 6
              f32.gt
              br_if 4 (;@1;)
              local.get 6
              local.get 7
              f32.lt
              br_if 4 (;@1;)
            end
            local.get 1
            i32.const 128
            i32.store offset=100
            local.get 1
            i32.const 0
            i32.store offset=76
            local.get 1
            i32.const 0
            i32.store offset=68
            local.get 4
            i32.load8_u offset=52
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=8
              local.get 1
              i32.const -64
              i32.sub
              local.get 1
              local.get 4
              call $fn_259
              drop
              local.get 1
              i32.const 104
              i32.add
              local.get 1
              call $fn_793
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=136 align=8
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=120 align=8
              local.get 1
              i32.const 1
              i32.store offset=152
              br 1 (;@4;)
            end
            local.get 1
            local.get 4
            local.get 1
            i32.const -64
            i32.sub
            call $fn_1246
            local.get 1
            i32.load8_u offset=52
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load offset=48
              i32.store offset=152
              local.get 1
              local.get 1
              v128.load offset=32 align=4
              v128.store offset=136 align=8
              local.get 1
              local.get 1
              v128.load offset=16 align=4
              v128.store offset=120 align=8
              local.get 1
              local.get 1
              v128.load align=4
              v128.store offset=104 align=8
              br 1 (;@4;)
            end
            br 3 (;@1;)
          end
          local.get 1
          i32.const 0
          i32.store offset=48
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store
          local.get 0
          i32.load offset=48
          local.tee 3
          i32.const 40
          i32.add
          local.set 2
          block  ;; label = @4
            local.get 3
            i32.load offset=88
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load offset=152
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 1
            local.get 2
            local.get 1
            i32.const 104
            i32.add
            call $fn_3612
            local.get 1
            i32.load offset=48
            i32.eqz
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=64 align=8
          local.get 1
          i32.const -64
          i32.sub
          local.tee 3
          local.get 2
          local.get 1
          i32.const 104
          i32.add
          call $fn_3104
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          call $fn_793
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          local.get 1
          i32.const 1
          i32.store offset=48
          br 1 (;@2;)
        end
        i32.const 3
        local.set 10
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=48
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=64 align=8
      local.get 1
      i32.const -64
      i32.sub
      local.get 1
      call $fn_259
      drop
      local.get 1
      f32.load offset=72
      local.get 1
      f32.load offset=64
      f32.sub
      f32.const 0x1p+0 (;=1;)
      f32.lt
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=76
      local.get 1
      f32.load offset=68
      f32.sub
      f32.const 0x1p+0 (;=1;)
      f32.lt
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.tee 0
      i32.load8_u offset=92
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        v128.load offset=96 align=4
        local.tee 9
        local.get 9
        local.get 9
        local.get 9
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
        f32x4.sub
        local.get 0
        v128.load offset=40 align=4
        local.tee 9
        local.get 9
        local.get 9
        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
        f32x4.sub
        f32x4.div
        local.get 1
        v128.load
        local.get 9
        f32x4.sub
        f32x4.mul
        f32x4.add
        v128.store offset=96 align=4
      end
      local.get 0
      local.get 1
      v128.load
      v128.store offset=40 align=4
      local.get 0
      local.get 1
      i32.load offset=48
      i32.store offset=88
      local.get 0
      local.get 1
      v128.load offset=32
      v128.store offset=72 align=4
      local.get 0
      local.get 1
      v128.load offset=16
      v128.store offset=56 align=4
      i32.const 1
      local.set 10
    end
    local.get 1
    i32.const 160
    i32.add
    global.set 0
    local.get 10)
  ;; Function 12979
  ;; Initial table slot: 7418
  (func $fn_12979 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=60
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=64
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=216
      local.get 0
      i32.load offset=76
      local.tee 3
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
      i32.load offset=76
      local.tee 3
      i32.load offset=132
      local.set 4
      local.get 3
      i32.load offset=124
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.load offset=216
        local.tee 3
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.const 0
        local.get 5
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
      i32.load offset=64
      local.set 3
      local.get 0
      i32.load offset=68
      local.set 4
      local.get 0
      i64.const 0
      i64.store offset=64 align=4
      local.get 0
      i32.load offset=60
      local.set 5
      local.get 0
      i32.const 0
      i32.store offset=60
      local.get 1
      i32.load offset=216
      local.get 2
      local.get 5
      i32.store offset=8
      local.get 2
      local.get 4
      i32.store offset=12
      local.get 2
      local.get 3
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
      i32.const 90
      local.get 0
      i32.load offset=56
      local.get 0
      i32.load offset=72
      call $fn_3823
      local.set 3
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 12980
  ;; Public source: portable::div_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 603
  (func $fn_12980 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    f32x4.div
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
  ;; Function 12981
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7417
  (func $fn_12981 (type 8) (param i32 i32 i32 i32) (result i32)
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.const 36
      i32.add
      local.get 1
      i32.const 36
      i32.add
      i32.const 0
      call $fn_991
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      local.get 1
      i32.load offset=44
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.get 1
      i32.load offset=48
      i32.store
      local.get 0
      local.get 1
      i32.load offset=52
      i32.store offset=52
      local.get 0
      local.get 0
      i32.load offset=56
      local.get 1
      i32.load offset=56
      i32.add
      i32.store offset=56
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 12982
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7416
  (func $fn_12982 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=76
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=36
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12983
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::name() const | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7415
  (func $fn_12983 (type 1) (param i32) (result i32)
    i32.const 45892)
  ;; Function 12984
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::~FillRRectOpImpl() | match: likely
  ;; Initial table slot: 7414
  (func $fn_12984 (type 0) (param i32)
    (local i32)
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
    local.get 0
    i32.load offset=64
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=60
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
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
  ;; Function 12985
  ;; Public source: skgpu::ganesh::FillRRectOp::(anonymous namespace)::FillRRectOpImpl::~FillRRectOpImpl() | src/gpu/ganesh/ops/FillRRectOp.cpp | match: exact
  ;; Initial table slot: 7413
  (func $fn_12985 (type 1) (param i32) (result i32)
    (local i32)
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
    local.get 0
    i32.load offset=64
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=60
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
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
  ;; Function 12986
  ;; Public source: portable::div_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 602
  (func $fn_12986 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      f32x4.div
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
  ;; Function 12987
  ;; Public source: skgpu::ganesh::ClearOp::name() const | src/gpu/ganesh/ops/ClearOp.cpp | match: exact
  ;; Initial table slot: 7407
  (func $fn_12987 (type 1) (param i32) (result i32)
    i32.const 42668)
  ;; Function 12988
  ;; Public source: skgpu::ganesh::ClearOp::~ClearOp() | src/gpu/ganesh/ops/ClearOp.cpp | match: exact
  ;; Initial table slot: 7406
  (func $fn_12988 (type 0) (param i32)
    (local i32)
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
  ;; Function 12989
  ;; Public source: portable::mul_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 601
  (func $fn_12989 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.mul
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.mul
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.mul
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.mul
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
  ;; Function 12990
  ;; Public source: skgpu::ganesh::ClearOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/ClearOp.cpp | match: exact
  ;; Initial table slot: 7411
  (func $fn_12990 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=80
    local.tee 3
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 1
      i32.load offset=216
      local.set 3
      local.get 2
      local.get 0
      v128.load offset=60 align=4
      v128.store align=8
      global.get 0
      i32.const 16
      i32.sub
      local.tee 4
      global.set 0
      local.get 3
      i32.const 1
      i32.store offset=24
      local.get 3
      i32.load
      i32.load offset=64
      local.set 5
      local.get 4
      local.get 2
      v128.load align=4
      v128.store align=8
      local.get 3
      local.get 0
      i32.const 36
      i32.add
      local.get 4
      local.get 5
      call_indirect (type 4)
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      local.get 0
      i32.load offset=80
    else
      local.get 3
    end
    i32.const 2
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=76
      local.set 3
      local.get 1
      i32.load offset=216
      local.tee 1
      i32.const 1
      i32.store offset=24
      local.get 1
      local.get 0
      i32.const 36
      i32.add
      local.get 3
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 4)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 12991
  ;; Public source: skgpu::ganesh::ClearOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/ClearOp.cpp | match: exact
  ;; Initial table slot: 7408
  (func $fn_12991 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=80
        local.tee 2
        local.get 0
        i32.load offset=80
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=44
                local.tee 7
                i32.const 0
                i32.gt_s
                local.get 1
                i32.load offset=48
                local.tee 8
                i32.const 0
                i32.gt_s
                i32.or
                local.tee 11
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=52
                local.get 1
                i32.load offset=36
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=56
                local.get 1
                i32.load offset=40
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=56
              local.set 2
              local.get 0
              i32.load offset=36
              local.set 6
              local.get 0
              i32.load offset=52
              local.set 3
              block  ;; label = @6
                local.get 0
                i32.load offset=44
                local.tee 9
                i32.const 0
                i32.gt_s
                local.get 0
                i32.load offset=48
                local.tee 10
                i32.const 0
                i32.gt_s
                i32.or
                local.tee 12
                br_if 0 (;@6;)
                local.get 3
                local.get 6
                i32.lt_s
                br_if 0 (;@6;)
                local.get 2
                local.get 0
                i32.load offset=40
                i32.ge_s
                br_if 2 (;@4;)
              end
              local.get 3
              i64.extend_i32_s
              local.get 9
              i64.extend_i32_s
              i64.sub
              local.tee 4
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 2
              i64.extend_i32_s
              local.get 10
              i64.extend_i32_s
              i64.sub
              local.tee 5
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 4
              local.get 5
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=56
              local.tee 13
              local.get 2
              i32.lt_s
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=52
              local.tee 14
              local.get 3
              i32.lt_s
              br_if 1 (;@4;)
              local.get 8
              local.get 10
              i32.gt_s
              br_if 1 (;@4;)
              local.get 7
              local.get 9
              i32.gt_s
              br_if 1 (;@4;)
              local.get 14
              i64.extend_i32_s
              local.get 7
              i64.extend_i32_s
              i64.sub
              local.tee 4
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 13
              i64.extend_i32_s
              local.get 8
              i64.extend_i32_s
              i64.sub
              local.tee 5
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 4
              local.get 5
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const 36
            i32.add
            local.tee 2
            local.get 1
            i32.const 36
            i32.add
            local.tee 3
            v128.load align=4
            v128.store align=4
            local.get 2
            local.get 3
            i64.load offset=16 align=4
            i64.store offset=16 align=4
            local.get 0
            local.get 1
            v128.load offset=60 align=4
            v128.store offset=60 align=4
            local.get 0
            local.get 1
            i32.load8_u offset=76
            i32.store8 offset=76
            br 2 (;@2;)
          end
          local.get 1
          f32.load offset=60
          local.get 0
          f32.load offset=60
          f32.ne
          br_if 2 (;@1;)
          local.get 1
          f32.load offset=64
          local.get 0
          f32.load offset=64
          f32.ne
          br_if 2 (;@1;)
          local.get 1
          f32.load offset=68
          local.get 0
          f32.load offset=68
          f32.ne
          br_if 2 (;@1;)
          local.get 1
          f32.load offset=72
          local.get 0
          f32.load offset=72
          f32.ne
          br_if 2 (;@1;)
          local.get 1
          i32.load8_u offset=76
          local.get 0
          i32.load8_u offset=76
          i32.ne
          br_if 2 (;@1;)
          local.get 12
          local.get 3
          local.get 6
          i32.lt_s
          i32.or
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.load offset=40
            i32.ge_s
            br_if 2 (;@2;)
          end
          local.get 1
          i32.load offset=56
          local.set 0
          local.get 11
          local.get 1
          i32.load offset=52
          local.tee 6
          local.get 1
          i32.load offset=36
          i32.lt_s
          i32.or
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.load offset=40
            i32.ge_s
            br_if 3 (;@1;)
          end
          local.get 6
          i64.extend_i32_s
          local.get 7
          i64.extend_i32_s
          i64.sub
          local.tee 4
          i64.const 0
          i64.le_s
          br_if 2 (;@1;)
          local.get 0
          i64.extend_i32_s
          local.get 8
          i64.extend_i32_s
          i64.sub
          local.tee 5
          i64.const 0
          i64.le_s
          br_if 2 (;@1;)
          local.get 4
          local.get 5
          i64.or
          i64.const 2147483647
          i64.gt_u
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          i32.gt_s
          br_if 2 (;@1;)
          local.get 3
          local.get 6
          i32.lt_s
          br_if 2 (;@1;)
          local.get 8
          local.get 10
          i32.lt_s
          br_if 2 (;@1;)
          local.get 7
          local.get 9
          i32.lt_s
          br_if 2 (;@1;)
          local.get 3
          i64.extend_i32_s
          local.get 9
          i64.extend_i32_s
          i64.sub
          local.tee 4
          i64.const 0
          i64.le_s
          br_if 2 (;@1;)
          local.get 2
          i64.extend_i32_s
          local.get 10
          i64.extend_i32_s
          i64.sub
          local.tee 5
          i64.const 0
          i64.le_s
          br_if 2 (;@1;)
          local.get 4
          local.get 5
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.load offset=36
        local.get 0
        i32.load offset=36
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=40
        local.get 0
        i32.load offset=40
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=44
        local.get 0
        i32.load offset=44
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=48
        local.get 0
        i32.load offset=48
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=52
        local.get 0
        i32.load offset=52
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=56
        local.get 0
        i32.load offset=56
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 0
          local.get 1
          v128.load offset=60 align=4
          v128.store offset=60 align=4
          local.get 1
          i32.load offset=80
        else
          local.get 2
        end
        i32.const 2
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load8_u offset=76
          i32.store8 offset=76
        end
        local.get 0
        i32.const 3
        i32.store offset=80
      end
      i32.const 0
      return
    end
    i32.const 2)
  ;; Function 12992
  ;; Public source: (anonymous namespace)::FillRectOpImpl::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/FillRectOp.cpp | match: close
  ;; Initial table slot: 7405
  (func $fn_12992 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 1
    i32.const 2
    local.get 0
    i32.load offset=64
    i32.const 1
    i32.gt_s
    select
    i32.const 0
    local.get 0
    i32.load8_u offset=41
    local.tee 2
    i32.const 3
    i32.and
    i32.const 1
    i32.ne
    select
    i32.const 4
    i32.shl
    i32.const 48
    i32.and
    local.get 2
    i32.const 4
    i32.shl
    i32.const 64
    i32.and
    local.get 0
    i32.load16_u offset=72
    i32.const 2
    i32.shl
    i32.const 12
    i32.and
    local.get 0
    i32.load16_u offset=84
    i32.const 7
    i32.shl
    i32.const 384
    i32.and
    local.get 0
    i32.load offset=68
    local.tee 3
    i32.const 3
    i32.and
    i32.or
    i32.or
    local.get 2
    i32.const 8
    i32.and
    i32.const 8
    i32.shl
    i32.or
    i32.or
    i32.const 1024
    i32.const 0
    local.get 2
    i32.const 3
    i32.and
    i32.const 1
    i32.eq
    local.tee 2
    select
    i32.or
    i32.or
    i32.const 4096
    i32.const 0
    local.get 2
    select
    i32.const 0
    local.get 3
    i32.const 1
    i32.gt_s
    select
    i32.add
    i32.store16 offset=12
    local.get 0
    i32.load offset=64
    local.set 3
    block  ;; label = @1
      local.get 1
      local.get 4
      i32.const 12
      i32.add
      local.tee 5
      call $fn_1848
      local.get 3
      i32.const 3
      i32.const 2
      local.get 2
      select
      i32.shl
      local.tee 3
      local.get 0
      i32.const 88
      i32.add
      local.get 0
      i32.const 96
      i32.add
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 10)
      local.tee 2
      if (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=76
          if  ;; label = @4
            local.get 5
            call $fn_1848
            local.get 3
            i32.mul
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 0
            i32.load offset=76
            local.get 3
            memory.copy
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 12
          i32.add
          local.get 2
          call $fn_6382
        end
        i32.const 1
        local.set 2
        local.get 4
        i32.load16_u offset=12
        local.tee 3
        i32.const 48
        i32.and
        i32.const 32
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32.const 8
        i32.add
        local.get 1
        local.get 3
        i32.const 4
        i32.shr_u
        i32.const 3
        i32.and
        call $fn_6389
        local.get 4
        i32.load offset=8
        local.set 3
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.load offset=92
        local.set 1
        local.get 0
        local.get 3
        i32.store offset=92
        local.get 1
        if (result i32)  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 0)
          local.get 4
          i32.load offset=8
          local.tee 1
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 0
          i32.load offset=92
        else
          local.get 3
        end
        br_if 1 (;@1;)
        i32.const 116524
      else
        i32.const 116476
      end
      i32.const 0
      call $fn_231
      i32.const 0
      local.set 2
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12993
  ;; Public source: (anonymous namespace)::FillRectOpImpl::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/FillRectOp.cpp | match: likely
  ;; Initial table slot: 7404
  (func $fn_12993 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 1
    i32.const 2
    local.get 0
    i32.load offset=64
    i32.const 1
    i32.gt_s
    select
    i32.const 0
    local.get 0
    i32.load8_u offset=41
    local.tee 10
    i32.const 3
    i32.and
    i32.const 1
    i32.ne
    select
    i32.const 4
    i32.shl
    i32.const 48
    i32.and
    local.get 10
    i32.const 4
    i32.shl
    i32.const 64
    i32.and
    local.get 0
    i32.load16_u offset=72
    i32.const 2
    i32.shl
    i32.const 12
    i32.and
    local.get 0
    i32.load16_u offset=84
    i32.const 7
    i32.shl
    i32.const 384
    i32.and
    local.get 0
    i32.load offset=68
    local.tee 11
    i32.const 3
    i32.and
    i32.or
    i32.or
    i32.or
    i32.const 1024
    i32.const 0
    local.get 10
    i32.const 3
    i32.and
    i32.const 1
    i32.eq
    local.tee 12
    select
    i32.or
    local.get 10
    i32.const 8
    i32.and
    i32.const 8
    i32.shl
    i32.or
    i32.const 4096
    i32.const 0
    local.get 12
    select
    i32.const 0
    local.get 11
    i32.const 1
    i32.gt_s
    select
    i32.or
    i32.or
    i32.store16 offset=12
    local.get 0
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 2
    i32.const 285
    i32.const 8
    call $fn_261
    local.set 0
    local.get 2
    i32.load offset=4
    local.set 1
    local.get 2
    local.get 0
    i32.const 280
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 7370
    local.get 0
    local.get 1
    i32.sub
    call $fn_262
    local.get 0
    i32.const 54
    i32.store offset=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 1835588
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=44 align=4
    local.get 0
    i32.const 1839572
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=60 align=4
    local.get 0
    i32.const 1
    i32.store offset=56
    local.get 0
    i64.const 0
    i64.store offset=76 align=4
    local.get 0
    i32.const 1
    i32.store offset=72
    local.get 0
    i64.const 0
    i64.store offset=92 align=4
    local.get 0
    i32.const 1
    i32.store offset=88
    local.get 0
    i64.const 0
    i64.store offset=108 align=4
    local.get 0
    i32.const 1
    i32.store offset=104
    local.get 0
    i32.const 1
    i32.store offset=120
    local.get 0
    i64.const 0
    i64.store offset=124 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=52
    local.get 0
    i32.const 0
    i32.store8 offset=68
    local.get 0
    i32.const 0
    i32.store8 offset=84
    local.get 0
    i32.const 0
    i32.store8 offset=100
    local.get 0
    i32.const 0
    i32.store8 offset=116
    local.get 0
    i32.const 0
    i32.store8 offset=132
    local.get 0
    i32.const 1
    i32.store offset=164
    local.get 0
    i64.const 0
    i64.store offset=156 align=4
    local.get 0
    i32.const 0
    i32.store16 offset=152 align=1
    local.get 0
    i32.const 0
    i32.store offset=148
    local.get 0
    i32.const 0
    i32.store8 offset=141
    local.get 0
    i32.const 1
    i32.store offset=136
    local.get 0
    i32.const 0
    i32.store8 offset=264
    local.get 0
    i64.const 5
    i64.store offset=256
    local.get 0
    i32.const 0
    i32.store8 offset=248
    local.get 0
    i32.const 0
    i32.store8 offset=274
    local.get 0
    i32.const 12816
    i32.store16 offset=272
    local.get 0
    local.get 9
    i32.const 12
    i32.add
    call $fn_6386
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    local.get 9
    i32.load16_u offset=12
    i32.const 4
    i32.shr_u
    i32.const 3
    i32.and
    local.tee 0
    i32.const 2
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 3
      i32.eq
      if  ;; label = @2
        unreachable
      end
      i32.const 1
    else
      i32.const 0
    end
    local.get 7
    local.get 8
    call $fn_1845
    i32.store offset=80
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12994
  ;; Public source: (anonymous namespace)::FillRectOpImpl::programInfo() | src/gpu/ganesh/ops/FillRectOp.cpp | match: exact
  ;; Initial table slot: 7403
  (func $fn_12994 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=80)
  ;; Function 12995
  ;; Public source: (anonymous namespace)::FillRectOpImpl::onPrePrepareDraws(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/FillRectOp.cpp | match: close
  ;; Initial table slot: 7402
  (func $fn_12995 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $fn_2785
    local.get 7
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 7
    i32.load offset=8
    local.set 1
    local.get 7
    i32.const 1
    i32.const 2
    local.get 0
    i32.load offset=64
    i32.const 1
    i32.gt_s
    select
    i32.const 0
    local.get 0
    i32.load8_u offset=41
    local.tee 2
    i32.const 3
    i32.and
    i32.const 1
    i32.ne
    select
    i32.const 4
    i32.shl
    i32.const 48
    i32.and
    local.get 2
    i32.const 4
    i32.shl
    i32.const 64
    i32.and
    local.get 0
    i32.load16_u offset=72
    i32.const 2
    i32.shl
    i32.const 12
    i32.and
    local.get 0
    i32.load16_u offset=84
    i32.const 7
    i32.shl
    i32.const 384
    i32.and
    local.get 0
    i32.load offset=68
    local.tee 3
    i32.const 3
    i32.and
    i32.or
    i32.or
    local.get 2
    i32.const 8
    i32.and
    i32.const 8
    i32.shl
    i32.or
    i32.or
    i32.const 1024
    i32.const 0
    local.get 2
    i32.const 3
    i32.and
    i32.const 1
    i32.eq
    local.tee 2
    select
    i32.or
    i32.or
    i32.const 4096
    i32.const 0
    local.get 2
    select
    i32.const 0
    local.get 3
    i32.const 1
    i32.gt_s
    select
    i32.add
    i32.store16 offset=4
    local.get 0
    i32.load offset=64
    local.set 3
    local.get 7
    i32.const 4
    i32.add
    call $fn_1848
    local.get 3
    i32.const 3
    i32.const 2
    local.get 2
    select
    i32.shl
    i32.mul
    local.tee 2
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load offset=4
    local.tee 6
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 1
      call $fn_232
      local.get 1
      i32.load offset=4
      local.set 6
    end
    local.get 1
    local.get 2
    local.get 6
    i32.add
    i32.store offset=4
    local.get 0
    local.get 6
    i32.store offset=76
    local.get 0
    local.get 7
    i32.const 4
    i32.add
    local.get 6
    call $fn_6382
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12996
  ;; Public source: (anonymous namespace)::FillRectOpImpl::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/FillRectOp.cpp | match: exact
  ;; Initial table slot: 7400
  (func $fn_12996 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 v128 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.load offset=52
    local.tee 6
    v128.load offset=4 align=4
    v128.store offset=60 align=4
    local.get 5
    i32.const 3
    i32.const 1
    local.get 6
    f32.load offset=16
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    local.tee 7
    i32.store offset=56
    local.get 6
    local.get 1
    i32.load offset=60
    i32.add
    local.set 9
    loop  ;; label = @1
      local.get 6
      local.get 9
      i32.lt_u
      if  ;; label = @2
        local.get 6
        i32.const 72
        i32.const 56
        local.get 6
        i32.load8_u
        local.tee 8
        i32.const 3
        i32.and
        i32.const 3
        i32.eq
        select
        i32.add
        local.get 8
        i32.const 27
        i32.shl
        i32.const 31
        i32.shr_s
        i32.const 48
        i32.const 32
        local.get 8
        i32.const 12
        i32.and
        i32.const 12
        i32.eq
        select
        i32.and
        i32.add
        local.set 6
      end
      block  ;; label = @2
        local.get 6
        local.get 9
        i32.lt_u
        if  ;; label = @3
          local.get 6
          f32.load offset=16
          local.set 12
          local.get 6
          v128.load offset=4 align=4
          local.set 13
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=40 align=8
          block  ;; label = @4
            local.get 7
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            v128.load offset=60 align=4
            local.tee 14
            local.get 13
            f32x4.eq
            i32x4.bitmask
            i32.const 15
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 14
            v128.store offset=40 align=8
            local.get 7
            local.set 8
            br 2 (;@2;)
          end
          i32.const 2
          local.set 8
          local.get 7
          i32.const 2
          i32.const 0
          local.get 12
          f32.const 0x1p+0 (;=1;)
          f32.eq
          select
          i32.and
          br_if 1 (;@2;)
          local.get 5
          i32.const 0
          i32.store offset=72
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=56 align=8
        end
        local.get 1
        i32.load offset=44
        local.set 10
        local.get 1
        i32.load8_u offset=41
        i32.const 3
        i32.and
        i32.const 1
        i32.eq
        local.set 11
        local.get 0
        local.get 1
        i32.const 36
        i32.add
        local.get 2
        local.get 3
        local.get 4
        local.get 11
        local.get 5
        i32.const 56
        i32.add
        call $fn_2189
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load8_u offset=56
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 5
              local.get 5
              v128.load offset=60 align=4
              v128.store offset=40 align=8
              local.get 5
              local.get 5
              v128.load offset=60 align=4
              v128.store offset=24 align=8
              local.get 1
              local.get 5
              i32.const 24
              i32.add
              call $fn_3793
              i32.store offset=84
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 1
                i32.load offset=60
                local.set 2
                block (result i32)  ;; label = @7
                  local.get 1
                  i32.load offset=52
                  local.tee 3
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  local.get 7
                  local.get 2
                  local.get 3
                  i32.add
                  local.get 7
                  i32.le_u
                  br_if 0 (;@7;)
                  drop
                  local.get 7
                  i32.const 72
                  i32.const 56
                  local.get 7
                  i32.load8_u
                  local.tee 4
                  i32.const 3
                  i32.and
                  i32.const 3
                  i32.eq
                  select
                  i32.add
                  local.get 4
                  i32.const 27
                  i32.shl
                  i32.const 31
                  i32.shr_s
                  i32.const 48
                  i32.const 32
                  local.get 4
                  i32.const 12
                  i32.and
                  i32.const 12
                  i32.eq
                  select
                  i32.and
                  i32.add
                end
                local.set 6
                local.get 6
                local.get 2
                local.get 3
                i32.add
                i32.ge_u
                br_if 2 (;@4;)
                local.get 6
                local.get 5
                v128.load offset=40 align=8
                v128.store offset=4 align=4
                local.get 6
                local.set 7
                br 0 (;@6;)
              end
              unreachable
            end
            i32.const 0
            local.set 2
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 1
              local.get 2
              i32.store offset=84
              local.get 1
              i32.load offset=60
              local.set 3
              block (result i32)  ;; label = @6
                local.get 1
                i32.load offset=52
                local.tee 4
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                drop
                local.get 7
                local.get 3
                local.get 4
                i32.add
                local.get 7
                i32.le_u
                br_if 0 (;@6;)
                drop
                local.get 7
                i32.const 72
                i32.const 56
                local.get 7
                i32.load8_u
                local.tee 6
                i32.const 3
                i32.and
                i32.const 3
                i32.eq
                select
                i32.add
                local.get 6
                i32.const 27
                i32.shl
                i32.const 31
                i32.shr_s
                i32.const 48
                i32.const 32
                local.get 6
                i32.const 12
                i32.and
                i32.const 12
                i32.eq
                select
                i32.and
                i32.add
              end
              local.set 6
              local.get 6
              local.get 3
              local.get 4
              i32.add
              i32.ge_u
              br_if 2 (;@3;)
              local.get 5
              local.get 6
              v128.load offset=4 align=4
              v128.store offset=8 align=8
              local.get 5
              i32.const 8
              i32.add
              call $fn_3793
              local.set 2
              local.get 1
              i32.load offset=84
              local.tee 3
              local.get 2
              local.get 2
              local.get 3
              i32.lt_s
              select
              local.set 2
              local.get 6
              local.set 7
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 1
          i32.load offset=84
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u
          i32.const 16
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.store offset=84
        end
        local.get 5
        i32.const 80
        i32.add
        global.set 0
        return
      end
      local.get 5
      local.get 8
      i32.store offset=56
      local.get 5
      local.get 5
      v128.load offset=40 align=8
      v128.store offset=60 align=4
      local.get 8
      local.set 7
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 12997
  ;; Public source: portable::mul_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 600
  (func $fn_12997 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.mul
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.mul
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.mul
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
  ;; Function 12998
  ;; Public source: (anonymous namespace)::FillRectOpImpl::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/FillRectOp.cpp | match: likely
  ;; Initial table slot: 7399
  (func $fn_12998 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=88
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.const 2
      local.get 0
      i32.load offset=64
      i32.const 1
      i32.gt_s
      select
      i32.const 0
      local.get 0
      i32.load8_u offset=41
      local.tee 3
      i32.const 3
      i32.and
      i32.const 1
      i32.ne
      select
      i32.const 4
      i32.shl
      i32.const 48
      i32.and
      i32.const 4096
      i32.const 0
      local.get 3
      i32.const 3
      i32.and
      i32.const 1
      i32.eq
      local.tee 5
      select
      i32.const 0
      local.get 0
      i32.load offset=68
      local.tee 6
      i32.const 1
      i32.gt_s
      select
      i32.or
      local.get 3
      i32.const 4
      i32.shl
      i32.const 64
      i32.and
      local.get 0
      i32.load16_u offset=72
      i32.const 2
      i32.shl
      i32.const 12
      i32.and
      local.get 0
      i32.load16_u offset=84
      i32.const 7
      i32.shl
      i32.const 384
      i32.and
      local.get 6
      i32.const 3
      i32.and
      i32.or
      i32.or
      i32.or
      local.get 3
      i32.const 8
      i32.and
      i32.const 8
      i32.shl
      i32.or
      i32.const 1024
      i32.const 0
      local.get 5
      select
      i32.or
      i32.or
      local.tee 3
      i32.store16
      local.get 3
      i32.const 48
      i32.and
      i32.const 32
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=92
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=80
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        i32.const 0
        local.get 1
        select
        call $fn_632
        local.get 0
        i32.load offset=80
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=64
      drop
      local.get 1
      i32.load offset=216
      local.get 3
      local.get 2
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
        local.set 3
        local.get 1
        i32.load offset=216
        local.tee 2
        i32.load offset=24
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 2
          i32.load
          i32.load offset=28
          call_indirect (type 2)
        end
      end
      local.get 0
      i32.load offset=88
      local.set 2
      local.get 0
      i32.load offset=92
      local.set 3
      local.get 0
      i64.const 0
      i64.store offset=88 align=4
      local.get 1
      i32.load offset=216
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      local.get 3
      i32.store offset=12
      local.get 4
      local.get 2
      i32.store offset=4
      local.get 4
      i32.const 12
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 4
      i32.add
      i32.const 0
      call $fn_937
      local.get 4
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 4
      i32.load offset=8
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 4
      i32.load offset=12
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=80
      local.tee 2
      i32.load offset=132
      local.set 3
      local.get 2
      i32.load offset=124
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.load offset=216
        local.tee 2
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.const 0
        local.get 5
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.store offset=24
      end
      local.get 1
      i32.load offset=204
      i32.load offset=8
      local.get 1
      i32.load offset=216
      local.get 4
      i32.const 0
      local.get 0
      i32.load offset=64
      local.get 0
      i32.load offset=96
      call $fn_6388
      local.set 7
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 12999
  ;; Public source: (anonymous namespace)::FillRectOpImpl::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/FillRectOp.cpp | match: close
  ;; Initial table slot: 7398
  (func $fn_12999 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=41
        i32.const 3
        i32.and
        local.tee 2
        local.get 1
        i32.load8_u offset=41
        i32.const 3
        i32.and
        local.tee 3
        i32.eq
        local.tee 5
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.and
        br_if 0 (;@2;)
        i32.const 2
        local.set 4
        local.get 2
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        br_if 1 (;@1;)
      end
      i32.const 2
      local.set 4
      local.get 1
      i32.const -64
      i32.sub
      i32.load
      local.get 0
      i32.load offset=64
      i32.add
      local.tee 6
      i32.const 512
      i32.gt_s
      local.get 6
      i32.const 4096
      i32.gt_s
      local.get 2
      local.get 3
      i32.eq
      local.get 2
      i32.const 1
      i32.ne
      i32.and
      i32.eqz
      select
      br_if 0 (;@1;)
      local.get 0
      i32.const 36
      i32.add
      local.get 1
      i32.const 36
      i32.add
      i32.const 1
      call $fn_1603
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=84
      local.tee 2
      local.get 1
      i32.load offset=84
      local.tee 3
      local.get 2
      local.get 3
      i32.gt_s
      select
      i32.store offset=84
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load8_u offset=41
        i32.const 252
        i32.and
        i32.const 1
        i32.or
        i32.store8 offset=41
      end
      local.get 0
      i32.const 48
      i32.add
      local.get 1
      i32.load offset=52
      local.get 1
      i32.load offset=60
      call $fn_1257
      local.get 0
      local.get 0
      i32.load offset=64
      local.get 1
      i32.const -64
      i32.sub
      i32.load
      i32.add
      i32.store offset=64
      local.get 1
      i32.load offset=68
      local.tee 2
      local.get 0
      i32.load offset=68
      i32.gt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.store offset=68
      end
      i32.const 0
      local.set 4
      local.get 1
      i32.load offset=72
      local.tee 1
      local.get 0
      i32.load offset=72
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store offset=72
    end
    local.get 4)
