  ;; Function 11700
  ;; Initial table slot: 8972
  (func $fn_11700 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=172
    local.get 2
    i32.const 0
    i32.store offset=168
    local.get 1
    i32.load8_u
    local.get 1
    i32.load offset=28
    i32.eqz
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 1
      i64.load offset=44 align=4
      i64.store offset=160 align=4
      local.get 2
      local.get 1
      i64.load offset=49 align=1
      i64.store offset=165 align=1
    end
    local.get 2
    i32.const 56
    i32.add
    local.tee 4
    local.get 1
    call $fn_1077
    block  ;; label = @1
      local.get 4
      call $fn_485
      local.tee 6
      if  ;; label = @2
        local.get 4
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 8
        local.get 1
        i32.load8_u offset=24
        local.set 9
        local.get 2
        i32.load offset=164
        local.set 7
        local.get 2
        i32.load offset=160
        local.set 4
        local.get 0
        i32.load offset=8
        i32.load offset=12
        i32.load offset=100
        local.tee 10
        i32.const 1
        i32.sub
        local.tee 5
        local.get 0
        i32.load offset=80
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 11
          i32.const 32
          i32.add
          local.get 10
          i32.const 33983
          i32.add
          local.get 11
          i32.load offset=28
          call_indirect (type 2)
          local.get 0
          local.get 5
          i32.store offset=80
        end
        local.get 5
        local.get 0
        i32.load offset=824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=820
        local.get 5
        i32.const 24
        i32.mul
        i32.add
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 4
          i32.const 3553
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 4
          i32.const 36197
          i32.ne
          if  ;; label = @4
            i32.const 1
            local.get 4
            i32.const 34037
            i32.eq
            br_if 1 (;@3;)
            drop
            local.get 2
            i32.const 191
            i32.store offset=4
            local.get 2
            i32.const 43103
            i32.store
            i32.const 124004
            local.get 2
            call $fn_231
            unreachable
          end
          i32.const 2
        end
        i32.const 3
        i32.shl
        i32.add
        local.tee 5
        i32.const 1
        i32.store8 offset=4
        local.get 5
        i32.const 0
        i32.store
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 5
        i32.const 232
        i32.add
        local.get 4
        local.get 7
        local.get 5
        i32.load offset=228
        call_indirect (type 4)
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=24
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=72
          i32.load offset=84
          i32.load8_u offset=169
          i32.const 32
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=60
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 4
          i32.load offset=44
          i32.store offset=48
          local.get 2
          local.get 4
          i64.load offset=36 align=4
          i64.store offset=40
          local.get 4
          i32.load offset=36
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 5
            i32.const 3072
            i32.add
            local.get 2
            i32.load offset=160
            i32.const 33084
            i32.const 0
            local.get 5
            i32.load offset=3068
            call_indirect (type 6)
            local.get 2
            i32.const 0
            i32.store offset=40
          end
          local.get 1
          i32.load offset=4
          local.get 1
          i32.load offset=8
          call $fn_1024
          local.tee 5
          local.get 4
          i32.load offset=40
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 7
            i32.const 3072
            i32.add
            local.get 2
            i32.load offset=160
            i32.const 33085
            local.get 5
            local.get 7
            i32.load offset=3068
            call_indirect (type 6)
            local.get 2
            local.get 5
            i32.store offset=40
          end
          local.get 4
          i32.const 0
          local.get 2
          i32.const 40
          i32.add
          local.get 0
          i64.load offset=960
          call $fn_1259
          local.get 4
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          call $free
        end
        local.get 2
        local.get 1
        i32.load offset=4
        i32.store offset=32
        local.get 2
        local.get 1
        i32.load offset=8
        i32.store offset=36
        local.get 2
        local.get 2
        i64.load offset=32 align=4
        i64.store offset=24
        local.get 0
        local.get 8
        local.get 6
        local.get 2
        i32.const 24
        i32.add
        local.get 9
        i32.const 1
        i32.and
        local.get 3
        call $fn_6048
        local.set 5
        local.get 2
        i32.load offset=160
        local.set 1
        local.get 0
        i32.load offset=8
        i32.load offset=12
        i32.load offset=100
        local.tee 4
        i32.const 1
        i32.sub
        local.tee 3
        local.get 0
        i32.load offset=80
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 6
          i32.const 32
          i32.add
          local.get 4
          i32.const 33983
          i32.add
          local.get 6
          i32.load offset=28
          call_indirect (type 2)
          local.get 0
          local.get 3
          i32.store offset=80
        end
        local.get 3
        local.get 0
        i32.load offset=824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=820
        local.get 3
        i32.const 24
        i32.mul
        i32.add
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 1
          i32.const 3553
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 1
          i32.const 36197
          i32.ne
          if  ;; label = @4
            i32.const 1
            local.get 1
            i32.const 34037
            i32.eq
            br_if 1 (;@3;)
            drop
            local.get 2
            i32.const 191
            i32.store offset=20
            local.get 2
            i32.const 43103
            i32.store offset=16
            i32.const 124004
            local.get 2
            i32.const 16
            i32.add
            call $fn_231
            unreachable
          end
          i32.const 2
        end
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        i32.const 1
        i32.store8 offset=4
        local.get 3
        i32.const 0
        i32.store
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 232
        i32.add
        local.get 1
        i32.const 0
        local.get 0
        i32.load offset=228
        call_indirect (type 4)
      end
      local.get 2
      i32.const 56
      i32.add
      local.tee 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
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
      local.get 2
      i32.const 176
      i32.add
      global.set 0
      local.get 5
      return
    end
    unreachable)
  ;; Function 11701
  ;; Initial table slot: 8969
  (func $fn_11701 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=72
          i32.load offset=84
          i32.load8_u offset=22
          i32.const 128
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i64.const 0
          i64.store offset=12 align=4
          local.get 0
          i32.const 0
          i32.store8
          local.get 0
          i32.const 0
          i32.store8 offset=216
          local.get 0
          i32.const 5
          i32.store offset=28
          local.get 0
          i32.const 0
          i32.store offset=20
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        local.tee 7
        if  ;; label = @3
          local.get 1
          local.get 7
          local.get 1
          i32.load
          i32.load offset=152
          call_indirect (type 2)
          local.get 1
          i32.const 0
          i32.store offset=12
        end
        local.get 3
        call $fn_485
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 0
          i64.const 0
          i64.store offset=12 align=4
          local.get 0
          i32.const 0
          i32.store8
          local.get 0
          i32.const 0
          i32.store8 offset=216
          local.get 0
          i32.const 5
          i32.store offset=28
          local.get 0
          i32.const 0
          i32.store offset=20
          br 1 (;@2;)
        end
        local.get 3
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 1)
        else
          i32.const 0
        end
        drop
        local.get 6
        i32.const 48
        i32.add
        local.tee 7
        i32.const 0
        i32.store8 offset=28
        local.get 7
        i32.const 1065353216
        i32.store offset=24
        local.get 7
        i64.const 4934256345034129408
        i64.store offset=16 align=4
        local.get 7
        v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
        v128.store align=4
        local.get 6
        i32.const 3553
        i32.store offset=80
        local.get 8
        i32.const 28
        i32.ge_u
        br_if 1 (;@1;)
        local.get 6
        local.get 8
        i32.const 2
        i32.shl
        i32.const 879028
        i32.add
        i32.load
        i32.store offset=88
        i32.const 1
        local.set 3
        local.get 5
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=72
          i32.load offset=84
          i32.load8_u offset=168
          i32.const 64
          i32.and
          i32.const 6
          i32.shr_u
          local.set 3
        end
        local.get 6
        local.get 3
        i32.store8 offset=92
        local.get 6
        local.get 2
        i64.load align=4
        local.tee 9
        i64.store offset=8
        local.get 6
        local.get 9
        i64.store offset=40
        local.get 6
        local.get 1
        local.get 8
        local.get 3
        local.get 7
        call $fn_6045
        local.tee 2
        i32.store offset=84
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i64.const 0
          i64.store offset=12 align=4
          local.get 0
          i32.const 0
          i32.store8
          local.get 0
          i32.const 0
          i32.store8 offset=216
          local.get 0
          i32.const 5
          i32.store offset=28
          local.get 0
          i32.const 0
          i32.store offset=20
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        i32.load offset=12
        i32.load offset=100
        local.tee 3
        i32.const 1
        i32.sub
        local.tee 2
        local.get 1
        i32.load offset=80
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.load offset=72
          i32.load offset=4
          local.tee 5
          i32.const 32
          i32.add
          local.get 3
          i32.const 33983
          i32.add
          local.get 5
          i32.load offset=28
          call_indirect (type 2)
          local.get 1
          local.get 2
          i32.store offset=80
        end
        local.get 2
        local.get 1
        i32.load offset=824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=820
        local.get 2
        i32.const 24
        i32.mul
        i32.add
        local.tee 2
        i32.const 1
        i32.store8 offset=4
        local.get 2
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 232
        i32.add
        i32.const 3553
        i32.const 0
        local.get 2
        i32.load offset=228
        call_indirect (type 4)
        i32.const 56
        call $allocate_or_abort_207
        local.tee 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 2
        i64.const 0
        i64.store offset=48
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=8
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 2
        i32.const 1
        i32.store
        local.get 2
        i32.const 0
        i32.store8 offset=32
        local.get 2
        i32.const 1065353216
        i32.store offset=28
        local.get 2
        i64.const 4934256345034129408
        i64.store offset=20 align=4
        local.get 2
        v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
        v128.store offset=4 align=4
        local.get 2
        i32.const 1
        i32.store8 offset=44
        local.get 2
        i64.const 4294967296000
        i64.store offset=36 align=4
        local.get 2
        i64.const 0
        i64.store offset=48
        local.get 6
        i32.const 28
        i32.add
        local.tee 3
        i32.const 1
        i32.store8 offset=8
        local.get 3
        i64.const 4294967296000
        i64.store align=4
        local.get 2
        local.get 7
        local.get 3
        local.get 1
        i64.load offset=960
        call $fn_1259
        local.get 6
        local.get 2
        i32.store offset=24
        local.get 6
        i64.const 0
        i64.store offset=16 align=4
        local.get 6
        i64.const 0
        i64.store
        local.get 0
        local.get 9
        i32.wrap_i64
        local.get 9
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.get 4
        local.get 6
        i32.const 80
        i32.add
        local.get 6
        i32.const 24
        i32.add
        local.get 6
        call $fn_3696
        local.get 6
        i32.load offset=24
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        call $free
      end
      local.get 6
      i32.const 96
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 11702
  ;; Public source: portable::lowp::bt709_luminance_or_luma_to_rgb(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 775
  (func $fn_11702 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 4
    v128.const i32x4 0x00b700b7 0x00b700b7 0x00b700b7 0x00b700b7
    i16x8.mul
    local.get 3
    v128.const i32x4 0x00360036 0x00360036 0x00360036 0x00360036
    i16x8.mul
    i16x8.add
    local.get 5
    v128.const i32x4 0x00130013 0x00130013 0x00130013 0x00130013
    i16x8.mul
    i16x8.add
    i32.const 8
    i16x8.shr_u
    local.tee 3
    local.get 3
    local.get 3
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11703
  ;; Initial table slot: 8976
  (func $fn_11703 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=72
          i32.load offset=84
          i32.load8_u offset=22
          i32.const 128
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 10
        local.get 8
        i32.const 80
        i32.add
        local.tee 9
        i32.const 0
        i32.store8 offset=28
        local.get 9
        i32.const 1065353216
        i32.store offset=24
        local.get 9
        i64.const 4934256345034129408
        i64.store offset=16 align=4
        local.get 9
        v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
        v128.store align=4
        local.get 2
        i64.load align=4
        local.set 11
        i32.const 1
        local.set 2
        local.get 8
        i32.const 1
        i32.store8 offset=76
        local.get 8
        i32.const 3553
        i32.store offset=64
        local.get 8
        local.get 11
        i64.store offset=56
        local.get 8
        local.get 3
        call $fn_485
        local.tee 3
        i32.store offset=72
        local.get 6
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=72
          i32.load offset=84
          i32.load8_u offset=168
          i32.const 64
          i32.and
          i32.const 6
          i32.shr_u
          local.set 2
        end
        local.get 8
        local.get 2
        i32.store8 offset=77
        local.get 8
        local.get 8
        i64.load offset=48 align=4
        i64.store offset=16
        i32.const 0
        local.set 6
        local.get 8
        local.get 1
        local.get 3
        local.get 2
        local.get 9
        call $fn_6045
        local.tee 2
        i32.store offset=68
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            local.get 11
            i64.store offset=8
            local.get 8
            local.get 11
            i64.store offset=40
            local.get 1
            local.get 10
            local.get 3
            local.get 8
            i32.const 8
            i32.add
            local.get 5
            local.get 7
            call $fn_6048
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=72
            i32.load offset=4
            local.tee 1
            i32.const 872
            i32.add
            i32.const 1
            local.get 8
            i32.const 68
            i32.add
            local.get 1
            i32.load offset=868
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=8
          i32.load offset=12
          i32.load offset=100
          local.tee 3
          i32.const 1
          i32.sub
          local.tee 2
          local.get 1
          i32.load offset=80
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.load offset=72
            i32.load offset=4
            local.tee 6
            i32.const 32
            i32.add
            local.get 3
            i32.const 33983
            i32.add
            local.get 6
            i32.load offset=28
            call_indirect (type 2)
            local.get 1
            local.get 2
            i32.store offset=80
          end
          local.get 2
          local.get 1
          i32.load offset=824
          i32.ge_u
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=820
          local.get 2
          i32.const 24
          i32.mul
          i32.add
          local.tee 2
          i32.const 1
          i32.store8 offset=4
          local.get 2
          i32.const 0
          i32.store
          local.get 1
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 232
          i32.add
          i32.const 3553
          i32.const 0
          local.get 2
          i32.load offset=228
          call_indirect (type 4)
          i32.const 192
          call $allocate_or_abort_207
          local.get 8
          i32.const 28
          i32.store offset=32
          local.get 8
          i32.const 59270
          i32.store offset=28
          local.get 8
          local.get 8
          i64.load offset=28 align=4
          i64.store
          local.get 1
          local.get 4
          local.get 8
          i32.const 56
          i32.add
          i32.const 2
          i32.const 0
          local.get 5
          select
          local.get 8
          call $fn_6089
          local.tee 6
          i32.load offset=16
          local.get 9
          local.get 8
          i32.const 28
          i32.add
          local.tee 2
          i32.const 1
          i32.store8 offset=8
          local.get 2
          i64.const 4294967296000
          i64.store align=4
          local.get 2
          local.get 1
          i64.load offset=960
          call $fn_1259
        end
        local.get 0
        local.get 6
        i32.store
      end
      local.get 8
      i32.const 112
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 11704
  ;; Initial table slot: 8975
  (func $fn_11704 (type 51) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=72
        i32.load offset=84
        i32.load8_u offset=22
        i32.const 128
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 11
      i32.const 200
      i32.add
      local.tee 14
      i32.const 0
      i32.store8 offset=28
      local.get 14
      i32.const 1065353216
      i32.store offset=24
      local.get 14
      i64.const 4934256345034129408
      i64.store offset=16 align=4
      local.get 14
      v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
      v128.store align=4
      local.get 11
      i32.const 0
      i32.store offset=192
      local.get 11
      i64.const 0
      i64.store offset=184
      i32.const 1
      local.set 13
      local.get 11
      i32.const 1
      i32.store16 offset=196
      local.get 11
      local.get 2
      i64.load align=4
      local.tee 17
      i64.store offset=176
      local.get 8
      i32.const 1
      i32.gt_s
      local.set 15
      i32.const 3553
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load offset=92
                  br_table 0 (;@7;) 2 (;@5;) 1 (;@6;) 0 (;@7;) 3 (;@4;)
                end
                local.get 0
                i32.const 0
                i32.store
                br 5 (;@1;)
              end
              local.get 15
              br_if 2 (;@3;)
              local.get 1
              i32.load offset=72
              i32.load offset=84
              i32.load8_u offset=169
              i32.const 16
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              i32.const 34037
              local.set 2
            end
            local.get 11
            local.get 2
            i32.store offset=184
          end
          local.get 3
          call $fn_485
          local.set 2
          local.get 11
          i32.const 1
          i32.store8 offset=196
          local.get 11
          local.get 2
          i32.store offset=192
          local.get 7
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=72
            i32.load offset=84
            i32.load8_u offset=168
            i32.const 64
            i32.and
            i32.const 6
            i32.shr_u
            local.set 13
          end
          local.get 11
          local.get 17
          i64.store offset=168
          local.get 11
          local.get 13
          i32.store8 offset=197
          local.get 11
          local.get 10
          i64.load align=4
          local.tee 16
          i64.store offset=160
          local.get 11
          local.get 17
          i64.store offset=80
          local.get 11
          local.get 16
          i64.store offset=72
          local.get 11
          local.get 1
          local.get 11
          i32.const 80
          i32.add
          local.get 2
          local.get 11
          i32.load offset=184
          local.get 4
          local.get 14
          local.get 8
          local.get 13
          local.get 11
          i32.const 72
          i32.add
          call $fn_3679
          local.tee 2
          i32.store offset=188
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 232
              i32.add
              local.get 11
              i32.load offset=184
              i32.const 0
              local.get 2
              i32.load offset=228
              call_indirect (type 4)
              local.get 1
              local.get 11
              i32.const 176
              i32.add
              local.tee 7
              local.get 5
              local.get 11
              i32.const 136
              i32.add
              local.tee 2
              call $fn_6052
              if  ;; label = @6
                i32.const 240
                call $allocate_or_abort_207
                local.set 4
                local.get 11
                local.get 16
                i64.store offset=56
                local.get 11
                local.get 16
                i64.store offset=232
                global.get 0
                i32.const -64
                i32.add
                local.tee 12
                global.set 0
                local.get 7
                i32.load8_u offset=21
                local.set 10
                local.get 12
                local.get 11
                i64.load offset=56 align=4
                local.tee 16
                i64.store offset=24
                local.get 12
                local.get 16
                i64.store offset=56
                local.get 4
                i32.const 80
                i32.add
                local.get 1
                local.get 12
                i32.const 24
                i32.add
                call $fn_1260
                local.tee 13
                i32.const 1835004
                i32.store
                local.get 7
                i64.load align=4
                local.set 17
                local.get 4
                i32.const 0
                i32.store offset=236
                local.get 4
                local.get 10
                i32.store8 offset=232
                local.get 4
                i32.const 0
                i32.store offset=228
                local.get 4
                local.get 17
                i64.store offset=220 align=4
                local.get 12
                i32.const 0
                i32.store offset=52
                local.get 12
                local.get 16
                i64.store offset=40
                local.get 12
                local.get 16
                i64.store offset=16
                local.get 4
                local.get 7
                local.get 12
                i32.const 52
                i32.add
                local.get 15
                local.get 12
                i32.const 16
                i32.add
                call $fn_6088
                local.set 10
                block  ;; label = @7
                  local.get 12
                  i32.load offset=52
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  call $free
                end
                local.get 7
                i32.load8_u offset=21
                drop
                local.get 7
                i32.load offset=16
                local.set 4
                local.get 12
                local.get 11
                i64.load offset=56 align=4
                local.tee 17
                i64.store offset=8
                local.get 12
                local.get 17
                i64.store offset=32
                local.get 10
                i32.const 32
                i32.add
                local.get 4
                local.get 5
                local.get 2
                local.get 12
                i32.const 8
                i32.add
                call $fn_6055
                local.get 10
                i32.const 1851212
                i32.store
                local.get 13
                i32.const 1851412
                i32.store
                i32.const 1851284
                i32.store
                local.get 13
                local.get 6
                call $fn_1830
                local.get 12
                i32.const -64
                i32.sub
                global.set 0
                local.get 10
                local.tee 2
                i32.const 1
                i32.store8 offset=29
                br 2 (;@4;)
              end
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 1
              i32.const 872
              i32.add
              i32.const 1
              local.get 11
              i32.const 188
              i32.add
              local.get 1
              i32.load offset=868
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store
              br 4 (;@1;)
            end
            i32.const 192
            call $allocate_or_abort_207
            local.get 11
            local.get 16
            i64.store offset=64
            local.get 11
            local.get 16
            i64.store offset=136
            local.get 1
            local.get 6
            local.get 11
            i32.const 176
            i32.add
            local.get 15
            local.get 11
            i32.const -64
            i32.sub
            call $fn_6089
            local.set 2
          end
          local.get 2
          i32.load offset=16
          local.get 14
          local.get 11
          i32.const 136
          i32.add
          local.tee 4
          i32.const 1
          i32.store8 offset=8
          local.get 4
          i64.const 4294967296000
          i64.store align=4
          local.get 4
          local.get 1
          i64.load offset=960
          call $fn_1259
          block  ;; label = @4
            local.get 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=72
            i32.load offset=84
            local.tee 4
            i32.load8_u offset=169
            i32.const 128
            i32.and
            if  ;; label = @5
              local.get 11
              local.get 4
              local.get 11
              i32.load offset=192
              i32.const 6
              i32.shl
              i32.add
              local.tee 3
              i32.load offset=208
              i32.store offset=232
              local.get 11
              local.get 3
              i32.load offset=204
              i32.store offset=136
              local.get 11
              local.get 3
              i32.load offset=212
              i32.store offset=132
              local.get 8
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 9
                local.get 7
                i32.shr_u
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 1
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 3
                  i32.const 492
                  i32.add
                  local.get 2
                  i32.load offset=20
                  local.get 7
                  local.get 11
                  i32.load offset=136
                  local.get 11
                  i32.load offset=232
                  i32.const 0
                  local.get 3
                  i32.load offset=488
                  call_indirect (type 11)
                end
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              local.get 3
              call $fn_485
              i32.const 6
              i32.shl
              i32.add
              i32.load8_u offset=184
              i32.const 2
              i32.and
              i32.const 1
              i32.shr_u
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=72
              local.tee 3
              i32.load offset=84
              i32.load8_u offset=19
              i32.const 32
              i32.and
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=112
              if  ;; label = @6
                local.get 3
                i32.load offset=4
                local.tee 3
                i32.const 932
                i32.add
                i32.const 3089
                local.get 3
                i32.load offset=928
                call_indirect (type 2)
                local.get 1
                i32.const 0
                i32.store offset=112
              end
              block  ;; label = @6
                local.get 1
                i32.load offset=8
                i32.load offset=56
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 1
                  i32.load offset=132
                  i32.const -1
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load8_u offset=144
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=148
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.load offset=72
                i32.load offset=4
                local.tee 3
                i32.const 4072
                i32.add
                i32.const 36625
                i32.const 0
                i32.const 0
                local.get 3
                i32.load offset=4068
                call_indirect (type 6)
                local.get 1
                i32.const 0
                i32.store8 offset=144
                local.get 1
                i32.const 0
                i32.store offset=132
                block  ;; label = @7
                  local.get 1
                  i32.load offset=148
                  i32.const 2
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=152
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.store
                  local.get 3
                  br_if 0 (;@7;)
                  local.get 4
                  call $free
                end
                local.get 1
                i32.const 0
                i32.store offset=148
              end
              local.get 1
              i32.load offset=804
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.load offset=72
                i32.load offset=4
                local.tee 3
                i32.const 532
                i32.add
                i32.const 1
                i32.const 1
                i32.const 1
                i32.const 1
                local.get 3
                i32.load offset=528
                call_indirect (type 9)
                local.get 1
                i32.const 1
                i32.store offset=804
              end
              local.get 11
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=112 align=8
              local.get 11
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=8
              local.get 1
              local.get 11
              call $fn_3678
              block  ;; label = @6
                local.get 8
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 1
                local.set 7
                block  ;; label = @7
                  local.get 9
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 2
                  local.get 2
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  i32.const 0
                  i32.const 36160
                  i32.const 1
                  call $fn_1582
                  local.get 1
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 3
                  i32.const 432
                  i32.add
                  i32.const 16384
                  local.get 3
                  i32.load offset=428
                  call_indirect (type 2)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.load offset=56
                  call_indirect (type 1)
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=48
                  call_indirect (type 1)
                  call $fn_568
                  local.set 4
                  local.get 1
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 3
                  i32.const 1312
                  i32.add
                  i32.const 36160
                  i32.const 36064
                  local.get 4
                  i32.const 0
                  i32.const 0
                  local.get 3
                  i32.load offset=1308
                  call_indirect (type 11)
                end
                local.get 8
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 9
                  local.get 7
                  i32.shr_u
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    local.get 2
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    local.get 7
                    i32.const 36160
                    i32.const 1
                    call $fn_1582
                    local.get 1
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 3
                    i32.const 432
                    i32.add
                    i32.const 16384
                    local.get 3
                    i32.load offset=428
                    call_indirect (type 2)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    local.tee 3
                    local.get 3
                    i32.load
                    i32.load offset=48
                    call_indirect (type 1)
                    call $fn_568
                    local.set 4
                    local.get 1
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 3
                    i32.const 1312
                    i32.add
                    i32.const 36160
                    i32.const 36064
                    local.get 4
                    i32.const 0
                    i32.const 0
                    local.get 3
                    i32.load offset=1308
                    call_indirect (type 11)
                  end
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              i32.const 0
              i32.store offset=808
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=20
            local.set 5
            local.get 11
            i32.load offset=184
            local.set 7
            local.get 1
            i32.load offset=8
            i32.load offset=12
            i32.load offset=100
            local.tee 4
            i32.const 1
            i32.sub
            local.tee 6
            local.get 1
            i32.load offset=80
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 3
              i32.const 32
              i32.add
              local.get 4
              i32.const 33983
              i32.add
              local.get 3
              i32.load offset=28
              call_indirect (type 2)
              local.get 1
              local.get 6
              i32.store offset=80
            end
            local.get 6
            local.get 1
            i32.load offset=824
            i32.ge_u
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=820
            local.get 6
            i32.const 24
            i32.mul
            i32.add
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 7
              i32.const 3553
              i32.eq
              br_if 0 (;@5;)
              drop
              local.get 7
              i32.const 36197
              i32.ne
              if  ;; label = @6
                i32.const 1
                local.get 7
                i32.const 34037
                i32.eq
                br_if 1 (;@5;)
                drop
                local.get 11
                i32.const 191
                i32.store offset=20
                local.get 11
                i32.const 43103
                i32.store offset=16
                i32.const 124004
                local.get 11
                i32.const 16
                i32.add
                call $fn_231
                unreachable
              end
              i32.const 2
            end
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            i32.const 1
            i32.store8 offset=4
            local.get 3
            i32.const 0
            i32.store
            local.get 1
            i32.load offset=72
            i32.load offset=4
            local.tee 3
            i32.const 232
            i32.add
            local.get 7
            local.get 5
            local.get 3
            i32.load offset=228
            call_indirect (type 4)
            local.get 11
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=88 align=8
            local.get 11
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=32 align=8
            local.get 11
            local.get 11
            i64.load offset=176
            local.tee 17
            i64.store offset=104
            local.get 11
            local.get 17
            i64.store offset=48
            local.get 1
            local.get 11
            i32.load offset=192
            local.get 11
            i32.const 48
            i32.add
            local.get 11
            i32.load offset=184
            local.get 11
            i32.const 32
            i32.add
            local.get 9
            call $fn_6049
            drop
          end
          local.get 0
          local.get 2
          i32.store
          br 2 (;@1;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 11
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 11705
  ;; Public source: portable::lowp::bt709_luminance_or_luma_to_alpha(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 774
  (func $fn_11705 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    v128.const i32x4 0x00b700b7 0x00b700b7 0x00b700b7 0x00b700b7
    i16x8.mul
    local.get 3
    v128.const i32x4 0x00360036 0x00360036 0x00360036 0x00360036
    i16x8.mul
    i16x8.add
    local.get 5
    v128.const i32x4 0x00130013 0x00130013 0x00130013 0x00130013
    i16x8.mul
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
  ;; Function 11706
  ;; Initial table slot: 8986
  (func $fn_11706 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 5
    i32.load
    local.tee 5
    i32.const 140
    i32.add
    local.set 7
    local.get 0
    i32.load offset=12
    local.tee 9
    if  ;; label = @1
      local.get 0
      local.get 9
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=12
    end
    block  ;; label = @1
      local.get 7
      local.get 7
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=720
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 5
        i32.const 112
        i32.add
        local.get 0
        i32.load offset=712
        i32.const 0
        local.get 5
        i32.load offset=108
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store offset=716
        local.get 0
        i32.const 1
        i32.store8 offset=720
        br 1 (;@1;)
      end
      local.get 5
      i32.load offset=124
      local.get 0
      i32.load offset=716
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 7
      i32.const 112
      i32.add
      local.get 0
      i32.load offset=712
      local.get 5
      i32.load offset=164
      local.get 7
      i32.load offset=108
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=720
      local.get 0
      local.get 5
      i32.load offset=124
      i32.store offset=716
    end
    local.get 2
    i32.load offset=8
    local.set 5
    local.get 2
    i32.load
    local.set 7
    local.get 8
    local.get 2
    v128.load align=4
    v128.store align=8
    local.get 0
    local.get 1
    local.get 8
    local.get 3
    local.get 4
    local.get 6
    local.get 5
    local.get 7
    i32.sub
    call $fn_6050
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11707
  ;; Initial table slot: 8985
  (func $fn_11707 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        call $fn_568
        i32.const 36197
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $fn_568
        local.set 10
        local.get 1
        i32.load offset=20
        local.set 11
        local.get 0
        i32.load offset=8
        i32.load offset=12
        i32.load offset=100
        local.tee 12
        i32.const 1
        i32.sub
        local.tee 8
        local.get 0
        i32.load offset=80
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 13
          i32.const 32
          i32.add
          local.get 12
          i32.const 33983
          i32.add
          local.get 13
          i32.load offset=28
          call_indirect (type 2)
          local.get 0
          local.get 8
          i32.store offset=80
        end
        local.get 8
        local.get 0
        i32.load offset=824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=820
        local.get 8
        i32.const 24
        i32.mul
        i32.add
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 10
          i32.const 3553
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 10
          i32.const 36197
          i32.ne
          if  ;; label = @4
            i32.const 1
            local.get 10
            i32.const 34037
            i32.eq
            br_if 1 (;@3;)
            drop
            local.get 9
            i32.const 191
            i32.store offset=4
            local.get 9
            i32.const 43103
            i32.store
            i32.const 124004
            local.get 9
            call $fn_231
            unreachable
          end
          i32.const 2
        end
        i32.const 3
        i32.shl
        i32.add
        local.tee 8
        i32.const 1
        i32.store8 offset=4
        local.get 8
        i32.const 0
        i32.store
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 8
        i32.const 232
        i32.add
        local.get 10
        local.get 11
        local.get 8
        i32.load offset=228
        call_indirect (type 4)
        local.get 5
        i32.load
        local.tee 5
        i32.const 140
        i32.add
        local.set 10
        local.get 0
        i32.load offset=12
        local.tee 8
        if  ;; label = @3
          local.get 0
          local.get 8
          local.get 0
          i32.load
          i32.load offset=152
          call_indirect (type 2)
          local.get 0
          i32.const 0
          i32.store offset=12
        end
        block  ;; label = @3
          local.get 10
          local.get 10
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          if  ;; label = @4
            local.get 0
            i32.load8_u offset=708
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 5
            i32.const 112
            i32.add
            local.get 0
            i32.load offset=700
            i32.const 0
            local.get 5
            i32.load offset=108
            call_indirect (type 4)
            local.get 0
            i32.const 0
            i32.store offset=704
            local.get 0
            i32.const 1
            i32.store8 offset=708
            br 1 (;@3;)
          end
          local.get 5
          i32.load offset=124
          local.get 0
          i32.load offset=704
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 10
          i32.const 112
          i32.add
          local.get 0
          i32.load offset=700
          local.get 5
          i32.load offset=164
          local.get 10
          i32.load offset=108
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=708
          local.get 0
          local.get 5
          i32.load offset=124
          i32.store offset=704
        end
        local.get 4
        i32.const 37
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=8
        local.get 2
        i32.load
        local.tee 5
        i32.sub
        local.tee 10
        local.get 4
        i32.const 2
        i32.shl
        i32.const 878848
        i32.add
        i32.load
        local.tee 8
        i32.mul
        local.get 7
        i32.eq
        local.tee 11
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 12
          i32.const 2452
          i32.add
          i32.const 3314
          local.get 7
          local.get 8
          i32.div_u
          local.get 12
          i32.load offset=2448
          call_indirect (type 4)
        end
        local.get 1
        i32.load offset=24
        local.set 7
        local.get 9
        i32.const 0
        i32.store offset=12
        local.get 9
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.load offset=72
        i32.load offset=84
        local.get 7
        local.get 3
        local.get 4
        local.get 9
        i32.const 12
        i32.add
        local.get 9
        i32.const 8
        i32.add
        call $fn_6084
        local.get 9
        i32.load offset=12
        i32.const 0
        i32.ne
        local.get 9
        i32.load offset=8
        i32.const 0
        i32.ne
        i32.and
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 3
        i32.const 2452
        i32.add
        i32.const 3317
        i32.const 1
        local.get 3
        i32.load offset=2448
        call_indirect (type 4)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 3
        i32.const 3112
        i32.add
        local.get 1
        call $fn_568
        i32.const 0
        local.get 5
        local.get 2
        i32.load offset=4
        local.tee 1
        local.get 10
        local.get 2
        i32.load offset=12
        local.get 1
        i32.sub
        local.get 9
        i32.load offset=12
        local.get 9
        i32.load offset=8
        local.get 6
        local.get 3
        i32.load offset=3108
        call_indirect (type 36)
        local.get 11
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 2452
        i32.add
        i32.const 3314
        i32.const 0
        local.get 0
        i32.load offset=2448
        call_indirect (type 4)
      end
      local.get 9
      i32.const 16
      i32.add
      global.set 0
      local.get 8
      return
    end
    unreachable)
  ;; Function 11708
  ;; Initial table slot: 8984
  (func $fn_11708 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.tee 6
    i32.const 140
    i32.add
    local.set 7
    local.get 3
    i32.load
    local.set 1
    local.get 0
    i32.load offset=12
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 3
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=12
    end
    block  ;; label = @1
      local.get 7
      local.get 7
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=708
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 3
        i32.const 112
        i32.add
        local.get 0
        i32.load offset=700
        i32.const 0
        local.get 3
        i32.load offset=108
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store offset=704
        local.get 0
        i32.const 1
        i32.store8 offset=708
        br 1 (;@1;)
      end
      local.get 6
      i32.load offset=124
      local.get 0
      i32.load offset=704
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 112
      i32.add
      local.get 0
      i32.load offset=700
      local.get 6
      i32.load offset=164
      local.get 3
      i32.load offset=108
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=708
      local.get 0
      local.get 6
      i32.load offset=124
      i32.store offset=704
    end
    local.get 0
    i32.load offset=12
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 3
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=12
    end
    block  ;; label = @1
      local.get 1
      i32.const 140
      i32.add
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=720
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 1
        i32.const 112
        i32.add
        local.get 0
        i32.load offset=712
        i32.const 0
        local.get 1
        i32.load offset=108
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store offset=716
        local.get 0
        i32.const 1
        i32.store8 offset=720
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=124
      local.get 0
      i32.load offset=716
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 112
      i32.add
      local.get 0
      i32.load offset=712
      local.get 1
      i32.load offset=164
      local.get 3
      i32.load offset=108
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=720
      local.get 0
      local.get 1
      i32.load offset=124
      i32.store offset=716
    end
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 0
    i32.const 612
    i32.add
    i32.const 35052
    i32.const 35051
    local.get 2
    local.get 4
    local.get 5
    local.get 0
    i32.load offset=608
    call_indirect (type 11)
    i32.const 1)
  ;; Function 11709
  ;; Initial table slot: 8983
  (func $fn_11709 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        call $fn_568
        i32.const 36197
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $fn_568
        local.set 8
        local.get 1
        i32.load offset=20
        local.set 10
        local.get 0
        i32.load offset=8
        i32.load offset=12
        i32.load offset=100
        local.tee 11
        i32.const 1
        i32.sub
        local.tee 9
        local.get 0
        i32.load offset=80
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 12
          i32.const 32
          i32.add
          local.get 11
          i32.const 33983
          i32.add
          local.get 12
          i32.load offset=28
          call_indirect (type 2)
          local.get 0
          local.get 9
          i32.store offset=80
        end
        local.get 9
        local.get 0
        i32.load offset=824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=820
        local.get 9
        i32.const 24
        i32.mul
        i32.add
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 8
          i32.const 3553
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 8
          i32.const 36197
          i32.ne
          if  ;; label = @4
            i32.const 1
            local.get 8
            i32.const 34037
            i32.eq
            br_if 1 (;@3;)
            drop
            local.get 7
            i32.const 191
            i32.store offset=4
            local.get 7
            i32.const 43103
            i32.store
            i32.const 124004
            local.get 7
            call $fn_231
            unreachable
          end
          i32.const 2
        end
        i32.const 3
        i32.shl
        i32.add
        local.tee 9
        i32.const 1
        i32.store8 offset=4
        local.get 9
        i32.const 0
        i32.store
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 9
        i32.const 232
        i32.add
        local.get 8
        local.get 10
        local.get 9
        i32.load offset=228
        call_indirect (type 4)
        local.get 0
        i32.load offset=72
        local.set 8
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=84
          i32.load8_u offset=169
          i32.const 32
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 1
          i32.load offset=16
          local.tee 9
          i32.load offset=44
          i32.store offset=56
          local.get 7
          local.get 9
          i64.load offset=36 align=4
          i64.store offset=48
          local.get 1
          i32.load offset=12
          local.set 10
          local.get 9
          i32.load offset=36
          if  ;; label = @4
            local.get 8
            i32.load offset=4
            local.tee 8
            i32.const 3072
            i32.add
            local.get 1
            call $fn_568
            i32.const 33084
            i32.const 0
            local.get 8
            i32.load offset=3068
            call_indirect (type 6)
            local.get 7
            i32.const 0
            i32.store offset=48
          end
          local.get 10
          local.get 9
          i32.load offset=40
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 8
            i32.const 3072
            i32.add
            local.get 1
            call $fn_568
            i32.const 33085
            local.get 10
            local.get 8
            i32.load offset=3068
            call_indirect (type 6)
            local.get 7
            local.get 10
            i32.store offset=48
          end
          local.get 9
          i32.const 0
          local.get 7
          i32.const 48
          i32.add
          local.get 0
          i64.load offset=960
          call $fn_1259
          local.get 0
          i32.load offset=72
          local.set 8
        end
        local.get 8
        i32.load offset=84
        i32.load8_u offset=173
        i32.const 8
        i32.and
        if  ;; label = @3
          local.get 8
          i32.load offset=4
          local.tee 8
          i32.const 1252
          i32.add
          local.get 8
          i32.load offset=1248
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=24
        local.set 8
        local.get 7
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i64.load offset=140 align=4
        i64.store offset=40
        local.get 1
        call $fn_568
        local.set 9
        local.get 7
        local.get 7
        i64.load offset=40
        i64.store offset=32
        local.get 7
        local.get 2
        v128.load align=4
        v128.store offset=16 align=8
        block (result i32)  ;; label = @3
          global.get 0
          i32.const 48
          i32.sub
          local.tee 1
          global.set 0
          local.get 4
          i32.const 37
          i32.lt_u
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            i32.load offset=84
            local.get 8
            local.get 3
            local.get 4
            local.get 1
            i32.const 44
            i32.add
            local.get 1
            i32.const 40
            i32.add
            call $fn_6084
            local.get 1
            i32.load offset=44
            local.tee 2
            i32.const 0
            i32.ne
            local.get 1
            i32.load offset=40
            local.tee 3
            i32.const 0
            i32.ne
            i32.and
            local.tee 8
            if  ;; label = @5
              local.get 4
              i32.const 2
              i32.shl
              i32.const 878848
              i32.add
              i32.load
              local.set 4
              local.get 1
              local.get 1
              i64.load offset=32 align=4
              i64.store offset=24
              local.get 1
              local.get 7
              v128.load offset=16 align=4
              v128.store offset=8 align=8
              local.get 0
              local.get 9
              local.get 1
              i32.const 8
              i32.add
              local.get 2
              local.get 3
              local.get 4
              local.get 5
              local.get 6
              call $fn_6051
            end
            local.get 1
            i32.const 48
            i32.add
            global.set 0
            local.get 8
            br 1 (;@3;)
          end
          unreachable
        end
        local.set 8
      end
      local.get 7
      i32.const -64
      i32.sub
      global.set 0
      local.get 8
      return
    end
    unreachable)
  ;; Function 11710
  ;; Initial table slot: 8980
  (func $fn_11710 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store8 offset=156
    local.get 3
    i32.const 0
    i32.store offset=152
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.const 148
      i32.add
      call $fn_6090
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.load8_u
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 2
          i32.const 24
          i32.add
          local.get 2
          i32.load offset=24
          i32.load offset=12
          call_indirect (type 1)
        else
          i32.const 0
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=72
        i32.load offset=84
        i32.load8_u offset=22
        i32.const 128
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      i32.const 40
      i32.add
      local.tee 7
      local.get 2
      call $via_make_onscreen_gl_surface_1868
      local.get 7
      call $fn_485
      local.set 10
      local.get 7
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 7
        local.get 7
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 7
      i32.const 0
      i32.store8 offset=80
      local.get 2
      i32.load offset=12
      local.get 1
      i32.load offset=72
      i32.load offset=84
      local.get 10
      call $fn_2724
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=72
      i32.load offset=84
      local.get 2
      i32.load offset=12
      local.get 10
      call $fn_6081
      local.set 7
      local.get 3
      i32.const 0
      i32.store offset=52
      local.get 3
      local.get 7
      i32.store offset=56
      local.get 3
      i32.const 0
      i32.store8 offset=44
      local.get 3
      local.get 3
      i32.load offset=148
      local.tee 4
      i32.const 0
      local.get 7
      i32.const 2
      i32.lt_s
      local.tee 9
      select
      i32.store offset=48
      local.get 3
      i32.const 0
      local.get 4
      local.get 9
      select
      i32.store offset=40
      local.get 3
      local.get 2
      i32.load offset=4
      i32.store offset=28
      local.get 3
      local.get 2
      i32.load offset=8
      i32.store offset=32
      local.get 2
      i32.load offset=16
      local.get 2
      i32.load8_u
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 24
        i32.add
        local.get 2
        i32.load offset=24
        i32.load offset=12
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.set 2
      local.get 3
      i32.const 29
      i32.store offset=24
      local.get 3
      i32.const 31138
      i32.store offset=20
      local.get 3
      local.get 3
      i64.load offset=20 align=4
      i64.store offset=8
      local.get 1
      local.set 9
      global.get 0
      i32.const 48
      i32.sub
      local.tee 6
      global.set 0
      local.tee 1
      if  ;; label = @2
        local.get 3
        i64.load offset=28 align=4
        local.set 11
        i32.const 200
        call $allocate_or_abort_207
        local.get 6
        i32.const 23
        i32.store offset=44
        local.get 6
        i32.const 41629
        i32.store offset=40
        local.get 6
        local.get 6
        i64.load offset=40 align=4
        i64.store offset=16
        local.get 9
        local.get 6
        i32.const 16
        i32.add
        call $fn_1260
        local.tee 5
        i32.const 0
        i32.store offset=156
        local.get 5
        i32.const 0
        i32.store8 offset=152
        local.get 5
        i32.const 0
        i32.store offset=148
        local.get 5
        local.get 11
        i64.store offset=140 align=4
        local.get 5
        i32.const 0
        i32.store8 offset=168
        local.get 5
        local.get 7
        i32.store offset=164
        local.get 5
        i32.const 1
        i32.store8 offset=160
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=172 align=4
        local.get 5
        i32.const 0
        i32.store8 offset=188
        local.get 5
        i32.const 0
        i32.store offset=196
        local.get 5
        i32.const 27
        i32.const 26
        i32.const 0
        local.get 1
        i32.const 16
        i32.eq
        select
        local.get 1
        i32.const 8
        i32.eq
        select
        i32.store offset=192
        local.get 5
        i32.const 1850716
        i32.store
        local.get 5
        i32.const 1
        call $fn_1830
      end
      i32.const 208
      call $allocate_or_abort_207
      local.set 8
      local.get 6
      local.get 5
      i32.store offset=36
      local.get 6
      local.get 3
      i64.load offset=8 align=4
      local.tee 11
      i64.store offset=8
      local.get 6
      local.get 11
      i64.store offset=24
      global.get 0
      i32.const 48
      i32.sub
      local.tee 4
      global.set 0
      local.get 4
      local.get 6
      i64.load offset=8 align=4
      local.tee 11
      i64.store offset=16
      local.get 4
      local.get 11
      i64.store offset=40
      local.get 8
      i32.const 48
      i32.add
      local.get 9
      local.get 4
      i32.const 16
      i32.add
      call $fn_1260
      local.tee 9
      i32.const 1835004
      i32.store
      local.get 3
      i64.load offset=28 align=4
      local.set 12
      local.get 8
      i32.const 0
      i32.store offset=204
      local.get 8
      local.get 2
      i32.store8 offset=200
      local.get 8
      i32.const 0
      i32.store offset=196
      local.get 8
      local.get 12
      i64.store offset=188 align=4
      local.get 4
      local.get 11
      i64.store offset=32
      local.get 6
      i32.load offset=36
      local.set 1
      local.get 6
      i32.const 0
      i32.store offset=36
      local.get 4
      local.get 1
      i32.store offset=28
      local.get 4
      local.get 4
      i64.load offset=32
      i64.store offset=8
      local.get 8
      i32.const 1850996
      local.get 7
      local.get 4
      i32.const 28
      i32.add
      call $fn_3862
      local.set 1
      block  ;; label = @2
        local.get 4
        i32.load offset=28
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $fn_241
      end
      local.get 1
      i32.const 1850796
      i32.store
      local.get 9
      i32.const 1850924
      i32.store
      local.get 1
      i32.const 0
      i32.store8 offset=38
      local.get 1
      i32.const 0
      i32.store16 offset=36
      local.get 1
      i32.const 0
      i32.store offset=16
      local.get 1
      local.get 3
      i32.load offset=40
      local.tee 2
      i32.store offset=20
      local.get 1
      local.get 3
      i32.load offset=48
      local.tee 7
      i32.store offset=24
      local.get 1
      local.get 3
      i32.load offset=52
      i32.store offset=28
      local.get 3
      i32.load8_u offset=44
      local.set 5
      local.get 1
      local.get 10
      i32.store offset=32
      local.get 1
      local.get 5
      i32.store8 offset=39
      local.get 1
      local.get 3
      i32.load offset=56
      i32.store offset=40
      local.get 2
      local.get 7
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 8
        local.get 8
        i32.load offset=196
        i32.const 2
        i32.or
        i32.store offset=196
      end
      local.get 9
      i32.const 0
      call $fn_3703
      local.get 4
      i32.const 48
      i32.add
      global.set 0
      local.get 3
      local.get 1
      i32.store offset=36
      block  ;; label = @2
        local.get 6
        i32.load offset=36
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
        call $fn_241
      end
      local.get 6
      i32.const 48
      i32.add
      global.set 0
      local.get 0
      local.get 3
      i32.load offset=36
      i32.store
    end
    local.get 3
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 11711
  ;; Public source: portable::lowp::alpha_to_red_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 773
  (func $fn_11711 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 10
    local.get 8
    local.get 9
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11712
  ;; Initial table slot: 8979
  (func $fn_11712 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load offset=72
    i32.load offset=84
    local.set 7
    local.get 6
    i32.const 0
    i32.store8 offset=48
    local.get 6
    i32.const 0
    i32.store offset=44
    local.get 2
    i32.load8_u
    local.get 2
    i32.load offset=28
    i32.eqz
    i32.and
    local.tee 8
    if  ;; label = @1
      local.get 6
      local.get 2
      i64.load offset=44 align=4
      i64.store offset=36 align=4
      local.get 6
      local.get 2
      i64.load offset=49 align=1
      i64.store offset=41 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=40
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=44
          local.tee 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load8_u offset=48
          local.tee 10
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.load8_u offset=22
            i32.const 128
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          i64.load offset=4 align=4
          local.set 13
          local.get 6
          local.get 8
          i32.store offset=68
          local.get 6
          local.get 6
          i32.load offset=36
          local.tee 8
          i32.store offset=64
          local.get 6
          local.get 13
          i64.store offset=56 align=4
          local.get 6
          local.get 9
          call $fn_1153
          local.tee 9
          i32.store offset=72
          local.get 6
          local.get 10
          local.get 7
          i32.load offset=168
          local.tee 11
          i32.const 64
          i32.and
          i32.const 6
          i32.shr_u
          i32.or
          i32.store8 offset=77
          local.get 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const 3553
          i32.eq
          br_if 1 (;@2;)
          local.get 8
          i32.const 34037
          i32.ne
          if  ;; label = @4
            local.get 8
            i32.const 36197
            i32.ne
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=12
            i32.load8_u offset=20
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.const 0
            i32.store
            br 3 (;@1;)
          end
          local.get 11
          i32.const 4096
          i32.and
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      local.get 4
      i32.const 0
      i32.ne
      i32.store8 offset=76
      local.get 1
      local.get 6
      i32.const 56
      i32.add
      local.get 7
      local.get 3
      local.get 9
      call $fn_6081
      local.tee 3
      local.get 6
      i32.const 36
      i32.add
      call $fn_6052
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.load8_u offset=24
      local.set 10
      local.get 2
      i32.load offset=60
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 6
      local.get 4
      i32.store offset=28
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 6
      local.get 2
      i32.load offset=16
      local.get 2
      i32.load8_s offset=23
      local.tee 7
      local.get 7
      i32.const 0
      i32.lt_s
      local.tee 7
      select
      i32.store offset=24
      local.get 6
      local.get 4
      local.get 2
      i32.const 12
      i32.add
      local.get 7
      select
      i32.store offset=20
      local.get 6
      local.get 6
      i64.load offset=20 align=4
      i64.store offset=8
      local.get 6
      i32.const 36
      i32.add
      local.set 11
      global.get 0
      i32.const 32
      i32.sub
      local.tee 4
      global.set 0
      i32.const 240
      call $allocate_or_abort_207
      local.set 7
      local.get 6
      i32.load offset=28
      local.set 2
      local.get 6
      i32.const 0
      i32.store offset=28
      local.get 4
      local.get 2
      i32.store offset=28
      local.get 4
      local.get 6
      i64.load offset=8 align=4
      local.tee 13
      i64.store offset=8
      local.get 4
      local.get 13
      i64.store offset=16
      global.get 0
      i32.const -64
      i32.add
      local.tee 2
      global.set 0
      local.get 6
      i32.const 56
      i32.add
      local.tee 8
      i32.load8_u offset=21
      local.set 12
      local.get 2
      local.get 4
      i64.load offset=8 align=4
      local.tee 13
      i64.store offset=24
      local.get 2
      local.get 13
      i64.store offset=56
      local.get 7
      i32.const 80
      i32.add
      local.get 1
      local.get 2
      i32.const 24
      i32.add
      call $fn_1260
      local.tee 9
      i32.const 1835004
      i32.store
      local.get 8
      i64.load align=4
      local.set 14
      local.get 7
      i32.const 0
      i32.store offset=236
      local.get 7
      local.get 12
      i32.store8 offset=232
      local.get 7
      i32.const 0
      i32.store offset=228
      local.get 7
      local.get 14
      i64.store offset=220 align=4
      local.get 4
      i32.load offset=28
      local.set 1
      local.get 4
      i32.const 0
      i32.store offset=28
      local.get 2
      local.get 13
      i64.store offset=40
      local.get 2
      local.get 1
      i32.store offset=52
      local.get 2
      local.get 13
      i64.store offset=16
      local.get 7
      local.get 8
      local.get 2
      i32.const 52
      i32.add
      local.get 10
      local.get 2
      i32.const 16
      i32.add
      call $fn_6088
      local.set 1
      block  ;; label = @2
        local.get 2
        i32.load offset=52
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        call $free
      end
      local.get 8
      i32.load8_u offset=21
      drop
      local.get 8
      i32.load offset=16
      local.set 7
      local.get 2
      local.get 4
      i64.load offset=8 align=4
      local.tee 13
      i64.store offset=8
      local.get 2
      local.get 13
      i64.store offset=32
      local.get 1
      i32.const 32
      i32.add
      local.get 7
      local.get 3
      local.get 11
      local.get 2
      i32.const 8
      i32.add
      call $fn_6055
      local.get 1
      i32.const 1851212
      i32.store
      local.get 9
      i32.const 1851412
      i32.store
      i32.const 1851284
      i32.store
      local.get 9
      local.get 5
      call $fn_3703
      local.get 2
      i32.const -64
      i32.sub
      global.set 0
      local.get 6
      local.get 1
      i32.store offset=32
      block  ;; label = @2
        local.get 4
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
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 6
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
      local.get 6
      i32.load offset=32
      local.tee 1
      i32.const 1
      i32.store8 offset=29
      local.get 0
      local.get 1
      i32.store
    end
    local.get 6
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 11713
  ;; Initial table slot: 8978
  (func $fn_11713 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=72
    i32.load offset=84
    local.set 7
    local.get 5
    i32.const 0
    i32.store8 offset=60
    local.get 5
    i32.const 0
    i32.store offset=56
    local.get 2
    i32.load8_u
    local.get 2
    i32.load offset=28
    i32.eqz
    i32.and
    local.tee 6
    if  ;; label = @1
      local.get 5
      local.get 2
      i64.load offset=44 align=4
      i64.store offset=48 align=4
      local.get 5
      local.get 2
      i64.load offset=49 align=1
      i64.store offset=53 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=52
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=56
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load8_u offset=60
          local.tee 9
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.load8_u offset=22
            i32.const 128
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          i64.load offset=4 align=4
          local.set 10
          local.get 5
          local.get 6
          i32.store offset=36
          local.get 5
          local.get 5
          i32.load offset=48
          local.tee 6
          i32.store offset=32
          local.get 5
          local.get 10
          i64.store offset=24 align=4
          local.get 5
          local.get 8
          call $fn_1153
          local.tee 8
          i32.store offset=40
          local.get 5
          local.get 9
          local.get 7
          i32.load offset=168
          i32.const 64
          i32.and
          i32.const 6
          i32.shr_u
          i32.or
          i32.store8 offset=45
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 3553
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      local.get 3
      i32.const 0
      i32.ne
      i32.store8 offset=44
      local.get 2
      i32.load8_u offset=24
      i32.const 1
      i32.shl
      i32.const 2
      i32.and
      local.set 7
      local.get 2
      i32.load offset=60
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 5
      local.get 3
      i32.store offset=20
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 5
      local.get 2
      i32.load offset=16
      local.get 2
      i32.load8_s offset=23
      local.tee 6
      local.get 6
      i32.const 0
      i32.lt_s
      local.tee 6
      select
      i32.store offset=16
      local.get 5
      local.get 3
      local.get 2
      i32.const 12
      i32.add
      local.get 6
      select
      i32.store offset=12
      local.get 5
      local.get 5
      i64.load offset=12 align=4
      i64.store
      local.get 5
      i32.const 48
      i32.add
      local.get 1
      local.get 7
      local.get 5
      i32.const 24
      i32.add
      local.get 5
      i32.const 20
      i32.add
      local.get 4
      i32.const 0
      local.get 5
      call $fn_6086
      local.get 5
      i32.load offset=48
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=48
      local.get 0
      local.get 1
      i32.store
      local.get 5
      i32.load offset=20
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
    local.get 5
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 11714
  ;; Initial table slot: 8977
  (func $fn_11714 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load offset=72
    i32.load offset=84
    local.set 8
    local.get 6
    i32.const 0
    i32.store8 offset=28
    local.get 6
    i32.const 0
    i32.store offset=24
    local.get 2
    i32.load8_u
    local.get 2
    i32.load offset=28
    i32.eqz
    i32.and
    local.tee 7
    if  ;; label = @1
      local.get 6
      local.get 2
      i64.load offset=44 align=4
      i64.store offset=16 align=4
      local.get 6
      local.get 2
      i64.load offset=49 align=1
      i64.store offset=21 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=20
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=24
          local.tee 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load8_u offset=28
          local.tee 10
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 8
            i32.load8_u offset=22
            i32.const 128
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 2
          i64.load offset=4 align=4
          local.set 12
          local.get 6
          local.get 7
          i32.store offset=148
          local.get 6
          local.get 6
          i32.load offset=16
          local.tee 7
          i32.store offset=144
          local.get 6
          local.get 12
          i64.store offset=136 align=4
          local.get 6
          local.get 9
          call $fn_1153
          local.tee 9
          i32.store offset=152
          local.get 6
          local.get 10
          local.get 8
          i32.load offset=168
          local.tee 11
          i32.const 64
          i32.and
          i32.const 6
          i32.shr_u
          i32.or
          i32.store8 offset=157
          local.get 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const 3553
          i32.eq
          br_if 1 (;@2;)
          local.get 7
          i32.const 34037
          i32.ne
          if  ;; label = @4
            local.get 7
            i32.const 36197
            i32.ne
            br_if 1 (;@3;)
            local.get 8
            i32.load offset=12
            i32.load8_u offset=20
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 11
          i32.const 4096
          i32.and
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      local.get 3
      i32.const 0
      i32.ne
      i32.store8 offset=156
      local.get 2
      i32.load8_u offset=24
      i32.const 1
      i32.shl
      i32.const 2
      i32.and
      local.set 8
      local.get 2
      i32.load offset=60
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 6
      local.get 3
      i32.store offset=128
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 6
      local.get 2
      i32.load offset=16
      local.get 2
      i32.load8_s offset=23
      local.tee 7
      local.get 7
      i32.const 0
      i32.lt_s
      local.tee 7
      select
      i32.store offset=124
      local.get 6
      local.get 3
      local.get 2
      i32.const 12
      i32.add
      local.get 7
      select
      i32.store offset=120
      local.get 6
      local.get 6
      i64.load offset=120 align=4
      i64.store offset=8
      local.get 6
      i32.const 132
      i32.add
      local.get 1
      local.get 8
      local.get 6
      i32.const 136
      i32.add
      local.get 6
      i32.const 128
      i32.add
      local.get 4
      local.get 5
      local.get 6
      i32.const 8
      i32.add
      call $fn_6086
      block  ;; label = @2
        local.get 6
        i32.load offset=128
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        call $free
      end
      local.get 1
      i32.load offset=72
      i32.load offset=84
      local.set 3
      local.get 6
      i32.const 16
      i32.add
      local.tee 1
      local.get 2
      call $fn_1077
      local.get 3
      local.get 1
      i32.const 1
      local.get 3
      i32.load
      i32.load offset=32
      call_indirect (type 5)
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
      local.get 6
      i32.load offset=132
      local.set 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=29
      end
      local.get 0
      local.get 1
      i32.store
    end
    local.get 6
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 11715
  ;; Initial table slot: 8973
  (func $fn_11715 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 1024
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 932
      i32.add
      i32.const 2929
      local.get 2
      i32.load offset=928
      call_indirect (type 2)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 912
      i32.add
      i32.const 0
      local.get 2
      i32.load offset=908
      call_indirect (type 2)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 932
      i32.add
      i32.const 2884
      local.get 2
      i32.load offset=928
      call_indirect (type 2)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 1352
      i32.add
      i32.const 2305
      local.get 2
      i32.load offset=1348
      call_indirect (type 2)
      local.get 0
      i32.const 2
      i32.store offset=804
      local.get 0
      i32.const 0
      i32.store8 offset=720
      local.get 0
      i32.const 0
      i32.store offset=716
      local.get 0
      i32.const 0
      i32.store8 offset=708
      local.get 0
      i32.const 0
      i32.store offset=704
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 2132
      i32.add
      f32.const 0x1p+0 (;=1;)
      local.get 2
      i32.load offset=2128
      call_indirect (type 20)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 932
      i32.add
      i32.const 3024
      local.get 2
      i32.load offset=928
      call_indirect (type 2)
      local.get 0
      v128.const i32x4 0x7fc00000 0x7fc00000 0x7fc00000 0x7fc00000
      v128.store offset=828 align=4
    end
    local.get 1
    i32.const 16
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 2
      i32.load offset=84
      i32.load8_u offset=171
      i32.const 4
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 2
        i32.const 1152
        i32.add
        i32.const 32925
        local.get 2
        i32.load offset=1148
        call_indirect (type 2)
      end
      local.get 0
      i32.const 2
      i32.store offset=764
    end
    local.get 0
    i32.const 255
    i32.store8 offset=952
    local.get 0
    i32.const -1
    i32.store offset=80
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        i32.load offset=12
        i32.load offset=100
        local.tee 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=820
          local.set 5
          local.get 0
          i32.load offset=824
          local.set 6
          loop  ;; label = @4
            local.get 3
            local.get 6
            i32.eq
            br_if 3 (;@1;)
            local.get 5
            local.get 3
            i32.const 24
            i32.mul
            i32.add
            local.tee 2
            i32.const 0
            i32.store offset=16
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.const 0
            i32.store
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=968
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=36
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        i32.const 3
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=28
        i32.const 0
        local.get 2
        memory.fill
      end
      local.get 1
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.store offset=760
        local.get 0
        i32.const 0
        i32.store8 offset=756
        local.get 0
        i32.const 16
        i32.store8 offset=738
        local.get 0
        i32.const 4114
        i32.store16 offset=736
      end
      local.get 1
      i32.const 4
      i32.and
      if  ;; label = @2
        local.get 0
        i64.const -1
        i64.store offset=168
        local.get 0
        i32.const 2
        i32.store offset=112
        local.get 0
        i64.const -1
        i64.store offset=116 align=4
        local.get 0
        i64.const -1
        i64.store offset=176
        local.get 0
        i64.const -1
        i64.store offset=124 align=4
        local.get 0
        i32.const -1
        i32.store offset=132
      end
      local.get 1
      i32.const 64
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.store offset=800
        local.get 0
        local.get 0
        i32.load offset=772
        i32.const 32
        i32.or
        i32.store offset=772
      end
      local.get 1
      i32.const 32
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=188
        block  ;; label = @3
          local.get 0
          i32.load offset=644
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=640
          local.set 6
          i32.const 0
          local.set 2
          local.get 5
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 5
            i32.const 2147483644
            i32.and
            local.set 7
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 6
              local.get 2
              i32.const 28
              i32.mul
              i32.add
              local.tee 4
              i32.const 0
              i32.store
              local.get 4
              i64.const 4294967295
              i64.store offset=24 align=4
              local.get 4
              i32.const 0
              i32.store8 offset=4
              local.get 4
              i64.const 4294967295
              i64.store offset=52 align=4
              local.get 4
              i32.const 0
              i32.store8 offset=32
              local.get 4
              i32.const -1
              i32.store offset=108
              local.get 4
              i64.const 4294967295
              i64.store offset=80 align=4
              local.get 4
              i32.const 0
              i32.store8 offset=60
              local.get 4
              i32.const 0
              i32.store8 offset=88
              local.get 2
              i32.const 4
              i32.add
              local.set 2
              local.get 3
              i32.const 4
              i32.add
              local.tee 3
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 3
          i32.and
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 6
            local.get 2
            i32.const 28
            i32.mul
            i32.add
            local.tee 4
            i32.const -1
            i32.store offset=24
            local.get 4
            i32.const 0
            i32.store
            local.get 4
            i32.const 0
            i32.store8 offset=4
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 0
        i32.store8 offset=657
        local.get 0
        i32.load offset=660
        local.tee 4
        if  ;; label = @3
          i32.const 0
          local.set 3
          i32.const 0
          local.set 6
          i32.const 0
          local.set 7
          block  ;; label = @4
            local.get 4
            i32.load offset=456
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=452
            local.set 8
            local.get 5
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 5
              i32.const 2147483644
              i32.and
              local.set 9
              loop  ;; label = @6
                local.get 8
                local.get 3
                i32.const 28
                i32.mul
                i32.add
                local.tee 2
                i32.const 0
                i32.store
                local.get 2
                i64.const 4294967295
                i64.store offset=24 align=4
                local.get 2
                i32.const 0
                i32.store8 offset=4
                local.get 2
                i64.const 4294967295
                i64.store offset=52 align=4
                local.get 2
                i32.const 0
                i32.store8 offset=32
                local.get 2
                i32.const -1
                i32.store offset=108
                local.get 2
                i64.const 4294967295
                i64.store offset=80 align=4
                local.get 2
                i32.const 0
                i32.store8 offset=60
                local.get 2
                i32.const 0
                i32.store8 offset=88
                local.get 3
                i32.const 4
                i32.add
                local.set 3
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.const 3
            i32.and
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 8
              local.get 3
              i32.const 28
              i32.mul
              i32.add
              local.tee 2
              i32.const -1
              i32.store offset=24
              local.get 2
              i32.const 0
              i32.store
              local.get 2
              i32.const 0
              i32.store8 offset=4
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 0
          i32.store offset=472
          local.get 4
          i32.const 0
          i32.store8 offset=469
        end
        local.get 0
        i32.const 0
        i32.store8 offset=696
        local.get 0
        i32.const 0
        i32.store offset=692
        local.get 0
        i32.const 0
        i32.store8 offset=684
        local.get 0
        i32.const 0
        i32.store offset=680
        local.get 0
        i32.const 0
        i32.store8 offset=672
        local.get 0
        i32.const 0
        i32.store offset=668
      end
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store offset=844
        local.get 0
        i32.const 2
        i32.store offset=816
        local.get 0
        i32.const 0
        i32.store offset=808
        local.get 0
        i32.load offset=8
        i32.load8_u offset=87
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=108
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 0
        i32.const 1
        i32.store8 offset=108
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 1412
        i32.add
        i32.const 1
        local.get 3
        i32.const 12
        i32.add
        local.tee 4
        local.get 2
        i32.load offset=1408
        call_indirect (type 4)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 1472
        i32.add
        i32.const 1
        local.get 3
        i32.const 8
        i32.add
        local.get 2
        i32.load offset=1468
        call_indirect (type 4)
        block  ;; label = @3
          local.get 3
          i32.load offset=12
          local.tee 2
          i32.const 0
          local.get 3
          i32.load offset=8
          local.tee 5
          select
          i32.eqz
          if  ;; label = @4
            local.get 2
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 752
              i32.add
              i32.const 1
              local.get 4
              local.get 2
              i32.load offset=748
              call_indirect (type 4)
              local.get 3
              i32.load offset=8
            else
              local.get 5
            end
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 2
            i32.const 812
            i32.add
            i32.const 1
            local.get 3
            i32.const 8
            i32.add
            local.get 2
            i32.load offset=808
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=72
          local.tee 4
          i32.load offset=84
          i32.const -64
          i32.sub
          i32.load8_u offset=184
          i32.const 2
          i32.and
          i32.const 1
          i32.shr_u
          local.set 2
          local.get 4
          i32.load offset=4
          local.tee 4
          i32.const 192
          i32.add
          i32.const 36161
          local.get 3
          i32.load offset=8
          local.get 4
          i32.load offset=188
          call_indirect (type 4)
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 4
          i32.const 2592
          i32.add
          i32.const 36161
          i32.const 32856
          i32.const 32854
          local.get 2
          select
          i32.const 1
          i32.const 1
          local.get 4
          i32.load offset=2588
          call_indirect (type 9)
          local.get 0
          i32.const 0
          i32.store offset=808
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 172
          i32.add
          i32.const 36160
          local.get 3
          i32.load offset=12
          local.get 2
          i32.load offset=168
          call_indirect (type 4)
          local.get 0
          local.get 3
          i32.load offset=12
          i32.store offset=844
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=997
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            i32.load8_u offset=88
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=72
                local.tee 2
                i32.load offset=84
                i32.load offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=4
                local.tee 2
                i32.const 3812
                i32.add
                i32.const 37143
                i32.const 0
                local.get 2
                i32.load offset=3808
                call_indirect (type 5)
                local.set 4
                local.get 0
                i32.load offset=72
                local.set 2
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=4
                local.tee 2
                i32.const 3852
                i32.add
                local.get 4
                i32.const 1
                i32.const 0
                i32.const 0
                local.get 2
                i32.load offset=3848
                call_indirect (type 10)
                drop
                local.get 0
                i32.load offset=72
                i32.load offset=4
                local.tee 2
                i32.const 3892
                i32.add
                local.get 4
                local.get 2
                i32.load offset=3888
                call_indirect (type 2)
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=4
              local.tee 2
              i32.const 1212
              i32.add
              local.get 2
              i32.load offset=1208
              call_indirect (type 0)
            end
            local.get 0
            i32.const 0
            i32.store8 offset=997
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 1292
          i32.add
          i32.const 36160
          i32.const 36064
          i32.const 36161
          local.get 3
          i32.load offset=8
          local.get 2
          i32.load offset=1288
          call_indirect (type 9)
          local.get 0
          local.get 3
          i32.load offset=12
          i32.store offset=104
        end
        local.get 3
        i32.const 16
        i32.add
        global.set 0
      end
      block  ;; label = @2
        local.get 1
        i32.const 128
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        i32.load8_u offset=20
        i32.const 24
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 2452
          i32.add
          i32.const 3314
          i32.const 0
          local.get 3
          i32.load offset=2448
          call_indirect (type 4)
        end
        local.get 0
        i32.load offset=72
        local.tee 3
        i32.load offset=84
        local.tee 2
        i32.load8_u offset=20
        i32.const 32
        i32.and
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 3
          i32.const 2452
          i32.add
          i32.const 3330
          i32.const 0
          local.get 3
          i32.load offset=2448
          call_indirect (type 4)
          local.get 0
          i32.load offset=72
          local.tee 3
          i32.load offset=84
        else
          local.get 2
        end
        i32.load offset=168
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=4
        local.tee 3
        i32.const 2452
        i32.add
        i32.const 37796
        i32.const 0
        local.get 3
        i32.load offset=2448
        call_indirect (type 4)
      end
      block  ;; label = @2
        local.get 1
        i32.const 256
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=88
        local.set 1
        local.get 0
        i64.const 0
        i64.store offset=84 align=4
        local.get 1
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
      local.get 0
      i64.load offset=960
      i64.const 1
      i64.add
      i64.store offset=960
      return
    end
    unreachable)
  ;; Function 11716
  ;; Initial table slot: 8949
  (func $fn_11716 (type 2) (param i32 i32)
    local.get 1
    i32.load offset=76
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 1
    i32.store)
  ;; Function 11717
  ;; Initial table slot: 8947
  (func $fn_11717 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    local.get 1
    call $fn_3923
    block  ;; label = @1
      local.get 1
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=84
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 3632
          i32.add
          i32.const 0
          local.get 2
          i32.load offset=3628
          call_indirect (type 2)
        end
        local.get 0
        i32.load offset=92
        local.tee 2
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_933
        end
        local.get 0
        i32.load offset=96
        local.tee 2
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_933
        end
        local.get 0
        i32.load offset=100
        local.tee 2
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_933
        end
        local.get 0
        i32.load offset=848
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 772
          i32.add
          local.get 2
          local.get 3
          i32.load offset=768
          call_indirect (type 2)
        end
        local.get 0
        i32.load offset=864
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 772
          i32.add
          local.get 2
          local.get 3
          i32.load offset=768
          call_indirect (type 2)
        end
        local.get 0
        i32.load offset=880
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 772
          i32.add
          local.get 2
          local.get 3
          i32.load offset=768
          call_indirect (type 2)
        end
        local.get 0
        i32.load offset=900
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 772
          i32.add
          local.get 2
          local.get 3
          i32.load offset=768
          call_indirect (type 2)
        end
        local.get 0
        i32.load offset=912
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 772
          i32.add
          local.get 2
          local.get 3
          i32.load offset=768
          call_indirect (type 2)
        end
        local.get 0
        i32.load offset=924
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 772
          i32.add
          local.get 2
          local.get 3
          i32.load offset=768
          call_indirect (type 2)
        end
        local.get 0
        i32.load offset=936
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 772
          i32.add
          local.get 2
          local.get 3
          i32.load offset=768
          call_indirect (type 2)
        end
        local.get 0
        i32.load offset=968
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=36
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i64.const 0
        i64.store offset=4 align=4
        local.get 3
        i32.load offset=12
        local.set 4
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 4
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 4
            i32.sub
            local.tee 8
            i32.load
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.set 2
            local.get 5
            i32.const 1
            i32.sub
            i32.const 536870911
            i32.and
            local.tee 5
            i32.const 3
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const 32
              i32.sub
              local.set 9
              local.get 2
              i32.const 24
              i32.sub
              local.set 10
              local.get 2
              i32.const 16
              i32.sub
              local.set 11
              local.get 2
              i32.const 8
              i32.sub
              local.set 12
              local.get 2
              local.get 5
              i32.const 1
              i32.add
              local.tee 13
              i32.const 1073741820
              i32.and
              local.tee 7
              i32.const 3
              i32.shl
              i32.sub
              local.set 2
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 9
                local.get 5
                i32.const 3
                i32.shl
                local.tee 6
                i32.sub
                local.tee 14
                local.get 10
                local.get 6
                i32.sub
                local.tee 15
                local.get 11
                local.get 6
                i32.sub
                local.tee 16
                local.get 12
                local.get 6
                i32.sub
                local.tee 6
                v128.load32_zero
                v128.load32_lane 1
                v128.load32_lane 2
                v128.load32_lane 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                local.tee 17
                i32x4.extract_lane 0
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.store
                end
                local.get 17
                i32x4.extract_lane 1
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 16
                  i32.const 0
                  i32.store
                end
                local.get 17
                i32x4.extract_lane 2
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 15
                  i32.const 0
                  i32.store
                end
                local.get 17
                i32x4.extract_lane 3
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 14
                  i32.const 0
                  i32.store
                end
                local.get 5
                i32.const 4
                i32.add
                local.tee 5
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 7
              local.get 13
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 2
              i32.const 8
              i32.sub
              local.tee 2
              i32.load
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store
              end
              local.get 2
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 8
          call $free
        end
        local.get 3
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.load offset=16
            local.set 4
            block  ;; label = @5
              local.get 2
              i32.load offset=12
              local.tee 5
              if  ;; label = @6
                local.get 5
                local.get 4
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 3
              local.get 4
              i32.store offset=16
            end
            block  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 4
                local.get 5
                i32.store offset=12
                br 1 (;@5;)
              end
              local.get 3
              local.get 5
              i32.store offset=20
            end
            local.get 2
            i64.const 0
            i64.store offset=12 align=4
            local.get 2
            i32.load offset=4
            if  ;; label = @5
              local.get 2
              i32.load offset=8
              local.tee 4
              i32.const 832
              i32.add
              i32.const 1
              local.get 2
              i32.const 4
              i32.add
              local.get 4
              i32.load offset=828
              call_indirect (type 4)
            end
            local.get 2
            call $free
            local.get 3
            i32.load offset=16
            local.tee 2
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.load offset=36
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 3
        i32.shl
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=28
        i32.const 0
        local.get 2
        memory.fill
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=76
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.load offset=28
        local.tee 2
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.load offset=152
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store offset=32
            end
            local.get 2
            i32.load offset=160
            local.tee 2
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 12
        i32.add
        call $fn_6062
      end
      local.get 0
      i32.load offset=968
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=4
          local.get 2
          i32.load offset=16
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.load offset=28
      local.set 2
      local.get 3
      i32.const 0
      i32.store offset=28
      local.get 2
      if  ;; label = @2
        local.get 2
        call $free
      end
      local.get 3
      i32.const 0
      i32.store offset=36
    end
    local.get 0
    i32.load offset=88
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=88
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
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
    end
    local.get 0
    i32.load offset=76
    call $fn_6061
    local.get 0
    i32.load offset=76
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=76
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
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
    end
    local.get 0
    i32.const 0
    i32.store offset=100
    local.get 0
    i64.const 0
    i64.store offset=92 align=4
    local.get 0
    i32.const 0
    i32.store offset=84
    local.get 0
    i32.load offset=896
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=896
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $fn_241
    end
    local.get 0
    i32.const 0
    i32.store offset=880
    local.get 0
    i32.const 0
    i32.store offset=864
    local.get 0
    i32.const 0
    i32.store offset=848
    local.get 0
    i32.load offset=948
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=948
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $fn_241
    end
    local.get 0
    i32.const 0
    i32.store offset=936
    local.get 0
    i32.const 0
    i32.store offset=924
    local.get 0
    i32.const 0
    i32.store offset=912
    local.get 0
    i32.const 0
    i32.store offset=900
    local.get 0
    i32.const 980
    i32.add
    local.get 1
    i32.const 1
    i32.eq
    call $fn_2721)
  ;; Function 11718
  ;; Initial table slot: 8945
  (func $fn_11718 (type 0) (param i32)
    local.get 0
    call $fn_6053
    call $free)
  ;; Function 11719
  ;; Public source: portable::lowp::alpha_to_red(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 772
  (func $fn_11719 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 6
    local.get 4
    local.get 5
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11720
  ;; Public source: GrGLSemaphore::setIsOwned() | src/gpu/ganesh/gl/GrGLSemaphore.cpp | match: exact
  ;; Initial table slot: 8943
  (func $fn_11720 (type 0) (param i32)
    local.get 0
    i32.const 1
    i32.store8 offset=12)
  ;; Function 11721
  ;; Public source: GrGLSemaphore::backendSemaphore() const | src/gpu/ganesh/gl/GrGLSemaphore.cpp | match: likely
  ;; Initial table slot: 8942
  (func $fn_11721 (type 2) (param i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 33
    i32.store offset=4
    local.get 0
    i32.const 56893
    i32.store
    i32.const 123331
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 11722
  ;; Public source: GrGLSemaphore::~GrGLSemaphore() | match: likely
  ;; Initial table slot: 8941
  (func $fn_11722 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1852528
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      call $fn_2716
    end
    local.get 0
    call $free)
  ;; Function 11723
  ;; Public source: GrGLSemaphore::~GrGLSemaphore() | src/gpu/ganesh/gl/GrGLSemaphore.cpp | match: exact
  ;; Initial table slot: 8940
  (func $fn_11723 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1852528
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 1
      call $fn_2716
    end
    local.get 0)
  ;; Function 11724
  ;; Public source: GrMockOpsRenderPass::inlineUpload(GrOpFlushState*, std::__2::function<bool (std::__2::function<bool (GrTextureProxy*, SkIRect, GrColorType, void const*, unsigned long)>&)>&) | src/gpu/ganesh/mock/GrMockGpu.cpp | match: exact
  ;; Initial table slot: 8924
  (func $fn_11724 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 32
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 0
      i32.store8 offset=16
      local.get 0
      local.get 1
      i32.store offset=12
      local.get 0
      i32.const 1846264
      i32.store offset=8
      local.get 0
      local.get 0
      i32.const 8
      i32.add
      local.tee 3
      i32.store offset=24
      local.get 2
      i32.load offset=16
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 3
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 3)
        block  ;; label = @3
          local.get 3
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
          local.set 3
          local.get 1
          local.get 1
          i32.load
          local.get 3
          i32.add
          i32.load
          call_indirect (type 0)
        end
        local.get 0
        i32.const 32
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      call $fn_237
      unreachable
    end)
  ;; Function 11725
  ;; Public source: GrMockOpsRenderPass::~GrMockOpsRenderPass() | src/gpu/ganesh/mock/GrMockGpu.cpp | match: exact
  ;; Initial table slot: 8923
  (func $fn_11725 (type 0) (param i32)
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
    local.get 0
    call $free)
  ;; Function 11726
  ;; Initial table slot: 8939
  (func $fn_11726 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=32
    local.set 3
    local.get 0
    i32.load offset=8
    local.set 4
    local.get 0
    i32.load8_u offset=36
    local.set 6
    local.get 0
    i32.load offset=4
    local.set 8
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 3
    i32.load offset=12
    local.tee 0
    if  ;; label = @1
      local.get 3
      local.get 0
      local.get 3
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 3
      i32.const 0
      i32.store offset=12
    end
    local.get 4
    i32.const 8
    i32.const 4
    local.get 6
    select
    i32.add
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 7
      i32.const 8
      i32.add
      local.tee 0
      local.get 5
      local.get 5
      i32.load
      i32.load offset=44
      call_indirect (type 2)
      local.get 0
      i32.load8_u offset=96
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.set 5
      local.get 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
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
      local.get 3
      local.get 4
      local.get 6
      call $fn_1826
      local.get 3
      local.get 1
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=144
      local.get 8
      call $fn_3677
      i32.const 1
      local.get 5
      i32.const 1
      i32.sub
      i32.shl
      i32.const 0
      local.get 2
      select
      local.set 1
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        i32.load offset=56
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 3
          i32.load offset=132
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=144
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=148
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 4072
        i32.add
        i32.const 36625
        i32.const 0
        i32.const 0
        local.get 0
        i32.load offset=4068
        call_indirect (type 6)
        local.get 3
        i32.const 0
        i32.store8 offset=144
        local.get 3
        i32.const 0
        i32.store offset=132
        block  ;; label = @3
          local.get 3
          i32.load offset=148
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=152
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          local.tee 2
          i32.store
          local.get 2
          br_if 0 (;@3;)
          local.get 0
          call $free
        end
        local.get 3
        i32.const 0
        i32.store offset=148
      end
      local.get 3
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 2872
      i32.add
      i32.const -1
      local.get 0
      i32.load offset=2868
      call_indirect (type 2)
      local.get 3
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 472
      i32.add
      local.get 1
      local.get 0
      i32.load offset=468
      call_indirect (type 2)
      local.get 3
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 432
      i32.add
      i32.const 1024
      local.get 0
      i32.load offset=428
      call_indirect (type 2)
      local.get 3
      local.get 3
      i32.load offset=772
      i32.const 32
      i32.or
      i32.store offset=772
    end
    local.get 7
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 11727
  ;; Initial table slot: 8938
  (func $fn_11727 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 0
    i32.load8_u offset=36
    local.set 6
    local.get 0
    i32.load offset=8
    local.set 4
    local.get 0
    i32.load offset=32
    local.set 0
    local.get 5
    local.get 2
    v128.load align=4
    v128.store align=8
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=12
    local.tee 7
    if  ;; label = @1
      local.get 0
      local.get 7
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=12
    end
    local.get 0
    local.get 4
    local.get 6
    call $fn_1826
    local.get 0
    local.get 1
    local.get 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=144
    local.get 3
    call $fn_3677
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.load offset=56
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=132
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=144
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 4072
      i32.add
      i32.const 36625
      i32.const 0
      i32.const 0
      local.get 3
      i32.load offset=4068
      call_indirect (type 6)
      local.get 0
      i32.const 0
      i32.store8 offset=144
      local.get 0
      i32.const 0
      i32.store offset=132
      block  ;; label = @2
        local.get 0
        i32.load offset=148
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=152
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.const 1
        i32.sub
        local.tee 6
        i32.store
        local.get 6
        br_if 0 (;@2;)
        local.get 3
        call $free
      end
      local.get 0
      i32.const 0
      i32.store offset=148
    end
    local.get 0
    i32.load offset=804
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 3
      i32.const 532
      i32.add
      i32.const 1
      i32.const 1
      i32.const 1
      i32.const 1
      local.get 3
      i32.load offset=528
      call_indirect (type 9)
      local.get 0
      i32.const 1
      i32.store offset=804
    end
    local.get 2
    local.get 5
    v128.load align=4
    v128.store align=8
    local.get 0
    local.get 2
    call $fn_3678
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 0
    i32.const 432
    i32.add
    i32.const 16384
    local.get 0
    i32.load offset=428
    call_indirect (type 2)
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 4
    i32.add
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.get 1
        i32.load
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 0
        local.get 1
        i32.load offset=20
        local.get 1
        i32.load offset=4
        i32.ge_s
        br_if 1 (;@1;)
        drop
      end
      local.get 1
      i32.const 8
      i32.add
    end
    call $fn_1618
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11728
  ;; Public source: portable::lowp::alpha_to_gray_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 771
  (func $fn_11728 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 10
    local.get 10
    local.get 10
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11729
  ;; Initial table slot: 8937
  (func $fn_11729 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128)
    local.get 0
    i32.load offset=32
    local.tee 5
    local.tee 4
    i32.load offset=72
    i32.load offset=84
    i32.load offset=160
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 0
      i32.const 2560
      i32.sub
      local.tee 4
      global.set 0
      local.get 5
      local.get 0
      i32.load8_u offset=88
      call $fn_989
      local.set 13
      local.get 3
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.get 2
        i32.add
        local.set 2
        loop  ;; label = @3
          i32.const 128
          local.get 3
          local.get 3
          i32.const 128
          i32.ge_s
          select
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 1
              block  ;; label = @6
                local.get 0
                i32.load offset=12
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const 92
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const 2
                    i32.shl
                    local.tee 7
                    local.get 4
                    i32.const 1024
                    i32.add
                    local.tee 5
                    i32.add
                    local.tee 11
                    local.get 4
                    i32.const 2048
                    i32.add
                    local.tee 6
                    i32.gt_u
                    local.get 5
                    local.get 6
                    local.get 7
                    i32.add
                    local.tee 9
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 4
                    i32.const 512
                    i32.add
                    local.tee 10
                    local.get 7
                    i32.add
                    local.tee 12
                    i32.lt_u
                    local.get 9
                    local.get 10
                    i32.gt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 9
                    i32.lt_u
                    local.get 6
                    local.get 4
                    local.get 7
                    i32.add
                    local.tee 7
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 9
                    i32.lt_u
                    local.get 6
                    local.get 2
                    local.get 8
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 9
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 12
                    i32.lt_u
                    local.get 10
                    local.get 11
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 11
                    i32.lt_u
                    local.get 5
                    local.get 7
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 11
                    i32.lt_u
                    local.get 5
                    local.get 9
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 12
                    i32.lt_u
                    local.get 7
                    local.get 10
                    i32.gt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 12
                    i32.lt_u
                    local.get 9
                    local.get 10
                    i32.gt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 9
                    i32.lt_u
                    local.get 2
                    local.get 7
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const 252
                    i32.and
                    local.set 1
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 2
                      local.get 5
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 6
                      v128.load offset=64 align=4
                      local.set 14
                      local.get 5
                      i32.const 2
                      i32.shl
                      local.tee 7
                      local.get 4
                      i32.const 2048
                      i32.add
                      i32.add
                      local.get 6
                      v128.load align=4
                      local.tee 15
                      local.get 6
                      v128.load offset=16 align=4
                      local.tee 16
                      i8x16.shuffle 0 1 2 3 20 21 22 23 0 1 2 3 0 1 2 3
                      local.get 6
                      v128.load offset=32 align=4
                      local.tee 17
                      local.get 6
                      v128.load offset=48 align=4
                      local.tee 18
                      i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 28 29 30 31
                      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                      v128.store
                      local.get 4
                      i32.const 1024
                      i32.add
                      local.get 7
                      i32.add
                      local.get 15
                      local.get 16
                      i8x16.shuffle 4 5 6 7 24 25 26 27 0 1 2 3 0 1 2 3
                      local.get 17
                      local.get 14
                      i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 16 17 18 19
                      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                      v128.store
                      local.get 4
                      i32.const 512
                      i32.add
                      local.get 7
                      i32.add
                      local.get 15
                      local.get 17
                      i8x16.shuffle 12 13 14 15 16 17 18 19 0 1 2 3 0 1 2 3
                      local.get 18
                      local.get 14
                      i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 24 25 26 27
                      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                      v128.store
                      local.get 4
                      local.get 7
                      i32.add
                      local.get 16
                      local.get 17
                      i8x16.shuffle 0 1 2 3 20 21 22 23 0 1 2 3 0 1 2 3
                      local.get 18
                      local.get 14
                      i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 28 29 30 31
                      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                      v128.store
                      local.get 4
                      i32.const 1536
                      i32.add
                      local.get 7
                      i32.add
                      local.get 15
                      local.get 16
                      i8x16.shuffle 8 9 10 11 28 29 30 31 0 1 2 3 0 1 2 3
                      local.get 18
                      local.get 14
                      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 20 21 22 23
                      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                      i32.const 1
                      i32x4.shl
                      v128.store
                      local.get 5
                      i32.const 4
                      i32.add
                      local.tee 5
                      local.get 1
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 1
                    local.get 8
                    i32.eq
                    br_if 2 (;@6;)
                  end
                  loop  ;; label = @8
                    local.get 2
                    local.get 1
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 5
                    i32.load offset=8
                    local.set 7
                    local.get 5
                    i32.load offset=16
                    local.set 11
                    local.get 5
                    i32.load offset=12
                    local.set 9
                    local.get 5
                    i32.load offset=4
                    local.set 10
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 6
                    local.get 4
                    i32.const 2048
                    i32.add
                    i32.add
                    local.get 5
                    i32.load
                    i32.store
                    local.get 4
                    i32.const 1024
                    i32.add
                    local.get 6
                    i32.add
                    local.get 10
                    i32.store
                    local.get 4
                    i32.const 512
                    i32.add
                    local.get 6
                    i32.add
                    local.get 9
                    i32.store
                    local.get 4
                    local.get 6
                    i32.add
                    local.get 11
                    i32.store
                    local.get 4
                    i32.const 1536
                    i32.add
                    local.get 6
                    i32.add
                    local.get 7
                    i32.const 1
                    i32.shl
                    i32.store
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 1
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 5
                  i32.load offset=16
                  local.set 11
                  local.get 5
                  i32.load offset=12
                  local.set 9
                  local.get 5
                  i32.load offset=8
                  local.set 7
                  local.get 5
                  i32.load offset=4
                  local.set 10
                  local.get 1
                  i32.const 2
                  i32.shl
                  local.tee 6
                  local.get 4
                  i32.const 2048
                  i32.add
                  i32.add
                  local.get 5
                  i32.load
                  i32.store
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=12
                      local.tee 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 5
                      i32.load
                      i32.load offset=20
                      call_indirect (type 1)
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=12
                      i32.load offset=8
                      local.get 7
                      i32.const 1
                      i32.shl
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 7
                    i32.const 1
                    i32.shl
                  end
                  local.set 5
                  local.get 4
                  i32.const 1024
                  i32.add
                  local.get 6
                  i32.add
                  local.get 10
                  i32.store
                  local.get 4
                  i32.const 1536
                  i32.add
                  local.get 6
                  i32.add
                  local.get 5
                  i32.store
                  local.get 4
                  i32.const 512
                  i32.add
                  local.get 6
                  i32.add
                  local.get 9
                  i32.store
                  local.get 4
                  local.get 6
                  i32.add
                  local.get 11
                  i32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=32
              i32.load offset=72
              i32.load offset=4
              local.tee 1
              i32.const 2332
              i32.add
              local.get 13
              local.get 4
              i32.load offset=2048
              i32.const 5123
              local.get 4
              i32.load offset=1536
              local.get 4
              i32.load offset=1024
              local.get 4
              i32.load offset=512
              local.get 4
              i32.load
              local.get 1
              i32.load offset=2328
              call_indirect (type 18)
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=32
            i32.load offset=72
            i32.load offset=4
            local.tee 1
            i32.const 2412
            i32.add
            local.get 13
            local.get 4
            i32.const 2048
            i32.add
            i32.const 5123
            local.get 4
            i32.const 1536
            i32.add
            local.get 4
            i32.const 1024
            i32.add
            local.get 4
            i32.const 512
            i32.add
            local.get 4
            local.get 8
            local.get 1
            i32.load offset=2408
            call_indirect (type 21)
          end
          local.get 2
          local.get 8
          i32.const 20
          i32.mul
          i32.add
          local.set 2
          local.get 3
          local.get 8
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.get 0
      i32.load offset=8
      call $fn_1405
      local.get 4
      i32.const 2560
      i32.add
      global.set 0
      return
    end
    local.get 4
    i32.const 2
    local.get 1
    call $fn_1065
    drop
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.load offset=72
          i32.load offset=84
          i32.load offset=160
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          local.get 0
          i32.load8_u offset=88
          call $fn_989
          local.set 4
          local.get 0
          i32.load offset=32
          i32.load offset=72
          i32.load offset=4
          local.tee 0
          i32.const 2372
          i32.add
          local.get 4
          i32.const 5123
          local.get 1
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          if (result i32)  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 2
            i32.add
          else
            local.get 2
          end
          local.get 3
          i32.const 20
          local.get 0
          i32.load offset=2368
          call_indirect (type 11)
          return
        end
        local.get 3
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load8_u offset=88
        call $fn_989
        local.set 8
        local.get 0
        i32.load offset=32
        i32.load offset=72
        i32.load offset=4
        local.tee 5
        i32.const 1092
        i32.add
        local.get 8
        i32.const 5123
        block (result i32)  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 2
            i32.add
            br 1 (;@3;)
          end
          local.get 2
        end
        local.get 5
        i32.load offset=1088
        call_indirect (type 6)
        local.get 2
        i32.const 20
        i32.add
        local.set 2
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load offset=8
    call $fn_1405)
  ;; Function 11730
  ;; Initial table slot: 8936
  (func $fn_11730 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 6
      i32.load offset=72
      i32.load offset=84
      i32.load8_u offset=171
      i32.const 32
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.set 5
      local.get 6
      i32.load offset=12
      local.tee 4
      if  ;; label = @2
        local.get 6
        local.get 4
        local.get 6
        i32.load
        i32.load offset=152
        call_indirect (type 2)
        local.get 6
        i32.const 0
        i32.store offset=12
      end
      local.get 6
      i32.load offset=88
      local.tee 4
      i32.load offset=68
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=60
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 0
        i32.load offset=92
        local.get 0
        i32.load offset=32
        local.get 4
        i32.load offset=56
        local.get 6
        i32.const 4
        i32.shl
        i32.add
        local.tee 8
        i32.load offset=12
        local.get 5
        local.get 8
        i32.load
        local.get 8
        i32.load8_s offset=4
        local.get 7
        local.get 8
        i32.load offset=8
        i32.const 0
        call $fn_1150
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 4
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.tee 6
    i32.load offset=72
    i32.load offset=84
    i32.load offset=160
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 0
      i32.const 2048
      i32.sub
      local.tee 4
      global.set 0
      local.get 0
      local.tee 6
      i32.load offset=32
      local.get 0
      i32.load8_u offset=88
      call $fn_989
      local.set 13
      local.get 3
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.get 2
        i32.add
        local.set 2
        loop  ;; label = @3
          i32.const 128
          local.get 3
          local.get 3
          i32.const 128
          i32.ge_s
          select
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 0
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 24
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 2
                  i32.shl
                  local.tee 7
                  local.get 4
                  i32.const 1024
                  i32.add
                  local.tee 1
                  i32.add
                  local.tee 10
                  local.get 4
                  i32.const 1536
                  i32.add
                  local.tee 5
                  i32.gt_u
                  local.get 1
                  local.get 5
                  local.get 7
                  i32.add
                  local.tee 9
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 4
                  i32.const 512
                  i32.add
                  local.tee 11
                  local.get 7
                  i32.add
                  local.tee 12
                  i32.lt_u
                  local.get 9
                  local.get 11
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 9
                  i32.lt_u
                  local.get 5
                  local.get 4
                  local.get 7
                  i32.add
                  local.tee 7
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 9
                  i32.lt_u
                  local.get 5
                  local.get 2
                  local.get 8
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 12
                  i32.lt_u
                  local.get 10
                  local.get 11
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 10
                  i32.lt_u
                  local.get 1
                  local.get 7
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 10
                  i32.lt_u
                  local.get 1
                  local.get 9
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 12
                  i32.lt_u
                  local.get 7
                  local.get 11
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 12
                  i32.lt_u
                  local.get 9
                  local.get 11
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 9
                  i32.lt_u
                  local.get 2
                  local.get 7
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 252
                  i32.and
                  local.set 0
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 5
                    local.get 4
                    i32.const 1024
                    i32.add
                    i32.add
                    local.get 2
                    local.get 1
                    i32.const 4
                    i32.shl
                    i32.add
                    local.tee 7
                    v128.load align=4
                    local.tee 14
                    local.get 7
                    v128.load offset=16 align=4
                    local.tee 15
                    i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
                    local.get 7
                    v128.load offset=32 align=4
                    local.tee 16
                    local.get 7
                    v128.load offset=48 align=4
                    local.tee 17
                    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store
                    local.get 4
                    i32.const 1536
                    i32.add
                    local.get 5
                    i32.add
                    local.get 14
                    local.get 15
                    i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
                    local.get 16
                    local.get 17
                    i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store
                    local.get 4
                    i32.const 512
                    i32.add
                    local.get 5
                    i32.add
                    local.get 14
                    local.get 15
                    i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
                    local.get 16
                    local.get 17
                    i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store
                    local.get 4
                    local.get 5
                    i32.add
                    local.get 14
                    local.get 15
                    i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
                    local.get 16
                    local.get 17
                    i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 0
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  local.get 8
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.const 1
                i32.or
                local.set 1
                local.get 8
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.get 0
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 5
                  i32.load offset=12
                  local.set 7
                  local.get 5
                  i32.load offset=4
                  local.set 10
                  local.get 5
                  i32.load offset=8
                  local.set 9
                  local.get 0
                  i32.const 2
                  i32.shl
                  local.tee 0
                  local.get 4
                  i32.const 1024
                  i32.add
                  i32.add
                  local.get 5
                  i32.load
                  i32.store
                  local.get 4
                  i32.const 1536
                  i32.add
                  local.get 0
                  i32.add
                  local.get 9
                  i32.store
                  local.get 4
                  i32.const 512
                  i32.add
                  local.get 0
                  i32.add
                  local.get 10
                  i32.store
                  local.get 0
                  local.get 4
                  i32.add
                  local.get 7
                  i32.store
                  local.get 1
                  local.set 0
                end
                local.get 1
                local.get 8
                i32.eq
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 2
                  local.get 0
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 1
                  i32.load offset=12
                  local.set 7
                  local.get 1
                  i32.load offset=4
                  local.set 10
                  local.get 1
                  i32.load offset=8
                  local.set 9
                  local.get 0
                  i32.const 2
                  i32.shl
                  local.tee 5
                  local.get 4
                  i32.const 1024
                  i32.add
                  local.tee 11
                  i32.add
                  local.get 1
                  i32.load
                  i32.store
                  local.get 4
                  i32.const 1536
                  i32.add
                  local.get 5
                  i32.add
                  local.get 9
                  i32.store
                  local.get 4
                  i32.const 512
                  i32.add
                  local.get 5
                  i32.add
                  local.get 10
                  i32.store
                  local.get 4
                  local.get 5
                  i32.add
                  local.get 7
                  i32.store
                  local.get 2
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 5
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 1
                  i32.load offset=12
                  local.set 7
                  local.get 1
                  i32.load offset=4
                  local.set 10
                  local.get 1
                  i32.load offset=8
                  local.set 9
                  local.get 11
                  local.get 5
                  i32.const 2
                  i32.shl
                  local.tee 5
                  i32.add
                  local.get 1
                  i32.load
                  i32.store
                  local.get 4
                  i32.const 1536
                  i32.add
                  local.get 5
                  i32.add
                  local.get 9
                  i32.store
                  local.get 4
                  i32.const 512
                  i32.add
                  local.get 5
                  i32.add
                  local.get 10
                  i32.store
                  local.get 4
                  local.get 5
                  i32.add
                  local.get 7
                  i32.store
                  local.get 0
                  i32.const 2
                  i32.add
                  local.tee 0
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=32
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 2312
              i32.add
              local.get 13
              local.get 4
              i32.load offset=1536
              local.get 4
              i32.load offset=1024
              local.get 4
              i32.load offset=512
              local.get 4
              i32.load
              local.get 0
              i32.load offset=2308
              call_indirect (type 11)
              br 1 (;@4;)
            end
            local.get 6
            i32.load offset=32
            i32.load offset=72
            i32.load offset=4
            local.tee 0
            i32.const 2392
            i32.add
            local.get 13
            local.get 4
            i32.const 1536
            i32.add
            local.get 4
            i32.const 1024
            i32.add
            local.get 4
            i32.const 512
            i32.add
            local.get 4
            local.get 8
            local.get 0
            i32.load offset=2388
            call_indirect (type 13)
          end
          local.get 2
          local.get 8
          i32.const 4
          i32.shl
          i32.add
          local.set 2
          local.get 3
          local.get 8
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.load offset=32
      local.get 6
      i32.load offset=8
      call $fn_1405
      local.get 4
      i32.const 2048
      i32.add
      global.set 0
      return
    end
    local.get 6
    i32.const 2
    local.get 1
    call $fn_1065
    drop
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 6
          i32.load offset=72
          i32.load offset=84
          i32.load offset=160
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 6
          local.get 0
          i32.load8_u offset=88
          call $fn_989
          local.set 6
          local.get 0
          i32.load offset=32
          i32.load offset=72
          i32.load offset=4
          local.tee 0
          i32.const 2352
          i32.add
          local.get 6
          local.get 1
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          if (result i32)  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 2
            i32.add
          else
            local.get 2
          end
          local.get 3
          i32.const 16
          local.get 0
          i32.load offset=2348
          call_indirect (type 9)
          return
        end
        local.get 3
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load8_u offset=88
        call $fn_989
        local.set 4
        local.get 0
        i32.load offset=32
        i32.load offset=72
        i32.load offset=4
        local.tee 8
        i32.const 992
        i32.add
        local.get 4
        block (result i32)  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.get 2
            i32.add
            br 1 (;@3;)
          end
          local.get 2
        end
        local.get 8
        i32.load offset=988
        call_indirect (type 4)
        local.get 2
        i32.const 16
        i32.add
        local.set 2
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load offset=8
    call $fn_1405)
  ;; Function 11731
  ;; Initial table slot: 8935
  (func $fn_11731 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=32
        i32.load offset=72
        i32.load offset=84
        i32.load8_u offset=169
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 6
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              i32.const 1
              i32.xor
              local.set 7
              local.get 0
              i32.load offset=32
              i32.load offset=72
              i32.load offset=84
              i32.load8_u offset=169
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 0
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=20
            local.tee 6
            br_if 1 (;@3;)
            i32.const 1
          end
          local.set 9
          local.get 7
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          local.set 11
          br 2 (;@1;)
        end
        local.get 6
        local.get 6
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.const 1
        i32.xor
        local.set 9
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.set 11
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.set 10
      local.get 0
      i32.load offset=32
      local.tee 6
      i32.load offset=12
      local.tee 7
      if  ;; label = @2
        local.get 6
        local.get 7
        local.get 6
        i32.load
        i32.load offset=152
        call_indirect (type 2)
        local.get 6
        i32.const 0
        i32.store offset=12
      end
      local.get 6
      i32.load offset=88
      local.tee 6
      i32.load offset=68
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=60
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      local.get 8
      i32.mul
      local.set 12
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 0
        i32.load offset=92
        local.get 0
        i32.load offset=32
        local.get 6
        i32.load offset=56
        local.get 5
        i32.const 4
        i32.shl
        i32.add
        local.tee 7
        i32.load offset=12
        local.get 10
        local.get 7
        i32.load
        local.get 7
        i32.load8_s offset=4
        local.get 8
        local.get 7
        i32.load offset=8
        local.get 12
        i32.add
        i32.const 0
        call $fn_1150
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 6
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      i32.load offset=72
      i32.load offset=84
      i32.load offset=176
      local.tee 5
      local.get 3
      local.get 5
      select
      local.set 10
      local.get 2
      i32.const 1
      i32.shl
      local.tee 7
      local.set 6
      i32.const 0
      local.set 8
      local.get 9
      if  ;; label = @2
        loop  ;; label = @3
          local.get 10
          local.get 3
          local.get 8
          i32.sub
          local.tee 2
          local.get 2
          local.get 10
          i32.gt_s
          select
          local.set 9
          local.get 0
          i32.load offset=32
          local.get 0
          i32.load8_u offset=88
          call $fn_989
          local.set 12
          local.get 0
          i32.load offset=32
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 2332
          i32.add
          local.get 12
          local.get 1
          i32.const 5123
          block (result i32)  ;; label = @4
            local.get 6
            local.get 0
            i32.load offset=12
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 6
            local.get 5
            local.get 5
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 0
            i32.load offset=12
            i32.load offset=8
            local.get 7
            i32.add
          end
          local.get 9
          local.get 11
          local.get 4
          local.get 8
          i32.add
          local.get 2
          i32.load offset=2328
          call_indirect (type 18)
          local.get 8
          local.get 10
          i32.add
          local.tee 8
          local.get 3
          i32.lt_s
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 2
      i32.const 1
      i32.shl
      local.set 9
      loop  ;; label = @2
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load8_u offset=88
        call $fn_989
        local.set 12
        local.get 0
        i32.load offset=20
        local.set 14
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.load offset=12
        local.tee 5
        if  ;; label = @3
          local.get 2
          local.get 5
          local.get 2
          i32.load
          i32.load offset=152
          call_indirect (type 2)
          local.get 2
          i32.const 0
          i32.store offset=12
        end
        local.get 10
        local.get 3
        local.get 8
        i32.sub
        local.tee 15
        i32.lt_s
        local.set 16
        block  ;; label = @3
          local.get 2
          i32.load offset=88
          local.tee 2
          i32.load offset=72
          local.tee 13
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=64
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 13
          local.get 4
          local.get 8
          i32.add
          i32.mul
          local.set 17
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 0
            i32.load offset=92
            local.get 0
            i32.load offset=32
            local.get 2
            i32.load offset=56
            local.get 5
            i32.const 4
            i32.shl
            i32.add
            local.get 2
            i32.load offset=60
            i32.const 4
            i32.shl
            i32.add
            local.tee 7
            i32.load offset=12
            local.get 14
            local.get 7
            i32.load
            local.get 7
            i32.load8_s offset=4
            local.get 13
            local.get 7
            i32.load offset=8
            local.get 17
            i32.add
            i32.const 1
            call $fn_1150
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 2
            i32.load offset=64
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 15
        local.get 16
        select
        local.set 13
        local.get 0
        i32.load offset=12
        local.set 2
        local.get 0
        i32.load offset=32
        i32.load offset=72
        i32.load offset=4
        local.set 5
        block  ;; label = @3
          local.get 11
          if  ;; label = @4
            local.get 5
            i32.const 2332
            i32.add
            local.get 12
            local.get 1
            i32.const 5123
            block (result i32)  ;; label = @5
              local.get 6
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 6
              local.get 2
              local.get 2
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 0
              i32.load offset=12
              i32.load offset=8
              local.get 9
              i32.add
            end
            local.get 13
            local.get 11
            i32.const 0
            local.get 5
            i32.load offset=2328
            call_indirect (type 18)
            br 1 (;@3;)
          end
          local.get 5
          i32.const 1112
          i32.add
          local.get 12
          local.get 1
          i32.const 5123
          block (result i32)  ;; label = @4
            local.get 6
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 6
            local.get 2
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 0
            i32.load offset=12
            i32.load offset=8
            local.get 9
            i32.add
          end
          local.get 13
          local.get 5
          i32.load offset=1108
          call_indirect (type 11)
        end
        local.get 8
        local.get 10
        i32.add
        local.tee 8
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load offset=8
    call $fn_1405)
  ;; Function 11732
  ;; Initial table slot: 8934
  (func $fn_11732 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 4
    call $fn_6054
    local.set 10
    i32.const 1
    local.set 5
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=32
        i32.load offset=72
        i32.load offset=84
        local.tee 6
        i32.load8_u offset=169
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 4
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            i32.const 1
            i32.xor
            local.set 5
            local.get 0
            i32.load offset=32
            i32.load offset=72
            i32.load offset=84
            local.set 6
          end
          i32.const 0
          local.set 4
          local.get 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 6
          i32.load offset=176
          local.tee 6
          local.get 1
          local.get 6
          select
          local.tee 6
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
          drop
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.get 0
            i32.load8_u offset=88
            call $fn_989
            local.set 5
            local.get 0
            i32.load offset=32
            i32.load offset=72
            i32.load offset=4
            local.tee 7
            i32.const 2312
            i32.add
            local.get 5
            local.get 10
            local.get 3
            local.get 6
            local.get 1
            local.get 4
            i32.sub
            local.tee 5
            local.get 5
            local.get 6
            i32.gt_s
            select
            local.get 2
            local.get 4
            i32.add
            local.get 7
            i32.load offset=2308
            call_indirect (type 11)
            local.get 4
            local.get 6
            i32.add
            local.tee 4
            local.get 1
            i32.lt_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 6
        i32.load offset=176
        local.tee 4
        local.get 1
        local.get 4
        select
      end
      local.set 6
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 6
        local.get 1
        local.get 4
        i32.sub
        local.tee 7
        i32.lt_s
        local.set 8
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load8_u offset=88
        call $fn_989
        local.set 11
        local.get 0
        i32.load offset=20
        local.set 12
        local.get 0
        i32.load offset=32
        local.tee 5
        i32.load offset=12
        local.tee 9
        if  ;; label = @3
          local.get 5
          local.get 9
          local.get 5
          i32.load
          i32.load offset=152
          call_indirect (type 2)
          local.get 5
          i32.const 0
          i32.store offset=12
        end
        local.get 6
        local.get 7
        local.get 8
        select
        local.set 13
        block  ;; label = @3
          local.get 5
          i32.load offset=88
          local.tee 7
          i32.load offset=72
          local.tee 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=64
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 9
          local.get 2
          local.get 4
          i32.add
          i32.mul
          local.set 14
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 0
            i32.load offset=92
            local.get 0
            i32.load offset=32
            local.get 7
            i32.load offset=56
            local.get 5
            i32.const 4
            i32.shl
            i32.add
            local.get 7
            i32.load offset=60
            i32.const 4
            i32.shl
            i32.add
            local.tee 8
            i32.load offset=12
            local.get 12
            local.get 8
            i32.load
            local.get 8
            i32.load8_s offset=4
            local.get 9
            local.get 8
            i32.load offset=8
            local.get 14
            i32.add
            i32.const 1
            call $fn_1150
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 7
            i32.load offset=64
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        i32.load offset=72
        i32.load offset=4
        local.tee 5
        i32.const 1012
        i32.add
        local.get 11
        local.get 10
        local.get 3
        local.get 13
        local.get 5
        i32.load offset=1008
        call_indirect (type 9)
        local.get 4
        local.get 6
        i32.add
        local.tee 4
        local.get 1
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load offset=8
    call $fn_1405)
  ;; Function 11733
  ;; Initial table slot: 8933
  (func $fn_11733 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load8_u offset=88
    call $fn_989
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 6
          i32.load offset=72
          i32.load offset=84
          i32.load8_u offset=169
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 6
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            local.get 6
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=32
            local.set 6
          end
          local.get 0
          i32.load offset=16
          local.set 10
          local.get 6
          i32.load offset=12
          local.tee 7
          if  ;; label = @4
            local.get 6
            local.get 7
            local.get 6
            i32.load
            i32.load offset=152
            call_indirect (type 2)
            local.get 6
            i32.const 0
            i32.store offset=12
          end
          local.get 6
          i32.load offset=88
          local.tee 6
          i32.load offset=68
          local.tee 9
          i32.eqz
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=60
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 5
          local.get 9
          i32.mul
          local.set 11
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 0
            i32.load offset=92
            local.get 0
            i32.load offset=32
            local.get 6
            i32.load offset=56
            local.get 5
            i32.const 4
            i32.shl
            i32.add
            local.tee 7
            i32.load offset=12
            local.get 10
            local.get 7
            i32.load
            local.get 7
            i32.load8_s offset=4
            local.get 9
            local.get 7
            i32.load offset=8
            local.get 11
            i32.add
            i32.const 0
            call $fn_1150
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 6
            i32.load offset=60
            i32.lt_s
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        i32.load offset=72
        i32.load offset=4
        local.tee 3
        i32.const 2332
        i32.add
        local.get 8
        local.get 1
        i32.const 5123
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=12
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            i32.load offset=8
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            br 1 (;@3;)
          end
          local.get 2
          i32.const 1
          i32.shl
        end
        i32.const 1
        local.get 5
        i32.const 0
        local.get 3
        i32.load offset=2328
        call_indirect (type 18)
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      i32.load offset=72
      local.tee 5
      i32.load offset=4
      local.set 6
      local.get 5
      i32.load offset=84
      i32.load8_u offset=168
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 6
        i32.const 1132
        i32.add
        local.get 8
        local.get 3
        local.get 4
        local.get 1
        i32.const 5123
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=12
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=12
            i32.load offset=8
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            br 1 (;@3;)
          end
          local.get 2
          i32.const 1
          i32.shl
        end
        local.get 6
        i32.load offset=1128
        call_indirect (type 13)
        br 1 (;@1;)
      end
      local.get 6
      i32.const 1072
      i32.add
      local.get 8
      local.get 1
      i32.const 5123
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          i32.load offset=8
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.shl
      end
      local.get 6
      i32.load offset=1068
      call_indirect (type 9)
    end
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load offset=8
    call $fn_1405)
  ;; Function 11734
  ;; Public source: GrGLOpsRenderPass::onDraw(int, int) | src/gpu/ganesh/gl/GrGLOpsRenderPass.cpp | match: exact
  ;; Initial table slot: 8932
  (func $fn_11734 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 0
    local.get 2
    call $fn_6054
    local.set 2
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load8_u offset=88
    call $fn_989
    local.set 3
    local.get 0
    i32.load offset=32
    i32.load offset=72
    i32.load offset=4
    local.tee 4
    i32.const 972
    i32.add
    local.get 3
    local.get 2
    local.get 1
    local.get 4
    i32.load offset=968
    call_indirect (type 6)
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load offset=8
    call $fn_1405)
  ;; Function 11735
  ;; Initial table slot: 8931
  (func $fn_11735 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=32
    local.tee 6
    local.set 5
    local.get 6
    i32.load offset=12
    local.tee 7
    if  ;; label = @1
      local.get 6
      local.get 7
      local.get 6
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 6
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=32
      local.set 5
    end
    local.get 6
    i32.load offset=88
    local.tee 6
    i32.load offset=60
    local.set 7
    local.get 6
    i32.load offset=64
    local.set 6
    local.get 5
    i32.const 184
    i32.add
    local.get 5
    local.get 1
    i32.load
    call $fn_3675
    local.tee 8
    local.get 5
    local.get 6
    local.get 7
    i32.add
    local.get 4
    call $fn_3685
    local.get 0
    local.get 8
    i32.store offset=92
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 4
      i32.load offset=72
      i32.load offset=84
      i32.load8_u offset=169
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=32
        local.set 4
        local.get 2
        i32.load
      else
        i32.const 0
      end
      local.set 7
      local.get 4
      i32.load offset=12
      local.tee 5
      if  ;; label = @2
        local.get 4
        local.get 5
        local.get 4
        i32.load
        i32.load offset=152
        call_indirect (type 2)
        local.get 4
        i32.const 0
        i32.store offset=12
      end
      local.get 4
      i32.load offset=88
      local.tee 5
      i32.load offset=72
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=64
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load offset=92
        local.get 0
        i32.load offset=32
        local.get 5
        i32.load offset=56
        local.get 4
        i32.const 4
        i32.shl
        i32.add
        local.get 5
        i32.load offset=60
        i32.const 4
        i32.shl
        i32.add
        local.tee 6
        i32.load offset=12
        local.get 7
        local.get 6
        i32.load
        local.get 6
        i32.load8_s offset=4
        local.get 8
        local.get 6
        i32.load offset=8
        i32.const 1
        call $fn_1150
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 5
        i32.load offset=64
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load
    local.set 4
    local.get 2
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=20
    local.set 2
    local.get 0
    local.get 4
    i32.store offset=20
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.load offset=72
      i32.load offset=84
      i32.load offset=168
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.load
        if  ;; label = @3
          local.get 4
          i32.const 256
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 4
        i32.const 536870912
        i32.and
        br_if 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 6
      local.get 2
      i32.load offset=12
      local.tee 4
      if  ;; label = @2
        local.get 2
        local.get 4
        local.get 2
        i32.load
        i32.load offset=152
        call_indirect (type 2)
        local.get 2
        i32.const 0
        i32.store offset=12
      end
      local.get 2
      i32.load offset=88
      local.tee 2
      i32.load offset=68
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=60
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 0
        i32.load offset=92
        local.get 0
        i32.load offset=32
        local.get 2
        i32.load offset=56
        local.get 5
        i32.const 4
        i32.shl
        i32.add
        local.tee 4
        i32.load offset=12
        local.get 6
        local.get 4
        i32.load
        local.get 4
        i32.load8_s offset=4
        local.get 7
        local.get 4
        i32.load offset=8
        i32.const 0
        call $fn_1150
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 2
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load
    local.set 4
    local.get 3
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 0
    local.get 4
    i32.store offset=16
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end)
  ;; Function 11736
  ;; Public source: GrGLOpsRenderPass::onBindTextures(GrGeometryProcessor const&, GrSurfaceProxy const* const*, GrPipeline const&) | src/gpu/ganesh/gl/GrGLOpsRenderPass.cpp | match: exact
  ;; Initial table slot: 8930
  (func $fn_11736 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=32
    local.tee 0
    i32.load offset=12
    local.tee 4
    if  ;; label = @1
      local.get 0
      local.get 4
      local.get 0
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 0
      i32.const 0
      i32.store offset=12
    end
    local.get 0
    i32.load offset=88
    local.set 7
    global.get 0
    i32.const 96
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load offset=40
    local.tee 4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        i32.const 0
        local.set 4
        local.get 2
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.load offset=8
        local.tee 6
        if  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          local.set 4
        end
        local.get 7
        i32.load offset=76
        local.get 0
        local.get 1
        local.get 5
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 3)
        v128.load align=4
        v128.store offset=80 align=8
        local.get 1
        local.get 5
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 3)
        drop
        local.get 0
        local.get 0
        v128.load offset=80 align=8
        v128.store offset=16 align=8
        local.get 5
        local.get 0
        i32.const 16
        i32.add
        local.get 4
        call $fn_2158
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 1
        i32.load offset=40
        local.tee 4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 4
    i32.store offset=76
    block  ;; label = @1
      local.get 3
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=36
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      local.get 1
      if (result i32)  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 1)
      else
        i32.const 0
      end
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
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=76
      local.get 0
      i64.const 4294967296
      i64.store offset=68 align=4
      local.get 0
      i32.const 0
      i32.store offset=64
      local.get 0
      i32.const 0
      i32.store16 offset=60
      local.get 0
      local.get 4
      i32.const 1
      i32.add
      i32.store offset=76
      local.get 3
      i32.load16_u offset=8
      local.set 5
      local.get 0
      i64.const 4294967296
      i64.store offset=8
      local.get 0
      local.get 5
      i32.store16 offset=32
      local.get 0
      local.get 0
      i64.load offset=60 align=4
      i64.store
      local.get 4
      local.get 0
      local.get 1
      call $fn_2158
    end
    local.get 0
    local.get 7
    i32.store offset=36
    local.get 0
    i32.const 1850372
    i32.store offset=32
    local.get 0
    local.get 0
    i32.const 32
    i32.add
    local.tee 2
    i32.store offset=48
    local.get 0
    local.get 0
    i32.const 76
    i32.add
    i32.store offset=40
    local.get 3
    i32.load offset=92
    local.tee 4
    if  ;; label = @1
      local.get 3
      i32.load offset=72
      local.tee 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.get 2
        call $fn_1614
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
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
    i32.const 96
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 11737
  ;; Public source: GrGLOpsRenderPass::onSetScissorRect(SkIRect const&) | src/gpu/ganesh/gl/GrGLOpsRenderPass.cpp | match: exact
  ;; Initial table slot: 8929
  (func $fn_11737 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load offset=8
    local.tee 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i64.load offset=140 align=4
    local.tee 7
    i64.store32 offset=24
    local.get 2
    i64.const 0
    i64.store offset=16
    local.get 2
    local.get 7
    i64.store offset=8
    local.get 2
    local.get 7
    i64.const 32
    i64.shr_u
    i64.store32 offset=28
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        local.tee 3
        local.get 3
        local.get 0
        i32.const 96
        i32.add
        call $fn_248
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 3
        local.get 3
        local.get 1
        call $fn_248
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          i32.const 0
          i32.gt_s
          local.get 2
          i32.load offset=20
          i32.const 0
          i32.gt_s
          i32.or
          br 2 (;@1;)
        end
      end
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      i32.const 0
    end
    local.set 1
    local.get 0
    i32.load offset=8
    local.tee 4
    local.get 4
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 0
    i32.load offset=32
    local.set 4
    i32.const 1
    local.set 5
    block  ;; label = @1
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=24
      local.get 2
      i32.load offset=8
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=28
      local.get 2
      i32.load offset=12
      i32.lt_s
      local.set 5
    end
    i32.load offset=144
    local.set 1
    local.get 0
    i32.load offset=4
    local.set 0
    local.get 4
    local.get 5
    call $fn_6046
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=20
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=24
        local.get 2
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=28
        local.get 2
        i32.load offset=12
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 3
      local.get 1
      local.get 0
      call $fn_6043
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 11738
  ;; Public source: portable::lowp::alpha_to_gray(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 770
  (func $fn_11738 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 6
    local.get 6
    local.get 6
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11739
  ;; Initial table slot: 8928
  (func $fn_11739 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    i32.load8_u offset=136
    i32.store8 offset=88
    local.get 0
    i32.load offset=32
    local.set 8
    local.get 0
    i32.load offset=8
    local.set 17
    local.get 0
    i32.load8_u offset=36
    local.set 19
    global.get 0
    i32.const 32
    i32.sub
    local.tee 11
    global.set 0
    local.get 8
    i32.load offset=12
    local.tee 15
    if  ;; label = @1
      local.get 8
      local.get 15
      local.get 8
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 8
      i32.const 0
      i32.store offset=12
    end
    local.get 11
    i32.const 28
    i32.add
    local.set 5
    local.get 8
    i32.load offset=76
    local.set 4
    local.get 8
    i32.load offset=16
    local.set 13
    global.get 0
    i32.const 160
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    i32.const 8
    i32.add
    local.get 13
    i32.load offset=8
    i32.load offset=120
    local.tee 3
    i32.const 0
    local.get 1
    local.tee 15
    i32.const 0
    local.get 3
    i32.load
    i32.load offset=68
    call_indirect (type 9)
    block  ;; label = @1
      local.get 10
      i32.load offset=148
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      local.get 4
      local.get 13
      local.get 10
      i32.const 8
      i32.add
      local.get 15
      local.get 10
      i32.const 4
      i32.add
      call $fn_6060
    end
    local.get 10
    i32.load8_u offset=152
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 10
      i32.load offset=144
      call $free_if_nonzero_208
    end
    local.get 10
    i32.const 160
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 11
      i32.load offset=28
      local.tee 18
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.const 0
      i32.store offset=28
      block  ;; label = @2
        local.get 8
        i32.load offset=88
        local.get 18
        i32.ne
        if  ;; label = @3
          local.get 8
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 3632
          i32.add
          local.get 18
          i32.load offset=32
          local.tee 1
          local.get 3
          i32.load offset=3628
          call_indirect (type 2)
          local.get 8
          i32.load offset=88
          local.set 3
          local.get 8
          local.get 18
          i32.store offset=88
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 8
          local.get 1
          i32.store offset=84
          br 1 (;@2;)
        end
        local.get 18
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 18
        local.get 18
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 15
      i32.load offset=124
      i32.load offset=68
      local.tee 13
      i32.eqz
      if  ;; label = @2
        call $fn_1424
        local.set 13
      end
      local.get 11
      i32.const 0
      i32.store8 offset=6
      local.get 11
      i32.const 256
      i32.store16 offset=4
      local.get 11
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=4
      local.get 11
      i32.const 1
      i32.store8 offset=24
      local.get 13
      i32.load8_u offset=12
      i32.eqz
      if  ;; label = @2
        local.get 13
        local.get 11
        i32.const 4
        i32.add
        local.get 13
        i32.load
        i32.load offset=28
        call_indirect (type 2)
      end
      local.get 8
      local.get 11
      i32.const 4
      i32.add
      local.get 15
      i32.load offset=124
      i32.const 100
      i32.add
      call $fn_2718
      local.get 8
      i32.load offset=88
      local.set 10
      global.get 0
      i32.const 32
      i32.sub
      local.tee 9
      global.set 0
      local.get 17
      local.get 17
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i64.load offset=140 align=4
      local.tee 21
      i32.wrap_i64
      local.set 3
      local.get 21
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 15
          i32.load offset=112
          local.tee 13
          local.get 10
          i32.load offset=16
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=8
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=12
          local.get 1
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 10
        local.get 13
        i32.store offset=16
        local.get 10
        local.get 21
        i64.store offset=8 align=4
        local.get 9
        f32.const 0x1p+1 (;=2;)
        local.get 1
        f32.convert_i32_s
        local.tee 23
        f32.div
        local.tee 22
        f32.store offset=8
        local.get 9
        f32.const 0x1p+1 (;=2;)
        local.get 3
        f32.convert_i32_s
        f32.div
        f32.store
        local.get 9
        i32.const -1082130432
        i32.store offset=12
        local.get 9
        i32.const -1082130432
        i32.store offset=4
        local.get 13
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 9
          i32.const 1065353216
          i32.store offset=12
          local.get 9
          local.get 22
          f32.neg
          f32.store offset=8
        end
        local.get 10
        i32.const 80
        i32.add
        local.tee 4
        local.get 10
        i32.load offset=20
        i32.const 1
        local.get 9
        call $fn_6076
        local.get 10
        i32.load offset=24
        local.tee 3
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 9
        f32.const -0x1p+0 (;=-1;)
        f32.const 0x1p+0 (;=1;)
        local.get 13
        i32.const 1
        i32.eq
        local.tee 1
        select
        f32.store offset=28
        local.get 9
        local.get 23
        f32.const 0x0p+0 (;=0;)
        local.get 1
        select
        f32.store offset=24
        local.get 4
        local.get 3
        i32.const 1
        local.get 9
        i32.const 24
        i32.add
        call $fn_6077
      end
      local.get 10
      i32.load offset=36
      local.tee 1
      local.get 10
      i32.const 80
      i32.add
      local.tee 13
      local.get 10
      i32.load offset=76
      i32.load offset=8
      i32.load offset=12
      local.get 15
      i32.load offset=132
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 6)
      local.get 15
      i32.load offset=124
      local.tee 5
      i32.load offset=92
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 3
          local.get 5
          i32.load offset=72
          i32.add
          i32.load
          local.get 9
          i32.const 1850336
          i32.store
          local.get 9
          local.get 9
          i32.store offset=16
          local.get 9
          local.get 10
          i32.store offset=4
          local.get 9
          local.get 10
          i32.load offset=44
          local.get 3
          i32.add
          i32.load
          call $fn_1858
          block  ;; label = @4
            local.get 9
            local.get 9
            i32.load offset=16
            local.tee 3
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 16
            else
              local.get 3
              i32.eqz
              br_if 1 (;@4;)
              i32.const 20
            end
            local.set 1
            local.get 3
            local.get 3
            i32.load
            local.get 1
            i32.add
            i32.load
            call_indirect (type 0)
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 15
          i32.load offset=124
          local.tee 5
          i32.load offset=92
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 5
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=36
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        local.get 1
        if (result i32)  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=8
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.load offset=28
        local.tee 1
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.set 3
        local.get 13
        local.get 1
        local.get 5
        i64.load offset=12 align=4
        local.tee 21
        i32.wrap_i64
        f32.convert_i32_s
        local.get 21
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.convert_i32_s
        block (result f32)  ;; label = @3
          local.get 4
          i32.load offset=4
          i32.const 2
          i32.eq
          if  ;; label = @4
            f32.const 0x1p+0 (;=1;)
            local.set 22
            local.get 3
            i32.load offset=144
            f32.convert_i32_s
            br 1 (;@3;)
          end
          f32.const 0x1p+0 (;=1;)
          local.get 3
          i32.load offset=144
          f32.convert_i32_s
          f32.div
          local.set 22
          f32.const 0x1p+0 (;=1;)
          local.get 3
          i32.load offset=140
          f32.convert_i32_s
          f32.div
        end
        local.get 22
        local.get 13
        i32.load
        i32.load offset=64
        call_indirect (type 43)
      end
      local.get 10
      i32.load offset=40
      local.tee 3
      local.get 13
      local.get 15
      i32.load offset=124
      i32.load offset=68
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
      else
        call $fn_1424
      end
      local.get 3
      i32.load
      i32.load offset=20
      call_indirect (type 4)
      local.get 9
      i32.const 32
      i32.add
      global.set 0
      local.get 11
      i32.const 31
      i32.store offset=4
      local.get 15
      i32.load offset=124
      i32.load8_u offset=64
      i32.const 16
      i32.and
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 15
          i32.load offset=128
          local.tee 12
          i32.const 1838316
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.ne
            local.set 1
            br 1 (;@3;)
          end
          i32.const 1
          local.set 1
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 0
        i32.const 112
        i32.sub
        local.tee 4
        global.set 0
        local.get 4
        i32.const 8
        i32.add
        local.tee 13
        local.get 17
        i32.const 8
        i32.const 4
        local.get 19
        select
        i32.add
        i32.load
        local.tee 3
        local.get 3
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 13
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 13
          local.get 13
          i32.load
          i32.load offset=16
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 16
        local.get 13
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 13
          local.get 13
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 13
        i32.const 0
        i32.store8 offset=80
        local.get 4
        i32.const 112
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 12
          local.get 1
          local.tee 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 1
          i32.load16_u
          local.tee 4
          i32.const 16
          i32.and
          if  ;; label = @4
            local.get 11
            local.get 4
            i32.store offset=4
            local.get 4
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            i32.const 1
            local.get 16
            i32.const 1
            i32.sub
            i32.shl
            local.tee 4
            i32.const 1
            i32.sub
            local.set 9
            local.get 11
            block (result i32)  ;; label = @5
              local.get 12
              i32.load8_u offset=10
              local.tee 10
              local.get 12
              i32.load8_u offset=11
              local.tee 5
              local.get 5
              local.get 10
              i32.lt_u
              select
              local.tee 1
              i32.const 7
              i32.le_u
              if  ;; label = @6
                local.get 12
                i32.load16_u offset=12
                local.get 9
                i32.and
                br 1 (;@5;)
              end
              local.get 4
              local.get 1
              i32.const 10
              i32.le_u
              br_if 0 (;@5;)
              drop
              local.get 9
              local.get 12
              i32.load16_u offset=12
              i32.and
              local.get 4
              i32.or
            end
            local.tee 13
            i32.store16 offset=16
            local.get 11
            local.get 5
            i32.const 860272
            i32.add
            i32.load8_u
            i32.store8 offset=15
            local.get 11
            local.get 10
            i32.const 860272
            i32.add
            i32.load8_u
            i32.store8 offset=14
            local.get 11
            block (result i32)  ;; label = @5
              local.get 3
              i32.const 0
              local.get 12
              i32.load16_u offset=6
              local.tee 3
              i32.const 4
              i32.lt_u
              select
              i32.eqz
              if  ;; label = @6
                local.get 11
                local.get 12
                i32.load16_u offset=8
                local.get 9
                i32.and
                local.tee 1
                i32.store16 offset=12
                local.get 3
                i32.const 1
                i32.shl
                i32.const 860286
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 3
              if  ;; label = @6
                local.get 11
                local.get 9
                local.get 12
                i32.load16_u offset=8
                i32.and
                local.get 4
                i32.or
                local.tee 1
                i32.store16 offset=12
                local.get 3
                i32.const 1
                i32.shl
                i32.const 860286
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 11
              local.get 4
              i32.store16 offset=12
              local.get 4
              local.set 1
              i32.const 6
            end
            i32.store16 offset=10
            local.get 11
            local.get 12
            i32.load16_u offset=4
            local.get 4
            i32.or
            local.get 1
            local.get 13
            i32.or
            i32.and
            i32.store16 offset=8
            br 1 (;@3;)
          end
          local.get 11
          local.get 1
          i32.load16_u offset=14
          local.tee 5
          local.get 4
          i32.and
          local.tee 1
          i32.store offset=4
          local.get 1
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.get 16
              i32.const 1
              i32.sub
              i32.shl
              local.tee 4
              i32.const 1
              i32.sub
              local.set 14
              local.get 11
              block (result i32)  ;; label = @6
                local.get 12
                i32.load8_u offset=10
                local.tee 9
                local.get 12
                i32.load8_u offset=11
                local.tee 10
                local.get 9
                local.get 10
                i32.gt_u
                select
                local.tee 1
                i32.const 7
                i32.le_u
                if  ;; label = @7
                  local.get 12
                  i32.load16_u offset=12
                  local.get 14
                  i32.and
                  br 1 (;@6;)
                end
                local.get 4
                local.get 1
                i32.const 10
                i32.le_u
                br_if 0 (;@6;)
                drop
                local.get 14
                local.get 12
                i32.load16_u offset=12
                i32.and
                local.get 4
                i32.or
              end
              local.tee 13
              i32.store16 offset=16
              local.get 11
              local.get 10
              i32.const 860272
              i32.add
              i32.load8_u
              i32.store8 offset=15
              local.get 11
              local.get 9
              i32.const 860272
              i32.add
              i32.load8_u
              i32.store8 offset=14
              local.get 11
              block (result i32)  ;; label = @6
                local.get 3
                i32.const 0
                local.get 12
                i32.load16_u offset=6
                local.tee 10
                i32.const 4
                i32.lt_u
                select
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.get 12
                  i32.load16_u offset=8
                  local.get 14
                  i32.and
                  local.tee 1
                  i32.store16 offset=12
                  local.get 10
                  i32.const 1
                  i32.shl
                  i32.const 860286
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 10
                if  ;; label = @7
                  local.get 11
                  local.get 14
                  local.get 12
                  i32.load16_u offset=8
                  i32.and
                  local.get 4
                  i32.or
                  local.tee 1
                  i32.store16 offset=12
                  local.get 10
                  i32.const 1
                  i32.shl
                  i32.const 860286
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 11
                local.get 4
                i32.store16 offset=12
                local.get 4
                local.set 1
                i32.const 6
              end
              i32.store16 offset=10
              local.get 11
              local.get 12
              i32.load16_u offset=4
              local.get 4
              i32.or
              local.get 1
              local.get 13
              i32.or
              i32.and
              i32.store16 offset=8
              br 1 (;@4;)
            end
            local.get 11
            i64.const 0
            i64.store offset=8 align=4
            local.get 11
            i32.const 0
            i32.store16 offset=16
          end
          local.get 5
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.get 16
            i32.const 1
            i32.sub
            i32.shl
            local.tee 4
            i32.const 1
            i32.sub
            local.set 9
            local.get 11
            block (result i32)  ;; label = @5
              local.get 12
              i32.load8_u offset=24
              local.tee 10
              local.get 12
              i32.load8_u offset=25
              local.tee 5
              local.get 5
              local.get 10
              i32.lt_u
              select
              local.tee 1
              i32.const 7
              i32.le_u
              if  ;; label = @6
                local.get 12
                i32.load16_u offset=26
                local.get 9
                i32.and
                br 1 (;@5;)
              end
              local.get 4
              local.get 1
              i32.const 10
              i32.le_u
              br_if 0 (;@5;)
              drop
              local.get 9
              local.get 12
              i32.load16_u offset=26
              i32.and
              local.get 4
              i32.or
            end
            local.tee 13
            i32.store16 offset=26
            local.get 11
            local.get 5
            i32.const 860272
            i32.add
            i32.load8_u
            i32.store8 offset=25
            local.get 11
            local.get 10
            i32.const 860272
            i32.add
            i32.load8_u
            i32.store8 offset=24
            local.get 11
            block (result i32)  ;; label = @5
              local.get 3
              i32.const 0
              local.get 12
              i32.load16_u offset=20
              local.tee 3
              i32.const 4
              i32.lt_u
              select
              i32.eqz
              if  ;; label = @6
                local.get 11
                local.get 12
                i32.load16_u offset=22
                local.get 9
                i32.and
                local.tee 1
                i32.store16 offset=22
                local.get 3
                i32.const 1
                i32.shl
                i32.const 860286
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 3
              if  ;; label = @6
                local.get 11
                local.get 9
                local.get 12
                i32.load16_u offset=22
                i32.and
                local.get 4
                i32.or
                local.tee 1
                i32.store16 offset=22
                local.get 3
                i32.const 1
                i32.shl
                i32.const 860286
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 11
              local.get 4
              i32.store16 offset=22
              local.get 4
              local.set 1
              i32.const 6
            end
            i32.store16 offset=20
            local.get 11
            local.get 12
            i32.load16_u offset=18
            local.get 4
            i32.or
            local.get 1
            local.get 13
            i32.or
            i32.and
            i32.store16 offset=18
            br 1 (;@3;)
          end
          local.get 11
          i64.const 0
          i64.store offset=18 align=2
          local.get 11
          i32.const 0
          i32.store16 offset=26
        end
      end
      local.get 15
      i32.load offset=112
      local.set 5
      block  ;; label = @2
        local.get 11
        i32.const 4
        i32.add
        local.tee 14
        i32.load8_u
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 8
          i32.load offset=800
          i32.eqz
          br_if 1 (;@2;)
          local.get 8
          i32.load offset=72
          i32.load offset=4
          local.tee 1
          i32.const 932
          i32.add
          i32.const 2960
          local.get 1
          i32.load offset=928
          call_indirect (type 2)
          local.get 8
          i32.const 0
          i32.store offset=800
          local.get 8
          local.get 8
          i32.load offset=772
          i32.const 32
          i32.or
          i32.store offset=772
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          local.get 14
          i32.load
          local.tee 4
          local.get 8
          i32.const 772
          i32.add
          local.tee 16
          i32.load
          local.tee 3
          i32.or
          local.tee 1
          i32.const 33
          i32.and
          if  ;; label = @4
            i32.const 0
            local.get 1
            i32.const 32
            i32.and
            br_if 1 (;@3;)
            drop
            local.get 3
            local.get 4
            i32.and
            i32.const 1
            i32.and
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.and
          i32.const 16
          i32.and
          if  ;; label = @4
            local.get 16
            i32.const 4
            i32.add
            local.get 14
            i32.const 4
            i32.add
            i32.const 10
            call $fn_219
            i32.eqz
            br 1 (;@3;)
          end
          i32.const 0
          local.get 1
          i32.const 16
          i32.and
          br_if 0 (;@3;)
          drop
          local.get 16
          i32.const 4
          i32.add
          local.get 14
          i32.const 4
          i32.add
          i32.const 20
          call $fn_219
          i32.eqz
        end
        if  ;; label = @3
          local.get 14
          i32.load8_u
          i32.const 16
          i32.and
          br_if 1 (;@2;)
          local.get 8
          i32.load offset=796
          local.get 5
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 8
        i32.load offset=800
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 8
          i32.load offset=72
          i32.load offset=4
          local.tee 1
          i32.const 1152
          i32.add
          i32.const 2960
          local.get 1
          i32.load offset=1148
          call_indirect (type 2)
          local.get 8
          i32.const 1
          i32.store offset=800
        end
        local.get 8
        i32.load offset=72
        i32.load offset=4
        local.set 9
        block  ;; label = @3
          local.get 14
          i32.load8_u
          i32.const 16
          i32.and
          if  ;; label = @4
            local.get 14
            i32.load8_u offset=11
            local.set 4
            local.get 14
            i32.load8_u offset=10
            local.set 3
            local.get 14
            i32.load16_u offset=12
            local.set 1
            local.get 9
            i32.const 2832
            i32.add
            local.get 14
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            i32.const 857840
            i32.add
            i32.load
            local.get 14
            i32.load16_u offset=4
            local.get 14
            i32.load16_u offset=8
            local.get 9
            i32.load offset=2828
            call_indirect (type 6)
            local.get 9
            i32.const 2872
            i32.add
            local.get 1
            local.get 9
            i32.load offset=2868
            call_indirect (type 2)
            local.get 9
            i32.const 2912
            i32.add
            local.get 4
            i32.const 2
            i32.shl
            i32.const 878816
            i32.add
            i32.load
            i32.const 7680
            local.get 3
            i32.const 2
            i32.shl
            i32.const 878816
            i32.add
            i32.load
            local.get 9
            i32.load offset=2908
            call_indirect (type 6)
            br 1 (;@3;)
          end
          local.get 14
          i32.const 14
          i32.const 4
          local.get 5
          select
          i32.add
          local.tee 10
          i32.load16_u offset=2
          i32.const 2
          i32.shl
          i32.const 857840
          i32.add
          i32.load
          local.set 13
          local.get 10
          i32.load8_u offset=7
          local.set 4
          local.get 10
          i32.load8_u offset=6
          local.set 3
          local.get 10
          i32.load16_u offset=8
          local.set 1
          local.get 9
          i32.const 2852
          i32.add
          i32.const 1028
          local.get 13
          local.get 10
          i32.load16_u
          local.get 10
          i32.load16_u offset=4
          local.get 9
          i32.load offset=2848
          call_indirect (type 9)
          local.get 9
          i32.const 2892
          i32.add
          i32.const 1028
          local.get 1
          local.get 9
          i32.load offset=2888
          call_indirect (type 4)
          local.get 9
          i32.const 2932
          i32.add
          i32.const 1028
          local.get 4
          i32.const 2
          i32.shl
          i32.const 878816
          i32.add
          i32.load
          i32.const 7680
          local.get 3
          i32.const 2
          i32.shl
          i32.const 878816
          i32.add
          i32.load
          local.get 9
          i32.load offset=2928
          call_indirect (type 9)
          local.get 14
          i32.const 4
          i32.const 14
          local.get 5
          select
          i32.add
          local.tee 9
          i32.load16_u offset=2
          i32.const 2
          i32.shl
          i32.const 857840
          i32.add
          i32.load
          local.set 13
          local.get 9
          i32.load8_u offset=7
          local.set 4
          local.get 9
          i32.load8_u offset=6
          local.set 3
          local.get 9
          i32.load16_u offset=8
          local.set 1
          local.get 8
          i32.load offset=72
          i32.load offset=4
          local.tee 10
          i32.const 2852
          i32.add
          i32.const 1029
          local.get 13
          local.get 9
          i32.load16_u
          local.get 9
          i32.load16_u offset=4
          local.get 10
          i32.load offset=2848
          call_indirect (type 9)
          local.get 10
          i32.const 2892
          i32.add
          i32.const 1029
          local.get 1
          local.get 10
          i32.load offset=2888
          call_indirect (type 4)
          local.get 10
          i32.const 2932
          i32.add
          i32.const 1029
          local.get 4
          i32.const 2
          i32.shl
          i32.const 878816
          i32.add
          i32.load
          i32.const 7680
          local.get 3
          i32.const 2
          i32.shl
          i32.const 878816
          i32.add
          i32.load
          local.get 10
          i32.load offset=2928
          call_indirect (type 9)
        end
        local.get 16
        local.get 14
        i32.load
        local.tee 1
        i32.store
        local.get 1
        i32.const 33
        i32.and
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 16
            i32.and
            if  ;; label = @5
              local.get 16
              local.get 14
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 16
              local.get 14
              i32.load16_u offset=12
              i32.store16 offset=12
              br 1 (;@4;)
            end
            local.get 16
            local.get 14
            v128.load offset=4 align=4
            v128.store offset=4 align=4
            local.get 16
            local.get 14
            i32.load offset=20
            i32.store offset=20
          end
        end
        local.get 8
        local.get 5
        i32.store offset=796
      end
      local.get 15
      i32.load offset=124
      i32.const 40
      i32.add
      local.set 14
      local.get 15
      i32.load offset=112
      local.set 9
      global.get 0
      i32.const 128
      i32.sub
      local.tee 6
      global.set 0
      block  ;; label = @2
        local.get 8
        i32.load offset=8
        i32.load offset=56
        i32.eqz
        br_if 0 (;@2;)
        local.get 17
        local.get 17
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load offset=144
        local.set 16
        block  ;; label = @3
          local.get 8
          i32.load offset=132
          local.tee 1
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=148
          local.tee 4
          if  ;; label = @4
            local.get 1
            local.get 9
            i32.ne
            br_if 1 (;@3;)
            local.get 8
            i32.load offset=136
            local.get 3
            i32.load offset=140
            i32.ne
            br_if 1 (;@3;)
            local.get 8
            i32.load offset=140
            local.get 16
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 8
          i32.load8_u offset=144
          local.get 14
          i32.load8_u
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 14
          i32.load offset=4
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            i32.const 2
            i32.ge_s
            if  ;; label = @5
              local.get 8
              i32.load offset=152
              local.tee 1
              local.get 14
              i32.load offset=8
              local.tee 3
              i32.ne
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 14
            i32.load offset=8
            local.set 3
            local.get 8
            i32.load offset=152
            local.set 1
          end
          local.get 8
          i32.const 148
          i32.add
          local.get 1
          local.get 4
          i32.const 2
          i32.lt_s
          local.tee 1
          select
          i32.const 4
          i32.add
          local.get 14
          i32.const 4
          i32.add
          local.get 3
          local.get 1
          select
          i32.const 4
          i32.add
          local.get 4
          i32.const 4
          i32.shl
          call $fn_219
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 14
        i32.const 4
        i32.add
        local.set 10
        i32.const 8
        local.get 14
        i32.load offset=4
        local.tee 12
        local.get 12
        i32.const 8
        i32.ge_s
        select
        local.set 13
        block  ;; label = @3
          local.get 12
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 10
          local.get 14
          i32.load offset=8
          local.get 12
          i32.const 2
          i32.lt_s
          select
          local.set 7
          local.get 9
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.load offset=16
            local.set 5
            local.get 7
            i32.load offset=8
            local.set 4
            local.get 7
            i32.load offset=12
            local.set 3
            local.get 6
            local.get 7
            i32.load offset=4
            local.tee 1
            i32.store
            local.get 6
            local.get 3
            local.get 1
            i32.sub
            i32.store offset=8
            local.get 6
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=12
            local.get 6
            local.get 16
            local.get 5
            i32.sub
            i32.store offset=4
            local.get 12
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=32
            local.set 5
            local.get 7
            i32.load offset=24
            local.set 4
            local.get 7
            i32.load offset=28
            local.set 3
            local.get 6
            local.get 7
            i32.load offset=20
            local.tee 1
            i32.store offset=16
            local.get 6
            local.get 3
            local.get 1
            i32.sub
            i32.store offset=24
            local.get 6
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=28
            local.get 6
            local.get 16
            local.get 5
            i32.sub
            i32.store offset=20
            local.get 12
            i32.const 2
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=48
            local.set 5
            local.get 7
            i32.load offset=40
            local.set 4
            local.get 7
            i32.load offset=44
            local.set 3
            local.get 6
            local.get 7
            i32.load offset=36
            local.tee 1
            i32.store offset=32
            local.get 6
            local.get 3
            local.get 1
            i32.sub
            i32.store offset=40
            local.get 6
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=44
            local.get 6
            local.get 16
            local.get 5
            i32.sub
            i32.store offset=36
            local.get 12
            i32.const 3
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=64
            local.set 5
            local.get 7
            i32.load offset=56
            local.set 4
            local.get 7
            i32.load offset=60
            local.set 3
            local.get 6
            local.get 7
            i32.load offset=52
            local.tee 1
            i32.store offset=48
            local.get 6
            local.get 3
            local.get 1
            i32.sub
            i32.store offset=56
            local.get 6
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=60
            local.get 6
            local.get 16
            local.get 5
            i32.sub
            i32.store offset=52
            local.get 12
            i32.const 4
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=80
            local.set 5
            local.get 7
            i32.load offset=72
            local.set 4
            local.get 7
            i32.load offset=76
            local.set 3
            local.get 6
            local.get 7
            i32.load offset=68
            local.tee 1
            i32.store offset=64
            local.get 6
            local.get 3
            local.get 1
            i32.sub
            i32.store offset=72
            local.get 6
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=76
            local.get 6
            local.get 16
            local.get 5
            i32.sub
            i32.store offset=68
            local.get 12
            i32.const 5
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=96
            local.set 5
            local.get 7
            i32.load offset=88
            local.set 4
            local.get 7
            i32.load offset=92
            local.set 3
            local.get 6
            local.get 7
            i32.load offset=84
            local.tee 1
            i32.store offset=80
            local.get 6
            local.get 3
            local.get 1
            i32.sub
            i32.store offset=88
            local.get 6
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=92
            local.get 6
            local.get 16
            local.get 5
            i32.sub
            i32.store offset=84
            local.get 12
            i32.const 6
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=112
            local.set 5
            local.get 7
            i32.load offset=104
            local.set 4
            local.get 7
            i32.load offset=108
            local.set 3
            local.get 6
            local.get 7
            i32.load offset=100
            local.tee 1
            i32.store offset=96
            local.get 6
            local.get 3
            local.get 1
            i32.sub
            i32.store offset=104
            local.get 6
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=108
            local.get 6
            local.get 16
            local.get 5
            i32.sub
            i32.store offset=100
            local.get 12
            i32.const 7
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.load offset=128
            local.set 5
            local.get 7
            i32.load offset=120
            local.set 4
            local.get 7
            i32.load offset=124
            local.set 3
            local.get 6
            local.get 7
            i32.load offset=116
            local.tee 1
            i32.store offset=112
            local.get 6
            local.get 3
            local.get 1
            i32.sub
            i32.store offset=120
            local.get 6
            local.get 5
            local.get 4
            i32.sub
            i32.store offset=124
            local.get 6
            local.get 16
            local.get 5
            i32.sub
            i32.store offset=116
            br 1 (;@3;)
          end
          local.get 7
          i32.load offset=16
          local.set 4
          local.get 7
          i32.load offset=12
          local.set 3
          local.get 7
          i32.load offset=8
          local.set 5
          local.get 6
          local.get 7
          i32.load offset=4
          local.tee 1
          i32.store
          local.get 6
          local.get 5
          i32.store offset=4
          local.get 6
          local.get 3
          local.get 1
          i32.sub
          i32.store offset=8
          local.get 6
          local.get 4
          local.get 5
          i32.sub
          i32.store offset=12
          local.get 12
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=32
          local.set 4
          local.get 7
          i32.load offset=28
          local.set 3
          local.get 7
          i32.load offset=24
          local.set 5
          local.get 6
          local.get 7
          i32.load offset=20
          local.tee 1
          i32.store offset=16
          local.get 6
          local.get 5
          i32.store offset=20
          local.get 6
          local.get 3
          local.get 1
          i32.sub
          i32.store offset=24
          local.get 6
          local.get 4
          local.get 5
          i32.sub
          i32.store offset=28
          local.get 12
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=48
          local.set 4
          local.get 7
          i32.load offset=44
          local.set 3
          local.get 7
          i32.load offset=40
          local.set 5
          local.get 6
          local.get 7
          i32.load offset=36
          local.tee 1
          i32.store offset=32
          local.get 6
          local.get 5
          i32.store offset=36
          local.get 6
          local.get 3
          local.get 1
          i32.sub
          i32.store offset=40
          local.get 6
          local.get 4
          local.get 5
          i32.sub
          i32.store offset=44
          local.get 12
          i32.const 3
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=64
          local.set 4
          local.get 7
          i32.load offset=60
          local.set 3
          local.get 7
          i32.load offset=56
          local.set 5
          local.get 6
          local.get 7
          i32.load offset=52
          local.tee 1
          i32.store offset=48
          local.get 6
          local.get 5
          i32.store offset=52
          local.get 6
          local.get 3
          local.get 1
          i32.sub
          i32.store offset=56
          local.get 6
          local.get 4
          local.get 5
          i32.sub
          i32.store offset=60
          local.get 12
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=80
          local.set 4
          local.get 7
          i32.load offset=76
          local.set 3
          local.get 7
          i32.load offset=72
          local.set 5
          local.get 6
          local.get 7
          i32.load offset=68
          local.tee 1
          i32.store offset=64
          local.get 6
          local.get 5
          i32.store offset=68
          local.get 6
          local.get 3
          local.get 1
          i32.sub
          i32.store offset=72
          local.get 6
          local.get 4
          local.get 5
          i32.sub
          i32.store offset=76
          local.get 12
          i32.const 5
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=96
          local.set 4
          local.get 7
          i32.load offset=92
          local.set 3
          local.get 7
          i32.load offset=88
          local.set 5
          local.get 6
          local.get 7
          i32.load offset=84
          local.tee 1
          i32.store offset=80
          local.get 6
          local.get 5
          i32.store offset=84
          local.get 6
          local.get 3
          local.get 1
          i32.sub
          i32.store offset=88
          local.get 6
          local.get 4
          local.get 5
          i32.sub
          i32.store offset=92
          local.get 12
          i32.const 6
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=112
          local.set 4
          local.get 7
          i32.load offset=108
          local.set 3
          local.get 7
          i32.load offset=104
          local.set 5
          local.get 6
          local.get 7
          i32.load offset=100
          local.tee 1
          i32.store offset=96
          local.get 6
          local.get 5
          i32.store offset=100
          local.get 6
          local.get 3
          local.get 1
          i32.sub
          i32.store offset=104
          local.get 6
          local.get 4
          local.get 5
          i32.sub
          i32.store offset=108
          local.get 12
          i32.const 7
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=128
          local.set 4
          local.get 7
          i32.load offset=124
          local.set 3
          local.get 7
          i32.load offset=120
          local.set 5
          local.get 6
          local.get 7
          i32.load offset=116
          local.tee 1
          i32.store offset=112
          local.get 6
          local.get 5
          i32.store offset=116
          local.get 6
          local.get 3
          local.get 1
          i32.sub
          i32.store offset=120
          local.get 6
          local.get 4
          local.get 5
          i32.sub
          i32.store offset=124
        end
        local.get 8
        i32.load offset=72
        i32.load offset=4
        local.tee 1
        i32.const 4072
        i32.add
        i32.const 36624
        i32.const 36625
        local.get 14
        i32.load8_u
        select
        local.get 13
        local.get 6
        local.get 1
        i32.load offset=4068
        call_indirect (type 6)
        local.get 8
        local.get 17
        local.get 17
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i64.load offset=140 align=4
        i64.store offset=136
        local.get 8
        local.get 9
        i32.store offset=132
        local.get 8
        local.get 14
        i32.load8_u
        i32.store8 offset=144
        block  ;; label = @3
          local.get 8
          i32.load offset=148
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=152
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.const 1
          i32.sub
          local.tee 1
          i32.store
          local.get 1
          br_if 0 (;@3;)
          local.get 3
          call $free
        end
        local.get 8
        local.get 10
        i32.load
        local.tee 1
        i32.store offset=148
        local.get 1
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 8
          local.get 14
          v128.load offset=8 align=4
          v128.store offset=152 align=4
          br 1 (;@2;)
        end
        local.get 14
        i32.load offset=8
        local.tee 1
        local.get 1
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 8
        local.get 1
        i32.store offset=152
      end
      local.get 6
      i32.const 128
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 8
        i32.load offset=8
        local.tee 1
        i32.load offset=16
        local.tee 13
        i32.const 4096
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=764
        local.set 3
        block (result i32)  ;; label = @3
          local.get 15
          i32.load offset=124
          i32.load8_u offset=64
          i32.const 2
          i32.and
          if  ;; label = @4
            i32.const 1
            local.set 20
            local.get 3
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            i32.const 1148
            local.set 1
            i32.const 1152
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          i32.const 928
          local.set 1
          i32.const 932
        end
        local.get 8
        i32.load offset=72
        i32.load offset=4
        local.tee 3
        i32.add
        i32.const 37702
        local.get 1
        local.get 3
        i32.add
        i32.load
        call_indirect (type 2)
        local.get 8
        local.get 20
        i32.store offset=764
        local.get 8
        i32.load offset=8
        local.tee 1
        i32.load offset=16
        local.set 13
      end
      block  ;; label = @2
        local.get 13
        i32.const 8192
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=768
        local.set 3
        block (result i32)  ;; label = @3
          local.get 1
          i32.load8_u offset=93
          i32.const 2
          i32.and
          local.get 15
          i32.load offset=124
          i32.load8_u offset=64
          i32.const 4
          i32.and
          i32.or
          if  ;; label = @4
            i32.const 1
            local.set 1
            local.get 3
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
            i32.const 6913
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          i32.const 0
          local.set 1
          i32.const 6914
        end
        local.set 4
        local.get 8
        i32.load offset=72
        i32.load offset=4
        local.tee 3
        i32.const 2472
        i32.add
        i32.const 1032
        local.get 4
        local.get 3
        i32.load offset=2468
        call_indirect (type 4)
        local.get 8
        local.get 1
        i32.store offset=768
      end
      local.get 8
      local.get 17
      local.get 19
      call $fn_1826
      local.get 11
      i32.load offset=28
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
    local.get 11
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 18
      i32.const 0
      i32.ne
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 15
      i32.load offset=124
      local.set 4
      local.get 0
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i64.load offset=140 align=4
      local.tee 21
      i64.store32 offset=104
      local.get 0
      i64.const 0
      i64.store offset=96 align=4
      local.get 0
      local.get 21
      i64.const 32
      i64.shr_u
      i64.store32 offset=108
      local.get 0
      i32.const 96
      i32.add
      local.set 15
      block  ;; label = @2
        local.get 4
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=36
        i32.const 2
        i32.and
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          i32.load offset=20
          i32.const -536870912
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=24
          i32.const -536870912
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=28
          i32.const 536870912
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=32
          i32.const 536870912
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 2
        local.get 4
        v128.load offset=20 align=4
        v128.store offset=8 align=8
        local.get 15
        local.get 15
        local.get 2
        i32.const 8
        i32.add
        call $fn_248
        br_if 0 (;@2;)
        local.get 15
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
      end
      local.get 4
      i32.load8_u offset=64
      i32.const 32
      i32.and
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i64.load offset=140 align=4
      local.tee 21
      i64.store32 offset=24
      local.get 2
      i64.const 0
      i64.store offset=16
      local.get 2
      local.get 21
      i64.store offset=8
      local.get 2
      local.get 21
      i64.const 32
      i64.shr_u
      i64.store32 offset=28
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        local.tee 8
        local.get 8
        local.get 15
        call $fn_248
        if  ;; label = @3
          local.get 2
          i32.load offset=16
          i32.const 0
          i32.gt_s
          local.get 2
          i32.load offset=20
          i32.const 0
          i32.gt_s
          i32.or
          br 1 (;@2;)
        end
        local.get 8
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        i32.const 0
      end
      local.set 15
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.get 0
      i32.load offset=32
      local.set 4
      i32.const 1
      local.set 13
      block  ;; label = @2
        local.get 15
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=24
        local.get 2
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=28
        local.get 2
        i32.load offset=12
        i32.lt_s
        local.set 13
      end
      i32.load offset=144
      local.set 1
      local.get 0
      i32.load offset=4
      local.set 0
      local.get 4
      local.get 13
      call $fn_6046
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=20
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=24
        local.get 2
        i32.load offset=8
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=28
        local.get 2
        i32.load offset=12
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 8
      local.get 1
      local.get 0
      call $fn_6043
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 11740
  ;; Initial table slot: 8927
  (func $fn_11740 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 0
    i32.load offset=8
    local.set 7
    local.get 0
    i32.load8_u offset=36
    local.set 4
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 2
    i32.load offset=12
    local.tee 3
    if  ;; label = @1
      local.get 2
      local.get 3
      local.get 2
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 2
      i32.const 0
      i32.store offset=12
    end
    block  ;; label = @1
      local.get 7
      local.get 7
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=124
      local.get 2
      i32.load offset=808
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load8_u offset=812
      local.get 4
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=72
      local.tee 5
      i32.load offset=84
      local.tee 3
      i32.load offset=136
      local.tee 9
      if (result i32)  ;; label = @2
        local.get 1
        i64.const 17179869184
        i64.store offset=24 align=4
        local.get 1
        local.get 1
        i32.const 12
        i32.add
        local.tee 8
        i32.store offset=20
        i32.const 1
        local.set 3
        local.get 0
        i32.load offset=60
        local.tee 10
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 16
          i32.add
          local.set 8
          local.get 7
          i32.const 20
          i32.const 24
          local.get 4
          select
          i32.add
          i32.load
          local.set 3
          local.get 1
          i32.const 1
          i32.store offset=24
          local.get 1
          i32.const 36064
          i32.const 6144
          local.get 3
          select
          i32.store offset=12
          i32.const 2
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=84
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 8
              i32.const 36128
              i32.const 6146
              local.get 7
              i32.const 20
              i32.const 24
              local.get 4
              select
              i32.add
              i32.load
              select
              i32.store
              local.get 1
              local.get 3
              i32.store offset=24
              br 1 (;@4;)
            end
            i32.const 1
            local.set 3
            local.get 10
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 5
          i32.load offset=4
          local.tee 4
          i32.const 2032
          i32.const 3172
          local.get 9
          i32.const 2
          i32.eq
          local.tee 5
          select
          i32.add
          i32.const 36160
          local.get 3
          local.get 1
          i32.const 12
          i32.add
          local.get 4
          i32.const 2028
          i32.const 3168
          local.get 5
          select
          i32.add
          i32.load
          call_indirect (type 6)
        end
        local.get 1
        i32.load8_u offset=28
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=20
          call $free_if_nonzero_208
        end
        local.get 2
        i32.load offset=72
        local.tee 5
        i32.load offset=84
      else
        local.get 3
      end
      i32.load8_u offset=170
      i32.const 32
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=80
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=4
      local.tee 2
      i32.const 4112
      i32.add
      local.get 0
      i32.load offset=60
      i32.eqz
      local.get 2
      i32.load offset=4108
      call_indirect (type 2)
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=36
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 1
      i32.load offset=144
      local.set 5
      local.get 0
      i32.load offset=4
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 9
          i32.load offset=72
          i32.load offset=84
          local.tee 2
          i32.load offset=132
          i32.const 2
          i32.ne
          if  ;; label = @4
            local.get 2
            i32.load offset=180
            i32.const 4
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          i64.load offset=140 align=4
          local.tee 11
          i32.wrap_i64
          local.set 1
          i32.const 0
          local.set 2
          i32.const 0
          local.set 0
          local.get 11
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 3
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=52
        local.tee 3
        local.get 0
        i32.load offset=44
        local.tee 2
        i32.sub
        local.set 4
        local.get 0
        i32.load offset=48
        local.get 0
        i32.load offset=40
        local.tee 0
        i32.sub
        local.set 1
      end
      local.get 6
      local.get 0
      i32.store
      local.get 6
      i64.const -2147483647
      i64.const 2147483647
      local.get 1
      i64.extend_i32_s
      local.get 0
      i64.extend_i32_s
      i64.add
      local.tee 11
      local.get 11
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 11
      local.get 11
      i64.const -2147483647
      i64.le_s
      select
      i64.store32 offset=8
      local.get 6
      local.get 5
      local.get 3
      i32.sub
      local.get 2
      local.get 8
      i32.const 1
      i32.eq
      select
      local.tee 0
      i32.store offset=4
      local.get 6
      i64.const -2147483647
      i64.const 2147483647
      local.get 4
      i64.extend_i32_s
      local.get 0
      i64.extend_i32_s
      i64.add
      local.tee 11
      local.get 11
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 11
      local.get 11
      i64.const -2147483647
      i64.le_s
      select
      i64.store32 offset=12
      local.get 9
      local.get 7
      local.get 6
      i32.const 1
      i32.const 1
      call $fn_2717
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11741
  ;; Initial table slot: 8926
  (func $fn_11741 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=8
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=36
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=56
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 7
      i32.load offset=72
      i32.load offset=84
      local.tee 3
      i32.load offset=180
      local.set 1
      block  ;; label = @2
        local.get 3
        i32.load offset=132
        i32.const 2
        i32.eq
        local.tee 3
        br_if 0 (;@2;)
        local.get 1
        i32.const 8
        i32.and
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load offset=144
        local.set 8
        local.get 0
        i32.load offset=4
        local.set 9
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 3
            i64.load offset=140 align=4
            local.tee 12
            i32.wrap_i64
            local.set 6
            i32.const 0
            local.set 1
            local.get 12
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 3
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=48
          local.get 0
          i32.load offset=40
          local.tee 1
          i32.sub
          local.set 6
          local.get 0
          i32.load offset=52
          local.tee 3
          local.get 0
          i32.load offset=44
          local.tee 2
          i32.sub
        end
        local.set 10
        local.get 4
        local.get 1
        i32.store
        local.get 4
        i64.const -2147483647
        i64.const 2147483647
        local.get 6
        i64.extend_i32_s
        local.get 1
        i64.extend_i32_s
        i64.add
        local.tee 12
        local.get 12
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 12
        local.get 12
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=8
        local.get 4
        local.get 8
        local.get 3
        i32.sub
        local.get 2
        local.get 9
        i32.const 1
        i32.eq
        select
        local.tee 1
        i32.store offset=4
        local.get 4
        i64.const -2147483647
        i64.const 2147483647
        local.get 10
        i64.extend_i32_s
        local.get 1
        i64.extend_i32_s
        i64.add
        local.tee 12
        local.get 12
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 12
        local.get 12
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=12
        local.get 7
        local.get 5
        local.get 4
        i32.const 0
        i32.const 0
        call $fn_2717
        br 1 (;@1;)
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 6
      i32.load offset=144
      local.set 9
      local.get 0
      i32.load offset=4
      local.set 10
      block (result i32)  ;; label = @2
        local.get 3
        local.get 1
        i32.const 4
        i32.and
        i32.or
        if  ;; label = @3
          local.get 6
          i64.load offset=140 align=4
          local.tee 12
          i32.wrap_i64
          local.set 2
          i32.const 0
          local.set 3
          i32.const 0
          local.set 1
          local.get 12
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 8
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=48
        local.get 0
        i32.load offset=40
        local.tee 1
        i32.sub
        local.set 2
        local.get 0
        i32.load offset=52
        local.tee 8
        local.get 0
        i32.load offset=44
        local.tee 3
        i32.sub
      end
      local.set 11
      local.get 4
      local.get 1
      i32.store
      local.get 4
      i64.const -2147483647
      i64.const 2147483647
      local.get 2
      i64.extend_i32_s
      local.get 1
      i64.extend_i32_s
      i64.add
      local.tee 12
      local.get 12
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 12
      local.get 12
      i64.const -2147483647
      i64.le_s
      select
      i64.store32 offset=8
      local.get 4
      local.get 9
      local.get 8
      i32.sub
      local.get 3
      local.get 10
      i32.const 1
      i32.eq
      select
      local.tee 1
      i32.store offset=4
      local.get 4
      i64.const -2147483647
      i64.const 2147483647
      local.get 11
      i64.extend_i32_s
      local.get 1
      i64.extend_i32_s
      i64.add
      local.tee 12
      local.get 12
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 12
      local.get 12
      i64.const -2147483647
      i64.le_s
      select
      i64.store32 offset=12
      local.get 7
      local.get 6
      i32.const 1
      local.get 6
      local.get 4
      local.get 4
      i32.const 0
      call $fn_3676
      drop
    end
    local.get 0
    i32.load offset=32
    local.set 1
    local.get 0
    i32.load8_u offset=36
    local.set 2
    local.get 0
    i32.load offset=4
    local.set 6
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=12
    local.tee 7
    if  ;; label = @1
      local.get 1
      local.get 7
      local.get 1
      i32.load
      i32.load offset=152
      call_indirect (type 2)
      local.get 1
      i32.const 0
      i32.store offset=12
    end
    local.get 1
    local.get 5
    local.get 2
    call $fn_1826
    block  ;; label = @1
      local.get 1
      i32.load offset=72
      local.tee 2
      i32.load offset=84
      i32.load8_u offset=170
      i32.const 32
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=80
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      local.tee 2
      i32.const 4092
      i32.add
      local.get 0
      i32.load offset=40
      local.tee 7
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=144
      local.get 0
      i32.load offset=52
      local.tee 8
      i32.sub
      local.get 0
      i32.load offset=44
      local.tee 9
      local.get 6
      i32.const 1
      i32.eq
      select
      local.get 0
      i32.load offset=48
      local.get 7
      i32.sub
      local.get 8
      local.get 9
      i32.sub
      local.get 0
      i32.load offset=56
      i32.eqz
      local.get 2
      i32.load offset=4088
      call_indirect (type 11)
    end
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=56
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 0
            v128.load offset=64 align=4
            v128.store align=8
            local.get 1
            local.get 3
            call $fn_3678
            local.get 1
            i32.load offset=804
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 2
              i32.const 532
              i32.add
              i32.const 1
              i32.const 1
              i32.const 1
              i32.const 1
              local.get 2
              i32.load offset=528
              call_indirect (type 9)
              local.get 1
              i32.const 1
              i32.store offset=804
            end
            i32.const 16384
            local.set 2
            local.get 0
            i32.load offset=80
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            i32.const 17408
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=80
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          i32.const 1024
        end
        local.set 2
        local.get 1
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 2872
        i32.add
        i32.const -1
        local.get 0
        i32.load offset=2868
        call_indirect (type 2)
        local.get 1
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 472
        i32.add
        i32.const 0
        local.get 0
        i32.load offset=468
        call_indirect (type 2)
      end
      local.get 1
      i32.load offset=112
      if  ;; label = @2
        local.get 1
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 932
        i32.add
        i32.const 3089
        local.get 0
        i32.load offset=928
        call_indirect (type 2)
        local.get 1
        i32.const 0
        i32.store offset=112
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        i32.load offset=56
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.load offset=132
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=144
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=148
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=72
        i32.load offset=4
        local.tee 0
        i32.const 4072
        i32.add
        i32.const 36625
        i32.const 0
        i32.const 0
        local.get 0
        i32.load offset=4068
        call_indirect (type 6)
        local.get 1
        i32.const 0
        i32.store8 offset=144
        local.get 1
        i32.const 0
        i32.store offset=132
        block  ;; label = @3
          local.get 1
          i32.load offset=148
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=152
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          local.tee 6
          i32.store
          local.get 6
          br_if 0 (;@3;)
          local.get 0
          call $free
        end
        local.get 1
        i32.const 0
        i32.store offset=148
      end
      local.get 1
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 432
      i32.add
      local.get 2
      local.get 0
      i32.load offset=428
      call_indirect (type 2)
      local.get 2
      i32.const 16384
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      if (result i32)  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
      else
        i32.const 0
      end
      i32.const 0
      call $fn_1618
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11742
  ;; Public source: non-virtual thunk to GrGLBuffer::~GrGLBuffer() | match: likely
  ;; Initial table slot: 8922
  (func $fn_11742 (type 0) (param i32)
    local.get 0
    i32.const 1852412
    i32.store
    local.get 0
    i32.const 140
    i32.sub
    local.tee 0
    i32.const 1852328
    i32.store
    local.get 0
    call $fn_656
    call $free)
  ;; Function 11743
  ;; Public source: non-virtual thunk to GrGLBuffer::~GrGLBuffer() | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: exact
  ;; Initial table slot: 8921
  (func $fn_11743 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1852412
    i32.store
    local.get 0
    i32.const 140
    i32.sub
    local.tee 0
    i32.const 1852328
    i32.store
    local.get 0
    call $fn_656)
  ;; Function 11744
  ;; Public source: GrGLBuffer::~GrGLBuffer() | match: likely
  ;; Initial table slot: 8912
  (func $fn_11744 (type 0) (param i32)
    local.get 0
    i32.const 1852412
    i32.store offset=140
    local.get 0
    i32.const 1852328
    i32.store
    local.get 0
    call $fn_656
    call $free)
  ;; Function 11745
  ;; Public source: GrGLBuffer::~GrGLBuffer() | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: exact
  ;; Initial table slot: 8911
  (func $fn_11745 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1852412
    i32.store offset=140
    local.get 0
    i32.const 1852328
    i32.store
    local.get 0
    call $fn_656)
  ;; Function 11746
  ;; Public source: GrGLBuffer::setMemoryBacking(SkTraceMemoryDump*, SkString const&) const | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: close
  ;; Initial table slot: 8915
  (func $fn_11746 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.tee 3
    i32.const 1853300
    i32.store
    local.get 3
    local.get 0
    i32.load offset=164
    call $fn_1765
    local.get 1
    local.get 2
    i32.load
    i32.const 8
    i32.add
    i32.const 41521
    local.get 3
    i32.load
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 6)
    local.get 3
    call $fn_209
    drop
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11747
  ;; Public source: GrGLBuffer::onSetLabel() | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: close
  ;; Initial table slot: 8916
  (func $fn_11747 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_s offset=139
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=136
        i32.store offset=24
        local.get 1
        local.get 0
        i64.load offset=128 align=4
        i64.store offset=16
        br 1 (;@1;)
      end
      local.get 1
      i32.const 16
      i32.add
      local.get 0
      i32.load offset=128
      local.get 0
      i32.load offset=132
      call $fn_612
    end
    local.get 1
    i32.load offset=20
    local.get 1
    i32.load8_s offset=27
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.set 3
    local.get 2
    if  ;; label = @1
      local.get 1
      i32.load offset=24
      drop
      local.get 1
      i32.load offset=16
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load8_s offset=139
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=136
          i32.store offset=8
          local.get 1
          local.get 0
          i64.load offset=128 align=4
          i64.store
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.load offset=128
        local.get 0
        i32.load offset=132
        call $fn_612
      end
      local.get 1
      local.get 1
      i32.const 70213
      i32.const 6
      call $fn_260
      local.tee 2
      i32.load offset=8
      i32.store offset=24
      local.get 1
      local.get 2
      i64.load align=4
      i64.store offset=16
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        drop
        local.get 1
        i32.load
        call $free
      end
      local.get 0
      i32.load offset=112
      i32.load offset=72
      local.tee 2
      i32.load offset=84
      i32.load8_u offset=168
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 2
        i32.const 4052
        i32.add
        i32.const 33504
        local.get 0
        i32.load offset=164
        i32.const -1
        local.get 1
        i32.load offset=16
        local.get 1
        i32.const 16
        i32.add
        local.get 1
        i32.load8_s offset=27
        i32.const 0
        i32.lt_s
        select
        local.get 2
        i32.load offset=4048
        call_indirect (type 9)
      end
      local.get 1
      i32.load8_s offset=27
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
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
  ;; Function 11748
  ;; Public source: GrGLBuffer::onUpdateData(void const*, unsigned long, unsigned long, bool) | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: close
  ;; Initial table slot: 8920
  (func $fn_11748 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=112
    local.get 0
    i32.load offset=160
    local.get 0
    i32.const 140
    i32.add
    call $fn_1065
    local.set 6
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 4
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=112
                local.tee 4
                i32.load offset=72
                local.tee 5
                i32.load offset=84
                local.tee 9
                i32.load offset=140
                br_table 4 (;@2;) 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 0
              i32.load offset=148
              local.set 7
              local.get 0
              i32.load offset=168
              local.set 8
              local.get 9
              i32.load8_u offset=171
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              i32.load offset=4
              local.tee 4
              i32.const 372
              i32.add
              local.get 6
              local.get 7
              i32.const 0
              local.get 8
              local.get 4
              i32.load offset=368
              call_indirect (type 9)
              br 3 (;@2;)
            end
            local.get 5
            i32.load offset=4
            local.tee 4
            i32.const 1992
            i32.add
            local.get 0
            i32.load offset=164
            local.get 4
            i32.load offset=1988
            call_indirect (type 2)
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 4
        call $fn_1583
        local.get 4
        i32.load offset=72
        i32.load offset=4
        local.tee 5
        i32.const 372
        i32.add
        local.get 6
        local.get 7
        i32.const 0
        local.get 8
        local.get 5
        i32.load offset=368
        call_indirect (type 9)
        local.get 4
        i32.load offset=72
        i32.load offset=4
        local.tee 5
        i32.const 1572
        i32.add
        local.get 5
        i32.load offset=1568
        call_indirect (type 1)
        local.tee 5
        i32.const 1285
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.store8 offset=64
        end
        i32.const 0
        local.get 5
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      i32.load offset=112
      i32.load offset=72
      i32.load offset=4
      local.tee 0
      i32.const 392
      i32.add
      local.get 6
      local.get 2
      local.get 3
      local.get 1
      local.get 0
      i32.load offset=388
      call_indirect (type 9)
      i32.const 1
    end)
  ;; Function 11749
  ;; Public source: portable::lowp::store_r8(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 769
  (func $fn_11749 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
    i32.load offset=4
    local.get 2
    i32.mul
    i32.add
    local.get 1
    i32.add
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    local.get 3
    i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
    v128.store64_lane align=1 0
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11750
  ;; Public source: GrGLBuffer::onClearToZero() | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: likely
  ;; Initial table slot: 8919
  (func $fn_11750 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 2)
    local.get 0
    i32.load offset=148
    local.set 1
    local.get 0
    i32.load offset=144
    local.tee 2
    if  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 2
        i32.const 0
        local.get 1
        memory.fill
      end
      local.get 0
      i32.const 1
      local.get 0
      i32.load
      i32.load offset=64
      call_indirect (type 2)
      i32.const 1
      return
    end
    local.get 0
    local.get 1
    i32.const 3
    call $fn_313
    local.tee 1
    local.get 0
    i32.load offset=148
    call $fn_1076
    local.get 1
    call $free_if_nonzero_208)
  ;; Function 11751
  ;; Public source: GrGLBuffer::onUnmap(GrGpuBuffer::MapType) | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: close
  ;; Initial table slot: 8918
  (func $fn_11751 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=112
            local.tee 1
            i32.load offset=72
            i32.load offset=84
            i32.load offset=144
            br_table 0 (;@4;) 1 (;@3;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          unreachable
        end
        local.get 1
        local.get 0
        i32.load offset=160
        local.get 0
        i32.const 140
        i32.add
        call $fn_1065
        local.set 1
        local.get 0
        i32.load offset=112
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 3572
        i32.add
        local.get 1
        local.get 2
        i32.load offset=3568
        call_indirect (type 3)
        drop
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=160
      local.get 0
      i32.const 140
      i32.add
      call $fn_1065
      drop
      local.get 0
      i32.load offset=112
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 3592
      i32.add
      local.get 0
      i32.load offset=144
      local.get 1
      i32.load offset=3588
      call_indirect (type 2)
    end
    local.get 0
    i32.const 0
    i32.store offset=144)
  ;; Function 11752
  ;; Public source: GrGLBuffer::onMap(GrGpuBuffer::MapType) | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: likely
  ;; Initial table slot: 8917
  (func $fn_11752 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=112
              local.tee 2
              i32.load offset=72
              i32.load offset=84
              i32.load offset=144
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 4 (;@1;)
            end
            local.get 2
            local.get 0
            i32.load offset=160
            local.get 0
            i32.const 140
            i32.add
            call $fn_1065
            local.set 4
            block  ;; label = @5
              local.get 1
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=112
                      local.tee 2
                      i32.load offset=72
                      local.tee 3
                      i32.load offset=84
                      local.tee 7
                      i32.load offset=140
                      br_table 4 (;@5;) 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 0
                    i32.load offset=148
                    local.set 5
                    local.get 0
                    i32.load offset=168
                    local.set 6
                    local.get 7
                    i32.load8_u offset=171
                    i32.const 2
                    i32.and
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 3
                    i32.load offset=4
                    local.tee 2
                    i32.const 372
                    i32.add
                    local.get 4
                    local.get 5
                    i32.const 0
                    local.get 6
                    local.get 2
                    i32.load offset=368
                    call_indirect (type 9)
                    br 3 (;@5;)
                  end
                  local.get 3
                  i32.load offset=4
                  local.tee 2
                  i32.const 1992
                  i32.add
                  local.get 0
                  i32.load offset=164
                  local.get 2
                  i32.load offset=1988
                  call_indirect (type 2)
                  br 2 (;@5;)
                end
                unreachable
              end
              local.get 2
              call $fn_1583
              local.get 2
              i32.load offset=72
              i32.load offset=4
              local.tee 3
              i32.const 372
              i32.add
              local.get 4
              local.get 5
              i32.const 0
              local.get 6
              local.get 3
              i32.load offset=368
              call_indirect (type 9)
              local.get 2
              i32.load offset=72
              i32.load offset=4
              local.tee 3
              i32.const 1572
              i32.add
              local.get 3
              i32.load offset=1568
              call_indirect (type 1)
              local.tee 3
              i32.const 1285
              i32.eq
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.store8 offset=64
              end
              local.get 3
              br_if 4 (;@1;)
            end
            local.get 0
            i32.load offset=112
            i32.load offset=72
            i32.load offset=4
            local.tee 0
            i32.const 2212
            i32.add
            local.get 4
            i32.const 35001
            i32.const 35000
            local.get 1
            select
            local.get 0
            i32.load offset=2208
            call_indirect (type 5)
            br 2 (;@2;)
          end
          local.get 2
          local.get 0
          i32.load offset=160
          local.get 0
          i32.const 140
          i32.add
          call $fn_1065
          local.set 2
          local.get 0
          i32.load offset=112
          i32.load offset=72
          i32.load offset=4
          local.tee 4
          i32.const 2232
          i32.add
          local.get 2
          i32.const 0
          local.get 0
          i32.load offset=148
          i32.const 10
          i32.const 1
          local.get 1
          select
          local.get 4
          i32.load offset=2228
          call_indirect (type 10)
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load offset=160
        local.get 0
        i32.const 140
        i32.add
        call $fn_1065
        local.set 2
        local.get 0
        i32.load offset=112
        i32.load offset=72
        i32.load offset=4
        local.tee 4
        i32.const 2252
        i32.add
        local.get 2
        i32.const 0
        local.get 0
        i32.load offset=148
        i32.const 35001
        i32.const 35000
        local.get 1
        select
        local.get 4
        i32.load offset=2248
        call_indirect (type 10)
      end
      i32.store offset=144
    end)
  ;; Function 11753
  ;; Public source: GrGLBuffer::onAbandon() | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: exact
  ;; Initial table slot: 8914
  (func $fn_11753 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=144
    local.get 0
    i32.const 0
    i32.store offset=164)
  ;; Function 11754
  ;; Public source: GrGLBuffer::onRelease() | src/gpu/ganesh/gl/GrGLBuffer.cpp | match: exact
  ;; Initial table slot: 8913
  (func $fn_11754 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=112
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=164
      if  ;; label = @2
        local.get 1
        i32.load offset=72
        i32.load offset=4
        local.tee 1
        i32.const 712
        i32.add
        i32.const 1
        local.get 0
        i32.const 164
        i32.add
        local.get 1
        i32.load offset=708
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store offset=164
      end
      local.get 0
      i32.const 0
      i32.store offset=144
    end)
  ;; Function 11755
  ;; Public source: virtual thunk to GrGLTextureRenderTarget::onAbandon() | src/gpu/ganesh/gl/GrGLTextureRenderTarget.cpp | match: exact
  ;; Initial table slot: 8907
  (func $fn_11755 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 32
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 32
    i32.add
    call $fn_2719
    local.get 0
    call $fn_2727)
  ;; Function 11756
  ;; Public source: virtual thunk to GrGLTextureRenderTarget::onRelease() | src/gpu/ganesh/gl/GrGLTextureRenderTarget.cpp | match: exact
  ;; Initial table slot: 8906
  (func $fn_11756 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 28
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 32
    i32.add
    call $fn_2720
    local.get 0
    call $fn_2728)
  ;; Function 11757
  ;; Initial table slot: 8905
  (func $fn_11757 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 24
    i32.sub
    i32.load
    i32.add
    call $fn_3684)
  ;; Function 11758
  ;; Initial table slot: 8904
  (func $fn_11758 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 24
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 1852060
    i32.store offset=80
    local.get 0
    i32.const 1851932
    i32.store offset=32
    local.get 0
    i32.const 32
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=48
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
    i32.const 1851504
    call $fn_1272
    drop
    local.get 0
    i32.const 1851664
    i32.store offset=80
    local.get 0
    i32.const 1851536
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.const 80
    i32.add
    local.get 0
    i32.const 1835004
    i32.store offset=80
    block  ;; label = @1
      local.get 0
      i32.load offset=236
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0)
  ;; Function 11759
  ;; Public source: portable::lowp::gather_rg88(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 768
  (func $fn_11759 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load
    local.tee 1
    local.get 2
    v128.load32_splat offset=4
    local.tee 13
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 11
    local.get 2
    i32.load offset=12 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 6
    local.get 6
    local.get 11
    f32x4.gt
    v128.bitselect
    local.get 2
    i32.load8_u offset=80
    i32x4.splat
    local.tee 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 12
    local.get 2
    i32.load offset=8 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 4
    local.get 4
    local.get 12
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 12
    i32x4.extract_lane 3
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 2
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 1
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 12
    i32x4.extract_lane 0
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 13
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 5
    local.get 6
    local.get 6
    local.get 5
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 3
    local.get 4
    local.get 4
    local.get 3
    f32x4.gt
    v128.bitselect
    local.get 11
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 3
    i32x4.extract_lane 3
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 2
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 1
    i32.const 1
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 0
    i32.const 1
    i32.shl
    i32.add
    v128.load16_splat
    v128.load16_lane 1
    v128.load16_lane 2
    v128.load16_lane 3
    v128.load16_lane 4
    v128.load16_lane 5
    v128.load16_lane 6
    v128.load16_lane 7
    local.tee 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11760
  ;; Initial table slot: 8899
  (func $fn_11760 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 32
    i32.sub
    call $fn_2726)
  ;; Function 11761
  ;; Initial table slot: 8898
  (func $fn_11761 (type 0) (param i32)
    local.get 0
    call $fn_2720
    local.get 0
    i32.const 32
    i32.sub
    call $fn_2728)
  ;; Function 11762
  ;; Initial table slot: 8897
  (func $fn_11762 (type 0) (param i32)
    local.get 0
    call $fn_2719
    local.get 0
    i32.const 32
    i32.sub
    call $fn_2727)
  ;; Function 11763
  ;; Initial table slot: 8896
  (func $fn_11763 (type 0) (param i32)
    local.get 0
    i32.const 32
    i32.sub
    call $fn_3684)
  ;; Function 11764
  ;; Initial table slot: 8895
  (func $fn_11764 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1852060
    i32.store offset=48
    local.get 0
    i32.const 1851932
    i32.store
    local.get 0
    i32.const 32
    i32.sub
    local.set 2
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
      call $fn_241
    end
    local.get 0
    i32.const 48
    i32.add
    local.set 1
    local.get 0
    i32.const 1851504
    call $fn_1272
    local.set 3
    local.get 2
    i32.const 1851536
    i32.store
    local.get 0
    i32.const 1851664
    i32.store offset=48
    block  ;; label = @1
      local.get 3
      i32.const 16
      i32.sub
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
      call $free
    end
    local.get 1
    i32.const 1835004
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load offset=204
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
      call $fn_744
      call $free
    end
    local.get 1
    call $fn_656
    drop
    local.get 2)
  ;; Function 11765
  ;; Initial table slot: 8891
  (func $fn_11765 (type 0) (param i32)
    local.get 0
    i32.const 32
    i32.add
    call $fn_2720
    local.get 0
    call $fn_2728)
  ;; Function 11766
  ;; Initial table slot: 8890
  (func $fn_11766 (type 0) (param i32)
    local.get 0
    i32.const 32
    i32.add
    call $fn_2719
    local.get 0
    call $fn_2727)
  ;; Function 11767
  ;; Initial table slot: 8888
  (func $fn_11767 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_2726)
  ;; Function 11768
  ;; Initial table slot: 8886
  (func $fn_11768 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1852060
    i32.store offset=80
    local.get 0
    i32.const 1851932
    i32.store offset=32
    local.get 0
    i32.const 32
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=48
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
    i32.const 1851504
    call $fn_1272
    drop
    local.get 0
    i32.const 1851664
    i32.store offset=80
    local.get 0
    i32.const 1851536
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    i32.const 80
    i32.add
    local.get 0
    i32.const 1835004
    i32.store offset=80
    block  ;; label = @1
      local.get 0
      i32.load offset=236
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0)
  ;; Function 11769
  ;; Public source: portable::lowp::store_rg88(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 767
  (func $fn_11769 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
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
    local.get 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    i32.const 8
    i16x8.shl
    local.get 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.min_u
    v128.or
    v128.store align=2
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
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11770
  ;; Initial table slot: 8868
  (func $fn_11770 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 24
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 1850992
    i32.load
    local.tee 1
    i32.store
    local.get 0
    local.get 1
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1851004
    i32.load
    i32.store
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
      call $fn_241
    end
    local.get 0
    i32.const 1850996
    call $fn_1272
    local.tee 0
    i32.const 1835004
    i32.store offset=48
    local.get 0
    i32.const 48
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=204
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0
    call $free)
  ;; Function 11771
  ;; Initial table slot: 8867
  (func $fn_11771 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 24
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 1850992
    i32.load
    local.tee 1
    i32.store
    local.get 0
    local.get 1
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1851004
    i32.load
    i32.store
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
      call $fn_241
    end
    local.get 0
    i32.const 1850996
    call $fn_1272
    local.tee 0
    i32.const 1835004
    i32.store offset=48
    local.get 0
    i32.const 48
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=204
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0)
  ;; Function 11772
  ;; Initial table slot: 8858
  (func $fn_11772 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1850992
    i32.load
    local.tee 1
    i32.store
    local.get 0
    local.get 1
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1851004
    i32.load
    i32.store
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
      call $fn_241
    end
    local.get 0
    i32.const 1850996
    call $fn_1272
    local.tee 0
    i32.const 1835004
    i32.store offset=48
    local.get 0
    i32.const 48
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=204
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0
    call $free)
  ;; Function 11773
  ;; Initial table slot: 8857
  (func $fn_11773 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1850992
    i32.load
    local.tee 1
    i32.store
    local.get 0
    local.get 1
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1851004
    i32.load
    i32.store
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
      call $fn_241
    end
    local.get 0
    i32.const 1850996
    call $fn_1272
    local.tee 0
    i32.const 1835004
    i32.store offset=48
    local.get 0
    i32.const 48
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=204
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0)
  ;; Function 11774
  ;; Public source: GrGLRenderTarget::alwaysClearStencil() const | src/gpu/ganesh/gl/GrGLRenderTarget.cpp (shared by several files) | match: exact
  ;; Initial table slot: 8852
  (func $fn_11774 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load8_u offset=148
    i32.const 2
    i32.and
    i32.const 1
    i32.shr_u)
  ;; Function 11775
  ;; Initial table slot: 8902
  (func $fn_11775 (type 0) (param i32)
    local.get 0
    i32.const 32
    i32.sub
    call $fn_2725)
  ;; Function 11776
  ;; Initial table slot: 8892
  (func $fn_11776 (type 0) (param i32)
    local.get 0
    call $fn_2725)
  ;; Function 11777
  ;; Public source: virtual thunk to GrGLTextureRenderTarget::onGpuMemorySize() const | src/gpu/ganesh/gl/GrGLTextureRenderTarget.cpp | match: exact
  ;; Initial table slot: 8908
  (func $fn_11777 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.tee 2
    local.get 0
    local.get 0
    i32.load
    i32.const 44
    i32.sub
    i32.load
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i64.load offset=140 align=4
    local.tee 4
    i64.store offset=16
    local.get 0
    i32.load offset=72
    local.set 3
    local.get 0
    i32.load offset=8
    local.set 0
    local.get 1
    local.get 4
    i64.store offset=8
    local.get 2
    local.get 1
    i32.const 8
    i32.add
    local.get 3
    local.get 0
    i32.const 0
    i32.ne
    i32.const 0
    call $fn_769
    local.get 2
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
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
    local.get 1
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 11778
  ;; Public source: non-virtual thunk to GrGLTextureRenderTarget::onGpuMemorySize() const | src/gpu/ganesh/gl/GrGLTextureRenderTarget.cpp | match: exact
  ;; Initial table slot: 8901
  (func $fn_11778 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.tee 2
    local.get 0
    i32.const 32
    i32.sub
    local.tee 3
    local.get 3
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i64.load offset=140 align=4
    local.tee 4
    i64.store offset=16
    local.get 0
    i32.const 24
    i32.sub
    i32.load
    local.set 3
    local.get 0
    i32.load offset=40
    local.set 0
    local.get 1
    local.get 4
    i64.store offset=8
    local.get 2
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    local.get 3
    i32.const 0
    i32.ne
    i32.const 0
    call $fn_769
    local.get 2
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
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
    local.get 1
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 11779
  ;; Public source: GrGLTextureRenderTarget::onGpuMemorySize() const | src/gpu/ganesh/gl/GrGLTextureRenderTarget.cpp | match: exact
  ;; Initial table slot: 8885
  (func $fn_11779 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.tee 2
    local.get 0
    local.get 0
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i64.load offset=140 align=4
    local.tee 4
    i64.store offset=16
    local.get 0
    i32.load offset=72
    local.set 3
    local.get 0
    i32.load offset=8
    local.set 0
    local.get 1
    local.get 4
    i64.store offset=8
    local.get 2
    local.get 1
    i32.const 8
    i32.add
    local.get 3
    local.get 0
    i32.const 0
    i32.ne
    i32.const 0
    call $fn_769
    local.get 2
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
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
    local.get 1
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 11780
  ;; Public source: portable::lowp::load_rg88_dst(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 766
  (func $fn_11780 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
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
    v128.load align=2
    local.tee 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11781
  ;; Public source: virtual thunk to GrGLTextureRenderTarget::dumpMemoryStatistics(SkTraceMemoryDump*) const | src/gpu/ganesh/gl/GrGLTextureRenderTarget.cpp | match: exact
  ;; Initial table slot: 8903
  (func $fn_11781 (type 2) (param i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 32
    i32.add
    local.get 1
    call $fn_2159
    local.get 0
    local.get 1
    call $fn_2161)
  ;; Function 11782
  ;; Initial table slot: 8900
  (func $fn_11782 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_2159
    local.get 0
    i32.const 32
    i32.sub
    local.get 1
    call $fn_2161)
  ;; Function 11783
  ;; Initial table slot: 8889
  (func $fn_11783 (type 2) (param i32 i32)
    local.get 0
    i32.const 32
    i32.add
    local.get 1
    call $fn_2159
    local.get 0
    local.get 1
    call $fn_2161)
  ;; Function 11784
  ;; Public source: virtual thunk to GrGLRenderTarget::dumpMemoryStatistics(SkTraceMemoryDump*) const | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8866
  (func $fn_11784 (type 2) (param i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.get 1
    call $fn_2159)
  ;; Function 11785
  ;; Public source: GrGLRenderTarget::canAttemptStencilAttachment(bool) const | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8856
  (func $fn_11785 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 2
    local.get 0
    i32.load8_u offset=39
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 1
      local.get 0
      i32.load offset=12
      i32.const 1
      i32.eq
      i32.and
    end)
  ;; Function 11786
  ;; Public source: virtual thunk to GrGLRenderTarget::onAbandon() | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8870
  (func $fn_11786 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 32
    i32.sub
    i32.load
    i32.add
    local.tee 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    call $fn_1612)
  ;; Function 11787
  ;; Public source: virtual thunk to GrGLRenderTarget::onRelease() | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8869
  (func $fn_11787 (type 0) (param i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 28
      i32.sub
      i32.load
      i32.add
      local.tee 0
      i32.load8_u offset=39
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=112
      local.set 1
      local.get 0
      i32.load offset=24
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 1
        local.get 2
        call $fn_933
        local.get 0
        i32.load offset=24
      else
        i32.const 0
      end
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        call $fn_933
      end
      local.get 0
      i32.load offset=28
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=112
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 812
      i32.add
      i32.const 1
      local.get 0
      i32.const 28
      i32.add
      local.get 1
      i32.load offset=808
      call_indirect (type 4)
    end
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    call $fn_1612)
  ;; Function 11788
  ;; Public source: portable::lowp::load_rg88(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 765
  (func $fn_11788 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 11
    i32.load
    local.get 11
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
    v128.load align=2
    local.tee 3
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 3
    i32.const 8
    i16x8.shr_u
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11789
  ;; Public source: GrGLRenderTarget::completeStencilAttachment(GrAttachment*, bool) | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8861
  (func $fn_11789 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.const 4
    local.get 2
    select
    i32.add
    i32.load
    i32.ne
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.add
      i32.const 1
      i32.store8 offset=36
    end
    i32.const 1)
  ;; Function 11790
  ;; Public source: virtual thunk to GrGLRenderTarget::onGpuMemorySize() const | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8871
  (func $fn_11790 (type 1) (param i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.tee 2
    local.get 0
    local.get 0
    i32.load
    i32.const 44
    i32.sub
    i32.load
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 2)
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i64.load offset=140 align=4
    local.tee 3
    i64.store offset=16
    local.get 0
    i32.load offset=40
    local.set 0
    local.get 1
    local.get 3
    i64.store offset=8
    local.get 2
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    i32.const 0
    i32.const 0
    call $fn_769
    local.get 2
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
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
    local.get 1
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 11791
  ;; Public source: GrGLRenderTarget::onGpuMemorySize() const | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8864
  (func $fn_11791 (type 1) (param i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.tee 2
    local.get 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 2)
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i64.load offset=140 align=4
    local.tee 3
    i64.store offset=16
    local.get 0
    i32.load offset=40
    local.set 0
    local.get 1
    local.get 3
    i64.store offset=8
    local.get 2
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    i32.const 0
    i32.const 0
    call $fn_769
    local.get 2
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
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
    local.get 1
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 11792
  ;; Initial table slot: 8873
  (func $fn_11792 (type 2) (param i32 i32)
    local.get 1
    local.get 1
    i32.load
    i32.const 52
    i32.sub
    i32.load
    i32.add
    i32.load offset=32
    local.tee 1
    i32.const 28
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    i32.const 878460
    i32.add
    i32.load
    i32.const 3553
    call $fn_1154)
  ;; Function 11793
  ;; Initial table slot: 8862
  (func $fn_11793 (type 2) (param i32 i32)
    local.get 1
    i32.load offset=32
    local.tee 1
    i32.const 28
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    i32.const 878460
    i32.add
    i32.load
    i32.const 3553
    call $fn_1154)
  ;; Function 11794
  ;; Public source: GrGLRenderTarget::getBackendRenderTarget() const | src/gpu/ganesh/gl/GrGLRenderTarget.cpp | match: exact
  ;; Initial table slot: 8855
  (func $fn_11794 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.const 20
    i32.const 24
    local.get 1
    i32.load offset=12
    local.tee 2
    i32.const 1
    i32.gt_s
    local.tee 3
    select
    i32.add
    i32.load
    i32.store offset=116
    local.get 1
    i32.load offset=32
    local.tee 5
    i32.const 28
    i32.lt_u
    if  ;; label = @1
      local.get 4
      local.get 5
      i32.const 2
      i32.shl
      i32.const 878460
      i32.add
      i32.load
      i32.store offset=120
      local.get 4
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.tee 5
      i32.add
      i32.load8_u offset=152
      i32.store8 offset=124
      block  ;; label = @2
        local.get 1
        i32.const 8
        i32.const 4
        local.get 3
        select
        i32.add
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 4
        i32.const 8
        i32.add
        local.tee 2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        local.get 2
        i32.load8_u offset=96
        i32.const 1
        i32.eq
        if (result i32)  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.set 3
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
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 5
        local.get 1
        i32.load offset=12
        local.set 2
      end
      local.get 0
      local.get 1
      local.get 5
      i32.add
      local.tee 0
      i32.load offset=140
      local.get 0
      i32.load offset=144
      local.get 2
      local.get 3
      local.get 4
      i32.const 116
      i32.add
      call $via_make_onscreen_gl_surface_6091
      local.get 4
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 11795
  ;; Initial table slot: 8844
  (func $fn_11795 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1835004
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=156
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
      call $fn_744
      call $free
    end
    local.get 0
    call $fn_656
    call $free)
  ;; Function 11796
  ;; Initial table slot: 8850
  (func $fn_11796 (type 0) (param i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_s offset=139
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=136
        i32.store offset=24
        local.get 1
        local.get 0
        i64.load offset=128 align=4
        i64.store offset=16
        br 1 (;@1;)
      end
      local.get 1
      i32.const 16
      i32.add
      local.get 0
      i32.load offset=128
      local.get 0
      i32.load offset=132
      call $fn_612
    end
    local.get 1
    i32.load offset=20
    local.get 1
    i32.load8_s offset=27
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.set 3
    local.get 2
    if  ;; label = @1
      local.get 1
      i32.load offset=24
      drop
      local.get 1
      i32.load offset=16
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load8_s offset=139
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=136
          i32.store offset=8
          local.get 1
          local.get 0
          i64.load offset=128 align=4
          i64.store
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.load offset=128
        local.get 0
        i32.load offset=132
        call $fn_612
      end
      local.get 1
      local.get 1
      i32.const 70213
      i32.const 6
      call $fn_260
      local.tee 2
      i32.load offset=8
      i32.store offset=24
      local.get 1
      local.get 2
      i64.load align=4
      i64.store offset=16
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        drop
        local.get 1
        i32.load
        call $free
      end
      local.get 0
      i32.load offset=112
      i32.load offset=72
      local.tee 2
      i32.load offset=84
      i32.load8_u offset=168
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 2
        i32.const 4052
        i32.add
        i32.const 5890
        local.get 0
        i32.load offset=196
        i32.const -1
        local.get 1
        i32.load offset=16
        local.get 1
        i32.const 16
        i32.add
        local.get 1
        i32.load8_s offset=27
        i32.const 0
        i32.lt_s
        select
        local.get 2
        i32.load offset=4048
        call_indirect (type 9)
      end
      local.get 1
      i32.load8_s offset=27
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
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
  ;; Function 11797
  ;; Public source: portable::lowp::gather_8888(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 764
  (func $fn_11797 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load
    local.tee 1
    local.get 2
    v128.load32_splat offset=4
    local.tee 13
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 12
    local.get 2
    i32.load offset=12 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 5
    local.get 5
    local.get 12
    f32x4.gt
    v128.bitselect
    local.get 2
    i32.load8_u offset=80
    i32x4.splat
    local.tee 12
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 11
    local.get 2
    i32.load offset=8 align=1
    i32.const 1
    i32.sub
    i32x4.splat
    local.tee 3
    local.get 3
    local.get 11
    f32x4.gt
    v128.bitselect
    local.get 12
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 11
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 11
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 11
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 11
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 11
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    local.get 1
    local.get 13
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 6
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 6
    local.get 5
    local.get 5
    local.get 6
    f32x4.gt
    v128.bitselect
    local.get 12
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.gt
    v128.bitselect
    local.tee 4
    local.get 3
    local.get 3
    local.get 4
    f32x4.gt
    v128.bitselect
    local.get 12
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 3
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 3
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 3
    v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
    v128.and
    i16x8.narrow_i32x4_u
    local.tee 4
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 4
    i32.const 8
    i16x8.shr_u
    local.get 11
    i32.const 16
    i32x4.shr_u
    local.get 3
    i32.const 16
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    v128.and
    local.get 11
    i32.const 24
    i32x4.shr_u
    local.get 3
    i32.const 24
    i32x4.shr_u
    i16x8.narrow_i32x4_u
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))
  ;; Function 11798
  ;; Public source: GrGLAttachment::setMemoryBacking(SkTraceMemoryDump*, SkString const&) const | src/gpu/ganesh/gl/GrGLAttachment.cpp | match: close
  ;; Initial table slot: 8847
  (func $fn_11798 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.tee 3
    i32.const 1853300
    i32.store
    local.get 3
    local.get 0
    i32.load offset=196
    call $fn_1765
    local.get 1
    local.get 2
    i32.load
    i32.const 8
    i32.add
    i32.const 41464
    local.get 3
    i32.load
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 6)
    local.get 3
    call $fn_209
    drop
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11799
  ;; Public source: GrGLAttachment::backendFormat() const | src/gpu/ganesh/gl/GrGLAttachment.cpp | match: exact
  ;; Initial table slot: 8851
  (func $fn_11799 (type 2) (param i32 i32)
    local.get 1
    i32.load offset=192
    local.tee 1
    i32.const 28
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    i32.const 878348
    i32.add
    i32.load
    i32.const 0
    call $fn_1154)
