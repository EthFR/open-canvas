  ;; Function 9600
  ;; Initial table slot: 2941
  (func $fn_9600 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 f32 f32)
    local.get 1
    call $fn_293
    local.set 6
    local.get 1
    call $fn_269
    local.tee 3
    i32.const 4
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    local.get 1
    i32.load8_u offset=97
    local.set 4
    local.get 1
    call $fn_269
    local.tee 5
    i32.const 4
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      local.get 6
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 6
      f32.sub
      local.tee 7
      local.get 7
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=97
      local.set 1
      i32.const 20
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      local.get 3
      local.get 4
      select
      i32.store offset=12
      local.get 2
      local.get 6
      f32.store offset=8
      local.get 2
      i32.const 937772
      i32.store
      local.get 2
      i32.const 1
      i32.store offset=4
      local.get 2
      local.get 1
      local.get 5
      i32.const 1
      i32.and
      i32.eqz
      i32.or
      i32.store8 offset=16
    end
    local.get 0
    local.get 2
    i32.store)
  ;; Function 9601
  ;; Public source: SkBlurMaskFilterImpl::computeFastBounds(SkRect const&, SkRect*) const | src/core/SkBlurMaskFilterImpl.cpp | match: exact
  ;; Initial table slot: 2950
  (func $fn_9601 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32)
    local.get 1
    f32.load
    local.set 4
    local.get 1
    f32.load offset=4
    local.set 5
    local.get 1
    f32.load offset=8
    local.set 6
    local.get 2
    local.get 0
    f32.load offset=8
    f32.const 0x1.8p+1 (;=3;)
    f32.mul
    local.tee 3
    local.get 1
    f32.load offset=12
    f32.add
    f32.store offset=12
    local.get 2
    local.get 3
    local.get 6
    f32.add
    f32.store offset=8
    local.get 2
    local.get 5
    local.get 3
    f32.sub
    f32.store offset=4
    local.get 2
    local.get 4
    local.get 3
    f32.sub
    f32.store)
  ;; Function 9602
  ;; Initial table slot: 2953
  (func $fn_9602 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 v128 v128 v128 v128)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 6
    global.set 0
    i32.const 2
    local.set 10
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 9
      i32.const -2
      i32.and
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 12
            if  ;; label = @5
              local.get 1
              i32.load
              local.tee 8
              f32.load
              local.tee 18
              f32.const -0x1.fffcp+14 (;=-32767;)
              f32.lt
              br_if 4 (;@1;)
              local.get 8
              f32.load offset=4
              local.tee 21
              f32.const -0x1.fffcp+14 (;=-32767;)
              f32.lt
              br_if 4 (;@1;)
              local.get 8
              f32.load offset=8
              local.tee 19
              f32.const 0x1.fffcp+14 (;=32767;)
              f32.gt
              br_if 4 (;@1;)
              local.get 8
              f32.load offset=12
              local.tee 20
              f32.const 0x1.fffcp+14 (;=32767;)
              f32.gt
              br_if 4 (;@1;)
              local.get 19
              local.get 18
              f32.sub
              f32.const 0x1.fffcp+14 (;=32767;)
              f32.gt
              br_if 4 (;@1;)
              local.get 20
              local.get 21
              f32.sub
              f32.const 0x1.fffcp+14 (;=32767;)
              f32.gt
              br_if 4 (;@1;)
              i32.const 0
              local.set 10
              local.get 6
              i32.const 0
              i32.store offset=176
              local.get 6
              i32.const 0
              i32.store offset=156
              local.get 6
              local.get 20
              f32.ceil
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
              i32.store offset=172
              local.get 6
              local.get 19
              f32.ceil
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
              i32.store offset=168
              local.get 6
              local.get 21
              f32.floor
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
              i32.store offset=164
              local.get 6
              local.get 18
              f32.floor
              local.tee 18
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 18
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 18
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 18
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              i32.store offset=160
              local.get 6
              i32.const 1
              i32.store8 offset=180
              local.get 6
              i32.const 0
              i32.store8 offset=152
              local.get 6
              i64.const 0
              i64.store offset=144
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=128 align=8
              block  ;; label = @6
                local.get 12
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 0
                  f32.load offset=8
                  local.set 18
                  local.get 0
                  i32.load8_u offset=16
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    local.get 18
                    call $fn_692
                    local.set 18
                    local.get 0
                    i32.load offset=12
                    local.set 9
                  end
                  f32.const 0x1p+7 (;=128;)
                  local.get 18
                  local.get 18
                  f32.const 0x1p+7 (;=128;)
                  f32.gt
                  select
                  local.get 6
                  i32.const 128
                  i32.add
                  local.get 8
                  local.get 9
                  local.get 6
                  i32.const 184
                  i32.add
                  i32.const 0
                  call $fn_5240
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                local.get 0
                local.get 6
                i32.const 128
                i32.add
                local.get 6
                i32.const 156
                i32.add
                local.get 2
                local.get 6
                i32.const 184
                i32.add
                local.get 0
                i32.load
                i32.load offset=32
                call_indirect (type 10)
                i32.eqz
                br_if 5 (;@1;)
              end
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=112
              i32.const 2
              local.set 10
              local.get 6
              i32.load offset=164
              local.tee 1
              local.get 6
              i32.load offset=172
              local.tee 14
              i32.sub
              local.get 6
              i32.load offset=144
              local.get 6
              i32.load offset=136
              i32.sub
              i32.add
              local.tee 16
              i32.const 2
              i32.add
              local.set 9
              local.get 6
              i32.load offset=160
              local.tee 7
              local.get 6
              i32.load offset=168
              local.tee 15
              i32.sub
              local.get 6
              i32.load offset=140
              local.get 6
              i32.load offset=132
              i32.sub
              i32.add
              local.tee 17
              i32.const 2
              i32.add
              local.set 11
              i32.const 1
              local.set 13
              block  ;; label = @6
                local.get 12
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.set 3
                  local.get 7
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 8
                f32.load offset=20
                f32.ceil
                local.tee 18
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                local.get 18
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                f32.lt
                select
                local.tee 18
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                local.get 18
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                f32.gt
                select
                i32.trunc_sat_f32_s
                local.tee 3
                local.get 9
                local.get 1
                i32.sub
                i32.add
                local.set 9
                local.get 8
                f32.load offset=16
                f32.ceil
                local.tee 18
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                local.get 18
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                f32.lt
                select
                local.tee 18
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                local.get 18
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                f32.gt
                select
                i32.trunc_sat_f32_s
                local.tee 1
                local.get 11
                local.get 7
                i32.sub
                i32.add
                local.set 11
                local.get 8
                f32.load offset=28
                f32.floor
                local.tee 18
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                local.get 18
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                f32.lt
                select
                local.tee 18
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                local.get 18
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                f32.gt
                select
                i32.trunc_sat_f32_s
                local.set 14
                local.get 8
                f32.load offset=24
                f32.floor
                local.tee 18
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                local.get 18
                f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                f32.lt
                select
                local.tee 18
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                local.get 18
                f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                f32.gt
                select
                i32.trunc_sat_f32_s
                local.set 15
                i32.const 2
                local.set 13
              end
              local.get 6
              local.get 9
              i32.store offset=92
              local.get 6
              local.get 11
              i32.store offset=88
              local.get 15
              local.get 1
              local.get 17
              i32.add
              i32.sub
              i32.const 3
              i32.sub
              local.tee 1
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 14
              local.get 3
              local.get 16
              i32.add
              i32.sub
              i32.const 3
              i32.sub
              local.tee 3
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 8
              f32.load offset=8
              local.set 21
              local.get 8
              f32.load offset=12
              local.set 19
              local.get 8
              f32.load
              local.set 18
              local.get 6
              local.get 8
              f32.load offset=4
              local.tee 20
              f32.store offset=100
              local.get 6
              local.get 18
              f32.store offset=96
              local.get 6
              local.get 19
              local.get 3
              f32.convert_i32_s
              local.tee 19
              f32.sub
              local.tee 22
              f32.store offset=108
              local.get 6
              local.get 21
              local.get 1
              f32.convert_i32_s
              local.tee 21
              f32.sub
              local.tee 23
              f32.store offset=104
              local.get 23
              local.get 18
              f32.sub
              f32.const 0x1p+1 (;=2;)
              f32.lt
              br_if 4 (;@1;)
              local.get 22
              local.get 20
              f32.sub
              f32.const 0x1p+1 (;=2;)
              f32.lt
              br_if 4 (;@1;)
              local.get 12
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 8
                f32.load offset=24
                local.set 18
                local.get 8
                f32.load offset=28
                local.set 20
                local.get 6
                local.get 8
                i64.load offset=16 align=4
                i64.store offset=112
                local.get 6
                local.get 20
                local.get 19
                f32.sub
                f32.store offset=124
                local.get 6
                local.get 18
                local.get 21
                f32.sub
                f32.store offset=120
              end
              local.get 0
              f32.load offset=8
              local.set 18
              local.get 0
              i32.load8_u offset=16
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 18
                call $fn_692
                local.set 18
              end
              local.get 6
              i32.const 0
              i32.store8 offset=84
              local.get 6
              i32.const 0
              i32.store8 offset=56
              local.get 0
              i32.load offset=12
              local.set 7
              local.get 6
              local.get 6
              i32.const 96
              i32.add
              local.tee 8
              i64.extend_i32_u
              local.get 13
              i64.extend_i32_u
              i64.const 32
              i64.shl
              i64.or
              local.tee 24
              i64.store offset=8
              local.get 6
              local.get 24
              i64.store offset=24
              i32.const 0
              local.set 3
              global.get 0
              i32.const 96
              i32.sub
              local.tee 1
              global.set 0
              local.get 1
              i32.const 0
              i32.store8 offset=92
              local.get 1
              i32.const 0
              i32.store8 offset=60
              local.get 1
              f32.const 0x1p+7 (;=128;)
              local.get 18
              local.get 18
              f32.const 0x1p+7 (;=128;)
              f32.gt
              select
              local.tee 21
              local.get 7
              local.get 6
              i32.load offset=8
              local.get 6
              i32.load offset=12
              call $fn_5235
              local.set 7
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      if  ;; label = @10
                        local.get 5
                        local.get 7
                        i32.const 2926
                        local.get 1
                        i32.const 60
                        i32.add
                        local.get 5
                        i32.load
                        i32.load offset=8
                        call_indirect (type 8)
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 7
                      i32.const 2926
                      local.get 1
                      i32.const 60
                      i32.add
                      call $fn_1207
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 1
                    i32.load8_u offset=92
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 1
                    i32.load offset=80
                    local.set 7
                    local.get 1
                    i32.load8_u offset=84
                    local.set 9
                    local.get 6
                    local.get 1
                    i32.load offset=88
                    local.tee 3
                    i32.load offset=24
                    i32.store offset=56
                    local.get 1
                    v128.load offset=64 align=4
                    local.set 28
                    local.get 6
                    i32.const 1
                    i32.store8 offset=84
                    local.get 6
                    local.get 9
                    i32.store8 offset=80
                    local.get 6
                    local.get 7
                    i32.store offset=76
                    local.get 6
                    local.get 28
                    v128.store offset=60 align=4
                  end
                  local.get 6
                  local.get 3
                  i32.store offset=52
                  local.get 1
                  i32.const 96
                  i32.add
                  global.set 0
                  br 1 (;@6;)
                end
                call $fn_237
                unreachable
              end
              block  ;; label = @6
                local.get 6
                i32.load offset=52
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.store8 offset=48
                  local.get 6
                  i64.const 0
                  i64.store offset=40
                  local.get 6
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=24 align=8
                  block  ;; label = @8
                    local.get 12
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 6
                        i32.const 156
                        i32.add
                        local.tee 12
                        local.set 7
                        global.get 0
                        i32.const 672
                        i32.sub
                        local.tee 3
                        global.set 0
                        local.get 13
                        if  ;; label = @11
                          local.get 8
                          f32.load
                          local.set 18
                          local.get 8
                          f32.load offset=4
                          local.set 19
                          local.get 8
                          f32.load offset=8
                          local.set 20
                          local.get 8
                          f32.load offset=12
                          local.set 22
                          local.get 7
                          i32.const 1
                          i32.store8 offset=24
                          local.get 7
                          local.get 22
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
                          i32.store offset=16
                          local.get 7
                          local.get 20
                          f32.ceil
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
                          local.tee 1
                          i32.store offset=12
                          local.get 7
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
                          i32.store offset=8
                          local.get 7
                          local.get 18
                          f32.floor
                          local.tee 18
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 18
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 18
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 18
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          local.tee 9
                          i32.store offset=4
                          local.get 7
                          local.get 1
                          local.get 9
                          i32.sub
                          i32.const 3
                          i32.add
                          i32.const -4
                          i32.and
                          i32.store offset=20
                          i32.const 0
                          local.set 1
                          block  ;; label = @12
                            local.get 7
                            i64.load32_s offset=20
                            local.get 7
                            i32.load offset=16
                            local.get 7
                            i32.load offset=8
                            i32.sub
                            i64.extend_i32_s
                            i64.mul
                            local.tee 25
                            i32.wrap_i64
                            i32.const 0
                            local.get 25
                            i64.const 1
                            i64.sub
                            i64.const 2147483647
                            i64.lt_u
                            select
                            local.tee 9
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            local.get 9
                            i32.const 1
                            call $fn_1248
                            local.tee 9
                            i32.store
                            local.get 9
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 7
                            v128.load64_zero offset=4 align=4
                            local.set 28
                            local.get 3
                            i32.const 208
                            i32.add
                            local.get 7
                            i32.const 4
                            i32.add
                            call $fn_1568
                            local.set 9
                            local.get 3
                            local.get 28
                            i32x4.neg
                            i64x2.extend_low_i32x4_s
                            local.tee 29
                            local.get 7
                            v128.load offset=4 align=4
                            local.tee 31
                            i64x2.extend_low_i32x4_s
                            i64x2.add
                            local.tee 30
                            v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
                            local.get 30
                            v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
                            i64x2.lt_s
                            v128.bitselect
                            local.tee 30
                            v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
                            local.get 30
                            v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
                            i64x2.gt_s
                            v128.bitselect
                            local.get 29
                            local.get 31
                            i64x2.extend_high_i32x4_s
                            i64x2.add
                            local.tee 29
                            v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
                            local.get 29
                            v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
                            i64x2.lt_s
                            v128.bitselect
                            local.tee 29
                            v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
                            local.get 29
                            v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
                            i64x2.gt_s
                            v128.bitselect
                            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                            v128.store offset=256
                            local.get 9
                            local.get 3
                            i32.const 256
                            i32.add
                            call $fn_1567
                            local.get 7
                            i32.load offset=12
                            local.get 7
                            i32.load offset=4
                            i32.sub
                            local.set 10
                            local.get 7
                            i32.load offset=16
                            local.get 7
                            i32.load offset=8
                            i32.sub
                            local.set 11
                            local.get 3
                            i32.const 188
                            i32.add
                            local.tee 1
                            i64.const 8589934593
                            i64.store offset=4 align=4
                            local.get 1
                            i32.const 0
                            i32.store
                            local.get 1
                            local.get 10
                            i64.extend_i32_u
                            local.get 11
                            i64.extend_i32_u
                            i64.const 32
                            i64.shl
                            i64.or
                            i64.store offset=12 align=4
                            local.get 7
                            i32.load
                            local.set 10
                            local.get 3
                            local.get 7
                            i32.load offset=20
                            i32.store offset=164
                            local.get 3
                            local.get 10
                            i32.store offset=160
                            local.get 3
                            i32.const 168
                            i32.add
                            local.set 7
                            local.get 1
                            i32.load
                            local.tee 10
                            if  ;; label = @13
                              local.get 10
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                            end
                            local.get 7
                            local.get 10
                            i32.store
                            local.get 7
                            local.get 1
                            i64.load offset=4 align=4
                            i64.store offset=4 align=4
                            local.get 7
                            local.get 3
                            local.get 3
                            i64.load offset=200 align=4
                            i64.store offset=180 align=4
                            local.get 3
                            i64.const 69784829952
                            i64.store offset=144
                            local.get 3
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=128
                            local.get 3
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=112
                            local.get 3
                            i32.const 112
                            i32.add
                            local.tee 10
                            local.get 28
                            i32x4.extract_lane 0
                            f32.convert_i32_s
                            f32.neg
                            local.get 28
                            i32x4.extract_lane 1
                            f32.convert_i32_s
                            f32.neg
                            call $fn_292
                            local.get 3
                            i32.const -64
                            i32.sub
                            call $fn_728
                            local.tee 1
                            i32.const 1412
                            i32.store offset=32
                            local.get 1
                            local.get 10
                            i32.store offset=36
                            local.get 1
                            local.get 3
                            i64.load offset=160
                            i64.store offset=4 align=4
                            local.get 1
                            i32.const 12
                            i32.add
                            local.tee 14
                            local.get 7
                            call $fn_360
                            local.get 3
                            i64.load offset=180 align=4
                            local.set 25
                            local.get 1
                            local.get 9
                            i32.store offset=40
                            local.get 1
                            local.get 25
                            i64.store offset=24 align=4
                            local.get 3
                            i32.const 12
                            i32.add
                            local.tee 7
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store align=4
                            local.get 7
                            i32.const 0
                            i32.store offset=48
                            local.get 7
                            i64.const 4647714815446351872
                            i64.store offset=40 align=4
                            local.get 7
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store offset=16 align=4
                            local.get 7
                            i64.const 4575657221408423936
                            i64.store offset=32 align=4
                            local.get 7
                            local.tee 10
                            local.get 7
                            i32.load offset=48
                            i32.const 1
                            i32.or
                            i32.store offset=48
                            block  ;; label = @13
                              local.get 13
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 1
                                local.get 8
                                local.get 7
                                i32.const 0
                                i32.const 0
                                call $fn_1383
                                br 1 (;@13;)
                              end
                              local.get 3
                              i32.const 256
                              i32.add
                              call $fn_399
                              local.tee 13
                              local.get 8
                              i32.const 0
                              i32.const 0
                              call $fn_1045
                              local.get 8
                              i32.const 16
                              i32.add
                              i32.const 0
                              i32.const 0
                              call $fn_1045
                              local.tee 8
                              i32.const 1
                              i32.store8 offset=388
                              local.get 3
                              i32.const 664
                              i32.add
                              local.tee 7
                              local.get 8
                              i32.const 0
                              call $fn_391
                              local.get 13
                              call $fn_345
                              drop
                              local.get 1
                              local.get 7
                              local.get 10
                              i32.const 0
                              i32.const 0
                              call $fn_832
                              local.get 7
                              call $fn_217
                              drop
                            end
                            local.get 10
                            call $fn_249
                            drop
                            local.get 1
                            i32.const 916276
                            i32.store
                            local.get 14
                            call $fn_211
                            drop
                            call $fn_211
                            drop
                            local.get 3
                            i32.const 188
                            i32.add
                            call $fn_211
                            drop
                            local.get 9
                            call $fn_567
                            i32.const 1
                            local.set 1
                          end
                          local.get 3
                          i32.const 672
                          i32.add
                          global.set 0
                          local.get 1
                          br 1 (;@10;)
                        end
                        unreachable
                      end
                      i32.eqz
                      br_if 6 (;@3;)
                      local.get 6
                      i32.load offset=156
                      local.set 1
                      local.get 0
                      local.get 6
                      i32.const 24
                      i32.add
                      local.get 12
                      local.get 2
                      i32.const 0
                      local.get 0
                      i32.load
                      i32.load offset=32
                      call_indirect (type 10)
                      local.get 1
                      if  ;; label = @10
                        local.get 1
                        call $free_if_nonzero_208
                      end
                      br_if 1 (;@8;)
                      br 6 (;@3;)
                    end
                    local.get 0
                    f32.load offset=8
                    local.set 18
                    local.get 0
                    i32.load8_u offset=16
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      local.get 18
                      call $fn_692
                      local.set 18
                    end
                    f32.const 0x1p+7 (;=128;)
                    local.get 18
                    local.get 18
                    f32.const 0x1p+7 (;=128;)
                    f32.gt
                    select
                    local.get 6
                    i32.const 24
                    i32.add
                    local.get 6
                    i32.const 96
                    i32.add
                    local.get 0
                    i32.load offset=12
                    i32.const 0
                    i32.const 2
                    call $fn_5240
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  local.get 6
                  i32.const 20
                  i32.add
                  local.set 3
                  local.get 0
                  i32.load offset=12
                  local.set 8
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 1
                  global.set 0
                  local.get 6
                  i32.const 24
                  i32.add
                  local.tee 2
                  call $fn_2675
                  local.set 0
                  block  ;; label = @8
                    local.get 5
                    if  ;; label = @9
                      local.get 3
                      local.get 5
                      local.get 0
                      local.get 5
                      i32.load
                      i32.load offset=56
                      call_indirect (type 4)
                      br 1 (;@8;)
                    end
                    local.get 3
                    local.get 0
                    call $fn_3288
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.load
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    if  ;; label = @9
                      local.get 7
                      i32.load offset=24
                      local.get 2
                      i32.load
                      local.get 0
                      memory.copy
                    end
                    local.get 2
                    i32.load
                    call $free_if_nonzero_208
                    local.get 2
                    local.get 3
                    i32.load
                    local.tee 0
                    i32.load offset=24
                    i32.store
                    local.get 1
                    local.get 24
                    i64.store offset=24
                    local.get 0
                    i32.const 0
                    call $fn_468
                    local.get 1
                    local.get 0
                    i32.store offset=20
                    local.get 1
                    local.get 1
                    i64.load offset=24
                    i64.store offset=8
                    global.get 0
                    i32.const -64
                    i32.add
                    local.tee 7
                    global.set 0
                    local.get 7
                    i32.const 4
                    i32.add
                    local.get 21
                    local.get 8
                    local.get 1
                    i32.load offset=8
                    local.get 1
                    i32.load offset=12
                    call $fn_5235
                    local.set 3
                    i32.const 104
                    call $allocate_or_abort_207
                    local.set 0
                    local.get 1
                    i32.load offset=20
                    local.set 8
                    local.get 0
                    i32.const 937732
                    i32.store
                    local.get 0
                    i64.const 0
                    i64.store offset=4 align=4
                    local.get 0
                    local.get 3
                    i64.load align=4
                    i64.store offset=12 align=4
                    local.get 0
                    local.get 3
                    v128.load offset=8 align=4
                    v128.store offset=20 align=4
                    local.get 0
                    local.get 3
                    v128.load offset=24 align=4
                    v128.store offset=36 align=4
                    local.get 0
                    local.get 3
                    v128.load offset=40 align=4
                    v128.store offset=52 align=4
                    local.get 0
                    local.get 3
                    i32.load offset=56
                    i32.store offset=68
                    local.get 2
                    i32.load offset=20
                    local.set 3
                    local.get 2
                    i32.load8_u offset=24
                    local.set 9
                    local.get 0
                    i32.const 0
                    i32.store offset=72
                    local.get 2
                    v128.load offset=4 align=4
                    local.set 28
                    local.get 0
                    local.get 8
                    i32.store offset=100
                    local.get 0
                    local.get 9
                    i32.store8 offset=96
                    local.get 0
                    local.get 3
                    i32.store offset=92
                    local.get 0
                    local.get 28
                    v128.store offset=76 align=4
                    local.get 8
                    i32.const 1
                    call $fn_468
                    block  ;; label = @9
                      local.get 5
                      if  ;; label = @10
                        local.get 5
                        local.get 0
                        i32.const 0
                        local.get 5
                        i32.load
                        i32.load offset=12
                        call_indirect (type 4)
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.const 0
                      call $fn_1206
                    end
                    local.get 7
                    i32.const -64
                    i32.sub
                    global.set 0
                    local.get 1
                    i32.load offset=20
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 1
                  i32.const 32
                  i32.add
                  global.set 0
                  local.get 6
                  i32.load offset=20
                  local.set 1
                  local.get 6
                  i32.const 0
                  i32.store offset=20
                  local.get 6
                  i32.load offset=52
                  local.set 0
                  local.get 6
                  local.get 1
                  i32.store offset=52
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                    local.get 6
                    i32.load offset=20
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 6
                  i32.const -64
                  i32.sub
                  local.get 6
                  v128.load offset=32 align=8
                  v128.store align=8
                  local.get 6
                  local.get 6
                  i32.load offset=48
                  i32.store offset=80
                  local.get 6
                  local.get 6
                  i64.load offset=24
                  i64.store offset=56
                  local.get 6
                  i32.const 1
                  i32.store8 offset=84
                  br 1 (;@6;)
                end
                local.get 6
                i32.load8_u offset=84
                i32.const 1
                i32.and
                i32.eqz
                br_if 2 (;@4;)
              end
              local.get 6
              i64.load32_s offset=68
              local.set 24
              local.get 6
              i64.load32_s offset=60
              local.set 25
              local.get 6
              i64.load32_s offset=72
              local.set 26
              local.get 6
              i64.load32_s offset=64
              local.set 27
              local.get 6
              local.get 6
              i32.load8_u offset=80
              i32.store8 offset=48
              local.get 6
              local.get 6
              i32.load offset=76
              i32.store offset=44
              local.get 6
              i64.const 0
              i64.store offset=28 align=4
              local.get 6
              local.get 6
              i32.load offset=56
              i32.store offset=24
              local.get 6
              i64.const -2147483647
              i64.const 2147483647
              local.get 26
              local.get 27
              i64.sub
              local.tee 26
              local.get 26
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 26
              local.get 26
              i64.const -2147483647
              i64.le_s
              select
              i64.store32 offset=40
              local.get 6
              i64.const -2147483647
              i64.const 2147483647
              local.get 24
              local.get 25
              i64.sub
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
              i64.store32 offset=36
              global.get 0
              i32.const -64
              i32.add
              local.tee 0
              global.set 0
              local.get 4
              i32.load8_u offset=56
              i32.const 1
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load offset=52
                  local.tee 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    i32.load
                    call $free_if_nonzero_208
                    local.get 4
                    i32.load offset=52
                    local.tee 1
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  i32.const 0
                  call $via_image_make_copy_with_default_mipmaps_287
                end
                local.get 4
                i32.const 0
                i32.store8 offset=56
              end
              local.get 0
              local.get 6
              i32.const 128
              i32.add
              i32.const 4
              i32.or
              v128.load align=4
              v128.store offset=48 align=8
              local.get 0
              local.get 6
              i64.load offset=88 align=4
              i64.store offset=40
              local.get 6
              i32.load offset=52
              local.set 1
              local.get 6
              i32.const 0
              i32.store offset=52
              local.get 0
              local.get 1
              i32.store offset=36
              local.get 0
              local.get 0
              v128.load offset=48 align=8
              v128.store offset=16 align=8
              local.get 0
              local.get 0
              i64.load offset=40
              i64.store offset=8
              local.get 4
              local.get 6
              i32.const 24
              i32.add
              local.get 0
              i32.const 16
              i32.add
              local.get 0
              i32.const 8
              i32.add
              local.get 0
              i32.const 36
              i32.add
              call $fn_5759
              drop
              local.get 0
              i32.load offset=36
              local.tee 1
              if  ;; label = @6
                local.get 1
                i32.const 0
                call $via_image_make_copy_with_default_mipmaps_287
              end
              local.get 4
              i32.const 1
              i32.store8 offset=56
              local.get 0
              i32.const -64
              i32.sub
              global.set 0
              i32.const 1
              br 3 (;@2;)
            end
            unreachable
          end
          call $fn_237
          unreachable
        end
        i32.const 0
      end
      local.set 10
      local.get 6
      i32.load offset=52
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 6
    i32.const 192
    i32.add
    global.set 0
    local.get 10)
  ;; Function 9603
  ;; Initial table slot: 2954
  (func $fn_9603 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 i64 i64 i64 i64 v128 v128 v128 v128)
    global.get 0
    i32.const 208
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
                i32.load offset=48
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              local.get 0
              i32.const 0
              i32.store8 offset=56
              local.get 0
              i32.const 0
              i32.store8
              br 3 (;@2;)
            end
            local.get 0
            i32.const 0
            i32.store8 offset=56
            local.get 0
            i32.const 0
            i32.store8
            br 2 (;@2;)
          end
          local.get 0
          i32.const 0
          i32.store8 offset=56
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=56
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            f32.load
            local.tee 16
            f32.const -0x1.fffcp+14 (;=-32767;)
            f32.lt
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=4
            local.tee 15
            f32.const -0x1.fffcp+14 (;=-32767;)
            f32.lt
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=8
            local.tee 17
            f32.const 0x1.fffcp+14 (;=32767;)
            f32.gt
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=12
            local.tee 18
            f32.const 0x1.fffcp+14 (;=32767;)
            f32.gt
            br_if 0 (;@4;)
            local.get 17
            local.get 16
            f32.sub
            f32.const 0x1.fffcp+14 (;=32767;)
            f32.gt
            br_if 0 (;@4;)
            local.get 18
            local.get 15
            f32.sub
            f32.const 0x1.fffcp+14 (;=32767;)
            f32.gt
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store8 offset=56
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.store8 offset=196
        local.get 4
        i32.const 0
        i32.store offset=192
        local.get 4
        i32.const 0
        i32.store offset=172
        local.get 4
        local.get 18
        f32.ceil
        local.tee 18
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 18
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 18
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 18
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=188
        local.get 4
        local.get 17
        f32.ceil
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
        i32.store offset=184
        local.get 4
        local.get 15
        f32.floor
        local.tee 15
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 15
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 15
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 15
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=180
        local.get 4
        local.get 16
        f32.floor
        local.tee 16
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 16
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 16
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 16
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=176
        local.get 4
        i32.const 0
        i32.store8 offset=168
        local.get 4
        i64.const 0
        i64.store offset=160
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=144 align=8
        local.get 1
        local.get 4
        i32.const 144
        i32.add
        local.get 4
        i32.const 172
        i32.add
        local.get 3
        local.get 4
        i32.const 200
        i32.add
        local.get 1
        i32.load
        i32.load offset=32
        call_indirect (type 10)
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=56
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 4
        i32.load offset=200
        local.tee 6
        local.get 2
        f32.load offset=32
        local.tee 16
        local.get 2
        f32.load offset=24
        local.tee 15
        local.get 15
        local.get 16
        f32.lt
        select
        f32.ceil
        local.tee 16
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 16
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 16
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 16
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.add
        local.get 6
        local.get 2
        f32.load offset=40
        local.tee 16
        local.get 2
        f32.load offset=16
        local.tee 15
        local.get 15
        local.get 16
        f32.lt
        select
        f32.ceil
        local.tee 16
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 16
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 16
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 16
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.add
        local.tee 12
        i32.add
        i32.const 1
        i32.add
        f32.convert_i32_s
        local.tee 16
        local.get 2
        f32.load offset=8
        local.get 2
        f32.load
        f32.sub
        f32.ge
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=56
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 4
        i32.load offset=204
        local.tee 6
        local.get 2
        f32.load offset=36
        local.tee 15
        local.get 2
        f32.load offset=44
        local.tee 17
        local.get 15
        local.get 17
        f32.gt
        select
        f32.ceil
        local.tee 15
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 15
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 15
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 15
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.add
        local.get 6
        local.get 2
        f32.load offset=28
        local.tee 15
        local.get 2
        f32.load offset=20
        local.tee 17
        local.get 15
        local.get 17
        f32.gt
        select
        f32.ceil
        local.tee 15
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 15
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 15
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 15
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.add
        local.tee 13
        i32.add
        i32.const 1
        i32.add
        f32.convert_i32_s
        local.tee 15
        local.get 2
        f32.load offset=12
        local.get 2
        f32.load offset=4
        f32.sub
        f32.ge
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=56
          local.get 0
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 4
        local.get 15
        f32.store offset=140
        local.get 4
        local.get 16
        f32.store offset=136
        local.get 4
        i64.const 0
        i64.store offset=128 align=4
        local.get 4
        i32.const 0
        i32.store offset=120
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=104 align=8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=88 align=8
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=72 align=8
        local.get 4
        i32.const 72
        i32.add
        local.get 4
        i32.const 128
        i32.add
        local.get 2
        i32.const 16
        i32.add
        call $fn_982
        local.get 1
        f32.load offset=8
        local.set 16
        local.get 1
        i32.load8_u offset=16
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 16
          call $fn_692
          local.set 16
        end
        local.get 4
        i32.const 0
        i32.store8 offset=68
        local.get 4
        i32.const 0
        i32.store8 offset=40
        local.get 1
        i32.load offset=12
        local.set 6
        global.get 0
        i32.const 128
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 0
        i32.store8 offset=124
        local.get 2
        i32.const 0
        i32.store8 offset=92
        local.get 2
        local.get 6
        i32.store offset=36
        local.get 2
        f32.const 0x1p+7 (;=128;)
        local.get 16
        local.get 16
        f32.const 0x1p+7 (;=128;)
        f32.gt
        select
        local.tee 16
        f32.store offset=32
        local.get 2
        local.get 4
        i32.const 72
        i32.add
        local.tee 9
        v128.load offset=16 align=4
        v128.store offset=56 align=4
        local.get 2
        local.get 9
        v128.load offset=32 align=4
        v128.store offset=72 align=4
        local.get 2
        local.get 9
        i32.load offset=48
        i32.store offset=88
        local.get 2
        local.get 9
        v128.load align=4
        v128.store offset=40 align=4
        local.get 2
        i32.const 12
        i32.add
        local.tee 6
        i32.const 1854476
        i64.const 0
        i32.const 60
        call $fn_961
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                if  ;; label = @7
                  local.get 5
                  local.get 6
                  i32.const 2925
                  local.get 2
                  i32.const 92
                  i32.add
                  local.get 5
                  i32.load
                  i32.load offset=8
                  call_indirect (type 8)
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 12
                i32.add
                i32.const 2925
                local.get 2
                i32.const 92
                i32.add
                call $fn_1207
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              i32.load8_u offset=124
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=112
              local.set 6
              local.get 2
              i32.load8_u offset=116
              local.set 7
              local.get 4
              local.get 2
              i32.load offset=120
              local.tee 8
              i32.load offset=24
              i32.store offset=40
              local.get 2
              v128.load offset=96 align=4
              local.set 24
              local.get 4
              i32.const 1
              i32.store8 offset=68
              local.get 4
              local.get 7
              i32.store8 offset=64
              local.get 4
              local.get 6
              i32.store offset=60
              local.get 4
              local.get 24
              v128.store offset=44 align=4
            end
            local.get 4
            local.get 8
            i32.store offset=36
            local.get 2
            i32.const 128
            i32.add
            global.set 0
            br 1 (;@3;)
          end
          call $fn_237
          unreachable
        end
        block  ;; label = @3
          local.get 4
          i32.load offset=36
          i32.eqz
          if  ;; label = @4
            global.get 0
            i32.const 256
            i32.sub
            local.tee 6
            global.set 0
            local.get 9
            f32.load
            local.set 15
            local.get 9
            f32.load offset=4
            local.set 17
            local.get 9
            f32.load offset=8
            local.set 18
            local.get 9
            f32.load offset=12
            local.set 19
            local.get 4
            i32.const 172
            i32.add
            local.tee 7
            i32.const 1
            i32.store8 offset=24
            local.get 7
            local.get 19
            f32.ceil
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
            i32.store offset=16
            local.get 7
            local.get 18
            f32.ceil
            local.tee 18
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            local.get 18
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            f32.lt
            select
            local.tee 18
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            local.get 18
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            f32.gt
            select
            i32.trunc_sat_f32_s
            local.tee 2
            i32.store offset=12
            local.get 7
            local.get 17
            f32.floor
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
            i32.store offset=8
            local.get 7
            local.get 15
            f32.floor
            local.tee 15
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            local.get 15
            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
            f32.lt
            select
            local.tee 15
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            local.get 15
            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
            f32.gt
            select
            i32.trunc_sat_f32_s
            local.tee 8
            i32.store offset=4
            local.get 7
            local.get 2
            local.get 8
            i32.sub
            i32.const 3
            i32.add
            i32.const -4
            i32.and
            i32.store offset=20
            block  ;; label = @5
              local.get 7
              i64.load32_s offset=20
              local.get 7
              i32.load offset=16
              local.get 7
              i32.load offset=8
              i32.sub
              i64.extend_i32_s
              i64.mul
              local.tee 20
              i32.wrap_i64
              i32.const 0
              local.get 20
              i64.const 1
              i64.sub
              i64.const 2147483647
              i64.lt_u
              select
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 2
              i32.const 1
              call $fn_1248
              local.tee 2
              i32.store
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              v128.load64_zero offset=4 align=4
              local.set 24
              local.get 6
              i32.const 208
              i32.add
              local.get 7
              i32.const 4
              i32.add
              call $fn_1568
              local.set 10
              local.get 6
              local.get 24
              i32x4.neg
              i64x2.extend_low_i32x4_s
              local.tee 25
              local.get 7
              v128.load offset=4 align=4
              local.tee 27
              i64x2.extend_low_i32x4_s
              i64x2.add
              local.tee 26
              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
              local.get 26
              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
              i64x2.lt_s
              v128.bitselect
              local.tee 26
              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
              local.get 26
              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
              i64x2.gt_s
              v128.bitselect
              local.get 25
              local.get 27
              i64x2.extend_high_i32x4_s
              i64x2.add
              local.tee 25
              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
              local.get 25
              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
              i64x2.lt_s
              v128.bitselect
              local.tee 25
              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
              local.get 25
              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
              i64x2.gt_s
              v128.bitselect
              i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
              v128.store
              local.get 10
              local.get 6
              call $fn_1567
              local.get 7
              i32.load offset=12
              local.get 7
              i32.load offset=4
              i32.sub
              local.set 8
              local.get 7
              i32.load offset=16
              local.get 7
              i32.load offset=8
              i32.sub
              local.set 11
              local.get 6
              i32.const 188
              i32.add
              local.tee 2
              i64.const 8589934593
              i64.store offset=4 align=4
              local.get 2
              i32.const 0
              i32.store
              local.get 2
              local.get 8
              i64.extend_i32_u
              local.get 11
              i64.extend_i32_u
              i64.const 32
              i64.shl
              i64.or
              i64.store offset=12 align=4
              local.get 7
              i32.load
              local.set 8
              local.get 6
              local.get 7
              i32.load offset=20
              i32.store offset=164
              local.get 6
              local.get 8
              i32.store offset=160
              local.get 6
              i32.const 168
              i32.add
              local.set 8
              local.get 2
              i32.load
              local.tee 7
              if  ;; label = @6
                local.get 7
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 8
              local.get 7
              i32.store
              local.get 8
              local.get 2
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 6
              local.get 6
              i64.load offset=200 align=4
              i64.store offset=180 align=4
              local.get 6
              i64.const 69784829952
              i64.store offset=144
              local.get 6
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=128
              local.get 6
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=112
              local.get 6
              i32.const 112
              i32.add
              local.tee 11
              local.get 24
              i32x4.extract_lane 0
              f32.convert_i32_s
              f32.neg
              local.get 24
              i32x4.extract_lane 1
              f32.convert_i32_s
              f32.neg
              call $fn_292
              local.get 6
              i32.const -64
              i32.sub
              call $fn_728
              local.tee 7
              i32.const 1412
              i32.store offset=32
              local.get 7
              local.get 11
              i32.store offset=36
              local.get 7
              local.get 6
              i64.load offset=160
              i64.store offset=4 align=4
              local.get 7
              i32.const 12
              i32.add
              local.tee 11
              local.get 8
              call $fn_360
              local.get 6
              i64.load offset=180 align=4
              local.set 20
              local.get 7
              local.get 10
              i32.store offset=40
              local.get 7
              local.get 20
              i64.store offset=24 align=4
              i32.const 1
              local.set 14
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 6
              i32.const 0
              i32.store offset=48
              local.get 6
              i64.const 4647714815446351872
              i64.store offset=40 align=4
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 6
              i64.const 4575657221408423936
              i64.store offset=32 align=4
              local.get 6
              local.get 6
              i32.load offset=48
              i32.const 1
              i32.or
              i32.store offset=48
              local.get 7
              local.get 9
              local.get 6
              call $fn_3540
              local.get 6
              call $fn_249
              drop
              local.get 7
              i32.const 916276
              i32.store
              local.get 11
              call $fn_211
              drop
              local.get 8
              call $fn_211
              drop
              local.get 2
              call $fn_211
              drop
              local.get 10
              call $fn_567
            end
            local.get 6
            i32.const 256
            i32.add
            global.set 0
            local.get 14
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store8 offset=56
              local.get 0
              i32.const 0
              i32.store8
              br 2 (;@3;)
            end
            local.get 4
            i32.load offset=172
            local.set 7
            local.get 4
            i32.const 0
            i32.store8 offset=32
            local.get 4
            i64.const 0
            i64.store offset=24
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=8 align=8
            block  ;; label = @5
              local.get 1
              local.get 4
              i32.const 8
              i32.add
              local.get 4
              i32.const 172
              i32.add
              local.get 3
              i32.const 0
              local.get 1
              i32.load
              i32.load offset=32
              call_indirect (type 10)
              local.tee 8
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store8 offset=56
                local.get 0
                i32.const 0
                i32.store8
                br 1 (;@5;)
              end
              local.get 1
              i32.load offset=12
              local.set 9
              local.get 4
              i32.const 72
              i32.add
              local.set 1
              global.get 0
              i32.const 16
              i32.sub
              local.tee 6
              global.set 0
              local.get 4
              i32.const 8
              i32.add
              local.tee 3
              call $fn_2675
              local.set 2
              block  ;; label = @6
                local.get 5
                if  ;; label = @7
                  local.get 4
                  local.get 5
                  local.get 2
                  local.get 5
                  i32.load
                  i32.load offset=56
                  call_indirect (type 4)
                  br 1 (;@6;)
                end
                local.get 4
                local.get 2
                call $fn_3288
              end
              block  ;; label = @6
                local.get 4
                i32.load
                local.tee 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                if  ;; label = @7
                  local.get 10
                  i32.load offset=24
                  local.get 3
                  i32.load
                  local.get 2
                  memory.copy
                end
                local.get 3
                i32.load
                call $free_if_nonzero_208
                local.get 3
                local.get 4
                i32.load
                local.tee 2
                i32.load offset=24
                i32.store
                local.get 2
                i32.const 0
                call $fn_468
                local.get 6
                local.get 2
                i32.store offset=12
                global.get 0
                i32.const 80
                i32.sub
                local.tee 2
                global.set 0
                local.get 2
                local.get 9
                i32.store offset=24
                local.get 2
                local.get 16
                f32.store offset=20
                local.get 2
                local.get 1
                v128.load offset=16 align=4
                v128.store offset=44 align=4
                local.get 2
                local.get 1
                v128.load offset=32 align=4
                v128.store offset=60 align=4
                local.get 2
                local.get 1
                i32.load offset=48
                i32.store offset=76
                local.get 2
                local.get 1
                v128.load align=4
                v128.store offset=28 align=4
                local.get 2
                i32.const 1854476
                i64.const 0
                i32.const 60
                call $fn_961
                i32.const 124
                call $allocate_or_abort_207
                local.set 1
                local.get 6
                i32.load offset=12
                local.set 9
                local.get 1
                i32.const 937692
                i32.store
                local.get 1
                i64.const 0
                i64.store offset=4 align=4
                local.get 1
                i32.const 12
                i32.add
                local.get 2
                i32.const 80
                memory.copy
                local.get 3
                i32.load offset=20
                local.set 10
                local.get 3
                i32.load8_u offset=24
                local.set 11
                local.get 1
                i32.const 0
                i32.store offset=92
                local.get 3
                v128.load offset=4 align=4
                local.set 24
                local.get 1
                local.get 9
                i32.store offset=120
                local.get 1
                local.get 11
                i32.store8 offset=116
                local.get 1
                local.get 10
                i32.store offset=112
                local.get 1
                local.get 24
                v128.store offset=96 align=4
                local.get 9
                i32.const 1
                call $fn_468
                block  ;; label = @7
                  local.get 5
                  if  ;; label = @8
                    local.get 5
                    local.get 1
                    i32.const 0
                    local.get 5
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 0
                  call $fn_1206
                end
                local.get 2
                i32.const 80
                i32.add
                global.set 0
                local.get 6
                i32.load offset=12
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 0
                call $via_image_make_copy_with_default_mipmaps_287
              end
              local.get 6
              i32.const 16
              i32.add
              global.set 0
              local.get 4
              i32.load
              local.set 2
              local.get 4
              i32.const 0
              i32.store
              local.get 4
              i32.load offset=36
              local.set 1
              local.get 4
              local.get 2
              i32.store offset=36
              block  ;; label = @6
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 0
                call $via_image_make_copy_with_default_mipmaps_287
                local.get 4
                i32.load
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 0
                call $via_image_make_copy_with_default_mipmaps_287
              end
              local.get 4
              local.get 4
              v128.load offset=16 align=8
              v128.store offset=48 align=8
              local.get 4
              i32.const -64
              i32.sub
              local.get 4
              i32.load offset=32
              i32.store
              local.get 4
              local.get 4
              i64.load offset=8
              i64.store offset=40
              local.get 4
              i32.const 1
              i32.store8 offset=68
            end
            local.get 7
            if  ;; label = @5
              local.get 7
              call $free_if_nonzero_208
            end
            local.get 8
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          i32.load8_u offset=68
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i64.load32_s offset=52
          local.set 20
          local.get 4
          i64.load32_s offset=44
          local.set 22
          local.get 4
          i64.load32_s offset=56
          local.set 21
          local.get 4
          i64.load32_s offset=48
          local.set 23
          local.get 4
          local.get 4
          i32.load offset=200
          local.get 12
          i32.add
          i32.store
          local.get 4
          local.get 4
          i32.load offset=204
          local.get 13
          i32.add
          i32.store offset=4
          local.get 4
          local.get 4
          i32.load8_u offset=64
          i32.store8 offset=32
          local.get 4
          local.get 4
          i32.load offset=60
          i32.store offset=28
          local.get 4
          i64.const 0
          i64.store offset=12 align=4
          local.get 4
          local.get 4
          i32.load offset=40
          i32.store offset=8
          local.get 4
          i64.const -2147483647
          i64.const 2147483647
          local.get 21
          local.get 23
          i64.sub
          local.tee 21
          local.get 21
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 21
          local.get 21
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=24
          local.get 4
          i64.const -2147483647
          i64.const 2147483647
          local.get 20
          local.get 22
          i64.sub
          local.tee 20
          local.get 20
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 20
          local.get 20
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=20
          global.get 0
          i32.const -64
          i32.add
          local.tee 1
          global.set 0
          local.get 1
          local.get 4
          i32.const 144
          i32.add
          i32.const 4
          i32.or
          v128.load align=4
          v128.store offset=48 align=8
          local.get 1
          local.get 4
          i64.load align=4
          i64.store offset=40
          local.get 4
          i32.load offset=36
          local.set 2
          local.get 4
          i32.const 0
          i32.store offset=36
          local.get 1
          local.get 2
          i32.store offset=36
          local.get 1
          local.get 1
          v128.load offset=48 align=8
          v128.store offset=16 align=8
          local.get 1
          local.get 1
          i64.load offset=40
          i64.store offset=8
          local.get 0
          local.get 4
          i32.const 8
          i32.add
          local.get 1
          i32.const 16
          i32.add
          local.get 1
          i32.const 8
          i32.add
          local.get 1
          i32.const 36
          i32.add
          call $fn_5759
          local.get 1
          i32.load offset=36
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 0
            call $via_image_make_copy_with_default_mipmaps_287
          end
          i32.const 1
          i32.store8 offset=56
          local.get 1
          i32.const -64
          i32.sub
          global.set 0
        end
        local.get 4
        i32.load offset=36
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
      end
      local.get 4
      i32.const 208
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 9604
  ;; Public source: SkBlurMaskFilterImpl::filterMask(SkMaskBuilder*, SkMask const&, SkMatrix const&, SkIPoint*) const | src/core/SkBlurMaskFilterImpl.cpp | match: exact
  ;; Initial table slot: 2948
  (func $fn_9604 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local f32)
    local.get 0
    f32.load offset=8
    local.set 5
    local.get 0
    i32.load8_u offset=16
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      local.get 5
      call $fn_692
      local.set 5
    end
    local.get 1
    local.get 2
    f32.const 0x1p+7 (;=128;)
    local.get 5
    local.get 5
    f32.const 0x1p+7 (;=128;)
    f32.gt
    select
    local.get 0
    i32.load offset=12
    local.get 4
    call $fn_5242)
  ;; Function 9605
  ;; Initial table slot: 2952
  (func $fn_9605 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 i64 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    f32.load offset=8
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=16
      if  ;; label = @2
        local.get 4
        local.set 5
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=84
      local.get 3
      local.get 4
      f32.store offset=80
      local.get 3
      i32.const 1
      i32.store offset=92
      local.get 3
      local.get 3
      i32.const 80
      i32.add
      local.tee 10
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
      local.tee 9
      i64.store offset=24
      local.get 3
      local.get 9
      i64.store offset=56
      local.get 3
      local.get 10
      i32.store offset=88
      local.get 3
      local.get 3
      i64.load offset=88 align=4
      i64.store offset=16
      local.get 2
      local.get 3
      i32.const 24
      i32.add
      local.get 3
      i32.const 16
      i32.add
      call $via_picture_recorder_finish_587
      local.get 3
      f32.load offset=80
      local.get 3
      f32.load offset=84
      call $fn_330
      local.set 6
      local.get 3
      local.get 1
      f32.load offset=8
      local.tee 5
      f32.store offset=84
      local.get 3
      i32.const 0
      i32.store offset=80
      local.get 3
      i32.const 1
      i32.store offset=92
      local.get 3
      local.get 9
      i64.store offset=8
      local.get 3
      local.get 9
      i64.store offset=56
      local.get 3
      local.get 10
      i32.store offset=88
      local.get 3
      local.get 3
      i64.load offset=88 align=4
      i64.store
      local.get 2
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $via_picture_recorder_finish_587
      local.get 3
      f32.load offset=80
      local.get 3
      f32.load offset=84
      call $fn_330
      local.set 7
      local.get 1
      f32.load offset=8
      local.tee 8
      local.get 5
      local.get 7
      f32.div
      f32.mul
      local.set 5
      local.get 4
      local.get 6
      f32.div
      local.get 8
      f32.mul
      local.set 4
    end
    local.get 3
    i32.const 0
    i32.store8 offset=72
    local.get 3
    i32.const 0
    i32.store8 offset=56
    local.get 3
    i32.const 0
    i32.store offset=88
    local.get 3
    i32.const 80
    i32.add
    local.get 4
    local.get 5
    i32.const 3
    local.get 3
    i32.const 88
    i32.add
    local.get 3
    i32.const 56
    i32.add
    call $fn_2041
    block  ;; label = @1
      local.get 3
      i32.load offset=88
      local.tee 2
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
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=12
                br_table 3 (;@3;) 1 (;@5;) 2 (;@4;) 0 (;@6;) 5 (;@1;)
              end
              local.get 3
              i32.load offset=80
              local.set 1
              local.get 3
              i32.const 0
              i32.store offset=80
              local.get 3
              local.get 1
              i32.store offset=52
              local.get 3
              i32.const 0
              i32.store offset=48
              local.get 3
              i32.const 0
              i32.store8 offset=72
              local.get 3
              i32.const 0
              i32.store8 offset=56
              local.get 3
              i32.const 88
              i32.add
              i32.const 6
              local.get 3
              i32.const 52
              i32.add
              local.get 3
              i32.const 48
              i32.add
              local.get 3
              i32.const 56
              i32.add
              call $via_image_filter_make_blend_1216
              local.get 3
              i32.load offset=88
              local.set 1
              local.get 3
              i32.const 0
              i32.store offset=88
              local.get 0
              i32.const 0
              i32.store8 offset=4
              local.get 0
              local.get 1
              i32.store
              block  ;; label = @6
                local.get 3
                i32.load offset=48
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 3
              i32.load offset=52
              local.tee 0
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 3 (;@2;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              br 3 (;@2;)
            end
            local.get 3
            i32.load offset=80
            local.set 1
            local.get 3
            i32.const 0
            i32.store offset=80
            local.get 3
            local.get 1
            i32.store offset=44
            local.get 3
            i32.const 0
            i32.store offset=40
            local.get 3
            i32.const 0
            i32.store8 offset=72
            local.get 3
            i32.const 0
            i32.store8 offset=56
            local.get 3
            i32.const 88
            i32.add
            i32.const 3
            local.get 3
            i32.const 44
            i32.add
            local.get 3
            i32.const 40
            i32.add
            local.get 3
            i32.const 56
            i32.add
            call $via_image_filter_make_blend_1216
            local.get 3
            i32.load offset=88
            local.set 1
            local.get 3
            i32.const 0
            i32.store offset=88
            local.get 0
            i32.const 0
            i32.store8 offset=4
            local.get 0
            local.get 1
            i32.store
            block  ;; label = @5
              local.get 3
              i32.load offset=40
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
            local.get 3
            i32.load offset=44
            local.tee 0
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            br 2 (;@2;)
          end
          local.get 3
          i32.load offset=80
          local.set 1
          local.get 3
          i32.const 0
          i32.store offset=80
          local.get 3
          local.get 1
          i32.store offset=36
          local.get 3
          i32.const 0
          i32.store offset=32
          local.get 3
          i32.const 0
          i32.store8 offset=72
          local.get 3
          i32.const 0
          i32.store8 offset=56
          local.get 3
          i32.const 88
          i32.add
          i32.const 8
          local.get 3
          i32.const 36
          i32.add
          local.get 3
          i32.const 32
          i32.add
          local.get 3
          i32.const 56
          i32.add
          call $via_image_filter_make_blend_1216
          local.get 3
          i32.load offset=88
          local.set 1
          local.get 3
          i32.const 0
          i32.store offset=88
          local.get 0
          i32.const 0
          i32.store8 offset=4
          local.get 0
          local.get 1
          i32.store
          block  ;; label = @4
            local.get 3
            i32.load offset=32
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
          local.get 3
          i32.load offset=36
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=80
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 0
        i32.const 0
        i32.store8 offset=4
        local.get 0
        local.get 1
        i32.store
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=80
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
      local.get 3
      i32.const 96
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9606
  ;; Public source: SkBlurMaskFilterImpl::asABlur(SkMaskFilterBase::BlurRec*) const | src/core/SkBlurMaskFilterImpl.cpp | match: exact
  ;; Initial table slot: 2951
  (func $fn_9606 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load8_u offset=16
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
      f32.load offset=8
      f32.store
      local.get 1
      local.get 0
      i32.load offset=12
      i32.store offset=4
    end
    local.get 2
    i32.const 1
    i32.and)
  ;; Function 9607
  ;; Public source: (anonymous namespace)::RectsBlurRec::diagnostic_only_getDiscardable() const | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2940
  (func $fn_9607 (type 1) (param i32) (result i32)
    i32.const 0
    local.get 0
    i32.load offset=100
    local.tee 0
    i32.load offset=16
    local.get 0
    i32.load8_u offset=20
    select)
  ;; Function 9608
  ;; Public source: (anonymous namespace)::RectsBlurRec::getCategory() const | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2939
  (func $fn_9608 (type 1) (param i32) (result i32)
    i32.const 38204)
  ;; Function 9609
  ;; Public source: (anonymous namespace)::RectsBlurRec::bytesUsed() const | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2938
  (func $fn_9609 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=100
    i32.load offset=28
    i32.const 104
    i32.add)
  ;; Function 9610
  ;; Public source: (anonymous namespace)::RectsBlurRec::~RectsBlurRec() | match: likely
  ;; Initial table slot: 2936
  (func $fn_9610 (type 0) (param i32)
    local.get 0
    i32.const 937732
    i32.store
    local.get 0
    i32.load offset=100
    i32.const 1
    call $via_image_make_copy_with_default_mipmaps_287
    local.get 0
    call $free)
  ;; Function 9611
  ;; Public source: (anonymous namespace)::RectsBlurRec::~RectsBlurRec() | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2935
  (func $fn_9611 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 937732
    i32.store
    local.get 0
    i32.load offset=100
    i32.const 1
    call $via_image_make_copy_with_default_mipmaps_287
    local.get 0)
  ;; Function 9612
  ;; Public source: (anonymous namespace)::RRectBlurRec::diagnostic_only_getDiscardable() const | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2934
  (func $fn_9612 (type 1) (param i32) (result i32)
    i32.const 0
    local.get 0
    i32.load offset=120
    local.tee 0
    i32.load offset=16
    local.get 0
    i32.load8_u offset=20
    select)
  ;; Function 9613
  ;; Public source: (anonymous namespace)::RRectBlurRec::getCategory() const | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2933
  (func $fn_9613 (type 1) (param i32) (result i32)
    i32.const 38193)
  ;; Function 9614
  ;; Public source: (anonymous namespace)::RRectBlurRec::bytesUsed() const | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2930
  (func $fn_9614 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=120
    i32.load offset=28
    i32.const 124
    i32.add)
  ;; Function 9615
  ;; Public source: (anonymous namespace)::RRectBlurRec::~RRectBlurRec() | match: likely
  ;; Initial table slot: 2928
  (func $fn_9615 (type 0) (param i32)
    local.get 0
    i32.const 937692
    i32.store
    local.get 0
    i32.load offset=120
    i32.const 1
    call $via_image_make_copy_with_default_mipmaps_287
    local.get 0
    call $free)
  ;; Function 9616
  ;; Public source: (anonymous namespace)::RRectBlurRec::~RRectBlurRec() | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2927
  (func $fn_9616 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 937692
    i32.store
    local.get 0
    i32.load offset=120
    i32.const 1
    call $via_image_make_copy_with_default_mipmaps_287
    local.get 0)
  ;; Function 9617
  ;; Public source: (anonymous namespace)::RectsBlurRec::Visitor(SkResourceCache::Rec const&, void*) | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2926
  (func $fn_9617 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=100
    local.tee 2
    i32.const 0
    call $fn_468
    block  ;; label = @1
      local.get 2
      i32.load offset=24
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
        br 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=32
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store8 offset=32
      end
      local.get 1
      local.get 0
      i32.const 72
      i32.add
      local.tee 0
      v128.load align=4
      v128.store align=4
      local.get 1
      local.get 0
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      local.get 1
      i32.const 1
      i32.store8 offset=32
    end
    local.get 3
    i32.const 0
    i32.ne)
  ;; Function 9618
  ;; Public source: (anonymous namespace)::RRectBlurRec::Visitor(SkResourceCache::Rec const&, void*) | src/core/SkMaskCache.cpp | match: exact
  ;; Initial table slot: 2925
  (func $fn_9618 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=120
    local.tee 2
    i32.const 0
    call $fn_468
    block  ;; label = @1
      local.get 2
      i32.load offset=24
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        call $via_image_make_copy_with_default_mipmaps_287
        br 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=32
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store8 offset=32
      end
      local.get 1
      local.get 0
      i32.const 92
      i32.add
      local.tee 0
      v128.load align=4
      v128.store align=4
      local.get 1
      local.get 0
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      local.get 1
      i32.const 1
      i32.store8 offset=32
    end
    local.get 3
    i32.const 0
    i32.ne)
  ;; Function 9619
  ;; Public source: (anonymous namespace)::SkBlendImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkBlendImageFilter.cpp | match: exact
  ;; Initial table slot: 2924
  (func $fn_9619 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 72
    i32.add
    local.get 1
    i32.load offset=40
    local.tee 5
    local.get 5
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 4
            i32.load8_u offset=76
            i32.const 1
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.get 4
              i32.load offset=72
              local.get 4
              i32.const 52
              i32.add
              local.get 4
              i32.const 92
              i32.add
              call $fn_1497
              i32.eqz
              br_if 1 (;@4;)
              drop
              local.get 4
              i32.load offset=92
              local.tee 5
              i32.const 7
              i32.lt_u
              i32.const 69
              local.get 5
              i32.shr_u
              i32.and
              local.set 6
              local.get 4
              i32.load offset=52
              i32.const -9
              i32.and
              i32.eqz
              br 1 (;@4;)
            end
            local.get 1
            i32.load8_u offset=60
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 1
            f32.load offset=56
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 1
            f32.load offset=52
            f32.const 0x0p+0 (;=0;)
            f32.eq
            local.set 6
            local.get 1
            f32.load offset=48
            f32.const 0x0p+0 (;=0;)
            f32.eq
          end
          local.set 5
          local.get 4
          local.get 3
          i32.load offset=16
          i32.store offset=48
          local.get 4
          local.get 3
          v128.load align=4
          v128.store offset=32 align=8
          local.get 4
          i32.const 72
          i32.add
          local.get 1
          i32.const 1
          local.get 2
          local.get 4
          i32.const 32
          i32.add
          call $fn_665
          local.get 4
          local.get 3
          i32.load offset=16
          i32.store offset=24
          local.get 4
          local.get 3
          v128.load align=4
          v128.store offset=8 align=8
          local.get 4
          i32.const 52
          i32.add
          local.get 1
          i32.const 0
          local.get 2
          local.get 4
          i32.const 8
          i32.add
          call $fn_665
          local.get 6
          if  ;; label = @4
            local.get 5
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            i32.load8_u offset=68
            local.set 1
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=88
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              v128.load offset=52 align=4
              v128.store offset=72 align=8
              local.get 4
              i32.const 1
              i32.store8 offset=88
              br 3 (;@2;)
            end
            local.get 1
            i32.const 1
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            i32.const 72
            i32.add
            local.tee 1
            local.get 1
            local.get 4
            i32.const 52
            i32.add
            call $fn_248
            br_if 2 (;@2;)
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            br 3 (;@1;)
          end
          block  ;; label = @4
            local.get 5
            br_if 0 (;@4;)
            local.get 4
            i32.load8_u offset=68
            local.set 1
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=88
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const 52
              i32.add
              local.get 4
              i32.const 72
              i32.add
              call $fn_576
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 0
            i32.store8 offset=68
          end
          local.get 0
          local.get 4
          v128.load offset=52 align=4
          v128.store align=4
          local.get 0
          local.get 4
          i32.load offset=68
          i32.store offset=16
          br 2 (;@1;)
        end
        local.get 0
        i32.const 0
        i32.store8 offset=16
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      v128.load offset=72 align=8
      v128.store align=4
      local.get 0
      local.get 4
      i32.load offset=88
      i32.store offset=16
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9620
  ;; Public source: (anonymous namespace)::SkBlendImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkBlendImageFilter.cpp | match: exact
  ;; Initial table slot: 2923
  (func $fn_9620 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 v128)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=128 align=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load8_u offset=16
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          v128.load align=4
          local.set 7
          local.get 5
          i32.const 1
          i32.store8 offset=88
          local.get 5
          local.get 7
          v128.store offset=72 align=8
          local.get 1
          i32.load
          i32.load offset=56
          local.set 6
          local.get 5
          i32.const -64
          i32.sub
          local.get 5
          i32.load offset=88
          i32.store
          local.get 5
          local.get 7
          v128.store offset=48 align=8
          local.get 5
          i32.const 92
          i32.add
          local.get 1
          local.get 2
          local.get 5
          i32.const 48
          i32.add
          local.get 6
          call_indirect (type 6)
          local.get 5
          local.get 5
          i64.load offset=93 align=1
          i64.store offset=112
          local.get 5
          local.get 5
          i64.load offset=100 align=1
          i64.store offset=119 align=1
          local.get 5
          i32.load8_u offset=108
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load8_u offset=92
          local.set 6
          local.get 5
          local.get 5
          i64.load offset=119 align=1
          i64.store offset=136 align=1
          local.get 5
          local.get 6
          i32.store8 offset=128
          local.get 5
          local.get 5
          i64.load offset=112
          i64.store offset=129 align=1
          local.get 5
          i32.const 128
          i32.add
          local.tee 6
          local.get 6
          local.get 3
          call $fn_248
          br_if 1 (;@2;)
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          br 2 (;@1;)
        end
        local.get 5
        local.get 3
        v128.load align=4
        v128.store offset=128 align=8
      end
      local.get 5
      local.get 4
      i32.load offset=16
      i32.store offset=40
      local.get 5
      local.get 4
      v128.load align=4
      v128.store offset=24 align=8
      local.get 0
      local.get 1
      i32.const 0
      local.get 2
      local.get 5
      i32.const 128
      i32.add
      local.tee 3
      local.get 5
      i32.const 24
      i32.add
      call $fn_666
      local.get 5
      local.get 4
      i32.load offset=16
      i32.store offset=16
      local.get 5
      local.get 4
      v128.load align=4
      v128.store align=8
      local.get 5
      i32.const 92
      i32.add
      local.tee 4
      local.get 1
      i32.const 1
      local.get 2
      local.get 3
      local.get 5
      call $fn_666
      local.get 0
      local.get 4
      call $fn_576
    end
    local.get 5
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 9621
  ;; Initial table slot: 2922
  (func $fn_9621 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 v128)
    global.get 0
    i32.const 880
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    v128.load offset=292 align=4
    local.set 7
    local.get 3
    i32.const 1
    i32.store8 offset=656
    local.get 3
    local.get 7
    v128.store offset=640 align=8
    local.get 1
    i32.load
    i32.load offset=56
    local.set 5
    local.get 3
    local.get 3
    i32.load offset=656
    i32.store offset=40
    local.get 3
    local.get 7
    v128.store offset=24 align=8
    local.get 3
    i32.const 664
    i32.add
    local.tee 4
    local.get 1
    local.get 2
    i32.const 4
    i32.add
    local.tee 6
    local.get 3
    i32.const 24
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 2
    i32.const 196
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=680
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 4
            local.get 5
            call $fn_248
            br_if 1 (;@3;)
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 3
            i32.store offset=32
            local.get 0
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 0
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 3
            i64.const 69784829952
            i64.store offset=352
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=336
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=320
            local.get 3
            i32.const 320
            i32.add
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_292
            local.get 0
            local.get 3
            i64.load offset=352
            i64.store offset=68 align=4
            local.get 0
            local.get 3
            v128.load offset=336
            v128.store offset=52 align=4
            local.get 0
            local.get 3
            v128.load offset=320
            v128.store offset=36 align=4
            local.get 0
            i32.const 0
            i32.store offset=76
            i32.const 0
            local.set 2
            local.get 3
            local.get 0
            i32.load
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=16
              local.get 1
              i32.load offset=8
              i32.sub
              local.set 2
              local.get 1
              i32.load offset=20
              local.get 1
              i32.load offset=12
              i32.sub
            else
              i32.const 0
            end
            i32.store offset=332
            local.get 3
            local.get 2
            i32.store offset=328
            local.get 3
            i64.const 0
            i64.store offset=320 align=4
            local.get 0
            i32.const 80
            i32.add
            local.get 0
            i32.const 36
            i32.add
            local.get 3
            i32.const 320
            i32.add
            call $fn_583
            br 2 (;@2;)
          end
          local.get 3
          local.get 5
          v128.load align=4
          v128.store offset=664 align=8
          local.get 3
          i32.const 1
          i32.store8 offset=680
        end
        local.get 2
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=320
        local.get 3
        i32.const 324
        i32.add
        local.get 6
        i32.const 192
        memory.copy
        local.get 2
        i32.load offset=212
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=532
        local.get 3
        i32.const 536
        i32.add
        local.get 2
        i32.const 216
        i32.add
        i32.const 72
        memory.copy
        local.get 2
        i32.load offset=288
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=608
        local.get 3
        local.get 2
        v128.load offset=292 align=4
        v128.store offset=612 align=4
        local.get 2
        i32.load offset=308
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 4
        i32.store offset=628
        local.get 3
        local.get 2
        i32.load offset=312
        i32.store offset=632
        local.get 3
        local.get 3
        v128.load offset=664 align=8
        v128.store offset=516 align=4
        local.get 3
        i32.const 140
        i32.add
        local.get 2
        call $fn_1214
        local.set 5
        local.get 3
        i32.const 44
        i32.add
        local.get 1
        i32.const 0
        local.get 3
        i32.const 320
        i32.add
        call $fn_716
        local.get 3
        i32.load offset=44
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 2
        i32.store offset=688
        local.get 3
        i32.const 692
        i32.add
        local.get 3
        i32.const 48
        i32.add
        i32.const 72
        memory.copy
        local.get 3
        i32.load offset=120
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        i32.const 362396
        v128.load align=4
        v128.store offset=816 align=4
        local.get 3
        local.get 2
        i32.store offset=764
        local.get 3
        local.get 3
        v128.load offset=124 align=4
        v128.store offset=768 align=4
        local.get 3
        i32.const 0
        i32.store offset=804
        local.get 3
        i32.const 0
        i32.store8 offset=800
        local.get 3
        i32.const 0
        i32.store8 offset=784
        local.get 3
        i32.const 362388
        i64.load align=4
        i64.store offset=808 align=4
        local.get 5
        i32.const 148
        i32.add
        local.tee 4
        local.get 3
        i32.const 688
        i32.add
        call $fn_1032
        block  ;; label = @3
          local.get 3
          i32.load offset=764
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
        block  ;; label = @3
          local.get 3
          i32.load offset=688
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
        block  ;; label = @3
          local.get 3
          i32.load offset=120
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
        block  ;; label = @3
          local.get 3
          i32.load offset=44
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
        local.get 3
        i32.const 44
        i32.add
        local.get 1
        i32.const 1
        local.get 3
        i32.const 320
        i32.add
        call $fn_716
        local.get 3
        i32.load offset=44
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        local.get 2
        i32.store offset=688
        local.get 3
        i32.const 692
        i32.add
        local.get 3
        i32.const 48
        i32.add
        i32.const 72
        memory.copy
        local.get 3
        i32.load offset=120
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        i32.const 362396
        v128.load align=4
        v128.store offset=816 align=4
        local.get 3
        local.get 2
        i32.store offset=764
        local.get 3
        local.get 3
        v128.load offset=124 align=4
        v128.store offset=768 align=4
        local.get 3
        i32.const 0
        i32.store offset=804
        local.get 3
        i32.const 0
        i32.store8 offset=800
        local.get 3
        i32.const 0
        i32.store8 offset=784
        local.get 3
        i32.const 362388
        i64.load align=4
        i64.store offset=808 align=4
        local.get 4
        local.get 3
        i32.const 688
        i32.add
        call $fn_1032
        block  ;; label = @3
          local.get 3
          i32.load offset=764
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
        block  ;; label = @3
          local.get 3
          i32.load offset=688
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
        block  ;; label = @3
          local.get 3
          i32.load offset=120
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
        block  ;; label = @3
          local.get 3
          i32.load offset=44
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
        local.get 3
        local.get 3
        i32.load offset=680
        i32.store offset=16
        local.get 3
        local.get 3
        v128.load offset=664 align=8
        v128.store align=8
        local.get 3
        i32.const 44
        i32.add
        local.get 5
        local.get 3
        call $fn_1504
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=52
            local.get 3
            i32.load offset=44
            i32.gt_s
            if  ;; label = @5
              local.get 3
              i32.load offset=56
              local.get 3
              i32.load offset=48
              i32.gt_s
              br_if 1 (;@4;)
            end
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 3
            i32.store offset=32
            local.get 0
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 0
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 3
            i64.const 69784829952
            i64.store offset=720
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=704
            local.get 3
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=688
            local.get 3
            i32.const 688
            i32.add
            local.tee 1
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_292
            local.get 0
            local.get 3
            i64.load offset=720
            i64.store offset=68 align=4
            local.get 0
            local.get 3
            v128.load offset=704
            v128.store offset=52 align=4
            local.get 0
            local.get 3
            v128.load offset=688
            v128.store offset=36 align=4
            local.get 0
            i32.const 0
            i32.store offset=76
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=688 align=8
            local.get 0
            i32.const 80
            i32.add
            local.get 0
            i32.const 36
            i32.add
            local.get 1
            call $fn_583
            br 1 (;@3;)
          end
          local.get 3
          i32.const 844
          i32.add
          local.get 5
          local.get 3
          i32.const 44
          i32.add
          i32.const 0
          call $fn_1505
          local.get 3
          i32.load offset=848
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=844
          local.tee 6
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          local.get 2
          i32.store offset=856
          local.get 4
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load offset=4
                local.tee 4
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.store offset=852
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=40
                  call_indirect (type 1)
                  local.get 2
                  br_if 1 (;@6;)
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 0
                  i32.store offset=840
                  br 3 (;@4;)
                end
                local.get 4
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
                local.get 3
                local.get 4
                i32.store offset=852
                local.get 2
                br_if 1 (;@5;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=40
                call_indirect (type 1)
                drop
              end
              local.get 3
              i32.const 688
              i32.add
              local.get 1
              i32.load offset=40
              local.tee 6
              local.get 6
              i32.load
              i32.load offset=28
              call_indirect (type 2)
              block  ;; label = @6
                local.get 3
                i32.load8_u offset=692
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=688
                local.get 3
                i32.const 876
                i32.add
                local.get 3
                i32.const 872
                i32.add
                call $fn_1497
                i32.eqz
                br_if 0 (;@6;)
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=872
                    local.tee 6
                    i32.const 7
                    i32.gt_u
                    br_if 0 (;@8;)
                    i32.const 1
                    local.get 6
                    i32.shl
                    i32.const 138
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 856
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 3
                  i32.load offset=876
                  i32.const -9
                  i32.and
                  i32.const 1
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 4
                  local.set 2
                  local.get 3
                  i32.const 852
                  i32.add
                end
                i32.const 0
                i32.store
                local.get 3
                local.get 2
                i32.store offset=840
                br 2 (;@4;)
              end
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 688
                i32.add
                i32.const 0
                call $via_shader_make_blend_1540
                local.get 3
                local.get 3
                i32.load offset=688
                local.tee 2
                i32.store offset=856
              end
              local.get 4
              br_if 0 (;@5;)
              local.get 3
              i32.const 688
              i32.add
              i32.const 0
              call $via_shader_make_blend_1540
              local.get 3
              i32.load offset=688
              local.set 4
            end
            local.get 1
            i32.load offset=40
            local.tee 1
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 3
            i32.const 0
            i32.store offset=856
            local.get 3
            local.get 1
            i32.store offset=868
            local.get 3
            local.get 2
            i32.store offset=864
            local.get 3
            i32.const 0
            i32.store offset=852
            local.get 3
            local.get 4
            i32.store offset=860
            local.get 3
            i32.const 840
            i32.add
            local.get 3
            i32.const 868
            i32.add
            local.get 3
            i32.const 864
            i32.add
            local.get 3
            i32.const 860
            i32.add
            call $fn_3317
            block  ;; label = @5
              local.get 3
              i32.load offset=860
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
            block  ;; label = @5
              local.get 3
              i32.load offset=864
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
            local.get 3
            i32.load offset=868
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
          block  ;; label = @4
            local.get 3
            i32.load offset=852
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
          block  ;; label = @4
            local.get 3
            i32.load offset=856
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
          local.get 0
          local.get 5
          local.get 3
          i32.const 840
          i32.add
          local.get 3
          i32.const 44
          i32.add
          i32.const 0
          call $fn_1503
          local.get 3
          i32.load offset=840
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
        local.get 5
        call $fn_1213
        block  ;; label = @3
          local.get 3
          i32.load offset=628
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
        block  ;; label = @3
          local.get 3
          i32.load offset=608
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
          local.get 3
          i32.load offset=532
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
        local.get 3
        i32.load offset=320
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
      local.get 3
      i32.const 880
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9622
  ;; Public source: (anonymous namespace)::SkBlendImageFilter::onAffectsTransparentBlack() const | src/effects/imagefilters/SkBlendImageFilter.cpp | match: exact
  ;; Initial table slot: 2921
  (func $fn_9622 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    i32.load offset=40
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 1
      i32.load8_u offset=12
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 0
      i32.load8_u offset=60
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      drop
      local.get 0
      f32.load offset=56
      f32.const 0x0p+0 (;=0;)
      f32.ne
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9623
  ;; Public source: (anonymous namespace)::SkBlendImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkBlendImageFilter.cpp | match: exact
  ;; Initial table slot: 2919
  (func $fn_9623 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 24
    i32.add
    local.get 1
    i32.load offset=40
    local.tee 4
    local.get 4
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 3
          i32.load8_u offset=28
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.get 3
            i32.load offset=24
            local.get 3
            i32.const 8
            i32.add
            local.get 3
            i32.const 44
            i32.add
            call $fn_1497
            i32.eqz
            br_if 1 (;@3;)
            drop
            local.get 3
            i32.load offset=44
            local.tee 5
            i32.eqz
            local.get 5
            i32.const 6
            i32.eq
            i32.or
            local.set 5
            local.get 3
            i32.load offset=8
            i32.const -9
            i32.and
            i32.eqz
            br 1 (;@3;)
          end
          local.get 1
          i32.load8_u offset=60
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          f32.load offset=56
          f32.const 0x0p+0 (;=0;)
          f32.ne
          br_if 1 (;@2;)
          local.get 1
          f32.load offset=52
          f32.const 0x0p+0 (;=0;)
          f32.eq
          local.set 5
          local.get 1
          f32.load offset=48
          f32.const 0x0p+0 (;=0;)
          f32.eq
        end
        local.set 4
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          i32.load offset=4
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            i32.const 1
            i32.le_s
            if  ;; label = @5
              unreachable
            end
            local.get 3
            i32.const 24
            i32.add
            local.get 1
            i32.load offset=8
            i32.load offset=4
            local.tee 6
            local.get 2
            local.get 6
            i32.load
            i32.load offset=28
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          v128.load align=4
          v128.store offset=24 align=8
        end
        local.get 1
        i32.load offset=24
        i32.const 0
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          i32.load
          if  ;; label = @4
            local.get 1
            i32.load offset=24
            i32.const 0
            i32.le_s
            if  ;; label = @5
              unreachable
            end
            local.get 3
            i32.const 8
            i32.add
            local.get 1
            i32.load offset=8
            i32.load
            local.tee 1
            local.get 2
            local.get 1
            i32.load
            i32.load offset=28
            call_indirect (type 4)
            br 1 (;@3;)
          end
          local.get 3
          local.get 2
          v128.load align=4
          v128.store offset=8 align=8
        end
        local.get 5
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 24
            i32.add
            local.get 3
            i32.const 8
            i32.add
            call $fn_329
            br_if 0 (;@4;)
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          v128.load offset=24 align=8
          v128.store align=4
          br 2 (;@1;)
        end
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 8
          i32.add
          local.get 3
          i32.const 24
          i32.add
          call $fn_338
        end
        local.get 0
        local.get 3
        v128.load offset=8 align=8
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
      v128.store align=4
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9624
  ;; Public source: (anonymous namespace)::SkBlendImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkBlendImageFilter.cpp | match: exact
  ;; Initial table slot: 2918
  (func $fn_9624 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    call $fn_859
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=60
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 256
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 1
        local.get 0
        f32.load offset=44
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 20)
        local.get 1
        local.get 0
        f32.load offset=48
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 20)
        local.get 1
        local.get 0
        f32.load offset=52
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 20)
        local.get 1
        local.get 0
        f32.load offset=56
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 20)
        local.get 1
        local.get 0
        i32.load8_u offset=64
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 8
      i32.add
      local.get 0
      i32.load offset=40
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 2
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.load offset=8
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 1
      i32.const 255
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 1
      local.get 0
      i32.load offset=40
      local.get 1
      i32.load
      i32.load offset=44
      call_indirect (type 2)
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9625
  ;; Public source: (anonymous namespace)::SkBlendImageFilter::getTypeName() const | src/effects/imagefilters/SkBlendImageFilter.cpp | match: exact
  ;; Initial table slot: 2917
  (func $fn_9625 (type 1) (param i32) (result i32)
    i32.const 40765)
  ;; Function 9626
  ;; Initial table slot: 2916
  (func $fn_9626 (type 1) (param i32) (result i32)
    i32.const 2912)
  ;; Function 9627
  ;; Initial table slot: 2915
  (func $fn_9627 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 937624
    i32.store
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
    local.get 0
    call $fn_1113
    call $free)
  ;; Function 9628
  ;; Initial table slot: 2914
  (func $fn_9628 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 937624
    i32.store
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
    local.get 0
    call $fn_1113)
  ;; Function 9629
  ;; Initial table slot: 2913
  (func $fn_9629 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.const 97
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=97
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.store8 offset=56
        local.get 2
        i32.const 0
        i32.store8 offset=40
        local.get 2
        i64.const 17179869184
        i64.store offset=72 align=4
        local.get 2
        local.get 2
        i32.const 60
        i32.add
        i32.store offset=68
        block  ;; label = @3
          local.get 2
          i32.const 40
          i32.add
          local.get 1
          i32.const 2
          call $fn_644
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 1
          call $fn_293
          local.set 7
          local.get 1
          call $fn_293
          local.set 8
          local.get 1
          call $fn_293
          local.set 9
          local.get 1
          call $fn_293
          local.set 10
          local.get 1
          call $fn_541
          local.set 3
          local.get 2
          i32.load offset=72
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=68
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 2
            i32.load offset=72
            local.set 1
          end
          local.get 2
          local.get 4
          i32.store offset=32
          local.get 1
          i32.const 1
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=68
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 1
          i32.store offset=28
          local.get 2
          local.get 2
          i32.load8_u offset=56
          i32.store8 offset=24
          local.get 2
          local.get 2
          v128.load offset=40 align=4
          v128.store offset=8 align=8
          local.get 2
          i32.const 36
          i32.add
          local.set 4
          local.get 2
          i32.const 8
          i32.add
          local.set 6
          global.get 0
          i32.const -64
          i32.add
          local.tee 1
          global.set 0
          local.get 1
          i32.const 60
          i32.add
          local.get 7
          local.get 8
          local.get 9
          local.get 10
          local.get 3
          call $fn_5237
          block  ;; label = @4
            local.get 1
            i32.load offset=60
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 1
            local.get 5
            i32.store offset=56
            local.get 1
            i32.const 0
            i32.store offset=60
            local.get 2
            i32.load offset=32
            local.set 5
            local.get 2
            i32.const 0
            i32.store offset=32
            local.get 1
            local.get 5
            i32.store offset=52
            local.get 2
            i32.load offset=28
            local.set 5
            local.get 2
            i32.const 0
            i32.store offset=28
            local.get 1
            local.get 9
            f32.store offset=36
            local.get 1
            i32.const 1
            i32.store8 offset=44
            local.get 1
            local.get 10
            f32.store offset=40
            local.get 1
            local.get 1
            i64.load offset=36 align=4
            i64.store offset=16
            local.get 1
            local.get 1
            i32.load offset=44
            i32.store offset=24
            local.get 1
            local.get 8
            f32.store offset=32
            local.get 1
            local.get 7
            f32.store offset=28
            local.get 1
            local.get 5
            i32.store offset=48
            local.get 1
            local.get 1
            i64.load offset=28 align=4
            i64.store offset=8
            local.get 4
            local.get 1
            i32.const 56
            i32.add
            local.get 1
            i32.const 52
            i32.add
            local.get 1
            i32.const 48
            i32.add
            local.get 6
            local.get 1
            i32.const 8
            i32.add
            local.get 3
            call $via_image_filter_make_blend_3344
            block  ;; label = @5
              local.get 1
              i32.load offset=48
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 1
              i32.load offset=52
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 1
              i32.load offset=56
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 1
            i32.load offset=60
            local.tee 3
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
          local.get 1
          i32.const -64
          i32.sub
          global.set 0
          local.get 2
          i32.load offset=36
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=36
          local.get 0
          local.get 1
          i32.store
          block  ;; label = @4
            local.get 2
            i32.load offset=28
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
          i32.load offset=32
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
        local.get 2
        i32.load offset=72
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=68
          local.tee 1
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load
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
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 3
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.load8_u offset=76
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=68
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9630
  ;; Initial table slot: 2912
  (func $fn_9630 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=104
    local.get 2
    i32.const 0
    i32.store8 offset=88
    local.get 2
    i64.const 17179869184
    i64.store offset=120 align=4
    local.get 2
    local.get 2
    i32.const 108
    i32.add
    i32.store offset=116
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 88
        i32.add
        local.get 1
        i32.const 2
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    call $fn_269
                    local.tee 4
                    i32.const 255
                    i32.sub
                    br_table 1 (;@7;) 0 (;@8;) 2 (;@6;)
                  end
                  local.get 1
                  i32.load offset=24
                  i32.const 98
                  i32.sub
                  i32.const -97
                  i32.ge_u
                  if  ;; label = @8
                    local.get 1
                    i32.load8_u offset=97
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.store8 offset=97
                      local.get 1
                      local.get 1
                      i32.load offset=4
                      i32.store
                    end
                  end
                  i32.const 0
                  local.get 1
                  i32.load8_u offset=97
                  br_if 2 (;@5;)
                  drop
                  local.get 2
                  i32.const 48
                  i32.add
                  local.get 1
                  call $fn_293
                  local.tee 8
                  local.get 1
                  call $fn_293
                  local.tee 9
                  local.get 1
                  call $fn_293
                  local.tee 10
                  local.get 1
                  call $fn_293
                  local.tee 11
                  local.get 1
                  call $fn_541
                  local.tee 6
                  call $fn_5237
                  local.get 8
                  i32.reinterpret_f32
                  local.tee 7
                  i32.const 8
                  i32.shr_u
                  local.set 4
                  local.get 2
                  i32.load offset=48
                  local.tee 3
                  if  ;; label = @8
                    local.get 1
                    i32.load8_u offset=97
                    br_if 5 (;@3;)
                    i32.const 1
                    local.set 5
                    br 4 (;@4;)
                  end
                  local.get 1
                  i32.load8_u offset=97
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.store8 offset=97
                    local.get 1
                    local.get 1
                    i32.load offset=4
                    i32.store
                  end
                  i32.const 1
                  local.set 5
                  local.get 1
                  i32.load8_u offset=97
                  i32.const 1
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 3
                    br 4 (;@4;)
                  end
                  local.get 0
                  i32.const 0
                  i32.store
                  br 5 (;@2;)
                end
                local.get 1
                i32.const 1
                call $fn_459
                br 1 (;@5;)
              end
              local.get 4
              i32.const 29
              i32.ge_u
              if  ;; label = @6
                local.get 1
                i32.load8_u offset=97
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.store8 offset=97
                  local.get 1
                  local.get 1
                  i32.load offset=4
                  i32.store
                end
              end
              local.get 1
              i32.load8_u offset=97
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store
                br 4 (;@2;)
              end
              local.get 2
              i32.const 48
              i32.add
              local.get 4
              call $fn_821
              local.get 2
              i32.load offset=48
            end
            local.set 3
          end
          local.get 2
          local.get 3
          i32.store offset=80
          local.get 2
          i32.load offset=120
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=116
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 2
            i32.load offset=120
            local.set 1
          end
          local.get 2
          local.get 3
          i32.store offset=76
          local.get 1
          i32.const 1
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=116
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 10
          f32.store offset=36
          local.get 2
          local.get 5
          i32.store8 offset=44
          local.get 2
          local.get 1
          i32.store offset=72
          local.get 2
          i32.const -64
          i32.sub
          local.get 2
          i32.load8_u offset=104
          i32.store8
          local.get 2
          local.get 11
          f32.store offset=40
          local.get 2
          local.get 2
          i64.load offset=36 align=4
          i64.store offset=16
          local.get 2
          local.get 2
          i32.load offset=44
          i32.store offset=24
          local.get 2
          local.get 9
          f32.store offset=32
          local.get 2
          local.get 7
          i32.store8 offset=28
          local.get 2
          local.get 4
          i32.store16 offset=29 align=1
          local.get 2
          local.get 4
          i32.const 16
          i32.shr_u
          i32.store8 offset=31
          local.get 2
          local.get 2
          v128.load offset=88 align=4
          v128.store offset=48 align=8
          local.get 2
          local.get 2
          i64.load offset=28 align=4
          i64.store offset=8
          local.get 2
          i32.const 84
          i32.add
          local.get 2
          i32.const 80
          i32.add
          local.get 2
          i32.const 76
          i32.add
          local.get 2
          i32.const 72
          i32.add
          local.get 2
          i32.const 48
          i32.add
          local.get 2
          i32.const 8
          i32.add
          local.get 6
          call $via_image_filter_make_blend_3344
          local.get 2
          i32.load offset=84
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=84
          local.get 0
          local.get 1
          i32.store
          block  ;; label = @4
            local.get 2
            i32.load offset=72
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
            local.get 2
            i32.load offset=76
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
          i32.load offset=80
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 2
      i32.load offset=120
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=116
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=124
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=116
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9631
  ;; Public source: (anonymous namespace)::SkBlurImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkBlurImageFilter.cpp | match: exact
  ;; Initial table slot: 2911
  (func $fn_9631 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store offset=16
    local.get 4
    local.get 3
    v128.load align=4
    v128.store align=8
    local.get 4
    i32.const 20
    i32.add
    local.get 1
    i32.const 0
    local.get 2
    local.get 4
    call $fn_665
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=36
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i64.load32_s offset=20
        local.set 15
        local.get 4
        i64.load32_s offset=24
        local.set 16
        local.get 4
        i64.load32_s offset=28
        local.set 17
        local.get 4
        i64.load32_s offset=32
        local.set 18
        local.get 2
        f32.load offset=64
        local.set 5
        local.get 2
        f32.load offset=80
        local.set 6
        local.get 2
        f32.load offset=112
        local.set 7
        local.get 2
        f32.load offset=68
        local.set 8
        local.get 2
        f32.load offset=84
        local.set 9
        local.get 2
        f32.load offset=116
        local.set 10
        local.get 2
        f32.load offset=76
        local.set 11
        local.get 2
        f32.load offset=92
        local.set 12
        local.get 2
        f32.load offset=124
        local.set 13
        local.get 4
        i32.const 128
        i32.store offset=92
        local.get 4
        local.get 13
        f32.store offset=88
        local.get 4
        local.get 12
        f32.store offset=84
        local.get 4
        local.get 11
        f32.store offset=80
        local.get 4
        local.get 10
        f32.store offset=76
        local.get 4
        local.get 9
        f32.store offset=72
        local.get 4
        local.get 8
        f32.store offset=68
        local.get 4
        local.get 7
        f32.store offset=64
        local.get 4
        local.get 6
        f32.store offset=60
        local.get 4
        local.get 5
        f32.store offset=56
        local.get 4
        i32.const 48
        i32.add
        local.get 1
        i32.const 40
        i32.add
        local.get 4
        i32.const 56
        i32.add
        local.tee 1
        call $fn_667
        local.get 4
        i64.const 0
        f32.const 0x1.0ap+9 (;=532;)
        local.get 4
        f32.load offset=52
        local.tee 5
        local.get 5
        f32.const 0x1.0ap+9 (;=532;)
        f32.gt
        select
        local.tee 5
        i32.reinterpret_f32
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.const 0
        local.get 5
        local.get 5
        f32.sub
        local.tee 6
        local.get 6
        f32.eq
        select
        local.get 5
        f32.const 0x1.eb851ep-6 (;=0.03;)
        f32.le
        select
        local.tee 14
        i64.const 0
        f32.const 0x1.0ap+9 (;=532;)
        local.get 4
        f32.load offset=48
        local.tee 5
        local.get 5
        f32.const 0x1.0ap+9 (;=532;)
        f32.gt
        select
        local.tee 5
        i32.reinterpret_f32
        i64.extend_i32_u
        i64.const 0
        local.get 5
        local.get 5
        f32.sub
        local.tee 6
        local.get 6
        f32.eq
        select
        local.get 5
        f32.const 0x1.eb851ep-6 (;=0.03;)
        f32.le
        select
        local.tee 19
        i64.or
        i64.store offset=48
        local.get 4
        local.get 14
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        f32.const 0x1.8p+1 (;=3;)
        f32.mul
        f32.store offset=44
        local.get 4
        local.get 19
        i32.wrap_i64
        f32.reinterpret_i32
        f32.const 0x1.8p+1 (;=3;)
        f32.mul
        f32.store offset=40
        local.get 1
        local.get 4
        i32.const 40
        i32.add
        call $fn_963
        local.get 4
        i32.load offset=56
        local.set 1
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 18
        i32.const 0
        local.get 4
        i32.load offset=60
        i32.sub
        i64.extend_i32_s
        local.tee 18
        i64.sub
        local.tee 14
        local.get 14
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 14
        local.get 14
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=12
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 17
        i32.const 0
        local.get 1
        i32.sub
        i64.extend_i32_s
        local.tee 17
        i64.sub
        local.tee 14
        local.get 14
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 14
        local.get 14
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=8
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 16
        local.get 18
        i64.add
        local.tee 16
        local.get 16
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 16
        local.get 16
        i64.const -2147483647
        i64.le_s
        select
        i64.store32 offset=4
        local.get 0
        i64.const -2147483647
        i64.const 2147483647
        local.get 15
        local.get 17
        i64.add
        local.tee 15
        local.get 15
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 15
        local.get 15
        i64.const -2147483647
        i64.le_s
        select
        i64.store32
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8
      i32.const 0
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store8 offset=16
    local.get 4
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9632
  ;; Public source: (anonymous namespace)::SkBlurImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkBlurImageFilter.cpp | match: exact
  ;; Initial table slot: 2910
  (func $fn_9632 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 5
    global.set 0
    local.get 3
    i64.load32_s
    local.set 16
    local.get 3
    i64.load32_s offset=4
    local.set 17
    local.get 3
    i64.load32_s offset=8
    local.set 18
    local.get 3
    i64.load32_s offset=12
    local.set 19
    local.get 2
    f32.load offset=64
    local.set 6
    local.get 2
    f32.load offset=80
    local.set 7
    local.get 2
    f32.load offset=112
    local.set 8
    local.get 2
    f32.load offset=68
    local.set 9
    local.get 2
    f32.load offset=84
    local.set 10
    local.get 2
    f32.load offset=116
    local.set 11
    local.get 2
    f32.load offset=76
    local.set 12
    local.get 2
    f32.load offset=92
    local.set 13
    local.get 2
    f32.load offset=124
    local.set 14
    local.get 5
    i32.const 128
    i32.store offset=92
    local.get 5
    local.get 14
    f32.store offset=88
    local.get 5
    local.get 13
    f32.store offset=84
    local.get 5
    local.get 12
    f32.store offset=80
    local.get 5
    local.get 11
    f32.store offset=76
    local.get 5
    local.get 10
    f32.store offset=72
    local.get 5
    local.get 9
    f32.store offset=68
    local.get 5
    local.get 8
    f32.store offset=64
    local.get 5
    local.get 7
    f32.store offset=60
    local.get 5
    local.get 6
    f32.store offset=56
    local.get 5
    i32.const 48
    i32.add
    local.get 1
    i32.const 40
    i32.add
    local.get 5
    i32.const 56
    i32.add
    local.tee 3
    call $fn_667
    local.get 5
    i64.const 0
    f32.const 0x1.0ap+9 (;=532;)
    local.get 5
    f32.load offset=52
    local.tee 6
    local.get 6
    f32.const 0x1.0ap+9 (;=532;)
    f32.gt
    select
    local.tee 6
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.const 0
    local.get 6
    local.get 6
    f32.sub
    local.tee 7
    local.get 7
    f32.eq
    select
    local.get 6
    f32.const 0x1.eb851ep-6 (;=0.03;)
    f32.le
    select
    local.tee 15
    i64.const 0
    f32.const 0x1.0ap+9 (;=532;)
    local.get 5
    f32.load offset=48
    local.tee 6
    local.get 6
    f32.const 0x1.0ap+9 (;=532;)
    f32.gt
    select
    local.tee 6
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 0
    local.get 6
    local.get 6
    f32.sub
    local.tee 7
    local.get 7
    f32.eq
    select
    local.get 6
    f32.const 0x1.eb851ep-6 (;=0.03;)
    f32.le
    select
    local.tee 20
    i64.or
    i64.store offset=48
    local.get 5
    local.get 15
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    f32.const 0x1.8p+1 (;=3;)
    f32.mul
    f32.store offset=36
    local.get 5
    local.get 20
    i32.wrap_i64
    f32.reinterpret_i32
    f32.const 0x1.8p+1 (;=3;)
    f32.mul
    f32.store offset=32
    local.get 5
    i32.const 40
    i32.add
    local.get 5
    i32.const 32
    i32.add
    call $fn_963
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 19
    i32.const 0
    local.get 5
    i32.load offset=44
    i32.sub
    i64.extend_i32_s
    local.tee 19
    i64.sub
    local.tee 15
    local.get 15
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 15
    local.get 15
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=68
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 18
    i32.const 0
    local.get 5
    i32.load offset=40
    i32.sub
    i64.extend_i32_s
    local.tee 18
    i64.sub
    local.tee 15
    local.get 15
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 15
    local.get 15
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=64
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 17
    local.get 19
    i64.add
    local.tee 17
    local.get 17
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 17
    local.get 17
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=60
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 16
    local.get 18
    i64.add
    local.tee 16
    local.get 16
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 16
    local.get 16
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=56
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=24
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 2
    local.get 3
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 5
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 9633
  ;; Initial table slot: 2909
  (func $fn_9633 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 1104
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i64.load32_s offset=196
    local.set 39
    local.get 2
    i64.load32_s offset=200
    local.set 38
    local.get 2
    i64.load32_s offset=204
    local.get 2
    i64.load32_s offset=208
    local.get 2
    f32.load offset=68
    local.set 47
    local.get 2
    f32.load offset=84
    local.set 48
    local.get 2
    f32.load offset=116
    local.set 46
    local.get 2
    f32.load offset=72
    local.set 44
    local.get 2
    f32.load offset=88
    local.set 45
    local.get 2
    f32.load offset=120
    local.set 43
    local.get 2
    f32.load offset=80
    local.set 42
    local.get 2
    f32.load offset=96
    local.set 41
    local.get 2
    f32.load offset=128
    local.set 40
    local.get 5
    i32.const 128
    i32.store offset=680
    local.get 5
    local.get 40
    f32.store offset=676
    local.get 5
    local.get 41
    f32.store offset=672
    local.get 5
    local.get 42
    f32.store offset=668
    local.get 5
    local.get 43
    f32.store offset=664
    local.get 5
    local.get 45
    f32.store offset=660
    local.get 5
    local.get 44
    f32.store offset=656
    local.get 5
    local.get 46
    f32.store offset=652
    local.get 5
    local.get 48
    f32.store offset=648
    local.get 5
    local.get 47
    f32.store offset=644
    local.get 5
    i32.const 192
    i32.add
    local.get 1
    i32.const 40
    i32.add
    local.tee 21
    local.get 5
    i32.const 644
    i32.add
    local.tee 6
    call $fn_667
    local.get 5
    i64.const 0
    f32.const 0x1.0ap+9 (;=532;)
    local.get 5
    f32.load offset=196
    local.tee 40
    local.get 40
    f32.const 0x1.0ap+9 (;=532;)
    f32.gt
    select
    local.tee 41
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.const 0
    local.get 41
    local.get 41
    f32.sub
    local.tee 40
    local.get 40
    f32.eq
    select
    local.get 41
    f32.const 0x1.eb851ep-6 (;=0.03;)
    f32.le
    select
    local.tee 35
    i64.const 0
    f32.const 0x1.0ap+9 (;=532;)
    local.get 5
    f32.load offset=192
    local.tee 40
    local.get 40
    f32.const 0x1.0ap+9 (;=532;)
    f32.gt
    select
    local.tee 41
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 0
    local.get 41
    local.get 41
    f32.sub
    local.tee 40
    local.get 40
    f32.eq
    select
    local.get 41
    f32.const 0x1.eb851ep-6 (;=0.03;)
    f32.le
    select
    local.tee 34
    i64.or
    i64.store offset=192
    local.get 5
    local.get 35
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    f32.reinterpret_i32
    f32.const 0x1.8p+1 (;=3;)
    f32.mul
    f32.store offset=12
    local.get 5
    local.get 34
    i32.wrap_i64
    f32.reinterpret_i32
    f32.const 0x1.8p+1 (;=3;)
    f32.mul
    f32.store offset=8
    local.get 6
    local.get 5
    i32.const 8
    i32.add
    call $fn_963
    i32.const 0
    local.get 5
    i32.load offset=648
    i32.sub
    i64.extend_i32_s
    local.tee 36
    i64.sub
    local.set 34
    i32.const 0
    local.get 5
    i32.load offset=644
    i32.sub
    i64.extend_i32_s
    local.tee 35
    i64.sub
    local.set 37
    local.get 2
    i32.load
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 6
    i32.store offset=644
    local.get 5
    i32.const 648
    i32.add
    local.get 2
    i32.const 4
    i32.add
    local.tee 11
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 6
    i32.store offset=856
    local.get 5
    i32.const 860
    i32.add
    local.get 2
    i32.const 216
    i32.add
    local.tee 9
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 6
    i32.store offset=932
    local.get 5
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=936 align=4
    local.get 2
    i32.load offset=308
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 5
    local.get 6
    i32.store offset=952
    local.get 2
    i32.load offset=312
    local.set 6
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 34
    local.get 34
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 34
    local.get 34
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=852
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 37
    local.get 37
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 34
    local.get 34
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=848
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 36
    local.get 38
    i64.add
    local.tee 34
    local.get 34
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 34
    local.get 34
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=844
    local.get 5
    i64.const -2147483647
    i64.const 2147483647
    local.get 35
    local.get 39
    i64.add
    local.tee 34
    local.get 34
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 34
    local.get 34
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=840
    local.get 5
    local.get 6
    i32.store offset=956
    local.get 5
    i32.const 548
    i32.add
    local.get 1
    i32.const 0
    local.get 5
    i32.const 644
    i32.add
    call $fn_716
    local.get 2
    f32.load offset=68
    local.set 47
    local.get 2
    f32.load offset=84
    local.set 48
    local.get 2
    f32.load offset=116
    local.set 46
    local.get 2
    f32.load offset=72
    local.set 44
    local.get 2
    f32.load offset=88
    local.set 45
    local.get 2
    f32.load offset=120
    local.set 43
    local.get 2
    f32.load offset=80
    local.set 42
    local.get 2
    f32.load offset=96
    local.set 41
    local.get 2
    f32.load offset=128
    local.set 40
    local.get 5
    i32.const 128
    i32.store offset=228
    local.get 5
    local.get 40
    f32.store offset=224
    local.get 5
    local.get 41
    f32.store offset=220
    local.get 5
    local.get 42
    f32.store offset=216
    local.get 5
    local.get 43
    f32.store offset=212
    local.get 5
    local.get 45
    f32.store offset=208
    local.get 5
    local.get 44
    f32.store offset=204
    local.get 5
    local.get 46
    f32.store offset=200
    local.get 5
    local.get 48
    f32.store offset=196
    local.get 5
    local.get 47
    f32.store offset=192
    local.get 5
    i32.const 536
    i32.add
    local.get 21
    local.get 5
    i32.const 192
    i32.add
    call $fn_667
    local.get 5
    i64.const 0
    f32.const 0x1.0ap+9 (;=532;)
    local.get 5
    f32.load offset=540
    local.tee 40
    local.get 40
    f32.const 0x1.0ap+9 (;=532;)
    f32.gt
    select
    local.tee 41
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.const 0
    local.get 41
    local.get 41
    f32.sub
    local.tee 40
    local.get 40
    f32.eq
    select
    local.get 41
    f32.const 0x1.eb851ep-6 (;=0.03;)
    f32.le
    select
    local.tee 35
    i64.const 0
    f32.const 0x1.0ap+9 (;=532;)
    local.get 5
    f32.load offset=536
    local.tee 40
    local.get 40
    f32.const 0x1.0ap+9 (;=532;)
    f32.gt
    select
    local.tee 41
    i32.reinterpret_f32
    i64.extend_i32_u
    i64.const 0
    local.get 41
    local.get 41
    f32.sub
    local.tee 40
    local.get 40
    f32.eq
    select
    local.get 41
    f32.const 0x1.eb851ep-6 (;=0.03;)
    f32.le
    select
    local.tee 34
    i64.or
    i64.store offset=536
    block  ;; label = @1
      local.get 34
      i64.const 2147483647
      i64.and
      local.get 35
      i64.const 9223372032559808512
      i64.and
      i64.or
      i64.eqz
      if  ;; label = @2
        local.get 5
        i32.load offset=548
        local.set 1
        local.get 5
        i32.const 0
        i32.store offset=548
        local.get 0
        local.get 1
        i32.store
        local.get 0
        i32.const 4
        i32.add
        local.get 5
        i32.const 552
        i32.add
        i32.const 72
        memory.copy
        local.get 5
        i32.load offset=624
        local.set 1
        local.get 5
        i32.const 0
        i32.store offset=624
        local.get 0
        local.get 1
        i32.store offset=76
        local.get 0
        local.get 5
        v128.load offset=628 align=4
        v128.store offset=80 align=4
        br 1 (;@1;)
      end
      local.get 5
      local.get 2
      i32.const 196
      i32.add
      local.tee 7
      v128.load align=4
      v128.store offset=520 align=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=48
          i32.const 3
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          i64.load32_s offset=628
          local.set 39
          local.get 5
          i64.load32_s offset=632
          local.set 38
          local.get 5
          i64.load32_s offset=636
          local.set 37
          local.get 5
          i64.load32_s offset=640
          local.set 36
          local.get 2
          f32.load offset=68
          local.set 47
          local.get 2
          f32.load offset=84
          local.set 48
          local.get 2
          f32.load offset=116
          local.set 46
          local.get 2
          f32.load offset=72
          local.set 44
          local.get 2
          f32.load offset=88
          local.set 45
          local.get 2
          f32.load offset=120
          local.set 43
          local.get 2
          f32.load offset=80
          local.set 42
          local.get 2
          f32.load offset=96
          local.set 41
          local.get 2
          f32.load offset=128
          local.set 40
          local.get 5
          i32.const 128
          i32.store offset=228
          local.get 5
          local.get 40
          f32.store offset=224
          local.get 5
          local.get 41
          f32.store offset=220
          local.get 5
          local.get 42
          f32.store offset=216
          local.get 5
          local.get 43
          f32.store offset=212
          local.get 5
          local.get 45
          f32.store offset=208
          local.get 5
          local.get 44
          f32.store offset=204
          local.get 5
          local.get 46
          f32.store offset=200
          local.get 5
          local.get 48
          f32.store offset=196
          local.get 5
          local.get 47
          f32.store offset=192
          local.get 5
          i32.const 8
          i32.add
          local.get 21
          local.get 5
          i32.const 192
          i32.add
          local.tee 26
          call $fn_667
          local.get 5
          i64.const 0
          f32.const 0x1.0ap+9 (;=532;)
          local.get 5
          f32.load offset=12
          local.tee 40
          local.get 40
          f32.const 0x1.0ap+9 (;=532;)
          f32.gt
          select
          local.tee 41
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.const 0
          local.get 41
          local.get 41
          f32.sub
          local.tee 40
          local.get 40
          f32.eq
          select
          local.get 41
          f32.const 0x1.eb851ep-6 (;=0.03;)
          f32.le
          select
          local.tee 35
          i64.const 0
          f32.const 0x1.0ap+9 (;=532;)
          local.get 5
          f32.load offset=8
          local.tee 40
          local.get 40
          f32.const 0x1.0ap+9 (;=532;)
          f32.gt
          select
          local.tee 41
          i32.reinterpret_f32
          i64.extend_i32_u
          i64.const 0
          local.get 41
          local.get 41
          f32.sub
          local.tee 40
          local.get 40
          f32.eq
          select
          local.get 41
          f32.const 0x1.eb851ep-6 (;=0.03;)
          f32.le
          select
          local.tee 34
          i64.or
          i64.store offset=8
          local.get 5
          local.get 35
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          f32.reinterpret_i32
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.store offset=964
          local.get 5
          local.get 34
          i32.wrap_i64
          f32.reinterpret_i32
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.store offset=960
          local.get 26
          local.get 5
          i32.const 960
          i32.add
          call $fn_963
          i32.const 0
          local.set 21
          local.get 5
          i64.const -2147483647
          i64.const 2147483647
          local.get 36
          i32.const 0
          local.get 5
          i32.load offset=196
          i32.sub
          i64.extend_i32_s
          local.tee 36
          i64.sub
          local.tee 34
          local.get 34
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 34
          local.get 34
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=532
          local.get 5
          i64.const -2147483647
          i64.const 2147483647
          local.get 37
          i32.const 0
          local.get 5
          i32.load offset=192
          i32.sub
          i64.extend_i32_s
          local.tee 35
          i64.sub
          local.tee 34
          local.get 34
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 34
          local.get 34
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=528
          local.get 5
          i64.const -2147483647
          i64.const 2147483647
          local.get 36
          local.get 38
          i64.add
          local.tee 34
          local.get 34
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 34
          local.get 34
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=524
          local.get 5
          i64.const -2147483647
          i64.const 2147483647
          local.get 35
          local.get 39
          i64.add
          local.tee 34
          local.get 34
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 34
          local.get 34
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=520
          local.get 5
          i32.const 520
          i32.add
          local.tee 6
          local.get 6
          local.get 7
          call $fn_248
          i32.eqz
          if  ;; label = @4
            local.get 0
            i64.const 0
            i64.store align=4
            local.get 0
            i32.const 3
            i32.store offset=32
            local.get 0
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 0
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 5
            i64.const 69784829952
            i64.store offset=224
            local.get 5
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=208
            local.get 5
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=192
            local.get 26
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_292
            local.get 0
            local.get 5
            i64.load offset=224
            i64.store offset=68 align=4
            local.get 0
            local.get 5
            v128.load offset=208
            v128.store offset=52 align=4
            local.get 0
            local.get 5
            v128.load offset=192
            v128.store offset=36 align=4
            local.get 0
            i32.const 0
            i32.store offset=76
            i32.const 0
            local.set 1
            local.get 0
            i32.load
            local.tee 2
            if  ;; label = @5
              local.get 2
              i32.load offset=20
              local.get 2
              i32.load offset=12
              i32.sub
              local.set 21
              local.get 2
              i32.load offset=16
              local.get 2
              i32.load offset=8
              i32.sub
              local.set 1
            end
            local.get 5
            local.get 21
            i32.store offset=204
            local.get 5
            local.get 1
            i32.store offset=200
            local.get 5
            i64.const 0
            i64.store offset=192 align=4
            local.get 0
            i32.const 80
            i32.add
            local.get 0
            i32.const 36
            i32.add
            local.get 5
            i32.const 192
            i32.add
            call $fn_583
            br 2 (;@2;)
          end
          local.get 1
          i32.load offset=48
          local.tee 1
          i32.const 3
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          v128.load offset=628 align=4
          v128.store offset=8 align=8
          local.get 5
          i32.const 192
          i32.add
          local.get 5
          i32.const 548
          i32.add
          local.get 5
          i32.const 644
          i32.add
          local.get 5
          i32.const 8
          i32.add
          local.get 1
          call $fn_2030
          local.get 5
          i32.load offset=192
          local.set 1
          local.get 5
          i32.const 0
          i32.store offset=192
          local.get 5
          i32.load offset=548
          local.set 6
          local.get 5
          local.get 1
          i32.store offset=548
          block  ;; label = @4
            local.get 6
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
          local.get 5
          local.get 5
          v128.load offset=216 align=4
          v128.store offset=572 align=4
          local.get 5
          local.get 5
          v128.load offset=232 align=4
          v128.store offset=588 align=4
          local.get 5
          local.get 5
          v128.load offset=248 align=4
          v128.store offset=604 align=4
          local.get 5
          i32.load offset=624
          local.set 1
          local.get 5
          local.get 5
          i64.load offset=264 align=4
          i64.store offset=620 align=4
          local.get 5
          local.get 5
          i32.load offset=196
          i32.store offset=552
          local.get 5
          local.get 5
          v128.load offset=200 align=4
          v128.store offset=556 align=4
          local.get 5
          i32.const 0
          i32.store offset=268
          block  ;; label = @4
            local.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 5
              v128.load offset=272 align=4
              v128.store offset=628 align=4
              br 1 (;@4;)
            end
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 5
            i32.load offset=268
            local.set 1
            local.get 5
            local.get 5
            v128.load offset=272 align=4
            v128.store offset=628 align=4
            local.get 1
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
          local.get 5
          i32.load offset=192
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
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 1
        i32.store offset=192
        local.get 5
        i32.const 196
        i32.add
        local.get 11
        i32.const 192
        memory.copy
        local.get 2
        i32.load offset=212
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 1
        i32.store offset=404
        local.get 5
        i32.const 408
        i32.add
        local.get 9
        i32.const 72
        memory.copy
        local.get 2
        i32.load offset=288
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 1
        i32.store offset=480
        local.get 5
        local.get 2
        v128.load offset=292 align=4
        v128.store offset=484 align=4
        local.get 2
        i32.load offset=308
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 5
        local.get 1
        i32.store offset=500
        local.get 5
        local.get 2
        i32.load offset=312
        i32.store offset=504
        local.get 5
        local.get 5
        v128.load offset=520 align=8
        v128.store offset=388 align=4
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        i32.const 192
        i32.add
        call $fn_1214
        local.set 22
        local.get 5
        i32.load offset=548
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        local.get 1
        i32.store offset=960
        local.get 5
        i32.const 964
        i32.add
        local.get 5
        i32.const 552
        i32.add
        i32.const 72
        memory.copy
        local.get 5
        i32.load offset=624
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 5
        i32.const 1088
        i32.add
        i32.const 362396
        v128.load align=4
        v128.store align=4
        local.get 5
        local.get 1
        i32.store offset=1036
        local.get 5
        local.get 5
        v128.load offset=628 align=4
        v128.store offset=1040 align=4
        local.get 5
        i32.const 0
        i32.store offset=1076
        local.get 5
        i32.const 0
        i32.store8 offset=1072
        local.get 5
        i32.const 0
        i32.store8 offset=1056
        local.get 5
        i32.const 362388
        i64.load align=4
        i64.store offset=1080 align=4
        local.get 22
        i32.const 148
        i32.add
        local.get 5
        i32.const 960
        i32.add
        call $fn_1032
        block  ;; label = @3
          local.get 5
          i32.load offset=1036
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
          i32.load offset=960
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
        local.set 7
        global.get 0
        i32.const 560
        i32.sub
        local.tee 4
        global.set 0
        local.get 22
        i32.load
        i32.load
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        local.set 2
        local.get 4
        local.get 5
        i32.const 536
        i32.add
        local.tee 27
        i64.load align=4
        local.tee 34
        i64.store offset=504
        local.get 2
        i32.load
        i32.load offset=8
        local.set 1
        local.get 22
        i32.load
        i32.load
        i32.load offset=28
        local.set 0
        local.get 4
        local.get 34
        i64.store offset=8
        block  ;; label = @3
          local.get 2
          local.get 4
          i32.const 8
          i32.add
          local.get 0
          local.get 1
          call_indirect (type 5)
          local.tee 13
          i32.eqz
          if  ;; label = @4
            local.get 7
            i64.const 0
            i64.store align=4
            local.get 7
            i32.const 3
            i32.store offset=32
            local.get 7
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 7
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 4
            i64.const 69784829952
            i64.store offset=96
            local.get 4
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=80
            local.get 4
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=64
            local.get 4
            i32.const -64
            i32.sub
            f32.const 0x0p+0 (;=0;)
            f32.const 0x0p+0 (;=0;)
            call $fn_292
            local.get 7
            local.get 4
            i64.load offset=96
            i64.store offset=68 align=4
            local.get 7
            local.get 4
            v128.load offset=80
            v128.store offset=52 align=4
            local.get 7
            local.get 4
            v128.load offset=64
            v128.store offset=36 align=4
            local.get 7
            i32.const 0
            i32.store offset=76
            i32.const 0
            local.set 1
            local.get 4
            local.get 7
            i32.load
            local.tee 0
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=16
              local.get 0
              i32.load offset=8
              i32.sub
              local.set 1
              local.get 0
              i32.load offset=20
              local.get 0
              i32.load offset=12
              i32.sub
            else
              i32.const 0
            end
            i32.store offset=76
            local.get 4
            local.get 1
            i32.store offset=72
            local.get 4
            i64.const 0
            i64.store offset=64 align=4
            local.get 7
            i32.const 80
            i32.add
            local.get 4
            i32.const -64
            i32.sub
            local.get 7
            i32.const 36
            i32.add
            call $fn_415
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 22
                  i32.load offset=152
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 27
                  v128.load64_zero align=4
                  local.set 67
                  local.get 22
                  i32.load offset=148
                  local.tee 0
                  i64.load32_s offset=84
                  local.set 37
                  local.get 0
                  i64.load32_s offset=92
                  local.set 36
                  local.get 0
                  i64.load32_s offset=80
                  local.set 35
                  local.get 0
                  i64.load32_s offset=88
                  local.set 34
                  local.get 4
                  i32.const 1
                  i32.store8 offset=80
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 34
                  i32.const 0
                  v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                  local.get 67
                  v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
                  f32x4.mul
                  v128.const i32x4 0xba83126f 0xba83126f 0xba83126f 0xba83126f
                  f32x4.add
                  f32x4.ceil
                  f32x4.pmin
                  local.tee 69
                  f32x4.extract_lane 0
                  i32.trunc_sat_f32_s
                  i32.const -2147483520
                  local.get 69
                  v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                  f32x4.gt
                  local.tee 67
                  i32x4.extract_lane 0
                  i32.const 1
                  i32.and
                  select
                  i32.sub
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=72
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 35
                  local.get 38
                  i64.add
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=64
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 36
                  i32.const 0
                  local.get 69
                  f32x4.extract_lane 1
                  i32.trunc_sat_f32_s
                  i32.const -2147483520
                  local.get 67
                  i64x2.extend_low_i32x4_s
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.and
                  select
                  i32.sub
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=76
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 36
                  local.get 37
                  i64.add
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=68
                  local.get 4
                  local.get 22
                  i32.load
                  v128.load offset=196 align=4
                  v128.store offset=392 align=8
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.const 392
                      i32.add
                      local.tee 0
                      local.get 0
                      local.get 4
                      i32.const -64
                      i32.sub
                      call $fn_248
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 4
                      i64.load offset=400
                      local.tee 35
                      i64.store offset=496
                      local.get 4
                      local.get 4
                      i64.load offset=392
                      local.tee 34
                      i64.store offset=488
                      local.get 35
                      i32.wrap_i64
                      local.tee 9
                      local.get 34
                      i32.wrap_i64
                      local.tee 6
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 4
                      i32.load offset=500
                      local.tee 2
                      local.get 4
                      i32.load offset=492
                      local.tee 1
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 7
                    i64.const 0
                    i64.store align=4
                    local.get 7
                    i32.const 3
                    i32.store offset=32
                    local.get 7
                    i32.const 362388
                    i64.load align=4
                    i64.store offset=8 align=4
                    local.get 7
                    i32.const 362396
                    v128.load align=4
                    v128.store offset=16 align=4
                    local.get 4
                    i64.const 69784829952
                    i64.store offset=96
                    local.get 4
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    v128.store offset=80
                    local.get 4
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    v128.store offset=64
                    local.get 4
                    i32.const -64
                    i32.sub
                    f32.const 0x0p+0 (;=0;)
                    f32.const 0x0p+0 (;=0;)
                    call $fn_292
                    local.get 7
                    local.get 4
                    i64.load offset=96
                    i64.store offset=68 align=4
                    local.get 7
                    local.get 4
                    v128.load offset=80
                    v128.store offset=52 align=4
                    local.get 7
                    local.get 4
                    v128.load offset=64
                    v128.store offset=36 align=4
                    local.get 7
                    i32.const 0
                    i32.store offset=76
                    i32.const 0
                    local.set 1
                    local.get 4
                    local.get 7
                    i32.load
                    local.tee 0
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.get 0
                      i32.load offset=8
                      i32.sub
                      local.set 1
                      local.get 0
                      i32.load offset=20
                      local.get 0
                      i32.load offset=12
                      i32.sub
                    else
                      i32.const 0
                    end
                    i32.store offset=76
                    local.get 4
                    local.get 1
                    i32.store offset=72
                    local.get 4
                    i64.const 0
                    i64.store offset=64 align=4
                    local.get 7
                    i32.const 80
                    i32.add
                    local.get 4
                    i32.const -64
                    i32.sub
                    local.get 7
                    i32.const 36
                    i32.add
                    call $fn_415
                    br 5 (;@3;)
                  end
                  f32.const 0x1p+0 (;=1;)
                  local.set 41
                  f32.const 0x1p+0 (;=1;)
                  local.set 40
                  local.get 27
                  f32.load
                  local.get 13
                  local.get 13
                  i32.load
                  i32.load offset=8
                  call_indirect (type 24)
                  f32.gt
                  if  ;; label = @8
                    local.get 13
                    local.get 13
                    i32.load
                    i32.load offset=8
                    call_indirect (type 24)
                    local.get 27
                    f32.load
                    f32.div
                    local.set 40
                  end
                  local.get 27
                  f32.load offset=4
                  local.get 13
                  local.get 13
                  i32.load
                  i32.load offset=8
                  call_indirect (type 24)
                  f32.gt
                  if  ;; label = @8
                    local.get 13
                    local.get 13
                    i32.load
                    i32.load offset=8
                    call_indirect (type 24)
                    local.get 27
                    f32.load offset=4
                    f32.div
                    local.set 41
                  end
                  local.get 22
                  i32.load offset=152
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 22
                  i32.load offset=148
                  local.set 14
                  local.get 22
                  i32.load
                  local.tee 11
                  i32.load
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 4
                  local.get 0
                  i32.store offset=64
                  local.get 4
                  i32.const 68
                  i32.add
                  local.get 11
                  i32.const 4
                  i32.add
                  i32.const 192
                  memory.copy
                  local.get 11
                  i32.load offset=212
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 4
                  local.get 0
                  i32.store offset=276
                  local.get 4
                  i32.const 280
                  i32.add
                  local.get 11
                  i32.const 216
                  i32.add
                  i32.const 72
                  memory.copy
                  local.get 11
                  i32.load offset=288
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 4
                  local.get 0
                  i32.store offset=352
                  local.get 4
                  local.get 11
                  v128.load offset=292 align=4
                  v128.store offset=356 align=4
                  local.get 11
                  i32.load offset=308
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 4
                  local.get 0
                  i32.store offset=372
                  local.get 11
                  i32.load offset=312
                  local.set 0
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 2
                  i64.extend_i32_s
                  local.get 36
                  i64.sub
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=272
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 9
                  i64.extend_i32_s
                  local.get 38
                  i64.sub
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=268
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 1
                  i64.extend_i32_s
                  local.get 36
                  i64.add
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=264
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 6
                  i64.extend_i32_s
                  local.get 38
                  i64.add
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=260
                  local.get 4
                  local.get 0
                  i32.store offset=376
                  local.get 4
                  local.get 41
                  f32.store offset=548
                  local.get 4
                  local.get 40
                  f32.store offset=544
                  local.get 4
                  i32.const 392
                  i32.add
                  local.set 12
                  local.get 4
                  i32.const -64
                  i32.sub
                  local.set 23
                  local.get 13
                  local.get 13
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                  local.set 9
                  i32.const 0
                  local.set 6
                  global.get 0
                  i32.const 3216
                  i32.sub
                  local.tee 3
                  global.set 0
                  local.get 3
                  local.get 14
                  v128.load offset=80 align=4
                  v128.store offset=3120 align=8
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 14
                        i32.load
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 3120
                        i32.add
                        local.tee 0
                        local.get 0
                        local.get 23
                        i32.const 196
                        i32.add
                        call $fn_248
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        f32.load offset=544
                        f32.const 0x0p+0 (;=0;)
                        f32.le
                        br_if 0 (;@10;)
                        local.get 4
                        f32.load offset=548
                        f32.const 0x0p+0 (;=0;)
                        f32.le
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 12
                      i64.const 0
                      i64.store align=4
                      local.get 12
                      i32.const 3
                      i32.store offset=32
                      local.get 12
                      i32.const 362388
                      i64.load align=4
                      i64.store offset=8 align=4
                      local.get 12
                      i32.const 362396
                      v128.load align=4
                      v128.store offset=16 align=4
                      local.get 3
                      i64.const 69784829952
                      i64.store offset=272
                      local.get 3
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=256
                      local.get 3
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=240
                      local.get 3
                      i32.const 240
                      i32.add
                      f32.const 0x0p+0 (;=0;)
                      f32.const 0x0p+0 (;=0;)
                      call $fn_292
                      local.get 12
                      local.get 3
                      i64.load offset=272
                      i64.store offset=68 align=4
                      local.get 12
                      local.get 3
                      v128.load offset=256
                      v128.store offset=52 align=4
                      local.get 12
                      local.get 3
                      v128.load offset=240
                      v128.store offset=36 align=4
                      local.get 12
                      i32.const 0
                      i32.store offset=76
                      local.get 3
                      local.get 12
                      i32.load
                      local.tee 0
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=16
                        local.get 0
                        i32.load offset=8
                        i32.sub
                        local.set 17
                        local.get 0
                        i32.load offset=20
                        local.get 0
                        i32.load offset=12
                        i32.sub
                      else
                        i32.const 0
                      end
                      i32.store offset=252
                      local.get 3
                      local.get 17
                      i32.store offset=248
                      local.get 3
                      i64.const 0
                      i64.store offset=240 align=4
                      local.get 12
                      i32.const 80
                      i32.add
                      local.get 3
                      i32.const 240
                      i32.add
                      local.get 12
                      i32.const 36
                      i32.add
                      call $fn_415
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 240
                    i32.add
                    local.tee 2
                    local.get 14
                    i32.const 36
                    i32.add
                    local.get 3
                    i32.const 3112
                    i32.add
                    call $fn_3327
                    local.get 3
                    i32.load8_u offset=240
                    local.set 1
                    local.get 3
                    i32.load8_u offset=241
                    local.set 0
                    local.get 3
                    local.get 23
                    v128.load offset=196 align=4
                    v128.store offset=240 align=8
                    local.get 14
                    i32.const 908636
                    local.get 2
                    i32.const 3
                    call $fn_1345
                    local.set 2
                    block  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.and
                      local.tee 21
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 4
                      i32.and
                      local.tee 0
                      i32.eqz
                      local.set 6
                      local.get 9
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 2
                      i32.and
                      i32.eqz
                      local.set 6
                    end
                    block (result i32)  ;; label = @9
                      local.get 14
                      i32.load
                      i32.load offset=28
                      local.tee 0
                      if  ;; label = @10
                        local.get 0
                        br 1 (;@9;)
                      end
                      call $fn_508
                    end
                    local.set 1
                    i32.const 1
                    local.set 19
                    block  ;; label = @9
                      local.get 6
                      local.get 14
                      i32.load offset=76
                      i32.eqz
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 14
                      i32.load
                      i32.load offset=32
                      local.get 23
                      i32.load
                      i32.load offset=28
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 23
                      i32.load offset=308
                      local.tee 0
                      local.get 1
                      local.get 0
                      select
                      call $via_image_reinterpret_color_space_1028
                      i32.const 1
                      i32.xor
                      local.set 19
                    end
                    f32.const 0x1p+0 (;=1;)
                    local.get 4
                    f32.load offset=544
                    local.tee 41
                    f32.div
                    f32.ceil
                    local.tee 40
                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                    local.get 40
                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                    f32.lt
                    select
                    local.tee 40
                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                    local.get 40
                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                    f32.gt
                    select
                    i32.trunc_sat_f32_s
                    i32.const 1
                    i32.sub
                    local.tee 0
                    if  ;; label = @9
                      local.get 0
                      i32.clz
                      local.tee 1
                      i32.const 31
                      i32.xor
                      local.tee 0
                      i32.const 32
                      local.get 1
                      i32.sub
                      local.get 41
                      i32.const 1
                      local.get 0
                      i32.shl
                      f32.convert_i32_s
                      f32.mul
                      f32.const 0x1.ff7ceep-1 (;=0.999;)
                      f32.const 0x1.ccccccp-1 (;=0.9;)
                      local.get 1
                      i32.const 31
                      i32.eq
                      select
                      f32.ge
                      select
                      local.set 17
                    end
                    f32.const 0x1p+0 (;=1;)
                    local.get 4
                    f32.load offset=548
                    local.tee 41
                    f32.div
                    f32.ceil
                    local.tee 40
                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                    local.get 40
                    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                    f32.lt
                    select
                    local.tee 40
                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                    local.get 40
                    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                    f32.gt
                    select
                    i32.trunc_sat_f32_s
                    i32.const 1
                    i32.sub
                    local.tee 0
                    if  ;; label = @9
                      local.get 0
                      i32.clz
                      local.tee 1
                      i32.const 31
                      i32.xor
                      local.tee 0
                      i32.const 32
                      local.get 1
                      i32.sub
                      local.get 41
                      i32.const 1
                      local.get 0
                      i32.shl
                      f32.convert_i32_s
                      f32.mul
                      f32.const 0x1.ff7ceep-1 (;=0.999;)
                      f32.const 0x1.ccccccp-1 (;=0.9;)
                      local.get 1
                      i32.const 31
                      i32.eq
                      select
                      f32.ge
                      select
                      local.set 20
                    end
                    local.get 2
                    i32.const 2
                    i32.and
                    local.set 0
                    local.get 19
                    local.get 17
                    local.get 20
                    i32.or
                    local.tee 11
                    i32.const 0
                    i32.ne
                    i32.or
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      if  ;; label = @10
                        local.get 14
                        i32.load
                        local.tee 0
                        if  ;; label = @11
                          local.get 0
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                        end
                        local.get 12
                        local.get 0
                        i32.store
                        local.get 12
                        i32.const 4
                        i32.add
                        local.get 14
                        i32.const 4
                        i32.add
                        i32.const 72
                        memory.copy
                        local.get 14
                        i32.load offset=76
                        local.tee 0
                        if  ;; label = @11
                          local.get 0
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                        end
                        local.get 12
                        local.get 0
                        i32.store offset=76
                        local.get 12
                        local.get 3
                        v128.load offset=3120 align=8
                        v128.store offset=80 align=4
                        br 2 (;@8;)
                      end
                      local.get 12
                      local.get 14
                      local.get 3
                      i32.const 3112
                      i32.add
                      local.get 3
                      i32.const 3120
                      i32.add
                      i32.const 0
                      call $fn_1741
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block (result i32)  ;; label = @12
                            local.get 6
                            local.get 0
                            i32.const 0
                            i32.ne
                            i32.and
                            local.tee 2
                            if  ;; label = @13
                              i64.const -2147483647
                              i64.const 2147483647
                              local.get 14
                              i32.load
                              local.tee 0
                              i32.load offset=20
                              local.get 0
                              i32.load offset=12
                              i32.sub
                              i64.extend_i32_s
                              local.get 3
                              i32.load offset=3116
                              local.tee 10
                              i64.extend_i32_s
                              i64.add
                              local.tee 34
                              local.get 34
                              i64.const 2147483647
                              i64.ge_s
                              select
                              local.tee 34
                              local.get 34
                              i64.const -2147483647
                              i64.le_s
                              select
                              i32.wrap_i64
                              local.set 19
                              i64.const -2147483647
                              i64.const 2147483647
                              local.get 0
                              i32.load offset=16
                              local.get 0
                              i32.load offset=8
                              i32.sub
                              i64.extend_i32_s
                              local.get 3
                              i32.load offset=3112
                              local.tee 6
                              i64.extend_i32_s
                              i64.add
                              local.tee 34
                              local.get 34
                              i64.const 2147483647
                              i64.ge_s
                              select
                              local.tee 34
                              local.get 34
                              i64.const -2147483647
                              i64.le_s
                              select
                              i32.wrap_i64
                              local.set 0
                              i32.const 0
                              local.get 14
                              i32.load offset=32
                              local.tee 1
                              i32.const 3
                              i32.eq
                              br_if 1 (;@12;)
                              drop
                              local.get 23
                              v128.load offset=196 align=4
                              local.set 67
                              local.get 3
                              local.get 19
                              i32.store offset=3180
                              local.get 3
                              local.get 0
                              i32.store offset=3176
                              local.get 3
                              local.get 10
                              i32.store offset=3172
                              local.get 3
                              local.get 6
                              i32.store offset=3168
                              local.get 3
                              local.get 67
                              v128.store offset=144 align=8
                              local.get 1
                              i32.const 1
                              i32.sub
                              i32.const 2
                              i32.lt_u
                              local.set 19
                              i32.const 0
                              local.set 0
                              local.get 1
                              i32.eqz
                              br_if 2 (;@11;)
                              i32.const 0
                              local.set 2
                              br 4 (;@9;)
                            end
                            local.get 3
                            i32.load offset=3132
                            local.set 19
                            local.get 3
                            i32.load offset=3128
                            local.set 0
                            local.get 3
                            i32.load offset=3124
                            local.set 10
                            local.get 3
                            i32.load offset=3120
                            local.set 6
                            i32.const 3
                          end
                          local.set 1
                          local.get 23
                          v128.load offset=196 align=4
                          local.set 67
                          local.get 3
                          local.get 19
                          i32.store offset=3180
                          local.get 3
                          local.get 0
                          i32.store offset=3176
                          local.get 3
                          local.get 10
                          i32.store offset=3172
                          local.get 3
                          local.get 6
                          i32.store offset=3168
                          local.get 3
                          local.get 67
                          v128.store offset=144 align=8
                          i32.const 1
                          local.set 6
                          local.get 3
                          i32.const 3168
                          i32.add
                          local.tee 0
                          local.get 0
                          local.get 3
                          i32.const 144
                          i32.add
                          call $fn_248
                          if  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.xor
                            local.set 0
                            i32.const 0
                            local.set 19
                            br 3 (;@9;)
                          end
                          i32.const 0
                          local.set 19
                          local.get 2
                          if  ;; label = @12
                            local.get 1
                            local.set 0
                            br 2 (;@10;)
                          end
                          local.get 3
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=3168 align=8
                          i32.const 0
                          local.set 2
                          i32.const 1
                          local.set 0
                          br 2 (;@9;)
                        end
                        i32.const 0
                        local.set 6
                        i32.const 0
                        local.set 1
                        i32.const 0
                        local.set 2
                        local.get 3
                        i32.const 3168
                        i32.add
                        local.tee 9
                        local.get 9
                        local.get 3
                        i32.const 144
                        i32.add
                        call $fn_248
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      local.set 1
                      local.get 3
                      local.get 3
                      v128.load offset=3168 align=8
                      v128.store offset=240 align=8
                      local.get 3
                      local.get 3
                      v128.load offset=144 align=8
                      v128.store offset=3000 align=8
                      local.get 3
                      i32.const 16
                      i32.add
                      local.get 3
                      i32.const 240
                      i32.add
                      local.get 3
                      i32.const 3000
                      i32.add
                      call $fn_1934
                      local.get 3
                      local.get 3
                      v128.load offset=16 align=8
                      v128.store offset=3168 align=8
                      i32.const 0
                      local.set 0
                      local.get 6
                      local.set 2
                    end
                    local.get 3
                    i32.load offset=3168
                    local.set 24
                    local.get 3
                    i32.load offset=3172
                    local.set 25
                    local.get 3
                    i32.load offset=3176
                    local.set 15
                    local.get 3
                    local.get 3
                    i32.load offset=3180
                    local.tee 26
                    f32.convert_i32_s
                    local.tee 60
                    f32.store offset=3108
                    local.get 3
                    local.get 15
                    f32.convert_i32_s
                    local.tee 61
                    f32.store offset=3104
                    local.get 3
                    local.get 25
                    f32.convert_i32_s
                    local.tee 47
                    f32.store offset=3100
                    local.get 3
                    local.get 24
                    f32.convert_i32_s
                    local.tee 48
                    f32.store offset=3096
                    local.get 48
                    local.get 61
                    f32.lt
                    local.get 47
                    local.get 60
                    f32.lt
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 12
                      call $fn_2475
                      drop
                      br 1 (;@8;)
                    end
                    local.get 14
                    i32.load
                    local.tee 6
                    if  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 3
                    local.get 6
                    i32.store offset=3000
                    local.get 3
                    i32.const 3004
                    i32.add
                    local.tee 31
                    local.get 14
                    i32.const 4
                    i32.add
                    i32.const 72
                    memory.copy
                    local.get 14
                    i32.load offset=76
                    local.tee 6
                    if  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 3
                    local.get 6
                    i32.store offset=3076
                    local.get 3
                    local.get 14
                    v128.load offset=80 align=4
                    v128.store offset=3080 align=4
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 21
                              i32.const 1
                              i32.and
                              br_if 0 (;@13;)
                              local.get 11
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 3
                              local.get 4
                              i64.load offset=544 align=4
                              i64.store offset=240
                              local.get 3
                              i32.const 16
                              i32.add
                              local.get 3
                              i32.const 240
                              i32.add
                              local.get 3
                              i32.const 3036
                              i32.add
                              call $fn_667
                              i32.const 2147483647
                              local.set 10
                              i32.const 2147483647
                              local.set 6
                              local.get 3
                              f32.load offset=16
                              local.tee 40
                              i32.reinterpret_f32
                              i32.const 2147483647
                              i32.and
                              i32.const 2139095039
                              i32.le_u
                              if  ;; label = @14
                                local.get 40
                                call $fn_5192
                                local.set 6
                              end
                              local.get 3
                              f32.load offset=20
                              local.tee 40
                              i32.reinterpret_f32
                              i32.const 2147483647
                              i32.and
                              i32.const 2139095039
                              i32.le_u
                              if  ;; label = @14
                                local.get 40
                                call $fn_5192
                                local.set 10
                              end
                              local.get 17
                              i32.const 0
                              i32.ne
                              local.get 6
                              local.get 17
                              i32.gt_u
                              i32.and
                              i32.eqz
                              if  ;; label = @14
                                local.get 20
                                i32.const 0
                                i32.ne
                                local.get 10
                                local.get 20
                                i32.gt_u
                                i32.and
                                i32.eqz
                                br_if 1 (;@13;)
                              end
                              local.get 3
                              i32.const 2992
                              i32.add
                              local.get 15
                              i32.store
                              local.get 3
                              local.get 26
                              i32.store offset=2996
                              local.get 3
                              local.get 25
                              i32.store offset=2988
                              local.get 3
                              local.get 24
                              i32.store offset=2984
                              local.get 3
                              local.get 3
                              v128.load offset=2984 align=4
                              v128.store align=8
                              local.get 3
                              i32.const 240
                              i32.add
                              local.tee 9
                              local.get 3
                              i32.const 3000
                              i32.add
                              local.tee 6
                              local.get 23
                              local.get 3
                              i32.const 0
                              call $fn_1506
                              local.get 6
                              local.get 9
                              call $fn_1732
                              local.get 9
                              call $fn_1025
                              local.get 3
                              i32.load offset=3000
                              i32.eqz
                              if  ;; label = @14
                                local.get 12
                                call $fn_2475
                                drop
                                br 5 (;@9;)
                              end
                              local.get 2
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 1
                              i32.store offset=3032
                            end
                            local.get 19
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 3
                            i32.const 0
                            i32.store offset=3032
                            f32.const 0x1p+0 (;=1;)
                            local.set 41
                            f32.const 0x1p+0 (;=1;)
                            local.set 40
                            local.get 17
                            if  ;; label = @13
                              f32.const 0x1p+0 (;=1;)
                              i32.const 1
                              local.get 17
                              i32.shl
                              f32.convert_i32_s
                              f32.div
                              local.set 40
                            end
                            local.get 20
                            i32.eqz
                            br_if 2 (;@10;)
                            f32.const 0x1p+0 (;=1;)
                            i32.const 1
                            local.get 20
                            i32.shl
                            f32.convert_i32_s
                            f32.div
                            local.set 41
                            br 2 (;@10;)
                          end
                          f32.const 0x1p+0 (;=1;)
                          local.set 40
                          local.get 19
                          i32.eqz
                          if  ;; label = @12
                            f32.const 0x1p+0 (;=1;)
                            local.set 41
                            br 2 (;@10;)
                          end
                          local.get 3
                          i32.const 0
                          i32.store offset=3032
                          f32.const 0x1p+0 (;=1;)
                          local.set 41
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 17
                          if  ;; label = @12
                            local.get 4
                            f32.load offset=544
                            local.set 40
                            local.get 20
                            br_if 1 (;@11;)
                            f32.const 0x1p+0 (;=1;)
                            local.set 41
                            br 2 (;@10;)
                          end
                          f32.const 0x1p+0 (;=1;)
                          local.set 40
                          f32.const 0x1p+0 (;=1;)
                          local.set 41
                          local.get 20
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 4
                        f32.load offset=548
                        local.set 41
                      end
                      local.get 3
                      i32.const 3080
                      i32.add
                      local.set 29
                      i32.const 0
                      local.get 1
                      local.get 19
                      select
                      local.set 32
                      local.get 12
                      i32.const 80
                      i32.add
                      local.set 30
                      local.get 12
                      i32.const 36
                      i32.add
                      local.set 28
                      local.get 12
                      i32.const 4
                      i32.add
                      local.get 41
                      local.get 26
                      local.get 25
                      i32.sub
                      f32.convert_i32_s
                      f32.mul
                      local.set 65
                      local.get 40
                      local.get 15
                      local.get 24
                      i32.sub
                      f32.convert_i32_s
                      f32.mul
                      local.set 66
                      local.get 3
                      i32.const 3032
                      i32.add
                      local.set 24
                      local.get 3
                      i32.const 3008
                      i32.add
                      local.set 25
                      local.get 1
                      i32.const 1
                      i32.sub
                      i32.const 1
                      i32.gt_u
                      local.set 26
                      local.get 48
                      local.set 46
                      local.get 47
                      local.set 44
                      local.get 61
                      local.set 51
                      local.get 60
                      local.set 52
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 17
                          i32.const 0
                          i32.le_s
                          if  ;; label = @12
                            f32.const 0x1p+0 (;=1;)
                            local.set 41
                            br 1 (;@11;)
                          end
                          f32.const 0x1p-1 (;=0.5;)
                          local.set 41
                          local.get 17
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            local.get 66
                            local.get 3
                            f32.load offset=3104
                            local.get 3
                            f32.load offset=3096
                            f32.sub
                            f32.div
                            local.set 41
                          end
                          local.get 17
                          i32.const 1
                          i32.sub
                          local.set 17
                        end
                        block  ;; label = @11
                          local.get 20
                          i32.const 0
                          i32.le_s
                          if  ;; label = @12
                            f32.const 0x1p+0 (;=1;)
                            local.set 40
                            br 1 (;@11;)
                          end
                          f32.const 0x1p-1 (;=0.5;)
                          local.set 40
                          local.get 20
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            local.get 65
                            local.get 3
                            f32.load offset=3108
                            local.get 3
                            f32.load offset=3100
                            f32.sub
                            f32.div
                            local.set 40
                          end
                          local.get 20
                          i32.const 1
                          i32.sub
                          local.set 20
                        end
                        local.get 41
                        f32x4.splat
                        local.get 40
                        f32x4.replace_lane 1
                        local.tee 68
                        local.get 3
                        v128.load64_zero offset=3104
                        local.tee 67
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        local.tee 71
                        local.get 3
                        v128.load64_zero offset=3096
                        local.tee 70
                        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                        f32x4.mul
                        local.get 67
                        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                        f32x4.mul
                        f32x4.add
                        local.get 68
                        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                        f32x4.eq
                        v128.bitselect
                        local.tee 67
                        f32x4.sub
                        f32x4.mul
                        local.set 69
                        block (result v128)  ;; label = @11
                          local.get 68
                          local.get 70
                          local.get 67
                          f32x4.sub
                          f32x4.mul
                          local.tee 68
                          local.get 19
                          local.get 17
                          i32.eqz
                          local.get 41
                          f32.const 0x1p+0 (;=1;)
                          f32.ne
                          i32.and
                          local.tee 9
                          local.get 20
                          i32.eqz
                          local.get 40
                          f32.const 0x1p+0 (;=1;)
                          f32.ne
                          i32.and
                          local.tee 6
                          i32.or
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          drop
                          local.get 69
                          local.get 69
                          f32x4.extract_lane 0
                          local.tee 41
                          f32.const -0x1.0624dep-10 (;=-0.001;)
                          f32.add
                          f32.ceil
                          local.tee 40
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 40
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 40
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 40
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          f32.convert_i32_s
                          local.get 41
                          local.get 9
                          select
                          f32x4.replace_lane 0
                          local.set 67
                          local.get 68
                          local.get 68
                          f32x4.extract_lane 0
                          local.tee 41
                          f32.const 0x1.0624dep-10 (;=0.001;)
                          f32.add
                          f32.floor
                          local.tee 40
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 40
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 40
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 40
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          f32.convert_i32_s
                          local.get 41
                          local.get 9
                          select
                          f32x4.replace_lane 0
                          local.set 70
                          local.get 6
                          i32.eqz
                          if  ;; label = @12
                            local.get 67
                            local.set 69
                            local.get 70
                            br 1 (;@11;)
                          end
                          local.get 67
                          local.get 69
                          f32x4.extract_lane 1
                          f32.const -0x1.0624dep-10 (;=-0.001;)
                          f32.add
                          f32.ceil
                          local.tee 40
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 40
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 40
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 40
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          f32.convert_i32_s
                          f32x4.replace_lane 1
                          local.set 69
                          local.get 70
                          local.get 68
                          f32x4.extract_lane 1
                          f32.const 0x1.0624dep-10 (;=0.001;)
                          f32.add
                          f32.floor
                          local.tee 40
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 40
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 40
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 40
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          f32.convert_i32_s
                          f32x4.replace_lane 1
                        end
                        local.set 70
                        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                        local.get 69
                        v128.const i32x4 0xba83126f 0xba83126f 0xba83126f 0xba83126f
                        f32x4.add
                        f32x4.ceil
                        f32x4.pmin
                        f32x4.pmax
                        i32x4.trunc_sat_f32x4_s
                        local.set 72
                        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                        local.get 70
                        v128.const i32x4 0x3a83126f 0x3a83126f 0x3a83126f 0x3a83126f
                        f32x4.add
                        f32x4.floor
                        f32x4.pmin
                        f32x4.pmax
                        i32x4.trunc_sat_f32x4_s
                        local.set 68
                        block (result i32)  ;; label = @11
                          local.get 0
                          if  ;; label = @12
                            local.get 68
                            local.get 72
                            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                            local.set 67
                            i32.const 1
                            br 1 (;@11;)
                          end
                          local.get 68
                          v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
                          i32x4.max_s
                          local.get 72
                          v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
                          i32x4.min_s
                          i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                          v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
                          i32x4.add
                          local.set 67
                          i32.const 0
                        end
                        local.set 6
                        local.get 3
                        local.get 67
                        v128.store offset=2960
                        local.get 3
                        i32.const 240
                        i32.add
                        local.get 23
                        local.get 3
                        i32.const 2960
                        i32.add
                        local.get 6
                        i32.const 0
                        i32.const 0
                        call $fn_1347
                        local.set 8
                        block  ;; label = @11
                          block  ;; label = @12
                            block (result f32)  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                i32.load8_u offset=2932
                                local.tee 21
                                i32.const 1
                                i32.eq
                                if  ;; label = @15
                                  local.get 3
                                  local.get 3
                                  v128.load offset=3096 align=8
                                  v128.store offset=144 align=8
                                  local.get 3
                                  local.get 70
                                  local.get 69
                                  i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                                  v128.store offset=3168 align=4
                                  local.get 3
                                  i32.const 16
                                  i32.add
                                  local.tee 15
                                  local.get 3
                                  i32.const 144
                                  i32.add
                                  local.tee 16
                                  local.get 3
                                  i32.const 3168
                                  i32.add
                                  call $via_image_filter_make_image_495
                                  local.get 3
                                  local.get 15
                                  i32.const 908636
                                  local.get 3
                                  i32.load8_u offset=56
                                  select
                                  local.tee 6
                                  v128.load offset=24 align=4
                                  v128.store offset=224 align=8
                                  local.get 3
                                  local.get 6
                                  v128.load offset=8 align=4
                                  v128.store offset=208 align=8
                                  local.get 3
                                  local.get 6
                                  i64.load align=4
                                  i64.store offset=200
                                  local.get 3
                                  local.get 3
                                  i64.load offset=232
                                  i64.store offset=48
                                  local.get 3
                                  local.get 3
                                  v128.load offset=216 align=8
                                  v128.store offset=32 align=8
                                  local.get 3
                                  local.get 3
                                  v128.load offset=200 align=8
                                  v128.store offset=16 align=8
                                  local.get 3
                                  local.get 68
                                  local.get 72
                                  i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                                  v128.store offset=144 align=4
                                  local.get 3
                                  i32.const 3000
                                  i32.add
                                  local.tee 11
                                  local.get 15
                                  local.get 16
                                  i32.const 3
                                  call $fn_1345
                                  local.set 9
                                  local.get 16
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store align=4
                                  local.get 16
                                  i32.const 0
                                  i32.store offset=48
                                  local.get 16
                                  i64.const 4647714815446351872
                                  i64.store offset=40 align=4
                                  local.get 16
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=16 align=4
                                  local.get 16
                                  i64.const 4575657221408423936
                                  i64.store offset=32 align=4
                                  local.get 3
                                  local.get 25
                                  i64.load offset=16 align=4
                                  i64.store offset=32
                                  local.get 3
                                  local.get 25
                                  v128.load align=4
                                  v128.store offset=16 align=8
                                  local.get 3
                                  i32.const 140
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  local.get 23
                                  local.get 15
                                  local.get 9
                                  call $fn_2491
                                  local.get 16
                                  local.get 6
                                  call $fn_436
                                  local.get 72
                                  i32x4.extract_lane 0
                                  local.set 9
                                  local.get 68
                                  i32x4.extract_lane 0
                                  local.set 6
                                  block  ;; label = @16
                                    local.get 3
                                    i32.load offset=140
                                    local.tee 11
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 11
                                    i32.const -1
                                    i32.atomic.rmw.add offset=4
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 11
                                    local.get 11
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 0)
                                  end
                                  local.get 16
                                  i32.const 1
                                  call $fn_519
                                  local.get 3
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=120 align=8
                                  local.get 3
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=16 align=8
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 6
                                      f32.convert_i32_s
                                      local.tee 43
                                      local.get 9
                                      f32.convert_i32_s
                                      local.tee 42
                                      f32.lt
                                      if  ;; label = @18
                                        local.get 68
                                        i32x4.extract_lane 1
                                        f32.convert_i32_s
                                        local.tee 41
                                        local.get 72
                                        i32x4.extract_lane 1
                                        f32.convert_i32_s
                                        local.tee 40
                                        f32.lt
                                        br_if 1 (;@17;)
                                      end
                                      local.get 3
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      v128.store offset=120 align=8
                                      br 1 (;@16;)
                                    end
                                    local.get 3
                                    local.get 40
                                    f32.store offset=3180
                                    local.get 3
                                    local.get 42
                                    f32.store offset=3176
                                    local.get 3
                                    local.get 41
                                    f32.store offset=3172
                                    local.get 3
                                    local.get 43
                                    f32.store offset=3168
                                    local.get 3
                                    i32.const 200
                                    i32.add
                                    local.get 3
                                    i32.const 16
                                    i32.add
                                    local.get 3
                                    i32.const 3168
                                    i32.add
                                    call $fn_2032
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 3
                                    local.get 3
                                    v128.load offset=16 align=8
                                    v128.store offset=120 align=8
                                  end
                                  local.get 8
                                  local.get 8
                                  i32.load offset=2620
                                  i32.const 1
                                  i32.add
                                  i32.store offset=2620
                                  local.get 8
                                  i32.load offset=2596
                                  local.tee 6
                                  local.get 6
                                  i32.load offset=76
                                  i32.const 1
                                  i32.add
                                  i32.store offset=76
                                  local.get 3
                                  local.get 3
                                  i64.load offset=232
                                  i64.store offset=48
                                  local.get 3
                                  local.get 3
                                  v128.load offset=216 align=8
                                  v128.store offset=32 align=8
                                  local.get 3
                                  local.get 3
                                  v128.load offset=200 align=8
                                  v128.store offset=16 align=8
                                  local.get 8
                                  local.get 3
                                  i32.const 16
                                  i32.add
                                  local.tee 6
                                  call $canvas_concat_matrix_469
                                  local.get 3
                                  local.get 3
                                  v128.load offset=120 align=8
                                  v128.store offset=16 align=8
                                  local.get 8
                                  local.get 6
                                  local.get 16
                                  call $canvas_sort_rect_and_dispatch_559
                                  local.get 8
                                  call $fn_908
                                  local.get 2
                                  i32.const 1
                                  i32.and
                                  if  ;; label = @16
                                    local.get 3
                                    i32.load offset=2972
                                    local.set 15
                                    local.get 3
                                    i32.load offset=2968
                                    local.set 11
                                    local.get 3
                                    i32.load offset=2964
                                    local.set 9
                                    local.get 3
                                    i32.load offset=2960
                                    local.set 6
                                    local.get 14
                                    i32.load offset=76
                                    local.tee 2
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 1
                                      i32.atomic.rmw.add offset=4
                                      drop
                                    end
                                    local.get 3
                                    i32.const 16
                                    i32.add
                                    local.tee 10
                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                    v128.store align=4
                                    local.get 10
                                    i32.const 0
                                    i32.store offset=48
                                    local.get 10
                                    i64.const 4647714815446351872
                                    i64.store offset=40 align=4
                                    local.get 10
                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                    v128.store offset=16 align=4
                                    local.get 10
                                    i64.const 4575657221408423936
                                    i64.store offset=32 align=4
                                    local.get 10
                                    i32.const 361712
                                    i32.const 0
                                    call $fn_686
                                    local.get 3
                                    local.get 2
                                    i32.store offset=3152
                                    local.get 10
                                    local.get 3
                                    i32.const 3152
                                    i32.add
                                    call $fn_753
                                    block  ;; label = @17
                                      local.get 3
                                      i32.load offset=3152
                                      local.tee 2
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 2
                                      i32.const -1
                                      i32.atomic.rmw.add offset=4
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 2
                                      local.get 2
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 0)
                                    end
                                    local.get 10
                                    i32.const 1
                                    call $fn_519
                                    local.get 3
                                    local.get 9
                                    i32.const 1
                                    i32.add
                                    f32.convert_i32_s
                                    local.tee 43
                                    f32.store offset=3180
                                    local.get 3
                                    local.get 11
                                    f32.convert_i32_s
                                    local.tee 42
                                    f32.store offset=3176
                                    local.get 3
                                    local.get 9
                                    f32.convert_i32_s
                                    f32.store offset=3172
                                    local.get 3
                                    local.get 6
                                    f32.convert_i32_s
                                    local.tee 41
                                    f32.store offset=3168
                                    local.get 8
                                    local.get 3
                                    i32.const 3168
                                    i32.add
                                    local.tee 2
                                    local.get 10
                                    call $canvas_sort_rect_and_dispatch_559
                                    local.get 3
                                    local.get 15
                                    f32.convert_i32_s
                                    f32.store offset=3180
                                    local.get 3
                                    local.get 42
                                    f32.store offset=3176
                                    local.get 3
                                    local.get 15
                                    i32.const 1
                                    i32.sub
                                    f32.convert_i32_s
                                    local.tee 40
                                    f32.store offset=3172
                                    local.get 3
                                    local.get 41
                                    f32.store offset=3168
                                    local.get 8
                                    local.get 2
                                    local.get 10
                                    call $canvas_sort_rect_and_dispatch_559
                                    local.get 3
                                    local.get 40
                                    f32.store offset=3180
                                    local.get 3
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    f32.convert_i32_s
                                    f32.store offset=3176
                                    local.get 3
                                    local.get 43
                                    f32.store offset=3172
                                    local.get 3
                                    local.get 41
                                    f32.store offset=3168
                                    local.get 8
                                    local.get 2
                                    local.get 10
                                    call $canvas_sort_rect_and_dispatch_559
                                    local.get 3
                                    local.get 40
                                    f32.store offset=3180
                                    local.get 3
                                    local.get 42
                                    f32.store offset=3176
                                    local.get 3
                                    local.get 43
                                    f32.store offset=3172
                                    local.get 3
                                    local.get 11
                                    i32.const 1
                                    i32.sub
                                    f32.convert_i32_s
                                    f32.store offset=3168
                                    local.get 8
                                    local.get 2
                                    local.get 10
                                    call $canvas_sort_rect_and_dispatch_559
                                    local.get 10
                                    call $fn_249
                                    drop
                                    br 4 (;@12;)
                                  end
                                  local.get 0
                                  br_if 3 (;@12;)
                                  local.get 3
                                  v128.load offset=2960
                                  local.get 3
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=16 align=8
                                  f32x4.convert_i32x4_s
                                  local.tee 67
                                  v128.const i32x4 0x3f800000 0x3f800000 0xbf800000 0xbf800000
                                  f32x4.add
                                  local.tee 68
                                  f32x4.extract_lane 3
                                  local.set 42
                                  local.get 68
                                  f32x4.extract_lane 1
                                  local.set 41
                                  f32.const 0x0p+0 (;=0;)
                                  local.set 62
                                  local.get 68
                                  f32x4.extract_lane 0
                                  local.tee 40
                                  local.get 68
                                  f32x4.extract_lane 2
                                  local.tee 49
                                  f32.lt
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 41
                                  local.get 42
                                  f32.lt
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 3
                                  local.get 68
                                  v128.store offset=3168
                                  f32.const 0x0p+0 (;=0;)
                                  local.set 53
                                  f32.const 0x0p+0 (;=0;)
                                  local.set 54
                                  f32.const 0x0p+0 (;=0;)
                                  local.get 3
                                  i32.const 200
                                  i32.add
                                  local.get 3
                                  i32.const 16
                                  i32.add
                                  local.get 3
                                  i32.const 3168
                                  i32.add
                                  call $fn_2032
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  drop
                                  local.get 3
                                  f32.load offset=28
                                  local.set 62
                                  local.get 3
                                  f32.load offset=20
                                  local.set 53
                                  local.get 3
                                  f32.load offset=16
                                  local.set 54
                                  local.get 3
                                  f32.load offset=24
                                  br 2 (;@13;)
                                end
                                local.get 12
                                i64.const 0
                                i64.store align=4
                                local.get 12
                                i32.const 362388
                                v128.load align=4
                                v128.store offset=8 align=4
                                local.get 12
                                i32.const 362404
                                i64.load align=4
                                i64.store offset=24 align=4
                                local.get 12
                                i32.const 3
                                i32.store offset=32
                                local.get 3
                                i64.const 69784829952
                                i64.store offset=48
                                local.get 3
                                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                v128.store offset=32
                                local.get 3
                                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                v128.store offset=16
                                local.get 3
                                i32.const 16
                                i32.add
                                f32.const 0x0p+0 (;=0;)
                                f32.const 0x0p+0 (;=0;)
                                call $fn_292
                                local.get 28
                                local.get 3
                                i64.load offset=48
                                i64.store offset=32 align=4
                                local.get 28
                                local.get 3
                                v128.load offset=32
                                v128.store offset=16 align=4
                                local.get 28
                                local.get 3
                                v128.load offset=16
                                v128.store align=4
                                i32.const 0
                                local.set 10
                                local.get 12
                                i32.const 0
                                i32.store offset=76
                                i32.const 0
                                local.set 6
                                local.get 12
                                i32.load
                                local.tee 9
                                if  ;; label = @15
                                  local.get 9
                                  i32.load offset=20
                                  local.get 9
                                  i32.load offset=12
                                  i32.sub
                                  local.set 10
                                  local.get 9
                                  i32.load offset=16
                                  local.get 9
                                  i32.load offset=8
                                  i32.sub
                                  local.set 6
                                end
                                local.get 3
                                local.get 10
                                i32.store offset=28
                                local.get 3
                                local.get 6
                                i32.store offset=24
                                local.get 3
                                i64.const 0
                                i64.store offset=16 align=4
                                local.get 30
                                local.get 3
                                i32.const 16
                                i32.add
                                local.get 28
                                call $fn_415
                                br 3 (;@11;)
                              end
                              f32.const 0x0p+0 (;=0;)
                              local.set 53
                              f32.const 0x0p+0 (;=0;)
                              local.set 54
                              f32.const 0x0p+0 (;=0;)
                            end
                            local.set 64
                            local.get 67
                            f32x4.extract_lane 3
                            local.set 45
                            local.get 67
                            f32x4.extract_lane 2
                            local.set 43
                            local.get 67
                            f32x4.extract_lane 1
                            local.set 55
                            local.get 67
                            f32x4.extract_lane 0
                            local.set 56
                            block (result f32)  ;; label = @13
                              block  ;; label = @14
                                local.get 26
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=16
                                  block  ;; label = @16
                                    local.get 68
                                    v128.const i32x4 0x3f000000 0x3f000000 0xbf000000 0xbf000000
                                    f32x4.add
                                    local.tee 67
                                    f32x4.extract_lane 0
                                    local.get 67
                                    f32x4.extract_lane 2
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 67
                                    f32x4.extract_lane 1
                                    local.get 67
                                    f32x4.extract_lane 3
                                    f32.lt
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 3
                                    local.get 67
                                    v128.store offset=3168
                                    local.get 3
                                    i32.const 200
                                    i32.add
                                    local.get 3
                                    i32.const 16
                                    i32.add
                                    local.get 3
                                    i32.const 3168
                                    i32.add
                                    call $fn_2032
                                    local.set 2
                                    local.get 3
                                    v128.load offset=16
                                    local.get 67
                                    local.get 2
                                    select
                                    local.set 71
                                  end
                                  local.get 71
                                  f32x4.extract_lane 3
                                  f32.const 0x1p-1 (;=0.5;)
                                  f32.add
                                  local.set 52
                                  local.get 71
                                  f32x4.extract_lane 2
                                  f32.const 0x1p-1 (;=0.5;)
                                  f32.add
                                  local.set 51
                                  local.get 71
                                  f32x4.extract_lane 1
                                  f32.const -0x1p-1 (;=-0.5;)
                                  f32.add
                                  local.set 44
                                  local.get 71
                                  f32x4.extract_lane 0
                                  f32.const -0x1p-1 (;=-0.5;)
                                  f32.add
                                  local.set 46
                                  local.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 1 (;@14;)
                                end
                                local.get 40
                                local.set 57
                                local.get 42
                                local.set 50
                                local.get 41
                                local.set 58
                                local.get 49
                                br 1 (;@13;)
                              end
                              local.get 41
                              f32.const -0x1p+0 (;=-1;)
                              f32.add
                              local.set 50
                              local.get 42
                              f32.const 0x1p+0 (;=1;)
                              f32.add
                              local.set 58
                              local.get 49
                              f32.const 0x1p+0 (;=1;)
                              f32.add
                              local.set 57
                              local.get 49
                              local.set 56
                              local.get 40
                              local.set 43
                              local.get 41
                              local.set 45
                              local.get 42
                              local.set 55
                              local.get 40
                              f32.const -0x1p+0 (;=-1;)
                              f32.add
                            end
                            local.set 59
                            local.get 3
                            local.get 62
                            f32.store offset=3164
                            local.get 3
                            local.get 53
                            f32.store offset=3156
                            local.get 3
                            local.get 46
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            local.tee 46
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            f32.store offset=3160
                            local.get 3
                            local.get 46
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            local.tee 63
                            f32.store offset=3152
                            local.get 3
                            local.get 42
                            f32.store offset=3148
                            local.get 3
                            local.get 57
                            f32.store offset=3144
                            local.get 3
                            local.get 41
                            f32.store offset=3140
                            local.get 3
                            local.get 56
                            f32.store offset=3136
                            local.get 8
                            local.get 8
                            i32.load offset=2620
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 8
                            i32.load offset=2596
                            local.tee 2
                            local.get 2
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 3
                            i32.const 16
                            i32.add
                            local.tee 18
                            local.get 3
                            i32.const 3152
                            i32.add
                            local.tee 10
                            local.get 3
                            i32.const 3136
                            i32.add
                            local.tee 15
                            call $via_image_filter_make_image_495
                            local.get 3
                            i32.const 3176
                            i32.add
                            local.tee 11
                            local.get 18
                            i32.const 908636
                            local.get 3
                            i32.load8_u offset=56
                            select
                            local.tee 2
                            v128.load offset=8 align=4
                            v128.store align=8
                            local.get 3
                            i32.const 3192
                            i32.add
                            local.tee 9
                            local.get 2
                            v128.load offset=24 align=4
                            v128.store align=8
                            local.get 3
                            local.get 2
                            i64.load align=4
                            i64.store offset=3168
                            local.get 8
                            local.get 3
                            i32.const 3168
                            i32.add
                            local.tee 6
                            call $canvas_concat_matrix_469
                            local.get 8
                            local.get 10
                            local.get 16
                            call $canvas_sort_rect_and_dispatch_559
                            local.get 8
                            call $fn_908
                            local.get 3
                            local.get 62
                            f32.store offset=3164
                            local.get 3
                            local.get 51
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            local.tee 46
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            f32.store offset=3160
                            local.get 3
                            local.get 53
                            f32.store offset=3156
                            local.get 3
                            local.get 46
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            f32.store offset=3152
                            local.get 3
                            local.get 42
                            f32.store offset=3148
                            local.get 3
                            local.get 43
                            f32.store offset=3144
                            local.get 3
                            local.get 41
                            f32.store offset=3140
                            local.get 3
                            local.get 59
                            f32.store offset=3136
                            local.get 8
                            local.get 8
                            i32.load offset=2620
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 8
                            i32.load offset=2596
                            local.tee 2
                            local.get 2
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 18
                            local.get 10
                            local.get 15
                            call $via_image_filter_make_image_495
                            local.get 11
                            local.get 18
                            i32.const 908636
                            local.get 3
                            i32.load8_u offset=56
                            select
                            local.tee 2
                            v128.load offset=8 align=4
                            v128.store align=8
                            local.get 9
                            local.get 2
                            v128.load offset=24 align=4
                            v128.store align=8
                            local.get 3
                            local.get 2
                            i64.load align=4
                            i64.store offset=3168
                            local.get 8
                            local.get 6
                            call $canvas_concat_matrix_469
                            local.get 8
                            local.get 10
                            local.get 16
                            call $canvas_sort_rect_and_dispatch_559
                            local.get 8
                            call $fn_908
                            local.get 3
                            local.get 44
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            local.tee 41
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            f32.store offset=3164
                            local.get 3
                            local.get 64
                            f32.store offset=3160
                            local.get 3
                            local.get 41
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            local.tee 42
                            f32.store offset=3156
                            local.get 3
                            local.get 54
                            f32.store offset=3152
                            local.get 3
                            local.get 58
                            f32.store offset=3148
                            local.get 3
                            local.get 49
                            f32.store offset=3144
                            local.get 3
                            local.get 55
                            f32.store offset=3140
                            local.get 3
                            local.get 40
                            f32.store offset=3136
                            local.get 8
                            local.get 8
                            i32.load offset=2620
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 8
                            i32.load offset=2596
                            local.tee 2
                            local.get 2
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 18
                            local.get 10
                            local.get 15
                            call $via_image_filter_make_image_495
                            local.get 11
                            local.get 18
                            i32.const 908636
                            local.get 3
                            i32.load8_u offset=56
                            select
                            local.tee 2
                            v128.load offset=8 align=4
                            v128.store align=8
                            local.get 9
                            local.get 2
                            v128.load offset=24 align=4
                            v128.store align=8
                            local.get 3
                            local.get 2
                            i64.load align=4
                            i64.store offset=3168
                            local.get 8
                            local.get 6
                            call $canvas_concat_matrix_469
                            local.get 8
                            local.get 10
                            local.get 16
                            call $canvas_sort_rect_and_dispatch_559
                            local.get 8
                            call $fn_908
                            local.get 3
                            local.get 52
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            local.tee 41
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            f32.store offset=3164
                            local.get 3
                            local.get 64
                            f32.store offset=3160
                            local.get 3
                            local.get 41
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            f32.store offset=3156
                            local.get 3
                            local.get 54
                            f32.store offset=3152
                            local.get 3
                            local.get 45
                            f32.store offset=3148
                            local.get 3
                            local.get 49
                            f32.store offset=3144
                            local.get 3
                            local.get 50
                            f32.store offset=3140
                            local.get 3
                            local.get 40
                            f32.store offset=3136
                            local.get 8
                            local.get 8
                            i32.load offset=2620
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 8
                            i32.load offset=2596
                            local.tee 2
                            local.get 2
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 18
                            local.get 10
                            local.get 15
                            call $via_image_filter_make_image_495
                            local.get 11
                            local.get 18
                            i32.const 908636
                            local.get 3
                            i32.load8_u offset=56
                            select
                            local.tee 2
                            v128.load offset=8 align=4
                            v128.store align=8
                            local.get 9
                            local.get 2
                            v128.load offset=24 align=4
                            v128.store align=8
                            local.get 3
                            local.get 2
                            i64.load align=4
                            i64.store offset=3168
                            local.get 8
                            local.get 6
                            call $canvas_concat_matrix_469
                            local.get 8
                            local.get 10
                            local.get 16
                            call $canvas_sort_rect_and_dispatch_559
                            local.get 8
                            call $fn_908
                            local.get 3
                            local.get 42
                            f32.const 0x1p+0 (;=1;)
                            f32.add
                            local.tee 40
                            f32.store offset=3164
                            local.get 3
                            local.get 63
                            f32.const 0x1p+0 (;=1;)
                            f32.add
                            local.tee 43
                            f32.store offset=3160
                            local.get 3
                            local.get 42
                            f32.store offset=3156
                            local.get 3
                            local.get 63
                            f32.store offset=3152
                            local.get 3
                            local.get 58
                            f32.store offset=3148
                            local.get 3
                            local.get 57
                            f32.store offset=3144
                            local.get 3
                            local.get 55
                            f32.store offset=3140
                            local.get 3
                            local.get 56
                            f32.store offset=3136
                            local.get 8
                            local.get 8
                            i32.load offset=2620
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 8
                            i32.load offset=2596
                            local.tee 2
                            local.get 2
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 18
                            local.get 10
                            local.get 15
                            call $via_image_filter_make_image_495
                            local.get 11
                            local.get 18
                            i32.const 908636
                            local.get 3
                            i32.load8_u offset=56
                            select
                            local.tee 2
                            v128.load offset=8 align=4
                            v128.store align=8
                            local.get 9
                            local.get 2
                            v128.load offset=24 align=4
                            v128.store align=8
                            local.get 3
                            local.get 2
                            i64.load align=4
                            i64.store offset=3168
                            local.get 8
                            local.get 6
                            call $canvas_concat_matrix_469
                            local.get 8
                            local.get 10
                            local.get 16
                            call $canvas_sort_rect_and_dispatch_559
                            local.get 8
                            call $fn_908
                            local.get 3
                            local.get 40
                            f32.store offset=3164
                            local.get 3
                            local.get 51
                            f32.const -0x1p+0 (;=-1;)
                            f32.add
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            local.tee 44
                            f32.const 0x1p+0 (;=1;)
                            f32.add
                            local.tee 40
                            f32.store offset=3160
                            local.get 3
                            local.get 42
                            f32.store offset=3156
                            local.get 3
                            local.get 44
                            f32.store offset=3152
                            local.get 3
                            local.get 58
                            f32.store offset=3148
                            local.get 3
                            local.get 59
                            f32.const 0x1p+0 (;=1;)
                            f32.add
                            local.tee 42
                            f32.store offset=3144
                            local.get 3
                            local.get 55
                            f32.store offset=3140
                            local.get 3
                            local.get 59
                            f32.store offset=3136
                            local.get 8
                            local.get 8
                            i32.load offset=2620
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 8
                            i32.load offset=2596
                            local.tee 2
                            local.get 2
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 18
                            local.get 10
                            local.get 15
                            call $via_image_filter_make_image_495
                            local.get 11
                            local.get 18
                            i32.const 908636
                            local.get 3
                            i32.load8_u offset=56
                            select
                            local.tee 2
                            v128.load offset=8 align=4
                            v128.store align=8
                            local.get 9
                            local.get 2
                            v128.load offset=24 align=4
                            v128.store align=8
                            local.get 3
                            local.get 2
                            i64.load align=4
                            i64.store offset=3168
                            local.get 8
                            local.get 6
                            call $canvas_concat_matrix_469
                            local.get 8
                            local.get 10
                            local.get 16
                            call $canvas_sort_rect_and_dispatch_559
                            local.get 8
                            call $fn_908
                            local.get 3
                            local.get 52
                            f32.const -0x1p+0 (;=-1;)
                            f32.add
                            f32.const 0x1p-1 (;=0.5;)
                            f32.add
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            local.tee 45
                            f32.const 0x1p+0 (;=1;)
                            f32.add
                            local.tee 41
                            f32.store offset=3164
                            local.get 3
                            local.get 40
                            f32.store offset=3160
                            local.get 3
                            local.get 45
                            f32.store offset=3156
                            local.get 3
                            local.get 44
                            f32.store offset=3152
                            local.get 3
                            local.get 50
                            f32.const 0x1p+0 (;=1;)
                            f32.add
                            local.tee 40
                            f32.store offset=3148
                            local.get 3
                            local.get 42
                            f32.store offset=3144
                            local.get 3
                            local.get 50
                            f32.store offset=3140
                            local.get 3
                            local.get 59
                            f32.store offset=3136
                            local.get 8
                            local.get 8
                            i32.load offset=2620
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 8
                            i32.load offset=2596
                            local.tee 2
                            local.get 2
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 18
                            local.get 10
                            local.get 15
                            call $via_image_filter_make_image_495
                            local.get 11
                            local.get 18
                            i32.const 908636
                            local.get 3
                            i32.load8_u offset=56
                            select
                            local.tee 2
                            v128.load offset=8 align=4
                            v128.store align=8
                            local.get 9
                            local.get 2
                            v128.load offset=24 align=4
                            v128.store align=8
                            local.get 3
                            local.get 2
                            i64.load align=4
                            i64.store offset=3168
                            local.get 8
                            local.get 6
                            call $canvas_concat_matrix_469
                            local.get 8
                            local.get 10
                            local.get 16
                            call $canvas_sort_rect_and_dispatch_559
                            local.get 8
                            call $fn_908
                            local.get 3
                            local.get 41
                            f32.store offset=3164
                            local.get 3
                            local.get 43
                            f32.store offset=3160
                            local.get 3
                            local.get 45
                            f32.store offset=3156
                            local.get 3
                            local.get 63
                            f32.store offset=3152
                            local.get 3
                            local.get 40
                            f32.store offset=3148
                            local.get 3
                            local.get 57
                            f32.store offset=3144
                            local.get 3
                            local.get 50
                            f32.store offset=3140
                            local.get 3
                            local.get 56
                            f32.store offset=3136
                            local.get 8
                            local.get 8
                            i32.load offset=2620
                            i32.const 1
                            i32.add
                            i32.store offset=2620
                            local.get 8
                            i32.load offset=2596
                            local.tee 2
                            local.get 2
                            i32.load offset=76
                            i32.const 1
                            i32.add
                            i32.store offset=76
                            local.get 18
                            local.get 10
                            local.get 15
                            call $via_image_filter_make_image_495
                            local.get 11
                            local.get 18
                            i32.const 908636
                            local.get 3
                            i32.load8_u offset=56
                            select
                            local.tee 2
                            v128.load offset=8 align=4
                            v128.store align=8
                            local.get 9
                            local.get 2
                            v128.load offset=24 align=4
                            v128.store align=8
                            local.get 3
                            local.get 2
                            i64.load align=4
                            i64.store offset=3168
                            local.get 8
                            local.get 6
                            call $canvas_concat_matrix_469
                            local.get 8
                            local.get 10
                            local.get 16
                            call $canvas_sort_rect_and_dispatch_559
                            local.get 8
                            call $fn_908
                          end
                          local.get 16
                          call $fn_249
                          drop
                          local.get 3
                          i32.const 16
                          i32.add
                          local.get 8
                          call $fn_1346
                          local.get 3
                          i32.load offset=16
                          local.set 2
                          local.get 3
                          i32.const 0
                          i32.store offset=16
                          local.get 3
                          i32.load offset=3000
                          local.set 6
                          local.get 3
                          local.get 2
                          i32.store offset=3000
                          block  ;; label = @12
                            local.get 6
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 6
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 6
                            local.get 6
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 3
                          local.get 3
                          i32.load offset=20
                          i32.store offset=3004
                          local.get 25
                          local.get 3
                          i64.load offset=40 align=4
                          i64.store offset=16 align=4
                          local.get 25
                          local.get 3
                          v128.load offset=24 align=4
                          v128.store align=4
                          local.get 24
                          local.get 3
                          i32.load offset=88
                          i32.store offset=40
                          local.get 24
                          local.get 3
                          i64.load offset=80 align=4
                          i64.store offset=32 align=4
                          local.get 24
                          local.get 3
                          v128.load offset=64 align=4
                          v128.store offset=16 align=4
                          local.get 24
                          local.get 3
                          v128.load offset=48 align=4
                          v128.store align=4
                          local.get 3
                          i32.load offset=92
                          local.set 2
                          local.get 3
                          i32.const 0
                          i32.store offset=92
                          local.get 3
                          i32.load offset=3076
                          local.set 6
                          local.get 3
                          local.get 2
                          i32.store offset=3076
                          block  ;; label = @12
                            local.get 6
                            i32.eqz
                            if  ;; label = @13
                              local.get 29
                              local.get 3
                              v128.load offset=96 align=4
                              v128.store align=4
                              br 1 (;@12;)
                            end
                            local.get 6
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.eq
                            if  ;; label = @13
                              local.get 6
                              local.get 6
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 3
                            i32.load offset=92
                            local.set 2
                            local.get 29
                            local.get 3
                            v128.load offset=96 align=4
                            v128.store align=4
                            local.get 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 2
                            local.get 2
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 69
                          f32x4.extract_lane 1
                          local.set 43
                          local.get 69
                          f32x4.extract_lane 0
                          local.set 42
                          local.get 70
                          f32x4.extract_lane 1
                          local.set 41
                          local.get 70
                          f32x4.extract_lane 0
                          local.set 40
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=16
                            local.tee 2
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 2
                            local.get 2
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 3
                          local.get 32
                          i32.store offset=3032
                          local.get 3
                          local.get 43
                          f32.store offset=3108
                          local.get 3
                          local.get 42
                          f32.store offset=3104
                          local.get 3
                          local.get 41
                          f32.store offset=3100
                          local.get 3
                          local.get 40
                          f32.store offset=3096
                          local.get 3
                          i32.load offset=2972
                          f32.convert_i32_s
                          local.set 52
                          local.get 3
                          i32.load offset=2968
                          f32.convert_i32_s
                          local.set 51
                          local.get 3
                          i32.load offset=2964
                          f32.convert_i32_s
                          local.set 44
                          local.get 3
                          i32.load offset=2960
                          f32.convert_i32_s
                          local.set 46
                          i32.const 0
                          local.set 2
                        end
                        local.get 3
                        i32.load8_u offset=2932
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 8
                          call $fn_542
                          drop
                        end
                        local.get 21
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 17
                        i32.const 0
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 20
                        i32.const 0
                        i32.gt_s
                        br_if 0 (;@10;)
                      end
                      local.get 19
                      if  ;; label = @10
                        global.get 0
                        i32.const 32
                        i32.sub
                        local.tee 6
                        global.set 0
                        local.get 6
                        local.get 3
                        i32.const 3000
                        i32.add
                        local.tee 2
                        i64.load offset=88 align=4
                        local.tee 34
                        i64.store offset=24
                        local.get 2
                        i64.load offset=80 align=4
                        local.set 35
                        local.get 6
                        i64.const -2147483647
                        i64.const 2147483647
                        local.get 34
                        i64.extend32_s
                        i64.const 1
                        i64.sub
                        local.tee 34
                        local.get 34
                        i64.const 2147483647
                        i64.ge_s
                        select
                        local.tee 34
                        local.get 34
                        i64.const -2147483647
                        i64.le_s
                        select
                        i64.store32 offset=24
                        local.get 6
                        local.get 35
                        i64.store offset=16
                        local.get 6
                        i64.const -2147483647
                        i64.const 2147483647
                        local.get 35
                        i64.extend32_s
                        i64.const 1
                        i64.add
                        local.tee 34
                        local.get 34
                        i64.const 2147483647
                        i64.ge_s
                        select
                        local.tee 34
                        local.get 34
                        i64.const -2147483647
                        i64.le_s
                        select
                        i64.store32 offset=16
                        local.get 6
                        i64.const -2147483647
                        i64.const 2147483647
                        local.get 6
                        i64.load32_s offset=20
                        i64.const 1
                        i64.add
                        local.tee 34
                        local.get 34
                        i64.const 2147483647
                        i64.ge_s
                        select
                        local.tee 34
                        local.get 34
                        i64.const -2147483647
                        i64.le_s
                        select
                        i64.store32 offset=20
                        local.get 6
                        i64.const -2147483647
                        i64.const 2147483647
                        local.get 6
                        i64.load32_s offset=28
                        i64.const 1
                        i64.sub
                        local.tee 34
                        local.get 34
                        i64.const 2147483647
                        i64.ge_s
                        select
                        local.tee 34
                        local.get 34
                        i64.const -2147483647
                        i64.le_s
                        select
                        i64.store32 offset=28
                        local.get 6
                        local.get 2
                        i64.load offset=80 align=4
                        i64.store offset=8
                        local.get 3
                        i32.const 240
                        i32.add
                        local.tee 0
                        local.get 2
                        local.get 6
                        i32.const 8
                        i32.add
                        local.get 6
                        i32.const 16
                        i32.add
                        i32.const 0
                        call $fn_1741
                        local.get 6
                        i32.const 32
                        i32.add
                        global.set 0
                        local.get 2
                        local.get 0
                        call $fn_1732
                        local.get 0
                        call $fn_1025
                      end
                      local.get 3
                      local.get 1
                      i32.store offset=3032
                      local.get 3
                      local.get 60
                      f32.store offset=28
                      local.get 3
                      local.get 61
                      f32.store offset=24
                      local.get 3
                      local.get 47
                      f32.store offset=20
                      local.get 3
                      local.get 48
                      f32.store offset=16
                      global.get 0
                      i32.const 80
                      i32.sub
                      local.tee 2
                      global.set 0
                      local.get 2
                      local.get 3
                      i32.const 3096
                      i32.add
                      v128.load align=4
                      v128.store offset=16 align=8
                      local.get 2
                      local.get 3
                      v128.load offset=16 align=4
                      v128.store align=8
                      local.get 2
                      i32.const 36
                      i32.add
                      local.tee 0
                      local.get 2
                      i32.const 16
                      i32.add
                      local.get 2
                      call $via_image_filter_make_image_495
                      local.get 3
                      i32.const 240
                      i32.add
                      local.tee 1
                      local.get 0
                      i32.const 908636
                      local.get 2
                      i32.load8_u offset=76
                      select
                      local.tee 0
                      v128.load align=4
                      v128.store align=4
                      local.get 1
                      local.get 0
                      i64.load offset=32 align=4
                      i64.store offset=32 align=4
                      local.get 1
                      local.get 0
                      v128.load offset=16 align=4
                      v128.store offset=16 align=4
                      local.get 2
                      i32.const 80
                      i32.add
                      global.set 0
                      global.get 0
                      i32.const 48
                      i32.sub
                      local.tee 2
                      global.set 0
                      local.get 2
                      i64.const 69784829952
                      i64.store offset=32
                      local.get 2
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=16
                      local.get 2
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store
                      local.get 2
                      local.get 1
                      local.get 3
                      i32.const 3036
                      i32.add
                      local.tee 0
                      call $fn_406
                      local.get 0
                      local.get 2
                      i64.load offset=32
                      i64.store offset=32 align=4
                      local.get 0
                      local.get 2
                      v128.load offset=16
                      v128.store offset=16 align=4
                      local.get 0
                      local.get 2
                      v128.load
                      v128.store align=4
                      local.get 2
                      i32.const 48
                      i32.add
                      global.set 0
                      local.get 29
                      local.get 3
                      v128.load offset=3120 align=8
                      v128.store align=4
                      local.get 3
                      i32.load offset=3000
                      local.set 0
                      local.get 3
                      i32.const 0
                      i32.store offset=3000
                      local.get 12
                      local.get 0
                      i32.store
                      local.get 31
                      i32.const 72
                      memory.copy
                      local.get 3
                      i32.load offset=3076
                      local.set 0
                      local.get 3
                      i32.const 0
                      i32.store offset=3076
                      local.get 12
                      local.get 0
                      i32.store offset=76
                      local.get 30
                      local.get 3
                      v128.load offset=3120 align=8
                      v128.store align=4
                    end
                    local.get 3
                    i32.const 3000
                    i32.add
                    call $fn_1025
                  end
                  local.get 3
                  i32.const 3216
                  i32.add
                  global.set 0
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=372
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    call $free
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=352
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=276
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=64
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 4
                  i32.load offset=392
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i64.const 0
                    i64.store align=4
                    local.get 7
                    i32.const 3
                    i32.store offset=32
                    local.get 7
                    i32.const 362388
                    i64.load align=4
                    i64.store offset=8 align=4
                    local.get 7
                    i32.const 362396
                    v128.load align=4
                    v128.store offset=16 align=4
                    local.get 4
                    i64.const 69784829952
                    i64.store offset=96
                    local.get 4
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    v128.store offset=80
                    local.get 4
                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                    v128.store offset=64
                    local.get 4
                    i32.const -64
                    i32.sub
                    f32.const 0x0p+0 (;=0;)
                    f32.const 0x0p+0 (;=0;)
                    call $fn_292
                    local.get 7
                    local.get 4
                    i64.load offset=96
                    i64.store offset=68 align=4
                    local.get 7
                    local.get 4
                    v128.load offset=80
                    v128.store offset=52 align=4
                    local.get 7
                    local.get 4
                    v128.load offset=64
                    v128.store offset=36 align=4
                    local.get 7
                    i32.const 0
                    i32.store offset=76
                    i32.const 0
                    local.set 1
                    local.get 4
                    local.get 7
                    i32.load
                    local.tee 0
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.get 0
                      i32.load offset=8
                      i32.sub
                      local.set 1
                      local.get 0
                      i32.load offset=20
                      local.get 0
                      i32.load offset=12
                      i32.sub
                    else
                      i32.const 0
                    end
                    i32.store offset=76
                    local.get 4
                    local.get 1
                    i32.store offset=72
                    local.get 4
                    i64.const 0
                    i64.store offset=64 align=4
                    local.get 7
                    i32.const 80
                    i32.add
                    local.get 4
                    i32.const -64
                    i32.sub
                    local.get 7
                    i32.const 36
                    i32.add
                    call $fn_415
                    br 4 (;@4;)
                  end
                  local.get 27
                  f32.load
                  local.set 43
                  local.get 4
                  f32.load offset=444
                  local.set 42
                  local.get 4
                  f32.load offset=428
                  local.set 40
                  local.get 13
                  local.get 13
                  i32.load
                  i32.load offset=8
                  call_indirect (type 24)
                  local.set 44
                  local.get 27
                  f32.load offset=4
                  local.set 41
                  local.get 13
                  local.get 13
                  i32.load
                  i32.load offset=8
                  call_indirect (type 24)
                  local.set 45
                  local.get 4
                  i32.load offset=392
                  local.tee 1
                  i32.load offset=8
                  local.set 9
                  local.get 1
                  i32.load offset=16
                  local.get 1
                  i32.load offset=12
                  local.set 2
                  local.get 1
                  i32.load offset=20
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=48 align=8
                  local.get 44
                  local.get 43
                  f32.const 0x1p+0 (;=1;)
                  local.get 40
                  f32.div
                  f32.mul
                  local.tee 40
                  local.get 40
                  local.get 44
                  f32.gt
                  select
                  local.set 43
                  local.get 45
                  local.get 41
                  f32.const 0x1p+0 (;=1;)
                  local.get 42
                  f32.div
                  f32.mul
                  local.tee 40
                  local.get 40
                  local.get 45
                  f32.gt
                  select
                  local.set 41
                  local.get 2
                  i32.sub
                  local.set 11
                  local.get 9
                  i32.sub
                  local.set 2
                  local.get 4
                  i32.const 428
                  i32.add
                  local.set 21
                  local.get 4
                  i32.load offset=424
                  i32.const 1
                  i32.sub
                  i32.const 1
                  i32.le_u
                  if  ;; label = @8
                    local.get 4
                    local.get 11
                    i32.store offset=60
                    local.get 4
                    local.get 2
                    i32.store offset=56
                    br 2 (;@6;)
                  end
                  local.get 21
                  local.get 4
                  i32.const 488
                  i32.add
                  local.get 4
                  i32.const 48
                  i32.add
                  call $fn_2031
                  drop
                  local.get 4
                  local.get 4
                  v128.load offset=48 align=8
                  v128.store offset=512 align=8
                  local.get 4
                  i32.const 0
                  local.get 41
                  f32.const 0x1.8p+1 (;=3;)
                  f32.mul
                  f32.const -0x1.0624dep-10 (;=-0.001;)
                  f32.add
                  f32.ceil
                  local.tee 40
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 40
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 40
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 40
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  i32.sub
                  local.tee 0
                  i32.store offset=36
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 11
                  i64.extend_i32_s
                  local.get 0
                  i64.extend_i32_s
                  i64.sub
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=44
                  local.get 4
                  i32.const 0
                  local.get 43
                  f32.const 0x1.8p+1 (;=3;)
                  f32.mul
                  f32.const -0x1.0624dep-10 (;=-0.001;)
                  f32.add
                  f32.ceil
                  local.tee 40
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 40
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 40
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 40
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  i32.sub
                  local.tee 0
                  i32.store offset=32
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 2
                  i64.extend_i32_s
                  local.get 0
                  i64.extend_i32_s
                  i64.sub
                  local.tee 34
                  local.get 34
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 34
                  local.get 34
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=40
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=424
                      local.tee 1
                      br_table 0 (;@9;) 1 (;@8;) 1 (;@8;) 0 (;@9;) 1 (;@8;)
                    end
                    local.get 4
                    i32.const 32
                    i32.add
                    local.tee 0
                    local.get 0
                    local.get 4
                    i32.const 512
                    i32.add
                    call $fn_248
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 3
                    i32.eq
                    if  ;; label = @9
                      local.get 4
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=32 align=8
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 4
                    v128.load offset=32 align=8
                    v128.store offset=64 align=8
                    local.get 4
                    local.get 4
                    v128.load offset=512 align=8
                    v128.store offset=544 align=8
                    local.get 4
                    i32.const 528
                    i32.add
                    local.get 4
                    i32.const -64
                    i32.sub
                    local.get 4
                    i32.const 544
                    i32.add
                    call $fn_1934
                    local.get 4
                    local.get 4
                    v128.load offset=528 align=8
                    v128.store offset=32 align=8
                  end
                  local.get 4
                  local.get 4
                  i64.load offset=40
                  local.tee 35
                  i64.store offset=56
                  local.get 4
                  local.get 4
                  i64.load offset=32
                  local.tee 34
                  i64.store offset=48
                  block  ;; label = @8
                    local.get 35
                    i32.wrap_i64
                    local.tee 6
                    local.get 34
                    i32.wrap_i64
                    local.tee 2
                    i32.gt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=60
                      local.tee 1
                      local.get 4
                      i32.load offset=52
                      local.tee 0
                      i32.gt_s
                      br_if 1 (;@8;)
                    end
                    local.get 7
                    call $fn_2475
                    drop
                    br 4 (;@4;)
                  end
                  local.get 4
                  i32.const 2147483646
                  local.get 1
                  local.get 1
                  i32.const 2147483646
                  i32.ge_s
                  select
                  i32.const 1
                  i32.add
                  i32.store offset=60
                  local.get 4
                  i32.const 2147483646
                  local.get 6
                  local.get 6
                  i32.const 2147483646
                  i32.ge_s
                  select
                  i32.const 1
                  i32.add
                  i32.store offset=56
                  local.get 4
                  i32.const -2147483646
                  local.get 0
                  local.get 0
                  i32.const -2147483646
                  i32.le_s
                  select
                  i32.const 1
                  i32.sub
                  i32.store offset=52
                  local.get 4
                  i32.const -2147483646
                  local.get 2
                  local.get 2
                  i32.const -2147483646
                  i32.le_s
                  select
                  i32.const 1
                  i32.sub
                  i32.store offset=48
                  local.get 4
                  i32.load offset=392
                  local.tee 1
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 1
                  br 2 (;@5;)
                end
                unreachable
              end
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 4
            local.get 4
            v128.load offset=48 align=8
            v128.store offset=528
            local.get 4
            i32.load offset=424
            local.set 6
            block  ;; label = @5
              local.get 13
              local.get 13
              i32.load
              i32.load offset=12
              call_indirect (type 1)
              if  ;; label = @6
                local.get 1
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=424
              i32.const 3
              i32.ne
              if  ;; label = @6
                local.get 1
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=396
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 1
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 1
              v128.load64_zero offset=8 align=4
              v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
              i32x4.max_s
              local.get 1
              v128.load64_zero offset=16 align=4
              v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
              i32x4.min_s
              i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
              v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
              i32x4.add
              v128.store offset=64
              local.get 4
              i32.const 544
              i32.add
              local.get 1
              local.get 4
              i32.const -64
              i32.sub
              local.get 1
              i32.load
              i32.load offset=40
              call_indirect (type 4)
              local.get 4
              i32.load offset=544
              local.set 0
              local.get 4
              i32.const 0
              i32.store offset=544
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              block  ;; label = @6
                local.get 4
                i32.load offset=544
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
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 4
              local.get 4
              v128.load offset=528
              v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
              i32x4.min_s
              v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
              i32x4.add
              v128.store offset=528
              i32.const 0
              local.set 6
            end
            local.get 4
            local.get 41
            f32.store offset=28
            local.get 4
            local.get 43
            f32.store offset=24
            local.get 0
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 4
            local.get 0
            i32.store offset=20
            local.get 0
            i32.load offset=8
            local.set 11
            local.get 0
            i32.load offset=16
            local.set 9
            local.get 0
            i32.load offset=12
            local.set 2
            local.get 0
            i32.load offset=20
            local.set 1
            local.get 4
            i64.const 0
            i64.store offset=64 align=4
            local.get 4
            local.get 1
            local.get 2
            i32.sub
            i32.store offset=76
            local.get 4
            local.get 9
            local.get 11
            i32.sub
            i32.store offset=72
            local.get 13
            i32.load
            i32.load offset=16
            local.set 1
            local.get 4
            local.get 4
            i64.load offset=24 align=4
            i64.store
            local.get 4
            i32.const 544
            i32.add
            local.get 13
            local.get 4
            local.get 4
            i32.const 20
            i32.add
            local.get 4
            i32.const -64
            i32.sub
            local.get 6
            local.get 4
            i32.const 528
            i32.add
            local.get 1
            call_indirect (type 13)
            local.get 4
            i32.load offset=544
            local.set 1
            local.get 4
            i32.const 0
            i32.store offset=544
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=544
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
            block  ;; label = @5
              local.get 4
              i32.load offset=20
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
            local.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i64.const 0
              i64.store align=4
              local.get 7
              i32.const 3
              i32.store offset=32
              local.get 7
              i32.const 362388
              i64.load align=4
              i64.store offset=8 align=4
              local.get 7
              i32.const 362396
              v128.load align=4
              v128.store offset=16 align=4
              local.get 4
              i64.const 69784829952
              i64.store offset=96
              local.get 4
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=80
              local.get 4
              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
              v128.store offset=64
              local.get 4
              i32.const -64
              i32.sub
              f32.const 0x0p+0 (;=0;)
              f32.const 0x0p+0 (;=0;)
              call $fn_292
              local.get 7
              local.get 4
              i64.load offset=96
              i64.store offset=68 align=4
              local.get 7
              local.get 4
              v128.load offset=80
              v128.store offset=52 align=4
              local.get 7
              local.get 4
              v128.load offset=64
              v128.store offset=36 align=4
              local.get 7
              i32.const 0
              i32.store offset=76
              i32.const 0
              local.set 1
              local.get 4
              local.get 7
              i32.load
              local.tee 0
              if (result i32)  ;; label = @6
                local.get 0
                i32.load offset=16
                local.get 0
                i32.load offset=8
                i32.sub
                local.set 1
                local.get 0
                i32.load offset=20
                local.get 0
                i32.load offset=12
                i32.sub
              else
                i32.const 0
              end
              i32.store offset=76
              local.get 4
              local.get 1
              i32.store offset=72
              local.get 4
              i64.const 0
              i64.store offset=64 align=4
              local.get 7
              i32.const 80
              i32.add
              local.get 4
              i32.const -64
              i32.sub
              local.get 7
              i32.const 36
              i32.add
              call $fn_415
              br 1 (;@4;)
            end
            local.get 4
            i64.load offset=48
            local.set 34
            local.get 7
            i32.const 0
            i32.store offset=4
            local.get 7
            local.get 1
            i32.store
            local.get 7
            i32.const 3
            i32.store offset=32
            local.get 7
            i32.const 362388
            i64.load align=4
            i64.store offset=8 align=4
            local.get 7
            i32.const 362396
            v128.load align=4
            v128.store offset=16 align=4
            local.get 4
            i64.const 69784829952
            i64.store offset=96
            local.get 4
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=80
            local.get 4
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=64
            local.get 4
            i32.const -64
            i32.sub
            local.get 34
            i32.wrap_i64
            f32.convert_i32_s
            local.get 34
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            call $fn_292
            local.get 7
            local.get 4
            i64.load offset=96
            i64.store offset=68 align=4
            local.get 7
            local.get 4
            v128.load offset=80
            v128.store offset=52 align=4
            local.get 7
            local.get 4
            v128.load offset=64
            v128.store offset=36 align=4
            local.get 7
            i32.const 0
            i32.store offset=76
            i32.const 0
            local.set 6
            local.get 4
            local.get 7
            i32.load
            local.tee 0
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=16
              local.get 0
              i32.load offset=8
              i32.sub
              local.set 6
              local.get 0
              i32.load offset=20
              local.get 0
              i32.load offset=12
              i32.sub
            else
              i32.const 0
            end
            i32.store offset=76
            local.get 4
            local.get 6
            i32.store offset=72
            local.get 4
            i64.const 0
            i64.store offset=64 align=4
            local.get 7
            i32.const 80
            i32.add
            local.get 4
            i32.const -64
            i32.sub
            local.get 7
            i32.const 36
            i32.add
            local.tee 9
            call $fn_415
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load offset=424
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 4
              local.get 7
              v128.load offset=80 align=4
              v128.store offset=544
              local.get 4
              local.get 4
              v128.load offset=544
              v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
              i32x4.min_s
              local.get 4
              v128.load64_zero offset=552
              v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
              i32x4.max_s
              i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
              v128.const i32x4 0x00000001 0x00000001 0xffffffff 0xffffffff
              i32x4.add
              v128.store offset=544
              local.get 4
              local.get 7
              i64.load offset=80 align=4
              i64.store offset=512
              local.get 4
              i32.const -64
              i32.sub
              local.get 7
              local.get 4
              i32.const 512
              i32.add
              local.get 4
              i32.const 544
              i32.add
              i32.const 0
              call $fn_1741
              local.get 4
              i32.load offset=64
              local.set 0
              local.get 4
              i32.const 0
              i32.store offset=64
              local.get 7
              i32.load
              local.set 1
              local.get 7
              local.get 0
              i32.store
              block  ;; label = @6
                local.get 1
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
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 7
              local.get 4
              i32.load offset=68
              i32.store offset=4
              local.get 7
              local.get 4
              i64.load offset=88 align=4
              i64.store offset=24 align=4
              local.get 7
              local.get 4
              v128.load offset=72 align=4
              v128.store offset=8 align=4
              local.get 7
              local.get 4
              i32.load offset=136
              i32.store offset=72
              local.get 7
              local.get 4
              i64.load offset=128 align=4
              i64.store offset=64 align=4
              local.get 7
              local.get 4
              v128.load offset=112 align=4
              v128.store offset=48 align=4
              local.get 7
              local.get 4
              v128.load offset=96 align=4
              v128.store offset=32 align=4
              local.get 4
              i32.load offset=140
              local.set 0
              local.get 4
              i32.const 0
              i32.store offset=140
              local.get 7
              i32.load offset=76
              local.set 1
              local.get 7
              local.get 0
              i32.store offset=76
              block  ;; label = @6
                local.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.get 4
                  v128.load offset=144 align=4
                  v128.store offset=80 align=4
                  br 1 (;@6;)
                end
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 4
                i32.load offset=140
                local.set 0
                local.get 7
                local.get 4
                v128.load offset=144 align=4
                v128.store offset=80 align=4
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 4
              i32.load offset=64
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
            local.get 4
            i64.const 69784829952
            i64.store offset=96
            local.get 4
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=80
            local.get 4
            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
            v128.store offset=64
            local.get 4
            i32.const -64
            i32.sub
            local.tee 2
            local.get 21
            local.get 9
            call $fn_406
            local.get 9
            local.get 4
            i64.load offset=96
            i64.store offset=32 align=4
            local.get 9
            local.get 4
            v128.load offset=80
            v128.store offset=16 align=4
            local.get 9
            local.get 4
            v128.load offset=64
            v128.store align=4
            local.get 4
            i32.load offset=424
            local.tee 1
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 7
              i32.load
              local.tee 6
              i32.load offset=8
              local.set 1
              local.get 6
              i32.load offset=16
              local.set 0
              local.get 4
              local.get 6
              i32.load offset=20
              local.get 6
              i32.load offset=12
              i32.sub
              i32.store offset=556
              local.get 4
              local.get 0
              local.get 1
              i32.sub
              i32.store offset=552
              local.get 4
              i64.const 0
              i64.store offset=544 align=4
              local.get 2
              local.get 4
              i32.const 544
              i32.add
              local.tee 0
              local.get 9
              call $fn_415
              local.get 4
              i32.const 1
              i32.store8 offset=80
              local.get 4
              local.get 22
              i32.load
              v128.load offset=196 align=4
              v128.store offset=544 align=8
              block  ;; label = @6
                local.get 0
                local.get 0
                local.get 2
                call $fn_248
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=512 align=8
                  br 1 (;@6;)
                end
                local.get 4
                local.get 4
                v128.load offset=544 align=8
                v128.store offset=512 align=8
              end
              local.get 4
              local.get 4
              v128.load offset=512 align=8
              v128.store offset=488 align=8
              local.get 4
              i32.load offset=424
              local.set 1
            end
            local.get 7
            local.get 4
            v128.load offset=488 align=8
            v128.store offset=80 align=4
            local.get 7
            local.get 1
            i32.store offset=32
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=468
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
          local.get 4
          i32.load offset=392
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
        local.get 4
        i32.const 560
        i32.add
        global.set 0
        local.get 22
        call $fn_1213
        block  ;; label = @3
          local.get 5
          i32.load offset=500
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
        block  ;; label = @3
          local.get 5
          i32.load offset=480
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
          local.get 5
          i32.load offset=404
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
        local.get 5
        i32.load offset=192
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
      local.get 5
      i32.load offset=624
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
      local.get 5
      i32.load offset=548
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
      local.get 5
      i32.load offset=952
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
    block  ;; label = @1
      local.get 5
      i32.load offset=932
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
      local.get 5
      i32.load offset=856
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
      local.get 5
      i32.load offset=644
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
    i32.const 1104
    i32.add
    global.set 0)
  ;; Function 9634
  ;; Public source: (anonymous namespace)::SkBlurImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkBlurImageFilter.cpp | match: exact
  ;; Initial table slot: 2908
  (func $fn_9634 (type 4) (param i32 i32 i32)
    (local f32 f32 i32)
    local.get 1
    i32.load offset=24
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 0
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        local.get 0
        local.get 1
        i32.load offset=8
        i32.load
        local.tee 5
        local.get 2
        local.get 5
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      v128.load align=4
      v128.store align=4
    end
    local.get 1
    f32.load offset=44
    local.set 3
    local.get 0
    local.get 0
    f32.load
    local.get 1
    f32.load offset=40
    f32.const 0x1.8p+1 (;=3;)
    f32.mul
    local.tee 4
    f32.sub
    f32.store
    local.get 0
    local.get 0
    f32.load offset=4
    local.get 3
    f32.const 0x1.8p+1 (;=3;)
    f32.mul
    local.tee 3
    f32.sub
    f32.store offset=4
    local.get 0
    local.get 4
    local.get 0
    f32.load offset=8
    f32.add
    f32.store offset=8
    local.get 0
    local.get 3
    local.get 0
    f32.load offset=12
    f32.add
    f32.store offset=12)
  ;; Function 9635
  ;; Public source: (anonymous namespace)::SkBlurImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkBlurImageFilter.cpp | match: exact
  ;; Initial table slot: 2907
  (func $fn_9635 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_859
    local.get 1
    local.get 0
    f32.load offset=40
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    f32.load offset=44
    local.get 1
    i32.load
    i32.load offset=20
    call_indirect (type 20)
    local.get 1
    local.get 0
    i32.load offset=48
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2))
  ;; Function 9636
  ;; Public source: (anonymous namespace)::SkBlurImageFilter::getTypeName() const | src/effects/imagefilters/SkBlurImageFilter.cpp | match: exact
  ;; Initial table slot: 2906
  (func $fn_9636 (type 1) (param i32) (result i32)
    i32.const 40372)
  ;; Function 9637
  ;; Initial table slot: 2905
  (func $fn_9637 (type 1) (param i32) (result i32)
    i32.const 2903)
  ;; Function 9638
  ;; Initial table slot: 2903
  (func $fn_9638 (type 2) (param i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=56
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i64.const 17179869184
    i64.store offset=72 align=4
    local.get 2
    local.get 2
    i32.const 60
    i32.add
    i32.store offset=68
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 40
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        call $fn_293
        local.set 4
        local.get 1
        call $fn_293
        local.set 5
        local.get 1
        call $fn_269
        local.tee 3
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store8 offset=97
            local.get 1
            local.get 1
            i32.load offset=4
            i32.store
          end
        end
        local.get 2
        i32.load offset=72
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        i32.const 0
        local.get 3
        local.get 1
        i32.load8_u offset=97
        select
        local.set 3
        local.get 2
        i32.load offset=68
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store offset=32
        local.get 2
        local.get 2
        i32.load8_u offset=56
        i32.store8 offset=24
        local.get 2
        local.get 2
        v128.load offset=40 align=4
        v128.store offset=8 align=8
        local.get 2
        i32.const 36
        i32.add
        local.get 4
        local.get 5
        local.get 3
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 8
        i32.add
        call $fn_2041
        local.get 2
        i32.load offset=36
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=36
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load offset=32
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
      local.get 2
      i32.load offset=72
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=76
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9639
  ;; Initial table slot: 4886
  (func $fn_9639 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=8
      local.get 1
      call_indirect (type 2)
    end
    local.get 0)
  ;; Function 9640
  ;; Public source: (anonymous namespace)::SkCropImageFilter::onGetOutputLayerBounds(skif::Mapping const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkCropImageFilter.cpp | match: exact
  ;; Initial table slot: 2902
  (func $fn_9640 (type 6) (param i32 i32 i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.load offset=16
    i32.store offset=48
    local.get 4
    local.get 3
    v128.load align=4
    v128.store offset=32 align=8
    local.get 4
    i32.const 52
    i32.add
    local.get 1
    i32.const 0
    local.get 2
    local.get 4
    i32.const 32
    i32.add
    call $fn_665
    local.get 2
    f32.load offset=64
    local.set 5
    local.get 2
    f32.load offset=80
    local.set 6
    local.get 2
    f32.load offset=112
    local.set 7
    local.get 2
    f32.load offset=68
    local.set 8
    local.get 2
    f32.load offset=84
    local.set 9
    local.get 2
    f32.load offset=116
    local.set 10
    local.get 2
    f32.load offset=76
    local.set 11
    local.get 2
    f32.load offset=92
    local.set 12
    local.get 2
    f32.load offset=124
    local.set 13
    local.get 4
    i32.const 128
    i32.store offset=124
    local.get 4
    local.get 13
    f32.store offset=120
    local.get 4
    local.get 12
    f32.store offset=116
    local.get 4
    local.get 11
    f32.store offset=112
    local.get 4
    local.get 10
    f32.store offset=108
    local.get 4
    local.get 9
    f32.store offset=104
    local.get 4
    local.get 8
    f32.store offset=100
    local.get 4
    local.get 7
    f32.store offset=96
    local.get 4
    local.get 6
    f32.store offset=92
    local.get 4
    local.get 5
    f32.store offset=88
    local.get 4
    i32.const 72
    i32.add
    local.get 1
    i32.const 40
    i32.add
    local.get 4
    i32.const 88
    i32.add
    local.tee 2
    call $fn_1114
    block  ;; label = @1
      local.get 1
      i32.load offset=56
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 4
        v128.load offset=72 align=4
        v128.store align=8
        local.get 2
        local.get 4
        call $fn_913
        br 1 (;@1;)
      end
      local.get 4
      local.get 4
      v128.load offset=72 align=4
      v128.store offset=16 align=8
      local.get 4
      i32.const 88
      i32.add
      local.get 4
      i32.const 16
      i32.add
      call $fn_3329
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=68
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.const 88
        i32.add
        local.tee 2
        local.get 2
        local.get 4
        i32.const 52
        i32.add
        call $fn_248
        br_if 0 (;@2;)
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 1
        i32.store8 offset=16
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=56
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 4
        v128.load offset=88 align=4
        v128.store align=4
        local.get 0
        i32.const 1
        i32.store8 offset=16
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=16
      local.get 0
      i32.const 0
      i32.store8
    end
    local.get 4
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 9641
  ;; Public source: (anonymous namespace)::SkCropImageFilter::onGetInputLayerBounds(skif::Mapping const&, skif::LayerSpace<SkIRect> const&, std::__2::optional<skif::LayerSpace<SkIRect>>) const | src/effects/imagefilters/SkCropImageFilter.cpp | match: exact
  ;; Initial table slot: 2901
  (func $fn_9641 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 32
    i32.add
    local.tee 6
    local.get 1
    local.get 2
    local.get 3
    call $fn_5239
    local.get 5
    local.get 4
    i32.load offset=16
    i32.store offset=24
    local.get 5
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 2
    local.get 6
    local.get 5
    i32.const 8
    i32.add
    call $fn_666
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 9642
  ;; Initial table slot: 2900
  (func $fn_9642 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 480
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 448
    i32.add
    local.get 1
    local.get 2
    i32.const 4
    i32.add
    local.tee 5
    local.get 2
    i32.const 196
    i32.add
    call $fn_5239
    local.get 2
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=36
    local.get 3
    i32.const 40
    i32.add
    local.get 5
    i32.const 192
    memory.copy
    local.get 2
    i32.load offset=212
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=248
    local.get 3
    i32.const 252
    i32.add
    local.get 2
    i32.const 216
    i32.add
    i32.const 72
    memory.copy
    local.get 2
    i32.load offset=288
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=324
    local.get 3
    local.get 2
    v128.load offset=292 align=4
    v128.store offset=328 align=4
    local.get 2
    i32.load offset=308
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=344
    local.get 3
    local.get 2
    i32.load offset=312
    i32.store offset=348
    local.get 3
    local.get 3
    v128.load offset=448 align=4
    v128.store offset=232 align=4
    local.get 3
    i32.const 352
    i32.add
    local.get 1
    i32.const 0
    local.get 3
    i32.const 36
    i32.add
    call $fn_716
    block  ;; label = @1
      local.get 3
      i32.load offset=344
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=324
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
    block  ;; label = @1
      local.get 3
      i32.load offset=248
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
    block  ;; label = @1
      local.get 3
      i32.load offset=36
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
    local.get 2
    f32.load offset=68
    local.set 6
    local.get 2
    f32.load offset=84
    local.set 7
    local.get 2
    f32.load offset=116
    local.set 8
    local.get 2
    f32.load offset=72
    local.set 9
    local.get 2
    f32.load offset=88
    local.set 10
    local.get 2
    f32.load offset=120
    local.set 11
    local.get 2
    f32.load offset=80
    local.set 12
    local.get 2
    f32.load offset=96
    local.set 13
    local.get 2
    f32.load offset=128
    local.set 14
    local.get 3
    i32.const 128
    i32.store offset=72
    local.get 3
    local.get 14
    f32.store offset=68
    local.get 3
    local.get 13
    f32.store offset=64
    local.get 3
    local.get 12
    f32.store offset=60
    local.get 3
    local.get 11
    f32.store offset=56
    local.get 3
    local.get 10
    f32.store offset=52
    local.get 3
    local.get 9
    f32.store offset=48
    local.get 3
    local.get 8
    f32.store offset=44
    local.get 3
    local.get 7
    f32.store offset=40
    local.get 3
    local.get 6
    f32.store offset=36
    local.get 3
    i32.const 464
    i32.add
    local.get 1
    i32.const 40
    i32.add
    local.get 3
    i32.const 36
    i32.add
    local.tee 4
    call $fn_1114
    block  ;; label = @1
      local.get 1
      i32.load offset=56
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 3
        v128.load offset=464 align=4
        v128.store align=8
        local.get 4
        local.get 3
        call $fn_913
        br 1 (;@1;)
      end
      local.get 3
      local.get 3
      v128.load offset=464 align=4
      v128.store offset=16 align=8
      local.get 3
      i32.const 36
      i32.add
      local.get 3
      i32.const 16
      i32.add
      call $fn_3329
    end
    local.get 0
    local.get 3
    i32.const 352
    i32.add
    local.get 2
    local.get 3
    i32.const 36
    i32.add
    local.get 1
    i32.load offset=56
    call $fn_2030
    block  ;; label = @1
      local.get 3
      i32.load offset=428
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
      i32.load offset=352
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
    i32.const 480
    i32.add
    global.set 0)
  ;; Function 9643
  ;; Initial table slot: 2898
  (func $fn_9643 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=56
    i32.const 3
    i32.ne)
  ;; Function 9644
  ;; Public source: (anonymous namespace)::SkCropImageFilter::computeFastBounds(SkRect const&) const | src/effects/imagefilters/SkCropImageFilter.cpp | match: exact
  ;; Initial table slot: 2896
  (func $fn_9644 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=24
    i32.const 0
    i32.le_s
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 0
        i32.le_s
        if  ;; label = @3
          unreachable
        end
        local.get 3
        i32.const 16
        i32.add
        local.get 1
        i32.load offset=8
        i32.load
        local.tee 4
        local.get 2
        local.get 4
        i32.load
        i32.load offset=28
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      v128.load align=4
      v128.store offset=16 align=8
    end
    local.get 3
    local.get 1
    v128.load offset=40 align=4
    v128.store align=8
    block  ;; label = @1
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      call $fn_329
      i32.eqz
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=56
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 3
        v128.load offset=16 align=8
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0xce000000 0xce000000 0x4e000000 0x4e000000
      v128.store align=4
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 9645
  ;; Public source: (anonymous namespace)::SkCropImageFilter::flatten(SkWriteBuffer&) const | src/effects/imagefilters/SkCropImageFilter.cpp | match: exact
  ;; Initial table slot: 2895
  (func $fn_9645 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    call $fn_859
    local.get 2
    local.get 0
    v128.load offset=40 align=4
    v128.store align=8
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=56
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 9646
  ;; Public source: (anonymous namespace)::SkCropImageFilter::getTypeName() const | src/effects/imagefilters/SkCropImageFilter.cpp | match: exact
  ;; Initial table slot: 2894
  (func $fn_9646 (type 1) (param i32) (result i32)
    i32.const 40458)
  ;; Function 9647
  ;; Initial table slot: 2893
  (func $fn_9647 (type 1) (param i32) (result i32)
    i32.const 2890)
  ;; Function 9648
  ;; Initial table slot: 2891
  (func $fn_9648 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=56
    local.get 2
    i32.const 0
    i32.store8 offset=40
    local.get 2
    i64.const 17179869184
    i64.store offset=72 align=4
    local.get 2
    local.get 2
    i32.const 60
    i32.add
    i32.store offset=68
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 40
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=24 align=8
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        local.get 1
        local.get 2
        i32.const 24
        i32.add
        call $fn_518
        local.get 1
        local.get 2
        i32.const 8
        i32.add
        call $fn_518
        local.get 2
        i32.load offset=72
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=68
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        local.get 2
        i32.load
        local.set 3
        local.get 2
        i32.const 0
        i32.store
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            f32.load offset=24
            local.tee 6
            local.get 2
            f32.load offset=32
            local.tee 7
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=28
            local.tee 8
            local.get 2
            f32.load offset=36
            local.tee 9
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 6
            f32.sub
            local.tee 6
            local.get 6
            f32.sub
            local.get 9
            local.get 8
            f32.sub
            f32.mul
            local.tee 6
            local.get 6
            f32.ne
            br_if 0 (;@4;)
            i32.const 64
            call $allocate_or_abort_207
            local.get 1
            local.get 3
            i32.store offset=8
            local.get 1
            i32.const 0
            i32.store16 offset=6
            local.get 1
            i32.const 0
            i32.store16 offset=14 align=1
            local.get 1
            i32.const 8
            i32.add
            i32.const 1
            local.get 1
            i32.const 6
            i32.add
            call $fn_582
            local.tee 3
            i32.const 937488
            i32.store
            local.get 3
            local.get 2
            v128.load offset=24 align=4
            v128.store offset=40 align=4
            local.get 3
            i32.const 1
            i32.store offset=56
            local.get 2
            local.get 3
            i32.store offset=4
            local.get 1
            i32.load offset=8
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            br 1 (;@3;)
          end
          local.get 2
          i32.const 0
          i32.store offset=4
          local.get 3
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
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=4
        local.set 3
        i32.const 0
        local.set 4
        local.get 2
        i32.const 0
        i32.store offset=4
        block  ;; label = @3
          local.get 2
          f32.load offset=8
          local.tee 6
          local.get 2
          f32.load offset=16
          local.tee 7
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=12
          local.tee 8
          local.get 2
          f32.load offset=20
          local.tee 9
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 6
          f32.sub
          local.tee 6
          local.get 6
          f32.sub
          local.get 9
          local.get 8
          f32.sub
          f32.mul
          local.tee 6
          local.get 6
          f32.ne
          br_if 0 (;@3;)
          i32.const 64
          call $allocate_or_abort_207
          local.get 1
          local.get 3
          i32.store offset=8
          i32.const 0
          local.set 3
          local.get 1
          i32.const 0
          i32.store16 offset=4
          local.get 1
          i32.const 0
          i32.store16 offset=14 align=1
          local.get 1
          i32.const 8
          i32.add
          i32.const 1
          local.get 1
          i32.const 4
          i32.add
          call $fn_582
          local.tee 4
          i32.const 937488
          i32.store
          local.get 4
          local.get 2
          v128.load offset=8 align=4
          v128.store offset=40 align=4
          local.get 4
          i32.const 3
          i32.store offset=56
          local.get 1
          i32.load offset=8
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=4
        local.set 5
        local.get 2
        local.get 4
        i32.store offset=4
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 3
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
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.const 16
        i32.add
        global.set 0
        local.get 2
        i32.load offset=4
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load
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
      local.get 2
      i32.load offset=72
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=76
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9649
  ;; Public source: SkBlockMemoryStream::onFork() const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 71
  (func $fn_9649 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=56
    call_indirect (type 1)
    local.tee 1
    local.get 0
    i32.load offset=8
    i32.store offset=8
    local.get 1
    local.get 0
    i32.load offset=16
    i32.store offset=16
    local.get 1
    local.get 0
    i32.load offset=20
    i32.store offset=20
    local.get 1)
  ;; Function 9650
  ;; Initial table slot: 2890
  (func $fn_9650 (type 2) (param i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=48
    local.get 2
    i32.const 0
    i32.store8 offset=32
    local.get 2
    i64.const 17179869184
    i64.store offset=64 align=4
    local.get 2
    local.get 2
    i32.const 52
    i32.add
    i32.store offset=60
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 16
        i32.add
        local.get 1
        call $fn_2013
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=97
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              f32.load offset=16
              local.tee 5
              local.get 2
              f32.load offset=24
              local.tee 6
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              f32.load offset=20
              local.tee 7
              local.get 2
              f32.load offset=28
              local.tee 8
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 5
              f32.sub
              local.tee 5
              local.get 5
              f32.sub
              local.get 8
              local.get 7
              f32.sub
              f32.mul
              local.tee 5
              local.get 5
              f32.eq
              br_if 2 (;@3;)
            end
            local.get 1
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=97
              local.get 1
              local.get 1
              i32.load offset=4
              i32.store
            end
            local.get 1
            i32.load8_u offset=97
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        i32.const 3
        local.set 3
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.const 100
        i32.ge_u
        if  ;; label = @3
          local.get 1
          call $fn_269
          local.tee 3
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=97
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=97
              local.get 1
              local.get 1
              i32.load offset=4
              i32.store
            end
          end
          i32.const 0
          local.get 3
          local.get 1
          i32.load8_u offset=97
          select
          local.set 3
        end
        local.get 2
        i32.load offset=64
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=60
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        block  ;; label = @3
          local.get 2
          f32.load offset=16
          local.tee 5
          local.get 2
          f32.load offset=24
          local.tee 6
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=20
          local.tee 7
          local.get 2
          f32.load offset=28
          local.tee 8
          f32.le
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 5
          f32.sub
          local.tee 5
          local.get 5
          f32.sub
          local.get 8
          local.get 7
          f32.sub
          f32.mul
          local.tee 5
          local.get 5
          f32.ne
          br_if 0 (;@3;)
          i32.const 64
          call $allocate_or_abort_207
          local.get 2
          local.get 1
          i32.store offset=72
          local.get 2
          i32.const 0
          i32.store16 offset=14
          local.get 2
          i32.const 0
          i32.store16 offset=78 align=1
          local.get 2
          i32.const 72
          i32.add
          i32.const 1
          local.get 2
          i32.const 14
          i32.add
          call $fn_582
          local.tee 1
          i32.const 937488
          i32.store
          local.get 1
          local.get 2
          v128.load offset=16 align=4
          v128.store offset=40 align=4
          local.get 1
          local.get 3
          i32.store offset=56
          block  ;; label = @4
            local.get 2
            i32.load offset=72
            local.tee 3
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
          local.get 0
          local.get 1
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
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
      local.get 2
      i32.load offset=64
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=60
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.load8_u offset=68
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=60
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 9651
  ;; Public source: blur_x_radius_4(skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2889
  (func $fn_9651 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load16_u offset=12
    local.set 45
    local.get 1
    i64.load16_u offset=14
    local.set 12
    local.get 1
    i64.load16_u offset=10
    local.set 13
    local.get 1
    i32.load16_u offset=8
    local.set 46
    local.get 1
    i32.load16_u offset=4
    local.set 47
    local.get 1
    i64.load16_u offset=6
    local.set 14
    local.get 1
    i64.load16_u offset=2
    local.set 15
    local.get 1
    i32.load16_u
    local.set 48
    local.get 2
    i64.load16_u offset=14
    local.set 16
    local.get 2
    i32.load16_u offset=12
    local.set 29
    local.get 2
    i64.load16_u offset=10
    local.set 17
    local.get 2
    i64.load16_u offset=6
    local.set 18
    local.get 2
    i32.load16_u offset=8
    local.set 30
    local.get 2
    i32.load16_u offset=4
    local.set 31
    local.get 2
    i64.load16_u offset=2
    local.set 19
    local.get 2
    i32.load16_u
    local.set 32
    local.get 3
    i64.load16_u offset=14
    local.set 20
    local.get 3
    i32.load16_u offset=12
    local.set 33
    local.get 3
    i32.load16_u
    local.set 34
    local.get 3
    i64.load16_u offset=2
    local.set 21
    local.get 3
    i32.load16_u offset=8
    local.set 35
    local.get 3
    i64.load16_u offset=10
    local.set 22
    local.get 3
    i64.load16_u offset=6
    local.set 23
    local.get 3
    i32.load16_u offset=4
    local.set 36
    local.get 4
    i64.load16_u offset=14
    local.set 24
    local.get 6
    i32.load16_u
    local.set 37
    local.get 5
    i32.load16_u
    local.set 38
    local.get 6
    i32.load16_u offset=2
    local.set 39
    local.get 5
    i64.load16_u offset=2
    local.set 25
    local.get 4
    i32.load16_u
    local.set 40
    local.get 0
    i32.load16_u
    local.set 1
    local.get 6
    i32.load16_u offset=6
    local.set 41
    local.get 5
    i64.load16_u offset=6
    local.set 8
    local.get 4
    i32.load16_u offset=4
    local.set 42
    local.get 4
    i64.load16_u offset=2
    local.set 26
    local.get 0
    i64.load16_u offset=2
    local.set 27
    local.get 6
    i32.load16_u offset=4
    local.set 43
    local.get 5
    i32.load16_u offset=4
    local.set 44
    local.get 0
    i32.load16_u offset=4
    local.set 2
    local.get 6
    local.get 0
    i32.load16_u offset=12
    local.tee 3
    local.get 4
    i32.load16_u offset=12
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 49
    local.get 0
    i64.load16_u offset=14
    i64.const 32
    i64.shl
    local.tee 9
    local.get 5
    i64.load16_u offset=14
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 50
    local.get 6
    i32.load16_u offset=14
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 0
    i64.load16_u offset=10
    i64.const 32
    i64.shl
    local.tee 10
    local.get 4
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 51
    local.get 5
    i32.load16_u offset=12
    local.get 3
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 52
    local.get 6
    i32.load16_u offset=12
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 0
    i32.load16_u offset=8
    local.tee 28
    local.get 4
    i32.load16_u offset=8
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 53
    local.get 10
    local.get 5
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 54
    local.get 6
    i32.load16_u offset=10
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    local.get 0
    i64.load16_u offset=6
    i64.const 32
    i64.shl
    local.tee 11
    local.get 4
    i64.load16_u offset=6
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 0
    local.get 5
    i32.load16_u offset=8
    local.get 28
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 4
    local.get 6
    i32.load16_u offset=8
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.store offset=8
    local.get 6
    local.get 2
    local.get 42
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 5
    local.get 41
    local.get 8
    local.get 11
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 42
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 26
    local.get 27
    i64.const 32
    i64.shl
    local.tee 8
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 41
    local.get 43
    local.get 2
    local.get 44
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 44
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 37
    local.get 1
    local.get 38
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 38
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 1
    local.get 40
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 37
    local.get 39
    local.get 8
    local.get 25
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 40
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    local.get 9
    local.get 24
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 39
    local.get 7
    i32.load16_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i64.load16_u offset=2
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 10
    local.get 22
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 43
    local.get 6
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 28
    local.get 35
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 35
    local.get 6
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 2
    local.get 36
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 36
    local.get 6
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 11
    local.get 23
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 55
    local.get 6
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 6
    local.get 6
    i64.load32_u align=2
    local.get 8
    local.get 21
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 56
    local.get 6
    i32.load16_u offset=6
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 1
    local.get 34
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 34
    local.get 6
    i32.load16_u offset=4
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    local.get 3
    local.get 33
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 33
    local.get 7
    i32.load16_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 9
    local.get 20
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 57
    local.get 7
    i32.load16_u offset=2
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i64.load32_u align=2
    local.get 1
    local.get 32
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 32
    local.get 6
    i32.load16_u offset=6
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 28
    local.get 30
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 30
    local.get 6
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 11
    local.get 18
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 58
    local.get 6
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 8
    local.get 19
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 59
    local.get 6
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 2
    local.get 31
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 31
    local.get 6
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 9
    local.get 16
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 60
    local.get 7
    i32.load16_u offset=4
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 10
    local.get 17
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 61
    local.get 7
    i32.load16_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 3
    local.get 29
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 29
    local.get 7
    i32.load16_u offset=2
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 11
    local.get 14
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 2
    local.get 47
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i32.load16_u offset=8
    local.get 1
    local.get 48
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 6
    i32.load16_u offset=10
    local.get 8
    local.get 15
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=6
    local.get 9
    local.get 12
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 3
    local.get 45
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 28
    local.get 46
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 10
    local.get 13
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 31
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 59
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i64.load16_u offset=8
    local.get 6
    i32.load16_u offset=10
    local.get 32
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load16_u offset=14
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=12
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u offset=8
    local.get 60
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i64.load16_u offset=10
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=6
    local.get 29
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 61
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 58
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 30
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i64.load32_u offset=8 align=2
    local.get 6
    i32.load16_u offset=14
    local.get 56
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 34
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load16_u offset=14
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=12
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u offset=8
    local.get 33
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=10
    local.get 57
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=6
    local.get 43
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 35
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 36
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 55
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i64.load32_u offset=8 align=2
    local.get 6
    i32.load16_u offset=14
    local.get 37
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i64.load16_u offset=12
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=14
    local.get 50
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=12
    local.get 39
    i32.add
    local.get 52
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u offset=8
    local.get 51
    i32.add
    local.get 4
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=10
    local.get 49
    i32.add
    local.get 54
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=6
    local.get 53
    i32.add
    local.get 42
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 0
    i32.add
    local.get 44
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 41
    i32.add
    local.get 38
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 5
    i32.add
    local.get 40
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store)
  ;; Function 9652
  ;; Public source: blur_x_radius_3(skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2888
  (func $fn_9652 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i64.load16_u offset=14
    local.set 12
    local.get 1
    i32.load16_u offset=12
    local.set 37
    local.get 1
    i64.load16_u offset=10
    local.set 13
    local.get 1
    i64.load16_u offset=6
    local.set 14
    local.get 1
    i32.load16_u offset=8
    local.set 38
    local.get 1
    i32.load16_u offset=4
    local.set 39
    local.get 1
    i64.load16_u offset=2
    local.set 15
    local.get 1
    i32.load16_u
    local.set 40
    local.get 2
    i64.load16_u offset=14
    local.set 16
    local.get 2
    i32.load16_u offset=12
    local.set 24
    local.get 2
    i32.load16_u
    local.set 25
    local.get 2
    i64.load16_u offset=2
    local.set 17
    local.get 2
    i32.load16_u offset=8
    local.set 26
    local.get 2
    i64.load16_u offset=10
    local.set 18
    local.get 2
    i64.load16_u offset=6
    local.set 19
    local.get 2
    i32.load16_u offset=4
    local.set 27
    local.get 3
    i64.load16_u offset=14
    local.set 20
    local.get 6
    i32.load16_u
    local.set 28
    local.get 4
    i32.load16_u
    local.set 29
    local.get 6
    i32.load16_u offset=2
    local.set 30
    local.get 4
    i64.load16_u offset=2
    local.set 21
    local.get 3
    i32.load16_u
    local.set 31
    local.get 0
    i32.load16_u
    local.set 1
    local.get 6
    i32.load16_u offset=6
    local.set 32
    local.get 4
    i64.load16_u offset=6
    local.set 8
    local.get 3
    i32.load16_u offset=4
    local.set 33
    local.get 3
    i64.load16_u offset=2
    local.set 22
    local.get 0
    i64.load16_u offset=2
    local.set 23
    local.get 6
    i32.load16_u offset=4
    local.set 34
    local.get 4
    i32.load16_u offset=4
    local.set 35
    local.get 0
    i32.load16_u offset=4
    local.set 2
    local.get 6
    local.get 0
    i32.load16_u offset=12
    local.tee 5
    local.get 3
    i32.load16_u offset=12
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 41
    local.get 0
    i64.load16_u offset=14
    i64.const 32
    i64.shl
    local.tee 9
    local.get 4
    i64.load16_u offset=14
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 42
    local.get 6
    i32.load16_u offset=14
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 0
    i64.load16_u offset=10
    i64.const 32
    i64.shl
    local.tee 10
    local.get 3
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 43
    local.get 4
    i32.load16_u offset=12
    local.get 5
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 44
    local.get 6
    i32.load16_u offset=12
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 0
    i32.load16_u offset=8
    local.tee 36
    local.get 3
    i32.load16_u offset=8
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 45
    local.get 10
    local.get 4
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 46
    local.get 6
    i32.load16_u offset=10
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    local.get 0
    i64.load16_u offset=6
    i64.const 32
    i64.shl
    local.tee 11
    local.get 3
    i64.load16_u offset=6
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 0
    local.get 4
    i32.load16_u offset=8
    local.get 36
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 3
    local.get 6
    i32.load16_u offset=8
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.store offset=8
    local.get 6
    local.get 2
    local.get 33
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 4
    local.get 32
    local.get 8
    local.get 11
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 33
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 22
    local.get 23
    i64.const 32
    i64.shl
    local.tee 8
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 32
    local.get 34
    local.get 2
    local.get 35
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 35
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 28
    local.get 1
    local.get 29
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 29
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 1
    local.get 31
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 28
    local.get 30
    local.get 8
    local.get 21
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 31
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    local.get 9
    local.get 20
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 30
    local.get 7
    i32.load16_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i64.load16_u offset=2
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 10
    local.get 18
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 34
    local.get 6
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 26
    local.get 36
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 26
    local.get 6
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 2
    local.get 27
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 27
    local.get 6
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 11
    local.get 19
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 47
    local.get 6
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 6
    local.get 6
    i64.load32_u align=2
    local.get 8
    local.get 17
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 48
    local.get 6
    i32.load16_u offset=6
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 1
    local.get 25
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 25
    local.get 6
    i32.load16_u offset=4
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 24
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 24
    local.get 7
    i32.load16_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 9
    local.get 16
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 49
    local.get 7
    i32.load16_u offset=2
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i64.load32_u align=2
    local.get 6
    i32.load16_u offset=6
    local.get 1
    local.get 40
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 36
    local.get 38
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 11
    local.get 14
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i32.load16_u offset=8
    local.get 8
    local.get 15
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 6
    i32.load16_u offset=10
    local.get 2
    local.get 39
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 9
    local.get 12
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 10
    local.get 13
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 5
    local.get 37
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 47
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 27
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i32.load16_u offset=8
    local.get 25
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 6
    i32.load16_u offset=10
    local.get 48
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=6
    local.get 49
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 24
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 26
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 34
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 4
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 32
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i64.load16_u offset=8
    local.get 6
    i32.load16_u offset=10
    local.get 28
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load16_u offset=14
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=12
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u offset=8
    local.get 30
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i64.load16_u offset=10
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=6
    local.get 41
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 43
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 0
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 45
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i64.load32_u offset=8 align=2
    local.get 6
    i32.load16_u offset=14
    local.get 31
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 29
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load16_u offset=14
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=12
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u offset=8
    local.get 44
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=10
    local.get 42
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=6
    local.get 46
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 3
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 35
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 33
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store)
  ;; Function 9653
  ;; Public source: blur_x_radius_2(skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2887
  (func $fn_9653 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i64.load16_u offset=14
    local.set 12
    local.get 1
    i32.load16_u offset=12
    local.set 28
    local.get 1
    i32.load16_u
    local.set 29
    local.get 1
    i64.load16_u offset=2
    local.set 13
    local.get 1
    i32.load16_u offset=8
    local.set 30
    local.get 1
    i64.load16_u offset=10
    local.set 14
    local.get 1
    i64.load16_u offset=6
    local.set 15
    local.get 1
    i32.load16_u offset=4
    local.set 31
    local.get 2
    i64.load16_u offset=14
    local.set 16
    local.get 6
    i32.load16_u
    local.set 20
    local.get 3
    i32.load16_u
    local.set 21
    local.get 6
    i32.load16_u offset=2
    local.set 22
    local.get 3
    i64.load16_u offset=2
    local.set 17
    local.get 2
    i32.load16_u
    local.set 23
    local.get 0
    i32.load16_u
    local.set 1
    local.get 6
    i32.load16_u offset=6
    local.set 24
    local.get 3
    i64.load16_u offset=6
    local.set 8
    local.get 2
    i32.load16_u offset=4
    local.set 25
    local.get 2
    i64.load16_u offset=2
    local.set 18
    local.get 0
    i64.load16_u offset=2
    local.set 19
    local.get 6
    i32.load16_u offset=4
    local.set 32
    local.get 3
    i32.load16_u offset=4
    local.set 26
    local.get 0
    i32.load16_u offset=4
    local.set 4
    local.get 6
    local.get 0
    i32.load16_u offset=12
    local.tee 5
    local.get 2
    i32.load16_u offset=12
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 33
    local.get 0
    i64.load16_u offset=14
    i64.const 32
    i64.shl
    local.tee 9
    local.get 3
    i64.load16_u offset=14
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 34
    local.get 6
    i32.load16_u offset=14
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 0
    i64.load16_u offset=10
    i64.const 32
    i64.shl
    local.tee 10
    local.get 2
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 35
    local.get 3
    i32.load16_u offset=12
    local.get 5
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 36
    local.get 6
    i32.load16_u offset=12
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 0
    i32.load16_u offset=8
    local.tee 27
    local.get 2
    i32.load16_u offset=8
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 37
    local.get 10
    local.get 3
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 38
    local.get 6
    i32.load16_u offset=10
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    local.get 0
    i64.load16_u offset=6
    i64.const 32
    i64.shl
    local.tee 11
    local.get 2
    i64.load16_u offset=6
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 0
    local.get 3
    i32.load16_u offset=8
    local.get 27
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 2
    local.get 6
    i32.load16_u offset=8
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.store offset=8
    local.get 6
    local.get 4
    local.get 25
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 3
    local.get 24
    local.get 8
    local.get 11
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 25
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 18
    local.get 19
    i64.const 32
    i64.shl
    local.tee 8
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 24
    local.get 32
    local.get 4
    local.get 26
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 26
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 20
    local.get 1
    local.get 21
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 21
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 1
    local.get 23
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 20
    local.get 22
    local.get 8
    local.get 17
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 23
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    local.get 9
    local.get 16
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 22
    local.get 7
    i32.load16_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i64.load16_u offset=2
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 10
    local.get 14
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 27
    local.get 30
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i32.load16_u offset=8
    local.get 4
    local.get 31
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 6
    i32.load16_u offset=10
    local.get 11
    local.get 15
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 6
    local.get 6
    i64.load32_u align=2
    local.get 6
    i32.load16_u offset=6
    local.get 8
    local.get 13
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=4
    local.get 1
    local.get 29
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 5
    local.get 28
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 9
    local.get 12
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i64.load32_u align=2
    local.get 6
    i32.load16_u offset=6
    local.get 20
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 37
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 0
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i32.load16_u offset=8
    local.get 24
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 6
    i32.load16_u offset=10
    local.get 3
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 22
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 35
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 33
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 25
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 26
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i32.load16_u offset=8
    local.get 21
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 6
    i32.load16_u offset=10
    local.get 23
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 7
    i32.load16_u offset=6
    local.get 34
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 7
    i32.load16_u offset=4
    local.get 36
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 2
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 38
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store)
  ;; Function 9654
  ;; Public source: blur_x_radius_1(skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2886
  (func $fn_9654 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i64.load16_u offset=14
    local.set 10
    local.get 6
    i32.load16_u
    local.set 5
    local.get 2
    i32.load16_u
    local.set 16
    local.get 6
    i32.load16_u offset=2
    local.set 17
    local.get 2
    i64.load16_u offset=2
    local.set 11
    local.get 1
    i32.load16_u
    local.set 18
    local.get 0
    i32.load16_u
    local.set 3
    local.get 6
    i32.load16_u offset=6
    local.set 19
    local.get 2
    i64.load16_u offset=6
    local.set 8
    local.get 1
    i32.load16_u offset=4
    local.set 20
    local.get 1
    i64.load16_u offset=2
    local.set 12
    local.get 0
    i64.load16_u offset=2
    local.set 13
    local.get 6
    i32.load16_u offset=4
    local.set 21
    local.get 2
    i32.load16_u offset=4
    local.set 22
    local.get 0
    i32.load16_u offset=4
    local.set 4
    local.get 6
    local.get 0
    i64.load16_u offset=14
    i64.const 32
    i64.shl
    local.tee 14
    local.get 2
    i64.load16_u offset=14
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 23
    local.get 6
    i32.load16_u offset=14
    i32.add
    local.get 0
    i32.load16_u offset=12
    local.tee 15
    local.get 1
    i32.load16_u offset=12
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 0
    i64.load16_u offset=10
    i64.const 32
    i64.shl
    local.tee 9
    local.get 1
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.get 2
    i32.load16_u offset=12
    local.get 15
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 15
    local.get 6
    i32.load16_u offset=12
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 9
    local.get 2
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 24
    local.get 6
    i32.load16_u offset=10
    i32.add
    local.get 0
    i32.load16_u offset=8
    local.tee 25
    local.get 1
    i32.load16_u offset=8
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    local.get 0
    i64.load16_u offset=6
    i64.const 32
    i64.shl
    local.tee 9
    local.get 1
    i64.load16_u offset=6
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.get 2
    i32.load16_u offset=8
    local.get 25
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 0
    local.get 6
    i32.load16_u offset=8
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.store offset=8
    local.get 6
    local.get 19
    local.get 8
    local.get 9
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 1
    i32.add
    local.get 4
    local.get 20
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 12
    local.get 13
    i64.const 32
    i64.shl
    local.tee 8
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.get 21
    local.get 4
    local.get 22
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 2
    i32.add
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 3
    local.get 16
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 4
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 17
    local.get 8
    local.get 11
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 5
    i32.add
    local.get 3
    local.get 18
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 10
    local.get 14
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i64.load16_u offset=2
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 6
    local.get 6
    i32.load16_u offset=14
    local.get 24
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=12
    local.get 0
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    i32.load16_u offset=8
    local.get 2
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 6
    i32.load16_u offset=10
    local.get 1
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 6
    local.get 6
    i64.load32_u align=2
    local.get 6
    i32.load16_u offset=6
    local.get 5
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    i32.load16_u offset=4
    local.get 4
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 7
    local.get 7
    i64.load16_u offset=6
    i64.const 48
    i64.shl
    local.get 7
    i64.load16_u offset=4
    i64.const 32
    i64.shl
    i64.or
    local.get 7
    i32.load16_u
    local.get 15
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=2
    local.get 23
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store)
  ;; Function 9655
  ;; Initial table slot: 70
  (func $fn_9655 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 24
    call $allocate_or_abort_207
    local.set 1
    local.get 0
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    i32.load offset=12
    local.set 0
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 908948
    i32.store
    local.get 2
    i32.load offset=8
    local.set 2
    local.get 1
    i64.const 0
    i64.store offset=16 align=4
    local.get 1
    local.get 0
    i32.store offset=12
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1)
  ;; Function 9656
  ;; Public source: blur_y_radius_4(skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2885
  (func $fn_9656 (type 70) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    local.get 2
    i32.load16_u offset=4
    local.set 34
    local.get 2
    i64.load16_u offset=6
    local.set 51
    local.get 2
    i64.load16_u offset=2
    local.set 52
    local.get 2
    i32.load16_u
    local.set 35
    local.get 2
    i32.load16_u offset=12
    local.set 36
    local.get 2
    i64.load16_u offset=14
    local.set 53
    local.get 2
    i64.load16_u offset=10
    local.set 54
    local.get 2
    i32.load16_u offset=8
    local.set 37
    local.get 3
    i32.load16_u offset=4
    local.set 19
    local.get 3
    i64.load16_u offset=6
    local.set 55
    local.get 3
    i64.load16_u offset=2
    local.set 56
    local.get 3
    i32.load16_u
    local.set 20
    local.get 3
    i32.load16_u offset=12
    local.set 21
    local.get 3
    i64.load16_u offset=14
    local.set 57
    local.get 3
    i64.load16_u offset=10
    local.set 58
    local.get 3
    i32.load16_u offset=8
    local.set 22
    local.get 4
    i32.load16_u offset=4
    local.set 23
    local.get 4
    i64.load16_u offset=6
    local.set 59
    local.get 4
    i64.load16_u offset=2
    local.set 60
    local.get 4
    i32.load16_u
    local.set 24
    local.get 4
    i32.load16_u offset=12
    local.set 25
    local.get 4
    i64.load16_u offset=14
    local.set 61
    local.get 4
    i64.load16_u offset=10
    local.set 62
    local.get 4
    i32.load16_u offset=8
    local.set 26
    local.get 5
    i32.load16_u offset=4
    local.set 27
    local.get 5
    i64.load16_u offset=6
    local.set 63
    local.get 5
    i64.load16_u offset=2
    local.set 64
    local.get 5
    i32.load16_u
    local.set 28
    local.get 5
    i32.load16_u offset=12
    local.set 29
    local.get 5
    i64.load16_u offset=14
    local.set 65
    local.get 5
    i64.load16_u offset=10
    local.set 66
    local.get 5
    i32.load16_u offset=8
    local.set 30
    local.get 7
    i32.load16_u offset=2
    local.set 17
    local.get 6
    i64.load16_u offset=2
    local.set 49
    local.get 1
    i64.load16_u offset=2
    local.set 45
    local.get 7
    i32.load16_u
    local.set 15
    local.get 6
    i32.load16_u
    local.set 16
    local.get 1
    i32.load16_u
    local.set 2
    local.get 7
    i32.load16_u offset=6
    local.set 31
    local.get 6
    i64.load16_u offset=6
    local.set 50
    local.get 1
    i64.load16_u offset=6
    local.set 46
    local.get 7
    i32.load16_u offset=4
    local.set 32
    local.get 6
    i32.load16_u offset=4
    local.set 18
    local.get 1
    i32.load16_u offset=4
    local.set 3
    local.get 0
    local.get 7
    i32.load16_u offset=14
    local.get 1
    i64.load16_u offset=14
    i64.const 32
    i64.shl
    local.tee 47
    local.get 6
    i64.load16_u offset=14
    i64.mul
    local.tee 67
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 1
    i32.load16_u offset=12
    local.tee 4
    local.get 6
    i32.load16_u offset=12
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 38
    local.get 7
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 1
    i32.load16_u offset=8
    local.tee 5
    local.get 6
    i32.load16_u offset=8
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 39
    local.get 7
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=10
    local.get 1
    i64.load16_u offset=10
    i64.const 32
    i64.shl
    local.tee 48
    local.get 6
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    local.tee 68
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 0
    local.get 31
    local.get 50
    local.get 46
    i64.const 32
    i64.shl
    local.tee 46
    i64.mul
    local.tee 50
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 32
    local.get 3
    local.get 18
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 0
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 15
    local.get 2
    local.get 16
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 1
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 17
    local.get 49
    local.get 45
    i64.const 32
    i64.shl
    local.tee 45
    i64.mul
    i64.const 48
    i64.shr_u
    local.tee 49
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 8
    i32.load16_u offset=4
    local.set 6
    local.get 8
    i32.load16_u offset=6
    local.set 17
    local.get 8
    i32.load16_u offset=2
    local.set 15
    local.get 8
    i32.load16_u
    local.set 16
    local.get 7
    local.get 47
    local.get 65
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 31
    local.get 8
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 4
    local.get 29
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 29
    local.get 8
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 30
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 30
    local.get 8
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 48
    local.get 66
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 32
    local.get 8
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 17
    local.get 46
    local.get 63
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 7
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 6
    local.get 3
    local.get 27
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 27
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 16
    local.get 2
    local.get 28
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 6
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 15
    local.get 45
    local.get 64
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 28
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 9
    i32.load16_u offset=4
    local.set 17
    local.get 9
    i32.load16_u offset=6
    local.set 15
    local.get 9
    i32.load16_u offset=2
    local.set 16
    local.get 9
    i32.load16_u
    local.set 18
    local.get 8
    local.get 47
    local.get 61
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 40
    local.get 9
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 4
    local.get 25
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 25
    local.get 9
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 26
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 26
    local.get 9
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 48
    local.get 62
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 41
    local.get 9
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 8
    local.get 15
    local.get 46
    local.get 59
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 8
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 17
    local.get 3
    local.get 23
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 23
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 18
    local.get 2
    local.get 24
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 24
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 16
    local.get 45
    local.get 60
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 17
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 10
    i32.load16_u offset=4
    local.set 15
    local.get 10
    i32.load16_u offset=6
    local.set 16
    local.get 10
    i32.load16_u offset=2
    local.set 18
    local.get 10
    i32.load16_u
    local.set 33
    local.get 9
    local.get 47
    local.get 57
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 42
    local.get 10
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 4
    local.get 21
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 21
    local.get 10
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 22
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 22
    local.get 10
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 48
    local.get 58
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 43
    local.get 10
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 9
    local.get 16
    local.get 46
    local.get 55
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 9
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 15
    local.get 3
    local.get 19
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 19
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 33
    local.get 2
    local.get 20
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 20
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 18
    local.get 45
    local.get 56
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 15
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 11
    i32.load16_u offset=4
    local.set 16
    local.get 11
    i32.load16_u offset=6
    local.set 18
    local.get 11
    i32.load16_u offset=2
    local.set 33
    local.get 11
    i32.load16_u
    local.set 44
    local.get 10
    local.get 11
    i32.load16_u offset=14
    local.get 47
    local.get 53
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 11
    i32.load16_u offset=12
    local.get 4
    local.get 36
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 11
    i32.load16_u offset=8
    local.get 5
    local.get 37
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 11
    i32.load16_u offset=10
    local.get 48
    local.get 54
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 10
    local.get 18
    local.get 46
    local.get 51
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 16
    local.get 3
    local.get 34
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 44
    local.get 2
    local.get 35
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 33
    local.get 45
    local.get 52
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 12
    i32.load16_u offset=4
    local.set 2
    local.get 12
    i32.load16_u offset=6
    local.set 3
    local.get 12
    i32.load16_u offset=2
    local.set 4
    local.get 12
    i32.load16_u
    local.set 5
    local.get 11
    local.get 12
    i32.load16_u offset=14
    local.get 42
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 12
    i32.load16_u offset=12
    local.get 21
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 12
    i32.load16_u offset=8
    local.get 22
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 12
    i32.load16_u offset=10
    local.get 43
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 11
    local.get 3
    local.get 9
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 2
    local.get 19
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 20
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 4
    local.get 15
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 13
    i32.load16_u offset=4
    local.set 2
    local.get 13
    i32.load16_u offset=6
    local.set 3
    local.get 13
    i32.load16_u offset=2
    local.set 4
    local.get 13
    i32.load16_u
    local.set 5
    local.get 12
    local.get 13
    i32.load16_u offset=14
    local.get 40
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 13
    i32.load16_u offset=12
    local.get 25
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 13
    i32.load16_u offset=8
    local.get 26
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 13
    i32.load16_u offset=10
    local.get 41
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 12
    local.get 3
    local.get 8
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 2
    local.get 23
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 24
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 4
    local.get 17
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 14
    i32.load16_u offset=4
    local.set 2
    local.get 14
    i32.load16_u offset=6
    local.set 3
    local.get 14
    i32.load16_u offset=2
    local.set 4
    local.get 14
    i32.load16_u
    local.set 5
    local.get 13
    local.get 14
    i32.load16_u offset=14
    local.get 31
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 14
    i32.load16_u offset=12
    local.get 29
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 14
    i32.load16_u offset=8
    local.get 30
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 14
    i32.load16_u offset=10
    local.get 32
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 13
    local.get 3
    local.get 7
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 2
    local.get 27
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 6
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 4
    local.get 28
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 14
    local.get 67
    i64.const -281474976710656
    i64.and
    local.get 38
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 68
    i64.const 16
    i64.shl
    i64.const 8388608
    i64.add
    i64.const 4294901760
    i64.and
    local.get 39
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.const -36028797018963968
    i64.sub
    i64.store offset=8
    local.get 14
    local.get 50
    i64.const -281474976710656
    i64.and
    local.get 0
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 49
    i64.const 16
    i64.shl
    i64.const 8388608
    i64.add
    i64.const 4294901760
    i64.and
    local.get 1
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.const -36028797018963968
    i64.sub
    i64.store)
  ;; Function 9657
  ;; Public source: blur_y_radius_3(skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2884
  (func $fn_9657 (type 70) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    local.get 2
    i32.load16_u offset=4
    local.set 13
    local.get 2
    i64.load16_u offset=6
    local.set 42
    local.get 2
    i64.load16_u offset=2
    local.set 43
    local.get 2
    i32.load16_u
    local.set 14
    local.get 2
    i32.load16_u offset=12
    local.set 29
    local.get 2
    i64.load16_u offset=14
    local.set 44
    local.get 2
    i64.load16_u offset=10
    local.set 45
    local.get 2
    i32.load16_u offset=8
    local.set 30
    local.get 3
    i32.load16_u offset=4
    local.set 19
    local.get 3
    i64.load16_u offset=6
    local.set 46
    local.get 3
    i64.load16_u offset=2
    local.set 47
    local.get 3
    i32.load16_u
    local.set 20
    local.get 3
    i32.load16_u offset=12
    local.set 21
    local.get 3
    i64.load16_u offset=14
    local.set 48
    local.get 3
    i64.load16_u offset=10
    local.set 49
    local.get 3
    i32.load16_u offset=8
    local.set 22
    local.get 4
    i32.load16_u offset=4
    local.set 23
    local.get 4
    i64.load16_u offset=6
    local.set 50
    local.get 4
    i64.load16_u offset=2
    local.set 51
    local.get 4
    i32.load16_u
    local.set 24
    local.get 4
    i32.load16_u offset=12
    local.set 25
    local.get 4
    i64.load16_u offset=14
    local.set 52
    local.get 4
    i64.load16_u offset=10
    local.set 53
    local.get 4
    i32.load16_u offset=8
    local.set 26
    local.get 7
    i32.load16_u offset=2
    local.set 15
    local.get 5
    i64.load16_u offset=2
    local.set 38
    local.get 1
    i64.load16_u offset=2
    local.set 36
    local.get 7
    i32.load16_u
    local.set 16
    local.get 5
    i32.load16_u
    local.set 17
    local.get 1
    i32.load16_u
    local.set 2
    local.get 7
    i32.load16_u offset=6
    local.set 27
    local.get 5
    i64.load16_u offset=6
    local.set 39
    local.get 1
    i64.load16_u offset=6
    local.set 37
    local.get 7
    i32.load16_u offset=4
    local.set 28
    local.get 5
    i32.load16_u offset=4
    local.set 18
    local.get 1
    i32.load16_u offset=4
    local.set 3
    local.get 0
    local.get 7
    i32.load16_u offset=14
    local.get 1
    i64.load16_u offset=14
    i64.const 32
    i64.shl
    local.tee 40
    local.get 5
    i64.load16_u offset=14
    i64.mul
    local.tee 54
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 1
    i32.load16_u offset=12
    local.tee 4
    local.get 5
    i32.load16_u offset=12
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 31
    local.get 7
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 1
    i32.load16_u offset=8
    local.tee 6
    local.get 5
    i32.load16_u offset=8
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 32
    local.get 7
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=10
    local.get 1
    i64.load16_u offset=10
    i64.const 32
    i64.shl
    local.tee 41
    local.get 5
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    local.tee 55
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 0
    local.get 27
    local.get 39
    local.get 37
    i64.const 32
    i64.shl
    local.tee 37
    i64.mul
    local.tee 39
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 28
    local.get 3
    local.get 18
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 0
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 16
    local.get 2
    local.get 17
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 1
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 15
    local.get 38
    local.get 36
    i64.const 32
    i64.shl
    local.tee 36
    i64.mul
    i64.const 48
    i64.shr_u
    local.tee 38
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 8
    i32.load16_u offset=4
    local.set 5
    local.get 8
    i32.load16_u offset=6
    local.set 15
    local.get 8
    i32.load16_u offset=2
    local.set 16
    local.get 8
    i32.load16_u
    local.set 17
    local.get 7
    local.get 40
    local.get 52
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 27
    local.get 8
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 4
    local.get 25
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 25
    local.get 8
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    local.get 26
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 26
    local.get 8
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 41
    local.get 53
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 28
    local.get 8
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 15
    local.get 37
    local.get 50
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 7
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 5
    local.get 3
    local.get 23
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 23
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 17
    local.get 2
    local.get 24
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 5
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 16
    local.get 36
    local.get 51
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 24
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 9
    i32.load16_u offset=4
    local.set 15
    local.get 9
    i32.load16_u offset=6
    local.set 16
    local.get 9
    i32.load16_u offset=2
    local.set 17
    local.get 9
    i32.load16_u
    local.set 18
    local.get 8
    local.get 40
    local.get 48
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 33
    local.get 9
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 4
    local.get 21
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 21
    local.get 9
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    local.get 22
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 22
    local.get 9
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 41
    local.get 49
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 34
    local.get 9
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 8
    local.get 16
    local.get 37
    local.get 46
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 8
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 15
    local.get 3
    local.get 19
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 19
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 18
    local.get 2
    local.get 20
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 20
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 17
    local.get 36
    local.get 47
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 15
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 10
    i32.load16_u offset=4
    local.set 16
    local.get 10
    i32.load16_u offset=6
    local.set 17
    local.get 10
    i32.load16_u offset=2
    local.set 18
    local.get 10
    i32.load16_u
    local.set 35
    local.get 9
    local.get 10
    i32.load16_u offset=14
    local.get 40
    local.get 44
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 10
    i32.load16_u offset=12
    local.get 4
    local.get 29
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 10
    i32.load16_u offset=8
    local.get 6
    local.get 30
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 10
    i32.load16_u offset=10
    local.get 41
    local.get 45
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 9
    local.get 17
    local.get 37
    local.get 42
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 16
    local.get 3
    local.get 13
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 35
    local.get 2
    local.get 14
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 18
    local.get 36
    local.get 43
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 11
    i32.load16_u offset=4
    local.set 2
    local.get 11
    i32.load16_u offset=6
    local.set 3
    local.get 11
    i32.load16_u offset=2
    local.set 4
    local.get 11
    i32.load16_u
    local.set 6
    local.get 10
    local.get 11
    i32.load16_u offset=14
    local.get 33
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 11
    i32.load16_u offset=12
    local.get 21
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 11
    i32.load16_u offset=8
    local.get 22
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 11
    i32.load16_u offset=10
    local.get 34
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 10
    local.get 3
    local.get 8
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 2
    local.get 19
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    local.get 20
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 4
    local.get 15
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 12
    i32.load16_u offset=4
    local.set 2
    local.get 12
    i32.load16_u offset=6
    local.set 3
    local.get 12
    i32.load16_u offset=2
    local.set 4
    local.get 12
    i32.load16_u
    local.set 6
    local.get 11
    local.get 12
    i32.load16_u offset=14
    local.get 27
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 12
    i32.load16_u offset=12
    local.get 25
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 12
    i32.load16_u offset=8
    local.get 26
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 12
    i32.load16_u offset=10
    local.get 28
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 11
    local.get 3
    local.get 7
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 2
    local.get 23
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 5
    local.get 6
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 4
    local.get 24
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 12
    local.get 54
    i64.const -281474976710656
    i64.and
    local.get 31
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 55
    i64.const 16
    i64.shl
    i64.const 8388608
    i64.add
    i64.const 4294901760
    i64.and
    local.get 32
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.const -36028797018963968
    i64.sub
    i64.store offset=8
    local.get 12
    local.get 39
    i64.const -281474976710656
    i64.and
    local.get 0
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 38
    i64.const 16
    i64.shl
    i64.const 8388608
    i64.add
    i64.const 4294901760
    i64.and
    local.get 1
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.const -36028797018963968
    i64.sub
    i64.store)
  ;; Function 9658
  ;; Public source: blur_y_radius_2(skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2883
  (func $fn_9658 (type 70) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    local.get 2
    i32.load16_u offset=4
    local.set 11
    local.get 2
    i64.load16_u offset=6
    local.set 33
    local.get 2
    i64.load16_u offset=2
    local.set 34
    local.get 2
    i32.load16_u
    local.set 12
    local.get 2
    i32.load16_u offset=12
    local.set 13
    local.get 2
    i64.load16_u offset=14
    local.set 35
    local.get 2
    i64.load16_u offset=10
    local.set 36
    local.get 2
    i32.load16_u offset=8
    local.set 14
    local.get 3
    i32.load16_u offset=4
    local.set 18
    local.get 3
    i64.load16_u offset=6
    local.set 37
    local.get 3
    i64.load16_u offset=2
    local.set 38
    local.get 3
    i32.load16_u
    local.set 19
    local.get 3
    i32.load16_u offset=12
    local.set 20
    local.get 3
    i64.load16_u offset=14
    local.set 39
    local.get 3
    i64.load16_u offset=10
    local.set 40
    local.get 3
    i32.load16_u offset=8
    local.set 21
    local.get 7
    i32.load16_u offset=2
    local.set 15
    local.get 4
    i64.load16_u offset=2
    local.set 29
    local.get 1
    i64.load16_u offset=2
    local.set 27
    local.get 7
    i32.load16_u
    local.set 16
    local.get 4
    i32.load16_u
    local.set 17
    local.get 1
    i32.load16_u
    local.set 2
    local.get 7
    i32.load16_u offset=6
    local.set 22
    local.get 4
    i64.load16_u offset=6
    local.set 30
    local.get 1
    i64.load16_u offset=6
    local.set 28
    local.get 7
    i32.load16_u offset=4
    local.set 23
    local.get 4
    i32.load16_u offset=4
    local.set 24
    local.get 1
    i32.load16_u offset=4
    local.set 3
    local.get 0
    local.get 7
    i32.load16_u offset=14
    local.get 1
    i64.load16_u offset=14
    i64.const 32
    i64.shl
    local.tee 31
    local.get 4
    i64.load16_u offset=14
    i64.mul
    local.tee 41
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 1
    i32.load16_u offset=12
    local.tee 5
    local.get 4
    i32.load16_u offset=12
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 25
    local.get 7
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 1
    i32.load16_u offset=8
    local.tee 6
    local.get 4
    i32.load16_u offset=8
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 26
    local.get 7
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=10
    local.get 1
    i64.load16_u offset=10
    i64.const 32
    i64.shl
    local.tee 32
    local.get 4
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    local.tee 42
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 0
    local.get 22
    local.get 30
    local.get 28
    i64.const 32
    i64.shl
    local.tee 28
    i64.mul
    local.tee 30
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 23
    local.get 3
    local.get 24
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 0
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 16
    local.get 2
    local.get 17
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 1
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 15
    local.get 29
    local.get 27
    i64.const 32
    i64.shl
    local.tee 27
    i64.mul
    i64.const 48
    i64.shr_u
    local.tee 29
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 8
    i32.load16_u offset=4
    local.set 4
    local.get 8
    i32.load16_u offset=6
    local.set 15
    local.get 8
    i32.load16_u offset=2
    local.set 16
    local.get 8
    i32.load16_u
    local.set 17
    local.get 7
    local.get 31
    local.get 39
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 22
    local.get 8
    i32.load16_u offset=14
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 5
    local.get 20
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 20
    local.get 8
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 6
    local.get 21
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 21
    local.get 8
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 32
    local.get 40
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 23
    local.get 8
    i32.load16_u offset=10
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 15
    local.get 28
    local.get 37
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 7
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 4
    local.get 3
    local.get 18
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 18
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 17
    local.get 2
    local.get 19
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 4
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 16
    local.get 27
    local.get 38
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    local.tee 19
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 9
    i32.load16_u offset=4
    local.set 15
    local.get 9
    i32.load16_u offset=6
    local.set 16
    local.get 9
    i32.load16_u offset=2
    local.set 17
    local.get 9
    i32.load16_u
    local.set 24
    local.get 8
    local.get 9
    i32.load16_u offset=14
    local.get 31
    local.get 35
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 9
    i32.load16_u offset=12
    local.get 5
    local.get 13
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 9
    i32.load16_u offset=8
    local.get 6
    local.get 14
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 9
    i32.load16_u offset=10
    local.get 32
    local.get 36
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 8
    local.get 16
    local.get 28
    local.get 33
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 15
    local.get 3
    local.get 11
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 24
    local.get 2
    local.get 12
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 17
    local.get 27
    local.get 34
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 10
    i32.load16_u offset=4
    local.set 2
    local.get 10
    i32.load16_u offset=6
    local.set 3
    local.get 10
    i32.load16_u offset=2
    local.set 5
    local.get 10
    i32.load16_u
    local.set 6
    local.get 9
    local.get 10
    i32.load16_u offset=14
    local.get 22
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 10
    i32.load16_u offset=12
    local.get 20
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 10
    i32.load16_u offset=8
    local.get 21
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 10
    i32.load16_u offset=10
    local.get 23
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 9
    local.get 3
    local.get 7
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 2
    local.get 18
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 4
    local.get 6
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 5
    local.get 19
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 10
    local.get 41
    i64.const -281474976710656
    i64.and
    local.get 25
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 42
    i64.const 16
    i64.shl
    i64.const 8388608
    i64.add
    i64.const 4294901760
    i64.and
    local.get 26
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.const -36028797018963968
    i64.sub
    i64.store offset=8
    local.get 10
    local.get 30
    i64.const -281474976710656
    i64.and
    local.get 0
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 29
    i64.const 16
    i64.shl
    i64.const 8388608
    i64.add
    i64.const 4294901760
    i64.and
    local.get 1
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.const -36028797018963968
    i64.sub
    i64.store)
  ;; Function 9659
  ;; Public source: blur_y_radius_1(skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short> const&, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*, skvx::Vec<8, unsigned short>*) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2882
  (func $fn_9659 (type 70) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.load16_u offset=4
    local.set 5
    local.get 2
    i64.load16_u offset=6
    local.set 19
    local.get 2
    i64.load16_u offset=2
    local.set 20
    local.get 2
    i32.load16_u
    local.set 6
    local.get 2
    i32.load16_u offset=12
    local.set 9
    local.get 2
    i64.load16_u offset=14
    local.set 21
    local.get 2
    i64.load16_u offset=10
    local.set 22
    local.get 2
    i32.load16_u offset=8
    local.set 10
    local.get 7
    i32.load16_u offset=2
    local.set 11
    local.get 3
    i64.load16_u offset=2
    local.set 15
    local.get 1
    i64.load16_u offset=2
    local.set 16
    local.get 7
    i32.load16_u
    local.set 12
    local.get 3
    i32.load16_u
    local.set 13
    local.get 1
    i32.load16_u
    local.set 2
    local.get 7
    i32.load16_u offset=6
    local.set 14
    local.get 3
    i64.load16_u offset=6
    local.set 17
    local.get 1
    i64.load16_u offset=6
    local.set 18
    local.get 7
    i32.load16_u offset=4
    local.set 27
    local.get 3
    i32.load16_u offset=4
    local.set 28
    local.get 1
    i32.load16_u offset=4
    local.set 4
    local.get 0
    local.get 7
    i32.load16_u offset=14
    local.get 1
    i64.load16_u offset=14
    i64.const 32
    i64.shl
    local.tee 23
    local.get 3
    i64.load16_u offset=14
    i64.mul
    local.tee 24
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 1
    i32.load16_u offset=12
    local.tee 29
    local.get 3
    i32.load16_u offset=12
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 30
    local.get 7
    i32.load16_u offset=12
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 1
    i32.load16_u offset=8
    local.tee 31
    local.get 3
    i32.load16_u offset=8
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 32
    local.get 7
    i32.load16_u offset=8
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 7
    i32.load16_u offset=10
    local.get 1
    i64.load16_u offset=10
    i64.const 32
    i64.shl
    local.tee 25
    local.get 3
    i64.load16_u offset=10
    i64.mul
    i64.const 48
    i64.shr_u
    local.tee 26
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 0
    local.get 14
    local.get 17
    local.get 18
    i64.const 32
    i64.shl
    local.tee 18
    i64.mul
    local.tee 17
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 27
    local.get 4
    local.get 28
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 0
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 12
    local.get 2
    local.get 13
    i32.mul
    i32.const 16
    i32.shr_u
    local.tee 1
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 11
    local.get 15
    local.get 16
    i64.const 32
    i64.shl
    local.tee 16
    i64.mul
    i64.const 48
    i64.shr_u
    local.tee 15
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 8
    i32.load16_u offset=4
    local.set 3
    local.get 8
    i32.load16_u offset=6
    local.set 11
    local.get 8
    i32.load16_u offset=2
    local.set 12
    local.get 8
    i32.load16_u
    local.set 13
    local.get 7
    local.get 8
    i32.load16_u offset=14
    local.get 21
    local.get 23
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 8
    i32.load16_u offset=12
    local.get 9
    local.get 29
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 8
    i32.load16_u offset=8
    local.get 10
    local.get 31
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 8
    i32.load16_u offset=10
    local.get 22
    local.get 25
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store offset=8
    local.get 7
    local.get 11
    local.get 18
    local.get 19
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 48
    i64.shl
    local.get 3
    local.get 4
    local.get 5
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 13
    local.get 2
    local.get 6
    i32.mul
    i32.const 16
    i32.shr_u
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    local.get 12
    local.get 16
    local.get 20
    i64.mul
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 16
    i64.shl
    i64.or
    i64.or
    i64.store
    local.get 8
    local.get 24
    i64.const -281474976710656
    i64.and
    local.get 30
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 26
    i64.const 16
    i64.shl
    i64.const 8388608
    i64.add
    i64.const 4294901760
    i64.and
    local.get 32
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.const -36028797018963968
    i64.sub
    i64.store offset=8
    local.get 8
    local.get 17
    i64.const -281474976710656
    i64.and
    local.get 0
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.const 32
    i64.shl
    i64.or
    local.get 15
    i64.const 16
    i64.shl
    i64.const 8388608
    i64.add
    i64.const 4294901760
    i64.and
    local.get 1
    i32.const 128
    i32.add
    i64.extend_i32_u
    i64.const 65535
    i64.and
    i64.or
    i64.or
    i64.const -36028797018963968
    i64.sub
    i64.store)
  ;; Function 9660
  ;; Public source: bw_to_a8(unsigned char*, unsigned char const*, int) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2881
  (func $fn_9660 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 v128 v128 v128 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u
      local.set 14
      i32.const 0
      local.set 1
      local.get 2
      i32.const 16
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 2147483632
        i32.and
        local.set 1
        local.get 14
        i32x4.splat
        local.set 4
        v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
        local.set 5
        v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
        local.set 6
        v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
        local.set 7
        v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
        local.set 8
        loop  ;; label = @3
          local.get 0
          local.get 9
          i32.add
          local.get 4
          i32x4.extract_lane 0
          local.tee 10
          v128.const i32x4 0x00000007 0x00000007 0x00000007 0x00000007
          local.get 8
          i32x4.sub
          local.tee 3
          i32x4.extract_lane 0
          i32.shr_u
          i32x4.splat
          local.get 4
          i32x4.extract_lane 1
          local.tee 11
          local.get 3
          i32x4.extract_lane 1
          i32.shr_u
          i32x4.replace_lane 1
          local.get 4
          i32x4.extract_lane 2
          local.tee 12
          local.get 3
          i32x4.extract_lane 2
          i32.shr_u
          i32x4.replace_lane 2
          local.get 4
          i32x4.extract_lane 3
          local.tee 13
          local.get 3
          i32x4.extract_lane 3
          i32.shr_u
          i32x4.replace_lane 3
          v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.ne
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 10
          v128.const i32x4 0x00000007 0x00000007 0x00000007 0x00000007
          local.get 7
          i32x4.sub
          local.tee 3
          i32x4.extract_lane 0
          i32.shr_u
          i32x4.splat
          local.get 11
          local.get 3
          i32x4.extract_lane 1
          i32.shr_u
          i32x4.replace_lane 1
          local.get 12
          local.get 3
          i32x4.extract_lane 2
          i32.shr_u
          i32x4.replace_lane 2
          local.get 13
          local.get 3
          i32x4.extract_lane 3
          i32.shr_u
          i32x4.replace_lane 3
          v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.ne
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          local.get 10
          v128.const i32x4 0x00000007 0x00000007 0x00000007 0x00000007
          local.get 6
          i32x4.sub
          local.tee 3
          i32x4.extract_lane 0
          i32.shr_u
          i32x4.splat
          local.get 11
          local.get 3
          i32x4.extract_lane 1
          i32.shr_u
          i32x4.replace_lane 1
          local.get 12
          local.get 3
          i32x4.extract_lane 2
          i32.shr_u
          i32x4.replace_lane 2
          local.get 13
          local.get 3
          i32x4.extract_lane 3
          i32.shr_u
          i32x4.replace_lane 3
          v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.ne
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 10
          v128.const i32x4 0x00000007 0x00000007 0x00000007 0x00000007
          local.get 5
          i32x4.sub
          local.tee 3
          i32x4.extract_lane 0
          i32.shr_u
          i32x4.splat
          local.get 11
          local.get 3
          i32x4.extract_lane 1
          i32.shr_u
          i32x4.replace_lane 1
          local.get 12
          local.get 3
          i32x4.extract_lane 2
          i32.shr_u
          i32x4.replace_lane 2
          local.get 13
          local.get 3
          i32x4.extract_lane 3
          i32.shr_u
          i32x4.replace_lane 3
          v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
          v128.and
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.ne
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          i16x8.narrow_i32x4_u
          i8x16.narrow_i16x8_u
          v128.store align=1
          local.get 8
          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
          i32x4.add
          local.set 8
          local.get 7
          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
          i32x4.add
          local.set 7
          local.get 6
          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
          i32x4.add
          local.set 6
          local.get 5
          v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
          i32x4.add
          local.set 5
          local.get 9
          i32.const 16
          i32.add
          local.tee 9
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 2
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.add
        i32.const -1
        i32.const 0
        local.get 14
        i32.const 7
        local.get 1
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        select
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9661
  ;; Public source: lcd_to_a8(unsigned char*, unsigned char const*, int) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2880
  (func $fn_9661 (type 4) (param i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        local.get 2
        i32.add
        i32.lt_u
        local.get 1
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483640
        i32.and
        local.set 7
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.add
          local.get 1
          local.get 6
          i32.const 1
          i32.shl
          i32.add
          v128.load align=2
          local.tee 4
          i32x4.extend_low_i16x8_u
          local.tee 3
          v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
          v128.and
          local.tee 5
          i32.const 2
          i32x4.shr_u
          local.get 3
          i32.const 13
          i32x4.shr_u
          i32x4.add
          local.get 5
          i32.const 3
          i32x4.shl
          i32x4.add
          local.get 3
          i32.const 8
          i32x4.shr_u
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          v128.and
          i32x4.add
          local.get 3
          i32.const 5
          i32x4.shr_u
          v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
          v128.and
          local.tee 3
          i32.const 4
          i32x4.shr_u
          i32x4.add
          local.get 3
          i32.const 2
          i32x4.shl
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          local.get 4
          i32x4.extend_high_i16x8_u
          local.tee 3
          v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
          v128.and
          local.tee 4
          i32.const 2
          i32x4.shr_u
          local.get 3
          i32.const 13
          i32x4.shr_u
          i32x4.add
          local.get 4
          i32.const 3
          i32x4.shl
          i32x4.add
          local.get 3
          i32.const 8
          i32x4.shr_u
          v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
          v128.and
          i32x4.add
          local.get 3
          i32.const 5
          i32x4.shr_u
          v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
          v128.and
          local.tee 3
          i32.const 4
          i32x4.shr_u
          i32x4.add
          local.get 3
          i32.const 2
          i32x4.shl
          i32x4.add
          v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
          v128.and
          i16x8.narrow_i32x4_u
          local.tee 3
          i16x8.extract_lane_u 0
          i32.const 3
          i32.div_u
          i16x8.splat
          local.get 3
          i16x8.extract_lane_u 1
          i32.const 3
          i32.div_u
          i16x8.replace_lane 1
          local.get 3
          i16x8.extract_lane_u 2
          i32.const 3
          i32.div_u
          i16x8.replace_lane 2
          local.get 3
          i16x8.extract_lane_u 3
          i32.const 3
          i32.div_u
          i16x8.replace_lane 3
          local.get 3
          i16x8.extract_lane_u 4
          i32.const 3
          i32.div_u
          i16x8.replace_lane 4
          local.get 3
          i16x8.extract_lane_u 5
          i32.const 3
          i32.div_u
          i16x8.replace_lane 5
          local.get 3
          i16x8.extract_lane_u 6
          i32.const 3
          i32.div_u
          i16x8.replace_lane 6
          local.get 3
          i16x8.extract_lane_u 7
          i32.const 3
          i32.div_u
          i16x8.replace_lane 7
          local.get 3
          i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
          v128.store64_lane align=1 0
          local.get 6
          i32.const 8
          i32.add
          local.tee 6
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
        local.get 0
        local.get 7
        i32.add
        local.get 1
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 6
        i32.const 31
        i32.and
        local.tee 8
        i32.const 2
        i32.shr_u
        local.get 6
        i32.const 13
        i32.shr_u
        i32.add
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        local.get 6
        i32.const 8
        i32.shr_u
        i32.const 248
        i32.and
        i32.add
        local.get 6
        i32.const 5
        i32.shr_u
        i32.const 63
        i32.and
        local.tee 6
        i32.const 4
        i32.shr_u
        i32.add
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        i32.const 3
        i32.div_u
        i32.store8
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9662
  ;; Public source: argb32_to_a8(unsigned char*, unsigned char const*, int) | src/core/SkMaskBlurFilter.cpp | match: exact
  ;; Initial table slot: 2879
  (func $fn_9662 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 12
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.gt_u
        if  ;; label = @3
          local.get 1
          local.get 0
          local.get 2
          i32.add
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 2147483644
        i32.and
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.add
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          v128.load align=4
          i32.const 24
          i32x4.shr_u
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
          v128.store32_lane align=1 0
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      local.set 3
      local.get 2
      i32.const 3
      i32.and
      local.tee 6
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.add
          local.get 1
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load8_u offset=3
          i32.store8
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 2
      i32.sub
      i32.const -3
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.add
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load8_u offset=3
        i32.store8
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        local.tee 4
        i32.add
        local.get 1
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load8_u offset=3
        i32.store8
        local.get 0
        local.get 3
        i32.const 2
        i32.add
        local.tee 4
        i32.add
        local.get 1
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load8_u offset=3
        i32.store8
        local.get 0
        local.get 3
        i32.const 3
        i32.add
        local.tee 4
        i32.add
        local.get 1
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load8_u offset=3
        i32.store8
        local.get 3
        i32.const 4
        i32.add
        local.tee 3
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 9663
  ;; Public source: SkBlockMemoryStream::getMemoryBase() | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 69
  (func $fn_9663 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    i32.load offset=8
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 0
    local.get 0
    i32.const 12
    i32.add
    local.get 0
    i32.load
    select)
  ;; Function 9664
  ;; Public source: SkBlockMemoryStream::move(long) | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 67
  (func $fn_9664 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=16
    local.get 1
    i32.add
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 3))
  ;; Function 9665
  ;; Public source: SkBlockMemoryStream::seek(unsigned long) | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 66
  (func $fn_9665 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 2
    local.get 1
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      local.get 1
      local.get 2
      i32.sub
      local.tee 1
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      local.get 1
      i32.eq
      return
    end
    local.get 0
    i32.load offset=20
    local.tee 3
    local.get 2
    local.get 1
    i32.sub
    local.tee 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      local.get 3
      local.get 2
      i32.sub
      i32.store offset=20
      i32.const 1
      return
    end
    i32.const 0
    local.set 2
    local.get 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      local.get 1
      i32.eq
    else
      i32.const 0
    end)
  ;; Function 9666
  ;; Public source: SkContourMeasure::~SkContourMeasure() | match: likely
  ;; Initial table slot: 2877
  (func $fn_9666 (type 0) (param i32)
    local.get 0
    i32.const 937452
    i32.store
    local.get 0
    i32.const 24
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 8
    i32.add
    call $fn_264
    drop
    local.get 0
    call $free)
  ;; Function 9667
  ;; Public source: SkContourMeasure::~SkContourMeasure() | src/core/SkContourMeasure.cpp | match: exact
  ;; Initial table slot: 2876
  (func $fn_9667 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 937452
    i32.store
    local.get 0
    i32.const 24
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 8
    i32.add
    call $fn_264
    drop
    local.get 0)
  ;; Function 9668
  ;; Public source: SkBlockMemoryStream::rewind() | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 64
  (func $fn_9668 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    i32.load offset=8
    local.set 1
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    local.get 0
    local.get 1
    i32.store offset=8
    i32.const 1)
  ;; Function 9669
  ;; Public source: SkGaussianColorFilter::getTypeName() const | src/effects/colorfilters/SkGaussianColorFilter.cpp | match: exact
  ;; Initial table slot: 2871
  (func $fn_9669 (type 1) (param i32) (result i32)
    i32.const 40025)
  ;; Function 9670
  ;; Initial table slot: 2870
  (func $fn_9670 (type 1) (param i32) (result i32)
    i32.const 2868)
  ;; Function 9671
  ;; Initial table slot: 2868
  (func $fn_9671 (type 2) (param i32 i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 937388
    i32.store
    local.get 0
    local.get 1
    i32.store)
  ;; Function 9672
  ;; Public source: SkGaussianColorFilter::appendStages(SkStageRec const&, bool) const | src/effects/colorfilters/SkGaussianColorFilter.cpp | match: exact
  ;; Initial table slot: 2873
  (func $fn_9672 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    i32.load
    i32.const 198
    i32.const 0
    call $via_image_encode_to_bytes_227
    i32.const 1)
  ;; Function 9673
  ;; Public source: SkBaseShadowTessellator::~SkBaseShadowTessellator() | src/utils/SkShadowTessellator.cpp | match: exact
  ;; Initial table slot: 2864
  (func $fn_9673 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 937340
    i32.store
    local.get 0
    i32.const 112
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 96
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 80
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const -64
    i32.sub
    call $fn_264
    drop
    local.get 0
    i32.const 48
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 32
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 16
    i32.add
    call $fn_264
    drop
    local.get 0)
  ;; Function 9674
  ;; Public source: SkBlockMemoryStream::isAtEnd() const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 63
  (func $fn_9674 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load offset=12
    i32.eq)
  ;; Function 9675
  ;; Public source: SkBlockMemoryStream::peek(void*, unsigned long) const | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 62
  (func $fn_9675 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      i32.sub
      local.tee 4
      local.get 2
      local.get 2
      local.get 4
      i32.gt_u
      select
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.load offset=4
      local.get 4
      local.get 0
      i32.load offset=20
      i32.add
      i32.const 12
      i32.add
      local.tee 0
      i32.sub
      local.tee 3
      local.get 2
      local.get 3
      i32.lt_u
      select
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 3
        memory.copy
      end
      local.get 2
      local.get 3
      i32.sub
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 4
        i32.load
        local.tee 4
        i32.load offset=4
        local.get 4
        i32.const 12
        i32.add
        local.tee 5
        i32.sub
        local.tee 3
        local.get 0
        local.get 3
        i32.lt_u
        select
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 5
          local.get 3
          memory.copy
        end
        local.get 1
        local.get 3
        i32.add
        local.set 1
        local.get 0
        local.get 3
        i32.sub
        local.tee 0
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 9676
  ;; Public source: SkBlockMemoryStream::read(void*, unsigned long) | src/core/SkStream.cpp | match: exact
  ;; Initial table slot: 61
  (func $fn_9676 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 4
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=12
    local.tee 5
    local.get 0
    i32.load offset=16
    local.tee 3
    i32.sub
    local.get 2
    local.get 2
    local.get 3
    i32.add
    local.get 5
    i32.gt_u
    select
    local.set 5
    local.get 4
    i32.load offset=4
    local.get 0
    i32.load offset=20
    local.get 4
    i32.const 12
    i32.add
    i32.add
    local.tee 2
    i32.sub
    local.set 4
    local.get 1
    if (result i32)  ;; label = @1
      local.get 4
      local.get 5
      local.get 4
      local.get 5
      i32.lt_u
      select
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 3
        memory.copy
      end
      local.get 1
      local.get 3
      i32.add
    else
      i32.const 0
    end
    local.set 1
    block  ;; label = @1
      local.get 4
      local.get 5
      local.tee 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.load
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 2
      if  ;; label = @2
        local.get 3
        local.get 4
        i32.sub
        local.set 3
        loop  ;; label = @3
          local.get 2
          i32.load offset=4
          local.get 2
          i32.const 12
          i32.add
          local.tee 2
          i32.sub
          local.set 6
          local.get 1
          if (result i32)  ;; label = @4
            local.get 6
            local.get 3
            local.get 3
            local.get 6
            i32.gt_u
            select
            local.tee 4
            if  ;; label = @5
              local.get 1
              local.get 2
              local.get 4
              memory.copy
            end
            local.get 1
            local.get 4
            i32.add
          else
            i32.const 0
          end
          local.set 1
          local.get 3
          local.get 6
          i32.le_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=8
          i32.load
          local.set 2
          local.get 0
          i32.const 0
          i32.store offset=20
          local.get 0
          local.get 2
          i32.store offset=8
          local.get 3
          local.get 6
          i32.sub
          local.set 3
          local.get 2
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      return
    end
    local.get 0
    local.get 0
    i32.load offset=20
    local.get 3
    i32.add
    i32.store offset=20
    local.get 0
    local.get 0
    i32.load offset=16
    local.get 5
    i32.add
    i32.store offset=16
    local.get 5)
  ;; Function 9677
  ;; Public source: SkBlockMemoryStream::~SkBlockMemoryStream() | match: likely
  ;; Initial table slot: 60
  (func $fn_9677 (type 0) (param i32)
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
    local.get 0
    call $free)
  ;; Function 9678
  ;; Initial table slot: 2863
  (func $fn_9678 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    call $via_picture_recorder_make_1746
    local.set 4
    local.get 3
    local.get 1
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    block  ;; label = @1
      local.get 4
      local.get 3
      call $via_picture_recorder_begin_recording_2043
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=2620
      local.set 5
      local.get 2
      local.get 5
      i32.const 1
      i32.add
      i32.store offset=2620
      local.get 2
      i32.load offset=2596
      local.tee 6
      local.get 6
      i32.load offset=76
      i32.const 1
      i32.add
      i32.store offset=76
      local.get 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
      local.get 2
      local.get 5
      call $fn_578
    end
    local.get 0
    local.get 4
    call $via_picture_recorder_finish_2522
    local.get 4
    call $via_picture_recorder_dispose_1117
    drop
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
