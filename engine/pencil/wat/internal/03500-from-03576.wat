  ;; Function 3576
  (func $fn_3576 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i64.load align=4
    local.set 13
    local.get 3
    i32.load offset=4
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 11
          if  ;; label = @4
            local.get 2
            i32.load
            local.tee 12
            i32.load8_u
            br_if 1 (;@3;)
            local.get 3
            i32.load
            local.set 6
            i32.const 1
            local.set 8
            block  ;; label = @5
              local.get 11
              i32.const 1
              i32.eq
              if  ;; label = @6
                br 1 (;@5;)
              end
              i32.const 1
              local.set 10
              loop  ;; label = @6
                local.get 10
                local.get 12
                i32.add
                i32.load8_u
                local.tee 1
                i32.const 5
                i32.gt_u
                br_if 3 (;@3;)
                local.get 1
                local.get 9
                i32.or
                i32.const 255
                i32.and
                i32.eqz
                br_if 3 (;@3;)
                local.get 9
                i32.const 255
                i32.and
                i32.const 5
                i32.eq
                i32.const 0
                local.get 1
                select
                br_if 3 (;@3;)
                local.get 7
                local.get 1
                i32.const 3
                i32.eq
                i32.add
                local.set 7
                local.get 8
                local.get 1
                i32.const 126502
                i32.add
                i32.load8_u
                i32.add
                local.set 8
                local.get 1
                local.set 9
                local.get 10
                i32.const 1
                i32.add
                local.tee 10
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 8
            local.get 13
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.ne
            br_if 1 (;@3;)
            local.get 5
            local.get 7
            i32.ne
            br_if 1 (;@3;)
            local.get 5
            i32.eqz
            br_if 2 (;@2;)
            local.get 6
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.set 1
            loop  ;; label = @5
              local.get 6
              f32.load
              local.tee 16
              f32.const 0x0p+0 (;=0;)
              f32.ge
              i32.eqz
              br_if 2 (;@3;)
              local.get 16
              local.get 16
              f32.sub
              local.tee 16
              local.get 16
              f32.ne
              br_if 2 (;@3;)
              local.get 1
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 13
          i64.const 4294967295
          i64.gt_u
          br_if 0 (;@3;)
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      local.get 13
      i64.store offset=104
      local.get 4
      local.get 2
      i64.load align=4
      local.tee 15
      i64.store offset=96
      local.get 3
      i64.load align=4
      local.set 14
      local.get 4
      i32.const 0
      i32.store8 offset=84
      local.get 4
      local.get 4
      i64.load offset=76 align=4
      i64.store offset=16
      local.get 4
      local.get 4
      i32.load offset=84
      i32.store offset=24
      local.get 4
      i32.const 0
      i32.store8 offset=68
      local.get 4
      i32.const 0
      i32.store8 offset=64
      local.get 4
      i32.const 0
      i32.store8 offset=60
      local.get 4
      local.get 14
      i64.store offset=88
      local.get 4
      local.get 13
      i64.store offset=48
      local.get 4
      local.get 15
      i64.store offset=40
      local.get 4
      local.get 14
      i64.store offset=32
      local.get 4
      local.get 4
      i64.load offset=68 align=4
      i64.store offset=8
      local.get 4
      local.get 4
      i64.load offset=60 align=4
      i64.store
      local.get 0
      local.get 4
      i32.const 48
      i32.add
      local.get 4
      i32.const 40
      i32.add
      local.get 4
      i32.const 32
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      call $fn_2122
    end
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 3577
  ;; Public source: SkBinaryWriteBuffer::writeScalarArray(SkSpan<float const, 4294967295ul>) | src/core/SkWriteBuffer.cpp | match: exact
  ;; Initial table slot: 1228, 1230, 1235
  (func $fn_3577 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 36
    i32.add
    local.set 6
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 0
    i32.load offset=48
    local.tee 5
    i32.const 4
    i32.add
    local.tee 4
    local.get 0
    i32.load offset=44
    local.tee 3
    i32.gt_u
    if  ;; label = @1
      local.get 6
      local.get 4
      call $fn_247
      local.get 0
      i32.load offset=44
      local.set 3
    end
    local.get 0
    local.get 4
    i32.store offset=48
    local.get 0
    i32.load offset=40
    local.get 5
    i32.add
    local.get 2
    i32.store
    local.get 1
    i32.load
    local.set 5
    local.get 3
    local.get 4
    local.get 2
    i32.const 2
    i32.shl
    local.tee 1
    i32.add
    local.tee 2
    i32.lt_u
    if  ;; label = @1
      local.get 6
      local.get 2
      call $fn_247
    end
    local.get 0
    local.get 2
    i32.store offset=48
    block  ;; label = @1
      local.get 1
      i32.eqz
      local.tee 3
      br_if 0 (;@1;)
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.get 4
      i32.add
      local.get 5
      local.get 1
      memory.copy
    end)
  ;; Function 3578
  ;; Public source: SkAutoDescriptor::SkAutoDescriptor(SkAutoDescriptor&&) | src/core/SkDescriptor.cpp | match: exact
  (func $fn_3578 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 0
    i32.store
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      local.get 1
      i32.const 4
      i32.add
      i32.eq
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 3
          i32.const 120
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=12
            local.get 0
            i64.const 51539607552
            i64.store offset=4 align=4
            local.get 0
            i32.const 4
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          local.get 3
          call $allocate_or_abort_207
          local.tee 1
          i32.const 0
          i32.store offset=8
          local.get 1
          i64.const 51539607552
          i64.store align=4
        end
        local.get 0
        local.get 1
        i32.store
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 2
        local.get 3
        memory.copy
        local.get 0
        return
      end
      local.get 0
      local.get 2
      i32.store
      local.get 1
      i32.const 0
      i32.store
    end
    local.get 0)
  ;; Function 3579
  (func $fn_3579 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 4
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 4
    i32.const 12
    i32.add
    i32.const 0
    i32.const 0
    local.get 2
    local.get 3
    call $fn_2659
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
  ;; Function 3580
  (func $fn_3580 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        local.tee 4
        local.get 1
        i32.load offset=4
        local.get 3
        i32.const 4
        i32.add
        call $fn_3582
        if  ;; label = @3
          local.get 1
          i32.load
          local.tee 5
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      local.get 5
      local.get 3
      i32.load offset=4
      local.get 2
      i32.const 0
      call $fn_687
      local.get 1
      i32.load offset=4
      local.set 1
      i32.const 92
      call $allocate_or_abort_207
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 3
      local.get 3
      i32.load
      i32.store offset=12
      local.get 3
      i32.const 0
      i32.store
      local.get 4
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      local.get 3
      i32.const 8
      i32.add
      call $fn_2658
      local.set 2
      local.get 3
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
      end
      block  ;; label = @2
        local.get 3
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
        i32.load offset=4
        local.tee 4
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=8
          local.get 4
          call_indirect (type 2)
        end
        local.get 1
        call $free
      end
      local.get 0
      local.get 2
      i32.store
      local.get 3
      i32.load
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3581
  (func $fn_3581 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 3
      local.get 4
      i32.const 4
      i32.add
      call $fn_3582
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=16
      local.get 4
      i32.load offset=4
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 92
      call $allocate_or_abort_207
      local.get 2
      i32.const 0
      i32.store
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 4
      local.get 6
      i32.store offset=12
      local.get 1
      local.get 4
      i32.const 12
      i32.add
      local.get 3
      local.get 4
      i32.const 8
      i32.add
      call $fn_2658
      local.set 5
      local.get 4
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
      end
      local.get 4
      i32.load offset=12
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
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 0
    local.get 5
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3582
  (func $fn_3582 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i64.const 0
    i64.store offset=16 align=4
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 3
    i64.const 0
    i64.store offset=24 align=4
    block  ;; label = @1
      local.get 3
      local.tee 4
      local.get 0
      local.get 1
      call $fn_960
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 6
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      i32.const 30
      i32.sub
      i32.const -29
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_5109
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_857
      local.set 0
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.store
      end
      local.get 0
      i32.const -1
      i32.ne
      local.set 7
    end
    local.get 4
    call $fn_246
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 7)
  ;; Function 3583
  (func $fn_3583 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 v128 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load offset=36
    local.tee 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 15
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
          local.get 0
          local.get 1
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        local.get 1
        i64.load offset=36 align=4
        i64.store offset=24 align=4
        local.get 3
        local.get 1
        i64.load offset=52 align=4
        i64.store offset=32 align=4
        local.get 3
        local.get 1
        i64.load offset=44 align=4
        i64.store offset=40 align=4
        local.get 1
        v128.load offset=60 align=4
        local.set 6
        local.get 3
        i32.const 0
        i32.store8 offset=64
        local.get 3
        local.get 6
        v128.store offset=48 align=4
        local.get 3
        local.get 1
        i32.atomic.load8_u offset=88
        i32.store offset=68
        local.get 3
        local.get 1
        i32.load8_u offset=89
        i32.store8 offset=72
        local.get 3
        i32.const 76
        i32.add
        local.get 3
        i32.const 24
        i32.add
        local.get 2
        call $fn_3584
        local.get 3
        i32.load offset=76
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.load8_u offset=90
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=36
        local.tee 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 2
          local.get 2
          call $fn_252
          local.tee 4
          i32.store offset=36
        end
        local.get 4
        i32.const 16
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.load offset=76
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        local.get 1
        i64.load offset=36 align=4
        local.tee 7
        i64.store offset=16 align=4
        local.get 3
        local.get 7
        i64.store offset=8
        local.get 3
        i32.const 8
        i32.add
        call $fn_5850
        local.set 5
        local.get 3
        i32.load offset=76
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            f32.load offset=60
            local.get 4
            f32.load offset=68
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            f32.load offset=64
            local.get 4
            f32.load offset=72
            f32.lt
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        i32.const 24
        i32.add
        local.get 2
        local.get 1
        i32.load8_u offset=90
        i32.const 2
        i32.eq
        local.get 1
        i32.load8_u offset=92
        local.get 1
        i32.load8_u offset=91
        call $fn_3595
        local.get 3
        i32.load8_u offset=24
        local.tee 2
        i32.const 2
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.load8_u offset=90
        local.set 4
        local.get 3
        i32.load offset=28
        local.set 5
        local.get 3
        i32.load offset=76
        local.tee 1
        local.get 2
        i32.atomic.store8 offset=88
        local.get 1
        local.get 2
        i32.store8 offset=92
        local.get 1
        local.get 4
        i32.store8 offset=90
        local.get 1
        local.get 5
        i32.store8 offset=91
        local.get 0
        local.get 1
        i32.store
      end
      local.get 3
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3584
  (func $fn_3584 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 480
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      i32.eqz
      if  ;; label = @2
        call $fn_2665
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 2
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
      if  ;; label = @2
        local.get 5
        i32.const 72
        i32.add
        call $fn_399
        local.tee 3
        local.get 1
        i32.const 0
        call $fn_977
        local.get 2
        call $fn_1542
        local.set 2
        global.get 0
        i32.const 192
        i32.sub
        local.tee 1
        global.set 0
        block  ;; label = @3
          local.get 2
          i32.load offset=304
          local.tee 4
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 0
            call $fn_2121
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load8_u offset=404
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 1
              local.get 2
              i64.load offset=256 align=4
              local.tee 13
              i64.store offset=184 align=4
              local.get 1
              local.get 13
              i64.store offset=56
              local.get 1
              i32.const 104
              i32.add
              local.tee 4
              local.get 1
              i32.const 56
              i32.add
              call $fn_458
              local.get 1
              i32.load8_u offset=120
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 4
                local.get 2
                i32.load8_u offset=406
                local.get 2
                i32.load8_u offset=405
                call $fn_2118
                br 3 (;@3;)
              end
              local.get 0
              i32.const 0
              i32.store
              br 2 (;@3;)
            end
            local.get 1
            local.get 2
            i64.load offset=256 align=4
            local.tee 13
            i64.store offset=156 align=4
            local.get 1
            local.get 13
            i64.store offset=48
            local.get 1
            i32.const 164
            i32.add
            local.tee 4
            local.get 1
            i32.const 48
            i32.add
            call $fn_458
            local.get 1
            i32.load8_u offset=180
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 2
              i64.load offset=256 align=4
              local.tee 14
              i64.store offset=96 align=4
              local.get 2
              i64.load offset=300 align=4
              local.set 13
              local.get 1
              local.get 14
              i64.store offset=40
              local.get 1
              local.get 13
              i64.store offset=88 align=4
              local.get 1
              local.get 13
              i64.store offset=32
              local.get 1
              i32.const 104
              i32.add
              local.tee 6
              local.get 4
              local.get 1
              i32.const 40
              i32.add
              local.get 1
              i32.const 32
              i32.add
              call $fn_3594
              local.get 0
              local.get 6
              local.get 2
              i32.load8_u offset=406
              local.get 2
              i32.load8_u offset=405
              call $fn_5815
              br 2 (;@3;)
            end
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          local.get 2
          i64.load offset=256 align=4
          local.tee 14
          i64.store offset=80 align=4
          local.get 2
          i32.load offset=300
          local.set 6
          local.get 1
          local.get 4
          i32.store offset=76
          local.get 1
          local.get 6
          i32.store offset=72
          local.get 2
          i64.load offset=376 align=4
          local.set 13
          local.get 1
          local.get 14
          i64.store offset=24
          local.get 1
          local.get 1
          i64.load offset=72 align=4
          i64.store offset=16
          local.get 1
          local.get 13
          i64.store offset=64 align=4
          local.get 1
          local.get 13
          i64.store offset=8
          local.get 0
          local.get 1
          i32.const 24
          i32.add
          local.get 1
          i32.const 16
          i32.add
          local.get 1
          i32.const 8
          i32.add
          call $fn_3576
        end
        local.get 1
        i32.const 192
        i32.add
        global.set 0
        local.get 2
        i32.const 0
        i32.store8 offset=404
        local.get 2
        i32.const -1
        i32.store offset=400
        local.get 2
        i32.const 0
        i32.store16 offset=388
        local.get 2
        i32.const 0
        i32.store offset=380
        local.get 2
        i32.const 0
        i32.store offset=304
        local.get 2
        i32.const 0
        i32.store offset=260
        local.get 2
        i64.const 4
        i64.store offset=392 align=4
        local.get 3
        call $fn_345
        drop
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i64.load offset=16 align=4
              local.tee 13
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 7
              i32.const 2
              i32.shl
              local.tee 8
              local.get 1
              i64.load align=4
              local.tee 14
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 9
              i32.const 3
              i32.shl
              local.tee 6
              i32.const 96
              i32.add
              local.tee 10
              i32.add
              local.tee 4
              local.get 1
              i64.load offset=8 align=4
              local.tee 15
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 11
              i32.add
              local.tee 12
              local.get 4
              i32.lt_u
              br_if 0 (;@5;)
              local.get 13
              i64.const 4611686018427387903
              i64.gt_u
              br_if 0 (;@5;)
              local.get 14
              i64.const 2305843009213693951
              i64.gt_u
              br_if 0 (;@5;)
              local.get 6
              i32.const -97
              i32.gt_u
              br_if 0 (;@5;)
              local.get 4
              local.get 10
              i32.lt_u
              br_if 0 (;@5;)
              local.get 12
              call $allocate_or_abort_207
              local.tee 3
              i32.const 1
              i32.store
              local.get 3
              i32.const 4
              i32.add
              local.tee 4
              i32.const 0
              i32.store offset=8
              local.get 4
              i32.const 0
              i32.store8 offset=4
              local.get 4
              i32.const 1
              i32.store
              local.get 4
              i64.const 17179869184
              i64.store offset=24 align=4
              local.get 4
              local.get 4
              i32.const 12
              i32.add
              i32.store offset=20
              local.get 3
              i64.const 0
              i64.store offset=68 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=52 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=36 align=4
              i32.const 908552
              i64.const 1
              i64.atomic.rmw.add
              local.tee 13
              i64.const 4611686018427387904
              i64.ge_u
              br_if 1 (;@4;)
              local.get 3
              i32.const 0
              i32.store8 offset=92
              local.get 3
              i32.const 0
              i32.store16 offset=90
              local.get 3
              i32.const 4
              i32.store8 offset=88
              local.get 3
              local.get 13
              i64.store offset=80
              local.get 15
              i64.const 4294967296
              i64.lt_u
              br_if 0 (;@5;)
              local.get 3
              local.get 11
              i32.store offset=56
              local.get 3
              local.get 7
              i32.store offset=48
              local.get 3
              local.get 9
              i32.store offset=40
              local.get 3
              local.get 3
              i32.const 96
              i32.add
              local.tee 4
              i32.store offset=36
              local.get 3
              local.get 4
              local.get 6
              i32.add
              local.tee 4
              i32.store offset=44
              local.get 3
              local.get 4
              local.get 8
              i32.add
              i32.store offset=52
            end
            local.get 5
            local.get 3
            i64.load offset=36 align=4
            local.tee 13
            i64.store offset=64
            local.get 5
            local.get 1
            i64.load align=4
            local.tee 14
            i64.store offset=56
            local.get 5
            local.get 13
            i64.store offset=24
            local.get 5
            local.get 14
            i64.store offset=16
            local.get 2
            local.get 5
            i32.const 24
            i32.add
            local.get 5
            i32.const 16
            i32.add
            call $fn_362
            local.get 1
            i64.load offset=16 align=4
            local.tee 13
            i64.const 32
            i64.shr_u
            local.tee 14
            i32.wrap_i64
            local.set 4
            local.get 14
            local.get 3
            i64.load offset=44 align=4
            local.tee 15
            i64.const 32
            i64.shr_u
            i64.ne
            if  ;; label = @5
              call $fn_1808
            end
            block  ;; label = @5
              local.get 4
              i32.const 2
              i32.shl
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              i32.wrap_i64
              local.get 13
              i32.wrap_i64
              local.get 4
              memory.copy
            end
            local.get 1
            i64.load offset=8 align=4
            local.tee 13
            i64.const 32
            i64.shr_u
            local.tee 14
            local.get 3
            i64.load offset=52 align=4
            local.tee 15
            i64.const 32
            i64.shr_u
            i64.ne
            if  ;; label = @5
              call $fn_1808
            end
            block  ;; label = @5
              local.get 13
              i64.const 4294967296
              i64.lt_u
              br_if 0 (;@5;)
              local.get 14
              i32.wrap_i64
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              i32.wrap_i64
              local.get 13
              i32.wrap_i64
              local.get 4
              memory.copy
            end
            local.get 2
            i32.load offset=36
            local.tee 4
            i32.const 128
            i32.and
            if  ;; label = @5
              local.get 2
              local.get 2
              call $fn_252
              local.tee 4
              i32.store offset=36
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 16
                i32.and
                if  ;; label = @7
                  local.get 5
                  local.get 1
                  v128.load offset=24 align=4
                  v128.store offset=40 align=8
                  local.get 5
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=72 align=8
                  local.get 2
                  local.get 5
                  i32.const 72
                  i32.add
                  local.get 5
                  i32.const 40
                  i32.add
                  call $fn_259
                  drop
                  local.get 5
                  f32.load offset=72
                  local.tee 16
                  local.get 16
                  f32.sub
                  local.get 5
                  f32.load offset=76
                  local.tee 17
                  f32.mul
                  local.get 5
                  f32.load offset=80
                  local.tee 18
                  f32.mul
                  local.get 5
                  f32.load offset=84
                  local.tee 19
                  f32.mul
                  local.tee 20
                  local.get 20
                  f32.ne
                  br_if 2 (;@5;)
                  local.get 3
                  i32.load offset=40
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 3
                i32.load offset=40
                local.tee 4
                i32.eqz
                br_if 3 (;@3;)
                local.get 3
                local.get 1
                i32.load8_u offset=48
                i32.store8 offset=89
                local.get 3
                i32.load offset=36
                local.set 6
                block  ;; label = @7
                  local.get 3
                  i32.load offset=56
                  local.tee 7
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=52
                  local.get 7
                  i32.add
                  i32.const 1
                  i32.sub
                  i32.load8_u
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 4
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 7
                  i32.const 8
                  i32.sub
                  f32.load
                  local.tee 16
                  local.get 16
                  f32.sub
                  local.get 7
                  i32.const 4
                  i32.sub
                  f32.load
                  f32.mul
                  local.tee 16
                  local.get 16
                  f32.ne
                  br_if 2 (;@5;)
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.set 4
                end
                local.get 5
                local.get 4
                i32.store offset=44
                local.get 5
                local.get 6
                i32.store offset=40
                local.get 5
                local.get 5
                i64.load offset=40 align=4
                i64.store offset=8
                local.get 5
                i32.const 72
                i32.add
                local.get 5
                i32.const 8
                i32.add
                call $fn_458
                local.get 5
                i32.load8_u offset=88
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                local.get 5
                v128.load offset=72 align=4
                v128.store offset=60 align=4
                br 4 (;@2;)
              end
              local.get 3
              local.get 1
              i32.load8_u offset=48
              i32.store8 offset=89
              local.get 3
              local.get 19
              local.get 17
              local.get 17
              local.get 19
              f32.lt
              select
              f32.store offset=72
              local.get 3
              local.get 18
              local.get 16
              local.get 16
              local.get 18
              f32.lt
              select
              f32.store offset=68
              local.get 3
              local.get 19
              local.get 17
              local.get 17
              local.get 19
              f32.gt
              select
              f32.store offset=64
              local.get 3
              local.get 18
              local.get 16
              local.get 16
              local.get 18
              f32.gt
              select
              f32.store offset=60
              br 3 (;@2;)
            end
            local.get 0
            i32.const 0
            i32.store
            local.get 3
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 3
            i32.const 4
            i32.add
            call $fn_962
            local.get 3
            call $free
            br 3 (;@1;)
          end
          call $fn_3586
          unreachable
        end
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=60 align=4
        local.get 3
        i32.const 0
        i32.store8 offset=89
      end
      local.get 5
      local.get 1
      i64.load align=4
      local.tee 13
      i64.store offset=32
      local.get 1
      i32.load offset=44
      local.set 1
      local.get 5
      local.get 13
      i64.store
      local.get 3
      block (result i32)  ;; label = @2
        local.get 2
        i32.load offset=36
        local.tee 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 2
          local.get 2
          call $fn_252
          local.tee 4
          i32.store offset=36
        end
        block  ;; label = @3
          local.get 4
          i32.const 15
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 2
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=4
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 128
          i32.and
          if  ;; label = @4
            local.get 2
            local.get 2
            call $fn_252
            local.tee 4
            i32.store offset=36
          end
          i32.const 4
          local.get 4
          i32.const 12
          i32.and
          br_if 1 (;@2;)
          drop
          local.get 7
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 5
            i32.load
            local.set 8
            i32.const 1
            local.set 4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 8
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i32.const 8
                i32.sub
                f32.load
                local.get 6
                f32.load
                f32.eq
                br_if 0 (;@6;)
                local.get 6
                i32.const 4
                i32.sub
                f32.load
                local.get 6
                f32.load offset=4
                f32.eq
                br_if 0 (;@6;)
                i32.const 4
                br 4 (;@2;)
              end
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          f32.load
          local.get 2
          f32.load offset=16
          f32.mul
          local.get 2
          f32.load offset=4
          local.get 2
          f32.load offset=12
          f32.mul
          f32.sub
          local.tee 16
          f32.const 0x0p+0 (;=0;)
          f32.lt
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                br_table 0 (;@6;) 1 (;@5;) 3 (;@3;)
              end
              i32.const 1
              br 3 (;@2;)
            end
            i32.const 0
            br 2 (;@2;)
          end
          local.get 16
          f32.const 0x0p+0 (;=0;)
          f32.gt
          br_if 0 (;@3;)
          i32.const 2
          local.set 1
        end
        local.get 1
      end
      i32.atomic.store8 offset=88
      local.get 0
      local.get 3
      i32.store
    end
    local.get 5
    i32.const 480
    i32.add
    global.set 0)
  ;; Function 3585
  ;; Public source: SkShaderBase::getFlattenableType() const | src/shaders/SkBlendShader.cpp (shared by several files) | match: likely
  ;; Initial table slot: 868, 1168, 3325
  (func $fn_3585 (type 1) (param i32) (result i32)
    i32.const 7)
  ;; Function 3586
  ;; Public source: next_pathdata_unique_id()::$_0::operator()() const | src/core/SkPathData.cpp | match: likely
  (func $fn_3586 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 40
    i32.store offset=4
    local.get 0
    i32.const 79020
    i32.store offset=8
    local.get 0
    i32.const 45078
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 3587
  ;; Direct call path from pencil_vertices_make
  (func $via_vertices_make_3587 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.const 536870912
    i32.lt_u
    local.get 1
    i32.load offset=8
    local.tee 3
    i32.const 0
    i32.ge_s
    i32.and
    local.set 5
    local.get 1
    i32.load8_u offset=13
    local.set 6
    local.get 1
    i32.load8_u offset=12
    local.set 7
    local.get 3
    i32.const 1
    i32.shl
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.tee 3
          i32.const 65536
          i32.gt_s
          br_if 2 (;@1;)
        end
        local.get 3
        i32.const 3
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.const 2
        i32.sub
        i64.extend_i32_u
        i64.const 6
        i64.mul
        local.tee 11
        i64.const 32
        i64.shr_u
        i64.eqz
        i32.and
        local.set 5
        local.get 11
        i32.wrap_i64
        local.set 3
      end
      local.get 3
      local.get 4
      i32.const 2
      i32.shl
      i32.const 0
      local.get 6
      select
      local.tee 6
      i32.add
      local.tee 9
      local.get 4
      i32.const 3
      i32.shl
      local.tee 4
      i32.const 0
      local.get 7
      select
      local.tee 7
      i32.add
      local.tee 10
      local.get 4
      i32.add
      local.tee 8
      i32.const -53
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 8
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 10
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 9
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 52
      i32.add
      call $allocate_or_abort_207
      local.set 5
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        call $allocate_or_abort_207
        local.set 8
        local.get 0
        i32.load offset=4
        local.set 2
        local.get 0
        local.get 8
        i32.store offset=4
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      local.get 5
      i32.const 1
      i32.store
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=4
      local.get 0
      i32.load
      local.set 2
      local.get 0
      local.get 5
      i32.store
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
        call $free
      end
      local.get 0
      i32.load
      local.tee 0
      local.get 5
      i32.const 52
      i32.add
      local.tee 2
      i32.store offset=8
      local.get 0
      local.get 2
      local.get 4
      i32.add
      local.tee 2
      i32.const 0
      local.get 7
      select
      i32.store offset=16
      local.get 0
      local.get 2
      local.get 7
      i32.add
      local.tee 2
      i32.const 0
      local.get 6
      select
      i32.store offset=20
      local.get 0
      local.get 2
      local.get 6
      i32.add
      i32.const 0
      local.get 3
      select
      i32.store offset=12
      local.get 0
      local.get 1
      i32.load offset=4
      i32.store offset=40
      local.get 0
      local.get 1
      i32.load offset=8
      i32.store offset=44
      local.get 0
      local.get 1
      i32.load
      i32.store offset=48
    end)
  ;; Function 3588
  ;; Public source: SkRegion::getBoundaryPath() const | src/core/SkRegion_path.cpp | match: close
  (func $fn_3588 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 416
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 2
    i32.const 8
    i32.add
    call $fn_399
    local.tee 1
    call $fn_3589
    local.get 0
    local.get 1
    i32.const 0
    call $fn_391
    local.get 1
    call $fn_345
    drop
    local.get 2
    i32.const 416
    i32.add
    global.set 0)
  ;; Function 3589
  (func $fn_3589 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 0
        v128.load align=4
        f32x4.convert_i32x4_s
        v128.store offset=48
        local.get 1
        local.get 3
        i32.const 48
        i32.add
        i32.const 0
        i32.const 0
        call $fn_1045
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.const 48
      i32.add
      local.get 0
      call $fn_2055
      local.set 0
      local.get 3
      i32.const 32
      i32.add
      local.tee 2
      i32.const 0
      i32.store offset=12
      local.get 2
      i64.const 0
      i64.store offset=4 align=4
      local.get 2
      i32.const 20
      i32.store
      local.get 2
      local.set 7
      local.get 0
      i32.load8_u offset=24
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 7
          i32.const 2
          call $fn_499
          local.get 0
          i32.load offset=8
          local.set 5
          local.get 0
          i32.load offset=20
          local.set 4
          local.get 0
          i32.load offset=12
          local.set 6
          local.get 7
          i32.load offset=4
          local.get 7
          i32.load offset=12
          i32.const 20
          i32.mul
          i32.add
          local.tee 2
          i32.const 28
          i32.sub
          i32.const 0
          i32.store8
          local.get 2
          i32.const 32
          i32.sub
          local.get 6
          i32.store
          local.get 2
          i32.const 36
          i32.sub
          local.get 4
          i32.store
          local.get 2
          i32.const 40
          i32.sub
          local.get 5
          i32.store
          local.get 0
          i32.load offset=16
          local.set 5
          local.get 2
          i32.const 8
          i32.sub
          i32.const 0
          i32.store8
          local.get 2
          i32.const 12
          i32.sub
          local.get 4
          i32.store
          local.get 2
          i32.const 16
          i32.sub
          local.get 6
          i32.store
          local.get 2
          i32.const 20
          i32.sub
          local.get 5
          i32.store
          local.get 0
          call $fn_1763
          local.get 0
          i32.load8_u offset=24
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.load offset=4
      local.tee 6
      local.get 7
      i32.load offset=12
      local.tee 5
      i32.const 20
      i32.mul
      i32.add
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 2
          i32.ge_s
          if  ;; label = @4
            i32.const 64
            local.get 5
            i32.const 2
            i32.sub
            i32.clz
            i32.const 1
            i32.shl
            i32.sub
            local.get 6
            local.get 5
            local.get 3
            i32.const 88
            i32.add
            call $fn_5836
            local.get 6
            local.set 2
            br 1 (;@3;)
          end
          local.get 6
          local.set 2
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.load8_u offset=12
          local.tee 0
          i32.const 3
          i32.ne
          if  ;; label = @4
            local.get 2
            i32.load offset=8
            local.set 9
            local.get 0
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.set 10
              local.get 2
              local.set 4
              loop  ;; label = @6
                local.get 4
                local.tee 0
                i32.const 20
                i32.add
                local.set 4
                local.get 0
                i32.load8_u offset=32
                local.tee 11
                i32.const 2
                i32.and
                br_if 0 (;@6;)
                local.get 10
                local.get 0
                i32.load offset=28
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 2
              i32.store offset=36
              local.get 0
              local.get 11
              i32.const 2
              i32.or
              i32.store8 offset=32
              local.get 2
              i32.load8_u offset=12
              local.set 0
            end
            local.get 2
            local.set 4
            local.get 0
            i32.const 2
            i32.and
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 4
                local.tee 0
                i32.const 20
                i32.add
                local.set 4
                local.get 0
                i32.load8_u offset=32
                local.tee 10
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                local.get 9
                local.get 0
                i32.load offset=24
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 2
              local.get 4
              i32.store offset=16
              local.get 0
              local.get 10
              i32.const 1
              i32.or
              i32.store8 offset=32
            end
            local.get 2
            i32.const 3
            i32.store8 offset=12
          end
          local.get 2
          i32.const 20
          i32.add
          local.tee 2
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      local.get 5
      i32.const 1
      i32.shl
      local.tee 0
      local.get 0
      i32.const 0
      call $fn_1548
      loop  ;; label = @2
        local.get 6
        local.set 0
        loop  ;; label = @3
          local.get 0
          local.tee 4
          i32.const 20
          i32.add
          local.set 0
          local.get 4
          i32.load8_u offset=12
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 4
        i32.load offset=16
        local.set 2
        local.get 4
        i32.load
        local.set 0
        local.get 3
        local.get 4
        i32.load offset=4
        f32.convert_i32_s
        f32.store offset=92
        local.get 3
        local.get 0
        f32.convert_i32_s
        f32.store offset=88
        local.get 3
        local.get 3
        i64.load offset=88 align=4
        i64.store offset=24
        local.get 1
        local.get 3
        i32.const 24
        i32.add
        call $fn_463
        local.get 4
        i32.const 0
        i32.store8 offset=12
        i32.const 1
        local.set 8
        local.get 4
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 9
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 0
            local.get 2
            i32.load
            i32.eq
            if  ;; label = @5
              local.get 9
              local.get 2
              i32.load offset=4
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 3
            local.get 9
            f32.convert_i32_s
            f32.store offset=92
            local.get 3
            local.get 0
            f32.convert_i32_s
            f32.store offset=88
            local.get 3
            local.get 3
            i64.load offset=88 align=4
            i64.store offset=16
            local.get 1
            local.get 3
            i32.const 16
            i32.add
            call $fn_325
            drop
            local.get 2
            i32.load
            local.set 0
            local.get 3
            local.get 2
            i32.load offset=4
            f32.convert_i32_s
            f32.store offset=92
            local.get 3
            local.get 0
            f32.convert_i32_s
            f32.store offset=88
            local.get 3
            local.get 3
            i64.load offset=88 align=4
            i64.store offset=8
            local.get 1
            local.get 3
            i32.const 8
            i32.add
            call $fn_325
            drop
          end
          local.get 2
          i32.const 0
          i32.store8 offset=12
          local.get 8
          i32.const 1
          i32.add
          local.set 8
          local.get 2
          local.tee 0
          i32.load offset=16
          local.tee 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load
        local.set 2
        local.get 3
        local.get 0
        i32.load offset=8
        f32.convert_i32_s
        f32.store offset=92
        local.get 3
        local.get 2
        f32.convert_i32_s
        f32.store offset=88
        local.get 3
        local.get 3
        i64.load offset=88 align=4
        i64.store
        local.get 1
        local.get 3
        call $fn_325
        drop
        local.get 1
        call $fn_725
        local.get 5
        local.get 8
        i32.sub
        local.tee 5
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 7
      call $fn_264
      drop
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 3590
  ;; Initial table slot: 1394
  (func $fn_3590 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 1120
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=41
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=40
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_2123
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1100
      i32.add
      local.tee 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 4
      i32.const -1
      i32.store offset=16
      local.get 3
      i64.const 0
      i64.store offset=1080
      local.get 3
      i64.const 4398046511104
      i64.store offset=48
      local.get 3
      i32.const 914296
      i32.store offset=8
      local.get 3
      i64.const 0
      i64.store offset=12 align=4
      local.get 3
      i32.const 0
      i32.store offset=1088
      local.get 4
      local.get 1
      i32.const 0
      i32.const 20
      local.get 1
      i32.load8_u offset=40
      select
      i32.add
      call $fn_723
      drop
      local.get 3
      local.get 1
      i32.const 20
      i32.add
      i32.store offset=24
      local.get 3
      local.get 2
      i32.store offset=20
      local.get 3
      local.get 1
      v128.load offset=20 align=4
      v128.store offset=28 align=4
      local.get 0
      local.get 4
      local.get 3
      i32.const 8
      i32.add
      local.tee 0
      call $fn_2123
      local.get 0
      call $fn_654
      drop
      local.get 4
      call $via_picture_recorder_finish_368
    end
    local.get 3
    i32.const 1120
    i32.add
    global.set 0)
  ;; Function 3591
  (func $fn_3591 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 i64 i64 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 1280
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=41
      br_if 0 (;@1;)
      local.get 3
      i32.const 3
      i32.store offset=1240
      local.get 3
      local.get 0
      i32.store offset=1236
      local.get 3
      local.get 3
      i64.load offset=1236 align=4
      i64.store offset=16
      local.get 3
      i32.const 1244
      i32.add
      local.get 3
      i32.const 16
      i32.add
      call $fn_458
      local.get 3
      i32.load8_u offset=1260
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          f32.load offset=1244
          local.tee 18
          local.get 3
          f32.load offset=1252
          local.tee 19
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=1248
          local.tee 20
          local.get 3
          f32.load offset=1256
          local.tee 21
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 19
          f32.const 0x1.fff8p+13 (;=16383;)
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 18
          f32.const -0x1.fff8p+13 (;=-16383;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 20
          f32.const -0x1.fff8p+13 (;=-16383;)
          f32.ge
          i32.eqz
          br_if 0 (;@3;)
          local.get 21
          f32.const 0x1.fff8p+13 (;=16383;)
          f32.le
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 3
        i32.store offset=1232
        local.get 3
        local.get 0
        i32.store offset=1228
        local.get 3
        local.get 3
        i64.load offset=1228 align=4
        i64.store offset=8
        block (result i32)  ;; label = @3
          local.get 3
          i64.load offset=8 align=4
          local.set 16
          local.get 3
          i32.const 88
          i32.add
          local.tee 0
          i32.const 0
          i32.store offset=20
          local.get 0
          i64.const 4
          i64.store offset=12 align=4
          local.get 0
          i32.const 126416
          i32.store offset=8
          local.get 0
          local.get 16
          i64.store align=4
          local.get 0
          local.get 3
          i32.const 1244
          i32.add
          v128.load align=4
          v128.store offset=24 align=4
          local.get 0
          i32.const 0
          i32.store8 offset=40
          block  ;; label = @4
            local.get 16
            i64.const 8589934591
            i64.le_u
            br_if 0 (;@4;)
            local.get 16
            i64.const -4294967296
            i64.and
            i64.const 8589934592
            i64.eq
            br_if 0 (;@4;)
            local.get 16
            i32.wrap_i64
            local.tee 7
            f32.load
            local.set 20
            local.get 7
            f32.load offset=20
            local.set 21
            local.get 7
            f32.load offset=4
            local.set 22
            local.get 7
            f32.load offset=12
            local.set 18
            local.get 7
            f32.load offset=16
            local.set 23
            local.get 7
            f32.load offset=8
            local.set 19
            local.get 0
            i32.const 1
            i32.store8 offset=48
            local.get 0
            i32.const 0
            i32.const 1
            i32.const 2
            local.get 19
            local.get 20
            f32.sub
            local.get 21
            local.get 18
            f32.sub
            f32.mul
            local.get 18
            local.get 22
            f32.sub
            local.get 23
            local.get 19
            f32.sub
            f32.mul
            f32.sub
            local.tee 18
            f32.const 0x0p+0 (;=0;)
            f32.lt
            select
            local.get 18
            f32.const 0x0p+0 (;=0;)
            f32.gt
            select
            i32.store offset=44
            local.get 0
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 1
        local.get 2
        call $fn_3590
        br 1 (;@1;)
      end
      local.get 3
      local.get 18
      f64.promote_f32
      f64.const -0x1.0cp-1 (;=-0.523438;)
      f64.add
      f64.ceil
      local.tee 15
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      local.get 15
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      f64.lt
      select
      local.tee 15
      f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
      local.get 15
      f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
      f64.gt
      select
      i32.trunc_sat_f64_s
      local.tee 7
      i32.store offset=1212
      local.get 3
      local.get 19
      f64.promote_f32
      f64.const 0x1.0cp-1 (;=0.523438;)
      f64.add
      f64.floor
      local.tee 15
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      local.get 15
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      f64.lt
      select
      local.tee 15
      f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
      local.get 15
      f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
      f64.gt
      select
      i32.trunc_sat_f64_s
      local.tee 4
      i32.store offset=1220
      local.get 3
      local.get 20
      f64.promote_f32
      f64.const -0x1.0cp-1 (;=-0.523438;)
      f64.add
      f64.ceil
      local.tee 15
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      local.get 15
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      f64.lt
      select
      local.tee 15
      f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
      local.get 15
      f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
      f64.gt
      select
      i32.trunc_sat_f64_s
      local.tee 5
      i32.store offset=1216
      local.get 3
      local.get 21
      f64.promote_f32
      f64.const 0x1.0cp-1 (;=0.523438;)
      f64.add
      f64.floor
      local.tee 15
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      local.get 15
      f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
      f64.lt
      select
      local.tee 15
      f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
      local.get 15
      f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
      f64.gt
      select
      i32.trunc_sat_f64_s
      local.tee 6
      i32.store offset=1224
      local.get 4
      i64.extend_i32_s
      local.get 7
      i64.extend_i32_s
      i64.sub
      local.tee 16
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 6
      i64.extend_i32_s
      local.get 5
      i64.extend_i32_s
      i64.sub
      local.tee 17
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 16
      local.get 17
      i64.or
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=40
      local.set 7
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=88 align=8
      local.get 3
      i32.const 88
      i32.add
      local.tee 4
      local.get 3
      i32.const 1212
      i32.add
      local.get 1
      i32.const 0
      i32.const 20
      local.get 7
      select
      i32.add
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      call $fn_1245
      local.set 10
      local.get 1
      i32.load8_u offset=40
      i32.eqz
      if  ;; label = @2
        local.get 10
        local.get 1
        local.get 2
        call $fn_1243
        local.get 10
        i32.load offset=1116
        local.set 2
        local.get 10
        i32.load offset=1112
        local.set 1
      end
      local.get 3
      i64.const 0
      i64.store offset=32 align=4
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=44 align=4
      local.get 3
      i64.const 0
      i64.store offset=64 align=4
      local.get 3
      i64.const 0
      i64.store offset=80 align=4
      local.get 3
      i32.const 913628
      i32.store offset=28
      local.get 3
      i32.const 913688
      i32.store offset=60
      local.get 3
      i32.const 60
      i32.add
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 1
            i32.store offset=84
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=1264 align=8
            local.get 3
            i32.const 1264
            i32.add
            local.get 1
            local.get 3
            i32.const 1212
            i32.add
            call $fn_248
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=16
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load offset=84
              local.tee 1
              i32.load
              local.set 4
              block  ;; label = @6
                local.get 3
                i32.load offset=1220
                local.tee 5
                i64.extend_i32_s
                local.get 3
                i32.load offset=1212
                local.tee 6
                i64.extend_i32_s
                i64.sub
                local.tee 16
                i64.const 0
                i64.le_s
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=1224
                local.tee 8
                i64.extend_i32_s
                local.get 3
                i32.load offset=1216
                local.tee 9
                i64.extend_i32_s
                i64.sub
                local.tee 17
                i64.const 0
                i64.le_s
                br_if 0 (;@6;)
                local.get 16
                local.get 17
                i64.or
                i64.const 2147483647
                i64.gt_u
                br_if 0 (;@6;)
                local.get 8
                local.get 1
                i32.load offset=12
                local.tee 11
                i32.gt_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=8
                local.tee 8
                local.get 5
                i32.lt_s
                br_if 0 (;@6;)
                local.get 9
                local.get 1
                i32.load offset=4
                local.tee 12
                i32.lt_s
                br_if 0 (;@6;)
                local.get 4
                local.get 6
                i32.gt_s
                br_if 0 (;@6;)
                local.get 8
                i64.extend_i32_s
                local.get 4
                i64.extend_i32_s
                i64.sub
                local.tee 16
                i64.const 0
                i64.le_s
                br_if 0 (;@6;)
                local.get 11
                i64.extend_i32_s
                local.get 12
                i64.extend_i32_s
                i64.sub
                local.tee 17
                i64.const 0
                i64.le_s
                br_if 0 (;@6;)
                local.get 16
                local.get 17
                i64.or
                i64.const 2147483647
                i64.gt_u
                br_if 0 (;@6;)
                local.get 3
                i32.const 0
                i32.store offset=84
                local.get 3
                local.get 2
                i32.store offset=80
                br 4 (;@2;)
              end
              local.get 4
              local.get 6
              i32.le_s
              if  ;; label = @6
                local.get 1
                i32.load offset=8
                local.get 5
                i32.ge_s
                br_if 2 (;@4;)
              end
              local.get 3
              local.get 2
              i32.store offset=40
              local.get 3
              local.get 1
              v128.load align=4
              v128.store offset=44 align=4
              local.get 3
              local.get 3
              i32.const 28
              i32.add
              local.tee 2
              i32.store offset=80
              br 3 (;@2;)
            end
            local.get 3
            local.get 1
            i32.store offset=76
            local.get 3
            local.get 2
            i32.store offset=72
            local.get 7
            local.set 2
          end
          local.get 3
          local.get 2
          i32.store offset=80
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=80
        local.set 2
      end
      local.get 2
      if  ;; label = @2
        local.get 3
        i32.load offset=84
        local.set 6
        local.get 3
        i32.const 1212
        i32.add
        local.set 8
        global.get 0
        i32.const 176
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        i32.const 913924
        i32.store offset=144
        local.get 1
        i32.const 913924
        i32.store offset=112
        local.get 1
        i32.const 913924
        i32.store offset=80
        local.get 1
        i32.const 80
        i32.add
        local.tee 5
        local.tee 4
        local.get 0
        local.get 0
        i32.const 8
        i32.add
        local.tee 9
        local.get 6
        call $fn_3605
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 112
          i32.add
          local.set 4
          local.get 1
          local.get 5
          i32.store offset=68
          local.get 1
          i32.const 72
          i32.add
        else
          local.get 1
          i32.const 68
          i32.add
        end
        local.set 5
        local.get 4
        local.get 9
        local.get 0
        i32.const 16
        i32.add
        local.tee 9
        local.get 6
        call $fn_3605
        if  ;; label = @3
          local.get 5
          local.get 4
          i32.store
          local.get 5
          i32.const 4
          i32.add
          local.set 5
          local.get 4
          i32.const 32
          i32.add
          local.set 4
        end
        local.get 4
        local.get 9
        local.get 0
        local.get 6
        call $fn_3605
        if (result i32)  ;; label = @3
          local.get 5
          local.get 4
          i32.store
          local.get 5
          i32.const 4
          i32.add
        else
          local.get 5
        end
        local.get 1
        i32.const 68
        i32.add
        local.tee 5
        i32.sub
        local.tee 9
        i32.const 2
        i32.shr_s
        local.tee 0
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 1
          i32.const 913924
          i32.store offset=36
          local.get 1
          i32.const 913924
          i32.store offset=4
          i32.const 1
          local.set 4
          i32.const 64
          local.get 0
          i32.const 2
          i32.sub
          i32.clz
          i32.const 1
          i32.shl
          i32.sub
          local.get 5
          local.get 0
          i32.const 1138
          call $fn_3592
          local.get 0
          i32.const 1
          i32.sub
          local.tee 0
          i32.const 1
          i32.and
          local.get 9
          i32.const 8
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.const -2
            i32.and
            local.set 12
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 1
              i32.const 68
              i32.add
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              local.tee 0
              i32.const 4
              i32.sub
              local.tee 13
              i32.load
              local.get 0
              i32.load
              local.tee 14
              i32.store offset=4
              local.get 14
              local.get 13
              i32.load
              i32.store offset=8
              local.get 0
              i32.load
              local.get 0
              i32.load offset=4
              local.tee 13
              i32.store offset=4
              local.get 13
              local.get 0
              i32.load
              i32.store offset=8
              local.get 4
              i32.const 2
              i32.add
              local.set 4
              local.get 5
              i32.const 2
              i32.add
              local.tee 5
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
          end
          if  ;; label = @4
            local.get 1
            i32.const 68
            i32.add
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.tee 0
            i32.const 4
            i32.sub
            local.tee 4
            i32.load
            local.get 0
            i32.load
            local.tee 0
            i32.store offset=4
            local.get 0
            local.get 4
            i32.load
            i32.store offset=8
          end
          local.get 1
          i32.const -2147483647
          i32.store offset=56
          local.get 1
          local.get 1
          i32.load offset=68
          local.tee 4
          i32.store offset=40
          local.get 1
          i64.const -9223372032559808512
          i64.store offset=44 align=4
          local.get 1
          local.get 9
          i32.add
          i32.const -64
          i32.sub
          i32.load
          local.set 0
          local.get 4
          local.get 1
          i32.const 36
          i32.add
          i32.store offset=8
          local.get 1
          i32.const 2147483647
          i32.store offset=24
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 0
          i32.store offset=12
          local.get 0
          local.get 1
          i32.const 4
          i32.add
          i32.store offset=4
          local.get 8
          i32.load offset=12
          local.set 0
          block  ;; label = @4
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.load offset=4
              local.set 5
              br 1 (;@4;)
            end
            local.get 8
            i32.load offset=4
            local.tee 5
            local.get 6
            i32.load offset=4
            local.tee 8
            local.get 5
            local.get 8
            i32.gt_s
            select
            local.set 5
            local.get 0
            local.get 6
            i32.load offset=12
            local.tee 6
            local.get 0
            local.get 6
            i32.lt_s
            select
            local.set 0
          end
          local.get 4
          local.get 2
          local.get 5
          local.get 0
          call $fn_5840
        end
        local.get 1
        i32.const 176
        i32.add
        global.set 0
      end
      local.get 7
      call $fn_410
      drop
      local.get 3
      i32.const 28
      i32.add
      call $fn_410
      drop
      local.get 10
      i32.const 24
      i32.add
      call $fn_654
      drop
      local.get 10
      call $via_picture_recorder_finish_368
    end
    local.get 3
    i32.const 1280
    i32.add
    global.set 0)
  ;; Function 3592
  ;; Public source: void SkTIntroSort<SkEdge*, bool (SkEdge const*, SkEdge const*)>(int, SkEdge**, int, bool  const(&)(SkEdge const*, SkEdge const*)) | src/core/SkScan_Path.cpp | match: exact
  (func $fn_3592 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 2
    i32.const 32
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 3
          call $fn_3599
          return
        end
        local.get 1
        local.get 2
        i32.const 1
        i32.shl
        i32.const 2
        i32.sub
        i32.const -4
        i32.and
        i32.add
        local.tee 4
        i32.load
        local.set 7
        local.get 4
        local.get 1
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        i32.store
        local.get 6
        local.get 7
        i32.store
        local.get 1
        local.tee 5
        local.set 4
        loop  ;; label = @3
          local.get 4
          i32.load
          local.get 7
          local.get 3
          call_indirect (type 3)
          if  ;; label = @4
            local.get 4
            i32.load
            local.set 8
            local.get 4
            local.get 5
            i32.load
            i32.store
            local.get 5
            local.get 8
            i32.store
            local.get 5
            i32.const 4
            i32.add
            local.set 5
          end
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 6
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 5
        i32.load
        local.set 4
        local.get 5
        local.get 6
        i32.load
        i32.store
        local.get 6
        local.get 4
        i32.store
        local.get 0
        i32.const 1
        i32.sub
        local.tee 0
        local.get 1
        local.get 5
        local.get 1
        i32.sub
        i32.const 2
        i32.shr_s
        local.tee 4
        local.get 3
        call $fn_3592
        local.get 1
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        local.set 1
        local.get 2
        local.get 4
        i32.sub
        local.tee 2
        i32.const 33
        i32.ge_s
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      local.set 6
      local.get 1
      i32.const 4
      i32.add
      local.set 5
      local.get 1
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.load offset=4
        local.get 4
        i32.load
        local.get 3
        call_indirect (type 3)
        if  ;; label = @3
          local.get 4
          i32.load offset=4
          local.set 2
          local.get 5
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 4
              i32.const 4
              i32.sub
              local.tee 0
              i32.load
              i32.store
              local.get 0
              local.get 1
              i32.le_u
              br_if 0 (;@5;)
              local.get 4
              i32.const 8
              i32.sub
              local.set 7
              local.get 0
              local.set 4
              local.get 2
              local.get 7
              i32.load
              local.get 3
              call_indirect (type 3)
              br_if 1 (;@4;)
            end
          end
          local.get 0
          local.get 2
          i32.store
        end
        local.get 5
        local.tee 4
        i32.const 4
        i32.add
        local.tee 5
        local.get 6
        i32.le_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 3593
  ;; Public source: SkRasterClip::op(SkPath const&, SkMatrix const&, SkClipOp, bool) | src/core/SkRasterClip.cpp | match: close
  (func $fn_3593 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 5
    i32.const 56
    i32.add
    local.get 1
    local.get 2
    call $fn_652
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=42
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=40
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const 20
                i32.add
                local.tee 1
                local.get 0
                call $fn_2125
                local.get 0
                i32.const 0
                i32.store8 offset=40
                local.get 0
                local.get 0
                i32.load offset=36
                i32.eqz
                i32.store8 offset=41
                local.get 0
                local.get 1
                call $fn_792
                i32.store8 offset=42
                local.get 0
                i32.load8_u offset=40
                i32.const 1
                i32.and
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              local.get 1
              i32.const 1
              i32.and
              i32.eqz
              br_if 2 (;@3;)
            end
            local.get 0
            local.get 5
            i32.const 56
            i32.add
            local.get 5
            i32.const 8
            i32.add
            local.get 0
            call $fn_1126
            local.tee 1
            call $fn_1564
            drop
            local.get 1
            call $via_picture_recorder_finish_368
            br 2 (;@2;)
          end
          local.get 5
          i32.const 56
          i32.add
          local.set 6
          local.get 0
          i32.const 0
          i32.const 20
          local.get 0
          i32.load8_u offset=40
          select
          i32.add
          local.set 7
          global.get 0
          i32.const 32
          i32.sub
          local.tee 8
          global.set 0
          local.get 5
          i32.const 8
          i32.add
          local.tee 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 2
          i32.const -1
          i32.store offset=16
          local.get 2
          i32.const 20
          i32.add
          local.tee 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 1
          i32.const 0
          i32.store offset=16
          local.get 2
          i32.const 0
          i32.store offset=44
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.store8 offset=40
              local.get 1
              local.get 6
              local.get 7
              i32.const 1
              call $fn_2667
              br 1 (;@4;)
            end
            local.get 2
            i32.const 1
            i32.store8 offset=40
            local.get 2
            local.get 6
            local.get 8
            i32.const 12
            i32.add
            local.get 7
            call $fn_1126
            local.tee 4
            call $fn_1564
            drop
            local.get 4
            call $via_picture_recorder_finish_368
          end
          local.get 2
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.const -1
          i32.eq
          local.get 2
          i32.load offset=36
          i32.eqz
          local.get 2
          i32.load8_u offset=40
          local.tee 6
          select
          i32.store8 offset=41
          local.get 2
          local.get 6
          i32.const 1
          i32.eq
          if (result i32)  ;; label = @4
            local.get 4
            i32.eqz
          else
            local.get 1
            call $fn_792
          end
          i32.store8 offset=42
          local.get 8
          i32.const 32
          i32.add
          global.set 0
          local.get 2
          local.set 1
          global.get 0
          i32.const 32
          i32.sub
          local.tee 4
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=40
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load8_u offset=40
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              local.get 3
              local.get 0
              call $fn_1368
              drop
              br 1 (;@4;)
            end
            local.get 4
            i32.const 12
            i32.add
            local.tee 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 2
            i32.const 0
            i32.store offset=16
            local.get 0
            i32.load8_u offset=40
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 20
              i32.add
              local.tee 6
              local.get 0
              call $fn_2125
              local.get 0
              i32.const 0
              i32.store8 offset=40
              local.get 0
              local.get 0
              i32.load offset=36
              i32.eqz
              i32.store8 offset=41
              local.get 0
              local.get 6
              call $fn_792
              i32.store8 offset=42
            end
            local.get 0
            i32.const 20
            i32.add
            block (result i32)  ;; label = @5
              local.get 1
              i32.load8_u offset=40
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 1
                call $fn_2125
                local.get 2
                br 1 (;@5;)
              end
              local.get 1
              i32.const 20
              i32.add
            end
            local.get 3
            call $fn_2666
            local.get 2
            call $fn_2668
          end
          local.get 0
          local.get 0
          i32.load offset=16
          i32.const -1
          i32.eq
          local.get 0
          i32.load offset=36
          local.tee 3
          i32.eqz
          local.get 0
          i32.load8_u offset=40
          local.tee 2
          select
          i32.store8 offset=41
          local.get 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  br_if 0 (;@7;)
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 20
                  i32.add
                  local.tee 2
                  call $fn_792
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load8_u offset=40
                    i32.const 1
                    i32.and
                    br_if 2 (;@6;)
                    br 3 (;@5;)
                  end
                  local.get 0
                  local.get 2
                  call $fn_723
                  drop
                  local.get 2
                  call $fn_1137
                  local.get 0
                  i32.const 1
                  i32.store8 offset=40
                  br 1 (;@6;)
                end
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=16
              i32.eqz
              br 1 (;@4;)
            end
            local.get 0
            i32.const 20
            i32.add
            call $fn_792
          end
          i32.store8 offset=42
          local.get 0
          i32.load8_u offset=41
          drop
          local.get 4
          i32.const 32
          i32.add
          global.set 0
          block  ;; label = @4
            local.get 1
            i32.load offset=44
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
          local.get 1
          i32.const 20
          i32.add
          call $fn_2668
          local.get 1
          call $via_picture_recorder_finish_368
          br 2 (;@1;)
        end
        local.get 0
        i32.const 20
        i32.add
        local.tee 1
        local.get 5
        i32.const 56
        i32.add
        local.get 1
        local.get 4
        call $fn_2667
      end
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const -1
      i32.eq
      local.get 0
      i32.load offset=36
      local.tee 2
      i32.eqz
      local.get 0
      i32.load8_u offset=40
      local.tee 1
      select
      i32.store8 offset=41
      local.get 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              br_if 0 (;@5;)
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const 20
              i32.add
              local.tee 1
              call $fn_792
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load8_u offset=40
                i32.const 1
                i32.and
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              local.get 0
              local.get 1
              call $fn_723
              drop
              local.get 1
              call $fn_1137
              local.get 0
              i32.const 1
              i32.store8 offset=40
              br 1 (;@4;)
            end
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=16
          i32.eqz
          br 1 (;@2;)
        end
        local.get 0
        i32.const 20
        i32.add
        call $fn_792
      end
      i32.store8 offset=42
      local.get 0
      i32.load8_u offset=41
      drop
    end
    local.get 5
    i32.const 56
    i32.add
    call $fn_217
    drop
    local.get 5
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3594
  ;; Public source: SkPathPriv::DeduceRRectFromContour(SkRect const&, SkSpan<SkPoint const, 4294967295ul>, SkSpan<SkPathVerb const, 4294967295ul>) | src/core/SkPathPriv.cpp | match: exact
  (func $fn_3594 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load
          local.tee 6
          local.get 1
          f32.load offset=8
          f32.lt
          if  ;; label = @4
            local.get 1
            f32.load offset=4
            local.tee 7
            local.get 1
            f32.load offset=12
            f32.lt
            br_if 1 (;@3;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 0
          i32.store offset=48
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          br 1 (;@2;)
        end
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 10
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store
        local.get 3
        i32.load offset=4
        local.tee 11
        if  ;; label = @3
          local.get 3
          i32.load
          local.tee 3
          local.get 11
          i32.add
          local.set 16
          local.get 2
          i32.load
          local.set 11
          local.get 2
          i32.load offset=4
          local.set 13
          i32.const 0
          local.set 2
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load8_u
                  br_table 0 (;@7;) 0 (;@7;) 2 (;@5;) 1 (;@6;) 2 (;@5;)
                end
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              local.get 2
              local.get 13
              i32.ge_u
              br_if 4 (;@1;)
              local.get 2
              i32.const 1
              i32.sub
              local.tee 12
              local.get 13
              i32.ge_u
              br_if 4 (;@1;)
              local.get 2
              i32.const 1
              i32.add
              local.tee 14
              local.get 13
              i32.ge_u
              br_if 4 (;@1;)
              local.get 11
              local.get 14
              i32.const 3
              i32.shl
              i32.add
              local.tee 14
              f32.load
              local.set 8
              local.get 10
              i32.const 0
              i32.const 3
              local.get 11
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 15
              f32.load offset=4
              local.tee 4
              local.get 7
              f32.eq
              local.tee 17
              select
              i32.const 1
              i32.const 2
              local.get 17
              select
              local.get 15
              f32.load
              local.tee 5
              local.get 6
              f32.eq
              select
              i32.const 3
              i32.shl
              i32.add
              local.tee 15
              local.get 14
              f32.load offset=4
              local.get 4
              f32.sub
              local.tee 9
              local.get 4
              local.get 11
              local.get 12
              i32.const 3
              i32.shl
              i32.add
              local.tee 12
              f32.load offset=4
              f32.sub
              local.tee 4
              local.get 9
              local.get 4
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 5
              local.get 12
              f32.load
              f32.sub
              local.tee 4
              f32.const 0x0p+0 (;=0;)
              f32.ne
              local.tee 12
              select
              f32.abs
              f32.store offset=4
              local.get 15
              local.get 4
              local.get 8
              local.get 5
              f32.sub
              local.get 12
              select
              f32.abs
              f32.store
              local.get 2
              i32.const 2
              i32.add
              local.set 2
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 16
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 0
        i32.store offset=48
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=4
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 0
        local.get 1
        local.get 10
        call $fn_982
      end
      local.get 10
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3595
  ;; Public source: SkPathPriv::TransformDirAndStart(SkMatrix const&, bool, SkPathDirection, unsigned int) | src/core/SkPathPriv.cpp | match: exact
  (func $fn_3595 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32)
    local.get 1
    i32.load offset=36
    local.tee 5
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 1
      local.get 1
      call $fn_252
      local.tee 5
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 5
      i32.const 15
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.shr_u
      local.set 6
      local.get 4
      i32.const 1
      i32.and
      local.set 7
      block (result i32)  ;; label = @2
        local.get 1
        f32.load
        local.tee 9
        f32.const 0x0p+0 (;=0;)
        f32.ne
        if  ;; label = @3
          local.get 1
          f32.load offset=16
          local.set 8
          local.get 9
          f32.const 0x0p+0 (;=0;)
          f32.gt
          if  ;; label = @4
            local.get 8
            f32.const 0x0p+0 (;=0;)
            f32.gt
            local.set 5
            i32.const 0
            local.set 4
            i32.const 0
            br 2 (;@2;)
          end
          local.get 8
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          local.set 5
          i32.const 2
          local.set 4
          i32.const 0
          br 1 (;@2;)
        end
        local.get 1
        f32.load offset=12
        local.set 8
        local.get 1
        f32.load offset=4
        f32.const 0x0p+0 (;=0;)
        f32.gt
        if  ;; label = @3
          local.get 8
          f32.const 0x0p+0 (;=0;)
          f32.gt
          local.set 5
          i32.const 0
          local.set 4
          i32.const 1
          br 1 (;@2;)
        end
        local.get 8
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        local.set 5
        i32.const 2
        local.set 4
        i32.const 1
      end
      local.tee 1
      local.get 5
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.eq
        local.set 3
        local.get 6
        local.get 1
        local.get 4
        i32.or
        i32.sub
        i32.const 3
        i32.and
        local.set 4
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.const 1
        i32.shl
        local.get 7
        i32.or
        local.set 4
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.ne
      local.set 3
      local.get 1
      local.get 4
      i32.or
      i32.const 2
      i32.xor
      local.get 6
      i32.sub
      i32.const 3
      i32.and
      local.set 4
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.shl
      local.get 7
      i32.or
      i32.const 1
      i32.xor
      local.set 4
    end
    local.get 0
    local.get 4
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store8)
  ;; Function 3596
  ;; Public source: SkAAClip::setRect(SkIRect const&) | src/core/SkAAClip.cpp | match: likely
  (func $fn_3596 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 1
    i64.load32_s offset=8
    local.get 1
    i64.load32_s
    i64.sub
    local.tee 8
    i64.const 0
    i64.gt_s
    local.get 1
    i64.load32_s offset=12
    local.get 1
    i64.load32_s offset=4
    i64.sub
    local.tee 9
    i64.const 0
    i64.gt_s
    i32.and
    local.get 8
    local.get 9
    i64.or
    i64.const 2147483648
    i64.lt_u
    i32.and
    local.tee 5
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.atomic.rmw.sub
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        call $free_if_nonzero_208
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 5
      return
    end
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 1
    i32.load offset=8
    local.tee 2
    local.get 1
    i32.load
    local.tee 6
    i32.sub
    local.tee 4
    i32.const 0
    i32.le_s
    local.tee 7
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 6
      i32.const -1
      i32.xor
      i32.add
      i32.const 255
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 2
      i32.add
      local.set 3
    end
    local.get 3
    i32.const 20
    i32.add
    i32.const 2
    call $fn_313
    local.tee 2
    i32.const 1
    i32.atomic.store
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.load offset=12
    local.set 3
    local.get 1
    i32.load offset=4
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=16
    local.get 2
    local.get 3
    local.get 1
    i32.const -1
    i32.xor
    i32.add
    i32.store offset=12
    local.get 7
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 20
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 1
        i32.const 255
        i32.store8 offset=1
        local.get 1
        i32.const 255
        local.get 4
        local.get 4
        i32.const 255
        i32.ge_u
        select
        local.tee 3
        i32.store8
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 4
        local.get 3
        i32.sub
        local.tee 4
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 2
    i32.store offset=16
    local.get 5)
  ;; Function 3597
  ;; Public source: SkScan::AntiFillPath(SkPathRaw const&, SkRegion const&, SkBlitter*, bool) | src/core/SkScan_AntiPath.cpp | match: close
  (func $fn_3597 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=40
      local.get 0
      f32.load offset=24
      local.set 19
      local.get 0
      f32.load offset=28
      local.set 20
      local.get 0
      f32.load offset=32
      local.set 21
      local.get 4
      local.get 0
      f32.load offset=36
      f32.ceil
      local.tee 22
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 22
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 22
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 22
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=108
      local.get 4
      local.get 21
      f32.ceil
      local.tee 21
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 21
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 21
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 21
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=104
      local.get 4
      local.get 20
      f32.floor
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=100
      local.get 4
      local.get 19
      f32.floor
      local.tee 19
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 19
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 19
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 19
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=96
      local.get 4
      v128.const i32x4 0xe0000001 0xe0000001 0x1fffffff 0x1fffffff
      v128.store
      local.get 4
      i32.const 96
      i32.add
      local.tee 9
      local.get 9
      local.get 4
      call $fn_248
      drop
      i32.const 2
      i32.and
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i64.load32_s offset=104
          local.get 4
          i64.load32_s offset=96
          i64.sub
          local.tee 17
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 4
          i64.load32_s offset=108
          local.get 4
          i64.load32_s offset=100
          i64.sub
          local.tee 18
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 17
          local.get 18
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 8
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 1
        call $fn_3609
        br 1 (;@1;)
      end
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=80 align=8
      block  ;; label = @2
        local.get 8
        if  ;; label = @3
          local.get 4
          local.get 1
          v128.load align=4
          v128.store offset=80 align=8
          br 1 (;@2;)
        end
        local.get 4
        i32.const 80
        i32.add
        local.get 4
        i32.const 96
        i32.add
        local.get 1
        call $fn_248
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 4
      i32.load offset=92
      i32.const -8192
      i32.sub
      local.get 4
      i32.load offset=88
      i32.const -8192
      i32.sub
      local.get 4
      i32.load offset=84
      i32.const -8192
      i32.sub
      local.get 4
      i32.load offset=80
      i32.const -8192
      i32.sub
      i32.or
      i32.or
      i32.or
      i32.const 16384
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_2123
        br 1 (;@1;)
      end
      local.get 4
      i32.const 60
      i32.add
      local.tee 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 5
      i32.const -1
      i32.store offset=16
      local.get 5
      local.set 9
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 32767
        i32.le_s
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          i32.const 32768
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00007fff 0x00007fff
        v128.store
        local.get 9
        local.get 1
        local.get 4
        i32.const 1
        call $fn_2059
        local.get 9
        local.set 1
      end
      local.get 2
      local.set 5
      local.get 4
      i32.const 96
      i32.add
      local.set 6
      global.get 0
      i32.const 16
      i32.sub
      local.tee 10
      global.set 0
      local.get 4
      i64.const 0
      i64.store offset=4 align=4
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 4
      i64.const 0
      i64.store offset=36 align=4
      local.get 4
      i64.const 0
      i64.store offset=52 align=4
      local.get 4
      i32.const 913628
      i32.store
      local.get 4
      i32.const 913688
      i32.store offset=32
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 1
          i32.store offset=56
          local.get 10
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=8
          local.get 10
          local.get 1
          local.get 6
          call $fn_248
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=16
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.load offset=56
            local.tee 7
            i32.load
            local.set 11
            block  ;; label = @5
              local.get 6
              i32.load offset=8
              local.tee 12
              i64.extend_i32_s
              local.get 6
              i32.load
              local.tee 14
              i64.extend_i32_s
              i64.sub
              local.tee 17
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=12
              local.tee 13
              i64.extend_i32_s
              local.get 6
              i32.load offset=4
              local.tee 6
              i64.extend_i32_s
              i64.sub
              local.tee 18
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 17
              local.get 18
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 0 (;@5;)
              local.get 13
              local.get 7
              i32.load offset=12
              local.tee 15
              i32.gt_s
              br_if 0 (;@5;)
              local.get 7
              i32.load offset=8
              local.tee 13
              local.get 12
              i32.lt_s
              br_if 0 (;@5;)
              local.get 6
              local.get 7
              i32.load offset=4
              local.tee 16
              i32.lt_s
              br_if 0 (;@5;)
              local.get 11
              local.get 14
              i32.gt_s
              br_if 0 (;@5;)
              local.get 13
              i64.extend_i32_s
              local.get 11
              i64.extend_i32_s
              i64.sub
              local.tee 17
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 15
              i64.extend_i32_s
              local.get 16
              i64.extend_i32_s
              i64.sub
              local.tee 18
              i64.const 0
              i64.le_s
              br_if 0 (;@5;)
              local.get 17
              local.get 18
              i64.or
              i64.const 2147483647
              i64.gt_u
              br_if 0 (;@5;)
              local.get 4
              i32.const 0
              i32.store offset=56
              br 2 (;@3;)
            end
            local.get 11
            local.get 14
            i32.le_s
            if  ;; label = @5
              local.get 7
              i32.load offset=8
              local.get 12
              i32.ge_s
              br_if 2 (;@3;)
            end
            local.get 4
            local.get 5
            i32.store offset=12
            local.get 4
            local.get 7
            v128.load align=4
            v128.store offset=16 align=4
            local.get 4
            local.set 5
            br 1 (;@3;)
          end
          local.get 4
          local.get 1
          i32.store offset=48
          local.get 4
          local.get 5
          i32.store offset=44
          local.get 4
          i32.const 32
          i32.add
          local.set 5
        end
        local.get 4
        local.get 5
        i32.store offset=52
      end
      local.get 10
      i32.const 16
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 4
        local.tee 6
        i32.load offset=52
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          local.get 1
          call $fn_3609
          br 1 (;@2;)
        end
        local.get 8
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 2
          local.get 1
          i32.load
          local.tee 8
          i32.store
          local.get 2
          local.get 1
          i32.load offset=8
          local.tee 10
          i32.store offset=8
          local.get 2
          local.get 1
          i32.load offset=4
          local.tee 11
          i32.store offset=4
          local.get 2
          local.get 4
          i32.const 96
          i32.add
          local.tee 7
          i32.load offset=4
          local.tee 12
          i32.store offset=12
          block  ;; label = @4
            local.get 10
            i64.extend_i32_s
            local.get 8
            i64.extend_i32_s
            i64.sub
            local.tee 17
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 12
            i64.extend_i32_s
            local.get 11
            i64.extend_i32_s
            i64.sub
            local.tee 18
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 17
            local.get 18
            i64.or
            i64.const 2147483647
            i64.gt_u
            br_if 0 (;@4;)
            local.get 5
            local.get 2
            local.get 1
            call $fn_2671
          end
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          local.get 0
          local.get 5
          local.get 7
          local.get 1
          local.get 3
          call $fn_5853
          global.get 0
          i32.const 16
          i32.sub
          local.tee 0
          global.set 0
          local.get 0
          local.get 1
          i32.load
          local.tee 2
          i32.store
          local.get 0
          local.get 1
          i32.load offset=8
          local.tee 3
          i32.store offset=8
          local.get 0
          local.get 7
          i32.load offset=12
          local.tee 7
          i32.store offset=4
          local.get 0
          local.get 1
          i32.load offset=12
          local.tee 8
          i32.store offset=12
          block  ;; label = @4
            local.get 3
            i64.extend_i32_s
            local.get 2
            i64.extend_i32_s
            i64.sub
            local.tee 17
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 8
            i64.extend_i32_s
            local.get 7
            i64.extend_i32_s
            i64.sub
            local.tee 18
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 17
            local.get 18
            i64.or
            i64.const 2147483647
            i64.gt_u
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            local.get 1
            call $fn_2671
          end
          local.get 0
          i32.const 16
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        local.get 4
        i32.const 96
        i32.add
        local.get 1
        local.get 3
        call $fn_5853
      end
      local.get 6
      i32.const 32
      i32.add
      call $fn_410
      drop
      local.get 6
      call $fn_410
      drop
      local.get 9
      call $via_picture_recorder_finish_368
    end
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 3598
  ;; Public source: blit_aaa_trapezoid_row(AdditiveBlitter*, int, int, int, int, int, int, int, unsigned char, unsigned char*, bool) | src/core/SkScan_AAAPath.cpp | match: close
  (func $fn_3598 (type 51) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128 v128)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 21
    global.set 0
    block  ;; label = @1
      local.get 5
      i32.const 65535
      i32.add
      i32.const 16
      i32.shr_s
      local.tee 19
      local.get 2
      i32.const 16
      i32.shr_s
      local.tee 16
      i32.sub
      local.tee 13
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 8
        i32.const 255
        i32.ne
        local.get 10
        i32.or
        local.set 6
        local.get 3
        local.get 2
        local.get 4
        i32.add
        i32.sub
        local.get 5
        i32.add
        i32.const 2
        i32.div_s
        i32.const 8
        i32.shr_u
        local.set 2
        local.get 9
        if  ;; label = @3
          local.get 9
          local.get 16
          i32.add
          local.set 0
          local.get 6
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.store8
            br 3 (;@1;)
          end
          local.get 0
          i32.const 255
          local.get 0
          i32.load8_u
          local.get 2
          i32.const 255
          i32.and
          local.get 8
          i32.mul
          i32.const 8
          i32.shr_u
          i32.add
          local.tee 0
          local.get 0
          i32.const 255
          i32.ge_u
          select
          i32.store8
          br 2 (;@1;)
        end
        local.get 6
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          local.get 0
          i32.load
          i32.load offset=52
          call_indirect (type 3)
          local.tee 0
          local.get 16
          local.get 1
          i32.const 1
          local.get 2
          i32.const 255
          i32.and
          local.get 0
          i32.load
          i32.load offset=16
          call_indirect (type 9)
          br 2 (;@1;)
        end
        local.get 0
        local.get 16
        local.get 1
        local.get 2
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 0
        i32.load
        i32.load offset=60
        call_indirect (type 6)
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 13
          i32.const 32
          i32.ge_s
          if  ;; label = @4
            local.get 13
            i32.const 2
            i32.shl
            i32.const 4
            i32.add
            call $allocate_or_abort_207
            local.tee 12
            local.get 13
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.add
            local.set 18
            local.get 12
            local.get 13
            i32.add
            local.tee 20
            i32.const 1
            i32.add
            local.set 17
            br 1 (;@3;)
          end
          local.get 13
          local.get 21
          i32.add
          local.tee 20
          i32.const 1
          i32.add
          local.set 17
          local.get 21
          local.get 13
          i32.const 1
          i32.shl
          i32.add
          i32.const 2
          i32.add
          local.set 18
          local.get 21
          local.set 12
          local.get 13
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 12
              local.get 18
              local.get 13
              i32.const 1
              i32.shl
              i32.add
              i32.lt_u
              local.get 12
              local.get 13
              i32.add
              local.get 18
              i32.gt_u
              i32.and
              br_if 0 (;@5;)
              local.get 13
              i32.const -8
              i32.and
              local.set 14
              local.get 8
              i8x16.splat
              local.set 27
              loop  ;; label = @6
                local.get 18
                local.get 11
                i32.const 1
                i32.shl
                i32.add
                v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
                v128.store align=2
                local.get 11
                local.get 12
                i32.add
                local.get 27
                v128.store64_lane align=1 0
                local.get 11
                i32.const 8
                i32.add
                local.tee 11
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 13
              local.get 14
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 14
            local.set 11
            local.get 13
            i32.const 3
            i32.and
            local.tee 22
            if  ;; label = @5
              loop  ;; label = @6
                local.get 18
                local.get 11
                i32.const 1
                i32.shl
                i32.add
                i32.const 1
                i32.store16
                local.get 11
                local.get 12
                i32.add
                local.get 8
                i32.store8
                local.get 11
                i32.const 1
                i32.add
                local.set 11
                local.get 15
                i32.const 1
                i32.add
                local.tee 15
                local.get 22
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 14
            local.get 19
            i32.sub
            local.get 16
            i32.add
            i32.const -3
            i32.lt_u
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 22
          br 1 (;@2;)
        end
        loop  ;; label = @3
          i32.const 1
          local.set 22
          local.get 18
          local.get 11
          i32.const 1
          i32.shl
          i32.add
          i32.const 1
          i32.store16
          local.get 11
          local.get 12
          i32.add
          local.get 8
          i32.store8
          local.get 18
          local.get 11
          i32.const 1
          i32.add
          local.tee 14
          i32.const 1
          i32.shl
          i32.add
          i32.const 1
          i32.store16
          local.get 12
          local.get 14
          i32.add
          local.get 8
          i32.store8
          local.get 18
          local.get 11
          i32.const 2
          i32.add
          local.tee 14
          i32.const 1
          i32.shl
          i32.add
          i32.const 1
          i32.store16
          local.get 12
          local.get 14
          i32.add
          local.get 8
          i32.store8
          local.get 18
          local.get 11
          i32.const 3
          i32.add
          local.tee 14
          i32.const 1
          i32.shl
          i32.add
          i32.const 1
          i32.store16
          local.get 12
          local.get 14
          i32.add
          local.get 8
          i32.store8
          local.get 11
          i32.const 4
          i32.add
          local.tee 11
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 18
      local.get 13
      i32.const 1
      i32.shl
      i32.add
      i32.const 0
      i32.store16
      local.get 2
      i32.const -65536
      i32.and
      local.set 11
      block  ;; label = @2
        local.get 4
        i32.const 65535
        i32.add
        i32.const 16
        i32.shr_s
        local.tee 14
        local.get 16
        i32.const 2
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 12
          local.get 12
          i32.load8_u offset=1
          local.tee 14
          local.get 6
          i32.const 11
          i32.shr_u
          local.tee 6
          local.get 4
          local.get 11
          i32.const 65536
          i32.add
          local.tee 4
          i32.sub
          i32.const 11
          i32.shr_s
          local.tee 11
          local.get 11
          i32.mul
          i32.mul
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          i32.sub
          local.tee 11
          i32.const 0
          local.get 11
          local.get 14
          i32.le_u
          select
          i32.store8 offset=1
          local.get 12
          local.get 12
          i32.load8_u
          local.tee 11
          local.get 8
          local.get 4
          local.get 2
          i32.sub
          i32.const 11
          i32.shr_s
          local.tee 2
          local.get 2
          i32.mul
          local.get 6
          i32.mul
          i32.const 8
          i32.shr_u
          i32.sub
          i32.const 255
          i32.and
          i32.sub
          local.tee 2
          i32.const 0
          local.get 2
          local.get 11
          i32.le_u
          select
          i32.store8
          br 1 (;@2;)
        end
        local.get 4
        local.get 11
        i32.sub
        local.tee 11
        i32.const 65535
        i32.add
        local.tee 4
        i32.const 65536
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 65535
          i32.and
          local.set 15
          local.get 17
          local.get 4
          i32.const 16
          i32.shr_s
          local.tee 2
          i32.const 1
          i32.eq
          if (result i32)  ;; label = @4
            local.get 11
            local.get 15
            i32.add
            i32.const 2
            i32.div_s
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.get 8
            i32.mul
            i32.const 8
            i32.shr_u
          else
            local.get 2
            local.get 20
            i32.add
            local.get 6
            i64.extend_i32_s
            local.tee 25
            local.get 11
            local.get 4
            i32.const -65536
            i32.and
            i32.sub
            i32.const 65536
            i32.add
            i64.extend_i32_s
            local.tee 24
            i64.mul
            i64.const 16
            i64.shl
            i64.const 32
            i64.shr_s
            local.tee 26
            local.get 24
            i64.mul
            i64.const 25
            i64.shr_u
            i64.store8
            i32.const 65536
            local.get 15
            i32.sub
            local.set 15
            block  ;; label = @5
              local.get 2
              i32.const 3
              i32.lt_s
              br_if 0 (;@5;)
              i64.const -2147483647
              i64.const 2147483647
              local.get 26
              local.get 6
              i32.const 1
              i32.shr_s
              i64.extend_i32_s
              i64.add
              local.tee 24
              local.get 24
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 24
              local.get 24
              i64.const -2147483647
              i64.le_s
              select
              local.set 24
              local.get 2
              i32.const 2
              i32.sub
              local.set 11
              local.get 4
              i32.const 65536
              i32.and
              if  ;; label = @6
                local.get 11
                local.get 17
                i32.add
                local.get 24
                i64.const 8
                i64.shr_u
                i64.store8
                i64.const -2147483647
                i64.const 2147483647
                local.get 24
                local.get 25
                i64.add
                local.tee 24
                local.get 24
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 24
                local.get 24
                i64.const -2147483647
                i64.le_s
                select
                local.set 24
                local.get 2
                i32.const 3
                i32.sub
                local.set 11
              end
              local.get 2
              i32.const 3
              i32.eq
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 11
                local.get 17
                i32.add
                local.get 24
                i64.const 8
                i64.shr_u
                i64.store8
                local.get 17
                local.get 11
                i32.const 1
                i32.sub
                local.tee 2
                i32.add
                i64.const -2147483647
                i64.const 2147483647
                local.get 24
                local.get 25
                i64.add
                local.tee 24
                local.get 24
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 24
                local.get 24
                i64.const -2147483647
                i64.le_s
                select
                local.tee 24
                i64.const 8
                i64.shr_u
                i64.store8
                i64.const -2147483647
                i64.const 2147483647
                local.get 24
                local.get 25
                i64.add
                local.tee 24
                local.get 24
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 24
                local.get 24
                i64.const -2147483647
                i64.le_s
                select
                local.set 24
                local.get 11
                i32.const 2
                i32.sub
                local.set 11
                local.get 2
                i32.const 1
                i32.gt_u
                br_if 0 (;@6;)
              end
            end
            local.get 8
            local.get 15
            i32.const 11
            i32.shr_u
            local.tee 2
            local.get 2
            i32.mul
            local.get 6
            i32.const 11
            i32.shr_u
            i32.mul
            i32.const 8
            i32.shr_u
            i32.sub
          end
          i32.store8
        end
        local.get 14
        local.get 16
        i32.le_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 14
          local.get 16
          local.tee 11
          i32.sub
          local.tee 2
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 17
          local.get 2
          local.get 12
          i32.add
          i32.lt_u
          local.get 2
          local.get 17
          i32.add
          local.get 12
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 11
          local.get 2
          i32.const -16
          i32.and
          local.tee 4
          i32.add
          local.set 11
          i32.const 0
          local.set 15
          loop  ;; label = @4
            local.get 12
            local.get 15
            i32.add
            local.tee 6
            local.get 6
            v128.load align=1
            local.get 15
            local.get 17
            i32.add
            v128.load align=1
            i8x16.sub_sat_u
            v128.store align=1
            local.get 15
            i32.const 16
            i32.add
            local.tee 15
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 4
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 11
        i32.const 1
        i32.add
        local.set 2
        local.get 14
        local.get 11
        i32.sub
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 12
          local.get 11
          local.get 16
          i32.sub
          local.tee 4
          i32.add
          local.tee 6
          local.get 6
          i32.load8_u
          local.tee 6
          local.get 4
          local.get 17
          i32.add
          i32.load8_u
          i32.sub
          local.tee 4
          i32.const 0
          local.get 4
          local.get 6
          i32.le_u
          select
          i32.store8
          local.get 2
          local.set 11
        end
        local.get 2
        local.get 14
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 12
          local.get 11
          local.get 16
          i32.sub
          local.tee 2
          i32.add
          local.tee 4
          local.get 4
          i32.load8_u
          local.tee 4
          local.get 2
          local.get 17
          i32.add
          i32.load8_u
          i32.sub
          local.tee 6
          i32.const 0
          local.get 4
          local.get 6
          i32.ge_u
          select
          i32.store8
          local.get 12
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.add
          local.tee 4
          local.get 4
          i32.load8_u
          local.tee 4
          local.get 2
          local.get 17
          i32.add
          i32.load8_u
          i32.sub
          local.tee 2
          i32.const 0
          local.get 2
          local.get 4
          i32.le_u
          select
          i32.store8
          local.get 11
          i32.const 2
          i32.add
          local.tee 11
          local.get 14
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 19
        local.get 3
        i32.const 16
        i32.shr_s
        local.tee 2
        i32.const 2
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 20
          i32.const 2
          i32.sub
          local.tee 2
          local.get 2
          i32.load8_u
          local.tee 2
          local.get 7
          i32.const 11
          i32.shr_u
          local.tee 4
          local.get 3
          i32.const -65536
          i32.and
          i32.const 65536
          i32.add
          local.tee 6
          local.get 3
          i32.sub
          i32.const 11
          i32.shr_s
          local.tee 3
          local.get 3
          i32.mul
          i32.mul
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          i32.sub
          local.tee 3
          i32.const 0
          local.get 2
          local.get 3
          i32.ge_u
          select
          i32.store8
          local.get 20
          i32.const 1
          i32.sub
          local.tee 2
          local.get 2
          i32.load8_u
          local.tee 2
          local.get 8
          local.get 5
          local.get 6
          i32.sub
          i32.const 11
          i32.shr_s
          local.tee 3
          local.get 3
          i32.mul
          local.get 4
          i32.mul
          i32.const 8
          i32.shr_u
          i32.sub
          i32.const 255
          i32.and
          i32.sub
          local.tee 3
          i32.const 0
          local.get 2
          local.get 3
          i32.ge_u
          select
          i32.store8
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 5
          local.get 3
          i32.const -65536
          i32.and
          i32.sub
          local.tee 5
          i32.const 65535
          i32.add
          local.tee 6
          i32.const 65536
          i32.lt_u
          br_if 0 (;@3;)
          local.get 3
          i32.const 65535
          i32.and
          local.set 11
          local.get 2
          local.get 17
          i32.add
          local.get 16
          i32.sub
          local.set 3
          local.get 6
          i32.const 16
          i32.shr_s
          local.tee 4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const 0
            local.get 5
            local.get 11
            i32.add
            i32.sub
            i32.const 9
            i32.shr_u
            i32.const 255
            i32.and
            local.get 8
            i32.mul
            i32.const 8
            i32.shr_u
            i32.store8
            br 1 (;@3;)
          end
          local.get 3
          i32.const 65536
          local.get 11
          i32.sub
          i64.extend_i32_u
          local.tee 24
          local.get 7
          i64.extend_i32_s
          local.tee 25
          i64.mul
          i64.const 16
          i64.shl
          i64.const 32
          i64.shr_s
          local.tee 26
          local.get 24
          i64.mul
          i64.const 25
          i64.shr_u
          i64.store8
          local.get 5
          local.get 4
          i32.const 1
          i32.sub
          local.tee 5
          i32.const 16
          i32.shl
          i32.sub
          local.set 14
          block  ;; label = @4
            local.get 4
            i32.const 3
            i32.lt_s
            br_if 0 (;@4;)
            i32.const 1
            local.set 11
            i64.const -2147483647
            i64.const 2147483647
            local.get 26
            local.get 7
            i32.const 1
            i32.shr_s
            i64.extend_i32_s
            i64.add
            local.tee 24
            local.get 24
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 24
            local.get 24
            i64.const -2147483647
            i64.le_s
            select
            local.set 24
            local.get 4
            i32.const 3
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
              local.set 20
              local.get 4
              i32.const 2147483646
              i32.and
              i32.const 4
              i32.sub
              local.set 4
              i32.const 0
              local.set 15
              loop  ;; label = @6
                local.get 3
                local.get 11
                i32.add
                local.get 24
                i64.const 8
                i64.shr_u
                i64.store8
                local.get 11
                local.get 20
                i32.add
                i64.const -2147483647
                i64.const 2147483647
                local.get 24
                local.get 25
                i64.add
                local.tee 24
                local.get 24
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 24
                local.get 24
                i64.const -2147483647
                i64.le_s
                select
                local.tee 24
                i64.const 8
                i64.shr_u
                i64.store8
                i64.const -2147483647
                i64.const 2147483647
                local.get 24
                local.get 25
                i64.add
                local.tee 24
                local.get 24
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 24
                local.get 24
                i64.const -2147483647
                i64.le_s
                select
                local.set 24
                local.get 11
                i32.const 2
                i32.add
                local.set 11
                local.get 4
                local.get 15
                i32.eq
                local.get 15
                i32.const 2
                i32.add
                local.set 15
                i32.eqz
                br_if 0 (;@6;)
              end
            end
            local.get 6
            i32.const 65536
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 11
            i32.add
            local.get 24
            i64.const 8
            i64.shr_u
            i64.store8
          end
          local.get 3
          local.get 5
          i32.add
          local.get 8
          local.get 14
          i32.const 11
          i32.shr_s
          local.tee 3
          local.get 7
          i32.const 11
          i32.shr_u
          i32.mul
          local.get 3
          i32.mul
          i32.const 8
          i32.shr_u
          i32.sub
          i32.store8
        end
        local.get 2
        local.get 19
        i32.ge_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 19
          local.get 2
          i32.sub
          local.tee 3
          i32.const 16
          i32.lt_u
          if  ;; label = @4
            local.get 2
            local.set 11
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 12
            local.get 2
            local.get 16
            i32.sub
            local.tee 4
            i32.add
            local.get 13
            local.get 17
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            local.get 4
            local.get 17
            i32.add
            local.get 12
            local.get 13
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            local.get 2
            local.set 11
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.const -16
          i32.and
          local.tee 4
          i32.add
          local.set 11
          i32.const 0
          local.set 15
          loop  ;; label = @4
            local.get 12
            local.get 2
            local.get 15
            i32.add
            local.get 16
            i32.sub
            local.tee 5
            i32.add
            local.tee 6
            local.get 6
            v128.load align=1
            local.get 5
            local.get 17
            i32.add
            v128.load align=1
            i8x16.sub_sat_u
            v128.store align=1
            local.get 15
            i32.const 16
            i32.add
            local.tee 15
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 4
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 11
        i32.const 1
        i32.add
        local.set 2
        local.get 19
        local.get 11
        i32.sub
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 12
          local.get 11
          local.get 16
          i32.sub
          local.tee 3
          i32.add
          local.tee 4
          local.get 4
          i32.load8_u
          local.tee 4
          local.get 3
          local.get 17
          i32.add
          i32.load8_u
          i32.sub
          local.tee 3
          i32.const 0
          local.get 3
          local.get 4
          i32.le_u
          select
          i32.store8
          local.get 2
          local.set 11
        end
        local.get 2
        local.get 19
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 12
          local.get 11
          local.get 16
          i32.sub
          local.tee 2
          i32.add
          local.tee 3
          local.get 3
          i32.load8_u
          local.tee 3
          local.get 2
          local.get 17
          i32.add
          i32.load8_u
          i32.sub
          local.tee 4
          i32.const 0
          local.get 3
          local.get 4
          i32.ge_u
          select
          i32.store8
          local.get 12
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.add
          local.tee 3
          local.get 3
          i32.load8_u
          local.tee 3
          local.get 2
          local.get 17
          i32.add
          i32.load8_u
          i32.sub
          local.tee 2
          i32.const 0
          local.get 2
          local.get 3
          i32.le_u
          select
          i32.store8
          local.get 11
          i32.const 2
          i32.add
          local.tee 11
          local.get 19
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 9
        if  ;; label = @3
          local.get 22
          i32.eqz
          br_if 1 (;@2;)
          local.get 9
          local.get 16
          i32.add
          local.set 0
          i32.const 0
          local.set 11
          block  ;; label = @4
            local.get 13
            i32.const 16
            i32.lt_u
            br_if 0 (;@4;)
            local.get 12
            local.get 9
            local.get 19
            i32.add
            i32.lt_u
            local.get 12
            local.get 13
            i32.add
            local.get 0
            i32.gt_u
            i32.and
            br_if 0 (;@4;)
            local.get 13
            i32.const -16
            i32.and
            local.set 11
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 0
              local.get 8
              i32.add
              local.tee 1
              local.get 1
              v128.load align=1
              local.tee 27
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.get 8
              local.get 12
              i32.add
              v128.load align=1
              local.tee 28
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i32x4.min_u
              local.get 27
              local.get 27
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.get 28
              local.get 27
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i32x4.min_u
              i16x8.narrow_i32x4_u
              local.get 27
              local.get 27
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.get 28
              local.get 27
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i32x4.min_u
              local.get 27
              local.get 27
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              local.get 28
              local.get 27
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i32x4.min_u
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              v128.store align=1
              local.get 8
              i32.const 16
              i32.add
              local.tee 8
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.get 13
            i32.eq
            br_if 2 (;@2;)
          end
          local.get 19
          local.get 11
          i32.const -1
          i32.xor
          i32.add
          local.get 13
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 11
            i32.add
            local.tee 2
            i32.const 255
            local.get 2
            i32.load8_u
            local.get 11
            local.get 12
            i32.add
            i32.load8_u
            i32.add
            local.tee 2
            local.get 2
            i32.const 255
            i32.ge_u
            select
            i32.store8
            local.get 11
            i32.const 1
            i32.or
            local.set 11
          end
          local.get 16
          i32.eq
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 0
            local.get 11
            i32.add
            local.tee 1
            i32.const 255
            local.get 1
            i32.load8_u
            local.get 11
            local.get 12
            i32.add
            i32.load8_u
            i32.add
            local.tee 1
            local.get 1
            i32.const 255
            i32.ge_u
            select
            i32.store8
            local.get 0
            local.get 11
            i32.const 1
            i32.add
            local.tee 1
            i32.add
            local.tee 2
            i32.const 255
            local.get 2
            i32.load8_u
            local.get 1
            local.get 12
            i32.add
            i32.load8_u
            i32.add
            local.tee 1
            local.get 1
            i32.const 255
            i32.ge_u
            select
            i32.store8
            local.get 11
            i32.const 2
            i32.add
            local.tee 11
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.set 2
        block  ;; label = @3
          local.get 8
          i32.const 255
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          local.get 2
          i32.load offset=52
          call_indirect (type 3)
          local.tee 0
          local.get 16
          local.get 1
          local.get 12
          local.get 18
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          br 1 (;@2;)
        end
        local.get 0
        local.get 16
        local.get 1
        local.get 12
        local.get 13
        local.get 2
        i32.load offset=56
        call_indirect (type 9)
      end
      local.get 13
      i32.const 32
      i32.lt_s
      br_if 0 (;@1;)
      local.get 12
      call $free
    end
    local.get 21
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 3599
  ;; Public source: void SkTHeapSort<SkAnalyticEdge*, bool (SkAnalyticEdge const*, SkAnalyticEdge const*)>(SkAnalyticEdge**, unsigned long, bool  const(&)(SkAnalyticEdge const*, SkAnalyticEdge const*)) | src/core/SkScan_AAAPath.cpp | match: exact
  (func $fn_3599 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 4
    i32.sub
    local.set 6
    local.get 1
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.shr_u
      local.set 7
      loop  ;; label = @2
        local.get 6
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 8
        block  ;; label = @3
          local.get 7
          local.tee 5
          local.tee 3
          i32.const 1
          i32.shl
          local.tee 4
          local.get 1
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 8
            local.get 6
            local.get 1
            local.get 4
            i32.le_u
            if (result i32)  ;; label = @5
              local.get 4
            else
              local.get 0
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              local.tee 3
              i32.const 4
              i32.sub
              i32.load
              local.get 3
              i32.load
              local.get 2
              call_indirect (type 3)
              local.get 4
              i32.or
            end
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 4
            i32.load
            local.get 2
            call_indirect (type 3)
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.set 3
              br 2 (;@3;)
            end
            local.get 6
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            i32.load
            i32.store
            local.get 3
            local.set 5
            local.get 3
            i32.const 1
            i32.shl
            local.tee 4
            local.get 1
            i32.le_u
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 8
        i32.store
        local.get 7
        i32.const 1
        i32.sub
        local.tee 7
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 1
    i32.sub
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 3
        local.get 0
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.load
        local.tee 7
        i32.store
        local.get 5
        local.get 3
        i32.store
        i32.const 2
        local.set 4
        i32.const 1
        local.set 5
        local.get 1
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 7
          i32.store
          return
        end
        loop  ;; label = @3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 1
          local.get 4
          i32.le_u
          if (result i32)  ;; label = @4
            local.get 4
          else
            local.get 0
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.tee 3
            i32.const 4
            i32.sub
            i32.load
            local.get 3
            i32.load
            local.get 2
            call_indirect (type 3)
            local.get 4
            i32.or
          end
          local.tee 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          local.get 3
          local.tee 5
          i32.const 1
          i32.shl
          local.tee 4
          local.get 1
          i32.le_u
          br_if 0 (;@3;)
        end
        local.get 3
        local.set 4
        block  ;; label = @3
          local.get 3
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 6
            local.get 3
            i32.const 1
            i32.shr_u
            local.tee 4
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            i32.load
            local.get 7
            local.get 2
            call_indirect (type 3)
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.set 4
              br 2 (;@3;)
            end
            local.get 6
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 5
            i32.load
            i32.store
            local.get 3
            i32.const 3
            i32.gt_u
            local.get 4
            local.set 3
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        i32.store
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
