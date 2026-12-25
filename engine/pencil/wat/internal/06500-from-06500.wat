  ;; Function 6500
  ;; Initial table slot: 8875
  (func $fn_6500 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 68
    i32.sub
    i32.load
    i32.add)
  ;; Function 6501
  ;; Initial table slot: 8874
  (func $fn_6501 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const -64
    i32.add
    i32.load
    i32.add)
  ;; Function 6502
  ;; Initial table slot: 8884
  (func $fn_6502 (type 0) (param i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 32
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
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
      call $fn_241
    end
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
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
      call $fn_241
    end
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_941)
  ;; Function 6503
  ;; Initial table slot: 8883
  (func $fn_6503 (type 0) (param i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 28
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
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
      call $fn_241
    end
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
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
      call $fn_241
    end
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    call $fn_941)
  ;; Function 6504
  ;; Public source: GrAttachment::getResourceType() const | src/gpu/ganesh/GrAttachment.cpp (shared by several files) | match: exact
  ;; Initial table slot: 8843
  (func $fn_6504 (type 1) (param i32) (result i32)
    i32.const 29815
    i32.const 63562
    local.get 0
    i32.load8_u offset=160
    i32.const 1
    i32.eq
    select)
  ;; Function 6505
  ;; Public source: portable::matrix_multiply_4(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 563
  (func $fn_6505 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.tee 13
    local.get 12
    i32.load8_u offset=6
    local.tee 17
    local.get 12
    i32.load8_u offset=5
    local.tee 15
    i32.mul
    i32.const 4
    i32.shl
    i32.add
    local.tee 14
    local.get 15
    i32.const 6
    i32.shl
    i32.add
    local.set 18
    local.get 14
    local.get 15
    i32.const 4
    i32.shl
    local.tee 12
    i32.add
    local.tee 19
    local.get 12
    i32.add
    local.tee 20
    local.get 12
    i32.add
    local.set 21
    local.get 14
    i32.const 48
    i32.add
    local.get 12
    i32.add
    local.tee 22
    local.get 12
    i32.add
    local.tee 23
    local.get 12
    i32.add
    local.set 24
    local.get 14
    i32.const 32
    i32.add
    local.get 12
    i32.add
    local.tee 25
    local.get 12
    i32.add
    local.tee 26
    local.get 12
    i32.add
    local.set 27
    local.get 14
    i32.const 16
    i32.add
    local.get 12
    i32.add
    local.tee 28
    local.get 12
    i32.add
    local.tee 29
    local.get 12
    i32.add
    local.set 30
    local.get 15
    i32.const 1
    i32.ne
    local.set 31
    local.get 15
    i32.const 2
    i32.eq
    local.set 32
    local.get 15
    i32.const 3
    i32.eq
    local.set 15
    loop  ;; label = @1
      local.get 13
      local.get 14
      v128.load
      local.get 18
      local.get 16
      i32.const 6
      i32.shl
      i32.add
      local.tee 12
      v128.load
      f32x4.mul
      local.get 19
      v128.load
      local.get 12
      v128.load offset=16
      f32x4.mul
      f32x4.add
      local.get 20
      v128.load
      local.get 12
      v128.load offset=32
      f32x4.mul
      f32x4.add
      local.get 21
      v128.load
      local.get 12
      v128.load offset=48
      f32x4.mul
      f32x4.add
      v128.store
      block (result i32)  ;; label = @2
        local.get 13
        i32.const 16
        i32.add
        local.get 31
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 14
        v128.load offset=16
        local.get 12
        v128.load
        f32x4.mul
        local.get 28
        v128.load
        local.get 12
        v128.load offset=16
        f32x4.mul
        f32x4.add
        local.get 29
        v128.load
        local.get 12
        v128.load offset=32
        f32x4.mul
        f32x4.add
        local.get 30
        v128.load
        local.get 12
        v128.load offset=48
        f32x4.mul
        f32x4.add
        v128.store offset=16
        local.get 13
        i32.const 32
        i32.add
        local.get 32
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 14
        v128.load offset=32
        local.get 12
        v128.load
        f32x4.mul
        local.get 25
        v128.load
        local.get 12
        v128.load offset=16
        f32x4.mul
        f32x4.add
        local.get 26
        v128.load
        local.get 12
        v128.load offset=32
        f32x4.mul
        f32x4.add
        local.get 27
        v128.load
        local.get 12
        v128.load offset=48
        f32x4.mul
        f32x4.add
        v128.store offset=32
        local.get 13
        i32.const 48
        i32.add
        local.get 15
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 14
        v128.load offset=48
        local.get 12
        v128.load
        f32x4.mul
        local.get 22
        v128.load
        local.get 12
        v128.load offset=16
        f32x4.mul
        f32x4.add
        local.get 23
        v128.load
        local.get 12
        v128.load offset=32
        f32x4.mul
        f32x4.add
        local.get 24
        v128.load
        local.get 12
        v128.load offset=48
        f32x4.mul
        f32x4.add
        v128.store offset=48
        local.get 13
        i32.const -64
        i32.sub
      end
      local.set 13
      local.get 16
      i32.const 1
      i32.add
      local.tee 16
      local.get 17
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
  ;; Function 6506
  ;; Initial table slot: 8848
  (func $fn_6506 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load8_u offset=160
    i32.const 5
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=152
      local.set 4
      local.get 0
      i32.load offset=112
      i32.load offset=8
      local.get 2
      i32.const 24
      i32.add
      local.tee 3
      local.get 0
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 2
      local.get 0
      i64.load offset=140 align=4
      local.tee 8
      i64.store offset=16
      local.get 0
      i32.load8_u offset=188
      local.set 6
      local.get 0
      i32.load offset=164
      local.set 7
      local.get 0
      i32.load8_u offset=160
      local.set 0
      local.get 2
      local.get 8
      i64.store offset=8
      local.get 3
      local.get 2
      i32.const 8
      i32.add
      local.get 0
      local.get 7
      local.get 4
      local.get 6
      local.get 1
      call $fn_3863
      local.get 3
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 3
      i32.const 0
      i32.store8 offset=80
    end
    local.get 2
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 6507
  ;; Initial table slot: 8849
  (func $fn_6507 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=160
      i32.const 4
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=188
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 2
      i32.const 120
      i32.add
      local.tee 3
      local.get 0
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 3
      i32.load8_u offset=96
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.set 1
      local.get 2
      local.get 0
      i64.load offset=140 align=4
      local.tee 6
      i64.store
      local.get 2
      local.get 6
      i64.store offset=112
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 1
        i32.sub
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=4
            local.get 2
            i32.load
            i32.mul
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 2
        i32.load offset=4
        i32.const 3
        i32.add
        i32.const 2
        i32.shr_s
        local.get 2
        i32.load
        i32.const 3
        i32.add
        i32.const 2
        i32.shr_s
        i32.mul
      end
      local.set 4
      local.get 2
      i32.const 8
      i32.add
      local.tee 1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 1
      i32.load8_u offset=96
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.set 5
      local.get 1
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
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
      i32.load offset=164
      local.get 4
      local.get 5
      i32.mul
      i32.mul
      local.set 1
      local.get 3
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 3
      i32.const 0
      i32.store8 offset=80
    end
    local.get 2
    i32.const 224
    i32.add
    global.set 0
    local.get 1)
  ;; Function 6508
  ;; Public source: portable::matrix_multiply_3(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 562
  (func $fn_6508 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.tee 13
    local.get 12
    i32.load8_u offset=6
    local.tee 17
    local.get 12
    i32.load8_u offset=5
    local.tee 15
    i32.mul
    i32.const 4
    i32.shl
    i32.add
    local.tee 14
    local.get 15
    i32.const 48
    i32.mul
    i32.add
    local.set 18
    local.get 14
    local.get 15
    i32.const 4
    i32.shl
    local.tee 12
    i32.add
    local.tee 19
    local.get 12
    i32.add
    local.set 20
    local.get 14
    i32.const 48
    i32.add
    local.get 12
    i32.add
    local.tee 21
    local.get 12
    i32.add
    local.set 22
    local.get 14
    i32.const 32
    i32.add
    local.get 12
    i32.add
    local.tee 23
    local.get 12
    i32.add
    local.set 24
    local.get 14
    i32.const 16
    i32.add
    local.get 12
    i32.add
    local.tee 25
    local.get 12
    i32.add
    local.set 26
    local.get 15
    i32.const 1
    i32.ne
    local.set 27
    local.get 15
    i32.const 2
    i32.eq
    local.set 28
    local.get 15
    i32.const 3
    i32.eq
    local.set 15
    loop  ;; label = @1
      local.get 13
      local.get 14
      v128.load
      local.get 18
      local.get 16
      i32.const 48
      i32.mul
      i32.add
      local.tee 12
      v128.load
      f32x4.mul
      local.get 19
      v128.load
      local.get 12
      v128.load offset=16
      f32x4.mul
      f32x4.add
      local.get 20
      v128.load
      local.get 12
      v128.load offset=32
      f32x4.mul
      f32x4.add
      v128.store
      block (result i32)  ;; label = @2
        local.get 13
        i32.const 16
        i32.add
        local.get 27
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 14
        v128.load offset=16
        local.get 12
        v128.load
        f32x4.mul
        local.get 25
        v128.load
        local.get 12
        v128.load offset=16
        f32x4.mul
        f32x4.add
        local.get 26
        v128.load
        local.get 12
        v128.load offset=32
        f32x4.mul
        f32x4.add
        v128.store offset=16
        local.get 13
        i32.const 32
        i32.add
        local.get 28
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 14
        v128.load offset=32
        local.get 12
        v128.load
        f32x4.mul
        local.get 23
        v128.load
        local.get 12
        v128.load offset=16
        f32x4.mul
        f32x4.add
        local.get 24
        v128.load
        local.get 12
        v128.load offset=32
        f32x4.mul
        f32x4.add
        v128.store offset=32
        local.get 13
        i32.const 48
        i32.add
        local.get 15
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 14
        v128.load offset=48
        local.get 12
        v128.load
        f32x4.mul
        local.get 21
        v128.load
        local.get 12
        v128.load offset=16
        f32x4.mul
        f32x4.add
        local.get 22
        v128.load
        local.get 12
        v128.load offset=32
        f32x4.mul
        f32x4.add
        v128.store offset=48
        local.get 13
        i32.const -64
        i32.sub
      end
      local.set 13
      local.get 16
      i32.const 1
      i32.add
      local.tee 16
      local.get 17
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
  ;; Function 6509
  ;; Public source: portable::matrix_multiply_2(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 561
  (func $fn_6509 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    i32.add
    local.tee 13
    local.get 13
    local.get 12
    i32.load8_u offset=6
    local.tee 17
    local.get 12
    i32.load8_u offset=5
    local.tee 15
    i32.mul
    i32.const 255
    i32.and
    i32.const 4
    i32.shl
    i32.add
    local.tee 12
    v128.load
    local.get 12
    local.get 15
    i32.const 5
    i32.shl
    i32.add
    local.tee 14
    v128.load
    f32x4.mul
    local.get 12
    local.get 15
    i32.const 4
    i32.shl
    local.tee 16
    i32.add
    v128.load
    local.get 14
    v128.load offset=16
    f32x4.mul
    f32x4.add
    v128.store
    block (result i32)  ;; label = @1
      local.get 13
      i32.const 16
      i32.add
      local.get 15
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 13
      local.get 12
      v128.load offset=16
      local.get 14
      v128.load
      f32x4.mul
      local.get 12
      i32.const 16
      i32.add
      local.get 16
      i32.add
      v128.load
      local.get 14
      v128.load offset=16
      f32x4.mul
      f32x4.add
      v128.store offset=16
      local.get 13
      i32.const 32
      i32.add
      local.get 15
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 13
      local.get 12
      v128.load offset=32
      local.get 14
      v128.load
      f32x4.mul
      local.get 15
      i32.const 4
      i32.shl
      local.tee 16
      local.get 12
      i32.const 32
      i32.add
      i32.add
      v128.load
      local.get 14
      v128.load offset=16
      f32x4.mul
      f32x4.add
      v128.store offset=32
      local.get 13
      i32.const 48
      i32.add
      local.get 15
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 13
      local.get 12
      v128.load offset=48
      local.get 14
      v128.load
      f32x4.mul
      local.get 12
      i32.const 48
      i32.add
      local.get 16
      i32.add
      v128.load
      local.get 14
      v128.load offset=16
      f32x4.mul
      f32x4.add
      v128.store offset=48
      local.get 13
      i32.const -64
      i32.sub
    end
    local.set 13
    block  ;; label = @1
      local.get 17
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 13
      local.get 12
      v128.load
      local.get 14
      v128.load offset=32
      f32x4.mul
      local.get 12
      local.get 15
      i32.const 4
      i32.shl
      local.tee 16
      i32.add
      v128.load
      local.get 14
      v128.load offset=48
      f32x4.mul
      f32x4.add
      v128.store
      block (result i32)  ;; label = @2
        local.get 13
        i32.const 16
        i32.add
        local.get 15
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 12
        v128.load offset=16
        local.get 14
        v128.load offset=32
        f32x4.mul
        local.get 12
        i32.const 16
        i32.add
        local.get 16
        i32.add
        v128.load
        local.get 14
        v128.load offset=48
        f32x4.mul
        f32x4.add
        v128.store offset=16
        local.get 13
        i32.const 32
        i32.add
        local.get 15
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 12
        v128.load offset=32
        local.get 14
        v128.load offset=32
        f32x4.mul
        local.get 15
        i32.const 4
        i32.shl
        local.tee 16
        local.get 12
        i32.const 32
        i32.add
        i32.add
        v128.load
        local.get 14
        v128.load offset=48
        f32x4.mul
        f32x4.add
        v128.store offset=32
        local.get 13
        i32.const 48
        i32.add
        local.get 15
        i32.const 3
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 12
        v128.load offset=48
        local.get 14
        v128.load offset=32
        f32x4.mul
        local.get 12
        i32.const 48
        i32.add
        local.get 16
        i32.add
        v128.load
        local.get 14
        v128.load offset=48
        f32x4.mul
        f32x4.add
        v128.store offset=48
        local.get 13
        i32.const -64
        i32.sub
      end
      local.set 13
      local.get 17
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 13
      local.get 12
      v128.load
      local.get 14
      v128.load offset=64
      f32x4.mul
      local.get 12
      local.get 15
      i32.const 4
      i32.shl
      local.tee 16
      i32.add
      v128.load
      local.get 14
      v128.load offset=80
      f32x4.mul
      f32x4.add
      v128.store
      block (result i32)  ;; label = @2
        local.get 13
        i32.const 16
        i32.add
        local.get 15
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 12
        v128.load offset=16
        local.get 14
        v128.load offset=64
        f32x4.mul
        local.get 12
        i32.const 16
        i32.add
        local.get 16
        i32.add
        v128.load
        local.get 14
        v128.load offset=80
        f32x4.mul
        f32x4.add
        v128.store offset=16
        local.get 13
        i32.const 32
        i32.add
        local.get 15
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 12
        v128.load offset=32
        local.get 14
        v128.load offset=64
        f32x4.mul
        local.get 15
        i32.const 4
        i32.shl
        local.tee 16
        local.get 12
        i32.const 32
        i32.add
        i32.add
        v128.load
        local.get 14
        v128.load offset=80
        f32x4.mul
        f32x4.add
        v128.store offset=32
        local.get 13
        i32.const 48
        i32.add
        local.get 15
        i32.const 3
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 13
        local.get 12
        v128.load offset=48
        local.get 14
        v128.load offset=64
        f32x4.mul
        local.get 12
        i32.const 48
        i32.add
        local.get 16
        i32.add
        v128.load
        local.get 14
        v128.load offset=80
        f32x4.mul
        f32x4.add
        v128.store offset=48
        local.get 13
        i32.const -64
        i32.sub
      end
      local.set 13
      local.get 17
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 13
      local.get 12
      v128.load
      local.get 14
      v128.load offset=96
      f32x4.mul
      local.get 12
      local.get 15
      i32.const 4
      i32.shl
      local.tee 17
      i32.add
      v128.load
      local.get 14
      v128.load offset=112
      f32x4.mul
      f32x4.add
      v128.store
      local.get 15
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 13
      local.get 12
      v128.load offset=16
      local.get 14
      v128.load offset=96
      f32x4.mul
      local.get 12
      i32.const 16
      i32.add
      local.get 17
      i32.add
      v128.load
      local.get 14
      v128.load offset=112
      f32x4.mul
      f32x4.add
      v128.store offset=16
      local.get 15
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 13
      local.get 12
      v128.load offset=32
      local.get 14
      v128.load offset=96
      f32x4.mul
      local.get 12
      i32.const 32
      i32.add
      local.get 17
      i32.add
      v128.load
      local.get 14
      v128.load offset=112
      f32x4.mul
      f32x4.add
      v128.store offset=32
      local.get 15
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 13
      local.get 12
      v128.load offset=48
      local.get 14
      v128.load offset=96
      f32x4.mul
      local.get 12
      i32.const 48
      i32.add
      local.get 17
      i32.add
      v128.load
      local.get 14
      v128.load offset=112
      f32x4.mul
      f32x4.add
      v128.store offset=48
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
  ;; Function 6510
  ;; Public source: GrColorSpaceXformEffect::onMakeProgramImpl() const::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  ;; Initial table slot: 7140
  (func $fn_6510 (type 4) (param i32 i32 i32)
    local.get 2
    i32.load offset=44
    local.set 2
    local.get 0
    i32.load8_u offset=41
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=20
      i32.const 7
      local.get 2
      i32.const 16
      i32.add
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 6)
    end
    local.get 0
    i32.load8_u offset=42
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=24
      i32.const 1
      local.get 2
      i32.const 108
      i32.add
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end
    local.get 0
    i32.load8_u offset=43
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=28
      local.get 2
      i32.const 72
      i32.add
      local.get 1
      i32.load
      i32.load offset=76
      call_indirect (type 4)
    end
    local.get 0
    i32.load8_u offset=44
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=32
      i32.const 1
      local.get 2
      i32.const 124
      i32.add
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end
    local.get 0
    i32.load8_u offset=45
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=36
      i32.const 7
      local.get 2
      i32.const 44
      i32.add
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 6)
    end)
  ;; Function 6511
  ;; Public source: GrColorSpaceXformEffect::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  ;; Initial table slot: 7139
  (func $fn_6511 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 0
    i32.const 20
    i32.add
    local.tee 4
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load offset=12
    i32.load offset=44
    call $fn_1855
    local.get 2
    i64.const 0
    i64.store offset=8
    local.get 2
    i64.const 0
    i64.store offset=24 align=4
    local.get 2
    i32.const 20
    i32.add
    local.tee 5
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    call $fn_430
    local.get 2
    i32.const 24
    i32.add
    local.tee 0
    i32.const 1853300
    i32.store
    local.get 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 0
    local.get 2
    i32.load offset=20
    i32.const 8
    i32.add
    local.get 4
    call $fn_1859
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 2
    local.get 0
    i32.load
    i32.const 8
    i32.add
    i32.store
    local.get 3
    i32.add
    i32.const 83616
    local.get 2
    call $fn_213
    local.get 0
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6512
  ;; Public source: GrFragmentProcessor::ProgramImpl::~ProgramImpl() | src/gpu/ganesh/GrColorSpaceXform.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7071
  (func $fn_6512 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837868
    i32.store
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
        local.get 2
        i32.load
        local.set 1
        local.get 2
        i32.const 0
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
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
    i32.const 4
    i32.add
    call $fn_209
    drop
    local.get 0)
  ;; Function 6513
  ;; Public source: GrFragmentProcessor::constantOutputForConstantInput(SkRGBA4f<(SkAlphaType)2> const&) const | src/gpu/ganesh/GrColorSpaceXform.cpp (shared by several files) | match: likely
  ;; Initial table slot: 7097
  (func $fn_6513 (type 4) (param i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 438
    i32.store offset=4
    local.get 0
    i32.const 56474
    i32.store
    i32.const 124483
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6514
  ;; Public source: portable::shuffle(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 560
  (func $fn_6514 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.tee 12
    local.get 13
    i32.load16_u offset=36
    i32.add
    v128.load
    local.set 14
    local.get 12
    local.get 13
    i32.load16_u offset=34
    i32.add
    v128.load
    local.set 15
    local.get 12
    local.get 13
    i32.load16_u offset=32
    i32.add
    v128.load
    local.set 16
    local.get 12
    local.get 13
    i32.load16_u offset=30
    i32.add
    v128.load
    local.set 17
    local.get 12
    local.get 13
    i32.load16_u offset=28
    i32.add
    v128.load
    local.set 18
    local.get 12
    local.get 13
    i32.load16_u offset=26
    i32.add
    v128.load
    local.set 19
    local.get 12
    local.get 13
    i32.load16_u offset=24
    i32.add
    v128.load
    local.set 20
    local.get 12
    local.get 13
    i32.load16_u offset=22
    i32.add
    v128.load
    local.set 21
    local.get 12
    local.get 13
    i32.load16_u offset=20
    i32.add
    v128.load
    local.set 22
    local.get 12
    local.get 13
    i32.load16_u offset=18
    i32.add
    v128.load
    local.set 23
    local.get 12
    local.get 13
    i32.load16_u offset=16
    i32.add
    v128.load
    local.set 24
    local.get 12
    local.get 13
    i32.load16_u offset=14
    i32.add
    v128.load
    local.set 25
    local.get 12
    local.get 13
    i32.load16_u offset=12
    i32.add
    v128.load
    local.set 26
    local.get 12
    local.get 13
    i32.load16_u offset=10
    i32.add
    v128.load
    local.set 27
    local.get 12
    local.get 13
    i32.load16_u offset=8
    i32.add
    v128.load
    local.set 28
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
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
                                      local.get 13
                                      i32.load offset=4
                                      i32.const 1
                                      i32.sub
                                      br_table 15 (;@2;) 14 (;@3;) 13 (;@4;) 12 (;@5;) 11 (;@6;) 10 (;@7;) 9 (;@8;) 8 (;@9;) 7 (;@10;) 6 (;@11;) 5 (;@12;) 4 (;@13;) 3 (;@14;) 2 (;@15;) 1 (;@16;) 0 (;@17;) 16 (;@1;)
                                    end
                                    local.get 12
                                    local.get 12
                                    local.get 13
                                    i32.load16_u offset=38
                                    i32.add
                                    v128.load
                                    v128.store offset=240
                                  end
                                  local.get 12
                                  local.get 14
                                  v128.store offset=224
                                end
                                local.get 12
                                local.get 15
                                v128.store offset=208
                              end
                              local.get 12
                              local.get 16
                              v128.store offset=192
                            end
                            local.get 12
                            local.get 17
                            v128.store offset=176
                          end
                          local.get 12
                          local.get 18
                          v128.store offset=160
                        end
                        local.get 12
                        local.get 19
                        v128.store offset=144
                      end
                      local.get 12
                      local.get 20
                      v128.store offset=128
                    end
                    local.get 12
                    local.get 21
                    v128.store offset=112
                  end
                  local.get 12
                  local.get 22
                  v128.store offset=96
                end
                local.get 12
                local.get 23
                v128.store offset=80
              end
              local.get 12
              local.get 24
              v128.store offset=64
            end
            local.get 12
            local.get 25
            v128.store offset=48
          end
          local.get 12
          local.get 26
          v128.store offset=32
        end
        local.get 12
        local.get 27
        v128.store offset=16
      end
      local.get 12
      local.get 28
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
  ;; Function 6515
  ;; Public source: GrColorSpaceXformEffect::name() const | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  ;; Initial table slot: 7130
  (func $fn_6515 (type 1) (param i32) (result i32)
    i32.const 49998)
  ;; Function 6516
  ;; Public source: GrColorSpaceXformEffect::~GrColorSpaceXformEffect() | match: likely
  ;; Initial table slot: 7129
  (func $fn_6516 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837744
    i32.store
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1837784
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_676)
  ;; Function 6517
  ;; Public source: GrColorSpaceXformEffect::~GrColorSpaceXformEffect() | src/gpu/ganesh/GrColorSpaceXform.cpp | match: close
  ;; Initial table slot: 7128
  (func $fn_6517 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837744
    i32.store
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1837784
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 6518
  ;; Public source: GrColorSpaceXformEffect::constantOutputForConstantInput(SkRGBA4f<(SkAlphaType)2> const&) const | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  ;; Initial table slot: 7132
  (func $fn_6518 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=20
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 3
          i32.const 16
          i32.add
          local.get 4
          local.get 2
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 4)
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        v128.load align=4
        v128.store offset=16 align=8
      end
      local.get 1
      i32.load offset=44
      local.get 3
      local.get 3
      f32.load offset=28
      local.tee 6
      f32.const 0x0p+0 (;=0;)
      f32.ne
      if (result f32)  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.get 6
        f32.div
        local.tee 5
        local.get 3
        f32.load offset=24
        f32.mul
        local.set 8
        local.get 5
        local.get 3
        f32.load offset=20
        f32.mul
        local.set 7
        local.get 5
        local.get 3
        f32.load offset=16
        f32.mul
        local.set 5
        local.get 6
      else
        f32.const 0x0p+0 (;=0;)
      end
      f32.store offset=12
      local.get 3
      local.get 8
      f32.store offset=8
      local.get 3
      local.get 7
      f32.store offset=4
      local.get 3
      local.get 5
      f32.store
      i32.const 8
      i32.add
      local.get 3
      call $fn_629
      local.get 0
      local.get 3
      f32.load
      local.get 3
      f32.load offset=12
      local.tee 5
      f32.mul
      f32.store
      local.get 0
      local.get 5
      local.get 3
      f32.load offset=4
      f32.mul
      f32.store offset=4
      local.get 3
      f32.load offset=8
      local.set 6
      local.get 0
      local.get 5
      f32.store offset=12
      local.get 0
      local.get 5
      local.get 6
      f32.mul
      f32.store offset=8
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6519
  ;; Public source: GrColorSpaceXformEffect::onMakeProgramImpl() const | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  ;; Initial table slot: 7133
  (func $fn_6519 (type 1) (param i32) (result i32)
    i32.const 56
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=48
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i64.const -1
    i64.store offset=20 align=4
    local.get 0
    i32.const 1837844
    i32.store
    local.get 0
    i64.const -1
    i64.store offset=28 align=4
    local.get 0
    i64.const 4294967295
    i64.store offset=36 align=4
    local.get 0
    i32.const 0
    i32.store offset=43 align=1
    local.get 0)
  ;; Function 6520
  ;; Public source: GrColorSpaceXformEffect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  ;; Initial table slot: 7134
  (func $fn_6520 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=8
      local.get 0
      i32.load8_u offset=9
      local.tee 4
      i32.const 1
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=10
      i32.const 5
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=11
      i32.const 2
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=12
      i32.const 6
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=13
      local.tee 5
      i32.const 3
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=14
      i32.const 4
      i32.shl
      i32.or
      i32.const 255
      i32.and
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          i32.const 0
          i32.const 0
          call $fn_603
          i32.const 8
          i32.shl
          local.get 3
          i32.or
          local.set 3
          local.get 0
          i32.load8_u offset=13
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 5
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 44
      i32.add
      i32.const 0
      i32.const 0
      call $fn_603
      i32.const 16
      i32.shl
      local.get 3
      i32.or
      local.set 3
    end
    local.get 1
    i32.const 7
    i32.store offset=12
    local.get 1
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 0
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 3
    local.get 1
    local.get 0
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6521
  ;; Public source: portable::swizzle_4(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 559
  (func $fn_6521 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i64 v128 v128 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 13
    i32.wrap_i64
    i32.add
    local.tee 12
    local.get 13
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
    local.set 14
    local.get 12
    local.get 13
    i64.const 40
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
    local.set 15
    local.get 12
    local.get 13
    i64.const 56
    i64.shr_u
    i32.wrap_i64
    i32.add
    v128.load
    local.set 16
    local.get 12
    local.get 12
    local.get 13
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
    v128.store offset=32
    local.get 12
    local.get 16
    v128.store offset=48
    local.get 12
    local.get 15
    v128.store offset=16
    local.get 12
    local.get 14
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
  ;; Function 6522
  ;; Public source: GrColorSpaceXformEffect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/GrColorSpaceXform.cpp | match: exact
  ;; Initial table slot: 7135
  (func $fn_6522 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=44
    local.get 1
    i32.load offset=44
    call $fn_2815)
  ;; Function 6523
  ;; Public source: GrColorSpaceXformEffect::clone() const | src/gpu/ganesh/GrColorSpaceXform.cpp | match: likely
  ;; Initial table slot: 7131
  (func $fn_6523 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 48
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
    i32.const 1837744
    i32.store
    local.get 0
    i32.load offset=44
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 0
    i32.store offset=44
    local.get 1)
  ;; Function 6524
  ;; Public source: std::__2::__function::__func<GrFragmentProcessor::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::$_0, std::__2::allocator<GrFragmentProcessor::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::$_0>, void (GrTextureEffect const&)>::operator()(GrTextureEffect const&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: likely
  ;; Initial table slot: 7127
  (func $fn_6524 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=4
    i32.load offset=16
    local.set 0
    local.get 1
    i32.load offset=64
    local.set 3
    local.get 2
    local.get 1
    i32.load offset=44
    i32.store offset=12
    local.get 2
    local.get 3
    i32.const 0
    i32.ne
    i32.store8 offset=11
    local.get 0
    i32.eqz
    if  ;; label = @1
      call $fn_237
      unreachable
    end
    local.get 0
    local.get 2
    i32.const 12
    i32.add
    local.get 2
    i32.const 11
    i32.add
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 4)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6525
  ;; Public source: std::__2::__function::__func<GrFragmentProcessor::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::$_0, std::__2::allocator<GrFragmentProcessor::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::$_0>, void (GrTextureEffect const&)>::__clone(std::__2::__function::__base<void (GrTextureEffect const&)>*) const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: likely
  ;; Initial table slot: 7124
  (func $fn_6525 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1837708
    i32.store)
  ;; Function 6526
  ;; Public source: std::__2::__function::__func<GrFragmentProcessor::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::$_0, std::__2::allocator<GrFragmentProcessor::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const::$_0>, void (GrTextureEffect const&)>::__clone() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: likely
  ;; Initial table slot: 7123
  (func $fn_6526 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1837708
    i32.store
    local.get 1)
  ;; Function 6527
  ;; Public source: portable::swizzle_3(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 558
  (func $fn_6527 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i64 v128 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 13
    i32.wrap_i64
    i32.add
    local.tee 12
    local.get 13
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
    local.set 14
    local.get 12
    local.get 13
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
    local.set 15
    local.get 12
    local.get 12
    local.get 13
    i64.const 40
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
    v128.store offset=16
    local.get 12
    local.get 15
    v128.store offset=32
    local.get 12
    local.get 14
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
  ;; Function 6528
  ;; Public source: GrFragmentProcessor::HighPrecision(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::HighPrecisionFragmentProcessor::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7120
  (func $fn_6528 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=8
    local.get 2
    i64.const 0
    i64.store offset=24 align=4
    local.get 2
    i32.const 20
    i32.add
    local.tee 3
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    call $fn_430
    local.get 1
    i32.load
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 0)
    local.get 1
    i32.load
    local.tee 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 1
    local.get 2
    local.get 2
    i32.load offset=20
    i32.const 8
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.add
    i32.const 83616
    local.get 2
    call $fn_213
    local.get 3
    call $fn_209
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6529
  ;; Public source: GrFragmentProcessor::HighPrecision(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::HighPrecisionFragmentProcessor::onMakeProgramImpl() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7116
  (func $fn_6529 (type 1) (param i32) (result i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.const 1837684
    i32.store
    local.get 0)
  ;; Function 6530
  ;; Public source: GrFragmentProcessor::HighPrecision(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::HighPrecisionFragmentProcessor::clone() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7114
  (func $fn_6530 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=20
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=16
    i32.load
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    call $fn_2817)
  ;; Function 6531
  ;; Public source: GrFragmentProcessor::HighPrecision(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::HighPrecisionFragmentProcessor::name() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7113
  (func $fn_6531 (type 1) (param i32) (result i32)
    i32.const 49080)
  ;; Function 6532
  ;; Public source: GrFragmentProcessor::DeviceSpace(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::DeviceSpace::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7111
  (func $fn_6532 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=16
    local.set 3
    local.get 2
    i32.const 15
    i32.store offset=28
    local.get 2
    i32.const 24525
    i32.store offset=24
    local.get 2
    local.get 2
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    i32.const 20
    i32.add
    local.tee 4
    local.get 0
    i32.const 0
    local.get 3
    i32.const 0
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    call $fn_430
    local.get 1
    i32.load
    local.tee 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 1
    local.get 2
    local.get 2
    i32.load offset=20
    i32.const 8
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.add
    i32.const 83616
    local.get 2
    call $fn_213
    local.get 4
    call $fn_209
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6533
  ;; Public source: GrFragmentProcessor::DeviceSpace(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::DeviceSpace::onMakeProgramImpl() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7107
  (func $fn_6533 (type 1) (param i32) (result i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.const 1837620
    i32.store
    local.get 0)
  ;; Function 6534
  ;; Public source: GrFragmentProcessor::DeviceSpace(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::DeviceSpace::constantOutputForConstantInput(SkRGBA4f<(SkAlphaType)2> const&) const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7106
  (func $fn_6534 (type 4) (param i32 i32 i32)
    local.get 1
    i32.load offset=20
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.load offset=16
    i32.load
    local.tee 0
    local.get 2
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 4))
  ;; Function 6535
  ;; Public source: GrFragmentProcessor::DeviceSpace(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::DeviceSpace::clone() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7105
  (func $fn_6535 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=20
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.load
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 1
      i32.const 44
      call $fn_357
      local.set 0
      local.get 1
      i32.load offset=32
      local.set 3
      local.get 0
      local.get 0
      i32.const 8
      i32.add
      i32.store offset=16
      local.get 0
      i32.const 15
      i32.store offset=4
      local.get 0
      i32.const 0
      i32.store8 offset=40
      local.get 0
      i32.const 0
      i32.store offset=36
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i64.const 17179869184
      i64.store offset=20 align=4
      local.get 0
      i32.const 1837580
      i32.store
      local.get 0
      local.get 3
      i32.const 7
      i32.and
      local.tee 3
      i32.store offset=32
      local.get 2
      local.get 1
      i32.store offset=12
      local.get 1
      i32.const 0
      i32.store8 offset=40
      local.get 1
      i32.const 3
      i32.store offset=36
      local.get 1
      i32.load8_u offset=32
      i32.const 64
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 64
        i32.or
        i32.store offset=32
      end
      local.get 1
      local.get 0
      i32.store offset=28
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      i32.const 12
      i32.add
      call $fn_311
      drop
      local.get 2
      i32.load offset=12
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      local.get 0
      return
    end
    unreachable)
  ;; Function 6536
  ;; Public source: GrFragmentProcessor::DeviceSpace(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::DeviceSpace::name() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7104
  (func $fn_6536 (type 1) (param i32) (result i32)
    i32.const 63537)
  ;; Function 6537
  ;; Public source: portable::swizzle_2(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 557
  (func $fn_6537 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i64 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 13
    i32.wrap_i64
    i32.add
    local.tee 12
    local.get 13
    i64.const 40
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
    local.set 14
    local.get 12
    local.get 12
    local.get 13
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
    v128.store
    local.get 12
    local.get 14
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
  ;; Function 6538
  ;; Public source: GrFragmentProcessor::SurfaceColor()::SurfaceColorProcessor::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7102
  (func $fn_6538 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=4
    call_indirect (type 1)
    local.set 2
    local.get 1
    i32.load
    local.tee 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 3
    local.get 0
    local.get 2
    i32.store
    local.get 1
    local.get 3
    i32.add
    i32.const 83616
    local.get 0
    call $fn_213
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6539
  ;; Public source: GrFragmentProcessor::SurfaceColor()::SurfaceColorProcessor::onMakeProgramImpl() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7098
  (func $fn_6539 (type 1) (param i32) (result i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.const 1837556
    i32.store
    local.get 0)
  ;; Function 6540
  ;; Public source: GrFragmentProcessor::SurfaceColor()::SurfaceColorProcessor::clone() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7096
  (func $fn_6540 (type 1) (param i32) (result i32)
    i32.const 44
    call $fn_357
    local.tee 0
    i64.const 0
    i64.store offset=28 align=4
    local.get 0
    i64.const 0
    i64.store offset=33 align=1
    local.get 0
    i32.const 57
    i32.store offset=4
    local.get 0
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 0
    local.get 0
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 0
    i32.const 1837516
    i32.store
    local.get 0
    i32.const 64
    i32.store offset=32
    local.get 0)
  ;; Function 6541
  ;; Public source: GrFragmentProcessor::SurfaceColor()::SurfaceColorProcessor::name() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7095
  (func $fn_6541 (type 1) (param i32) (result i32)
    i32.const 39400)
  ;; Function 6542
  ;; Public source: GrFragmentProcessor::Compose(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::ComposeProcessor::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7093
  (func $fn_6542 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=24
    local.get 2
    i64.const 0
    i64.store offset=40 align=4
    local.get 2
    i32.const 36
    i32.add
    local.tee 3
    local.get 0
    i32.const 1
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 24
    i32.add
    call $fn_430
    local.get 2
    i64.const 0
    i64.store offset=16
    local.get 2
    i32.load offset=36
    local.set 4
    local.get 2
    i64.const 0
    i64.store offset=40 align=4
    local.get 2
    i32.const 32
    i32.add
    local.tee 5
    local.get 0
    i32.const 0
    local.get 4
    i32.const 8
    i32.add
    i32.const 0
    local.get 1
    local.get 2
    i32.const 16
    i32.add
    call $fn_430
    local.get 3
    i32.load
    local.tee 0
    local.get 5
    i32.load
    local.tee 4
    i32.ne
    if  ;; label = @1
      local.get 3
      local.get 4
      i32.store
      local.get 5
      local.get 0
      i32.store
    end
    local.get 5
    call $fn_209
    drop
    local.get 1
    i32.load
    local.tee 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 1
    local.get 2
    local.get 2
    i32.load offset=36
    i32.const 8
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.add
    i32.const 83616
    local.get 2
    call $fn_213
    local.get 3
    call $fn_209
    drop
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6543
  ;; Public source: GrFragmentProcessor::Compose(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::ComposeProcessor::onMakeProgramImpl() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7089
  (func $fn_6543 (type 1) (param i32) (result i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.const 1837492
    i32.store
    local.get 0)
  ;; Function 6544
  ;; Public source: GrFragmentProcessor::Compose(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::ComposeProcessor::constantOutputForConstantInput(SkRGBA4f<(SkAlphaType)2> const&) const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7088
  (func $fn_6544 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 2
    v128.load align=4
    v128.store align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      i32.const 1
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.load offset=4
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 2
          v128.load align=4
          v128.store align=4
          br 1 (;@2;)
        end
        local.get 3
        local.get 4
        local.get 0
        local.get 4
        i32.load
        i32.load offset=16
        call_indirect (type 4)
        local.get 1
        i32.load offset=20
        local.get 0
        local.get 3
        v128.load align=4
        v128.store align=4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 3
          local.get 1
          local.get 0
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 4)
          br 1 (;@2;)
        end
        local.get 3
        local.get 0
        v128.load align=4
        v128.store align=8
      end
      local.get 0
      local.get 3
      v128.load align=8
      v128.store align=4
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6545
  ;; Public source: GrFragmentProcessor::Compose(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::ComposeProcessor::clone() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7087
  (func $fn_6545 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 44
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
    i32.const 1837452
    i32.store
    local.get 1)
  ;; Function 6546
  ;; Public source: GrFragmentProcessor::Compose(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>)::ComposeProcessor::name() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7086
  (func $fn_6546 (type 1) (param i32) (result i32)
    i32.const 59061)
  ;; Function 6547
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7083
  (func $fn_6547 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=8
    local.get 2
    i64.const 0
    i64.store offset=24 align=4
    local.get 2
    i32.const 20
    i32.add
    local.tee 3
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    call $fn_430
    local.get 1
    i32.load
    local.tee 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 4
    local.get 2
    i32.load offset=20
    local.set 5
    local.get 2
    i32.const 24
    i32.add
    local.tee 6
    local.get 1
    i32.load offset=12
    i32.const 44
    i32.add
    call $fn_1862
    local.get 2
    local.get 5
    i32.const 8
    i32.add
    i32.store
    local.get 2
    local.get 2
    i32.load offset=24
    i32.const 8
    i32.add
    i32.store offset=4
    local.get 0
    local.get 4
    i32.add
    i32.const 83253
    local.get 2
    call $fn_213
    local.get 6
    call $fn_209
    drop
    local.get 3
    call $fn_209
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6548
  ;; Public source: portable::swizzle_1(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 556
  (func $fn_6548 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i64 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    i64.load align=4
    local.tee 12
    i32.wrap_i64
    i32.add
    local.tee 13
    local.get 13
    local.get 12
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 255
    i32.and
    i32.add
    v128.load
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
  ;; Function 6549
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7081
  (func $fn_6549 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load16_u offset=44
    local.get 1
    i32.load16_u offset=44
    i32.eq)
  ;; Function 6550
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7080
  (func $fn_6550 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load16_u offset=44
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
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6551
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::onMakeProgramImpl() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7079
  (func $fn_6551 (type 1) (param i32) (result i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.const 1837428
    i32.store
    local.get 0)
  ;; Function 6552
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::constantOutputForConstantInput(SkRGBA4f<(SkAlphaType)2> const&) const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7078
  (func $fn_6552 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=20
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 3
          i32.const 16
          i32.add
          local.get 4
          local.get 2
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 4)
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        v128.load align=4
        v128.store offset=16 align=8
      end
      local.get 3
      local.get 3
      v128.load offset=16 align=8
      v128.store align=8
      local.get 0
      local.get 1
      i32.const 44
      i32.add
      local.get 3
      call $fn_3872
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6553
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::clone() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7077
  (func $fn_6553 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=20
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=16
    i32.load
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.get 0
    i32.const 44
    i32.add
    call $fn_3874)
  ;; Function 6554
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::name() const | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7076
  (func $fn_6554 (type 1) (param i32) (result i32)
    i32.const 60694)
  ;; Function 6555
  ;; Public source: portable::swizzle_copy_4_slots_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 555
  (func $fn_6555 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.tee 14
    local.get 12
    i32.load16_u offset=8
    i32.add
    local.tee 13
    local.get 12
    i32.load offset=4
    local.tee 15
    v128.load
    local.get 13
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 14
    local.get 12
    i32.load16_u offset=10
    i32.add
    local.tee 13
    local.get 15
    v128.load offset=16
    local.get 13
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 14
    local.get 12
    i32.load16_u offset=12
    i32.add
    local.tee 13
    local.get 15
    v128.load offset=32
    local.get 13
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 14
    local.get 12
    i32.load16_u offset=14
    i32.add
    local.tee 12
    local.get 15
    v128.load offset=48
    local.get 12
    v128.load
    local.get 7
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
  ;; Function 6556
  ;; Public source: portable::swizzle_copy_3_slots_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 554
  (func $fn_6556 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.tee 14
    local.get 12
    i32.load16_u offset=8
    i32.add
    local.tee 13
    local.get 12
    i32.load offset=4
    local.tee 15
    v128.load
    local.get 13
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 14
    local.get 12
    i32.load16_u offset=10
    i32.add
    local.tee 13
    local.get 15
    v128.load offset=16
    local.get 13
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 14
    local.get 12
    i32.load16_u offset=12
    i32.add
    local.tee 12
    local.get 15
    v128.load offset=32
    local.get 12
    v128.load
    local.get 7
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
  ;; Function 6557
  ;; Public source: BlendFragmentProcessor::onMakeProgramImpl() const::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7074
  (func $fn_6557 (type 4) (param i32 i32 i32)
    local.get 2
    i32.load8_u offset=48
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=20
      local.get 2
      i32.load offset=44
      call $fn_3904
    end)
  ;; Function 6558
  ;; Public source: BlendFragmentProcessor::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7073
  (func $fn_6558 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.load offset=12
    local.tee 4
    i32.load offset=44
    local.set 5
    local.get 2
    i64.const 0
    i64.store offset=48
    local.get 2
    i64.const 0
    i64.store offset=60 align=4
    local.get 2
    i32.const 76
    i32.add
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 48
    i32.add
    call $fn_430
    local.get 2
    i64.const 0
    i64.store offset=40
    local.get 2
    i64.const 0
    i64.store offset=60 align=4
    local.get 2
    i32.const 72
    i32.add
    local.get 0
    i32.const 1
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    i32.const 40
    i32.add
    call $fn_430
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=48
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 60
        i32.add
        local.tee 4
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=4
        local.get 0
        i32.const 20
        i32.add
        local.get 2
        i32.load offset=76
        i32.const 8
        i32.add
        local.get 2
        i32.load offset=72
        i32.const 8
        i32.add
        local.get 5
        call $fn_3905
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 2
        local.get 2
        i32.load offset=60
        local.get 4
        local.get 2
        i32.load8_s offset=71
        i32.const 0
        i32.lt_s
        select
        i32.store
        local.get 3
        i32.add
        i32.const 83616
        local.get 2
        call $fn_213
        local.get 2
        i32.load8_s offset=71
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=68
        drop
        local.get 2
        i32.load offset=60
        call $free
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 5
      i32.const 29
      i32.ge_u
      if  ;; label = @2
        unreachable
      end
      local.get 2
      local.get 5
      i32.const 2
      i32.shl
      i32.const 1835896
      i32.add
      i32.load
      i32.store offset=16
      local.get 2
      local.get 2
      i32.load offset=76
      i32.const 8
      i32.add
      i32.store offset=20
      local.get 2
      local.get 2
      i32.load offset=72
      i32.const 8
      i32.add
      i32.store offset=24
      local.get 3
      i32.add
      i32.const 94759
      local.get 2
      i32.const 16
      i32.add
      call $fn_213
    end
    local.get 2
    i32.const 72
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 76
    i32.add
    call $fn_209
    drop
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 6559
  ;; Public source: portable::swizzle_copy_2_slots_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 553
  (func $fn_6559 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.tee 13
    local.get 12
    i32.load16_u offset=8
    i32.add
    local.tee 14
    local.get 12
    i32.load offset=4
    local.tee 15
    v128.load
    local.get 14
    v128.load
    local.get 7
    v128.bitselect
    v128.store
    local.get 13
    local.get 12
    i32.load16_u offset=10
    i32.add
    local.tee 12
    local.get 15
    v128.load offset=16
    local.get 12
    v128.load
    local.get 7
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
  ;; Function 6560
  ;; Public source: BlendFragmentProcessor::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7070
  (func $fn_6560 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=44
    local.get 1
    i32.load offset=44
    i32.eq)
  ;; Function 6561
  ;; Public source: BlendFragmentProcessor::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7069
  (func $fn_6561 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=44
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=48
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        call $fn_2829
        local.set 0
        local.get 1
        i32.const 7
        i32.store offset=28
        local.get 1
        i32.const 46881
        i32.store offset=24
        local.get 2
        i32.load
        i32.load offset=8
        local.set 3
        local.get 1
        local.get 1
        i64.load offset=24 align=4
        i64.store offset=8
        local.get 2
        i32.const 32
        local.get 0
        local.get 1
        i32.const 8
        i32.add
        local.get 3
        call_indirect (type 6)
        br 1 (;@1;)
      end
      local.get 1
      i32.const 7
      i32.store offset=28
      local.get 1
      i32.const 46881
      i32.store offset=24
      local.get 2
      i32.load
      i32.load offset=8
      local.set 0
      local.get 1
      local.get 1
      i64.load offset=24 align=4
      i64.store offset=16
      local.get 2
      i32.const 32
      local.get 3
      local.get 1
      i32.const 16
      i32.add
      local.get 0
      call_indirect (type 6)
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6562
  ;; Public source: BlendFragmentProcessor::constantOutputForConstantInput(SkRGBA4f<(SkAlphaType)2> const&) const | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7067
  (func $fn_6562 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.tee 5
      i32.load offset=4
      local.set 4
      block  ;; label = @2
        local.get 5
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 3
          i32.const 16
          i32.add
          local.get 5
          local.get 2
          local.get 5
          i32.load
          i32.load offset=16
          call_indirect (type 4)
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        v128.load align=4
        v128.store offset=16 align=8
      end
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 2
          local.get 4
          i32.load
          i32.load offset=16
          call_indirect (type 4)
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        v128.load align=4
        v128.store align=8
      end
      local.get 1
      i32.load offset=44
      local.set 4
      global.get 0
      i32.const 384
      i32.sub
      local.tee 1
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 4 (;@3;)
                end
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                br 4 (;@2;)
              end
              local.get 0
              local.get 3
              v128.load offset=16 align=4
              v128.store align=4
              br 3 (;@2;)
            end
            local.get 0
            local.get 3
            v128.load align=4
            v128.store align=4
            br 2 (;@2;)
          end
          local.get 0
          local.get 3
          v128.load offset=16 align=4
          f32.const 0x1p+0 (;=1;)
          local.get 3
          f32.load offset=28
          f32.sub
          f32x4.splat
          local.get 3
          v128.load align=4
          f32x4.mul
          f32x4.add
          v128.store align=4
          br 1 (;@2;)
        end
        local.get 1
        i32.const 56
        i32.add
        local.tee 2
        local.get 1
        i32.const 368
        i32.add
        local.tee 5
        i32.store
        local.get 2
        i64.const 17179869184
        i64.store offset=48 align=4
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 2
        local.get 2
        i32.const 20
        i32.add
        i32.store offset=44
        local.get 5
        local.get 1
        i32.const 112
        i32.add
        i32.const 256
        i32.const 256
        call $fn_375
        local.get 1
        local.get 3
        v128.load offset=16 align=4
        v128.store offset=40 align=8
        local.get 1
        local.get 3
        v128.load align=4
        v128.store offset=24 align=8
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        local.get 1
        i32.const 40
        i32.add
        i32.store offset=16
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 1
        local.get 1
        i32.const 24
        i32.add
        i32.store offset=8
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 1
        local.get 0
        i32.store
        local.get 2
        i32.const 150
        local.get 1
        i32.const 8
        i32.add
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.const 0
        i32.const 0
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.const 150
        local.get 1
        i32.const 16
        i32.add
        call $via_image_encode_to_bytes_227
        local.get 2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 0
        i32.const 24
        i32.le_u
        if (result i32)  ;; label = @3
          local.get 0
          i32.const 2
          i32.shl
          i32.const 361992
          i32.add
          i32.load
        else
          i32.const 67
        end
        i32.const 0
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.const 152
        local.get 1
        call $via_image_encode_to_bytes_227
        local.get 2
        i32.const 1
        i32.const 1
        call $via_image_encode_to_bytes_1054
        call $fn_280
        drop
        local.get 2
        i32.load8_u offset=52
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=44
        call $free_if_nonzero_208
      end
      local.get 1
      i32.const 384
      i32.add
      global.set 0
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6563
  ;; Public source: BlendFragmentProcessor::name() const | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7065
  (func $fn_6563 (type 1) (param i32) (result i32)
    i32.const 64188)
  ;; Function 6564
  ;; Public source: BlendFragmentProcessor::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7068
  (func $fn_6564 (type 1) (param i32) (result i32)
    i32.const 24
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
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
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i64.const -4294967295
    i64.store offset=16 align=4
    local.get 0
    i32.const 1837364
    i32.store
    local.get 0)
  ;; Function 6565
  ;; Public source: BlendFragmentProcessor::clone() const | src/gpu/ganesh/effects/GrBlendFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7066
  (func $fn_6565 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 52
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
    i32.const 1837324
    i32.store
    local.get 1
    local.get 0
    i32.load offset=44
    i32.store offset=44
    local.get 1
    local.get 0
    i32.load8_u offset=48
    i32.store8 offset=48
    local.get 1)
  ;; Function 6566
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::fromLinearSrgb(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7062
  (func $fn_6566 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load offset=12
      local.tee 4
      i32.load offset=68
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 2
        i32.load offset=8
        i32.store offset=8
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 2
        i32.const 0
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.load
      local.get 2
      local.get 2
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      select
      i32.store offset=16
      local.get 3
      i32.const 36
      i32.add
      i32.const 106378
      local.get 3
      i32.const 16
      i32.add
      call $fn_421
      local.get 2
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=8
        drop
        local.get 2
        i32.load
        call $free
      end
      local.get 2
      local.get 3
      i64.load offset=36 align=4
      i64.store align=4
      local.get 2
      local.get 3
      i32.load offset=44
      i32.store offset=8
      local.get 1
      i32.load offset=8
      local.set 5
      local.get 4
      i32.load offset=68
      local.set 4
      local.get 1
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load
      local.set 6
      local.get 2
      i32.load8_s offset=11
      local.set 7
      local.get 3
      i64.const 0
      i64.store offset=8
      local.get 3
      i64.const 0
      i64.store offset=36 align=4
      local.get 3
      i32.const 32
      i32.add
      local.tee 8
      local.get 1
      local.get 4
      local.get 6
      local.get 2
      local.get 7
      i32.const 0
      i32.lt_s
      select
      i32.const 0
      local.get 5
      local.get 3
      i32.const 8
      i32.add
      call $fn_430
      local.get 3
      local.get 3
      i32.load offset=32
      i32.const 8
      i32.add
      i32.store
      local.get 0
      i32.const 69257
      local.get 3
      call $fn_421
      local.get 8
      call $fn_209
      drop
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6567
  ;; Public source: portable::swizzle_copy_slot_masked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 552
  (func $fn_6567 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.get 12
    i32.load16_u offset=8
    i32.add
    local.tee 13
    local.get 12
    i32.load offset=4
    v128.load
    local.get 13
    v128.load
    local.get 7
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
  ;; Function 6568
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::toLinearSrgb(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7061
  (func $fn_6568 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load offset=12
      local.tee 4
      i32.load offset=64
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i64.load align=4
        i64.store align=4
        local.get 0
        local.get 2
        i32.load offset=8
        i32.store offset=8
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 2
        i32.const 0
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      i32.load
      local.get 2
      local.get 2
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      select
      i32.store offset=16
      local.get 3
      i32.const 36
      i32.add
      i32.const 106378
      local.get 3
      i32.const 16
      i32.add
      call $fn_421
      local.get 2
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=8
        drop
        local.get 2
        i32.load
        call $free
      end
      local.get 2
      local.get 3
      i64.load offset=36 align=4
      i64.store align=4
      local.get 2
      local.get 3
      i32.load offset=44
      i32.store offset=8
      local.get 1
      i32.load offset=8
      local.set 5
      local.get 4
      i32.load offset=64
      local.set 4
      local.get 1
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load
      local.set 6
      local.get 2
      i32.load8_s offset=11
      local.set 7
      local.get 3
      i64.const 0
      i64.store offset=8
      local.get 3
      i64.const 0
      i64.store offset=36 align=4
      local.get 3
      i32.const 32
      i32.add
      local.tee 8
      local.get 1
      local.get 4
      local.get 6
      local.get 2
      local.get 7
      i32.const 0
      i32.lt_s
      select
      i32.const 0
      local.get 5
      local.get 3
      i32.const 8
      i32.add
      call $fn_430
      local.get 3
      local.get 3
      i32.load offset=32
      i32.const 8
      i32.add
      i32.store
      local.get 0
      i32.const 69257
      local.get 3
      call $fn_421
      local.get 8
      call $fn_209
      drop
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6569
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::sampleBlender(int, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7060
  (func $fn_6569 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.load offset=4
        local.tee 6
        i32.load offset=12
        i32.ge_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 6
          i32.load offset=8
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.load
            local.set 1
            local.get 3
            i32.load8_s offset=11
            local.set 2
            local.get 5
            local.get 4
            i32.load
            local.get 4
            local.get 4
            i32.load8_s offset=11
            i32.const 0
            i32.lt_s
            select
            i32.store offset=4
            local.get 5
            local.get 1
            local.get 3
            local.get 2
            i32.const 0
            i32.lt_s
            select
            i32.store
            local.get 0
            i32.const 109123
            local.get 5
            call $fn_421
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=8
          local.set 1
          local.get 3
          i32.load
          local.set 7
          local.get 3
          i32.load8_s offset=11
          local.set 8
          local.get 4
          i32.load
          local.set 9
          local.get 4
          i32.load8_s offset=11
          local.set 10
          local.get 5
          i64.const 0
          i64.store offset=8
          local.get 5
          i64.const 0
          i64.store offset=20 align=4
          local.get 5
          i32.const 28
          i32.add
          local.get 6
          local.get 2
          local.get 7
          local.get 3
          local.get 8
          i32.const 0
          i32.lt_s
          select
          local.get 9
          local.get 4
          local.get 10
          i32.const 0
          i32.lt_s
          select
          local.get 1
          local.get 5
          i32.const 8
          i32.add
          call $fn_430
          local.get 5
          i32.load offset=28
          i32.const 8
          i32.add
          local.tee 3
          call $fn_218
          local.tee 2
          i32.const 2147483640
          i32.ge_u
          br_if 2 (;@1;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 11
              i32.ge_u
              if  ;; label = @6
                local.get 2
                i32.const 7
                i32.or
                local.tee 4
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 1
                local.get 0
                local.get 4
                i32.const 2147483647
                i32.sub
                i32.store offset=8
                local.get 0
                local.get 1
                i32.store
                local.get 0
                local.get 2
                i32.store offset=4
                local.get 1
                local.set 0
                br 1 (;@5;)
              end
              local.get 0
              local.get 2
              i32.store8 offset=11
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 3
            local.get 2
            memory.copy
          end
          local.get 0
          local.get 2
          i32.add
          i32.const 0
          i32.store8
          local.get 5
          i32.const 28
          i32.add
          call $fn_209
          drop
        end
        local.get 5
        i32.const 32
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_225
    unreachable)
  ;; Function 6570
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::sampleColorFilter(int, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7059
  (func $fn_6570 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=4
    local.set 5
    block (result i32)  ;; label = @1
      local.get 3
      i32.load offset=4
      local.get 3
      i32.load8_s offset=11
      local.tee 6
      local.get 6
      i32.const 0
      i32.lt_s
      local.tee 6
      select
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.get 3
      local.get 6
      select
    end
    local.set 3
    local.get 1
    i32.load offset=8
    local.set 1
    local.get 4
    i64.const 0
    i64.store offset=8
    local.get 4
    i64.const 0
    i64.store offset=24 align=4
    local.get 4
    i32.const 20
    i32.add
    local.get 5
    local.get 2
    local.get 3
    i32.const 0
    local.get 1
    local.get 4
    i32.const 8
    i32.add
    call $fn_430
    local.get 4
    i32.load offset=20
    i32.const 8
    i32.add
    local.tee 3
    call $fn_218
    local.tee 2
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 5
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 5
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 0
            local.get 1
            i32.store
            local.get 0
            local.get 2
            i32.store offset=4
            local.get 1
            local.set 0
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 4
      i32.const 20
      i32.add
      call $fn_209
      drop
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 6571
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::sampleShader(int, std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7058
  (func $fn_6571 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            i32.load offset=8
            i32.load offset=12
            local.tee 5
            i32.load offset=20
            i32.ge_s
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=16
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 5
            i32.eqz
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 5
              i32.load offset=36
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load8_s offset=11
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 3
                i32.load
                i32.const 0
                i32.store8
                local.get 3
                i32.const 0
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 3
              i32.const 0
              i32.store8 offset=11
              local.get 3
              i32.const 0
              i32.store8
            end
            local.get 1
            i32.load offset=8
            local.set 5
            local.get 1
            i32.load offset=12
            local.set 7
            local.get 1
            i32.load offset=4
            local.set 1
            local.get 3
            i32.load
            local.set 8
            local.get 4
            local.get 3
            i32.load offset=4
            local.get 3
            i32.load8_s offset=11
            local.tee 6
            local.get 6
            i32.const 0
            i32.lt_s
            local.tee 6
            select
            i32.store offset=28
            local.get 4
            local.get 8
            local.get 3
            local.get 6
            select
            i32.store offset=24
            local.get 4
            local.get 4
            i64.load offset=24 align=4
            i64.store offset=8
            local.get 4
            i32.const 20
            i32.add
            local.get 1
            local.get 2
            local.get 7
            i32.const 0
            local.get 5
            local.get 4
            i32.const 8
            i32.add
            call $fn_430
            local.get 4
            i32.load offset=20
            i32.const 8
            i32.add
            local.tee 3
            call $fn_218
            local.tee 2
            i32.const 2147483640
            i32.ge_u
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 11
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  i32.const 7
                  i32.or
                  local.tee 5
                  i32.const 1
                  i32.add
                  call $allocate_or_abort_207
                  local.set 1
                  local.get 0
                  local.get 5
                  i32.const 2147483647
                  i32.sub
                  i32.store offset=8
                  local.get 0
                  local.get 1
                  i32.store
                  local.get 0
                  local.get 2
                  i32.store offset=4
                  local.get 1
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 0
                local.get 2
                i32.store8 offset=11
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              local.get 2
              memory.copy
            end
            local.get 0
            local.get 2
            i32.add
            i32.const 0
            i32.store8
            local.get 4
            i32.const 20
            i32.add
            call $fn_209
            drop
            br 3 (;@1;)
          end
          unreachable
        end
        call $fn_225
        unreachable
      end
      local.get 0
      i32.const 0
      i32.store8 offset=8
      local.get 0
      i64.const 2967916359958946152
      i64.store align=4
      local.get 0
      i32.const 8
      i32.store8 offset=11
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6572
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::declareUniform(SkSL::VarDeclaration const*) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: close
  ;; Initial table slot: 7057
  (func $fn_6572 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=12
                local.tee 3
                i32.load offset=20
                local.tee 2
                i32.load8_u offset=28
                local.tee 6
                i32.const 15
                i32.gt_u
                br_if 0 (;@6;)
                i32.const 1
                local.get 6
                i32.shl
                i32.const 58562
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i64.load offset=12 align=4
                local.tee 13
                i64.const 9223372002495037440
                i64.ge_u
                br_if 1 (;@5;)
                local.get 13
                i64.const 32
                i64.shr_u
                local.tee 14
                i32.wrap_i64
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 13
                    i64.const 47244640256
                    i64.ge_u
                    if  ;; label = @9
                      local.get 2
                      i32.const 7
                      i32.or
                      local.tee 3
                      i32.const 1
                      i32.add
                      call $allocate_or_abort_207
                      local.set 1
                      local.get 0
                      local.get 3
                      i32.const 2147483647
                      i32.sub
                      i32.store offset=8
                      local.get 0
                      local.get 1
                      i32.store
                      local.get 0
                      local.get 2
                      i32.store offset=4
                      local.get 1
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 14
                    i64.store8 offset=11
                    local.get 13
                    i64.const 4294967296
                    i64.lt_u
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 13
                  i32.wrap_i64
                  local.get 2
                  memory.copy
                end
                local.get 0
                local.get 2
                i32.add
                i32.const 0
                i32.store8
                br 5 (;@1;)
              end
              local.get 2
              local.get 2
              i32.load
              i32.load offset=64
              call_indirect (type 1)
              local.set 5
              local.get 1
              local.get 1
              i32.load offset=20
              local.tee 6
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.store offset=20
              local.get 2
              local.get 2
              i32.load
              i32.load offset=112
              call_indirect (type 1)
              local.tee 8
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=40
                call_indirect (type 1)
                local.set 2
              end
              local.get 1
              i32.load offset=16
              local.get 2
              local.get 4
              i32.const 47
              i32.add
              call $fn_3878
              local.get 1
              local.get 1
              i32.load offset=24
              local.tee 5
              i32.const 1
              i32.add
              i32.store offset=24
              local.get 5
              i32.load8_u
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 4
                i32.load8_s offset=47
                local.tee 1
                i32.const 41
                i32.ge_u
                if  ;; label = @7
                  unreachable
                end
                local.get 1
                i32.const 2
                i32.shl
                i32.const 1835612
                i32.add
                i32.load
                local.tee 5
                call $fn_218
                local.tee 3
                i32.const 2147483640
                i32.ge_u
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const 11
                    i32.ge_u
                    if  ;; label = @9
                      local.get 3
                      i32.const 7
                      i32.or
                      local.tee 7
                      i32.const 1
                      i32.add
                      call $allocate_or_abort_207
                      local.set 1
                      local.get 0
                      local.get 7
                      i32.const 2147483647
                      i32.sub
                      i32.store offset=8
                      local.get 0
                      local.get 1
                      i32.store
                      local.get 0
                      local.get 3
                      i32.store offset=4
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 3
                    i32.store8 offset=11
                    local.get 0
                    local.set 1
                    local.get 3
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 5
                  local.get 3
                  memory.copy
                end
                local.get 1
                local.get 3
                i32.add
                i32.const 0
                i32.store8
                local.get 0
                i32.const 111612
                i32.const 1
                call $fn_212
                drop
                local.get 4
                i32.load8_u offset=47
                local.tee 3
                i32.const 41
                i32.ge_u
                br_if 2 (;@4;)
                local.get 2
                local.get 2
                i32.load
                i32.load offset=64
                call_indirect (type 1)
                local.tee 1
                i32.eqz
                br_if 4 (;@2;)
                i32.const 0
                local.set 2
                i64.const 134209536
                local.get 3
                i64.extend_i32_u
                i64.shr_u
                i32.wrap_i64
                i32.const 1
                i32.and
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 4
                    i32.const 32
                    i32.add
                    local.tee 3
                    local.get 6
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    f32.load
                    call $fn_5480
                    local.get 0
                    local.get 4
                    i32.load offset=32
                    local.get 3
                    local.get 4
                    i32.load8_s offset=43
                    local.tee 3
                    i32.const 0
                    i32.lt_s
                    local.tee 5
                    select
                    local.get 4
                    i32.load offset=36
                    local.get 3
                    local.get 5
                    select
                    call $fn_212
                    drop
                    local.get 4
                    i32.load8_s offset=43
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=40
                      drop
                      local.get 4
                      i32.load offset=32
                      call $free
                    end
                    local.get 0
                    i32.const 108465
                    i32.const 1
                    call $fn_212
                    drop
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                    br 6 (;@2;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 4
                  i32.const 32
                  i32.add
                  local.tee 3
                  local.get 6
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  call $fn_383
                  local.get 0
                  local.get 4
                  i32.load offset=32
                  local.get 3
                  local.get 4
                  i32.load8_s offset=43
                  local.tee 3
                  i32.const 0
                  i32.lt_s
                  local.tee 5
                  select
                  local.get 4
                  i32.load offset=36
                  local.get 3
                  local.get 5
                  select
                  call $fn_212
                  drop
                  local.get 4
                  i32.load8_s offset=43
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=40
                    drop
                    local.get 4
                    i32.load offset=32
                    call $free
                  end
                  local.get 0
                  i32.const 108465
                  i32.const 1
                  call $fn_212
                  drop
                  local.get 1
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 4 (;@2;)
              end
              i32.const 0
              local.set 6
              local.get 4
              i32.const 0
              i32.store offset=32
              local.get 1
              i32.load offset=8
              local.tee 2
              i32.load offset=12
              local.set 10
              local.get 2
              i32.load offset=4
              local.set 5
              local.get 4
              i32.load8_s offset=47
              local.set 11
              local.get 4
              local.get 3
              i64.load offset=12 align=4
              local.tee 13
              i64.store offset=8
              local.get 4
              local.get 13
              i64.store offset=16
              local.get 4
              i32.const 28
              i32.add
              local.get 4
              i32.const 8
              i32.add
              call $fn_2635
              local.tee 12
              i32.load
              local.tee 7
              i32.const 8
              i32.add
              local.set 9
              local.get 8
              if  ;; label = @6
                local.get 3
                i32.load offset=20
                local.tee 2
                local.get 2
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                local.set 6
              end
              i32.const 1
              local.set 2
              block  ;; label = @6
                local.get 9
                i32.load8_u
                i32.const 115
                i32.ne
                br_if 0 (;@6;)
                local.get 7
                i32.load8_u offset=9
                i32.const 107
                i32.ne
                br_if 0 (;@6;)
                local.get 7
                i32.load8_u offset=10
                i32.const 95
                i32.ne
                local.set 2
              end
              local.get 5
              local.get 10
              i32.const 2
              local.get 11
              local.get 9
              local.get 2
              local.get 6
              local.get 4
              i32.const 32
              i32.add
              local.get 5
              i32.load
              i32.load offset=52
              call_indirect (type 15)
              local.set 5
              local.get 12
              call $fn_209
              drop
              block  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 1
                i32.load offset=24
                local.tee 2
                local.get 1
                i32.load offset=28
                local.tee 7
                i32.lt_u
                if  ;; label = @7
                  local.get 2
                  local.get 5
                  i32.store
                  local.get 2
                  i32.const 4
                  i32.add
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 2
                local.get 1
                i32.load offset=20
                local.tee 2
                i32.sub
                local.tee 3
                i32.const 2
                i32.shr_s
                local.tee 9
                i32.const 1
                i32.add
                local.tee 6
                i32.const 1073741824
                i32.ge_u
                br_if 1 (;@5;)
                local.get 3
                i32.const 1073741823
                local.get 7
                local.get 2
                i32.sub
                local.tee 7
                i32.const 1
                i32.shr_s
                local.tee 8
                local.get 6
                local.get 6
                local.get 8
                i32.lt_u
                select
                local.get 7
                i32.const 2147483644
                i32.ge_u
                select
                local.tee 6
                if (result i32)  ;; label = @7
                  local.get 6
                  i32.const 1073741824
                  i32.ge_u
                  br_if 4 (;@3;)
                  local.get 6
                  i32.const 2
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 8
                i32.add
                local.tee 7
                local.get 5
                i32.store
                local.get 7
                local.get 9
                i32.const 2
                i32.shl
                i32.sub
                local.set 5
                local.get 3
                if  ;; label = @7
                  local.get 5
                  local.get 2
                  local.get 3
                  memory.copy
                end
                local.get 1
                local.get 8
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=28
                local.get 1
                local.get 7
                i32.const 4
                i32.add
                local.tee 3
                i32.store offset=24
                local.get 1
                local.get 5
                i32.store offset=20
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                call $free
              end
              local.get 1
              local.get 3
              i32.store offset=24
              local.get 4
              i32.load offset=32
              local.tee 3
              call $fn_218
              local.tee 2
              i32.const 2147483640
              i32.ge_u
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 11
                  i32.ge_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 7
                    i32.or
                    local.tee 6
                    i32.const 1
                    i32.add
                    call $allocate_or_abort_207
                    local.set 1
                    local.get 0
                    local.get 6
                    i32.const 2147483647
                    i32.sub
                    i32.store offset=8
                    local.get 0
                    local.get 1
                    i32.store
                    local.get 0
                    local.get 2
                    i32.store offset=4
                    local.get 1
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 2
                  i32.store8 offset=11
                  local.get 2
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                local.get 2
                memory.copy
              end
              local.get 0
              local.get 2
              i32.add
              i32.const 0
              i32.store8
              br 4 (;@1;)
            end
            call $fn_225
          end
          unreachable
        end
        call $fn_237
        unreachable
      end
      local.get 0
      i32.load
      local.get 0
      local.get 0
      i32.load8_s offset=11
      local.tee 1
      i32.const 0
      i32.lt_s
      local.tee 2
      select
      local.get 0
      i32.load offset=4
      local.get 1
      local.get 2
      select
      i32.add
      i32.const 1
      i32.sub
      i32.const 41
      i32.store8
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6573
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::declareFunction(char const*) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7054
  (func $fn_6573 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=8
    i32.load
    local.tee 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 1
    call $fn_3894)
  ;; Function 6574
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::defineFunction(char const*, char const*, bool) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: close
  ;; Initial table slot: 7053
  (func $fn_6574 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    i32.load
    local.tee 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.set 0
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 0
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        call $fn_224
        return
      end
      local.get 0
      local.get 1
      local.get 2
      call $fn_3895
      return
    end
    unreachable)
  ;; Function 6575
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&)::FPCallbacks::getMangledName(char const*) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7052
  (func $fn_6575 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    i32.load offset=8
    i32.load
    local.tee 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 2
    call $fn_994
    local.get 3
    i32.load offset=12
    i32.const 8
    i32.add
    local.tee 4
    call $fn_218
    local.tee 2
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 5
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 1
            local.get 0
            local.get 5
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 0
            local.get 1
            i32.store
            local.get 0
            local.get 2
            i32.store offset=4
            local.get 1
            local.set 0
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      local.get 3
      i32.const 12
      i32.add
      call $fn_209
      drop
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 6576
  ;; Public source: SkSL::PipelineStage::Callbacks::getMainName() | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7051
  (func $fn_6576 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    i32.const 1852399981
    i32.store
    local.get 0
    i32.const 4
    i32.store8 offset=11)
  ;; Function 6577
  ;; Public source: portable::copy_4_immutables_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 551
  (func $fn_6577 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 v128 v128 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.tee 13
    v128.load32_splat
    local.set 14
    local.get 13
    v128.load32_splat offset=4
    local.set 15
    local.get 13
    v128.load32_splat offset=8
    local.set 16
    local.get 3
    local.get 12
    i32.load
    i32.add
    local.tee 12
    local.get 13
    v128.load32_splat offset=12
    v128.store offset=48
    local.get 12
    local.get 16
    v128.store offset=32
    local.get 12
    local.get 15
    v128.store offset=16
    local.get 12
    local.get 14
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
  ;; Function 6578
  ;; Public source: GrSkSLFP::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7048
  (func $fn_6578 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load offset=44
    local.tee 4
    i32.load offset=40
    local.set 5
    local.get 3
    local.get 4
    i32.load offset=36
    local.tee 4
    i32.store offset=40
    local.get 3
    local.get 5
    local.get 4
    i32.sub
    i32.const 24
    i32.div_s
    local.tee 4
    i32.store offset=44
    local.get 0
    i32.load offset=24
    local.set 5
    local.get 3
    local.get 0
    i32.load offset=20
    local.tee 0
    i32.store offset=32
    local.get 3
    local.get 5
    local.get 0
    i32.sub
    i32.const 2
    i32.shr_s
    i32.store offset=36
    local.get 2
    i32.load offset=52
    local.set 0
    local.get 3
    local.get 4
    i32.store offset=28
    local.get 3
    local.get 0
    local.get 2
    i32.const 72
    i32.add
    local.tee 2
    i32.add
    i32.store offset=24
    local.get 3
    local.get 3
    i64.load offset=40 align=4
    i64.store offset=16
    local.get 3
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=8
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store
    local.get 1
    local.get 3
    i32.const 16
    i32.add
    local.get 3
    i32.const 8
    i32.add
    local.get 3
    local.get 2
    call $fn_3916
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6579
  ;; Public source: GrSkSLFP::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: close
  ;; Initial table slot: 7047
  (func $fn_6579 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=12
    local.tee 8
    i32.load offset=44
    local.tee 6
    i32.load offset=20
    local.set 11
    block  ;; label = @1
      local.get 8
      i32.load offset=56
      local.tee 3
      i32.const 0
      i32.ge_s
      if (result i32)  ;; label = @2
        local.get 1
        i32.load
        local.tee 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 1
        i32.load offset=16
        local.set 5
        local.get 2
        i64.const 0
        i64.store offset=104
        local.get 2
        i64.const 0
        i64.store offset=116 align=4
        local.get 2
        i32.const 156
        i32.add
        local.tee 7
        local.get 0
        local.get 3
        i32.const 0
        i32.const 0
        local.get 1
        local.get 2
        i32.const 104
        i32.add
        call $fn_430
        local.get 2
        local.get 5
        i32.store offset=96
        local.get 2
        local.get 2
        i32.load offset=156
        i32.const 8
        i32.add
        i32.store offset=100
        local.get 6
        i32.add
        i32.const 119310
        local.get 2
        i32.const 96
        i32.add
        call $fn_213
        local.get 7
        call $fn_209
        drop
        local.get 8
        i32.load offset=44
      else
        local.get 6
      end
      i32.load8_u offset=72
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.load offset=60
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 5
      local.get 1
      i32.load offset=20
      local.set 6
      local.get 2
      i64.const 0
      i64.store offset=88
      local.get 2
      i64.const 0
      i64.store offset=116 align=4
      local.get 2
      i32.const 156
      i32.add
      local.tee 7
      local.get 0
      local.get 3
      local.get 6
      i32.const 0
      local.get 1
      local.get 2
      i32.const 88
      i32.add
      call $fn_430
      local.get 2
      local.get 6
      i32.store offset=80
      local.get 2
      local.get 2
      i32.load offset=156
      i32.const 8
      i32.add
      i32.store offset=84
      local.get 4
      local.get 5
      i32.add
      i32.const 119310
      local.get 2
      i32.const 80
      i32.add
      call $fn_213
      local.get 7
      call $fn_209
      drop
    end
    local.get 2
    i32.const 156
    i32.add
    local.tee 6
    i32.const 1853300
    i32.store
    block  ;; label = @1
      local.get 8
      i32.load offset=44
      i32.load8_u offset=72
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 2
        i32.const 152
        i32.add
        local.tee 3
        local.get 1
        i32.load
        local.tee 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 39275
        call $fn_994
        local.get 2
        i64.const 0
        i64.store offset=120 align=4
        local.get 2
        i32.const 23
        i32.store8 offset=116
        local.get 2
        i32.const 128
        i32.add
        local.get 3
        call $fn_234
        local.set 4
        local.get 2
        i32.const 132
        i32.add
        local.tee 5
        i32.const 1853300
        i32.store
        local.get 2
        i32.const 136
        i32.add
        local.tee 7
        i32.const 1853300
        i32.store
        local.get 3
        call $fn_209
        drop
        local.get 2
        i32.const 116
        i32.add
        local.set 9
        local.get 1
        i32.load
        local.tee 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load offset=4
        local.tee 10
        local.get 10
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=88
            i32.const 1
            i32.le_s
            br_if 0 (;@4;)
            local.get 10
            i32.load offset=12
            drop
            local.get 9
            local.get 3
            i32.load offset=84
            i32.const 4
            i32.add
            call $fn_598
            local.get 3
            i32.load offset=88
            i32.const 1
            i32.le_s
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=84
            i32.const 4
            i32.add
            i32.const 104767
            call $fn_224
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 6
        local.get 4
        call $fn_550
        local.get 1
        i32.load
        local.tee 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 9
        local.get 6
        i32.load
        local.set 10
        local.get 2
        local.get 1
        i32.load offset=16
        i32.store offset=68
        local.get 2
        local.get 10
        i32.const 8
        i32.add
        i32.store offset=64
        local.get 3
        local.get 9
        i32.add
        i32.const 119310
        local.get 2
        i32.const -64
        i32.sub
        call $fn_213
        local.get 7
        call $fn_209
        drop
        local.get 5
        call $fn_209
        drop
        local.get 4
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.tee 3
      local.get 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 3
      local.get 3
      i32.load offset=308
      local.tee 3
      i32.const 1
      i32.add
      i32.store offset=308
      local.get 2
      i32.const 39275
      i32.store offset=52
      local.get 2
      local.get 3
      i32.store offset=48
      local.get 2
      i32.const 116
      i32.add
      local.tee 3
      i32.const 37957
      local.get 2
      i32.const 48
      i32.add
      call $fn_373
      local.get 6
      i32.load
      local.tee 4
      local.get 3
      i32.load
      local.tee 5
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 5
        i32.store
        local.get 3
        local.get 4
        i32.store
      end
      local.get 3
      call $fn_209
      drop
      local.get 1
      i32.load
      local.tee 3
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 4
      local.get 6
      i32.load
      local.set 5
      local.get 2
      local.get 1
      i32.load offset=16
      i32.store offset=36
      local.get 2
      local.get 5
      i32.const 8
      i32.add
      i32.store offset=32
      local.get 3
      local.get 4
      i32.add
      i32.const 119287
      local.get 2
      i32.const 32
      i32.add
      call $fn_213
    end
    local.get 2
    i32.const 148
    i32.add
    local.tee 3
    i32.const 1853300
    i32.store
    block  ;; label = @1
      local.get 8
      i32.load8_u offset=32
      i32.const 16
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 110576
        local.set 4
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.tee 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 4
      local.get 4
      i32.load offset=308
      local.tee 4
      i32.const 1
      i32.add
      i32.store offset=308
      local.get 2
      i32.const 36896
      i32.store offset=20
      local.get 2
      local.get 4
      i32.store offset=16
      local.get 2
      i32.const 116
      i32.add
      local.tee 4
      i32.const 37957
      local.get 2
      i32.const 16
      i32.add
      call $fn_373
      local.get 3
      i32.load
      local.tee 5
      local.get 4
      i32.load
      local.tee 7
      i32.ne
      if  ;; label = @2
        local.get 3
        local.get 7
        i32.store
        local.get 4
        local.get 5
        i32.store
      end
      local.get 4
      call $fn_209
      drop
      local.get 1
      i32.load
      local.tee 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.set 7
      local.get 3
      i32.load
      local.set 4
      local.get 2
      local.get 1
      i32.load offset=24
      i32.store offset=4
      local.get 2
      local.get 4
      i32.const 8
      i32.add
      local.tee 4
      i32.store
      local.get 5
      local.get 7
      i32.add
      i32.const 119303
      local.get 2
      call $fn_213
    end
    local.get 8
    i32.load offset=52
    local.set 5
    local.get 6
    i32.load
    local.set 7
    local.get 11
    i32.load offset=8
    local.set 9
    local.get 2
    i32.const 0
    i32.store offset=144
    local.get 2
    local.get 9
    i32.store offset=132
    local.get 2
    local.get 0
    i32.store offset=120
    local.get 2
    local.get 7
    i32.const 8
    i32.add
    i32.store offset=128
    local.get 2
    i32.const 1837260
    i32.store offset=116
    local.get 2
    local.get 8
    i32.const 72
    i32.add
    local.tee 0
    i32.store offset=136
    local.get 2
    local.get 0
    local.get 5
    i32.add
    i32.store offset=140
    local.get 2
    local.get 1
    i32.store offset=124
    local.get 11
    local.get 4
    local.get 1
    i32.load offset=16
    local.get 1
    i32.load offset=20
    local.get 2
    i32.const 116
    i32.add
    call $fn_2824
    local.get 3
    call $fn_209
    drop
    local.get 6
    call $fn_209
    drop
    local.get 2
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 6580
  ;; Public source: GrSkSLFP::Impl::~Impl() | match: likely
  ;; Initial table slot: 7046
  (func $fn_6580 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837236
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=24
      local.get 0
      i32.load offset=28
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.const 1837868
    i32.store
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
    i32.load8_u offset=16
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_209
    drop
    local.get 0
    call $free)
  ;; Function 6581
  ;; Public source: GrSkSLFP::Impl::~Impl() | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7045
  (func $fn_6581 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837236
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=24
      local.get 0
      i32.load offset=28
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.const 1837868
    i32.store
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
    i32.load8_u offset=16
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 4
    i32.add
    call $fn_209
    drop
    local.get 0)
  ;; Function 6582
  ;; Public source: GrSkSLFP::~GrSkSLFP() | match: likely
  ;; Initial table slot: 7032
  (func $fn_6582 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837160
    i32.store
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1837784
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_676)
  ;; Function 6583
  ;; Public source: GrSkSLFP::~GrSkSLFP() | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: close
  ;; Initial table slot: 7031
  (func $fn_6583 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837160
    i32.store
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1837784
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 6584
  ;; Public source: GrSkSLFP::constantOutputForConstantInput(SkRGBA4f<(SkAlphaType)2> const&) const | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7035
  (func $fn_6584 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 2176
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=56
        local.tee 4
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.load offset=20
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=16
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 3
            i32.const 2160
            i32.add
            local.get 4
            local.get 2
            local.get 4
            i32.load
            i32.load offset=16
            call_indirect (type 4)
            br 2 (;@2;)
          end
          local.get 3
          local.get 2
          v128.load align=4
          v128.store offset=2160 align=8
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        v128.load align=4
        v128.store offset=2160 align=8
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=44
        i32.const 0
        call $fn_2527
        local.tee 5
        if  ;; label = @3
          local.get 1
          i32.load offset=52
          local.set 6
          local.get 3
          i32.const 40
          i32.add
          local.tee 2
          local.get 3
          i32.const 2144
          i32.add
          local.get 3
          i32.const 96
          i32.add
          i32.const 2048
          i32.const 2048
          call $fn_375
          local.tee 4
          i32.store
          local.get 2
          i64.const 17179869184
          i64.store offset=48 align=4
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=4 align=4
          local.get 2
          local.get 2
          i32.const 20
          i32.add
          i32.store offset=44
          local.get 2
          local.get 4
          local.get 3
          i32.const 2160
          i32.add
          call $fn_1397
          local.get 3
          local.get 6
          i32.const 2
          i32.shr_u
          i32.store offset=32
          local.get 3
          local.get 1
          i32.const 72
          i32.add
          i32.store offset=28
          local.get 3
          i32.const 1837200
          i32.store offset=36
          local.get 3
          local.get 3
          i64.load offset=28 align=4
          i64.store offset=8
          local.get 5
          local.get 2
          local.get 4
          local.get 3
          i32.const 36
          i32.add
          local.get 3
          i32.const 8
          i32.add
          call $fn_2534
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.store offset=24
            local.get 3
            local.get 0
            i32.store offset=20
            local.get 2
            i32.const 152
            local.get 3
            i32.const 20
            i32.add
            call $via_image_encode_to_bytes_227
            local.get 2
            i32.const 1
            i32.const 1
            call $via_image_encode_to_bytes_1054
            local.get 2
            i32.load8_u offset=52
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 2
              i32.load offset=44
              call $free_if_nonzero_208
            end
            local.get 4
            call $fn_280
            drop
            br 2 (;@2;)
          end
          local.get 2
          i32.load8_u offset=52
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.load offset=44
            call $free_if_nonzero_208
          end
          local.get 4
          call $fn_280
          drop
        end
        local.get 0
        local.get 3
        v128.load offset=2160 align=8
        v128.store align=4
      end
      local.get 3
      i32.const 2176
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6585
  ;; Public source: GrSkSLFP::clone() const | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: close
  ;; Initial table slot: 7034
  (func $fn_6585 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=44
    local.tee 1
    call $fn_361
    local.get 1
    i32.load offset=40
    local.get 1
    i32.load offset=36
    i32.sub
    i32.const 24
    i32.div_s
    i32.add
    call $fn_432
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 1
    local.get 1
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 1
    i32.const 1837784
    i32.store
    local.get 1
    local.get 3
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 0
    i32.load offset=32
    local.set 3
    local.get 1
    i32.const 0
    i32.store8 offset=40
    local.get 1
    i32.const 0
    i32.store offset=36
    local.get 1
    local.get 3
    i32.store offset=32
    local.get 1
    local.get 0
    call $fn_800
    local.get 1
    i32.const 1837160
    i32.store
    local.get 0
    i32.load offset=44
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 2
    i32.store offset=44
    local.get 1
    local.get 0
    i32.load offset=48
    i32.store offset=48
    local.get 0
    i32.load offset=52
    local.set 3
    local.get 1
    local.get 0
    v128.load offset=52 align=4
    v128.store offset=52 align=4
    local.get 1
    local.get 0
    i32.load offset=68
    i32.store offset=68
    local.get 1
    i32.const 72
    i32.add
    local.set 4
    local.get 0
    i32.const 72
    i32.add
    local.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=40
      local.tee 5
      local.get 2
      i32.load offset=36
      local.tee 2
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      i32.sub
      i32.const 24
      i32.div_s
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.add
      local.get 0
      local.get 3
      i32.add
      local.get 2
      memory.copy
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      local.tee 2
      br_if 0 (;@1;)
      local.get 2
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      local.get 3
      memory.copy
    end
    local.get 1)
  ;; Function 6586
  ;; Public source: GrSkSLFP::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7038
  (func $fn_6586 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=44
    local.tee 2
    i32.load offset=40
    local.get 2
    i32.load offset=36
    i32.sub
    local.tee 4
    i32.const 24
    i32.div_s
    local.set 5
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.get 1
      i32.load offset=44
      local.tee 2
      i32.load offset=8
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.load offset=40
      local.get 2
      i32.load offset=36
      i32.sub
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.tee 2
      local.get 1
      i32.load offset=52
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      i32.add
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 0
      i32.const 72
      i32.add
      local.get 1
      i32.const 72
      i32.add
      local.get 2
      call $fn_219
      i32.eqz
      local.set 3
    end
    local.get 3)
  ;; Function 6587
  ;; Public source: GrSkSLFP::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7037
  (func $fn_6587 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=44
    i32.load offset=8
    local.set 1
    local.get 3
    i32.const 7
    i32.store offset=60
    local.get 3
    i32.const 46881
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store offset=48
    local.get 2
    i32.const 32
    local.get 1
    local.get 3
    i32.const 48
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load offset=52
    local.set 1
    local.get 3
    i32.const 7
    i32.store offset=60
    local.get 3
    i32.const 46881
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store offset=40
    local.get 2
    i32.const 32
    local.get 1
    local.get 3
    i32.const 40
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load offset=44
    local.tee 1
    i32.load offset=40
    local.tee 4
    local.get 1
    i32.load offset=36
    local.tee 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.const 72
      i32.add
      local.tee 8
      local.get 0
      i32.load offset=52
      i32.add
      local.set 9
      i32.const 1
      local.get 4
      local.get 1
      i32.sub
      i32.const 24
      i32.div_s
      local.tee 0
      local.get 0
      i32.const 1
      i32.le_u
      select
      local.set 10
      loop  ;; label = @2
        local.get 7
        local.get 9
        i32.add
        i32.load8_u
        local.set 0
        local.get 3
        i32.const 10
        i32.store offset=60
        local.get 3
        i32.const 58098
        i32.store offset=56
        local.get 2
        i32.load
        i32.load offset=8
        local.set 4
        local.get 3
        local.get 3
        i64.load offset=56 align=4
        i64.store offset=32
        local.get 2
        i32.const 1
        local.get 0
        local.get 3
        i32.const 32
        i32.add
        local.get 4
        call_indirect (type 6)
        block  ;; label = @3
          local.get 0
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.tee 0
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 1
          i32.load offset=16
          local.get 0
          i32.const 2
          i32.shl
          i32.const 361280
          i32.add
          i32.load
          i32.mul
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i64.load align=4
          local.set 11
          local.get 8
          local.get 1
          i32.load offset=8
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.and
          if (result i32)  ;; label = @4
            local.get 0
            i32.load8_u
            local.set 6
            local.get 3
            local.get 11
            i64.store offset=56
            local.get 2
            i32.load
            i32.load offset=8
            local.set 5
            local.get 3
            local.get 11
            i64.store offset=24
            local.get 2
            i32.const 8
            local.get 6
            local.get 3
            i32.const 24
            i32.add
            local.get 5
            call_indirect (type 6)
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            local.get 4
            i32.const 1
            i32.sub
          else
            local.get 4
          end
          local.set 6
          local.get 4
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 0
            i32.load8_u
            local.set 4
            local.get 3
            local.get 11
            i64.store offset=56
            local.get 2
            i32.load
            i32.load offset=8
            local.set 5
            local.get 3
            local.get 11
            i64.store offset=16
            local.get 2
            i32.const 8
            local.get 4
            local.get 3
            i32.const 16
            i32.add
            local.get 5
            call_indirect (type 6)
            local.get 0
            i32.load8_u offset=1
            local.set 4
            local.get 3
            local.get 11
            i64.store offset=56
            local.get 2
            i32.load
            i32.load offset=8
            local.set 5
            local.get 3
            local.get 11
            i64.store offset=8
            local.get 2
            i32.const 8
            local.get 4
            local.get 3
            i32.const 8
            i32.add
            local.get 5
            call_indirect (type 6)
            local.get 0
            i32.const 2
            i32.add
            local.set 0
            local.get 6
            i32.const 2
            i32.sub
            local.tee 6
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 24
        i32.add
        local.set 1
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 10
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6588
  ;; Public source: portable::copy_3_immutables_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 550
  (func $fn_6588 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 v128 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.tee 13
    v128.load32_splat
    local.set 14
    local.get 13
    v128.load32_splat offset=4
    local.set 15
    local.get 3
    local.get 12
    i32.load
    i32.add
    local.tee 12
    local.get 13
    v128.load32_splat offset=8
    v128.store offset=32
    local.get 12
    local.get 15
    v128.store offset=16
    local.get 12
    local.get 14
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
  ;; Function 6589
  ;; Public source: GrSkSLFP::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  ;; Initial table slot: 7036
  (func $fn_6589 (type 1) (param i32) (result i32)
    i32.const 32
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 0
    i32.const 1837868
    i32.store
    local.get 0
    i32.const 4
    i32.add
    i32.const 1853300
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=16
    local.get 0
    i64.const 0
    i64.store offset=8 align=4
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    i32.const 1837236
    i32.store
    local.get 0)
  ;; Function 6590
  ;; Public source: std::__2::__function::__func<SkSL::PipelineStage::PipelineStageCodeGenerator::generateCode()::$_0, std::__2::allocator<SkSL::PipelineStage::PipelineStageCodeGenerator::generateCode()::$_0>, bool (SkSL::Variable const&)>::operator()(SkSL::Variable const&) | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: likely
  ;; Initial table slot: 7030
  (func $fn_6590 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.load offset=20
    i32.load8_u offset=28
    i32.const 13
    i32.sub
    i32.const 255
    i32.and
    i32.const 3
    i32.lt_u)
  ;; Function 6591
  ;; Initial table slot: 7027
  (func $fn_6591 (type 2) (param i32 i32)
    local.get 1
    i32.const 1837124
    i32.store)
  ;; Function 6592
  ;; Initial table slot: 7026
  (func $fn_6592 (type 1) (param i32) (result i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 0
    i32.const 1837124
    i32.store
    local.get 0)
  ;; Function 6593
  ;; Public source: std::__2::__function::__func<SkSL::PipelineStage::PipelineStageCodeGenerator::writeFunctionDeclaration(SkSL::FunctionDeclaration const&)::$_0, std::__2::allocator<SkSL::PipelineStage::PipelineStageCodeGenerator::writeFunctionDeclaration(SkSL::FunctionDeclaration const&)::$_0>, void ()>::operator()() | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  ;; Initial table slot: 7023
  (func $fn_6593 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 4
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=4
    local.tee 7
    local.get 0
    i32.load offset=8
    call $fn_3882
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 1
                i32.load8_s offset=15
                local.tee 2
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  i32.const 10
                  local.set 0
                  local.get 2
                  i32.const 10
                  i32.ne
                  br_if 5 (;@2;)
                  i32.const 24
                  br 1 (;@6;)
                end
                local.get 1
                i32.load offset=8
                local.tee 0
                local.get 1
                i32.load offset=12
                i32.const 2147483647
                i32.and
                local.tee 5
                i32.const 1
                i32.sub
                local.tee 2
                i32.ne
                if  ;; label = @7
                  local.get 1
                  i32.load offset=4
                  local.set 3
                  br 3 (;@4;)
                end
                local.get 5
                i32.const 2147483640
                i32.eq
                br_if 3 (;@3;)
                i32.const 2147483639
                local.set 6
                local.get 1
                i32.load offset=4
                local.set 4
                local.get 2
                i32.const 1073741810
                i32.gt_u
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 2 (;@5;)
                end
                local.get 2
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 0
                  i32.const 11
                  br 1 (;@6;)
                end
                i32.const 11
                local.get 2
                local.tee 0
                i32.const 1
                i32.shl
                i32.const 7
                i32.or
                i32.const 1
                i32.add
                local.get 0
                i32.const 6
                i32.lt_u
                select
              end
              local.set 6
              local.get 0
              i32.const 1
              i32.add
              local.set 5
            end
            local.get 6
            call $allocate_or_abort_207
            local.set 3
            block  ;; label = @5
              local.get 0
              i32.eqz
              local.tee 2
              br_if 0 (;@5;)
              local.get 2
              br_if 0 (;@5;)
              local.get 3
              local.get 4
              local.get 0
              memory.copy
            end
            local.get 5
            i32.const 11
            i32.ne
            if  ;; label = @5
              local.get 4
              call $free
            end
            local.get 1
            local.get 3
            i32.store offset=4
            local.get 1
            local.get 6
            i32.const -2147483648
            i32.or
            i32.store offset=12
          end
          local.get 1
          local.get 0
          i32.const 1
          i32.add
          i32.store offset=8
          br 2 (;@1;)
        end
        call $fn_225
        unreachable
      end
      local.get 1
      local.get 2
      i32.const 1
      i32.add
      i32.const 127
      i32.and
      i32.store8 offset=15
      local.get 1
      i32.const 4
      i32.add
      local.set 3
      local.get 2
      local.set 0
    end
    local.get 0
    local.get 3
    i32.add
    i32.const 59
    i32.store16 align=1
    local.get 1
    local.get 1
    i32.load offset=12
    i32.store offset=24
    local.get 1
    local.get 1
    i64.load offset=4 align=4
    local.tee 8
    i64.store offset=16
    local.get 7
    i32.load offset=16
    local.tee 0
    local.get 8
    i32.wrap_i64
    local.get 1
    i32.const 16
    i32.add
    local.get 1
    i32.load8_s offset=27
    i32.const 0
    i32.lt_s
    select
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    local.get 1
    i32.load8_s offset=27
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=24
      drop
      local.get 1
      i32.load offset=16
      call $free
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6594
  ;; Public source: portable::copy_2_immutables_unmasked(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 549
  (func $fn_6594 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 v128)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.tee 13
    v128.load32_splat
    local.set 14
    local.get 3
    local.get 12
    i32.load
    i32.add
    local.tee 12
    local.get 13
    v128.load32_splat offset=4
    v128.store offset=16
    local.get 12
    local.get 14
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
  ;; Function 6595
  ;; Initial table slot: 7020
  (func $fn_6595 (type 2) (param i32 i32)
    local.get 1
    i32.const 1837088
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4)
  ;; Function 6596
  ;; Initial table slot: 7019
  (func $fn_6596 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1837088
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1)
  ;; Function 6597
  ;; Public source: std::__2::__function::__func<SkSL::PipelineStage::PipelineStageCodeGenerator::writeFunction(SkSL::FunctionDefinition const&)::$_0, std::__2::allocator<SkSL::PipelineStage::PipelineStageCodeGenerator::writeFunction(SkSL::FunctionDefinition const&)::$_0>, void ()>::operator()() | src/sksl/codegen/SkSLPipelineStageCodeGenerator.cpp | match: exact
  ;; Initial table slot: 7017
  (func $fn_6597 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=48 align=4
    local.get 1
    i64.const 0
    i64.store offset=40 align=4
    local.get 1
    i32.const 908872
    i32.store offset=36
    local.get 1
    i32.const 1836984
    i32.store offset=32
    local.get 1
    local.get 2
    i32.store offset=24
    local.get 1
    local.get 2
    i32.load offset=88
    i32.store offset=28
    local.get 2
    local.get 1
    i32.const 32
    i32.add
    local.tee 6
    i32.store offset=88
    local.get 0
    i32.load offset=8
    i32.load offset=16
    local.tee 3
    i32.load offset=28
    local.tee 4
    if  ;; label = @1
      local.get 3
      i32.load offset=24
      local.tee 3
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 2
        local.get 3
        i32.load
        call $fn_1276
        local.get 2
        i32.load offset=88
        local.tee 5
        i32.const 0
        i32.const 0
        local.get 5
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 2
        i32.load offset=88
        local.tee 5
        i32.const 126299
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 3
        i32.const 4
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load offset=16
    local.set 3
    local.get 1
    i32.const 12
    i32.add
    local.tee 4
    local.get 2
    local.get 0
    i32.load offset=12
    call $fn_3882
    local.get 3
    local.get 1
    i32.load offset=12
    local.get 4
    local.get 1
    i32.load8_s offset=23
    i32.const 0
    i32.lt_s
    select
    local.get 6
    call $fn_993
    local.tee 2
    i32.load
    local.get 2
    local.get 2
    i32.load8_s offset=11
    i32.const 0
    i32.lt_s
    select
    local.get 0
    i32.load offset=12
    i32.load8_u offset=54
    local.get 3
    i32.load
    i32.load offset=16
    call_indirect (type 6)
    local.get 1
    i32.load8_s offset=23
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=20
      drop
      local.get 1
      i32.load offset=12
      call $free
    end
    local.get 1
    i32.load offset=24
    local.get 1
    i32.load offset=28
    i32.store offset=88
    local.get 1
    i32.const 1836984
    i32.store offset=32
    local.get 1
    i32.load8_s offset=63
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=60
      drop
      local.get 1
      i32.load offset=52
      call $free
    end
    local.get 1
    i32.const 36
    i32.add
    call $fn_341
    drop
    local.get 1
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6598
  ;; Initial table slot: 7014
  (func $fn_6598 (type 2) (param i32 i32)
    local.get 1
    i32.const 1837052
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12)
  ;; Function 6599
  ;; Initial table slot: 7013
  (func $fn_6599 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 16
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1837052
    i32.store
    local.get 1
    local.get 0
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12
    local.get 1)
