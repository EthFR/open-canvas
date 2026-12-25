  ;; Function 6400
  (func $fn_6400 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    br_table 3 (;@5;) 0 (;@8;) 1 (;@7;) 2 (;@6;) 4 (;@4;) 6 (;@2;) 5 (;@3;)
                  end
                  i32.const 1839380
                  br 6 (;@1;)
                end
                i32.const 1839404
                br 5 (;@1;)
              end
              i32.const 1839428
              br 4 (;@1;)
            end
            i32.const 1839452
            br 3 (;@1;)
          end
          i32.const 1839476
          br 2 (;@1;)
        end
        local.get 2
        i32.const 174
        i32.store offset=4
        local.get 2
        i32.const 45108
        i32.store
        i32.const 124422
        local.get 2
        call $fn_231
        unreachable
      end
      i32.const 1839356
    end
    local.set 1
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 0
    i32.load8_u offset=12
    local.get 1
    i32.eqz
    i32.and
    i32.store8 offset=12)
  ;; Function 6401
  ;; Initial table slot: 7321
  (func $fn_6401 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load offset=8
    i32.load offset=120
    local.set 8
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    local.tee 4
    i32.load offset=1972
    local.tee 0
    i32.const 2
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.sub
      local.set 3
      i32.const 0
      local.set 0
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.tee 1
          i32.const 1
          i32.add
          local.tee 0
          local.get 4
          i32.load offset=1972
          i32.lt_s
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.const 10
            i32.add
            local.tee 5
            local.get 3
            local.get 5
            i32.lt_s
            select
            local.set 9
            local.get 4
            i32.load offset=1968
            local.get 1
            i32.const 72
            i32.mul
            i32.add
            local.set 3
            local.get 0
            local.set 1
            loop  ;; label = @5
              local.get 4
              i32.load offset=100
              local.set 10
              local.get 4
              i32.load offset=1980
              local.set 11
              local.get 7
              local.get 4
              i32.load offset=1968
              local.get 1
              i32.const 72
              i32.mul
              i32.add
              local.tee 5
              i32.load offset=8
              local.tee 12
              i32.store offset=12
              local.get 5
              i32.load offset=52
              local.set 13
              local.get 7
              local.get 12
              i32.store offset=8
              local.get 3
              local.get 5
              local.get 7
              i32.const 8
              i32.add
              local.get 5
              i32.const 12
              i32.add
              local.get 13
              local.get 5
              i32.const 56
              i32.add
              local.get 8
              local.get 11
              i32.const 4
              i32.add
              local.get 10
              call $fn_6407
              if  ;; label = @6
                local.get 3
                i32.load
                local.set 9
                local.get 3
                i32.const 0
                i32.store
                local.get 5
                i32.load
                local.set 1
                local.get 5
                local.get 9
                i32.store
                local.get 1
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 5
                local.get 3
                i32.load offset=4
                i32.store offset=4
                local.get 3
                i32.const 0
                i32.store offset=4
                local.get 5
                local.get 3
                v128.load offset=56 align=4
                v128.store offset=56 align=4
                local.get 3
                i32.load offset=12
                local.set 1
                local.get 3
                i32.const 0
                i32.store offset=12
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 12816
                      i32.store16 offset=20
                      local.get 3
                      i32.const 0
                      i32.store offset=16
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 3
                    i32.const 12816
                    i32.store16 offset=20
                    local.get 3
                    i32.const 0
                    i32.store offset=16
                    local.get 3
                    i32.load offset=12
                    br_if 1 (;@7;)
                  end
                  local.get 3
                  i64.const 2305843009750564864
                  i64.store offset=40 align=4
                  local.get 3
                  v128.const i32x4 0x00000000 0x00000000 0xe0000000 0xe0000000
                  v128.store offset=24 align=4
                end
                local.get 3
                i32.load offset=52
                local.tee 1
                i32.eqz
                br_if 3 (;@3;)
                local.get 1
                i32.load offset=52
                local.tee 3
                i32.eqz
                br_if 3 (;@3;)
                local.get 1
                i32.const 0
                i32.store offset=52
                local.get 3
                local.get 3
                i32.load
                i32.load offset=4
                call_indirect (type 0)
                br 3 (;@3;)
              end
              block  ;; label = @6
                local.get 3
                f32.load offset=64
                local.get 5
                f32.load offset=56
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                f32.load offset=68
                local.get 5
                f32.load offset=60
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                f32.load offset=64
                local.get 3
                f32.load offset=56
                f32.gt
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                f32.load offset=68
                local.get 3
                f32.load offset=60
                f32.gt
                br_if 3 (;@3;)
              end
              local.get 1
              local.get 9
              i32.ge_s
              br_if 2 (;@3;)
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 4
              i32.load offset=1972
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          unreachable
        end
        local.get 0
        local.get 4
        i32.load offset=1972
        i32.const 1
        i32.sub
        local.tee 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    i32.const 0
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load offset=1972
        local.get 4
        i32.load offset=112
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 6
        i32.const 24
        i32.add
        local.tee 0
        local.get 4
        i32.load offset=24
        i32.load
        call $fn_486
        local.get 6
        i64.const 0
        i64.store offset=8 align=4
        local.get 6
        local.get 6
        i32.load offset=28
        f32.convert_i32_s
        f32.store offset=20
        local.get 6
        local.get 6
        i32.load offset=24
        f32.convert_i32_s
        f32.store offset=16
        local.get 6
        i32.const 8
        i32.add
        local.get 4
        i32.const 1996
        i32.add
        call $fn_329
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        f32.load offset=8
        local.set 15
        local.get 6
        f32.load offset=12
        local.set 16
        local.get 6
        f32.load offset=16
        local.set 17
        local.get 4
        local.get 6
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
        i32.store offset=2024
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
        i32.store offset=2020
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
        i32.store offset=2016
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
        i32.store offset=2012
        local.get 4
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=108
        local.set 5
        local.get 0
        local.get 4
        i32.load offset=24
        i32.load
        call $fn_486
        local.get 4
        i32.load offset=2020
        local.set 7
        local.get 4
        i32.load offset=2016
        local.set 0
        local.get 4
        i32.load offset=2024
        local.set 3
        local.get 6
        i32.load offset=28
        local.set 8
        local.get 2
        local.get 4
        i32.load offset=2012
        local.tee 4
        i32.store
        local.get 2
        local.get 8
        local.get 3
        i32.sub
        local.get 0
        local.get 5
        i32.const 1
        i32.eq
        select
        local.tee 5
        i32.store offset=4
        local.get 2
        i64.const -2147483647
        i64.const 2147483647
        local.get 7
        local.get 4
        i32.sub
        i64.extend_i32_s
        local.get 4
        i64.extend_i32_s
        i64.add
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
        local.get 2
        i64.const -2147483647
        i64.const 2147483647
        local.get 5
        i64.extend_i32_s
        local.get 3
        local.get 0
        i32.sub
        i64.extend_i32_s
        i64.add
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
      end
      local.get 6
      i32.const 32
      i32.add
      global.set 0
      local.get 1
      return
    end
    unreachable)
  ;; Function 6402
  ;; Public source: skia_private::TArray<GrTextureProxy*, true>::move_back_n(int, GrTextureProxy**) | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  (func $fn_6402 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.sub
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 4
        br 1 (;@1;)
      end
      i32.const 1073741823
      local.get 3
      i32.sub
      local.get 1
      i32.lt_s
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 6
      i64.const 1073741823
      i64.store offset=24
      local.get 6
      i32.const 4
      i32.store offset=16
      local.get 6
      i32.const 8
      i32.add
      local.get 6
      i32.const 16
      i32.add
      local.get 1
      local.get 3
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 6
      i32.load offset=12
      local.set 5
      local.get 6
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load
        local.get 3
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 5
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 3
    end
    local.get 0
    local.get 1
    local.get 3
    i32.add
    i32.store offset=4
    local.get 4
    local.get 3
    i32.const 2
    i32.shl
    local.tee 0
    i32.add
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        i32.add
        local.get 2
        i32.sub
        i32.const 16
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 2147483644
        i32.and
        local.set 3
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          local.get 2
          local.get 4
          i32.add
          v128.load align=4
          v128.store align=4
          local.get 0
          i32.const 4
          i32.add
          local.tee 0
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        local.get 3
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 3
      local.set 0
      local.get 1
      i32.const 3
      i32.and
      local.tee 4
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 0
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          local.get 2
          local.get 7
          i32.add
          i32.load
          i32.store
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 1
      i32.sub
      i32.const -3
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        local.get 0
        i32.const 2
        i32.shl
        local.tee 3
        i32.add
        local.get 2
        local.get 3
        i32.add
        i32.load
        i32.store
        local.get 5
        local.get 3
        i32.const 4
        i32.add
        local.tee 4
        i32.add
        local.get 2
        local.get 4
        i32.add
        i32.load
        i32.store
        local.get 5
        local.get 3
        i32.const 8
        i32.add
        local.tee 4
        i32.add
        local.get 2
        local.get 4
        i32.add
        i32.load
        i32.store
        local.get 5
        local.get 3
        i32.const 12
        i32.add
        local.tee 3
        i32.add
        local.get 2
        local.get 3
        i32.add
        i32.load
        i32.store
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6403
  ;; Public source: skgpu::ganesh::OpsTask::onExecute(GrOpFlushState*) | src/gpu/ganesh/ops/OpsTask.cpp | match: likely
  ;; Initial table slot: 7326
  (func $fn_6403 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128 v128 v128)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=28
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.load offset=24
      i32.load
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=20
      call_indirect (type 1)
      local.tee 3
      i32.store offset=172
      local.get 4
      i32.const 1839264
      i32.store offset=120
      local.get 4
      i32.const 1839264
      i32.store offset=144
      local.get 4
      local.get 4
      i32.const 120
      i32.add
      i32.store offset=136
      local.get 4
      local.get 4
      i32.const 172
      i32.add
      local.tee 5
      i32.store offset=124
      local.get 4
      local.get 4
      i32.const 144
      i32.add
      i32.store offset=160
      local.get 4
      local.get 5
      i32.store offset=148
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=1972
            local.get 1
            i32.load offset=112
            i32.or
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i64.load32_s offset=2020
            local.get 1
            i64.load32_s offset=2012
            i64.sub
            local.tee 16
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 1
            i64.load32_s offset=2024
            local.get 1
            i64.load32_s offset=2016
            i64.sub
            local.tee 17
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            local.get 16
            local.get 17
            i64.or
            i64.const 2147483648
            i64.lt_u
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 257
          i32.store16 align=1
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=204
        i32.load offset=8
        local.set 11
        local.get 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=8
        local.tee 5
        if (result i32)  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          local.set 7
          local.get 4
          i32.load offset=172
        else
          local.get 3
        end
        i32.load8_u offset=5
        if  ;; label = @3
          local.get 2
          i32.load offset=208
          local.set 8
          local.get 1
          i32.load8_u offset=104
          local.set 9
          global.get 0
          i32.const 304
          i32.sub
          local.tee 6
          global.set 0
          block (result i32)  ;; label = @4
            i32.const 1
            local.get 7
            i32.const 8
            i32.const 4
            local.get 9
            select
            i32.add
            i32.load
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 7
                    i32.load
                    local.tee 3
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    i32.load offset=112
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 9
                    local.get 3
                    i32.load offset=16
                    call_indirect (type 3)
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i64.const 0
                    i64.store offset=192 align=4
                    local.get 6
                    i64.const 0
                    i64.store offset=160 align=4
                    local.get 6
                    local.get 6
                    i32.const 160
                    i32.add
                    local.tee 13
                    i32.store offset=156
                    local.get 8
                    i32.load offset=4
                    local.set 5
                    local.get 6
                    i32.const 200
                    i32.add
                    local.tee 3
                    local.get 7
                    local.get 7
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    local.tee 10
                    local.get 10
                    i32.load
                    i32.load offset=44
                    call_indirect (type 2)
                    local.get 6
                    i32.const 48
                    i32.add
                    local.get 5
                    local.get 3
                    local.get 5
                    i32.load
                    i32.load offset=108
                    call_indirect (type 4)
                    local.get 3
                    i32.load8_u offset=80
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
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
                    local.get 6
                    i32.load8_u offset=144
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 7
                    local.get 7
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    local.tee 5
                    i32.add
                    local.tee 12
                    i32.load8_u offset=152
                    local.set 14
                    local.get 7
                    i32.load offset=12
                    local.set 10
                    block  ;; label = @9
                      local.get 9
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 10
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 8
                      i32.load offset=8
                      local.set 5
                      local.get 3
                      local.get 12
                      local.get 12
                      i32.load
                      i32.load offset=44
                      call_indirect (type 2)
                      local.get 5
                      local.get 3
                      local.get 5
                      i32.load
                      i32.load offset=24
                      call_indirect (type 3)
                      local.tee 10
                      local.get 5
                      i32.load offset=60
                      local.tee 5
                      local.get 5
                      local.get 10
                      i32.gt_s
                      select
                      local.set 10
                      local.get 3
                      i32.load8_u offset=80
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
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
                      local.get 7
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      local.set 5
                    end
                    local.get 8
                    i32.load offset=8
                    local.get 6
                    local.get 5
                    local.get 7
                    i32.add
                    i64.load offset=140 align=4
                    local.tee 16
                    i64.store offset=8
                    local.get 6
                    local.get 16
                    i64.store offset=40
                    local.get 6
                    i32.const 48
                    i32.add
                    local.get 6
                    i32.const 8
                    i32.add
                    i32.const 1
                    local.get 10
                    local.get 14
                    i32.const 1
                    i32.and
                    local.get 6
                    i32.const 156
                    i32.add
                    local.tee 12
                    call $fn_3864
                    local.get 6
                    i32.const 200
                    i32.add
                    local.tee 3
                    local.get 8
                    local.get 12
                    call $fn_883
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=200
                      local.tee 5
                      br_if 0 (;@9;)
                      local.get 8
                      i32.load offset=4
                      local.set 5
                      local.get 3
                      local.get 7
                      local.get 7
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      i32.add
                      local.tee 14
                      local.get 14
                      i32.load
                      i32.load offset=44
                      call_indirect (type 2)
                      local.get 6
                      local.get 7
                      local.get 7
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      i32.add
                      i64.load offset=140 align=4
                      local.tee 16
                      i64.store offset=24
                      local.get 5
                      i32.load
                      i32.load offset=104
                      local.set 14
                      local.get 6
                      local.get 16
                      i64.store
                      local.get 6
                      i32.const 36
                      i32.add
                      local.get 5
                      local.get 3
                      local.get 6
                      local.get 10
                      local.get 14
                      call_indirect (type 9)
                      local.get 6
                      i32.load offset=36
                      local.set 5
                      local.get 6
                      i32.const 0
                      i32.store offset=36
                      local.get 3
                      i32.load8_u offset=80
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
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
                      local.get 5
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 8
                      i32.load
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 12
                      call $fn_1586
                    end
                    local.get 6
                    local.get 5
                    i32.store offset=20
                    i32.const 8
                    i32.const 4
                    local.get 9
                    select
                    local.set 3
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=20
                      local.tee 5
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        local.get 7
                        i32.add
                        i32.load
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 7
                      local.get 5
                      local.get 9
                      local.get 7
                      i32.load
                      i32.load offset=36
                      call_indirect (type 5)
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.load offset=20
                      local.set 5
                      local.get 6
                      i32.const 0
                      i32.store offset=20
                      local.get 3
                      local.get 7
                      i32.add
                      local.tee 8
                      i32.load
                      local.set 3
                      local.get 8
                      local.get 5
                      i32.store
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      call $fn_241
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=20
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      call $fn_241
                    end
                    local.get 6
                    i32.const 48
                    i32.add
                    local.tee 3
                    i32.load8_u offset=80
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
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
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=192
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=4
                      local.tee 5
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=12
                        local.get 3
                        i32.load offset=8
                        local.get 5
                        call_indirect (type 2)
                      end
                      local.get 3
                      call $free
                    end
                    local.get 6
                    i32.load offset=156
                    local.tee 3
                    local.get 13
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 3
                    call $free_if_nonzero_208
                  end
                  local.get 7
                  i32.const 8
                  i32.const 4
                  local.get 9
                  select
                  i32.add
                  i32.load
                  i32.const 0
                  i32.ne
                  br 3 (;@4;)
                end
                local.get 6
                i32.const 48
                i32.add
                local.tee 3
                i32.load8_u offset=80
                i32.const 1
                i32.eq
                if  ;; label = @7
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
                block  ;; label = @7
                  local.get 6
                  i32.load offset=192
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=4
                  local.tee 5
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=12
                    local.get 3
                    i32.load offset=8
                    local.get 5
                    call_indirect (type 2)
                  end
                  local.get 3
                  call $free
                end
                local.get 6
                i32.load offset=156
                local.tee 3
                local.get 13
                i32.eq
                br_if 1 (;@5;)
                local.get 3
                call $free_if_nonzero_208
                br 1 (;@5;)
              end
              local.get 6
              i32.const 48
              i32.add
              local.tee 3
              i32.load8_u offset=80
              i32.const 1
              i32.eq
              if  ;; label = @6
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
              block  ;; label = @6
                local.get 6
                i32.const 156
                i32.add
                local.tee 5
                i32.load offset=36
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=4
                local.tee 8
                if  ;; label = @7
                  local.get 3
                  i32.load offset=12
                  local.get 3
                  i32.load offset=8
                  local.get 8
                  call_indirect (type 2)
                end
                local.get 3
                call $free
              end
              local.get 5
              i32.load
              local.tee 3
              local.get 5
              i32.const 4
              i32.add
              i32.ne
              if  ;; label = @6
                local.get 3
                call $free_if_nonzero_208
              end
            end
            i32.const 0
          end
          local.get 6
          i32.const 304
          i32.add
          global.set 0
          i32.eqz
          if  ;; label = @4
            i32.const 117218
            i32.const 0
            call $fn_231
            local.get 0
            i32.const 1
            i32.store16 align=1
            br 2 (;@2;)
          end
          local.get 7
          i32.const 8
          i32.const 4
          local.get 1
          i32.load8_u offset=104
          select
          i32.add
          i32.load
          local.set 6
        end
        local.get 4
        local.get 1
        i32.const 2012
        i32.add
        v128.load align=4
        v128.store offset=104 align=8
        local.get 7
        local.get 7
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=144
        local.set 9
        local.get 1
        i32.load offset=108
        local.set 3
        local.get 4
        local.get 4
        v128.load64_zero offset=104
        local.tee 20
        v128.store32_lane offset=88 0
        local.get 4
        local.get 9
        local.get 4
        i32.load offset=116
        i32.sub
        local.get 20
        i32x4.extract_lane 1
        local.get 3
        i32.const 1
        i32.eq
        select
        local.tee 10
        i32.store offset=92
        local.get 4
        local.get 4
        i32.const 112
        i32.add
        v128.load64_zero
        local.get 20
        i32x4.sub
        i64x2.extend_low_i32x4_s
        local.get 20
        local.get 10
        i32x4.replace_lane 1
        i64x2.extend_low_i32x4_s
        local.tee 21
        i64x2.add
        local.tee 19
        v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
        local.get 19
        v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
        i64x2.lt_s
        v128.bitselect
        local.tee 19
        v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
        local.get 19
        v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
        i64x2.gt_s
        v128.bitselect
        local.tee 19
        v128.store32_lane offset=100 2
        local.get 4
        local.get 19
        v128.store32_lane offset=96 0
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=132
                    br_table 0 (;@8;) 1 (;@7;) 3 (;@5;) 7 (;@1;)
                  end
                  i32.const 2
                  local.set 5
                  local.get 6
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 11
                  i32.load offset=16
                  local.tee 8
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 11
                i32.load offset=16
                local.set 8
              end
              local.get 8
              i32.const 1048576
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              i32.const 1
              local.set 5
              br 2 (;@3;)
            end
            local.get 11
            i32.load offset=16
            local.set 8
          end
          block  ;; label = @4
            local.get 8
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 19
                  local.get 21
                  i64x2.sub
                  local.tee 21
                  i64x2.extract_lane 0
                  local.tee 16
                  i64.const 0
                  i64.le_s
                  br_if 0 (;@7;)
                  local.get 21
                  i64x2.extract_lane 1
                  local.tee 17
                  i64.const 0
                  i64.le_s
                  br_if 0 (;@7;)
                  local.get 16
                  local.get 17
                  i64.or
                  i64.const 2147483648
                  i64.lt_u
                  br_if 1 (;@6;)
                end
                local.get 6
                i64.load32_s offset=184
                local.get 6
                i64.load32_s offset=176
                i64.sub
                local.tee 16
                local.get 6
                i64.load32_s offset=180
                local.get 6
                i64.load32_s offset=172
                i64.sub
                local.tee 17
                i64.or
                local.set 18
                br 2 (;@4;)
              end
              local.get 6
              i32.load offset=184
              local.tee 5
              i64.extend_i32_s
              local.get 6
              i32.load offset=176
              local.tee 8
              i64.extend_i32_s
              i64.sub
              local.tee 16
              local.get 6
              i32.load offset=180
              local.tee 11
              i64.extend_i32_s
              local.get 6
              i32.load offset=172
              local.tee 13
              i64.extend_i32_s
              i64.sub
              local.tee 17
              i64.or
              local.set 18
              local.get 11
              local.get 19
              i32x4.extract_lane 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 8
              local.get 10
              i32.gt_s
              br_if 1 (;@4;)
              local.get 13
              local.get 20
              i32x4.extract_lane 0
              i32.gt_s
              br_if 1 (;@4;)
              local.get 17
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 16
              i64.const 0
              i64.le_s
              br_if 1 (;@4;)
              local.get 18
              i64.const 2147483647
              i64.gt_u
              br_if 1 (;@4;)
              local.get 5
              local.get 19
              i32x4.extract_lane 2
              i32.lt_s
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 5
            br 1 (;@3;)
          end
          i32.const 1
          local.set 15
          block  ;; label = @4
            local.get 18
            i64.const 2147483647
            i64.gt_u
            br_if 0 (;@4;)
            local.get 16
            i64.const 0
            i64.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.set 5
            local.get 17
            i64.const 0
            i64.le_s
            br_if 1 (;@3;)
            local.get 4
            local.get 6
            v128.load offset=172 align=4
            v128.store offset=8 align=8
            local.get 4
            i32.const 88
            i32.add
            local.tee 3
            local.get 4
            i32.const 8
            i32.add
            local.tee 5
            call $fn_576
            local.get 4
            local.get 7
            local.get 7
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i64.load offset=140 align=4
            local.tee 16
            i64.store32 offset=16
            local.get 4
            i64.const 0
            i64.store offset=8 align=4
            local.get 4
            local.get 16
            i64.const 32
            i64.shr_u
            i64.store32 offset=20
            local.get 3
            local.get 3
            local.get 5
            call $fn_248
            drop
            local.get 1
            i32.load offset=108
            local.set 3
            local.get 4
            local.get 4
            i32.load offset=88
            local.tee 7
            i32.store offset=104
            local.get 4
            i64.const -2147483647
            i64.const 2147483647
            local.get 4
            i32.load offset=96
            local.get 7
            i32.sub
            i64.extend_i32_s
            local.get 7
            i64.extend_i32_s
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
            i64.store32 offset=112
            local.get 4
            local.get 9
            local.get 4
            i32.load offset=100
            local.tee 7
            i32.sub
            local.get 4
            i32.load offset=92
            local.tee 5
            local.get 3
            i32.const 1
            i32.eq
            select
            local.tee 8
            i32.store offset=108
            local.get 4
            i64.const -2147483647
            i64.const 2147483647
            local.get 8
            i64.extend_i32_s
            local.get 7
            local.get 5
            i32.sub
            i64.extend_i32_s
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
            i64.store32 offset=116
          end
          i32.const 1
          local.set 5
        end
        local.get 2
        i32.load offset=204
        local.set 8
        i32.const 0
        local.set 7
        local.get 4
        i32.load offset=172
        local.tee 9
        local.get 9
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=8
        local.tee 9
        if  ;; label = @3
          local.get 9
          local.get 9
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          local.set 7
          local.get 1
          i32.load offset=108
          local.set 3
        end
        local.get 1
        i32.load offset=164
        local.set 9
        local.get 1
        i32.load8_u offset=104
        local.set 10
        local.get 1
        i32.load offset=112
        local.set 11
        local.get 4
        i32.const 0
        i32.store offset=12
        local.get 4
        local.get 11
        i32.store offset=8
        local.get 4
        local.get 1
        v128.load offset=116 align=4
        v128.store offset=16 align=4
        local.get 4
        i32.const 0
        i32.store offset=80
        local.get 4
        local.get 5
        i32.store offset=76
        local.get 8
        local.get 8
        i32.load offset=68
        i32.const 1
        i32.add
        i32.store offset=68
        local.get 8
        local.get 7
        local.get 10
        local.get 6
        local.get 3
        local.get 4
        i32.const 104
        i32.add
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 76
        i32.add
        local.get 1
        i32.const 1984
        i32.add
        local.get 9
        local.get 8
        i32.load
        i32.load offset=224
        call_indirect (type 37)
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store16 align=1
          br 1 (;@2;)
        end
        local.get 15
        if  ;; label = @3
          local.get 6
          local.get 4
          v128.load offset=88 align=4
          v128.store offset=172 align=4
        end
        local.get 2
        local.get 3
        i32.store offset=216
        local.get 3
        i32.const 1
        i32.store offset=24
        local.get 3
        local.get 3
        i32.load
        i32.load offset=16
        call_indirect (type 0)
        local.get 1
        i32.load offset=28
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=24
        i32.load
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 1
        i32.load offset=108
        local.set 6
        local.get 4
        local.get 1
        i32.load16_u offset=106
        i32.store16 offset=84
        local.get 4
        local.get 6
        i32.store offset=80
        local.get 4
        local.get 7
        i32.store offset=76
        i32.const 1
        local.set 6
        local.get 1
        i32.load offset=1972
        local.tee 5
        if  ;; label = @3
          local.get 1
          i32.load offset=1968
          local.tee 7
          local.get 5
          i32.const 72
          i32.mul
          i32.add
          local.set 9
          local.get 4
          i32.const 28
          i32.add
          local.set 10
          loop  ;; label = @4
            local.get 7
            i32.load
            local.tee 5
            if  ;; label = @5
              local.get 1
              i32.load offset=112
              local.set 11
              local.get 1
              i32.load offset=164
              local.set 13
              local.get 1
              i32.load8_u offset=104
              local.set 8
              local.get 7
              i32.load offset=52
              local.set 12
              local.get 4
              local.get 5
              i32.store offset=8
              local.get 4
              local.get 4
              i32.const 76
              i32.add
              i32.store offset=12
              local.get 4
              i32.load offset=76
              local.tee 5
              if (result i32)  ;; label = @6
                local.get 5
                local.get 5
                i32.load
                i32.load offset=20
                call_indirect (type 1)
              else
                i32.const 0
              end
              local.set 5
              local.get 4
              i32.const 0
              i32.store offset=64
              local.get 4
              i64.const 2305843009750564864
              i64.store offset=56 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0xe0000000 0xe0000000
              v128.store offset=40 align=4
              local.get 4
              i32.const 12816
              i32.store16 offset=36
              local.get 4
              i64.const 0
              i64.store offset=28 align=4
              local.get 4
              local.get 12
              i32.store offset=24
              local.get 4
              local.get 8
              i32.store8 offset=20
              local.get 4
              local.get 5
              i32.store offset=16
              block  ;; label = @6
                local.get 10
                local.get 7
                i32.const 12
                i32.add
                i32.eq
                br_if 0 (;@6;)
                local.get 7
                i32.load offset=12
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
                local.get 4
                i32.load offset=28
                local.set 5
                local.get 4
                local.get 8
                i32.store offset=28
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                local.get 5
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 4
              local.get 7
              i32.load offset=16
              i32.store offset=32
              local.get 4
              local.get 7
              i32.load16_u offset=20
              i32.store16 offset=36
              local.get 4
              local.get 7
              i64.load offset=24 align=4
              i64.store offset=40 align=4
              local.get 4
              local.get 7
              v128.load offset=32 align=4
              v128.store offset=48 align=4
              local.get 7
              i32.load offset=48
              local.set 5
              local.get 4
              local.get 13
              i32.store offset=68
              local.get 4
              local.get 11
              i32.store offset=72
              local.get 4
              local.get 5
              i32.store offset=64
              local.get 2
              local.get 4
              i32.const 8
              i32.add
              i32.store offset=196
              local.get 7
              i32.load
              local.tee 5
              local.get 2
              local.get 7
              i32.const 56
              i32.add
              local.get 5
              i32.load
              i32.load offset=28
              call_indirect (type 5)
              local.set 8
              local.get 2
              i32.const 0
              i32.store offset=196
              block  ;; label = @6
                local.get 4
                i32.load offset=28
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                local.get 5
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 6
              local.get 8
              i32.and
              local.set 6
            end
            local.get 7
            i32.const 72
            i32.add
            local.tee 7
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 3
        i32.load
        i32.load offset=20
        call_indirect (type 0)
        local.get 3
        i32.load offset=12
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 3
        i32.load offset=20
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=20
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 3
        i32.load offset=16
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=16
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=204
        local.tee 1
        local.get 3
        local.get 1
        i32.load
        i32.load offset=36
        call_indirect (type 2)
        local.get 2
        i32.const 0
        i32.store offset=216
        local.get 0
        local.get 6
        i32.const 1
        i32.and
        i32.store8 offset=1
        local.get 0
        i32.const 1
        i32.store8
        local.get 4
        i32.load offset=76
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
      block  ;; label = @2
        local.get 4
        i32.load offset=160
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 0)
        local.get 4
        i32.load offset=160
        local.tee 0
        local.get 4
        i32.const 144
        i32.add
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
      local.get 4
      i32.const 176
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6404
  ;; Public source: skgpu::ganesh::OpsTask::addDrawOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, bool, GrProcessorSet::Analysis const&, GrAppliedClip&&, GrDstProxyView const&, GrTextureResolveManager, GrCaps const&) | src/gpu/ganesh/ops/OpsTask.cpp | match: close
  (func $fn_6404 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    local.get 1
    i32.store offset=40
    local.get 9
    local.get 7
    i32.store offset=44
    i32.const 20
    local.set 7
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    local.get 8
    i32.store offset=16
    local.get 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 1839228
    i32.store
    local.get 1
    local.get 9
    i32.const 44
    i32.add
    i32.store offset=12
    local.get 1
    local.get 9
    i32.const 40
    i32.add
    i32.store offset=8
    local.get 9
    local.get 1
    i32.store offset=32
    local.get 2
    local.get 9
    i32.const 16
    i32.add
    local.tee 10
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        local.get 10
        local.get 9
        i32.load offset=32
        local.tee 1
        i32.eq
        if  ;; label = @3
          i32.const 16
          local.set 7
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 7
      i32.add
      i32.load
      call_indirect (type 0)
    end
    i32.const 20
    local.set 7
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    local.get 8
    i32.store offset=16
    local.get 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 1839228
    i32.store
    local.get 1
    local.get 9
    i32.const 44
    i32.add
    i32.store offset=12
    local.get 1
    local.get 9
    i32.const 40
    i32.add
    i32.store offset=8
    local.get 9
    local.get 1
    i32.store offset=32
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.load offset=52
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        local.get 9
        i32.const 16
        i32.add
        local.tee 10
        call $fn_1615
        local.get 10
        local.get 9
        i32.load offset=32
        local.tee 1
        i32.eq
        if  ;; label = @3
          i32.const 16
          local.set 7
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 7
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 6
    i32.load
    local.tee 7
    if  ;; label = @1
      local.get 6
      i32.load offset=36
      local.tee 1
      i32.const 2
      i32.and
      if (result i32)  ;; label = @2
        local.get 1
      else
        local.get 9
        local.get 7
        i32.store offset=16
        local.get 0
        i32.const 1984
        i32.add
        local.get 9
        i32.const 16
        i32.add
        call $fn_403
        local.get 6
        i32.load offset=36
      end
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=164
        i32.const 1
        i32.or
        i32.store offset=164
      end
      local.get 9
      local.get 6
      i32.load
      local.tee 1
      i32.store offset=16
      local.get 0
      i32.const 1984
      i32.add
      local.get 9
      i32.const 16
      i32.add
      call $fn_403
      local.get 0
      local.get 9
      i32.load offset=40
      local.get 1
      i32.const 0
      local.get 9
      i32.load offset=44
      local.get 8
      call $fn_1610
    end
    local.get 4
    i32.load8_u
    i32.const 64
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=164
      i32.const 2
      i32.or
      i32.store offset=164
    end
    local.get 9
    local.get 4
    i32.load
    i32.store offset=12
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.load offset=8
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=12
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=16
        local.get 5
        i32.load
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=20
        local.get 5
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=48
        br_if 0 (;@2;)
        local.get 5
        i32.load8_u offset=24
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=28
        br_if 0 (;@2;)
        i32.const 0
        local.get 5
        i32.load offset=52
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 5
    end
    local.set 1
    local.get 9
    local.get 9
    i32.load offset=12
    i32.store offset=8
    local.get 0
    local.get 2
    local.get 3
    local.get 9
    i32.const 8
    i32.add
    local.get 1
    local.get 6
    local.get 8
    call $fn_3796
    local.get 9
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6405
  ;; Public source: skgpu::ganesh::OpsTask::addOp(GrDrawingManager*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, GrTextureResolveManager, GrCaps const&) | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  (func $fn_6405 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=40
    local.get 5
    local.get 3
    i32.store offset=44
    i32.const 20
    local.set 3
    i32.const 20
    call $allocate_or_abort_207
    local.tee 1
    local.get 4
    i32.store offset=16
    local.get 1
    local.get 0
    i32.store offset=4
    local.get 1
    i32.const 1839192
    i32.store
    local.get 1
    local.get 5
    i32.const 44
    i32.add
    i32.store offset=12
    local.get 1
    local.get 5
    i32.const 40
    i32.add
    i32.store offset=8
    local.get 5
    local.get 1
    i32.store offset=32
    local.get 2
    local.get 5
    i32.const 16
    i32.add
    local.tee 6
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        local.get 5
        i32.load offset=32
        local.tee 1
        i32.eq
        if  ;; label = @3
          i32.const 16
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 3
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 5
    i32.const 34
    i32.store16 offset=12
    local.get 5
    local.get 5
    i32.load offset=12
    i32.store offset=8
    local.get 0
    local.get 2
    i32.const 0
    local.get 5
    i32.const 8
    i32.add
    i32.const 0
    i32.const 0
    local.get 4
    call $fn_3796
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6406
  (func $fn_6406 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    call $fn_1611
    local.tee 0
    local.get 3
    i32.store offset=100
    local.get 0
    i32.const 1839128
    i32.store
    local.get 0
    local.get 2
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
    i32.load8_s offset=4
    i32.const 1
    i32.gt_s
    i32.store8 offset=104
    local.get 0
    local.get 2
    i32.load16_u offset=8
    i32.store16 offset=106
    local.get 2
    i32.load offset=4
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=164
    local.get 0
    local.get 3
    i32.store offset=108
    local.get 0
    i64.const 0
    i64.store offset=112 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=120 align=4
    local.get 0
    i32.const 0
    i32.store16 offset=136
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=140 align=4
    local.get 0
    i32.const 0
    i32.store offset=156
    local.get 0
    local.get 0
    i32.const 168
    i32.add
    i32.store offset=1968
    local.get 0
    i64.const 214748364800
    i64.store offset=1972 align=4
    local.get 4
    i32.load
    local.set 3
    local.get 4
    i32.const 0
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=1992
    local.get 0
    i64.const 0
    i64.store offset=1984 align=4
    local.get 0
    local.get 3
    i32.store offset=1980
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=1996 align=4
    local.get 0
    i32.const 2012
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 2
    i32.load
    local.set 3
    local.get 2
    i32.const 0
    i32.store
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 5
    i32.const 12
    i32.add
    call $fn_2201
    block  ;; label = @1
      local.get 5
      i32.load offset=12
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
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6407
  ;; Public source: skgpu::ganesh::OpsTask::OpChain::tryConcat(skgpu::ganesh::OpsTask::OpChain::List*, GrProcessorSet::Analysis, GrDstProxyView const&, GrAppliedClip const*, SkRect const&, GrCaps const&, SkArenaAlloc*, GrAuditTrail*) | src/gpu/ganesh/ops/OpsTask.cpp | match: exact
  (func $fn_6407 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      i32.load16_u offset=12
      local.get 1
      i32.load
      i32.load16_u offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.ne
      local.get 0
      i32.load offset=52
      local.tee 10
      i32.const 0
      i32.ne
      i32.xor
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 10
          i32.load
          local.get 4
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=4
          local.get 4
          i32.load offset=4
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=8
          local.get 4
          i32.load offset=8
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=12
          local.get 4
          i32.load offset=12
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=16
          local.get 4
          i32.load offset=16
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=20
          local.get 4
          i32.load offset=20
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load8_u offset=24
          local.get 4
          i32.load8_u offset=24
          i32.ne
          br_if 0 (;@3;)
          local.get 10
          i32.load offset=28
          local.tee 11
          local.get 4
          i32.load offset=28
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 11
              i32.const 2
              i32.ge_s
              if  ;; label = @6
                local.get 10
                i32.load offset=32
                local.tee 12
                local.get 4
                i32.load offset=32
                local.tee 13
                i32.ne
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 11
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.load offset=32
              local.set 13
              local.get 10
              i32.load offset=32
              local.set 12
            end
            local.get 10
            i32.const 28
            i32.add
            local.get 12
            local.get 11
            i32.const 2
            i32.lt_s
            local.tee 12
            select
            i32.const 4
            i32.add
            local.get 4
            i32.const 28
            i32.add
            local.get 13
            local.get 12
            select
            i32.const 4
            i32.add
            local.get 11
            i32.const 4
            i32.shl
            call $fn_219
            br_if 1 (;@3;)
          end
          local.get 10
          i32.load offset=48
          local.get 4
          i32.load offset=48
          i32.eq
          local.set 14
        end
        local.get 14
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=52
        local.tee 11
        i32.eqz
        local.get 10
        i32.load offset=52
        local.tee 4
        i32.const 0
        i32.ne
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 11
        call $fn_2209
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load16_u offset=8
      local.tee 4
      i32.const 8
      i32.and
      local.tee 10
      local.get 2
      i32.load16_u
      local.tee 2
      i32.const 8
      i32.and
      i32.xor
      i32.const 3
      i32.shr_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=64
        local.get 5
        f32.load
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=68
        local.get 5
        f32.load offset=4
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f32.load offset=8
        local.get 0
        f32.load offset=56
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f32.load offset=12
        local.get 0
        f32.load offset=60
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.and
      local.tee 4
      local.get 2
      i32.const 4
      i32.and
      i32.xor
      i32.const 2
      i32.shr_u
      br_if 0 (;@1;)
      local.get 4
      if  ;; label = @2
        i32.const 1
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.const 12
          i32.add
          local.get 3
          call $fn_1864
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=24
          local.get 3
          i32.load offset=12
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=28
          local.get 3
          i32.load offset=16
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=32
          local.get 3
          i32.load offset=20
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=36
          local.get 3
          i32.load offset=24
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=40
          local.get 3
          i32.load offset=28
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=44
          local.get 3
          i32.load offset=32
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=48
          local.get 3
          i32.load offset=36
          i32.ne
          local.set 4
        end
        local.get 4
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.get 4
              local.get 7
              local.get 6
              call $fn_3853
              br_table 1 (;@4;) 0 (;@5;) 4 (;@1;) 2 (;@3;)
            end
            local.get 0
            i32.load
            local.set 2
            local.get 0
            i32.const 0
            i32.store
            local.get 9
            local.get 2
            i32.store offset=16
            local.get 9
            local.get 0
            i32.load offset=4
            i32.store offset=20
            local.get 0
            i32.const 0
            i32.store offset=4
            local.get 1
            i32.load
            local.set 2
            local.get 1
            i32.const 0
            i32.store
            local.get 9
            local.get 2
            i32.store offset=8
            local.get 9
            local.get 1
            i32.load offset=4
            i32.store offset=12
            local.get 1
            i64.const 0
            i64.store align=4
            local.get 9
            i32.load offset=20
            local.set 3
            f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
            local.set 17
            f32.const 0x1.fffffep+127 (;=3.40282e+38;)
            local.set 18
            f32.const 0x1.fffffep+127 (;=3.40282e+38;)
            local.set 19
            f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
            local.set 20
            block  ;; label = @5
              loop  ;; label = @6
                block (result i32)  ;; label = @7
                  i32.const 1
                  local.get 3
                  local.get 9
                  i32.load offset=20
                  i32.eq
                  br_if 0 (;@7;)
                  drop
                  i32.const 1
                  local.get 9
                  i32.load offset=8
                  local.tee 2
                  f32.load offset=28
                  local.get 18
                  f32.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  i32.const 1
                  local.get 2
                  f32.load offset=32
                  local.get 19
                  f32.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  i32.const 1
                  local.get 17
                  local.get 2
                  f32.load offset=20
                  f32.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  drop
                  local.get 20
                  local.get 2
                  f32.load offset=24
                  f32.gt
                  i32.eqz
                end
                local.set 4
                i32.const 0
                local.set 11
                local.get 18
                local.set 23
                local.get 19
                local.set 16
                local.get 17
                local.set 21
                local.get 20
                local.set 22
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              local.get 9
                              i32.load offset=20
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 2
                              f32.load offset=28
                              local.get 23
                              f32.gt
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 2
                              f32.load offset=32
                              local.get 16
                              f32.gt
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 21
                              local.get 2
                              f32.load offset=20
                              f32.gt
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 22
                              local.get 2
                              f32.load offset=24
                              f32.gt
                              i32.const -1
                              i32.xor
                              local.get 4
                              i32.or
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 1 (;@12;)
                            end
                            local.get 2
                            local.get 9
                            i32.load offset=8
                            local.get 7
                            local.get 6
                            call $fn_3853
                            br_if 0 (;@12;)
                            local.get 8
                            i32.load8_u offset=64
                            i32.const 1
                            i32.eq
                            if  ;; label = @13
                              local.get 8
                              local.get 2
                              local.get 9
                              i32.load offset=8
                              call $fn_3851
                            end
                            local.get 4
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              local.get 9
                              i32.load offset=8
                              local.tee 2
                              i32.load offset=4
                              local.tee 4
                              if (result i32)  ;; label = @14
                                local.get 4
                                i32.const 0
                                i32.store offset=8
                                local.get 2
                                i32.load offset=4
                                local.get 2
                                i32.const 0
                                i32.store offset=4
                              else
                                i32.const 0
                              end
                              local.set 4
                              local.get 9
                              i32.load offset=8
                              local.set 2
                              local.get 9
                              local.get 4
                              i32.store offset=8
                              local.get 4
                              i32.eqz
                              if  ;; label = @14
                                local.get 9
                                i32.const 0
                                i32.store offset=12
                              end
                              local.get 2
                              i32.eqz
                              br_if 6 (;@7;)
                              local.get 2
                              local.get 2
                              i32.load
                              i32.load offset=4
                              call_indirect (type 0)
                              br 6 (;@7;)
                            end
                            block  ;; label = @13
                              local.get 2
                              i32.load offset=8
                              local.tee 11
                              i32.eqz
                              if  ;; label = @14
                                local.get 9
                                i32.load offset=16
                                local.tee 4
                                i32.load offset=4
                                local.tee 10
                                if (result i32)  ;; label = @15
                                  local.get 10
                                  i32.const 0
                                  i32.store offset=8
                                  local.get 4
                                  i32.load offset=4
                                  local.get 4
                                  i32.const 0
                                  i32.store offset=4
                                else
                                  i32.const 0
                                end
                                local.set 4
                                local.get 9
                                i32.load offset=16
                                local.set 10
                                local.get 9
                                local.get 4
                                i32.store offset=16
                                local.get 4
                                br_if 1 (;@13;)
                                local.get 9
                                i32.const 0
                                i32.store offset=20
                                br 1 (;@13;)
                              end
                              local.get 11
                              i32.load offset=4
                              local.tee 4
                              if (result i32)  ;; label = @14
                                local.get 4
                                i32.const 0
                                i32.store offset=8
                                local.get 11
                                i32.load offset=4
                                local.get 11
                                i32.const 0
                                i32.store offset=4
                              else
                                i32.const 0
                              end
                              local.tee 10
                              i32.load offset=4
                              local.tee 4
                              if (result i32)  ;; label = @14
                                local.get 4
                                i32.const 0
                                i32.store offset=8
                                local.get 10
                                i32.load offset=4
                                local.get 10
                                i32.const 0
                                i32.store offset=4
                              else
                                i32.const 0
                              end
                              local.tee 12
                              if  ;; label = @14
                                local.get 11
                                i32.load offset=4
                                local.set 4
                                local.get 11
                                local.get 12
                                i32.store offset=4
                                local.get 4
                                if (result i32)  ;; label = @15
                                  local.get 4
                                  local.get 4
                                  i32.load
                                  i32.load offset=4
                                  call_indirect (type 0)
                                  local.get 11
                                  i32.load offset=4
                                else
                                  local.get 12
                                end
                                local.get 11
                                i32.store offset=8
                                br 1 (;@13;)
                              end
                              local.get 9
                              local.get 11
                              i32.store offset=20
                            end
                            local.get 9
                            i32.load offset=8
                            local.tee 4
                            i32.load offset=4
                            local.tee 12
                            if (result i32)  ;; label = @13
                              local.get 12
                              i32.const 0
                              i32.store offset=8
                              local.get 4
                              i32.load offset=4
                              local.get 4
                              i32.const 0
                              i32.store offset=4
                            else
                              i32.const 0
                            end
                            local.set 4
                            local.get 9
                            i32.load offset=8
                            local.set 12
                            local.get 9
                            local.get 4
                            i32.store offset=8
                            local.get 4
                            i32.eqz
                            if  ;; label = @13
                              local.get 9
                              i32.const 0
                              i32.store offset=12
                            end
                            local.get 12
                            if  ;; label = @13
                              local.get 12
                              local.get 12
                              i32.load
                              i32.load offset=4
                              call_indirect (type 0)
                              local.get 9
                              i32.load offset=8
                              local.set 4
                            end
                            block  ;; label = @13
                              local.get 4
                              if  ;; label = @14
                                local.get 9
                                i32.const 0
                                i32.store offset=8
                                local.get 10
                                i32.load offset=4
                                local.set 12
                                local.get 10
                                local.get 4
                                i32.store offset=4
                                local.get 12
                                if (result i32)  ;; label = @15
                                  local.get 12
                                  local.get 12
                                  i32.load
                                  i32.load offset=4
                                  call_indirect (type 0)
                                  local.get 10
                                  i32.load offset=4
                                else
                                  local.get 4
                                end
                                local.get 10
                                i32.store offset=8
                                local.get 9
                                i32.load offset=8
                                local.set 4
                                local.get 9
                                local.get 10
                                i32.store offset=8
                                local.get 4
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 4
                                local.get 4
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                                br 1 (;@13;)
                              end
                              local.get 9
                              local.get 10
                              i32.store offset=12
                              local.get 9
                              local.get 10
                              i32.store offset=8
                            end
                            local.get 9
                            i32.load offset=16
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 11
                            local.get 3
                            local.get 2
                            local.get 3
                            i32.eq
                            select
                            local.set 3
                            br 5 (;@7;)
                          end
                          local.get 11
                          i32.const 1
                          i32.add
                          local.tee 11
                          i32.const 10
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 2
                          f32.load offset=20
                          local.set 24
                          block (result f32)  ;; label = @12
                            local.get 21
                            local.get 23
                            f32.le
                            local.get 16
                            local.get 22
                            f32.ge
                            i32.or
                            if  ;; label = @13
                              local.get 2
                              f32.load offset=32
                              local.tee 25
                              local.set 22
                              local.get 2
                              f32.load offset=28
                              local.tee 26
                              local.set 21
                              local.get 2
                              f32.load offset=24
                              local.tee 27
                              local.set 16
                              local.get 24
                              br 1 (;@12;)
                            end
                            local.get 2
                            f32.load offset=32
                            local.tee 25
                            local.get 22
                            local.get 22
                            local.get 25
                            f32.lt
                            select
                            local.set 22
                            local.get 2
                            f32.load offset=28
                            local.tee 26
                            local.get 21
                            local.get 21
                            local.get 26
                            f32.lt
                            select
                            local.set 21
                            local.get 2
                            f32.load offset=24
                            local.tee 27
                            local.get 16
                            local.get 16
                            local.get 27
                            f32.gt
                            select
                            local.set 16
                            local.get 24
                            local.get 23
                            local.get 23
                            local.get 24
                            f32.gt
                            select
                          end
                          local.set 23
                          local.get 4
                          i32.const 1
                          i32.and
                          local.set 10
                          i32.const 0
                          local.set 4
                          block  ;; label = @12
                            local.get 10
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1
                            local.set 4
                            local.get 9
                            i32.load offset=8
                            local.tee 10
                            f32.load offset=28
                            local.get 24
                            f32.gt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 10
                            f32.load offset=32
                            local.get 27
                            f32.gt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 26
                            local.get 10
                            f32.load offset=20
                            f32.gt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 25
                            local.get 10
                            f32.load offset=24
                            f32.gt
                            i32.eqz
                            local.set 4
                          end
                          local.get 2
                          i32.load offset=8
                          local.tee 2
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 9
                      i32.load offset=8
                      local.tee 2
                      i32.load offset=4
                      local.tee 4
                      if (result i32)  ;; label = @10
                        local.get 4
                        i32.const 0
                        i32.store offset=8
                        local.get 2
                        i32.load offset=4
                        local.get 2
                        i32.const 0
                        i32.store offset=4
                      else
                        i32.const 0
                      end
                      local.set 2
                      local.get 9
                      i32.load offset=8
                      local.set 10
                      local.get 9
                      local.get 2
                      i32.store offset=8
                      local.get 2
                      i32.eqz
                      if  ;; label = @10
                        local.get 9
                        i32.const 0
                        i32.store offset=12
                      end
                      local.get 9
                      i32.load offset=20
                      local.tee 2
                      i32.load offset=4
                      local.set 4
                      local.get 2
                      local.get 10
                      i32.store offset=4
                      local.get 4
                      if (result i32)  ;; label = @10
                        local.get 4
                        local.get 4
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                        local.get 2
                        i32.load offset=4
                      else
                        local.get 10
                      end
                      local.get 2
                      i32.store offset=8
                      local.get 9
                      local.get 9
                      i32.load offset=20
                      i32.load offset=4
                      local.tee 2
                      i32.store offset=20
                      local.get 2
                      f32.load offset=20
                      local.set 16
                      local.get 17
                      local.get 18
                      f32.le
                      local.get 19
                      local.get 20
                      f32.ge
                      i32.or
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      f32.load offset=32
                      local.set 20
                      local.get 2
                      f32.load offset=28
                      local.set 17
                      local.get 2
                      f32.load offset=24
                      local.set 19
                      local.get 16
                      local.set 18
                      br 2 (;@7;)
                    end
                    local.get 9
                    i32.load offset=8
                    local.set 2
                    local.get 9
                    i32.const 0
                    i32.store offset=8
                    local.get 9
                    local.get 2
                    i32.store offset=24
                    local.get 9
                    local.get 9
                    i32.load offset=12
                    i32.store offset=28
                    local.get 9
                    i32.const 0
                    i32.store offset=12
                    br 3 (;@5;)
                  end
                  local.get 16
                  local.get 18
                  local.get 16
                  local.get 18
                  f32.lt
                  select
                  local.set 18
                  local.get 2
                  f32.load offset=32
                  local.tee 16
                  local.get 20
                  local.get 16
                  local.get 20
                  f32.gt
                  select
                  local.set 20
                  local.get 2
                  f32.load offset=28
                  local.tee 16
                  local.get 17
                  local.get 16
                  local.get 17
                  f32.gt
                  select
                  local.set 17
                  local.get 2
                  f32.load offset=24
                  local.tee 16
                  local.get 19
                  local.get 16
                  local.get 19
                  f32.lt
                  select
                  local.set 19
                end
                local.get 9
                i32.load offset=8
                br_if 0 (;@6;)
              end
              local.get 9
              i32.load offset=16
              local.set 2
              local.get 9
              i32.const 0
              i32.store offset=16
              local.get 9
              local.get 2
              i32.store offset=24
              local.get 9
              local.get 9
              i32.load offset=20
              i32.store offset=28
              local.get 9
              i32.const 0
              i32.store offset=20
            end
            local.get 0
            i32.load
            local.set 2
            local.get 0
            local.get 9
            i32.load offset=24
            i32.store
            local.get 2
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 0
            local.get 9
            i32.load offset=28
            i32.store offset=4
            local.get 9
            i32.load offset=8
            local.set 2
            local.get 9
            i32.const 0
            i32.store offset=8
            local.get 2
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 9
            i32.load offset=16
            local.set 2
            local.get 9
            i32.const 0
            i32.store offset=16
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            br 1 (;@3;)
          end
          local.get 8
          i32.load8_u offset=64
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 8
            local.get 0
            i32.load offset=4
            local.get 1
            i32.load
            call $fn_3851
          end
          local.get 1
          i32.load
          local.tee 2
          i32.load offset=4
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.load offset=4
            local.get 2
            i32.const 0
            i32.store offset=4
          else
            i32.const 0
          end
          local.set 3
          local.get 1
          i32.load
          local.set 2
          local.get 1
          local.get 3
          i32.store
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=4
          end
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.load
        local.tee 4
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 5
      v128.load align=4
      local.tee 28
      local.get 0
      v128.load offset=56 align=4
      local.tee 29
      local.get 28
      local.get 29
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.get 29
      local.get 28
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      f32x4.lt
      v128.bitselect
      v128.store offset=56 align=4
      i32.const 1
      local.set 15
    end
    local.get 9
    i32.const 32
    i32.add
    global.set 0
    local.get 15)
  ;; Function 6408
  (func $fn_6408 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 1
    local.get 1
    i32.load
    local.tee 5
    i32.const 16
    i32.shr_u
    local.get 5
    i32.xor
    i32.const -2048144789
    i32.mul
    local.tee 2
    i32.const 13
    i32.shr_u
    local.get 2
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 2
    i32.const 16
    i32.shr_u
    local.get 2
    i32.xor
    local.tee 2
    local.get 2
    i32.const 1
    i32.le_u
    select
    local.tee 6
    local.get 4
    i32.const 1
    i32.sub
    i32.and
    local.set 3
    local.get 0
    i32.load offset=8
    local.set 8
    loop  ;; label = @1
      local.get 8
      local.get 3
      i32.const 5
      i32.shl
      i32.add
      local.tee 2
      i32.load
      local.tee 9
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 5
        i32.store offset=4
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 2
        local.get 2
        i32.const 12
        i32.add
        i32.store offset=20
        local.get 2
        local.get 3
        i32.store offset=8
        local.get 2
        i64.const 17179869184
        i64.store offset=24 align=4
        local.get 2
        i32.const 20
        i32.add
        local.get 1
        i32.const 16
        i32.add
        call $fn_2794
        local.get 2
        local.get 6
        i32.store
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 2
        i32.const 4
        i32.add
        return
      end
      block  ;; label = @2
        local.get 6
        local.get 9
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 2
        i32.load offset=4
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.const 20
        i32.add
        local.set 0
        local.get 2
        i32.load offset=24
        local.tee 4
        if  ;; label = @3
          local.get 0
          i32.load
          local.tee 3
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.set 5
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load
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
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.load8_u offset=28
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load
          call $free_if_nonzero_208
        end
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        local.get 1
        i32.load
        i32.store offset=4
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 2
        local.get 2
        i32.const 12
        i32.add
        i32.store offset=20
        local.get 2
        local.get 3
        i32.store offset=8
        local.get 2
        i64.const 17179869184
        i64.store offset=24 align=4
        local.get 0
        local.get 1
        i32.const 16
        i32.add
        call $fn_2794
        local.get 2
        local.get 6
        i32.store
        local.get 2
        i32.const 4
        i32.add
        return
      end
      local.get 3
      local.get 4
      i32.const 0
      local.get 3
      i32.const 0
      i32.le_s
      select
      i32.add
      i32.const 1
      i32.sub
      local.set 3
      local.get 7
      i32.const 1
      i32.add
      local.tee 7
      local.get 4
      i32.ne
      br_if 0 (;@1;)
    end
    i32.const 0)
  ;; Function 6409
  ;; Direct callers in the API: pencil_gr_context_perform_deferred_cleanup, pencil_gr_context_purge_unlocked_resources
  (func $fn_6409 (type 0) (param i32)
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      call $fn_435
    end
    local.get 0
    call $fn_6411
    local.get 0
    i32.const 0
    i32.atomic.store8)
  ;; Function 6410
  (func $fn_6410 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.const 1
    i32.sub
    i32.store
    local.get 0
    i32.load offset=8
    local.tee 5
    local.get 1
    i32.const 5
    i32.shl
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 5
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 6
      i32.const 0
      local.get 1
      i32.const 0
      i32.le_s
      select
      i32.add
      i32.const 1
      i32.sub
      local.tee 3
      i32.const 5
      i32.shl
      i32.add
      i32.load
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.set 4
        local.get 6
        i32.const 1
        i32.sub
        local.set 8
        local.get 3
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 7
            local.get 8
            i32.and
            local.tee 3
            local.get 1
            i32.ge_s
            local.get 3
            local.get 4
            i32.lt_s
            local.tee 7
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.le_s
              br_if 1 (;@4;)
              local.get 7
              local.get 1
              local.get 3
              i32.le_s
              i32.or
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 1
            local.get 6
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.tee 1
            i32.const 5
            i32.shl
            i32.add
            i32.load
            local.tee 7
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        block  ;; label = @3
          local.get 5
          local.get 1
          i32.const 5
          i32.shl
          local.tee 6
          i32.add
          local.tee 3
          local.get 2
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i32.load
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load
              if  ;; label = @6
                local.get 4
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.load offset=4
                  i32.store offset=4
                  local.get 2
                  local.get 3
                  i32.load offset=8
                  i32.store offset=8
                  br 2 (;@5;)
                end
                local.get 2
                i32.load offset=24
                local.tee 4
                if  ;; label = @7
                  local.get 2
                  i32.load offset=20
                  local.tee 3
                  local.get 4
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 5
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 3
                    i32.const 4
                    i32.add
                    local.tee 3
                    local.get 5
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                end
                i32.const 0
                local.set 3
                local.get 2
                i32.load8_u offset=28
                i32.const 1
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=20
                call $free_if_nonzero_208
                br 2 (;@4;)
              end
              local.get 4
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              local.get 3
              i32.load offset=4
              i32.store offset=4
              local.get 3
              i32.load offset=8
              local.set 4
              local.get 2
              local.get 2
              i32.const 12
              i32.add
              i32.store offset=20
              local.get 2
              local.get 4
              i32.store offset=8
              local.get 2
              i64.const 17179869184
              i64.store offset=24 align=4
            end
            local.get 2
            i32.const 20
            i32.add
            local.get 3
            i32.const 20
            i32.add
            call $fn_2794
            local.get 3
            i32.load
            local.set 3
          end
          local.get 2
          local.get 3
          i32.store
        end
        local.get 0
        i32.load offset=8
        local.tee 5
        local.get 6
        i32.add
        local.set 2
        local.get 5
        local.get 1
        local.get 0
        i32.load offset=4
        local.tee 6
        i32.const 0
        local.get 1
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.tee 3
        i32.const 5
        i32.shl
        i32.add
        i32.load
        local.tee 7
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.load
    if  ;; label = @1
      local.get 2
      i32.load offset=24
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=20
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
      i32.load8_u offset=28
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=20
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 0
      i32.store
    end)
  ;; Function 6411
  (func $fn_6411 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 48
    i32.add
    local.set 1
    local.get 3
    i32.const 1
    i32.store offset=12
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=48
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    local.get 0
    i32.const 36
    i32.add
    local.get 3
    i32.const 4
    i32.add
    call $fn_5125
    local.get 1
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.tee 8
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.set 14
      local.get 0
      i32.const 12
      i32.add
      local.set 9
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=20
          local.set 12
          i32.const 0
          local.set 4
          i32.const 1
          local.get 8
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
          local.tee 13
          local.get 5
          i32.const 1
          i32.sub
          i32.and
          local.tee 6
          local.set 1
          loop  ;; label = @4
            local.get 12
            local.get 1
            i32.const 5
            i32.shl
            i32.add
            local.tee 2
            i32.load
            local.tee 7
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 7
              local.get 13
              i32.eq
              if  ;; label = @6
                local.get 10
                local.get 2
                i32.load offset=4
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 1
              local.get 5
              i32.const 0
              local.get 1
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.set 1
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 5
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 2
          i32.load offset=24
          local.tee 1
          if  ;; label = @4
            local.get 2
            i32.load offset=20
            local.tee 2
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.set 15
            local.get 0
            i32.load offset=28
            local.set 4
            loop  ;; label = @5
              local.get 2
              i32.load
              local.tee 7
              i32.load offset=32
              local.set 16
              local.get 7
              i32.load offset=12
              local.set 1
              block  ;; label = @6
                local.get 7
                i32.load offset=8
                local.tee 11
                if  ;; label = @7
                  local.get 11
                  local.get 1
                  i32.store offset=12
                  br 1 (;@6;)
                end
                local.get 0
                local.get 1
                i32.store offset=4
              end
              block  ;; label = @6
                local.get 1
                if  ;; label = @7
                  local.get 1
                  local.get 11
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 0
                local.get 11
                i32.store offset=8
              end
              local.get 4
              local.get 16
              i32.sub
              local.set 4
              local.get 7
              i64.const 0
              i64.store offset=8 align=4
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 4
            i32.store offset=28
          end
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 12
            local.get 6
            i32.const 5
            i32.shl
            i32.add
            local.tee 2
            i32.load
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 4
              local.get 13
              i32.ne
              br_if 0 (;@5;)
              local.get 10
              local.get 2
              i32.load offset=4
              i32.ne
              br_if 0 (;@5;)
              local.get 9
              local.get 6
              call $fn_6410
              local.get 0
              i32.load offset=16
              local.tee 1
              i32.const 5
              i32.lt_s
              br_if 2 (;@3;)
              local.get 9
              i32.load
              i32.const 2
              i32.shl
              local.get 1
              i32.gt_s
              br_if 2 (;@3;)
              local.get 9
              local.get 1
              i32.const 1
              i32.shr_u
              call $fn_3797
              br 2 (;@3;)
            end
            local.get 6
            local.get 5
            i32.const 0
            local.get 6
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 6
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        i32.const 8
        i32.add
        local.tee 8
        local.get 14
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load8_u offset=12
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      i32.load offset=4
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6412
  (func $fn_6412 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 12
        i32.add
        local.set 7
        local.get 1
        i32.const 40
        i32.add
        local.set 6
        i32.const 1
        local.get 1
        i32.load offset=40
        local.tee 8
        i32.const 16
        i32.shr_u
        local.get 8
        i32.xor
        i32.const -2048144789
        i32.mul
        local.tee 2
        i32.const 13
        i32.shr_u
        local.get 2
        i32.xor
        i32.const -1028477387
        i32.mul
        local.tee 2
        i32.const 16
        i32.shr_u
        local.get 2
        i32.xor
        local.tee 2
        local.get 2
        i32.const 1
        i32.le_u
        select
        local.tee 9
        local.get 5
        i32.const 1
        i32.sub
        i32.and
        local.set 2
        local.get 0
        i32.load offset=20
        local.set 10
        loop  ;; label = @3
          local.get 10
          local.get 2
          i32.const 5
          i32.shl
          i32.add
          local.tee 4
          i32.load
          local.tee 11
          i32.eqz
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 9
            local.get 11
            i32.eq
            if  ;; label = @5
              local.get 8
              local.get 4
              i32.load offset=4
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 5
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        block  ;; label = @3
          local.get 4
          i32.load offset=24
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 1 (;@3;)
          end
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 4
            i32.load offset=20
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 40
            i32.add
            local.get 6
            call $fn_2796
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 4
              i32.load offset=24
              i32.lt_s
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 2
          local.get 4
          i32.load offset=24
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=20
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        block  ;; label = @3
          local.get 1
          local.get 5
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load offset=28
          local.get 1
          i32.load offset=32
          i32.sub
          i32.store offset=28
          local.get 1
          i32.load offset=12
          local.set 2
          block  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 3
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 0
            local.get 2
            i32.store offset=4
          end
          local.get 2
          local.get 0
          local.get 2
          select
          local.get 3
          i32.store offset=8
          local.get 1
          i64.const 0
          i64.store offset=8 align=4
          i32.const -1
          local.set 2
          block  ;; label = @4
            local.get 4
            i32.load offset=24
            local.tee 1
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 4
              i32.load offset=20
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const 40
              i32.add
              local.get 6
              call $fn_2796
              local.get 4
              i32.load offset=24
              local.set 1
              br_if 1 (;@4;)
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 1
              i32.lt_s
              br_if 0 (;@5;)
            end
            i32.const -1
            local.set 2
          end
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          block  ;; label = @4
            local.get 4
            i32.load offset=20
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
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
          local.get 2
          i32.ne
          if  ;; label = @4
            local.get 4
            i32.load offset=20
            local.tee 3
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.get 3
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load align=1
            i32.store align=1
          end
          local.get 4
          local.get 1
          i32.store offset=24
          local.get 1
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.sub
          local.get 9
          i32.and
          local.set 2
          local.get 0
          i32.load offset=20
          local.set 4
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 5
            i32.shl
            i32.add
            local.tee 6
            i32.load
            local.tee 10
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 9
              local.get 10
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 6
              i32.load offset=4
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              local.get 2
              call $fn_6410
              local.get 0
              i32.load offset=16
              local.tee 0
              i32.const 5
              i32.lt_s
              br_if 2 (;@3;)
              local.get 7
              i32.load
              i32.const 2
              i32.shl
              local.get 0
              i32.gt_s
              br_if 2 (;@3;)
              local.get 7
              local.get 0
              i32.const 1
              i32.shr_u
              call $fn_3797
              br 2 (;@3;)
            end
            local.get 2
            local.get 1
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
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
      return
    end
    unreachable)
  ;; Function 6413
  ;; Public source: GrAtlasManager::initAtlas(skgpu::MaskFormat) | src/gpu/ganesh/text/GrAtlasManager.cpp | match: exact
  (func $fn_6413 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        local.tee 6
        i32.load offset=20
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 3
          i32.ge_u
          br_if 2 (;@1;)
          local.get 2
          i32.const 136
          i32.add
          local.get 0
          i32.const 44
          i32.add
          local.get 1
          call $fn_3816
          i32.const 256
          local.set 3
          i32.const 256
          local.set 4
          local.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 512
            i32.const 256
            local.get 0
            i32.load offset=52
            local.tee 1
            local.get 0
            i32.load offset=48
            i32.const 1
            i32.shl
            local.tee 3
            local.get 1
            local.get 3
            i32.lt_s
            select
            i32.const 2047
            i32.gt_s
            select
            local.set 4
            i32.const 512
            i32.const 256
            local.get 1
            local.get 0
            i32.load offset=44
            i32.const 1
            i32.shl
            local.tee 3
            local.get 1
            local.get 3
            i32.lt_s
            select
            i32.const 2047
            i32.gt_s
            select
            local.set 3
          end
          local.get 2
          local.get 4
          i32.store offset=132
          local.get 2
          local.get 3
          i32.store offset=128
          i32.const 0
          local.set 3
          local.get 2
          i32.const 24
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=40
          local.get 5
          i32.const 860620
          i32.add
          i32.load
          local.tee 4
          i32.const 0
          call $fn_553
          local.get 0
          i32.load8_u offset=16
          local.set 5
          local.get 0
          i32.load offset=36
          local.get 2
          i32.const 9
          i32.store offset=20
          local.get 2
          i32.const 37430
          i32.store offset=16
          local.get 2
          local.get 2
          i64.load offset=16 align=4
          i64.store offset=8
          local.get 1
          local.get 4
          i32.const 2
          i32.shl
          i32.const 860628
          i32.add
          i32.load
          local.tee 1
          local.get 1
          local.get 2
          i32.load offset=136
          local.get 2
          i32.load offset=140
          local.get 2
          i32.load offset=128
          local.get 2
          i32.load offset=132
          local.get 0
          i32.const 8
          i32.add
          local.get 5
          i32.const 0
          local.get 2
          i32.const 8
          i32.add
          call $fn_3819
          local.set 0
          local.get 6
          i32.load offset=20
          local.set 1
          local.get 6
          local.get 0
          i32.store offset=20
          local.get 1
          if  ;; label = @4
            local.get 1
            call $fn_882
            call $free
            local.get 6
            i32.load offset=20
            local.set 0
          end
          local.get 2
          i32.const 24
          i32.add
          local.tee 1
          i32.load8_u offset=80
          i32.const 1
          i32.eq
          if  ;; label = @4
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
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 1
        local.set 3
      end
      local.get 2
      i32.const 144
      i32.add
      global.set 0
      local.get 3
      return
    end
    unreachable)
  ;; Function 6414
  ;; Initial table slot: 7308
  (func $fn_6414 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1839096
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
    i32.load offset=28
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end
    local.get 0
    i32.load offset=24
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end
    local.get 0)
  ;; Function 6415
  (func $fn_6415 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.atomic.load
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 0)
        local.get 0
        i32.atomic.load
        br_if 0 (;@2;)
      end
    end)
  ;; Function 6416
  (func $fn_6416 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 0
    i32.const 1
    i32.atomic.rmw.add
    drop
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 2
    local.get 0
    i32.store offset=8
    local.get 2
    i32.const 16
    i32.add
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 3
        local.get 2
        i32.const 0
        i32.store offset=32
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.store offset=32
        local.get 3
        local.get 4
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        local.get 2
        i32.load offset=32
        local.set 3
        local.get 2
        i32.load offset=8
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      i32.store offset=32
      local.get 1
      i32.const 0
      i32.store offset=16
    end
    i32.const 40
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.store offset=8
    local.get 1
    i32.const 1839060
    i32.store
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=32
        br 1 (;@1;)
      end
      local.get 3
      local.get 4
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.const 16
        i32.add
        local.tee 0
        i32.store offset=32
        local.get 3
        local.get 0
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.store offset=32
      local.get 2
      i32.const 0
      i32.store offset=32
    end
    local.get 2
    local.get 1
    i32.store offset=56
    local.get 5
    local.get 2
    i32.const 40
    i32.add
    local.tee 1
    i32.const 0
    local.get 5
    i32.load
    i32.load offset=8
    call_indirect (type 4)
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.load offset=56
      local.tee 0
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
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
    block  ;; label = @1
      local.get 4
      local.get 2
      i32.load offset=32
      local.tee 0
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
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
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6417
  ;; Direct call path from pencil_gr_context_free_gpu_resources
  (func $via_gr_context_free_gpu_resources_6417 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 11
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 7
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 6
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 7
      i32.and
      local.tee 8
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 6
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=56
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const -64
        i32.sub
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    i32.const 0
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 11
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 9
            i32.load
            if  ;; label = @5
              block  ;; label = @6
                i32.const 0
                local.set 4
                local.get 0
                i32.load offset=4
                local.tee 10
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 1
                local.get 9
                i32.load offset=4
                i32.load offset=12
                local.tee 3
                i32.load
                local.tee 1
                local.get 1
                i32.const 1
                i32.le_u
                select
                local.tee 8
                local.get 10
                i32.const 1
                i32.sub
                i32.and
                local.set 6
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=8
                    local.get 6
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 5
                    i32.load
                    local.tee 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=4
                      local.set 1
                      local.get 9
                      i32.const 0
                      i32.store offset=4
                      local.get 5
                      local.get 8
                      i32.store
                      local.get 5
                      local.get 1
                      i32.store offset=4
                      local.get 0
                      local.get 0
                      i32.load
                      i32.const 1
                      i32.add
                      i32.store
                      br 3 (;@6;)
                    end
                    block  ;; label = @9
                      local.get 1
                      local.get 8
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        local.get 5
                        i32.load offset=4
                        i32.load offset=12
                        call $fn_981
                        br_if 1 (;@9;)
                        local.get 0
                        i32.load offset=4
                        local.set 10
                      end
                      local.get 6
                      local.get 10
                      i32.const 0
                      local.get 6
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.set 6
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 10
                      i32.lt_s
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                  end
                  block  ;; label = @8
                    local.get 5
                    i32.load
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=4
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 9
                  i32.load offset=4
                  local.set 1
                  local.get 9
                  i32.const 0
                  i32.store offset=4
                  local.get 5
                  local.get 8
                  i32.store
                  local.get 5
                  local.get 1
                  i32.store offset=4
                end
              end
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 11
            i32.ne
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 7
      i32.const 4
      i32.sub
      local.tee 1
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 7
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 4
          i32.const 8
          i32.sub
          local.tee 0
          i32.load
          if  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 4
              i32.sub
              i32.load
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
            local.get 0
            i32.const 0
            i32.store
          end
          local.get 0
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      call $free
    end)
  ;; Function 6418
  ;; Direct call path from pencil_gr_context_free_gpu_resources
  ;; Direct callers in the API: pencil_gr_context_free_gpu_resources
  (func $via_gr_context_free_gpu_resources_6418 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load offset=24
    call $via_gr_context_free_gpu_resources_3799)
  ;; Function 6419
  (func $fn_6419 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=24
    call $via_gr_context_free_gpu_resources_3799
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 4
      i32.sub
      local.tee 4
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 3
          i32.load
          if  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 4
              i32.sub
              i32.load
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
            i32.const 0
            i32.store
          end
          local.get 3
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      call $free
    end
    local.get 0)
  ;; Function 6420
  (func $fn_6420 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    local.get 2
    f32.load offset=32
    local.set 9
    local.get 2
    f32.load offset=28
    local.set 10
    local.get 6
    local.get 1
    i64.load offset=32 align=4
    i64.store offset=104
    local.get 6
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=88 align=8
    local.get 6
    local.get 1
    v128.load align=4
    v128.store offset=72 align=8
    local.get 6
    local.get 6
    i32.const 72
    i32.add
    local.get 10
    local.get 9
    call $fn_867
    local.tee 1
    v128.load offset=16 align=4
    v128.store offset=48 align=8
    local.get 6
    i32.const -64
    i32.sub
    local.tee 7
    local.get 1
    i64.load offset=32 align=4
    i64.store
    local.get 6
    local.get 1
    v128.load align=4
    v128.store offset=32 align=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          f32.load offset=32
          local.tee 9
          local.get 9
          f32.sub
          local.get 6
          f32.load offset=36
          f32.mul
          local.get 6
          f32.load offset=40
          f32.mul
          local.get 6
          f32.load offset=44
          f32.mul
          local.get 6
          f32.load offset=48
          f32.mul
          local.get 6
          f32.load offset=52
          f32.mul
          local.get 6
          f32.load offset=56
          f32.mul
          local.get 6
          f32.load offset=60
          f32.mul
          local.get 7
          f32.load
          f32.mul
          local.tee 9
          local.get 9
          f32.ne
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=12
          local.tee 9
          local.get 9
          f32.sub
          local.get 2
          f32.load offset=16
          local.tee 10
          f32.mul
          local.get 2
          f32.load offset=20
          local.tee 11
          f32.mul
          local.get 2
          f32.load offset=24
          local.tee 12
          f32.mul
          local.tee 13
          local.get 13
          f32.ne
          br_if 0 (;@3;)
          local.get 9
          local.get 11
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          local.get 12
          f32.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=28
          local.tee 9
          local.get 9
          f32.sub
          local.get 2
          f32.load offset=32
          f32.mul
          local.tee 9
          local.get 9
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          call $fn_6430
          local.tee 1
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            call $fn_6423
            br 1 (;@3;)
          end
          local.get 1
          i32.const 2147479551
          i32.lt_u
          br_if 1 (;@2;)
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
      local.tee 1
      i32.const 2147483595
      i32.ge_s
      if  ;; label = @2
        call $fn_6422
      end
      local.get 6
      i32.const 112
      i32.add
      local.get 1
      i32.const 52
      i32.add
      local.tee 7
      call $allocate_or_abort_207
      local.tee 8
      i32.const 52
      i32.add
      local.get 1
      local.get 1
      i32.const 1
      i32.shr_s
      call $fn_3806
      local.set 1
      local.get 6
      local.get 7
      i32.store offset=76
      local.get 6
      local.get 8
      i32.store offset=72
      local.get 1
      i32.load
      local.set 7
      local.get 1
      i32.const 0
      i32.store
      local.get 6
      local.get 7
      i32.store offset=80
      local.get 6
      local.get 1
      i32.load offset=4
      i32.store offset=84
      local.get 6
      local.get 1
      i32.load offset=8
      i32.store offset=88
      local.get 1
      call $fn_438
      drop
      local.get 6
      local.get 4
      v128.load offset=8 align=4
      v128.store offset=16 align=8
      local.get 6
      local.get 4
      i64.load align=4
      i64.store offset=8
      local.get 2
      local.get 6
      i32.const 32
      i32.add
      local.get 3
      local.get 6
      i32.const 8
      i32.add
      local.get 5
      local.get 6
      i32.const 80
      i32.add
      local.tee 4
      call $fn_6429
      local.set 3
      local.get 6
      local.get 2
      v128.load offset=12 align=4
      v128.store offset=112 align=8
      local.get 2
      i64.load offset=28 align=4
      local.set 14
      local.get 6
      i32.load offset=72
      local.set 1
      local.get 6
      i32.const 0
      i32.store offset=72
      local.get 1
      i32.const 1839008
      i32.store
      local.get 1
      i32.const 1
      i32.store offset=4
      i32.const 915368
      i32.const 1
      i32.atomic.rmw.add
      local.set 2
      local.get 1
      i32.const 1838976
      i32.store
      local.get 1
      local.get 2
      i32.store offset=8
      local.get 6
      i32.load offset=80
      local.set 2
      local.get 6
      i32.const 0
      i32.store offset=80
      local.get 1
      local.get 2
      i32.store offset=12
      local.get 1
      local.get 6
      i32.load offset=84
      i32.store offset=16
      local.get 6
      i32.load offset=88
      local.set 2
      local.get 1
      local.get 3
      i32.store offset=24
      local.get 1
      local.get 2
      i32.store offset=20
      local.get 1
      local.get 6
      v128.load offset=112 align=8
      v128.store offset=28 align=4
      local.get 1
      local.get 14
      i64.store offset=44 align=4
      block  ;; label = @2
        local.get 3
        i32.load offset=40
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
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
      local.get 4
      call $fn_438
      drop
      local.get 6
      i32.load offset=72
      local.set 0
      local.get 6
      i32.const 0
      i32.store offset=72
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    local.get 6
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 6421
  ;; Public source: sktext::gpu::SlugImpl::canDraw(SkMatrix const&, bool) const | src/text/gpu/SlugImpl.cpp | match: exact
  (func $fn_6421 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 2
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 0
      i32.load offset=24
      i32.load offset=40
      local.tee 2
      if (result i32)  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 1)
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 2
            br_if 1 (;@3;)
          end
        end
        local.get 4
      else
        i32.const 0
      end
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=24
      local.set 2
      local.get 0
      f32.load offset=48
      local.set 5
      local.get 0
      f32.load offset=44
      local.set 6
      local.get 3
      local.get 1
      i64.load offset=32 align=4
      i64.store offset=72
      local.get 3
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=56 align=8
      local.get 3
      local.get 1
      v128.load align=4
      v128.store offset=40 align=8
      local.get 3
      local.get 3
      i32.const 40
      i32.add
      local.tee 1
      local.get 6
      local.get 5
      call $fn_867
      local.tee 0
      i64.load offset=32 align=4
      i64.store offset=32
      local.get 3
      local.get 0
      v128.load offset=16 align=4
      v128.store offset=16 align=8
      local.get 3
      local.get 0
      v128.load align=4
      v128.store align=8
      local.get 1
      local.get 2
      local.get 3
      call $fn_2799
      local.get 3
      i32.load8_u offset=40
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0
    i32.const 1
    i32.and)
  ;; Function 6422
  ;; Public source: sktext::gpu::AllocateAndArenaResult<sktext::gpu::SlugImpl> sktext::gpu::SubRunAllocator::AllocateClassMemoryAndArena<sktext::gpu::SlugImpl>(int)::'lambda0'()::operator()() const | src/text/gpu/SlugImpl.cpp | match: likely
  (func $fn_6422 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 349
    i32.store offset=4
    local.get 0
    i32.const 58271
    i32.store offset=8
    local.get 0
    i32.const 56360
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6423
  ;; Public source: sktext::gpu::AllocateAndArenaResult<sktext::gpu::SlugImpl> sktext::gpu::SubRunAllocator::AllocateClassMemoryAndArena<sktext::gpu::SlugImpl>(int)::'lambda'()::operator()() const | src/text/gpu/SlugImpl.cpp | match: likely
  (func $fn_6423 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 344
    i32.store offset=4
    local.get 0
    i32.const 106782
    i32.store offset=8
    local.get 0
    i32.const 56360
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 6424
  ;; Public source: (anonymous namespace)::SDFTSubRun::deviceRectAndNeedsTransform(SkMatrix const&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7265, 7275
  (func $fn_6424 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    i32.const 8
    i32.add
    local.get 2
    call $fn_2798
    local.get 0
    i32.const 1
    i32.store8
    local.get 0
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=4 align=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6425
  ;; Public source: (anonymous namespace)::DirectMaskSubRun::glyphParams() const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7255, 7276
  (func $fn_6425 (type 2) (param i32 i32)
    local.get 0
    i32.const 0
    i32.store8
    local.get 1
    i32.load offset=8
    i32.const 1
    i32.eq
    local.set 1
    local.get 0
    i32.const 1
    i32.store8 offset=2
    local.get 0
    local.get 1
    i32.store8 offset=1)
  ;; Function 6426
  ;; Public source: (anonymous namespace)::DirectMaskSubRun::doFlatten(SkWriteBuffer&) const | src/text/gpu/SubRunContainer.cpp | match: exact
  ;; Initial table slot: 7252, 7273
  (func $fn_6426 (type 2) (param i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 80
    i32.add
    local.get 1
    call $fn_3805
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=12
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.const 16
    i32.add
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2)
    local.get 2
    local.get 0
    i64.load offset=72
    local.tee 3
    i64.store offset=8
    local.get 1
    i32.load
    i32.load offset=68
    local.set 0
    local.get 2
    local.get 3
    i64.store
    local.get 1
    local.get 2
    local.get 0
    call_indirect (type 2)
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6427
  ;; Public source: sktext::gpu::SubRunContainer::MakeInAlloc(sktext::GlyphRunList const&, SkMatrix const&, SkPaint const&, SkStrikeDeviceInfo, sktext::StrikeForGPUCacheInterface*, sktext::gpu::SubRunAllocator*, sktext::gpu::SubRunContainer::SubRunCreationBehavior, char const*)::$_2::operator()(SkZip<SkPackedGlyphID const, SkPoint const>, skgpu::MaskFormat) const | src/text/gpu/SubRunContainer.cpp | match: exact
  (func $fn_6427 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 304
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=16
    i32.load
    local.set 4
    local.get 1
    i32.load
    local.set 6
    local.get 1
    i32.load offset=4
    local.set 7
    local.get 1
    i32.load offset=8
    local.set 5
    local.get 3
    i32.const 40
    i32.add
    local.tee 8
    local.get 0
    i32.load offset=20
    i32.load
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 3
    local.get 0
    i32.load offset=24
    local.tee 1
    i64.load offset=32 align=4
    i64.store offset=80
    local.get 3
    i32.const -64
    i32.sub
    local.get 1
    v128.load offset=16 align=4
    v128.store align=8
    local.get 3
    local.get 1
    v128.load align=4
    v128.store offset=48 align=8
    local.get 0
    i32.load offset=28
    i32.load
    local.set 1
    local.get 3
    local.get 5
    i32.store offset=228
    local.get 3
    local.get 7
    i32.store offset=224
    local.get 3
    local.get 0
    v128.load align=4
    v128.store offset=24 align=8
    local.get 3
    local.get 3
    i64.load offset=224 align=4
    i64.store offset=16
    local.get 3
    i32.const 232
    i32.add
    local.get 2
    local.get 3
    i32.const 48
    i32.add
    local.get 3
    i32.const 24
    i32.add
    local.get 3
    i32.const 16
    i32.add
    local.get 1
    i32.const 1
    call $fn_2800
    local.get 3
    local.get 5
    i32.store offset=92
    local.get 3
    local.get 6
    i32.store offset=88
    local.get 3
    local.get 3
    i64.load offset=88 align=4
    i64.store offset=8
    local.get 3
    i32.const 96
    i32.add
    local.get 8
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    call $fn_2801
    local.get 4
    call $fn_829
    local.set 9
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const -8
    i32.and
    local.tee 0
    i32.store offset=4
    local.get 0
    i32.const 215
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.const 216
      i32.const 8
      call $fn_936
      local.get 1
      i32.load offset=4
      local.set 0
    end
    local.get 1
    local.get 0
    i32.const 216
    i32.sub
    i32.store offset=4
    local.get 1
    i32.load
    local.get 0
    i32.sub
    local.tee 0
    i32.const 1838708
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 8
    i32.add
    local.get 3
    i32.const 232
    i32.add
    i32.const 72
    memory.copy
    local.get 0
    i32.const 80
    i32.add
    local.get 3
    i32.const 96
    i32.add
    local.tee 1
    call $fn_2802
    local.get 0
    local.get 9
    f32.const 0x1p+0 (;=1;)
    f32.ge
    i32.store8 offset=208
    local.get 0
    i32.const 1838820
    i32.store
    local.get 1
    call $fn_1851
    local.get 4
    i32.load offset=44
    local.tee 2
    i32.load
    local.set 1
    local.get 2
    local.get 0
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 4
    local.get 0
    i32.const 4
    i32.add
    i32.store offset=44
    local.get 3
    i32.load8_u offset=44
    local.tee 0
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 3
      i32.const 96
      i32.add
      local.get 3
      i32.const 40
      i32.add
      local.get 0
      i32.const 2
      i32.shl
      i32.const 1838956
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 3
    i32.const 304
    i32.add
    global.set 0)
  ;; Function 6428
  ;; Public source: sktext::gpu::SubRunContainer::MakeInAlloc(sktext::GlyphRunList const&, SkMatrix const&, SkPaint const&, SkStrikeDeviceInfo, sktext::StrikeForGPUCacheInterface*, sktext::gpu::SubRunAllocator*, sktext::gpu::SubRunContainer::SubRunCreationBehavior, char const*)::$_0::operator()(SkZip<SkPackedGlyphID const, SkPoint const>, skgpu::MaskFormat) const | src/text/gpu/SubRunContainer.cpp | match: exact
  (func $fn_6428 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=16
    i32.load
    local.set 4
    local.get 3
    local.get 0
    v128.load align=4
    v128.store offset=40 align=8
    local.get 1
    i32.load
    local.set 5
    local.get 1
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load offset=8
    local.set 1
    local.get 3
    i32.const 32
    i32.add
    local.tee 7
    local.get 0
    i32.load offset=20
    i32.load
    local.tee 8
    local.get 8
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 0
    i32.load offset=24
    i32.load
    local.set 0
    local.get 3
    local.get 1
    i32.store offset=196
    local.get 3
    local.get 6
    i32.store offset=192
    local.get 3
    local.get 3
    v128.load offset=40 align=8
    v128.store offset=16 align=8
    local.get 3
    local.get 3
    i64.load offset=192 align=4
    i64.store offset=8
    local.get 3
    i32.const 200
    i32.add
    local.get 2
    local.get 4
    local.get 3
    i32.const 16
    i32.add
    local.get 3
    i32.const 8
    i32.add
    local.get 0
    i32.const 0
    call $fn_2800
    local.get 3
    local.get 1
    i32.store offset=60
    local.get 3
    local.get 5
    i32.store offset=56
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store
    local.get 3
    i32.const -64
    i32.sub
    local.get 7
    local.get 3
    local.get 0
    call $fn_2801
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const -8
    i32.and
    local.tee 1
    i32.store offset=4
    local.get 1
    i32.const 207
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 208
      i32.const 8
      call $fn_936
      local.get 0
      i32.load offset=4
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 208
    i32.sub
    i32.store offset=4
    local.get 0
    i32.load
    local.get 1
    i32.sub
    local.tee 0
    i32.const 1838708
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 8
    i32.add
    local.get 3
    i32.const 200
    i32.add
    i32.const 72
    memory.copy
    local.get 0
    i32.const 80
    i32.add
    local.get 3
    i32.const -64
    i32.sub
    local.tee 1
    call $fn_2802
    local.get 0
    i32.const 1838652
    i32.store
    local.get 1
    call $fn_1851
    local.get 4
    i32.load offset=44
    local.tee 2
    i32.load
    local.set 1
    local.get 2
    local.get 0
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 4
    local.get 0
    i32.const 4
    i32.add
    i32.store offset=44
    local.get 3
    i32.load8_u offset=36
    local.tee 0
    i32.const 255
    i32.ne
    if  ;; label = @1
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.const 32
      i32.add
      local.get 0
      i32.const 2
      i32.shl
      i32.const 1838956
      i32.add
      i32.load
      call_indirect (type 2)
    end
    local.get 3
    i32.const 272
    i32.add
    global.set 0)
  ;; Function 6429
  (func $fn_6429 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 v128 v128 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 2576
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 5
    i32.store offset=2332
    local.get 6
    local.get 4
    i32.store offset=2336
    local.get 5
    local.get 5
    i32.load offset=4
    i32.const -4
    i32.and
    local.tee 7
    i32.store offset=4
    local.get 7
    i32.const 47
    i32.le_s
    if  ;; label = @1
      local.get 5
      i32.const 48
      i32.const 4
      call $fn_936
      local.get 5
      i32.load offset=4
      local.set 7
    end
    local.get 5
    local.get 7
    i32.const 48
    i32.sub
    i32.store offset=4
    local.get 1
    v128.load offset=16 align=4
    local.set 50
    local.get 1
    i64.load offset=32 align=4
    local.set 48
    local.get 1
    v128.load align=4
    local.set 49
    i32.const 0
    local.set 4
    local.get 5
    i32.load
    local.get 7
    i32.sub
    local.tee 5
    i32.const 0
    i32.store offset=40
    local.get 5
    local.get 5
    i32.const 40
    i32.add
    i32.store offset=44
    local.get 5
    local.get 48
    i64.store offset=32 align=4
    local.get 5
    local.get 50
    v128.store offset=16 align=4
    local.get 5
    local.get 49
    v128.store align=4
    local.get 6
    local.get 5
    i32.store offset=2340
    local.get 3
    i32.load offset=20
    local.tee 28
    if  ;; label = @1
      local.get 6
      local.get 3
      v128.load align=4
      v128.store offset=2312 align=8
      local.get 6
      local.get 3
      i32.load offset=16
      i32.store offset=2308
      local.get 28
      f32.load offset=4
      local.set 47
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 56
        i32.mul
        local.tee 15
        i32.const 56
        i32.sub
        local.tee 7
        i32.const 56
        i32.div_u
        local.set 3
        local.get 0
        i32.load
        local.tee 9
        local.set 5
        local.get 7
        i32.const 168
        i32.ge_u
        if  ;; label = @3
          local.get 9
          i32.const 176
          i32.add
          local.set 21
          local.get 9
          i32.const 120
          i32.add
          local.set 17
          local.get 9
          i32.const -64
          i32.sub
          local.set 20
          local.get 9
          i32.const 8
          i32.add
          local.set 4
          local.get 9
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          i32.const 268435452
          i32.and
          local.tee 16
          i32.const 56
          i32.mul
          i32.add
          local.set 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.set 49
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 21
            local.get 7
            i32.const 56
            i32.mul
            local.tee 22
            i32.add
            local.get 17
            local.get 22
            i32.add
            local.get 20
            local.get 22
            i32.add
            local.get 4
            local.get 22
            i32.add
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            local.get 49
            i32x4.max_u
            local.set 49
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 16
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 49
          local.get 49
          local.get 49
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.max_u
          local.tee 49
          local.get 49
          local.get 49
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.max_u
          i32x4.extract_lane 0
          local.set 4
          local.get 3
          local.get 16
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 9
        local.get 15
        i32.add
        local.set 7
        loop  ;; label = @3
          local.get 5
          i32.load offset=8
          local.tee 3
          local.get 4
          local.get 3
          local.get 4
          i32.gt_u
          select
          local.set 4
          local.get 5
          i32.const 56
          i32.add
          local.tee 5
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i64.const 549755813888
      i64.store offset=2300 align=4
      local.get 6
      local.get 6
      i32.const 2040
      i32.add
      i32.store offset=2296
      local.get 6
      i64.const 549755813888
      i64.store offset=2032 align=4
      local.get 6
      local.get 6
      i32.const 1900
      i32.add
      i32.store offset=2028
      local.get 6
      i64.const 549755813888
      i64.store offset=1892 align=4
      local.get 6
      local.get 6
      i32.const 1376
      i32.add
      i32.store offset=1888
      local.get 6
      i64.const 549755813888
      i64.store offset=1368 align=4
      local.get 6
      local.get 6
      i32.const 1300
      i32.add
      i32.store offset=1364
      global.get 0
      i32.const 32
      i32.sub
      local.tee 20
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 2296
            i32.add
            local.tee 17
            i32.load offset=4
            local.tee 3
            local.get 4
            i32.lt_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                br_if 0 (;@6;)
                i32.const 0
                local.set 3
                local.get 17
                i32.load offset=8
                i32.const 1
                i32.shr_u
                local.get 4
                i32.ge_s
                br_if 0 (;@6;)
                local.get 4
                i32.const 1073741824
                i32.ge_u
                if  ;; label = @7
                  call $fn_230
                  local.get 17
                  i32.load offset=4
                  local.set 3
                end
                local.get 20
                i64.const 1073741823
                i64.store offset=24
                local.get 20
                i32.const 4
                i32.store offset=16
                local.get 20
                i32.const 8
                i32.add
                local.get 20
                i32.const 16
                i32.add
                local.get 3
                local.get 4
                i32.add
                f64.const 0x1p+0 (;=1;)
                call $fn_220
                local.get 20
                i32.load offset=12
                local.set 3
                local.get 20
                i32.load offset=8
                local.set 7
                block  ;; label = @7
                  local.get 17
                  i32.load offset=4
                  i32.const 2
                  i32.shl
                  local.tee 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 17
                  i32.load
                  local.get 5
                  memory.copy
                end
                local.get 17
                i32.load8_u offset=8
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 17
                  i32.load
                  call $free_if_nonzero_208
                end
                local.get 17
                local.get 7
                i32.store
                local.get 17
                local.get 3
                i32.const 1
                i32.shr_u
                i32.const 1
                i32.or
                i32.store offset=8
                local.get 17
                i32.load offset=4
                local.set 3
              end
              local.get 17
              local.get 4
              local.get 3
              i32.sub
              local.tee 3
              call $fn_408
              local.get 3
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 3
              i32.const 2
              i32.shl
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              i32.const 255
              local.get 3
              memory.fill
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.const -1
            i32.xor
            i32.add
            local.get 3
            local.get 3
            i32.const 31
            i32.shr_s
            i32.const -1
            i32.xor
            i32.and
            i32.ge_u
            br_if 1 (;@3;)
            local.get 17
            local.get 4
            i32.store offset=4
          end
          local.get 20
          i32.const 32
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 6
      i32.const 2028
      i32.add
      local.get 4
      call $fn_3543
      local.get 6
      i32.const 1888
      i32.add
      local.get 4
      call $fn_2101
      global.get 0
      i32.const 32
      i32.sub
      local.tee 20
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 1364
            i32.add
            local.tee 17
            i32.load offset=4
            local.tee 3
            local.get 4
            i32.lt_s
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                br_if 0 (;@6;)
                i32.const 0
                local.set 3
                local.get 17
                i32.load offset=8
                i32.const 1
                i32.shr_u
                local.get 4
                i32.ge_s
                br_if 0 (;@6;)
                local.get 20
                i64.const 2147483647
                i64.store offset=24
                local.get 20
                i32.const 1
                i32.store offset=16
                local.get 20
                i32.const 8
                i32.add
                local.get 20
                i32.const 16
                i32.add
                local.get 4
                f64.const 0x1p+0 (;=1;)
                call $fn_220
                local.get 20
                i32.load offset=12
                local.set 7
                local.get 20
                i32.load offset=8
                local.set 5
                block  ;; label = @7
                  local.get 17
                  i32.load offset=4
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 17
                  i32.load
                  local.get 3
                  memory.copy
                end
                local.get 17
                i32.load8_u offset=8
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 17
                  i32.load
                  call $free_if_nonzero_208
                end
                local.get 17
                local.get 5
                i32.store
                local.get 17
                i32.const 2147483647
                local.get 7
                local.get 7
                i32.const 2147483647
                i32.ge_u
                select
                i32.const 1
                i32.shl
                i32.const 1
                i32.or
                i32.store offset=8
                local.get 17
                i32.load offset=4
                local.set 3
              end
              local.get 17
              local.get 4
              local.get 3
              i32.sub
              call $fn_3481
              drop
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.const -1
            i32.xor
            i32.add
            local.get 3
            local.get 3
            i32.const 31
            i32.shr_s
            i32.const -1
            i32.xor
            i32.and
            i32.ge_u
            br_if 1 (;@3;)
            local.get 17
            local.get 4
            i32.store offset=4
          end
          local.get 20
          i32.const 32
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 6
      i64.const 549755813888
      i64.store offset=1292 align=4
      local.get 6
      local.get 6
      i32.const 1160
      i32.add
      i32.store offset=1288
      local.get 6
      i64.const 549755813888
      i64.store offset=1152 align=4
      local.get 6
      local.get 6
      i32.const 636
      i32.add
      i32.store offset=1148
      local.get 6
      i32.const 1288
      i32.add
      local.get 4
      call $fn_3543
      local.get 6
      i32.const 1148
      i32.add
      local.get 4
      call $fn_2101
      local.get 6
      i32.load offset=1148
      local.set 17
      local.get 6
      i32.load offset=1288
      local.set 20
      local.get 6
      i32.load offset=1292
      local.set 30
      local.get 0
      f32.load offset=12
      local.set 37
      local.get 0
      f32.load offset=20
      local.set 36
      local.get 6
      local.get 0
      f32.load offset=16
      f64.promote_f32
      local.get 0
      f32.load offset=24
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      f32.store offset=632
      local.get 6
      local.get 37
      f64.promote_f32
      local.get 36
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      f32.store offset=628
      global.get 0
      i32.const 48
      i32.sub
      local.tee 3
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          local.tee 21
          f32.load
          local.tee 36
          local.get 36
          f32.sub
          local.get 1
          f32.load offset=4
          f32.mul
          local.get 1
          f32.load offset=8
          f32.mul
          local.get 1
          f32.load offset=12
          f32.mul
          local.get 1
          f32.load offset=16
          f32.mul
          local.get 1
          f32.load offset=20
          f32.mul
          local.get 1
          f32.load offset=24
          local.tee 37
          f32.mul
          local.get 1
          f32.load offset=28
          local.tee 38
          f32.mul
          local.get 1
          f32.load offset=32
          local.tee 39
          f32.mul
          local.tee 36
          local.get 36
          f32.eq
          if  ;; label = @4
            local.get 1
            i32.load offset=36
            local.tee 4
            i32.const 192
            i32.and
            i32.const 128
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 15
              i32.const 15
              i32.const 15
              i32.const 192
              local.get 39
              f32.const 0x1p+0 (;=1;)
              f32.ne
              select
              local.get 38
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.get 37
              f32.const 0x0p+0 (;=0;)
              f32.ne
              select
              local.tee 4
              i32.store offset=36
            end
            local.get 4
            i32.const 8
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 3
        i32.const 4
        i32.add
        local.get 21
        call $fn_303
        i32.const 0
        local.set 4
        local.get 3
        i32.load8_u offset=44
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 21
        f32.load offset=8
        local.tee 36
        f32.abs
        f32.const 0x1.6bcc42p+46 (;=1e+14;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 36
        local.get 36
        f32.sub
        local.get 21
        f32.load offset=20
        local.tee 37
        f32.mul
        local.tee 36
        local.get 36
        f32.ne
        br_if 0 (;@2;)
        local.get 37
        f32.abs
        f32.const 0x1.6bcc42p+46 (;=1e+14;)
        f32.le
        local.set 4
      end
      local.get 3
      i32.const 48
      i32.add
      global.set 0
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 29
        local.get 1
        i32.const 56
        i32.mul
        i32.add
        local.set 32
        local.get 4
        i32.const 1
        i32.xor
        local.set 33
        local.get 6
        i32.const 2372
        i32.add
        local.set 31
        local.get 6
        i32.const 2368
        i32.add
        local.set 34
        local.get 6
        i32.const 2364
        i32.add
        local.set 35
        loop  ;; label = @3
          block  ;; label = @4
            local.get 29
            i32.load offset=8
            local.set 3
            local.get 29
            i32.load offset=4
            local.set 15
            local.get 29
            i32.load
            local.set 1
            local.get 29
            i32.const 36
            i32.add
            local.tee 22
            local.get 21
            local.get 6
            i32.const 628
            i32.add
            call $fn_3436
            local.set 40
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=48
                        i32.const 192
                        i32.and
                        i32.const 64
                        i32.eq
                        if  ;; label = @11
                          local.get 40
                          local.get 47
                          f32.lt
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 2
                          f32.load offset=40
                          f32.const 0x0p+0 (;=0;)
                          f32.ne
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                        local.get 40
                        local.get 47
                        f32.lt
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      i32.const 0
                      local.set 5
                      block  ;; label = @10
                        local.get 28
                        i32.load8_u offset=8
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=8
                        br_if 0 (;@10;)
                        local.get 40
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load8_u offset=48
                        local.tee 4
                        i32.const 64
                        i32.lt_u
                        local.get 4
                        i32.const 192
                        i32.and
                        i32.const 64
                        i32.eq
                        local.get 2
                        f32.load offset=40
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        i32.and
                        i32.or
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 28
                        i32.load8_u offset=9
                        i32.eqz
                        if  ;; label = @11
                          local.get 21
                          i32.load offset=36
                          local.tee 4
                          i32.const 192
                          i32.and
                          i32.const 128
                          i32.eq
                          if  ;; label = @12
                            local.get 21
                            i32.const 15
                            i32.const 15
                            i32.const 15
                            i32.const 192
                            local.get 21
                            f32.load offset=32
                            f32.const 0x1p+0 (;=1;)
                            f32.ne
                            select
                            local.get 21
                            f32.load offset=28
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.get 21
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
                          br_if 1 (;@10;)
                        end
                        local.get 28
                        f32.load
                        local.get 40
                        f32.le
                        i32.eqz
                        if  ;; label = @11
                          local.get 21
                          i32.load offset=36
                          local.tee 4
                          i32.const 192
                          i32.and
                          i32.const 128
                          i32.eq
                          if  ;; label = @12
                            local.get 21
                            i32.const 15
                            i32.const 15
                            i32.const 15
                            i32.const 192
                            local.get 21
                            f32.load offset=32
                            f32.const 0x1p+0 (;=1;)
                            f32.ne
                            select
                            local.get 21
                            f32.load offset=28
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.get 21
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
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 40
                        local.get 28
                        f32.load offset=4
                        f32.le
                        local.set 5
                      end
                      local.get 5
                      if  ;; label = @10
                        local.get 6
                        i32.const 2480
                        i32.add
                        local.get 2
                        call $fn_286
                        local.set 8
                        i32.const 8
                        call $allocate_or_abort_207
                        local.tee 5
                        i32.const 1
                        i32.store offset=4
                        local.get 5
                        i32.const 1838540
                        i32.store
                        local.get 6
                        i32.const 2564
                        i32.add
                        local.tee 4
                        local.get 5
                        i32.store
                        local.get 8
                        local.get 4
                        call $fn_602
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=2564
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        global.get 0
                        i32.const 32
                        i32.sub
                        local.tee 5
                        global.set 0
                        local.get 22
                        f32.load offset=4
                        local.set 37
                        block  ;; label = @11
                          local.get 22
                          local.get 21
                          local.get 6
                          i32.const 628
                          i32.add
                          call $fn_3436
                          local.tee 36
                          f32.const 0x0p+0 (;=0;)
                          f32.le
                          i32.eqz
                          if  ;; label = @12
                            local.get 37
                            local.get 36
                            f32.sub
                            f32.abs
                            f32.const 0x1p-12 (;=0.000244141;)
                            f32.le
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 37
                          local.set 36
                        end
                        local.get 22
                        i32.load
                        local.tee 4
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                        end
                        local.get 5
                        local.get 4
                        i32.store offset=12
                        local.get 5
                        local.get 22
                        i64.load offset=11 align=1
                        i64.store offset=23 align=1
                        local.get 5
                        local.get 22
                        i64.load offset=4 align=4
                        i64.store offset=16 align=4
                        f32.const 0x1p+5 (;=32;)
                        local.set 39
                        local.get 5
                        block (result f32)  ;; label = @11
                          local.get 36
                          f32.const 0x1p+5 (;=32;)
                          f32.le
                          if  ;; label = @12
                            local.get 28
                            f32.load
                            local.set 38
                            f32.const 0x1p+5 (;=32;)
                            br 1 (;@11;)
                          end
                          f32.const 0x1.2p+6 (;=72;)
                          local.set 39
                          f32.const 0x1p+5 (;=32;)
                          local.set 38
                          f32.const 0x1.2p+6 (;=72;)
                          local.get 36
                          f32.const 0x1.2p+6 (;=72;)
                          f32.le
                          br_if 0 (;@11;)
                          drop
                          local.get 28
                          f32.load offset=4
                          local.set 39
                          f32.const 0x1.2p+6 (;=72;)
                          local.set 38
                          f32.const 0x1.44p+7 (;=162;)
                        end
                        local.tee 36
                        f32.const 0x0p+0 (;=0;)
                        local.get 36
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        select
                        f32.store offset=16
                        local.get 5
                        local.get 5
                        i32.load8_u offset=28
                        i32.const 254
                        i32.and
                        i32.store8 offset=28
                        local.get 5
                        i32.const 2
                        i32.store8 offset=30
                        local.get 5
                        local.get 5
                        i32.load8_u offset=28
                        i32.const 251
                        i32.and
                        i32.store8 offset=28
                        local.get 5
                        i32.const 1
                        i32.store8 offset=29
                        local.get 39
                        local.get 37
                        f32.div
                        local.set 39
                        local.get 38
                        local.get 37
                        f32.div
                        local.set 38
                        local.get 37
                        local.get 36
                        f32.div
                        local.set 36
                        block  ;; label = @11
                          local.get 5
                          i32.load offset=12
                          local.tee 4
                          if  ;; label = @12
                            local.get 4
                            i32.const 1
                            i32.atomic.rmw.add offset=4
                            drop
                            local.get 6
                            local.get 4
                            i32.store offset=432
                            local.get 6
                            local.get 5
                            i64.load offset=16 align=4
                            i64.store offset=436 align=4
                            local.get 6
                            local.get 5
                            i64.load offset=23 align=1
                            i64.store offset=443 align=1
                            local.get 6
                            local.get 39
                            f32.store offset=460
                            local.get 6
                            local.get 38
                            f32.store offset=456
                            local.get 6
                            local.get 36
                            f32.store offset=452
                            local.get 4
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 1 (;@11;)
                            local.get 4
                            local.get 4
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                            br 1 (;@11;)
                          end
                          local.get 6
                          i32.const 0
                          i32.store offset=432
                          local.get 6
                          local.get 5
                          i64.load offset=16 align=4
                          i64.store offset=436 align=4
                          local.get 6
                          local.get 5
                          i64.load offset=23 align=1
                          i64.store offset=443 align=1
                          local.get 6
                          local.get 39
                          f32.store offset=460
                          local.get 6
                          local.get 38
                          f32.store offset=456
                          local.get 6
                          local.get 36
                          f32.store offset=452
                        end
                        local.get 5
                        i32.const 32
                        i32.add
                        global.set 0
                        local.get 2
                        f32.load offset=40
                        local.get 6
                        f32.load offset=452
                        f32.div
                        local.tee 36
                        f32.const 0x0p+0 (;=0;)
                        f32.ge
                        if  ;; label = @11
                          local.get 8
                          local.get 36
                          f32.store offset=40
                        end
                        block  ;; label = @11
                          local.get 2
                          i32.load
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 2344
                          i32.add
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load offset=40
                          call_indirect (type 2)
                          local.get 6
                          i32.load8_u offset=2356
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=2348
                            local.tee 12
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 5
                              local.get 6
                              f32.load offset=452
                              local.set 37
                              i32.const 0
                              local.set 9
                              br 1 (;@12;)
                            end
                            block  ;; label = @13
                              local.get 12
                              i32.const 1073741824
                              i32.lt_u
                              if  ;; label = @14
                                local.get 6
                                i32.load offset=2344
                                local.set 11
                                i32.const 0
                                local.set 4
                                local.get 12
                                i32.const 2
                                i32.shl
                                local.tee 7
                                call $allocate_or_abort_207
                                local.set 5
                                local.get 7
                                if  ;; label = @15
                                  local.get 5
                                  i32.const 0
                                  local.get 7
                                  memory.fill
                                end
                                local.get 5
                                local.get 7
                                i32.add
                                local.set 9
                                local.get 6
                                f32.load offset=452
                                local.set 37
                                block  ;; label = @15
                                  local.get 12
                                  i32.const 4
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 5
                                  local.get 11
                                  i32.sub
                                  i32.const 16
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                  local.get 12
                                  i32.const 1073741820
                                  i32.and
                                  local.set 4
                                  local.get 37
                                  f32x4.splat
                                  local.set 49
                                  i32.const 0
                                  local.set 7
                                  loop  ;; label = @16
                                    local.get 5
                                    local.get 7
                                    i32.const 2
                                    i32.shl
                                    local.tee 16
                                    i32.add
                                    local.get 11
                                    local.get 16
                                    i32.add
                                    v128.load align=4
                                    local.get 49
                                    f32x4.div
                                    v128.store align=4
                                    local.get 7
                                    i32.const 4
                                    i32.add
                                    local.tee 7
                                    local.get 4
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 4
                                  local.get 12
                                  i32.eq
                                  br_if 3 (;@12;)
                                end
                                local.get 4
                                i32.const 1
                                i32.or
                                local.set 7
                                local.get 12
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  local.get 5
                                  local.get 4
                                  i32.const 2
                                  i32.shl
                                  local.tee 4
                                  i32.add
                                  local.get 4
                                  local.get 11
                                  i32.add
                                  f32.load
                                  local.get 37
                                  f32.div
                                  f32.store
                                  local.get 7
                                  local.set 4
                                end
                                local.get 7
                                local.get 12
                                i32.ne
                                br_if 1 (;@13;)
                                br 2 (;@12;)
                              end
                              call $fn_225
                              unreachable
                            end
                            loop  ;; label = @13
                              local.get 5
                              local.get 4
                              i32.const 2
                              i32.shl
                              local.tee 7
                              i32.add
                              local.get 7
                              local.get 11
                              i32.add
                              f32.load
                              local.get 37
                              f32.div
                              f32.store
                              local.get 5
                              local.get 7
                              i32.const 4
                              i32.add
                              local.tee 7
                              i32.add
                              local.get 7
                              local.get 11
                              i32.add
                              f32.load
                              local.get 37
                              f32.div
                              f32.store
                              local.get 4
                              i32.const 2
                              i32.add
                              local.tee 4
                              local.get 12
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 6
                          local.get 5
                          i32.store offset=388
                          local.get 6
                          local.get 9
                          local.get 5
                          i32.sub
                          i32.const 2
                          i32.shr_s
                          i32.store offset=392
                          local.get 6
                          local.get 6
                          i64.load offset=388 align=4
                          i64.store offset=256
                          local.get 6
                          i32.const 2552
                          i32.add
                          local.get 6
                          i32.const 256
                          i32.add
                          local.get 6
                          f32.load offset=2352
                          local.get 37
                          f32.div
                          call $fn_2025
                          local.get 6
                          i32.load offset=2552
                          local.tee 4
                          if  ;; label = @12
                            local.get 4
                            i32.const 1
                            i32.atomic.rmw.add offset=4
                            drop
                          end
                          local.get 6
                          local.get 4
                          i32.store offset=344
                          local.get 8
                          local.get 6
                          i32.const 344
                          i32.add
                          call $fn_626
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=344
                            local.tee 4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 4
                            local.get 4
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=2552
                            local.tee 4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 4
                            local.get 4
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          call $free
                        end
                        local.get 6
                        i32.const 2344
                        i32.add
                        local.tee 4
                        local.get 6
                        i32.const 432
                        i32.add
                        local.get 8
                        local.get 6
                        i32.const 2312
                        i32.add
                        i32.const 0
                        i32.const 908636
                        call $fn_2105
                        local.get 6
                        i32.const 480
                        i32.add
                        local.get 4
                        call $fn_3548
                        local.set 14
                        local.get 6
                        local.get 6
                        f32.load offset=452
                        f32.store offset=616
                        local.get 6
                        local.get 6
                        i64.load offset=456 align=4
                        i64.store offset=620 align=4
                        local.get 4
                        call $fn_422
                        drop
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=432
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 8
                        call $fn_249
                        drop
                        local.get 6
                        f32.load offset=616
                        local.set 36
                        local.get 6
                        i64.const 69784829952
                        i64.store offset=464
                        local.get 6
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=448
                        local.get 6
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=432
                        local.get 6
                        i32.const 432
                        i32.add
                        f32.const 0x1p+0 (;=1;)
                        local.get 36
                        f32.div
                        local.tee 36
                        local.get 36
                        call $fn_462
                        block  ;; label = @11
                          local.get 6
                          f32.load offset=616
                          f32.abs
                          f32.const 0x1p-12 (;=0.000244141;)
                          f32.le
                          br_if 0 (;@11;)
                          local.get 6
                          f32.load offset=620
                          local.tee 37
                          f32.const 0x0p+0 (;=0;)
                          f32.ge
                          local.get 6
                          f32.load offset=624
                          local.tee 36
                          f32.const 0x0p+0 (;=0;)
                          f32.ge
                          i32.and
                          local.get 37
                          local.get 37
                          f32.sub
                          local.get 36
                          f32.mul
                          local.tee 36
                          local.get 36
                          f32.eq
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          f32.load offset=432
                          local.tee 36
                          local.get 36
                          f32.sub
                          local.get 6
                          f32.load offset=436
                          f32.mul
                          local.get 6
                          f32.load offset=440
                          f32.mul
                          local.get 6
                          f32.load offset=444
                          f32.mul
                          local.get 6
                          f32.load offset=448
                          f32.mul
                          local.get 6
                          f32.load offset=452
                          f32.mul
                          local.get 6
                          f32.load offset=456
                          local.tee 37
                          f32.mul
                          local.get 6
                          f32.load offset=460
                          local.tee 38
                          f32.mul
                          local.get 6
                          f32.load offset=464
                          local.tee 39
                          f32.mul
                          local.tee 36
                          local.get 36
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load offset=468
                          local.tee 4
                          i32.const 192
                          i32.and
                          i32.const 128
                          i32.eq
                          if  ;; label = @12
                            local.get 6
                            i32.const 15
                            i32.const 15
                            i32.const 15
                            i32.const 192
                            local.get 39
                            f32.const 0x1p+0 (;=1;)
                            f32.ne
                            select
                            local.get 38
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.get 37
                            f32.const 0x0p+0 (;=0;)
                            f32.ne
                            select
                            local.tee 4
                            i32.store offset=468
                          end
                          local.get 4
                          i32.const 8
                          i32.and
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 2344
                          i32.add
                          local.tee 11
                          local.get 6
                          i32.const 432
                          i32.add
                          local.tee 4
                          call $fn_303
                          local.get 6
                          i32.load8_u offset=2384
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 428
                          i32.add
                          local.get 6
                          i32.load offset=2336
                          local.tee 5
                          local.get 14
                          local.get 5
                          i32.load
                          i32.load offset=8
                          call_indirect (type 4)
                          local.get 6
                          local.get 3
                          i32.store offset=384
                          local.get 6
                          local.get 30
                          i32.store offset=360
                          local.get 6
                          local.get 3
                          i32.store offset=248
                          local.get 6
                          local.get 6
                          i32.load offset=2300
                          local.tee 3
                          i32.store offset=372
                          local.get 6
                          local.get 3
                          i32.store offset=232
                          local.get 6
                          local.get 15
                          i32.store offset=380
                          local.get 6
                          local.get 1
                          i32.store offset=376
                          local.get 6
                          local.get 6
                          i32.load offset=1888
                          i32.store offset=368
                          local.get 6
                          local.get 6
                          i32.load offset=2296
                          i32.store offset=364
                          local.get 6
                          local.get 17
                          i32.store offset=356
                          local.get 6
                          local.get 20
                          i32.store offset=352
                          local.get 6
                          local.get 6
                          i64.load offset=376 align=4
                          i64.store offset=240
                          local.get 6
                          local.get 6
                          i64.load offset=364 align=4
                          i64.store offset=224
                          local.get 6
                          i32.load offset=428
                          local.set 3
                          local.get 6
                          local.get 30
                          i32.store offset=216
                          local.get 6
                          local.get 6
                          i64.load offset=352 align=4
                          i64.store offset=208
                          global.get 0
                          i32.const 48
                          i32.sub
                          local.tee 10
                          global.set 0
                          local.get 10
                          i32.const 36
                          i32.add
                          local.tee 1
                          local.get 3
                          i32.store
                          local.get 3
                          local.get 3
                          i32.load
                          i32.load offset=12
                          call_indirect (type 0)
                          block (result f32)  ;; label = @12
                            local.get 6
                            i32.load offset=248
                            local.tee 9
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              i32.load offset=212
                              local.set 25
                              local.get 6
                              i32.load offset=208
                              local.set 26
                              local.get 6
                              i32.load offset=228
                              local.set 27
                              local.get 6
                              i32.load offset=224
                              local.set 23
                              i32.const 0
                              local.set 18
                              f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                              local.set 38
                              f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                              local.set 39
                              f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                              local.set 37
                              i32.const 0
                              local.set 19
                              f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                              br 1 (;@12;)
                            end
                            local.get 6
                            i32.load offset=228
                            local.set 27
                            local.get 6
                            i32.load offset=224
                            local.set 23
                            local.get 6
                            i32.load offset=212
                            local.set 25
                            local.get 6
                            i32.load offset=208
                            local.set 26
                            local.get 6
                            i32.load offset=244
                            local.set 16
                            local.get 6
                            i32.load offset=240
                            local.set 15
                            i32.const 0
                            local.set 19
                            i32.const 0
                            local.set 18
                            i32.const 0
                            local.set 24
                            v128.const i32x4 0xff7fffff 0xff7fffff 0xff7fffff 0xff7fffff
                            local.tee 51
                            local.set 52
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 16
                                local.get 24
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 12
                                f32.load
                                local.tee 36
                                local.get 36
                                f32.sub
                                local.get 12
                                f32.load offset=4
                                f32.mul
                                local.tee 36
                                local.get 36
                                f32.ne
                                br_if 0 (;@14;)
                                local.get 10
                                i32.const 16
                                i32.add
                                local.get 3
                                i32.const 6
                                local.get 15
                                local.get 24
                                i32.const 1
                                i32.shl
                                i32.add
                                local.tee 7
                                i32.load16_u
                                i32.const 2
                                i32.shl
                                local.tee 5
                                local.get 3
                                i32.load
                                i32.load offset=20
                                call_indirect (type 6)
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 10
                                    i32.load16_u offset=21 align=1
                                    i32.const 10
                                    i32.shr_u
                                    i32.const 3
                                    i32.and
                                    i32.const 1
                                    i32.sub
                                    br_table 0 (;@16;) 1 (;@15;) 2 (;@14;)
                                  end
                                  local.get 12
                                  i64.load align=4
                                  local.set 48
                                  local.get 4
                                  i32.load offset=36
                                  local.tee 8
                                  i32.const 192
                                  i32.and
                                  i32.const 128
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 4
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
                                    local.tee 8
                                    i32.store offset=36
                                  end
                                  block  ;; label = @16
                                    local.get 8
                                    i32.const 8
                                    i32.and
                                    if  ;; label = @17
                                      local.get 10
                                      local.get 48
                                      i64.store
                                      local.get 10
                                      local.get 48
                                      i64.store offset=40
                                      local.get 10
                                      i32.const 8
                                      i32.add
                                      local.get 4
                                      local.get 10
                                      call $fn_377
                                      local.get 10
                                      f32.load offset=12
                                      local.set 38
                                      local.get 10
                                      f32.load offset=8
                                      local.set 39
                                      br 1 (;@16;)
                                    end
                                    local.get 10
                                    local.get 4
                                    f32.load offset=8
                                    local.get 4
                                    f32.load
                                    local.get 48
                                    i32.wrap_i64
                                    f32.reinterpret_i32
                                    local.tee 37
                                    f32.mul
                                    local.get 4
                                    f32.load offset=4
                                    local.get 48
                                    i64.const 32
                                    i64.shr_u
                                    i32.wrap_i64
                                    f32.reinterpret_i32
                                    local.tee 36
                                    f32.mul
                                    f32.add
                                    f32.add
                                    local.tee 39
                                    f32.store offset=8
                                    local.get 10
                                    local.get 4
                                    f32.load offset=20
                                    local.get 4
                                    f32.load offset=12
                                    local.get 37
                                    f32.mul
                                    local.get 4
                                    f32.load offset=16
                                    local.get 36
                                    f32.mul
                                    f32.add
                                    f32.add
                                    local.tee 38
                                    f32.store offset=12
                                  end
                                  local.get 39
                                  local.get 39
                                  f32.sub
                                  local.get 38
                                  f32.mul
                                  local.tee 36
                                  local.get 36
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 10
                                  v128.load64_zero offset=24
                                  local.tee 49
                                  i16x8.extract_lane_s 0
                                  f32.convert_i32_s
                                  f32x4.splat
                                  local.get 49
                                  i16x8.extract_lane_s 1
                                  f32.convert_i32_s
                                  f32x4.replace_lane 1
                                  local.tee 50
                                  local.get 10
                                  v128.load32_zero offset=28
                                  local.tee 49
                                  i16x8.extract_lane_u 0
                                  f32.convert_i32_u
                                  f32x4.splat
                                  local.get 49
                                  i16x8.extract_lane_u 1
                                  f32.convert_i32_u
                                  f32x4.replace_lane 1
                                  f32x4.add
                                  v128.const i32x4 0xc0000000 0xc0000000 0xc0000000 0xc0000000
                                  f32x4.add
                                  local.get 10
                                  v128.load64_zero offset=8
                                  local.tee 49
                                  f32x4.add
                                  local.tee 53
                                  f32x4.extract_lane 1
                                  local.get 53
                                  f32x4.extract_lane 0
                                  v128.const i32x4 0xc0000000 0xc0000000 0xc0000000 0xc0000000
                                  local.get 50
                                  f32x4.sub
                                  local.get 49
                                  f32x4.sub
                                  local.tee 50
                                  f32x4.extract_lane 0
                                  local.tee 39
                                  local.get 39
                                  f32.sub
                                  local.get 50
                                  f32x4.extract_lane 1
                                  f32.neg
                                  local.tee 37
                                  f32.mul
                                  local.tee 38
                                  f32.mul
                                  f32.mul
                                  local.tee 36
                                  local.get 36
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 50
                                  f32x4.abs
                                  v128.const i32x4 0x56b5e621 0x56b5e621 0x56b5e621 0x56b5e621
                                  f32x4.le
                                  i64x2.extend_low_i32x4_s
                                  local.tee 49
                                  i32x4.extract_lane 2
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 49
                                  i32x4.extract_lane 0
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 38
                                  local.get 38
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 23
                                  local.get 19
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.get 5
                                  i32.store
                                  local.get 27
                                  local.get 19
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.get 39
                                  f32.neg
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  local.get 37
                                  i32.reinterpret_f32
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  i64.store align=4
                                  local.get 19
                                  i32.const 1
                                  i32.add
                                  local.set 19
                                  local.get 51
                                  local.get 53
                                  f32x4.pmax
                                  local.set 51
                                  local.get 52
                                  local.get 50
                                  f32x4.pmax
                                  local.set 52
                                  br 1 (;@14;)
                                end
                                local.get 12
                                i64.load align=4
                                local.set 48
                                local.get 26
                                local.get 18
                                i32.const 1
                                i32.shl
                                i32.add
                                local.get 7
                                i32.load16_u
                                i32.store16
                                local.get 25
                                local.get 18
                                i32.const 3
                                i32.shl
                                i32.add
                                local.get 48
                                i64.store align=4
                                local.get 18
                                i32.const 1
                                i32.add
                                local.set 18
                              end
                              local.get 24
                              i32.const 1
                              i32.add
                              local.tee 24
                              local.get 9
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 51
                            f32x4.extract_lane 0
                            local.set 39
                            local.get 51
                            f32x4.extract_lane 1
                            local.set 37
                            local.get 52
                            f32x4.extract_lane 1
                            local.set 38
                            local.get 52
                            f32x4.extract_lane 0
                          end
                          local.set 36
                          local.get 6
                          local.get 37
                          f32.store offset=424
                          local.get 6
                          local.get 39
                          f32.store offset=420
                          local.get 6
                          local.get 18
                          i32.store offset=408
                          local.get 6
                          local.get 19
                          i32.store offset=396
                          local.get 6
                          local.get 38
                          f32.neg
                          f32.store offset=416
                          local.get 6
                          local.get 36
                          f32.neg
                          f32.store offset=412
                          local.get 6
                          local.get 25
                          i32.const 0
                          local.get 18
                          select
                          i32.store offset=404
                          local.get 6
                          local.get 26
                          i32.const 0
                          local.get 18
                          select
                          i32.store offset=400
                          local.get 6
                          local.get 27
                          i32.const 0
                          local.get 19
                          select
                          i32.store offset=392
                          local.get 6
                          local.get 23
                          i32.const 0
                          local.get 19
                          select
                          i32.store offset=388
                          local.get 1
                          i32.load
                          local.tee 1
                          local.get 1
                          i32.load
                          i32.load offset=16
                          call_indirect (type 0)
                          local.get 10
                          i32.const 48
                          i32.add
                          global.set 0
                          local.get 6
                          i32.load offset=408
                          local.set 3
                          local.get 6
                          i32.load offset=404
                          local.set 15
                          local.get 6
                          i32.load offset=400
                          local.set 1
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=396
                            local.tee 12
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 6
                            i32.load offset=2340
                            local.set 8
                            local.get 6
                            i32.load offset=388
                            local.set 9
                            local.get 6
                            i32.load offset=392
                            local.set 16
                            local.get 6
                            i32.const 344
                            i32.add
                            local.tee 7
                            local.get 6
                            i32.load offset=428
                            local.tee 5
                            local.get 5
                            i32.load
                            i32.load offset=44
                            call_indirect (type 2)
                            local.get 6
                            i32.load offset=2332
                            local.set 23
                            local.get 6
                            local.get 12
                            i32.store offset=2568
                            local.get 6
                            local.get 16
                            i32.store offset=2564
                            local.get 6
                            local.get 6
                            v128.load offset=412 align=4
                            v128.store offset=192 align=8
                            local.get 6
                            local.get 6
                            i64.load offset=2564 align=4
                            i64.store offset=184
                            local.get 6
                            i32.const 2480
                            i32.add
                            i32.const 0
                            local.get 4
                            local.get 6
                            i32.const 192
                            i32.add
                            local.get 6
                            i32.const 184
                            i32.add
                            local.get 23
                            i32.const 1
                            call $fn_2800
                            local.get 6
                            local.get 12
                            i32.store offset=2556
                            local.get 6
                            local.get 9
                            i32.store offset=2552
                            local.get 6
                            local.get 6
                            i64.load offset=2552 align=4
                            i64.store offset=176
                            local.get 11
                            local.get 7
                            local.get 6
                            i32.const 176
                            i32.add
                            local.get 23
                            call $fn_2801
                            local.get 29
                            i32.load8_u offset=53
                            local.set 5
                            local.get 23
                            local.get 23
                            i32.load offset=4
                            i32.const -8
                            i32.and
                            local.tee 7
                            i32.store offset=4
                            local.get 7
                            i32.const 223
                            i32.le_s
                            if  ;; label = @13
                              local.get 23
                              i32.const 224
                              i32.const 8
                              call $fn_936
                              local.get 23
                              i32.load offset=4
                              local.set 7
                            end
                            local.get 23
                            local.get 7
                            i32.const 224
                            i32.sub
                            i32.store offset=4
                            local.get 23
                            i32.load
                            local.get 7
                            i32.sub
                            local.tee 7
                            i32.const 1838708
                            i32.store
                            local.get 7
                            i32.const 0
                            i32.store offset=4
                            local.get 7
                            i32.const 8
                            i32.add
                            local.get 6
                            i32.const 2480
                            i32.add
                            i32.const 72
                            memory.copy
                            local.get 7
                            i32.const 80
                            i32.add
                            local.get 6
                            i32.const 2344
                            i32.add
                            local.tee 4
                            call $fn_2802
                            local.get 7
                            local.get 5
                            i32.const 1
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 2
                            i32.lt_u
                            i32.store8 offset=209
                            local.get 7
                            local.get 5
                            i32.const 2
                            i32.eq
                            i32.store8 offset=208
                            local.get 7
                            i32.const 1838764
                            i32.store
                            local.get 7
                            local.get 6
                            i64.load offset=620 align=4
                            i64.store offset=212 align=4
                            local.get 7
                            i32.load offset=8
                            br_if 4 (;@8;)
                            local.get 4
                            call $fn_1851
                            local.get 8
                            i32.load offset=44
                            local.tee 4
                            i32.load
                            local.set 5
                            local.get 4
                            local.get 7
                            i32.store
                            local.get 5
                            if  ;; label = @13
                              local.get 5
                              local.get 5
                              i32.load
                              i32.load
                              call_indirect (type 1)
                              drop
                            end
                            local.get 8
                            local.get 7
                            i32.const 4
                            i32.add
                            i32.store offset=44
                            local.get 6
                            i32.load8_u offset=348
                            local.tee 4
                            i32.const 255
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 6
                            i32.const 2344
                            i32.add
                            local.get 6
                            i32.const 344
                            i32.add
                            local.get 4
                            i32.const 2
                            i32.shl
                            i32.const 1838956
                            i32.add
                            i32.load
                            call_indirect (type 2)
                          end
                          local.get 6
                          i32.load offset=428
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 14
                        call $fn_422
                        drop
                      end
                      local.get 2
                      i32.load offset=8
                      local.tee 4
                      if (result i32)  ;; label = @10
                        local.get 4
                        local.get 4
                        i32.load
                        i32.load offset=28
                        call_indirect (type 1)
                        i32.const 2
                        i32.eq
                      else
                        i32.const 0
                      end
                      local.get 3
                      i32.eqz
                      local.get 33
                      i32.or
                      br_if 0 (;@9;)
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 480
                      i32.add
                      local.tee 5
                      local.get 22
                      local.get 2
                      local.get 6
                      i32.const 2312
                      i32.add
                      local.get 6
                      i32.load offset=2308
                      local.get 21
                      call $fn_2105
                      local.get 6
                      i32.const 2564
                      i32.add
                      local.tee 9
                      local.get 6
                      i32.load offset=2336
                      local.tee 4
                      local.get 5
                      local.get 4
                      i32.load
                      i32.load offset=8
                      call_indirect (type 4)
                      local.get 28
                      i32.load8_u offset=11
                      local.get 6
                      local.get 6
                      i32.load offset=1364
                      i32.store offset=324
                      local.get 6
                      local.get 3
                      i32.store offset=340
                      local.get 6
                      local.get 30
                      i32.store offset=312
                      local.get 6
                      local.get 3
                      i32.store offset=168
                      local.get 6
                      local.get 15
                      i32.store offset=336
                      local.get 6
                      local.get 1
                      i32.store offset=332
                      local.get 6
                      local.get 6
                      i32.load offset=2300
                      i32.store offset=328
                      local.get 6
                      local.get 6
                      i32.load offset=1888
                      i32.store offset=320
                      local.get 6
                      local.get 6
                      i32.load offset=2296
                      i32.store offset=316
                      local.get 6
                      local.get 17
                      i32.store offset=308
                      local.get 6
                      local.get 20
                      i32.store offset=304
                      local.get 6
                      local.get 6
                      i64.load offset=332 align=4
                      i64.store offset=160
                      local.get 6
                      i32.load offset=2564
                      local.set 1
                      local.get 6
                      local.get 6
                      v128.load offset=316 align=4
                      v128.store offset=144 align=8
                      local.get 6
                      local.get 30
                      i32.store offset=136
                      local.get 6
                      local.get 6
                      i64.load offset=304 align=4
                      i64.store offset=128
                      local.get 6
                      i32.const 2344
                      i32.add
                      local.set 10
                      i32.const 2
                      i32.shl
                      i32.const 4
                      i32.and
                      local.set 8
                      global.get 0
                      i32.const 96
                      i32.sub
                      local.tee 13
                      global.set 0
                      local.get 1
                      local.tee 3
                      local.get 3
                      i32.load
                      i32.load offset=40
                      call_indirect (type 1)
                      v128.load64_zero offset=16 align=4
                      local.set 53
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=40
                      call_indirect (type 1)
                      local.tee 1
                      f32.load offset=4
                      local.set 37
                      local.get 1
                      f32.load
                      local.set 36
                      local.get 13
                      local.get 21
                      i64.load offset=32 align=4
                      i64.store offset=88
                      local.get 13
                      local.get 21
                      v128.load offset=16 align=4
                      v128.store offset=72 align=8
                      local.get 13
                      local.get 21
                      v128.load align=4
                      v128.store offset=56 align=8
                      local.get 13
                      i32.const 56
                      i32.add
                      local.get 36
                      local.get 37
                      call $fn_397
                      local.get 13
                      i32.const 52
                      i32.add
                      local.tee 1
                      local.get 3
                      i32.store
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=12
                      call_indirect (type 0)
                      local.get 6
                      i32.load offset=144
                      local.set 11
                      block (result f32)  ;; label = @10
                        local.get 6
                        i32.load offset=168
                        local.tee 16
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i32.load offset=132
                          local.set 27
                          local.get 6
                          i32.load offset=128
                          local.set 24
                          local.get 6
                          i32.load offset=152
                          local.set 23
                          local.get 6
                          i32.load offset=148
                          local.set 14
                          i32.const 0
                          local.set 18
                          f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                          local.set 38
                          f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                          local.set 39
                          f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                          local.set 37
                          i32.const 0
                          local.set 19
                          f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                          br 1 (;@10;)
                        end
                        local.get 6
                        i32.load offset=152
                        local.set 23
                        local.get 6
                        i32.load offset=148
                        local.set 14
                        local.get 6
                        i32.load offset=132
                        local.set 27
                        local.get 6
                        i32.load offset=128
                        local.set 24
                        local.get 6
                        i32.load offset=164
                        local.set 15
                        local.get 6
                        i32.load offset=160
                        local.set 7
                        i32.const 0
                        local.set 19
                        i32.const 0
                        local.set 18
                        i32.const 0
                        local.set 26
                        v128.const i32x4 0xff7fffff 0xff7fffff 0xff7fffff 0xff7fffff
                        local.tee 54
                        local.set 55
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 15
                            local.get 26
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 25
                            f32.load
                            local.tee 36
                            local.get 36
                            f32.sub
                            local.get 25
                            f32.load offset=4
                            f32.mul
                            local.tee 36
                            local.get 36
                            f32.ne
                            br_if 0 (;@12;)
                            local.get 25
                            i64.load align=4
                            local.set 48
                            local.get 13
                            i32.load offset=92
                            local.tee 4
                            i32.const 192
                            i32.and
                            i32.const 128
                            i32.eq
                            if  ;; label = @13
                              local.get 13
                              i32.const 15
                              i32.const 15
                              i32.const 15
                              i32.const 192
                              local.get 13
                              f32.load offset=88
                              f32.const 0x1p+0 (;=1;)
                              f32.ne
                              select
                              local.get 13
                              f32.load offset=84
                              f32.const 0x0p+0 (;=0;)
                              f32.ne
                              select
                              local.get 13
                              f32.load offset=80
                              f32.const 0x0p+0 (;=0;)
                              f32.ne
                              select
                              local.tee 4
                              i32.store offset=92
                            end
                            local.get 7
                            local.get 26
                            i32.const 1
                            i32.shl
                            i32.add
                            local.set 12
                            block  ;; label = @13
                              local.get 4
                              i32.const 8
                              i32.and
                              if  ;; label = @14
                                local.get 13
                                local.get 48
                                i64.store offset=8
                                local.get 13
                                local.get 48
                                i64.store offset=24
                                local.get 13
                                i32.const 40
                                i32.add
                                local.get 13
                                i32.const 56
                                i32.add
                                local.get 13
                                i32.const 8
                                i32.add
                                call $fn_377
                                local.get 13
                                f32.load offset=44
                                local.set 38
                                local.get 13
                                f32.load offset=40
                                local.set 39
                                br 1 (;@13;)
                              end
                              local.get 13
                              local.get 13
                              f32.load offset=64
                              local.get 13
                              f32.load offset=56
                              local.get 48
                              i32.wrap_i64
                              f32.reinterpret_i32
                              local.tee 37
                              f32.mul
                              local.get 13
                              f32.load offset=60
                              local.get 48
                              i64.const 32
                              i64.shr_u
                              i32.wrap_i64
                              f32.reinterpret_i32
                              local.tee 36
                              f32.mul
                              f32.add
                              f32.add
                              local.tee 39
                              f32.store offset=40
                              local.get 13
                              local.get 13
                              f32.load offset=76
                              local.get 13
                              f32.load offset=68
                              local.get 37
                              f32.mul
                              local.get 13
                              f32.load offset=72
                              local.get 36
                              f32.mul
                              f32.add
                              f32.add
                              local.tee 38
                              f32.store offset=44
                            end
                            local.get 12
                            i32.load16_u
                            local.set 4
                            block  ;; label = @13
                              local.get 39
                              local.get 39
                              f32.sub
                              local.get 38
                              f32.mul
                              local.tee 36
                              local.get 36
                              f32.ne
                              if  ;; label = @14
                                local.get 25
                                i64.load align=4
                                local.set 48
                                local.get 24
                                local.get 18
                                i32.const 1
                                i32.shl
                                i32.add
                                local.get 4
                                i32.store16
                                br 1 (;@13;)
                              end
                              local.get 13
                              i32.const 24
                              i32.add
                              local.get 3
                              local.get 8
                              local.get 4
                              i32.const 2
                              i32.shl
                              local.get 53
                              local.get 13
                              v128.load64_zero offset=40
                              local.tee 49
                              local.get 49
                              f32x4.floor
                              f32x4.sub
                              v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                              f32x4.add
                              v128.const i32x4 0x40800000 0x49800000 0x00000000 0x00000000
                              f32x4.mul
                              i32x4.trunc_sat_f32x4_s
                              v128.and
                              local.tee 49
                              i32x4.extract_lane 0
                              i32.or
                              local.get 49
                              i32x4.extract_lane 1
                              i32.or
                              local.tee 5
                              local.get 3
                              i32.load
                              i32.load offset=20
                              call_indirect (type 6)
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 13
                                  i32.load16_u offset=29 align=1
                                  i32.const 4
                                  i32.shr_u
                                  local.get 8
                                  i32.shr_u
                                  i32.const 3
                                  i32.and
                                  i32.const 1
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 3 (;@12;)
                                end
                                local.get 13
                                local.get 13
                                v128.load64_zero offset=32
                                local.tee 49
                                i16x8.extract_lane_s 0
                                f32.convert_i32_s
                                f32x4.splat
                                local.get 49
                                i16x8.extract_lane_s 1
                                f32.convert_i32_s
                                f32x4.replace_lane 1
                                local.tee 50
                                f32x4.neg
                                local.get 13
                                v128.load64_zero offset=40
                                f32x4.floor
                                local.tee 49
                                f32x4.sub
                                local.tee 51
                                f32x4.extract_lane 1
                                f32.neg
                                local.tee 39
                                f32.store offset=20
                                local.get 13
                                local.get 51
                                f32x4.extract_lane 0
                                local.tee 38
                                f32.neg
                                local.tee 37
                                f32.store offset=16
                                local.get 13
                                local.get 13
                                i64.load offset=16 align=4
                                i64.store
                                local.get 13
                                v128.load32_zero offset=36
                                local.set 52
                                i32.const 0
                                local.set 4
                                block  ;; label = @15
                                  local.get 13
                                  f32.load
                                  local.tee 36
                                  local.get 36
                                  f32.floor
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 13
                                  f32.load offset=4
                                  local.tee 41
                                  f32.abs
                                  f32.const 0x1p+21 (;=2.09715e+06;)
                                  f32.le
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 36
                                  f32.abs
                                  f32.const 0x1p+21 (;=2.09715e+06;)
                                  f32.le
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 36
                                  local.get 36
                                  f32.sub
                                  local.get 41
                                  f32.mul
                                  local.tee 36
                                  local.get 36
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 41
                                  local.get 41
                                  f32.floor
                                  f32.eq
                                  local.set 4
                                end
                                block  ;; label = @15
                                  local.get 4
                                  if  ;; label = @16
                                    local.get 38
                                    local.get 38
                                    f32.sub
                                    local.get 39
                                    f32.mul
                                    local.get 49
                                    local.get 50
                                    local.get 52
                                    i16x8.extract_lane_u 0
                                    f32.convert_i32_u
                                    f32x4.splat
                                    local.get 52
                                    i16x8.extract_lane_u 1
                                    f32.convert_i32_u
                                    f32x4.replace_lane 1
                                    f32x4.add
                                    f32x4.add
                                    local.tee 49
                                    f32x4.extract_lane 0
                                    f32.mul
                                    local.get 49
                                    f32x4.extract_lane 1
                                    f32.mul
                                    local.tee 36
                                    local.get 36
                                    f32.eq
                                    br_if 1 (;@15;)
                                  end
                                  local.get 25
                                  i64.load align=4
                                  local.set 48
                                  local.get 24
                                  local.get 18
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  local.get 12
                                  i32.load16_u
                                  i32.store16
                                  br 2 (;@13;)
                                end
                                local.get 13
                                i32.load8_u offset=29
                                local.set 4
                                local.get 11
                                local.get 19
                                i32.const 2
                                i32.shl
                                i32.add
                                local.get 5
                                i32.store
                                local.get 14
                                local.get 19
                                i32.const 3
                                i32.shl
                                i32.add
                                local.get 37
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                local.get 39
                                i32.reinterpret_f32
                                i64.extend_i32_u
                                i64.const 32
                                i64.shl
                                i64.or
                                i64.store align=4
                                local.get 19
                                local.get 23
                                i32.add
                                local.get 4
                                i32.const 1
                                i32.shr_u
                                i32.const 7
                                i32.and
                                i32.store8
                                local.get 19
                                i32.const 1
                                i32.add
                                local.set 19
                                local.get 54
                                local.get 49
                                f32x4.pmax
                                local.set 54
                                local.get 55
                                local.get 51
                                f32x4.pmax
                                local.set 55
                                br 2 (;@12;)
                              end
                              local.get 25
                              i64.load align=4
                              local.set 48
                              local.get 24
                              local.get 18
                              i32.const 1
                              i32.shl
                              i32.add
                              local.get 12
                              i32.load16_u
                              i32.store16
                            end
                            local.get 27
                            local.get 18
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 48
                            i64.store align=4
                            local.get 18
                            i32.const 1
                            i32.add
                            local.set 18
                          end
                          local.get 26
                          i32.const 1
                          i32.add
                          local.tee 26
                          local.get 16
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 54
                        f32x4.extract_lane 0
                        local.set 39
                        local.get 54
                        f32x4.extract_lane 1
                        local.set 37
                        local.get 55
                        f32x4.extract_lane 1
                        local.set 38
                        local.get 55
                        f32x4.extract_lane 0
                      end
                      local.set 36
                      local.get 10
                      local.get 37
                      f32.store offset=40
                      local.get 10
                      local.get 39
                      f32.store offset=36
                      local.get 10
                      local.get 18
                      i32.store offset=24
                      local.get 10
                      local.get 19
                      i32.store offset=12
                      local.get 10
                      local.get 38
                      f32.neg
                      f32.store offset=32
                      local.get 10
                      local.get 36
                      f32.neg
                      f32.store offset=28
                      local.get 10
                      local.get 27
                      i32.const 0
                      local.get 18
                      select
                      i32.store offset=20
                      local.get 10
                      local.get 24
                      i32.const 0
                      local.get 18
                      select
                      i32.store offset=16
                      local.get 10
                      local.get 23
                      i32.const 0
                      local.get 19
                      select
                      i32.store offset=8
                      local.get 10
                      local.get 14
                      i32.const 0
                      local.get 19
                      select
                      i32.store offset=4
                      local.get 10
                      local.get 11
                      i32.const 0
                      local.get 19
                      select
                      i32.store
                      local.get 1
                      i32.load
                      local.tee 1
                      local.get 1
                      i32.load
                      i32.load offset=16
                      call_indirect (type 0)
                      local.get 13
                      i32.const 96
                      i32.add
                      global.set 0
                      local.get 6
                      i32.load offset=2368
                      local.set 3
                      local.get 6
                      i32.load offset=2364
                      local.set 15
                      local.get 6
                      i32.load offset=2360
                      local.set 1
                      local.get 6
                      i32.load offset=2356
                      local.tee 14
                      if  ;; label = @10
                        local.get 6
                        local.get 31
                        v128.load align=4
                        v128.store offset=2480 align=8
                        local.get 6
                        i32.load offset=2344
                        local.set 12
                        local.get 6
                        i32.load offset=2348
                        local.set 8
                        local.get 6
                        i32.load offset=2352
                        local.set 11
                        local.get 6
                        local.get 6
                        i32.const 2332
                        i32.add
                        i32.store offset=2504
                        local.get 6
                        local.get 9
                        i32.store offset=2500
                        local.get 6
                        local.get 6
                        i32.const 2340
                        i32.add
                        i32.store offset=2496
                        local.get 11
                        i32.load8_u
                        local.tee 4
                        i32.const 6
                        i32.ge_u
                        br_if 6 (;@4;)
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.const 860536
                        i32.add
                        i32.load
                        local.set 7
                        i32.const 1
                        local.set 4
                        i32.const 0
                        local.set 5
                        local.get 14
                        i32.const 1
                        i32.ne
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 4
                            local.get 11
                            i32.add
                            i32.load8_u
                            local.tee 16
                            i32.const 6
                            i32.ge_u
                            br_if 8 (;@4;)
                            local.get 16
                            i32.const 2
                            i32.shl
                            i32.const 860536
                            i32.add
                            i32.load
                            local.tee 16
                            local.get 7
                            i32.ne
                            if  ;; label = @13
                              local.get 6
                              local.get 4
                              local.get 5
                              i32.sub
                              local.tee 9
                              i32.store offset=440
                              local.get 6
                              local.get 9
                              i32.store offset=120
                              local.get 6
                              i32.const 0
                              local.get 8
                              local.get 5
                              i32.const 3
                              i32.shl
                              i32.add
                              local.get 4
                              local.get 5
                              i32.eq
                              local.tee 9
                              select
                              i32.store offset=436
                              local.get 6
                              i32.const 0
                              local.get 12
                              local.get 5
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 9
                              select
                              i32.store offset=432
                              local.get 6
                              local.get 6
                              i64.load offset=432 align=4
                              i64.store offset=112
                              local.get 6
                              i32.const 2480
                              i32.add
                              local.get 6
                              i32.const 112
                              i32.add
                              local.get 7
                              call $fn_6428
                              local.get 16
                              local.set 7
                              local.get 4
                              local.set 5
                            end
                            local.get 4
                            i32.const 1
                            i32.add
                            local.tee 4
                            local.get 14
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 6
                        local.get 14
                        local.get 5
                        i32.sub
                        local.tee 4
                        i32.store offset=396
                        local.get 6
                        local.get 4
                        i32.store offset=104
                        local.get 6
                        i32.const 0
                        local.get 8
                        local.get 5
                        i32.const 3
                        i32.shl
                        i32.add
                        local.get 5
                        local.get 14
                        i32.eq
                        local.tee 4
                        select
                        i32.store offset=392
                        local.get 6
                        i32.const 0
                        local.get 12
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 4
                        select
                        i32.store offset=388
                        local.get 6
                        local.get 6
                        i64.load offset=388 align=4
                        i64.store offset=96
                        local.get 6
                        i32.const 2480
                        i32.add
                        local.get 6
                        i32.const 96
                        i32.add
                        local.get 7
                        call $fn_6428
                      end
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=2564
                        local.tee 4
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 4
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 6
                      i32.const 480
                      i32.add
                      call $fn_422
                      drop
                    end
                    local.get 3
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 6
                    i32.const 480
                    i32.add
                    local.tee 4
                    local.get 22
                    local.get 2
                    local.get 6
                    i32.const 2312
                    i32.add
                    local.get 6
                    i32.load offset=2308
                    call $fn_3546
                    block  ;; label = @9
                      local.get 6
                      f32.load offset=616
                      f32.abs
                      f32.const 0x1p-12 (;=0.000244141;)
                      f32.le
                      if  ;; label = @10
                        local.get 4
                        call $fn_422
                        drop
                        local.get 3
                        local.set 7
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.const 432
                      i32.add
                      local.get 6
                      i32.load offset=2336
                      local.tee 4
                      local.get 6
                      i32.const 480
                      i32.add
                      local.get 4
                      i32.load
                      i32.load offset=8
                      call_indirect (type 4)
                      local.get 6
                      i32.load offset=1888
                      local.set 11
                      local.get 6
                      i32.load offset=2028
                      local.set 12
                      i32.const 0
                      local.set 14
                      local.get 6
                      i32.const 2480
                      i32.add
                      local.tee 5
                      local.get 6
                      i32.load offset=432
                      local.tee 9
                      local.tee 4
                      i32.store
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=12
                      call_indirect (type 0)
                      i32.const 0
                      local.set 7
                      i32.const 0
                      local.set 4
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 15
                          local.get 4
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 8
                          f32.load offset=4
                          local.tee 36
                          f32.abs
                          f32.const 0x1.6bcc42p+46 (;=1e+14;)
                          f32.le
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 8
                          f32.load
                          local.tee 37
                          f32.abs
                          f32.const 0x1.6bcc42p+46 (;=1e+14;)
                          f32.le
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 37
                          local.get 37
                          f32.sub
                          local.get 36
                          f32.mul
                          local.tee 36
                          local.get 36
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 2344
                          i32.add
                          local.get 9
                          i32.const 10
                          local.get 1
                          local.get 4
                          i32.const 1
                          i32.shl
                          i32.add
                          local.tee 16
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          local.get 9
                          i32.load
                          i32.load offset=20
                          call_indirect (type 6)
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              i32.load16_u offset=2349 align=1
                              i32.const 14
                              i32.shr_u
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 8
                            i64.load align=4
                            local.set 48
                            local.get 12
                            local.get 14
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 16
                            i32.load16_u
                            i32.store16
                            local.get 11
                            local.get 14
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 48
                            i64.store align=4
                            local.get 14
                            i32.const 1
                            i32.add
                            local.set 14
                            br 1 (;@11;)
                          end
                          local.get 8
                          i64.load align=4
                          local.set 48
                          local.get 20
                          local.get 7
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 16
                          i32.load16_u
                          i32.store16
                          local.get 17
                          local.get 7
                          i32.const 3
                          i32.shl
                          i32.add
                          local.get 48
                          i64.store align=4
                          local.get 7
                          i32.const 1
                          i32.add
                          local.set 7
                        end
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        local.get 3
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 5
                      i32.load
                      local.tee 1
                      local.get 1
                      i32.load
                      i32.load offset=16
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 14
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        f32.load offset=616
                        local.set 36
                        local.get 6
                        i32.load offset=2340
                        local.set 9
                        local.get 6
                        i32.const 2480
                        i32.add
                        local.get 6
                        i32.load offset=432
                        local.tee 1
                        local.get 1
                        i32.load
                        i32.load offset=44
                        call_indirect (type 2)
                        local.get 6
                        i32.load offset=2332
                        local.set 8
                        local.get 14
                        i32.const 268434944
                        i32.lt_u
                        local.tee 1
                        i32.eqz
                        if  ;; label = @11
                          call $fn_1850
                        end
                        local.get 8
                        local.get 8
                        i32.load offset=4
                        i32.const -4
                        i32.and
                        local.tee 5
                        i32.store offset=4
                        local.get 14
                        i32.const 3
                        i32.shl
                        local.tee 4
                        local.get 5
                        i32.gt_s
                        if  ;; label = @11
                          local.get 8
                          local.get 4
                          i32.const 4
                          call $fn_936
                          local.get 8
                          i32.load offset=4
                          local.set 5
                        end
                        local.get 8
                        local.get 5
                        local.get 4
                        i32.sub
                        i32.store offset=4
                        local.get 8
                        i32.load
                        local.get 5
                        i32.sub
                        local.set 16
                        local.get 4
                        if  ;; label = @11
                          local.get 16
                          local.get 11
                          local.get 4
                          memory.copy
                        end
                        local.get 1
                        i32.eqz
                        if  ;; label = @11
                          call $fn_1850
                        end
                        local.get 8
                        local.get 8
                        i32.load offset=4
                        i32.const -4
                        i32.and
                        local.tee 15
                        i32.store offset=4
                        local.get 4
                        local.get 15
                        i32.gt_s
                        if  ;; label = @11
                          local.get 8
                          local.get 4
                          i32.const 4
                          call $fn_936
                          local.get 8
                          i32.load offset=4
                          local.set 15
                        end
                        local.get 8
                        local.get 15
                        local.get 4
                        i32.sub
                        i32.store offset=4
                        local.get 8
                        i32.load
                        local.tee 1
                        local.get 15
                        i32.sub
                        local.set 11
                        block  ;; label = @11
                          local.get 14
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 3
                          i32.const 0
                          local.set 5
                          block  ;; label = @12
                            local.get 14
                            i32.const 12
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 15
                            i32.sub
                            local.tee 1
                            i32.const 4
                            i32.add
                            local.get 12
                            local.get 14
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.lt_u
                            local.get 12
                            local.get 1
                            local.get 4
                            i32.add
                            i32.const 2
                            i32.sub
                            i32.lt_u
                            i32.and
                            br_if 0 (;@12;)
                            local.get 14
                            i32.const 2147483644
                            i32.and
                            local.set 5
                            i32.const 0
                            local.set 15
                            loop  ;; label = @13
                              local.get 12
                              local.get 15
                              i32.const 1
                              i32.shl
                              i32.add
                              v128.load64_zero align=2
                              local.set 49
                              local.get 11
                              local.get 15
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 1
                              i32.const 0
                              i32.store offset=24
                              local.get 1
                              i32.const 0
                              i32.store offset=16
                              local.get 1
                              i32.const 0
                              i32.store offset=8
                              local.get 1
                              i32.const 0
                              i32.store
                              local.get 1
                              local.get 49
                              v128.store16_lane offset=28 3
                              local.get 1
                              local.get 49
                              v128.store16_lane offset=20 2
                              local.get 1
                              local.get 49
                              v128.store16_lane offset=12 1
                              local.get 1
                              local.get 49
                              v128.store16_lane offset=4 0
                              local.get 15
                              i32.const 4
                              i32.add
                              local.tee 15
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 5
                            local.get 14
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          local.get 5
                          local.set 4
                          local.get 14
                          i32.const 3
                          i32.and
                          local.tee 15
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 11
                              local.get 4
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 1
                              local.get 12
                              local.get 4
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.load16_u
                              i32.store16 offset=4
                              local.get 1
                              i32.const 0
                              i32.store
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                              local.get 3
                              i32.const 1
                              i32.add
                              local.tee 3
                              local.get 15
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 5
                          local.get 14
                          i32.sub
                          i32.const -4
                          i32.gt_u
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 11
                            local.get 4
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 1
                            local.get 12
                            local.get 4
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            i32.store16 offset=4
                            local.get 1
                            i32.const 0
                            i32.store
                            local.get 11
                            local.get 4
                            i32.const 1
                            i32.add
                            local.tee 3
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 1
                            local.get 12
                            local.get 3
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            i32.store16 offset=4
                            local.get 1
                            i32.const 0
                            i32.store
                            local.get 11
                            local.get 4
                            i32.const 2
                            i32.add
                            local.tee 3
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 1
                            local.get 12
                            local.get 3
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            i32.store16 offset=4
                            local.get 1
                            i32.const 0
                            i32.store
                            local.get 11
                            local.get 4
                            i32.const 3
                            i32.add
                            local.tee 3
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 1
                            local.get 12
                            local.get 3
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            i32.store16 offset=4
                            local.get 1
                            i32.const 0
                            i32.store
                            local.get 4
                            i32.const 4
                            i32.add
                            local.tee 4
                            local.get 14
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 6
                        local.get 14
                        i32.store offset=2360
                        local.get 6
                        local.get 11
                        i32.store offset=2356
                        local.get 6
                        local.get 14
                        i32.store offset=2352
                        local.get 6
                        local.get 16
                        i32.store offset=2348
                        local.get 6
                        local.get 36
                        f32.store offset=2344
                        local.get 35
                        local.get 6
                        i32.const 2480
                        i32.add
                        call $fn_1795
                        local.set 3
                        local.get 6
                        i32.const 0
                        i32.store8 offset=2372
                        local.get 8
                        local.get 8
                        i32.load offset=4
                        i32.const -4
                        i32.and
                        local.tee 4
                        i32.store offset=4
                        local.get 4
                        i32.const 39
                        i32.le_s
                        if  ;; label = @11
                          local.get 8
                          i32.const 40
                          i32.const 4
                          call $fn_936
                          local.get 8
                          i32.load offset=4
                          local.set 4
                        end
                        local.get 8
                        local.get 4
                        i32.const 40
                        i32.sub
                        i32.store offset=4
                        local.get 8
                        i32.load
                        local.get 4
                        i32.sub
                        local.tee 4
                        i32.const 1838920
                        i32.store
                        local.get 4
                        i32.const 0
                        i32.store offset=4
                        local.get 4
                        local.get 6
                        f32.load offset=2344
                        f32.store offset=8
                        local.get 4
                        local.get 6
                        i64.load offset=2348 align=4
                        i64.store offset=12 align=4
                        local.get 4
                        local.get 6
                        i64.load offset=2356 align=4
                        i64.store offset=20 align=4
                        local.get 4
                        i32.const 28
                        i32.add
                        local.get 3
                        call $fn_1795
                        drop
                        local.get 4
                        i32.const 0
                        i32.store8 offset=36
                        local.get 6
                        i32.load8_u offset=2368
                        local.tee 1
                        i32.const 255
                        i32.ne
                        if  ;; label = @11
                          local.get 6
                          i32.const 388
                          i32.add
                          local.get 3
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.const 1838956
                          i32.add
                          i32.load
                          call_indirect (type 2)
                        end
                        local.get 9
                        i32.load offset=44
                        local.tee 1
                        i32.load
                        local.set 3
                        local.get 1
                        local.get 4
                        i32.store
                        local.get 3
                        if  ;; label = @11
                          local.get 3
                          local.get 3
                          i32.load
                          i32.load
                          call_indirect (type 1)
                          drop
                        end
                        local.get 9
                        local.get 4
                        i32.const 4
                        i32.add
                        i32.store offset=44
                        local.get 6
                        i32.load8_u offset=2484
                        local.tee 1
                        i32.const 255
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 2344
                        i32.add
                        local.get 6
                        i32.const 2480
                        i32.add
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.const 1838956
                        i32.add
                        i32.load
                        call_indirect (type 2)
                      end
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=432
                        local.tee 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 6
                      i32.const 480
                      i32.add
                      call $fn_422
                      drop
                      local.get 17
                      local.set 15
                      local.get 20
                      local.set 1
                      local.get 7
                      i32.eqz
                      br_if 4 (;@5;)
                    end
                    local.get 6
                    i32.const 480
                    i32.add
                    local.tee 3
                    local.get 22
                    local.get 2
                    local.get 6
                    i32.const 2312
                    i32.add
                    local.get 6
                    i32.load offset=2308
                    call $fn_3546
                    block  ;; label = @9
                      local.get 6
                      f32.load offset=616
                      f32.abs
                      f32.const 0x1p-12 (;=0.000244141;)
                      f32.le
                      if  ;; label = @10
                        local.get 3
                        call $fn_422
                        drop
                        local.get 7
                        local.set 5
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.const 432
                      i32.add
                      local.get 6
                      i32.load offset=2336
                      local.tee 3
                      local.get 6
                      i32.const 480
                      i32.add
                      local.get 3
                      i32.load
                      i32.load offset=8
                      call_indirect (type 4)
                      local.get 6
                      i32.load offset=1888
                      local.set 12
                      local.get 6
                      i32.load offset=2028
                      local.set 8
                      i32.const 0
                      local.set 3
                      local.get 6
                      i32.const 2480
                      i32.add
                      local.tee 16
                      local.get 6
                      i32.load offset=432
                      local.tee 11
                      local.tee 4
                      i32.store
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=12
                      call_indirect (type 0)
                      i32.const 0
                      local.set 5
                      i32.const 0
                      local.set 4
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 15
                          local.get 4
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 14
                          f32.load offset=4
                          local.tee 36
                          f32.abs
                          f32.const 0x1.6bcc42p+46 (;=1e+14;)
                          f32.le
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 14
                          f32.load
                          local.tee 37
                          f32.abs
                          f32.const 0x1.6bcc42p+46 (;=1e+14;)
                          f32.le
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 37
                          local.get 37
                          f32.sub
                          local.get 36
                          f32.mul
                          local.tee 36
                          local.get 36
                          f32.ne
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 2344
                          i32.add
                          local.get 11
                          i32.const 8
                          local.get 1
                          local.get 4
                          i32.const 1
                          i32.shl
                          i32.add
                          local.tee 9
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          local.get 11
                          i32.load
                          i32.load offset=20
                          call_indirect (type 6)
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              i32.load16_u offset=2349 align=1
                              i32.const 12
                              i32.shr_u
                              i32.const 3
                              i32.and
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 14
                            i64.load align=4
                            local.set 48
                            local.get 8
                            local.get 3
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 9
                            i32.load16_u
                            i32.store16
                            local.get 12
                            local.get 3
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 48
                            i64.store align=4
                            local.get 3
                            i32.const 1
                            i32.add
                            local.set 3
                            br 1 (;@11;)
                          end
                          local.get 14
                          i64.load align=4
                          local.set 48
                          local.get 20
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 9
                          i32.load16_u
                          i32.store16
                          local.get 17
                          local.get 5
                          i32.const 3
                          i32.shl
                          i32.add
                          local.get 48
                          i64.store align=4
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                        end
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 16
                      i32.load
                      local.tee 1
                      local.get 1
                      i32.load
                      i32.load offset=16
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1
                        local.set 1
                        local.get 28
                        i32.load8_u offset=10
                        i32.eqz
                        if  ;; label = @11
                          local.get 29
                          i32.load8_u offset=53
                          i32.const 1
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 2
                          i32.lt_u
                          local.set 1
                        end
                        local.get 6
                        f32.load offset=616
                        local.set 36
                        local.get 6
                        i32.load offset=2340
                        local.set 16
                        local.get 6
                        i32.const 2480
                        i32.add
                        local.get 6
                        i32.load offset=432
                        local.tee 4
                        local.get 4
                        i32.load
                        i32.load offset=44
                        call_indirect (type 2)
                        local.get 6
                        i32.load offset=2332
                        local.set 9
                        local.get 3
                        i32.const 178956630
                        i32.ge_u
                        if  ;; label = @11
                          call $fn_1850
                        end
                        local.get 9
                        local.get 9
                        i32.load offset=4
                        i32.const -4
                        i32.and
                        local.tee 4
                        i32.store offset=4
                        local.get 3
                        i32.const 12
                        i32.mul
                        local.tee 7
                        local.get 4
                        i32.gt_s
                        if  ;; label = @11
                          local.get 9
                          local.get 7
                          i32.const 4
                          call $fn_936
                          local.get 9
                          i32.load offset=4
                          local.set 4
                        end
                        local.get 9
                        local.get 4
                        local.get 7
                        i32.sub
                        i32.store offset=4
                        local.get 3
                        i32.const 0
                        i32.le_s
                        br_if 3 (;@7;)
                        local.get 9
                        i32.load
                        local.get 4
                        i32.sub
                        local.set 15
                        i32.const 0
                        local.set 4
                        loop  ;; label = @11
                          local.get 8
                          local.get 4
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          local.set 7
                          local.get 15
                          local.get 4
                          i32.const 12
                          i32.mul
                          i32.add
                          i32.const 0
                          call $fn_524
                          local.get 7
                          i32.store16 offset=8
                          local.get 4
                          i32.const 1
                          i32.add
                          local.tee 4
                          local.get 3
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 3
                        i32.const 268434944
                        i32.ge_u
                        br_if 3 (;@7;)
                        local.get 9
                        local.get 9
                        i32.load offset=4
                        i32.const -4
                        i32.and
                        local.tee 4
                        i32.store offset=4
                        local.get 3
                        i32.const 3
                        i32.shl
                        local.tee 7
                        local.get 4
                        i32.gt_s
                        if  ;; label = @11
                          local.get 9
                          local.get 7
                          i32.const 4
                          call $fn_936
                          local.get 9
                          i32.load offset=4
                          local.set 4
                        end
                        local.get 9
                        local.get 4
                        local.get 7
                        i32.sub
                        i32.store offset=4
                        local.get 9
                        i32.load
                        local.get 4
                        i32.sub
                        local.set 4
                        local.get 7
                        if  ;; label = @11
                          local.get 4
                          local.get 12
                          local.get 7
                          memory.copy
                        end
                        local.get 6
                        local.get 1
                        i32.store8 offset=2364
                        local.get 6
                        local.get 36
                        f32.store offset=2360
                        local.get 6
                        local.get 3
                        i32.store offset=2356
                        local.get 6
                        local.get 4
                        i32.store offset=2352
                        local.get 6
                        local.get 3
                        i32.store offset=2348
                        local.get 6
                        local.get 15
                        i32.store offset=2344
                        local.get 34
                        local.get 6
                        i32.const 2480
                        i32.add
                        call $fn_1795
                        local.set 3
                        local.get 6
                        i32.const 0
                        i32.store8 offset=2376
                        local.get 9
                        local.get 9
                        i32.load offset=4
                        i32.const -4
                        i32.and
                        local.tee 4
                        i32.store offset=4
                        local.get 4
                        i32.const 43
                        i32.le_s
                        if  ;; label = @11
                          local.get 9
                          i32.const 44
                          i32.const 4
                          call $fn_936
                          local.get 9
                          i32.load offset=4
                          local.set 4
                        end
                        local.get 9
                        local.get 4
                        i32.const 44
                        i32.sub
                        i32.store offset=4
                        local.get 9
                        i32.load
                        local.get 4
                        i32.sub
                        local.tee 7
                        i32.const 1838876
                        i32.store
                        local.get 7
                        i32.const 0
                        i32.store offset=4
                        local.get 7
                        local.get 6
                        i64.load offset=2344
                        i64.store offset=8 align=4
                        local.get 6
                        i64.const 0
                        i64.store offset=2344
                        local.get 7
                        local.get 6
                        i64.load offset=2352
                        i64.store offset=16 align=4
                        local.get 7
                        local.get 6
                        f32.load offset=2360
                        f32.store offset=24
                        local.get 7
                        local.get 6
                        i32.load8_u offset=2364
                        i32.store8 offset=28
                        local.get 7
                        i32.const 32
                        i32.add
                        local.get 3
                        call $fn_1795
                        drop
                        local.get 7
                        i32.const 0
                        i32.store8 offset=40
                        local.get 6
                        i32.load offset=2348
                        local.tee 1
                        if  ;; label = @11
                          local.get 6
                          i32.load offset=2344
                          local.tee 4
                          local.get 1
                          i32.const 12
                          i32.mul
                          i32.add
                          local.set 1
                          loop  ;; label = @12
                            local.get 4
                            call $fn_217
                            i32.const 12
                            i32.add
                            local.tee 4
                            local.get 1
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 6
                        i32.load8_u offset=2372
                        local.tee 1
                        i32.const 255
                        i32.ne
                        if  ;; label = @11
                          local.get 6
                          i32.const 388
                          i32.add
                          local.get 3
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.const 1838956
                          i32.add
                          i32.load
                          call_indirect (type 2)
                        end
                        local.get 16
                        i32.load offset=44
                        local.tee 1
                        i32.load
                        local.set 3
                        local.get 1
                        local.get 7
                        i32.store
                        local.get 3
                        if  ;; label = @11
                          local.get 3
                          local.get 3
                          i32.load
                          i32.load
                          call_indirect (type 1)
                          drop
                        end
                        local.get 16
                        local.get 7
                        i32.const 4
                        i32.add
                        i32.store offset=44
                        local.get 6
                        i32.load8_u offset=2484
                        local.tee 1
                        i32.const 255
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 2344
                        i32.add
                        local.get 6
                        i32.const 2480
                        i32.add
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.const 1838956
                        i32.add
                        i32.load
                        call_indirect (type 2)
                      end
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=432
                        local.tee 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 6
                      i32.const 480
                      i32.add
                      call $fn_422
                      drop
                      local.get 17
                      local.set 15
                      local.get 20
                      local.set 1
                      local.get 5
                      i32.eqz
                      br_if 4 (;@5;)
                    end
                    local.get 40
                    f32.abs
                    f32.const 0x1p-12 (;=0.000244141;)
                    f32.le
                    br_if 3 (;@5;)
                    local.get 6
                    i32.const 2512
                    i32.add
                    local.tee 7
                    local.get 21
                    i64.load offset=32 align=4
                    i64.store
                    local.get 6
                    i32.const 2496
                    i32.add
                    local.tee 3
                    local.get 21
                    v128.load offset=16 align=4
                    v128.store align=8
                    local.get 6
                    local.get 21
                    v128.load align=4
                    v128.store offset=2480 align=8
                    local.get 6
                    i32.load offset=2516
                    local.tee 4
                    i32.const 192
                    i32.and
                    i32.const 128
                    i32.eq
                    if  ;; label = @9
                      local.get 6
                      i32.const 15
                      i32.const 15
                      i32.const 15
                      i32.const 192
                      local.get 6
                      i32.const 2480
                      i32.add
                      local.tee 4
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
                      local.tee 4
                      i32.store offset=2516
                    end
                    local.get 4
                    i32.const 8
                    i32.and
                    if  ;; label = @9
                      local.get 0
                      f32.load offset=12
                      local.set 37
                      local.get 0
                      f32.load offset=20
                      local.set 36
                      local.get 6
                      local.get 0
                      f32.load offset=16
                      f64.promote_f32
                      local.get 0
                      f32.load offset=24
                      f64.promote_f32
                      f64.add
                      f64.const 0x1p-1 (;=0.5;)
                      f64.mul
                      f32.demote_f64
                      f32.store offset=2348
                      local.get 6
                      local.get 37
                      f64.promote_f32
                      local.get 36
                      f64.promote_f32
                      f64.add
                      f64.const 0x1p-1 (;=0.5;)
                      f64.mul
                      f32.demote_f64
                      f32.store offset=2344
                      local.get 6
                      i32.const 2480
                      i32.add
                      local.get 6
                      i32.const 2344
                      i32.add
                      call $fn_2565
                      local.set 36
                      local.get 6
                      i64.const 69784829952
                      i64.store offset=512
                      local.get 6
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=496
                      local.get 6
                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                      v128.store offset=480
                      local.get 6
                      i32.const 480
                      i32.add
                      f32.const 0x1p+0 (;=1;)
                      f32.const 0x1p+0 (;=1;)
                      local.get 36
                      f32.sqrt
                      local.get 36
                      f32.abs
                      f32.const 0x1p-12 (;=0.000244141;)
                      f32.le
                      select
                      local.get 36
                      local.get 36
                      f32.sub
                      local.tee 36
                      local.get 36
                      f32.ne
                      select
                      local.tee 36
                      local.get 36
                      call $fn_462
                      local.get 7
                      local.get 6
                      i64.load offset=512
                      i64.store
                      local.get 3
                      local.get 6
                      v128.load offset=496
                      v128.store align=8
                      local.get 6
                      local.get 6
                      v128.load offset=480
                      v128.store offset=2480 align=8
                    end
                    local.get 6
                    local.get 5
                    i32.store offset=348
                    local.get 6
                    local.get 1
                    i32.store offset=344
                    local.get 6
                    local.get 2
                    i32.store offset=392
                    local.get 6
                    local.get 22
                    i32.store offset=388
                    local.get 6
                    local.get 6
                    i32.const 344
                    i32.add
                    i32.store offset=408
                    local.get 6
                    local.get 6
                    i32.const 2336
                    i32.add
                    i32.store offset=404
                    local.get 6
                    local.get 6
                    i32.const 2308
                    i32.add
                    i32.store offset=400
                    local.get 6
                    local.get 6
                    i32.const 2312
                    i32.add
                    i32.store offset=396
                    f32.const 0x0p+0 (;=0;)
                    local.set 37
                    global.get 0
                    i32.const 176
                    i32.sub
                    local.tee 8
                    global.set 0
                    local.get 8
                    i32.const 16
                    i32.add
                    local.tee 4
                    local.get 6
                    i32.load offset=388
                    local.get 6
                    i32.load offset=392
                    local.get 6
                    i32.load offset=396
                    local.get 6
                    i32.load offset=400
                    i32.load
                    local.get 6
                    i32.const 2480
                    i32.add
                    call $fn_3547
                    local.get 8
                    i32.const 12
                    i32.add
                    local.get 6
                    i32.load offset=404
                    i32.load
                    local.tee 3
                    local.get 4
                    local.get 3
                    i32.load
                    i32.load offset=8
                    call_indirect (type 4)
                    local.get 6
                    i32.load offset=408
                    i64.load align=4
                    local.set 48
                    local.get 8
                    i32.const 172
                    i32.add
                    local.tee 3
                    local.get 8
                    i32.load offset=12
                    local.tee 9
                    local.tee 4
                    i32.store
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=12
                    call_indirect (type 0)
                    local.get 3
                    local.get 48
                    i64.const 4294967296
                    i64.ge_u
                    if  ;; label = @9
                      local.get 48
                      i32.wrap_i64
                      local.tee 11
                      local.get 48
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 1
                      i32.shl
                      i32.add
                      local.set 7
                      loop  ;; label = @10
                        local.get 8
                        i32.const 152
                        i32.add
                        local.get 9
                        i32.const 4
                        local.get 11
                        i32.load16_u
                        i32.const 2
                        i32.shl
                        local.get 9
                        i32.load
                        i32.load offset=20
                        call_indirect (type 6)
                        local.get 37
                        local.get 8
                        i32.load16_u offset=164
                        local.tee 4
                        local.get 8
                        i32.load16_u offset=166
                        local.tee 3
                        local.get 3
                        local.get 4
                        i32.lt_u
                        select
                        f32.convert_i32_u
                        local.tee 36
                        local.get 36
                        local.get 37
                        f32.lt
                        select
                        local.set 37
                        local.get 11
                        i32.const 2
                        i32.add
                        local.tee 11
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    i32.load
                    local.tee 3
                    local.get 3
                    i32.load
                    i32.load offset=16
                    call_indirect (type 0)
                    block  ;; label = @9
                      local.get 8
                      i32.load offset=12
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 8
                    i32.const 16
                    i32.add
                    call $fn_422
                    drop
                    local.get 8
                    i32.const 176
                    i32.add
                    global.set 0
                    local.get 37
                    f32.const 0x1.fcp+7 (;=254;)
                    f32.gt
                    i32.eqz
                    br_if 2 (;@6;)
                    loop  ;; label = @9
                      local.get 6
                      i32.const 2480
                      i32.add
                      local.tee 3
                      f32.const 0x1.fcp+7 (;=254;)
                      local.get 37
                      f32.div
                      local.tee 36
                      local.get 36
                      call $fn_787
                      local.get 6
                      i32.const 480
                      i32.add
                      local.tee 4
                      local.get 22
                      local.get 2
                      local.get 6
                      i32.const 2312
                      i32.add
                      local.get 6
                      i32.load offset=2308
                      local.get 3
                      call $fn_3547
                      local.get 6
                      i32.const 2564
                      i32.add
                      local.get 6
                      i32.load offset=2336
                      local.tee 3
                      local.get 4
                      local.get 3
                      i32.load
                      i32.load offset=8
                      call_indirect (type 4)
                      local.get 6
                      i64.load offset=344
                      local.set 48
                      f32.const 0x0p+0 (;=0;)
                      local.set 37
                      local.get 6
                      i32.const 432
                      i32.add
                      local.tee 9
                      local.get 6
                      i32.load offset=2564
                      local.tee 11
                      local.tee 3
                      i32.store
                      local.get 3
                      local.get 3
                      i32.load
                      i32.load offset=12
                      call_indirect (type 0)
                      local.get 48
                      i64.const 4294967296
                      i64.ge_u
                      if  ;; label = @10
                        local.get 48
                        i32.wrap_i64
                        local.tee 4
                        local.get 48
                        i64.const 32
                        i64.shr_u
                        i32.wrap_i64
                        i32.const 1
                        i32.shl
                        i32.add
                        local.set 16
                        loop  ;; label = @11
                          local.get 6
                          i32.const 2344
                          i32.add
                          local.get 11
                          i32.const 4
                          local.get 4
                          i32.load16_u
                          i32.const 2
                          i32.shl
                          local.get 11
                          i32.load
                          i32.load offset=20
                          call_indirect (type 6)
                          local.get 37
                          local.get 6
                          i32.load16_u offset=2356
                          local.tee 7
                          local.get 6
                          i32.load16_u offset=2358
                          local.tee 3
                          local.get 3
                          local.get 7
                          i32.lt_u
                          select
                          f32.convert_i32_u
                          local.tee 36
                          local.get 36
                          local.get 37
                          f32.lt
                          select
                          local.set 37
                          local.get 4
                          i32.const 2
                          i32.add
                          local.tee 4
                          local.get 16
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 9
                      i32.load
                      local.tee 3
                      local.get 3
                      i32.load
                      i32.load offset=16
                      call_indirect (type 0)
                      block  ;; label = @10
                        local.get 6
                        i32.load offset=2564
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 3
                        i32.load
                        i32.load offset=8
                        call_indirect (type 0)
                      end
                      local.get 6
                      i32.const 480
                      i32.add
                      call $fn_422
                      drop
                      local.get 37
                      f32.const 0x1.fcp+7 (;=254;)
                      f32.gt
                      br_if 0 (;@9;)
                    end
                    br 2 (;@6;)
                  end
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 0
                  global.set 0
                  local.get 0
                  i32.const 964
                  i32.store offset=4
                  local.get 0
                  i32.const 104991
                  i32.store offset=8
                  local.get 0
                  i32.const 43704
                  i32.store
                  i32.const 125774
                  local.get 0
                  call $fn_231
                  unreachable
                end
                local.get 6
                i32.const 131
                i32.store offset=84
                local.get 6
                i32.const 58314
                i32.store offset=88
                local.get 6
                i32.const 56360
                i32.store offset=80
                i32.const 125774
                local.get 6
                i32.const 80
                i32.add
                call $fn_231
                unreachable
              end
              local.get 6
              f32.load offset=2480
              local.tee 36
              local.get 36
              f32.sub
              local.get 6
              f32.load offset=2484
              f32.mul
              local.get 6
              f32.load offset=2488
              f32.mul
              local.get 6
              f32.load offset=2492
              f32.mul
              local.get 6
              f32.load offset=2496
              f32.mul
              local.get 6
              f32.load offset=2500
              f32.mul
              local.get 6
              f32.load offset=2504
              f32.mul
              local.get 6
              f32.load offset=2508
              f32.mul
              local.get 6
              f32.load offset=2512
              f32.mul
              local.tee 36
              local.get 36
              f32.ne
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=2516
              local.tee 4
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 6
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 6
                i32.const 2480
                i32.add
                local.tee 3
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
                local.tee 4
                i32.store offset=2516
              end
              local.get 4
              i32.const 8
              i32.and
              br_if 0 (;@5;)
              local.get 6
              i32.const 480
              i32.add
              local.tee 7
              local.get 6
              i32.const 2480
              i32.add
              local.tee 4
              call $fn_303
              local.get 6
              i32.load8_u offset=520
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 22
              local.get 2
              local.get 6
              i32.const 2312
              i32.add
              local.get 6
              i32.load offset=2308
              local.get 4
              call $fn_3547
              local.get 6
              i32.const 428
              i32.add
              local.tee 9
              local.get 6
              i32.load offset=2336
              local.tee 3
              local.get 7
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              local.get 6
              local.get 6
              i32.load offset=1364
              i32.store offset=284
              local.get 6
              local.get 5
              i32.store offset=300
              local.get 6
              local.get 30
              i32.store offset=272
              local.get 6
              local.get 5
              i32.store offset=72
              local.get 6
              local.get 15
              i32.store offset=296
              local.get 6
              local.get 1
              i32.store offset=292
              local.get 6
              local.get 6
              i32.load offset=2300
              i32.store offset=288
              local.get 6
              local.get 6
              i32.load offset=1888
              i32.store offset=280
              local.get 6
              local.get 6
              i32.load offset=2296
              i32.store offset=276
              local.get 6
              local.get 17
              i32.store offset=268
              local.get 6
              local.get 20
              i32.store offset=264
              local.get 6
              local.get 6
              i64.load offset=292 align=4
              i64.store offset=64
              local.get 6
              i32.load offset=428
              local.set 3
              local.get 6
              local.get 6
              v128.load offset=276 align=4
              v128.store offset=48 align=8
              local.get 6
              local.get 30
              i32.store offset=40
              local.get 6
              local.get 6
              i64.load offset=264 align=4
              i64.store offset=32
              local.get 6
              i32.const 2344
              i32.add
              local.set 18
              global.get 0
              i32.const 48
              i32.sub
              local.tee 10
              global.set 0
              local.get 10
              i32.const 36
              i32.add
              local.tee 1
              local.get 3
              i32.store
              local.get 3
              local.get 3
              i32.load
              i32.load offset=12
              call_indirect (type 0)
              local.get 6
              i32.load offset=48
              local.set 8
              block  ;; label = @6
                local.get 6
                i32.const -64
                i32.sub
                local.tee 5
                i32.load offset=8
                local.tee 22
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.load offset=36
                  local.set 26
                  local.get 6
                  i32.load offset=32
                  local.set 27
                  local.get 6
                  i32.load offset=56
                  local.set 23
                  local.get 6
                  i32.load offset=52
                  local.set 14
                  i32.const 0
                  local.set 24
                  f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                  local.set 42
                  f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                  local.set 43
                  f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                  local.set 44
                  f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                  local.set 45
                  i32.const 0
                  local.set 19
                  br 1 (;@6;)
                end
                local.get 6
                i32.load offset=56
                local.set 23
                local.get 6
                i32.load offset=52
                local.set 14
                local.get 6
                i32.load offset=36
                local.set 26
                local.get 6
                i32.load offset=32
                local.set 27
                local.get 5
                i32.load offset=4
                local.set 16
                local.get 5
                i32.load
                local.set 15
                f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                local.set 45
                i32.const 0
                local.set 19
                i32.const 0
                local.set 24
                f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                local.set 44
                f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                local.set 43
                f32.const -0x1.fffffep+127 (;=-3.40282e+38;)
                local.set 42
                i32.const 0
                local.set 25
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 16
                    local.get 25
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 12
                    f32.load
                    local.tee 36
                    local.get 36
                    f32.sub
                    local.get 12
                    f32.load offset=4
                    f32.mul
                    local.tee 36
                    local.get 36
                    f32.ne
                    br_if 0 (;@8;)
                    local.get 10
                    i32.const 16
                    i32.add
                    local.get 3
                    i32.const 4
                    local.get 15
                    local.get 25
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 5
                    i32.load16_u
                    i32.const 2
                    i32.shl
                    local.tee 7
                    local.get 3
                    i32.load
                    i32.load offset=20
                    call_indirect (type 6)
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        i32.load8_u offset=22
                        i32.const 3
                        i32.and
                        i32.const 1
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 2 (;@8;)
                      end
                      local.get 12
                      i64.load align=4
                      local.set 48
                      local.get 4
                      i32.load offset=36
                      local.tee 11
                      i32.const 192
                      i32.and
                      i32.const 128
                      i32.eq
                      if  ;; label = @10
                        local.get 4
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
                        local.tee 11
                        i32.store offset=36
                      end
                      block  ;; label = @10
                        local.get 11
                        i32.const 8
                        i32.and
                        if  ;; label = @11
                          local.get 10
                          local.get 48
                          i64.store
                          local.get 10
                          local.get 48
                          i64.store offset=40
                          local.get 10
                          i32.const 8
                          i32.add
                          local.get 4
                          local.get 10
                          call $fn_377
                          local.get 10
                          f32.load offset=12
                          local.set 36
                          local.get 10
                          f32.load offset=8
                          local.set 40
                          br 1 (;@10;)
                        end
                        local.get 10
                        local.get 4
                        f32.load offset=8
                        local.get 4
                        f32.load
                        local.get 48
                        i32.wrap_i64
                        f32.reinterpret_i32
                        local.tee 37
                        f32.mul
                        local.get 4
                        f32.load offset=4
                        local.get 48
                        i64.const 32
                        i64.shr_u
                        i32.wrap_i64
                        f32.reinterpret_i32
                        local.tee 36
                        f32.mul
                        f32.add
                        f32.add
                        local.tee 40
                        f32.store offset=8
                        local.get 10
                        local.get 4
                        f32.load offset=20
                        local.get 4
                        f32.load offset=12
                        local.get 37
                        f32.mul
                        local.get 4
                        f32.load offset=16
                        local.get 36
                        f32.mul
                        f32.add
                        f32.add
                        local.tee 36
                        f32.store offset=12
                      end
                      local.get 40
                      local.get 40
                      f32.sub
                      local.get 36
                      f32.mul
                      local.tee 36
                      local.get 36
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 10
                      i32.load16_s offset=26
                      f32.convert_i32_s
                      local.tee 38
                      local.get 10
                      i32.load16_u offset=30
                      f32.convert_i32_u
                      f32.add
                      local.get 10
                      i64.load offset=8
                      local.tee 48
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 40
                      f32.add
                      local.tee 41
                      local.get 10
                      i32.load16_s offset=24
                      f32.convert_i32_s
                      local.tee 37
                      local.get 10
                      i32.load16_u offset=28
                      f32.convert_i32_u
                      f32.add
                      local.get 48
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 36
                      f32.add
                      local.tee 39
                      local.get 37
                      f32.neg
                      local.get 36
                      f32.sub
                      local.tee 46
                      local.get 46
                      f32.sub
                      local.get 38
                      f32.neg
                      local.get 40
                      f32.sub
                      local.tee 38
                      f32.neg
                      local.tee 37
                      f32.mul
                      local.tee 40
                      f32.mul
                      f32.mul
                      local.tee 36
                      local.get 36
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 38
                      f32.abs
                      f32.const 0x1.6bcc42p+46 (;=1e+14;)
                      f32.le
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 46
                      f32.abs
                      f32.const 0x1.6bcc42p+46 (;=1e+14;)
                      f32.le
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 40
                      local.get 40
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 10
                      i32.load8_u offset=21
                      local.set 5
                      local.get 8
                      local.get 19
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 7
                      i32.store
                      local.get 14
                      local.get 19
                      i32.const 3
                      i32.shl
                      i32.add
                      local.get 46
                      f32.neg
                      i32.reinterpret_f32
                      i64.extend_i32_u
                      local.get 37
                      i32.reinterpret_f32
                      i64.extend_i32_u
                      i64.const 32
                      i64.shl
                      i64.or
                      i64.store align=4
                      local.get 19
                      local.get 23
                      i32.add
                      local.get 5
                      i32.const 1
                      i32.shr_u
                      i32.const 7
                      i32.and
                      i32.store8
                      local.get 41
                      local.get 45
                      local.get 41
                      local.get 45
                      f32.gt
                      select
                      local.set 45
                      local.get 39
                      local.get 44
                      local.get 39
                      local.get 44
                      f32.gt
                      select
                      local.set 44
                      local.get 38
                      local.get 43
                      local.get 38
                      local.get 43
                      f32.gt
                      select
                      local.set 43
                      local.get 46
                      local.get 42
                      local.get 42
                      local.get 46
                      f32.lt
                      select
                      local.set 42
                      local.get 19
                      i32.const 1
                      i32.add
                      local.set 19
                      br 1 (;@8;)
                    end
                    local.get 12
                    i64.load align=4
                    local.set 48
                    local.get 27
                    local.get 24
                    i32.const 1
                    i32.shl
                    i32.add
                    local.get 5
                    i32.load16_u
                    i32.store16
                    local.get 26
                    local.get 24
                    i32.const 3
                    i32.shl
                    i32.add
                    local.get 48
                    i64.store align=4
                    local.get 24
                    i32.const 1
                    i32.add
                    local.set 24
                  end
                  local.get 25
                  i32.const 1
                  i32.add
                  local.tee 25
                  local.get 22
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 18
              local.get 45
              f32.store offset=40
              local.get 18
              local.get 44
              f32.store offset=36
              local.get 18
              local.get 24
              i32.store offset=24
              local.get 18
              local.get 19
              i32.store offset=12
              local.get 18
              local.get 43
              f32.neg
              f32.store offset=32
              local.get 18
              local.get 42
              f32.neg
              f32.store offset=28
              local.get 18
              local.get 26
              i32.const 0
              local.get 24
              select
              i32.store offset=20
              local.get 18
              local.get 27
              i32.const 0
              local.get 24
              select
              i32.store offset=16
              local.get 18
              local.get 23
              i32.const 0
              local.get 19
              select
              i32.store offset=8
              local.get 18
              local.get 14
              i32.const 0
              local.get 19
              select
              i32.store offset=4
              local.get 18
              local.get 8
              i32.const 0
              local.get 19
              select
              i32.store
              local.get 1
              i32.load
              local.tee 1
              local.get 1
              i32.load
              i32.load offset=16
              call_indirect (type 0)
              local.get 10
              i32.const 48
              i32.add
              global.set 0
              local.get 6
              i32.load offset=2356
              local.tee 11
              if  ;; label = @6
                local.get 6
                local.get 31
                v128.load align=4
                v128.store offset=432 align=8
                local.get 6
                i32.load offset=2344
                local.set 22
                local.get 6
                i32.load offset=2348
                local.set 16
                local.get 6
                i32.load offset=2352
                local.set 15
                local.get 6
                local.get 6
                i32.const 2332
                i32.add
                i32.store offset=460
                local.get 6
                local.get 4
                i32.store offset=456
                local.get 6
                local.get 9
                i32.store offset=452
                local.get 6
                local.get 6
                i32.const 2340
                i32.add
                i32.store offset=448
                local.get 15
                i32.load8_u
                local.tee 1
                i32.const 6
                i32.ge_u
                br_if 2 (;@4;)
                local.get 1
                i32.const 2
                i32.shl
                i32.const 860536
                i32.add
                i32.load
                local.set 7
                i32.const 1
                local.set 4
                i32.const 0
                local.set 5
                local.get 11
                i32.const 1
                i32.ne
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 4
                    local.get 15
                    i32.add
                    i32.load8_u
                    local.tee 1
                    i32.const 6
                    i32.ge_u
                    br_if 4 (;@4;)
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.const 860536
                    i32.add
                    i32.load
                    local.tee 1
                    local.get 7
                    i32.ne
                    if  ;; label = @9
                      local.get 6
                      i32.const 2572
                      i32.add
                      local.get 4
                      local.get 5
                      i32.sub
                      local.tee 3
                      i32.store
                      local.get 6
                      local.get 3
                      i32.store offset=24
                      local.get 6
                      i32.const 0
                      local.get 16
                      local.get 5
                      i32.const 3
                      i32.shl
                      i32.add
                      local.get 4
                      local.get 5
                      i32.eq
                      local.tee 3
                      select
                      i32.store offset=2568
                      local.get 6
                      i32.const 0
                      local.get 22
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 3
                      select
                      i32.store offset=2564
                      local.get 6
                      local.get 6
                      i64.load offset=2564 align=4
                      i64.store offset=16
                      local.get 6
                      i32.const 432
                      i32.add
                      local.get 6
                      i32.const 16
                      i32.add
                      local.get 7
                      call $fn_6427
                      local.get 1
                      local.set 7
                      local.get 4
                      local.set 5
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.tee 4
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 6
                i32.const 2560
                i32.add
                local.get 11
                local.get 5
                i32.sub
                local.tee 1
                i32.store
                local.get 6
                local.get 1
                i32.store offset=8
                local.get 6
                i32.const 0
                local.get 16
                local.get 5
                i32.const 3
                i32.shl
                i32.add
                local.get 5
                local.get 11
                i32.eq
                local.tee 1
                select
                i32.store offset=2556
                local.get 6
                i32.const 0
                local.get 22
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.get 1
                select
                i32.store offset=2552
                local.get 6
                local.get 6
                i64.load offset=2552 align=4
                i64.store
                local.get 6
                i32.const 432
                i32.add
                local.get 6
                local.get 7
                call $fn_6427
              end
              block  ;; label = @6
                local.get 6
                i32.load offset=428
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
              local.get 6
              i32.const 480
              i32.add
              call $fn_422
              drop
            end
            local.get 29
            i32.const 56
            i32.add
            local.tee 29
            local.get 32
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        unreachable
      end
      local.get 6
      i32.load8_u offset=1156
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 6
        i32.load offset=1148
        call $free_if_nonzero_208
      end
      local.get 6
      i32.load8_u offset=1296
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 6
        i32.load offset=1288
        call $free_if_nonzero_208
      end
      local.get 6
      i32.load8_u offset=1372
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 6
        i32.load offset=1364
        call $free_if_nonzero_208
      end
      local.get 6
      i32.load8_u offset=1896
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 6
        i32.load offset=1888
        call $free_if_nonzero_208
      end
      local.get 6
      i32.load8_u offset=2036
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 6
        i32.load offset=2028
        call $free_if_nonzero_208
      end
      local.get 6
      i32.load8_u offset=2304
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 6
        i32.load offset=2296
        call $free_if_nonzero_208
      end
      local.get 6
      i32.load offset=2340
      local.set 5
    end
    local.get 6
    i32.const 2576
    i32.add
    global.set 0
    local.get 5)
  ;; Function 6430
  ;; Public source: sktext::gpu::SubRunContainer::EstimateAllocSize(sktext::GlyphRunList const&) | src/text/gpu/SubRunContainer.cpp | match: exact
  (func $fn_6430 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 5
    if (result i32)  ;; label = @1
      local.get 5
      i32.const 56
      i32.mul
      local.tee 6
      i32.const 56
      i32.sub
      local.tee 3
      i32.const 56
      i32.div_u
      local.set 4
      local.get 0
      i32.load
      local.tee 2
      local.set 0
      block  ;; label = @2
        local.get 3
        i32.const 168
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 176
          i32.add
          local.set 7
          local.get 2
          i32.const 120
          i32.add
          local.set 8
          local.get 2
          i32.const -64
          i32.sub
          local.set 9
          local.get 2
          i32.const 8
          i32.add
          local.set 10
          local.get 2
          local.get 4
          i32.const 1
          i32.add
          local.tee 11
          i32.const 268435452
          i32.and
          local.tee 4
          i32.const 56
          i32.mul
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 7
            local.get 1
            i32.const 56
            i32.mul
            local.tee 3
            i32.add
            local.get 3
            local.get 8
            i32.add
            local.get 3
            local.get 9
            i32.add
            local.get 3
            local.get 10
            i32.add
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            local.get 12
            i32x4.add
            local.set 12
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 12
          local.get 12
          local.get 12
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.add
          local.tee 12
          local.get 12
          local.get 12
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.add
          i32x4.extract_lane 0
          local.set 1
          local.get 4
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 2
        local.get 6
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 1
          i32.add
          local.set 1
          local.get 0
          i32.const 56
          i32.add
          local.tee 0
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 12
      i32.mul
    else
      i32.const 0
    end
    local.get 5
    i32.const 212
    i32.mul
    i32.add
    i32.const 176
    i32.add)
  ;; Function 6431
  ;; Public source: SkChopMonoCubicAtX(SkPoint const*, float, SkPoint*) | src/core/SkGeometry.cpp | match: exact
  (func $fn_6431 (type 67) (param i32 f32 i32) (result i32)
    (local i32 i32 v128)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=128
    local.get 3
    local.get 0
    i32.const 8
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=144
    local.get 3
    local.get 0
    i32.const 16
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=160
    local.get 3
    local.get 0
    i32.const 24
    i32.add
    v128.load64_zero align=4
    f64x2.promote_low_f32x4
    v128.store offset=176
    local.get 3
    i64.const 0
    i64.store offset=120
    local.get 3
    i32.const 128
    i32.add
    local.tee 4
    i32.const 0
    local.get 1
    f64.promote_f32
    local.get 3
    i32.const 120
    i32.add
    call $fn_3839
    local.tee 0
    if  ;; label = @1
      local.get 4
      local.get 3
      f64.load offset=120
      local.get 3
      call $fn_4912
      local.get 2
      local.get 3
      v128.load
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      local.get 3
      v128.load offset=16
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.replace_lane 2
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 3
      v128.store align=4
      local.get 2
      local.get 3
      v128.load offset=32
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      local.get 3
      v128.load offset=48
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.replace_lane 2
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 3
      v128.store offset=16 align=4
      local.get 2
      local.get 3
      v128.load offset=64
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.splat
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 1
      local.get 3
      v128.load offset=80
      local.tee 5
      f64x2.extract_lane 0
      f32.demote_f64
      f32x4.replace_lane 2
      local.get 5
      f64x2.extract_lane 1
      f32.demote_f64
      f32x4.replace_lane 3
      v128.store offset=32 align=4
      local.get 2
      local.get 3
      f64.load offset=96
      f32.demote_f64
      f32.store offset=48
      local.get 2
      local.get 3
      f64.load offset=104
      f32.demote_f64
      f32.store offset=52
    end
    local.get 3
    i32.const 192
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6432
  ;; Public source: SkLogVAList(SkLogPriority, char const*, void*) | src/ports/SkLog_stdio.cpp | match: exact
  (func $fn_6432 (type 2) (param i32 i32)
    i32.const 908168
    i32.load
    local.get 0
    local.get 1
    i32.const 9035
    i32.const 9036
    call $fn_2143
    drop)
  ;; Function 6433
  ;; Initial table slot: 7232
  (func $fn_6433 (type 2) (param i32 i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 1838540
    i32.store
    local.get 0
    local.get 1
    i32.store)
  ;; Function 6434
  ;; Initial table slot: 7239
  (func $fn_6434 (type 4) (param i32 i32 i32)
    local.get 2
    local.get 1
    v128.load align=4
    v128.const i32x4 0xc0800000 0xc0800000 0x40800000 0x40800000
    f32x4.add
    v128.store align=4)
  ;; Function 6435
  ;; Public source: sktext::gpu::SDFMaskFilterImpl::filterMask(SkMaskBuilder*, SkMask const&, SkMatrix const&, SkIPoint*) const | src/text/gpu/SDFMaskFilter.cpp | match: exact
  ;; Initial table slot: 7237
  (func $fn_6435 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=24
      local.tee 5
      i32.const 4
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 1
      local.get 5
      i32.shl
      i32.const 19
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        local.get 2
        i32.load offset=16
        local.get 2
        i32.load offset=8
        i32.sub
        local.set 5
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=4
          i32.sub
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          i32.const 10
          i32.add
          i64.extend_i32_u
          local.get 5
          i32.const 10
          i32.add
          i64.extend_i32_u
          i64.mul
          local.tee 26
          i32.wrap_i64
          local.tee 9
          i32.const 17
          i32.mul
          local.tee 7
          local.get 6
          i32.const 2
          i32.add
          local.tee 10
          i64.extend_i32_u
          local.get 5
          i32.const 2
          i32.add
          local.tee 16
          i64.extend_i32_u
          i64.mul
          local.tee 27
          i32.wrap_i64
          i32.add
          local.tee 13
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 7
          local.get 13
          i32.gt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.const 4
          i32.shl
          i32.lt_u
          br_if 0 (;@3;)
          local.get 9
          i32.const 268435455
          i32.gt_u
          br_if 0 (;@3;)
          local.get 16
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 10
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 6
          i32.const 2147483637
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          i32.const 2147483637
          i32.gt_u
          br_if 0 (;@3;)
          local.get 26
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 0 (;@3;)
          local.get 27
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 0 (;@3;)
          local.get 13
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 8
          i32.add
          local.get 6
          i32.const 8
          i32.add
          i32.mul
          br 1 (;@2;)
        end
        i32.const 0
      end
      i32.eqz
      if  ;; label = @2
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 1
        i32.const 0
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      i32.const 4
      i32.const 4
      local.get 2
      call $fn_3617
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 5
      i32.store
      local.get 1
      local.get 0
      v128.load offset=8 align=4
      v128.store offset=4 align=4
      local.get 1
      local.get 0
      i32.load offset=24
      i32.store offset=20
      local.get 1
      i32.const 5
      i32.store8 offset=24
      local.get 4
      if  ;; label = @2
        local.get 4
        i64.const 17179869188
        i64.store align=4
      end
      i32.const 1
      local.set 3
      local.get 2
      i32.load
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=16
      local.get 2
      i32.load offset=8
      i32.sub
      local.set 6
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=4
      i32.sub
      local.set 9
      local.get 2
      i32.load offset=20
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load8_u offset=24
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            local.get 5
            local.get 4
            local.get 9
            local.get 6
            local.get 7
            call $fn_3803
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 5
          local.set 16
          local.get 6
          local.set 13
          local.get 7
          local.set 10
          i32.const 0
          local.set 2
          global.get 0
          i32.const 16
          i32.sub
          local.tee 14
          global.set 0
          block  ;; label = @4
            local.get 9
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 6
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 9
            i32.const 10
            i32.add
            i64.extend_i32_u
            local.get 6
            i32.const 10
            i32.add
            i64.extend_i32_u
            i64.mul
            local.tee 26
            i32.wrap_i64
            local.tee 5
            i32.const 17
            i32.mul
            local.tee 6
            local.get 9
            i32.const 2
            i32.add
            local.tee 17
            local.tee 8
            i64.extend_i32_u
            local.get 13
            i32.const 2
            i32.add
            local.tee 11
            i64.extend_i32_u
            i64.mul
            local.tee 27
            i32.wrap_i64
            i32.add
            local.tee 7
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 6
            local.get 7
            i32.gt_u
            br_if 0 (;@4;)
            local.get 6
            local.get 5
            i32.const 4
            i32.shl
            local.tee 15
            i32.lt_u
            br_if 0 (;@4;)
            local.get 5
            i32.const 268435455
            i32.gt_u
            br_if 0 (;@4;)
            local.get 11
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 9
            i32.const 2147483637
            i32.gt_u
            br_if 0 (;@4;)
            local.get 13
            i32.const 2147483637
            i32.gt_u
            br_if 0 (;@4;)
            local.get 26
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            br_if 0 (;@4;)
            local.get 27
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            br_if 0 (;@4;)
            local.get 14
            local.get 7
            i32.const 1
            call $fn_313
            local.tee 8
            i32.store
            local.get 8
            i32.eqz
            br_if 0 (;@4;)
            local.get 14
            local.get 8
            i32.store offset=4
            local.get 14
            local.get 8
            local.get 15
            i32.add
            local.tee 2
            i32.store offset=8
            local.get 14
            local.get 2
            local.get 5
            i32.add
            local.tee 2
            i32.store offset=12
            local.get 17
            i32.eqz
            local.tee 18
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 0
              local.get 17
              memory.fill
            end
            local.get 2
            local.get 17
            i32.add
            local.set 6
            local.get 4
            i32.const 2
            i32.add
            local.set 15
            local.get 4
            i32.const -1
            i32.xor
            local.set 20
            local.get 4
            local.get 9
            i32.const 1
            i32.shl
            i32.add
            local.tee 21
            local.set 11
            loop  ;; label = @5
              local.get 6
              i32.const 0
              i32.store8
              local.get 6
              i32.const 1
              i32.add
              local.set 2
              block  ;; label = @6
                local.get 4
                local.get 11
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  local.set 5
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 21
                    local.get 10
                    local.get 19
                    i32.mul
                    local.tee 5
                    i32.add
                    local.tee 12
                    local.get 5
                    local.get 15
                    i32.add
                    local.tee 7
                    local.get 7
                    local.get 12
                    i32.lt_u
                    select
                    local.get 20
                    local.get 5
                    i32.sub
                    i32.add
                    local.tee 5
                    i32.const 14
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 5
                    i32.const -2
                    i32.and
                    i32.add
                    local.get 2
                    i32.gt_u
                    local.get 4
                    local.get 5
                    i32.const 1
                    i32.shr_u
                    local.tee 5
                    local.get 6
                    i32.add
                    i32.const 2
                    i32.add
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 22
                    i32.const -8
                    i32.and
                    local.tee 12
                    i32.add
                    local.set 5
                    local.get 4
                    local.get 12
                    i32.const 1
                    i32.shl
                    i32.add
                    local.set 7
                    i32.const 0
                    local.set 6
                    loop  ;; label = @9
                      local.get 2
                      local.get 6
                      i32.add
                      local.get 4
                      local.get 6
                      i32.const 1
                      i32.shl
                      i32.add
                      v128.load align=2
                      local.tee 24
                      i32x4.extend_low_i16x8_u
                      local.tee 23
                      v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
                      v128.and
                      local.tee 25
                      i32.const 2
                      i32x4.shr_u
                      local.get 23
                      i32.const 13
                      i32x4.shr_u
                      i32x4.add
                      local.get 25
                      i32.const 3
                      i32x4.shl
                      i32x4.add
                      local.get 23
                      i32.const 8
                      i32x4.shr_u
                      v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
                      v128.and
                      i32x4.add
                      local.get 23
                      i32.const 5
                      i32x4.shr_u
                      v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
                      v128.and
                      local.tee 23
                      i32.const 4
                      i32x4.shr_u
                      i32x4.add
                      local.get 23
                      i32.const 2
                      i32x4.shl
                      i32x4.add
                      v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
                      v128.and
                      local.get 24
                      i32x4.extend_high_i16x8_u
                      local.tee 23
                      v128.const i32x4 0x0000001f 0x0000001f 0x0000001f 0x0000001f
                      v128.and
                      local.tee 24
                      i32.const 2
                      i32x4.shr_u
                      local.get 23
                      i32.const 13
                      i32x4.shr_u
                      i32x4.add
                      local.get 24
                      i32.const 3
                      i32x4.shl
                      i32x4.add
                      local.get 23
                      i32.const 8
                      i32x4.shr_u
                      v128.const i32x4 0x000000f8 0x000000f8 0x000000f8 0x000000f8
                      v128.and
                      i32x4.add
                      local.get 23
                      i32.const 5
                      i32x4.shr_u
                      v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
                      v128.and
                      local.tee 23
                      i32.const 4
                      i32x4.shr_u
                      i32x4.add
                      local.get 23
                      i32.const 2
                      i32x4.shl
                      i32x4.add
                      v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
                      v128.and
                      i16x8.narrow_i32x4_u
                      local.tee 23
                      i16x8.extract_lane_u 0
                      i32.const 3
                      i32.div_u
                      i16x8.splat
                      local.get 23
                      i16x8.extract_lane_u 1
                      i32.const 3
                      i32.div_u
                      i16x8.replace_lane 1
                      local.get 23
                      i16x8.extract_lane_u 2
                      i32.const 3
                      i32.div_u
                      i16x8.replace_lane 2
                      local.get 23
                      i16x8.extract_lane_u 3
                      i32.const 3
                      i32.div_u
                      i16x8.replace_lane 3
                      local.get 23
                      i16x8.extract_lane_u 4
                      i32.const 3
                      i32.div_u
                      i16x8.replace_lane 4
                      local.get 23
                      i16x8.extract_lane_u 5
                      i32.const 3
                      i32.div_u
                      i16x8.replace_lane 5
                      local.get 23
                      i16x8.extract_lane_u 6
                      i32.const 3
                      i32.div_u
                      i16x8.replace_lane 6
                      local.get 23
                      i16x8.extract_lane_u 7
                      i32.const 3
                      i32.div_u
                      i16x8.replace_lane 7
                      local.get 23
                      i8x16.shuffle 0 2 4 6 8 10 12 14 0 0 0 0 0 0 0 0
                      v128.store64_lane align=1 0
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 6
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 12
                    local.get 22
                    i32.ne
                    if  ;; label = @9
                      local.get 5
                      local.set 2
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.set 6
                    br 2 (;@6;)
                  end
                  local.get 4
                  local.set 7
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 7
                  i32.load16_u
                  local.tee 5
                  i32.const 31
                  i32.and
                  local.tee 6
                  i32.const 2
                  i32.shr_u
                  local.get 5
                  i32.const 13
                  i32.shr_u
                  i32.add
                  local.get 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 5
                  i32.const 8
                  i32.shr_u
                  i32.const 248
                  i32.and
                  i32.add
                  local.get 5
                  i32.const 5
                  i32.shr_u
                  i32.const 63
                  i32.and
                  local.tee 5
                  i32.const 4
                  i32.shr_u
                  i32.add
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 3
                  i32.div_u
                  i32.store8
                  local.get 2
                  local.tee 6
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.set 2
                  local.get 7
                  i32.const 2
                  i32.add
                  local.tee 7
                  local.get 11
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              i32.const 0
              i32.store8
              local.get 6
              i32.const 2
              i32.add
              local.set 6
              local.get 10
              local.get 11
              i32.add
              local.set 11
              local.get 4
              local.get 10
              i32.add
              local.set 4
              local.get 19
              i32.const 1
              i32.add
              local.tee 19
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 18
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 0
              local.get 17
              memory.fill
            end
            local.get 16
            local.get 14
            local.get 9
            local.get 13
            call $fn_2797
            local.get 8
            call $free_if_nonzero_208
            i32.const 1
            local.set 2
          end
          local.get 14
          i32.const 16
          i32.add
          global.set 0
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 5
        local.set 19
        local.get 4
        local.set 13
        local.get 6
        local.set 16
        local.get 7
        local.set 17
        i32.const 0
        local.set 2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 12
        global.set 0
        block  ;; label = @3
          local.get 9
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 9
          i32.const 10
          i32.add
          i64.extend_i32_u
          local.get 6
          i32.const 10
          i32.add
          i64.extend_i32_u
          i64.mul
          local.tee 26
          i32.wrap_i64
          local.tee 4
          i32.const 17
          i32.mul
          local.tee 5
          local.get 9
          i32.const 2
          i32.add
          local.tee 15
          local.tee 7
          i64.extend_i32_u
          local.get 6
          i32.const 2
          i32.add
          local.tee 10
          i64.extend_i32_u
          i64.mul
          local.tee 27
          i32.wrap_i64
          i32.add
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 5
          local.get 6
          i32.gt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.const 4
          i32.shl
          local.tee 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          i32.const 268435455
          i32.gt_u
          br_if 0 (;@3;)
          local.get 10
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 7
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 9
          i32.const 2147483637
          i32.gt_u
          br_if 0 (;@3;)
          local.get 16
          i32.const 2147483637
          i32.gt_u
          br_if 0 (;@3;)
          local.get 26
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 0 (;@3;)
          local.get 27
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 0 (;@3;)
          local.get 12
          local.get 6
          i32.const 1
          call $fn_313
          local.tee 18
          i32.store
          local.get 18
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          local.get 18
          i32.store offset=4
          local.get 12
          local.get 8
          local.get 18
          i32.add
          local.tee 2
          i32.store offset=8
          local.get 12
          local.get 2
          local.get 4
          i32.add
          local.tee 2
          i32.store offset=12
          local.get 15
          i32.eqz
          local.tee 21
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            local.get 15
            memory.fill
          end
          local.get 2
          local.get 15
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 2
            i32.const 0
            i32.store8
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 13
            local.set 14
            local.get 9
            local.set 6
            loop  ;; label = @5
              local.get 2
              local.get 14
              i32.load8_s
              local.tee 5
              i32.const 7
              i32.shr_u
              i32.store8
              local.get 2
              i32.const 1
              i32.add
              local.set 7
              block (result i32)  ;; label = @6
                local.get 6
                i32.const 1
                i32.sub
                local.tee 8
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  local.set 4
                  local.get 2
                  local.set 5
                  local.get 7
                  local.set 2
                  local.get 8
                  br 1 (;@6;)
                end
                local.get 2
                local.get 5
                i32.const 255
                i32.and
                local.tee 4
                i32.const 25
                i32.shl
                i32.const 31
                i32.shr_s
                i32.store8 offset=1
                local.get 2
                i32.const 2
                i32.add
                local.set 10
                local.get 6
                i32.const 2
                i32.sub
                local.tee 11
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  local.set 4
                  local.get 7
                  local.set 5
                  local.get 10
                  local.set 2
                  local.get 11
                  br 1 (;@6;)
                end
                local.get 2
                local.get 4
                i32.const 26
                i32.shl
                i32.const 31
                i32.shr_s
                i32.store8 offset=2
                local.get 2
                i32.const 3
                i32.add
                local.set 7
                local.get 6
                i32.const 3
                i32.sub
                local.tee 8
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.set 4
                  local.get 10
                  local.set 5
                  local.get 7
                  local.set 2
                  local.get 8
                  br 1 (;@6;)
                end
                local.get 2
                local.get 4
                i32.const 27
                i32.shl
                i32.const 31
                i32.shr_s
                i32.store8 offset=3
                local.get 2
                i32.const 4
                i32.add
                local.set 10
                local.get 6
                i32.const 4
                i32.sub
                local.tee 11
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  local.set 4
                  local.get 7
                  local.set 5
                  local.get 10
                  local.set 2
                  local.get 11
                  br 1 (;@6;)
                end
                local.get 2
                local.get 4
                i32.const 28
                i32.shl
                i32.const 31
                i32.shr_s
                i32.store8 offset=4
                local.get 2
                i32.const 5
                i32.add
                local.set 7
                local.get 6
                i32.const 5
                i32.sub
                local.tee 8
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.set 4
                  local.get 10
                  local.set 5
                  local.get 7
                  local.set 2
                  local.get 8
                  br 1 (;@6;)
                end
                local.get 2
                local.get 4
                i32.const 29
                i32.shl
                i32.const 31
                i32.shr_s
                i32.store8 offset=5
                local.get 2
                i32.const 6
                i32.add
                local.set 10
                local.get 6
                i32.const 6
                i32.sub
                local.tee 11
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  local.set 4
                  local.get 7
                  local.set 5
                  local.get 10
                  local.set 2
                  local.get 11
                  br 1 (;@6;)
                end
                local.get 2
                local.get 4
                i32.const 30
                i32.shl
                i32.const 31
                i32.shr_s
                i32.store8 offset=6
                local.get 2
                i32.const 7
                i32.add
                local.set 7
                local.get 6
                i32.const 7
                i32.sub
                local.tee 8
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.set 4
                  local.get 10
                  local.set 5
                  local.get 7
                  local.set 2
                  local.get 8
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 0
                local.get 5
                i32.const 1
                i32.and
                i32.sub
                i32.store8 offset=7
                local.get 2
                i32.const 8
                i32.add
                local.set 2
                local.get 8
                local.set 4
                local.get 7
                local.set 5
                local.get 6
                i32.const 8
                i32.sub
              end
              local.set 6
              local.get 14
              i32.const 1
              i32.add
              local.set 14
              local.get 4
              i32.const 1
              i32.gt_s
              br_if 0 (;@5;)
            end
            local.get 2
            i32.const 0
            i32.store8
            local.get 5
            i32.const 2
            i32.add
            local.set 2
            local.get 13
            local.get 17
            i32.add
            local.set 13
            local.get 20
            i32.const 1
            i32.add
            local.tee 20
            local.get 16
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 21
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            local.get 15
            memory.fill
          end
          local.get 19
          local.get 12
          local.get 9
          local.get 16
          call $fn_2797
          local.get 18
          call $free_if_nonzero_208
          i32.const 1
          local.set 2
        end
        local.get 12
        i32.const 16
        i32.add
        global.set 0
        local.get 2
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load
      call $free_if_nonzero_208
      i32.const 0
      local.set 3
      local.get 1
      i32.const 0
      i32.store offset=16
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 6436
  ;; Public source: portable::add_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 579
  (func $fn_6436 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.add
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.add
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.add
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
  ;; Function 6437
  ;; Initial table slot: 7231
  (func $fn_6437 (type 0) (param i32)
    local.get 0
    i32.const 1
    i32.atomic.store8 offset=9)
  ;; Function 6438
  ;; Public source: portable::add_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 578
  (func $fn_6438 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.add
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.add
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
  ;; Function 6439
  ;; Initial table slot: 7224
  (func $fn_6439 (type 0) (param i32)
    local.get 0
    call $fn_1419)
  ;; Function 6440
  ;; Initial table slot: 7223
  (func $fn_6440 (type 41) (param i32 i64)
    local.get 0
    i32.load offset=16
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_2195
    end)
  ;; Function 6441
  ;; Initial table slot: 7222
  (func $fn_6441 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=16
    drop
    i32.const 1)
  ;; Function 6442
  ;; Public source: non-virtual thunk to skgpu::ganesh::SmallPathAtlasMgr::evict(GrPlotLocator) | src/gpu/ganesh/ops/SmallPathAtlasMgr.cpp | match: exact
  ;; Initial table slot: 7229
  (func $fn_6442 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.load
    i64.store offset=8
    local.get 0
    i32.const 4
    i32.sub
    local.get 2
    i32.const 8
    i32.add
    call $fn_3808
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6443
  ;; Public source: portable::add_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 577
  (func $fn_6443 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.add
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
  ;; Function 6444
  ;; Initial table slot: 7228
  (func $fn_6444 (type 0) (param i32)
    local.get 0
    i32.const 4
    i32.sub
    call $fn_3813)
  ;; Function 6445
  ;; Public source: non-virtual thunk to skgpu::ganesh::SmallPathAtlasMgr::~SmallPathAtlasMgr() | src/gpu/ganesh/ops/SmallPathAtlasMgr.cpp | match: exact
  ;; Initial table slot: 7227
  (func $fn_6445 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 4
    i32.sub
    local.tee 6
    call $fn_1419
    local.get 0
    i32.load offset=24
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 7
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 8
          local.get 1
          i32.const 24
          i32.sub
          local.set 9
          local.get 1
          i32.const 16
          i32.sub
          local.set 10
          local.get 1
          i32.const 8
          i32.sub
          local.set 11
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 12
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 3
            i32.shl
            local.tee 3
            i32.sub
            local.tee 13
            local.get 9
            local.get 3
            i32.sub
            local.tee 14
            local.get 10
            local.get 3
            i32.sub
            local.tee 15
            local.get 11
            local.get 3
            i32.sub
            local.tee 3
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 16
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 15
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 12
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      call $free
    end
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end
    local.get 6)
  ;; Function 6446
  ;; Initial table slot: 7216
  (func $fn_6446 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.const 1838412
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12)
  ;; Function 6447
  ;; Initial table slot: 7215
  (func $fn_6447 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 16
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1838412
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12
    local.get 1)
  ;; Function 6448
  ;; Initial table slot: 7214
  (func $fn_6448 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1838412
    i32.store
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
    call $free)
  ;; Function 6449
  ;; Public source: portable::add_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 576
  (func $fn_6449 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.add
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
  ;; Function 6450
  ;; Initial table slot: 7213
  (func $fn_6450 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1838412
    i32.store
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
    local.get 0)
  ;; Function 6451
  ;; Initial table slot: 7209
  (func $fn_6451 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.const 1838376
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12)
  ;; Function 6452
  ;; Initial table slot: 7208
  (func $fn_6452 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 16
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1838376
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1
    local.get 0
    i32.load offset=12
    i32.store offset=12
    local.get 1)
  ;; Function 6453
  ;; Initial table slot: 7207
  (func $fn_6453 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1838376
    i32.store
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
    call $free)
  ;; Function 6454
  ;; Initial table slot: 7206
  (func $fn_6454 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1838376
    i32.store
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
    local.get 0)
  ;; Function 6455
  ;; Public source: portable::add_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 575
  (func $fn_6455 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.add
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
  ;; Function 6456
  ;; Public source: GrPlot::~GrPlot() | match: likely
  ;; Initial table slot: 7205
  (func $fn_6456 (type 0) (param i32)
    local.get 0
    i32.const 1838356
    i32.store
    local.get 0
    i32.load offset=56
    call $free_if_nonzero_208
    local.get 0
    i32.const 88
    i32.add
    call $fn_264
    drop
    local.get 0
    call $free)
  ;; Function 6457
  ;; Public source: GrPlot::~GrPlot() | src/gpu/ganesh/GrAtlasTypes.cpp | match: exact
  ;; Initial table slot: 7204
  (func $fn_6457 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1838356
    i32.store
    local.get 0
    i32.load offset=56
    call $free_if_nonzero_208
    local.get 0
    i32.const 88
    i32.add
    call $fn_264
    drop
    local.get 0)
  ;; Function 6458
  ;; Public source: skgpu::RectanizerSkyline::percentFull() const | src/gpu/RectanizerSkyline.cpp | match: exact
  ;; Initial table slot: 7203
  (func $fn_6458 (type 24) (param i32) (result f32)
    local.get 0
    i32.load offset=28
    f32.convert_i32_s
    local.get 0
    i32.load offset=4
    f32.convert_i32_s
    local.get 0
    i32.load offset=8
    f32.convert_i32_s
    f32.mul
    f32.div)
  ;; Function 6459
  ;; Public source: skgpu::RectanizerSkyline::reset() | src/gpu/RectanizerSkyline.cpp | match: exact
  ;; Initial table slot: 7201
  (func $fn_6459 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 12
    i32.add
    call $fn_238
    local.get 0
    i32.load offset=24
    local.tee 2
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    i32.load offset=16
    local.get 2
    i32.const 12
    i32.mul
    i32.add
    local.tee 0
    i32.const 4
    i32.sub
    local.get 1
    i32.store
    local.get 0
    i32.const 12
    i32.sub
    i64.const 0
    i64.store align=4)
  ;; Function 6460
  ;; Public source: portable::add_imm_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 574
  (func $fn_6460 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    i32x4.add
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
  ;; Function 6461
  ;; Public source: skgpu::RectanizerSkyline::~RectanizerSkyline() | match: likely
  ;; Initial table slot: 7200
  (func $fn_6461 (type 0) (param i32)
    local.get 0
    i32.const 12
    i32.add
    call $fn_264
    drop
    local.get 0
    call $free)
  ;; Function 6462
  ;; Public source: skgpu::RectanizerSkyline::~RectanizerSkyline() | src/gpu/RectanizerSkyline.cpp | match: exact
  ;; Initial table slot: 7199
  (func $fn_6462 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 12
    i32.add
    call $fn_264
    drop
    local.get 0)
  ;; Function 6463
  ;; Public source: portable::add_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 573
  (func $fn_6463 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load
    f32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=16
    f32x4.add
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=96
    local.get 12
    v128.load offset=32
    f32x4.add
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=112
    local.get 12
    v128.load offset=48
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
  ;; Function 6464
  ;; Public source: GrCpuBuffer::unref() const | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  ;; Initial table slot: 7196
  (func $fn_6464 (type 0) (param i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 1
    i32.store offset=4
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end)
  ;; Function 6465
  ;; Public source: GrCpuBuffer::ref() const | src/gpu/ganesh/GrBufferAllocPool.cpp | match: exact
  ;; Initial table slot: 7195
  (func $fn_6465 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.add
    i32.store offset=4)
  ;; Function 6466
  ;; Public source: portable::add_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 572
  (func $fn_6466 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load
    f32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=64
    local.get 12
    v128.load offset=16
    f32x4.add
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=80
    local.get 12
    v128.load offset=32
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
  ;; Function 6467
  ;; Public source: portable::add_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 571
  (func $fn_6467 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load
    f32x4.add
    v128.store
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=16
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
  ;; Function 6468
  ;; Initial table slot: 7185
  (func $fn_6468 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1838180
    i32.store
    local.get 0
    i32.load8_u offset=92
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=72
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=28
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=24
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
    i32.load8_u offset=32
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 6469
  ;; Public source: portable::add_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 570
  (func $fn_6469 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load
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
  ;; Function 6470
  ;; Public source: GrRenderTask::disown(GrDrawingManager*) | src/gpu/ganesh/GrRenderTask.cpp | match: exact
  ;; Initial table slot: 7176
  (func $fn_6470 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 2
      i32.const 2
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 2
      i32.or
      i32.store offset=52
      local.get 0
      i32.load offset=28
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.load
        call $fn_6157
        local.get 0
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.load
          i32.const 0
          call $fn_6159
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 6471
  ;; Initial table slot: 7173
  (func $fn_6471 (type 0) (param i32)
    local.get 0
    call $fn_3840
    call $free)
  ;; Function 6472
  ;; Public source: GrTextureResolveRenderTask::endFlush(GrDrawingManager*) | src/gpu/ganesh/GrTextureResolveRenderTask.cpp | match: exact
  ;; Initial table slot: 7175
  (func $fn_6472 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=184
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=28
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=24
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 2
          block  ;; label = @4
            local.get 0
            i32.load offset=180
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 4
            i32.load8_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            v128.load offset=4 align=4
            local.tee 6
            v128.store align=8
            local.get 3
            local.get 6
            v128.store offset=16 align=8
            local.get 5
            i32.const 8
            i32.add
            local.get 3
            i32.const 16
            i32.add
            call $fn_576
          end
          block  ;; label = @4
            local.get 4
            i32.load8_u
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.store offset=8
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=184
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6473
  ;; Public source: GrTextureResolveRenderTask::onExecute(GrOpFlushState*) | src/gpu/ganesh/GrTextureResolveRenderTask.cpp | match: exact
  ;; Initial table slot: 7184
  (func $fn_6473 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=184
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=180
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            local.tee 5
            i32.load8_u
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 1
            i32.load offset=28
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=24
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.load offset=8
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.load offset=56
            call_indirect (type 1)
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=204
            local.get 4
            local.get 5
            i32.const 4
            i32.add
            call $fn_2836
            local.get 5
            local.get 5
            i32.load
            i32.const -2
            i32.and
            i32.store
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=184
          local.tee 5
          i32.lt_s
          br_if 0 (;@3;)
        end
        local.get 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=180
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            local.tee 5
            i32.load8_u
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 1
            i32.load offset=28
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=24
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.load offset=8
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            local.get 4
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=8
            i32.const 2
            i32.ne
            if  ;; label = @5
              local.get 2
              i32.load offset=204
              local.get 4
              call $fn_3919
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 5
            i32.load
            i32.const -3
            i32.and
            i32.store
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=184
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 257
      i32.store16 align=1
      return
    end
    unreachable)
  ;; Function 6474
  ;; Public source: GrTextureResolveRenderTask::gatherProxyIntervals(GrResourceAllocator*) const | src/gpu/ganesh/GrTextureResolveRenderTask.cpp | match: exact
  ;; Initial table slot: 7178
  (func $fn_6474 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load offset=3680
    local.set 2
    local.get 1
    local.get 0
    i32.load offset=28
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 0
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load
        local.get 2
        local.get 2
        i32.const 1
        i32.const 1
        call $fn_1072
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 1
      i32.load offset=3680
    else
      local.get 2
    end
    i32.const 1
    i32.add
    i32.store offset=3680)
  ;; Function 6475
  ;; Initial table slot: 7171
  (func $fn_6475 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.const 13
      i32.sub
      i32.load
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
    i32.const 49
    i32.sub
    i32.load
    local.tee 1
    local.get 0
    i32.const 45
    i32.sub
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 53
    i32.sub)
  ;; Function 6476
  ;; Public source: portable::add_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 569
  (func $fn_6476 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      local.get 12
      v128.load
      local.get 13
      v128.load
      f32x4.add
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
  ;; Function 6477
  ;; Public source: GrMatrixEffect::onMakeProgramImpl() const::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrMatrixEffect.cpp | match: close
  ;; Initial table slot: 7170
  (func $fn_6477 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 2
    i32.load offset=20
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 2
      i32.const 44
      i32.add
      local.set 7
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        i32.load
        local.tee 2
        i32.const 0
        local.get 2
        i32.load offset=4
        i32.const 45
        i32.eq
        select
        local.tee 2
        if  ;; label = @3
          local.get 6
          i32.const 8
          i32.add
          local.tee 5
          i64.const 69784829952
          i64.store offset=32 align=4
          local.get 5
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 5
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 2
          i32.load offset=44
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.tee 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=8
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          local.tee 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i64.load offset=140 align=4
          local.tee 10
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=44
                local.tee 4
                if (result i32)  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                local.tee 4
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.get 4
                i32.add
                i32.load offset=108
                i32.const 2
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                i32.load16_u offset=120
                local.tee 4
                i32.const 8
                i32.gt_u
                br_if 1 (;@5;)
                i32.const 1
                local.get 4
                i32.shl
                i32.const 440
                i32.and
                br_if 0 (;@6;)
                local.get 2
                i32.load16_u offset=122
                local.tee 4
                i32.const 8
                i32.gt_u
                br_if 1 (;@5;)
                i32.const 1
                local.get 4
                i32.shl
                i32.const 440
                i32.and
                br_if 0 (;@6;)
                f32.const 0x1p+0 (;=1;)
                local.get 10
                i32.wrap_i64
                f32.convert_i32_s
                f32.div
                local.set 8
                local.get 3
                f32.convert_i32_s
                local.set 9
                local.get 2
                i32.load offset=48
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 5
                  local.get 8
                  f32.const -0x1p+0 (;=-1;)
                  local.get 9
                  f32.div
                  f32.const 0x0p+0 (;=0;)
                  f32.const 0x1p+0 (;=1;)
                  call $fn_757
                  br 3 (;@4;)
                end
                local.get 5
                local.get 8
                f32.const 0x1p+0 (;=1;)
                local.get 9
                f32.div
                call $fn_462
                br 2 (;@4;)
              end
              local.get 2
              i32.load offset=48
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 5
                f32.const 0x1p+0 (;=1;)
                f32.const -0x1p+0 (;=-1;)
                f32.const 0x0p+0 (;=0;)
                local.get 3
                f32.convert_i32_s
                call $fn_757
              end
              br 1 (;@4;)
            end
            unreachable
          end
          local.get 5
          local.get 7
          call $via_picture_recorder_finish_589
          local.get 1
          local.get 0
          i32.load offset=20
          local.get 5
          call $fn_2833
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.load offset=20
        local.get 7
        call $fn_2833
      end
      local.get 6
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6478
  ;; Public source: GrMatrixEffect::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrMatrixEffect.cpp | match: likely
  ;; Initial table slot: 7169
  (func $fn_6478 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load offset=12
    i32.const 2
    i32.const 18
    i32.const 25711
    i32.const 1
    i32.const 0
    i32.const 0
    local.get 3
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=20
    local.get 1
    i32.load
    local.tee 13
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 14
    local.get 6
    i32.const 12
    i32.add
    local.set 4
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 7
        i32.load offset=20
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.set 11
        block  ;; label = @3
          local.get 7
          i32.load offset=16
          i32.load
          local.tee 9
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 11
            call $fn_236
            drop
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=4
          local.set 8
          local.get 2
          i32.const 84
          i32.add
          i32.const 25711
          call $fn_236
          local.set 12
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              local.get 8
              i32.load
              i32.load offset=16
              call_indirect (type 1)
              local.tee 10
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 7
                  local.get 8
                  local.get 10
                  i32.const 1
                  i32.sub
                  local.tee 3
                  local.get 8
                  i32.load
                  i32.load offset=24
                  call_indirect (type 3)
                  local.tee 5
                  i32.load offset=28
                  i32.eq
                  if  ;; label = @8
                    local.get 5
                    i32.const 32
                    i32.add
                    local.get 12
                    call $fn_591
                    br_if 3 (;@5;)
                  end
                  local.get 10
                  i32.const 1
                  i32.gt_u
                  local.get 3
                  local.set 10
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              i64.const 0
              i64.store offset=92 align=4
              local.get 2
              i32.const 0
              i32.store8 offset=88
              local.get 2
              i32.const 1853300
              i32.store offset=100
              local.get 2
              i32.const 1853300
              i32.store offset=104
              local.get 2
              i32.const 1853300
              i32.store offset=108
              br 1 (;@4;)
            end
            local.get 2
            local.get 5
            i64.load align=4
            i64.store offset=88 align=4
            local.get 2
            local.get 5
            i32.load offset=8
            i32.store offset=96
            block  ;; label = @5
              local.get 5
              i32.load offset=12
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1853300
              i32.eq
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 2
            local.get 3
            i32.store offset=100
            block  ;; label = @5
              local.get 5
              i32.load offset=16
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1853300
              i32.eq
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 2
            local.get 3
            i32.store offset=104
            block  ;; label = @5
              local.get 5
              i32.load offset=20
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1853300
              i32.eq
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 2
            local.get 3
            i32.store offset=108
          end
          local.get 12
          call $fn_209
          drop
          local.get 0
          i32.load offset=12
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=8
          i32.load
          i32.load offset=4
          local.set 0
          local.get 2
          local.get 11
          i32.store offset=68
          local.get 2
          local.get 0
          i32.const 8
          i32.add
          i32.store offset=64
          local.get 4
          i32.const 37982
          local.get 2
          i32.const -64
          i32.sub
          call $fn_373
          local.get 9
          i32.load8_u offset=32
          i32.const 32
          i32.and
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.load offset=20
            i32.const 110494
            local.get 1
            i32.load offset=12
            i32.load8_u offset=32
            i32.const 32
            i32.and
            select
            i32.store offset=48
            local.get 4
            i32.const 38129
            local.get 2
            i32.const 48
            i32.add
            call $fn_291
          end
          local.get 2
          i32.const 100
          i32.add
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 0
            local.get 0
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.load offset=4
            local.get 9
            call $fn_2215
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.load8_u offset=40
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              local.set 0
              local.get 2
              local.get 2
              i32.load offset=100
              i32.const 8
              i32.add
              i32.store
              local.get 2
              local.get 0
              i32.store offset=4
              local.get 4
              i32.const 110455
              local.get 2
              call $fn_291
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=100
            i32.const 8
            i32.add
            local.set 7
            local.get 1
            i32.load offset=24
            local.set 0
            local.get 1
            i32.load offset=8
            i32.load8_u offset=14
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 0
              i32.store offset=20
              local.get 2
              local.get 7
              i32.store offset=16
              local.get 4
              i32.const 106238
              local.get 2
              i32.const 16
              i32.add
              call $fn_291
              br 1 (;@4;)
            end
            local.get 2
            local.get 0
            i32.store offset=36
            local.get 2
            local.get 7
            i32.store offset=32
            local.get 4
            i32.const 24559
            local.get 2
            i32.const 32
            i32.add
            call $fn_291
          end
          local.get 4
          i32.const 111313
          call $fn_224
          local.get 2
          i32.const 108
          i32.add
          call $fn_209
          drop
          local.get 2
          i32.const 104
          i32.add
          call $fn_209
          drop
          call $fn_209
          drop
        end
        local.get 2
        i32.const 112
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 6
    local.get 6
    i32.load offset=12
    i32.const 8
    i32.add
    i32.store
    local.get 13
    local.get 14
    i32.add
    i32.const 119222
    local.get 6
    call $fn_213
    local.get 4
    call $fn_209
    drop
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6479
  ;; Public source: portable::add_imm_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 568
  (func $fn_6479 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32)
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load offset=4
    i32.add
    local.tee 13
    local.get 12
    v128.load32_splat
    local.get 13
    v128.load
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
  ;; Function 6480
  ;; Public source: GrMatrixEffect::name() const | src/gpu/ganesh/effects/GrMatrixEffect.cpp | match: exact
  ;; Initial table slot: 7162
  (func $fn_6480 (type 1) (param i32) (result i32)
    i32.const 31398)
  ;; Function 6481
  ;; Public source: GrMatrixEffect::clone() const | src/gpu/ganesh/effects/GrMatrixEffect.cpp | match: exact
  ;; Initial table slot: 7163
  (func $fn_6481 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 84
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
    i32.const 1838048
    i32.store
    local.get 1
    local.get 0
    i64.load offset=44 align=4
    i64.store offset=44 align=4
    local.get 1
    local.get 0
    v128.load offset=52 align=4
    v128.store offset=52 align=4
    local.get 1
    local.get 0
    v128.load offset=68 align=4
    v128.store offset=68 align=4
    local.get 1)
  ;; Function 6482
  ;; Public source: GrMatrixEffect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrMatrixEffect.cpp | match: exact
  ;; Initial table slot: 7167
  (func $fn_6482 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 44
    i32.add
    local.get 1
    i32.const 44
    i32.add
    call $fn_590)
  ;; Function 6483
  ;; Public source: GrMatrixEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrMatrixEffect.cpp | match: exact
  ;; Initial table slot: 7165
  (func $fn_6483 (type 1) (param i32) (result i32)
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
    i32.const 1838088
    i32.store
    local.get 0)
  ;; Function 6484
  ;; Public source: GrTextureEffect::name() const | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: exact
  ;; Initial table slot: 7153
  (func $fn_6484 (type 1) (param i32) (result i32)
    i32.const 31599)
  ;; Function 6485
  ;; Public source: GrTextureEffect::~GrTextureEffect() | match: close
  ;; Initial table slot: 7152
  (func $fn_6485 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837984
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
      i32.load offset=4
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
  ;; Function 6486
  ;; Public source: GrTextureEffect::~GrTextureEffect() | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: close
  ;; Initial table slot: 7151
  (func $fn_6486 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837984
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
      i32.load offset=4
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
  ;; Function 6487
  ;; Public source: GrTextureEffect::clone() const | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: close
  ;; Initial table slot: 7154
  (func $fn_6487 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    i32.const 124
    call $fn_357
    local.set 1
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 1
    local.get 1
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 1
    i32.const 45
    i32.store offset=4
    local.get 1
    i32.const 0
    i32.store8 offset=40
    local.get 1
    i32.const 0
    i32.store offset=36
    local.get 1
    i32.const 0
    i32.store offset=28
    local.get 1
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 1
    i32.const 1837984
    i32.store
    local.get 1
    local.get 2
    i32.const 7
    i32.and
    local.tee 2
    i32.store offset=32
    local.get 0
    i32.load offset=44
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 1
      i32.load offset=32
      local.set 2
    end
    local.get 1
    local.get 3
    i32.store offset=44
    local.get 1
    local.get 0
    i32.load16_u offset=52
    i32.store16 offset=52
    local.get 1
    local.get 0
    i32.load offset=48
    i32.store offset=48
    local.get 1
    local.get 0
    v128.load offset=56 align=4
    v128.store offset=56 align=4
    local.get 1
    local.get 0
    v128.load offset=88 align=4
    v128.store offset=88 align=4
    local.get 1
    local.get 0
    v128.load offset=104 align=4
    v128.store offset=104 align=4
    local.get 1
    local.get 0
    i32.load16_u offset=120
    i32.store16 offset=120
    local.get 1
    local.get 0
    i32.load16_u offset=122
    i32.store16 offset=122
    local.get 1
    local.get 0
    v128.load offset=72 align=4
    v128.store offset=72 align=4
    local.get 1
    local.get 2
    i32.const 16
    i32.or
    i32.store offset=32
    local.get 1)
  ;; Function 6488
  ;; Public source: GrTextureEffect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: exact
  ;; Initial table slot: 7157
  (func $fn_6488 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 44
      i32.add
      local.get 1
      i32.const 44
      i32.add
      call $fn_1864
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=56
      local.get 1
      i32.load8_u offset=56
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=57
      local.get 1
      i32.load8_u offset=57
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      local.get 1
      i32.load offset=60
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=64
      local.get 1
      i32.load offset=64
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      local.get 1
      i32.load offset=68
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=120
      local.tee 3
      local.get 1
      i32.load16_u offset=120
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=122
      local.tee 4
      local.get 1
      i32.load16_u offset=122
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=88
      local.get 1
      f32.load offset=88
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=92
      local.get 1
      f32.load offset=92
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=96
      local.get 1
      f32.load offset=96
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=100
      local.get 1
      f32.load offset=100
      f32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 7
        i32.sub
        i32.const 65535
        i32.and
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 4
          i32.const 7
          i32.sub
          i32.const 65535
          i32.and
          i32.const 1
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 0
        f32.load offset=72
        local.get 1
        f32.load offset=72
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=76
        local.get 1
        f32.load offset=76
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=80
        local.get 1
        f32.load offset=80
        f32.ne
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=84
        local.get 1
        f32.load offset=84
        f32.ne
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 6489
  ;; Public source: portable::dot_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 567
  (func $fn_6489 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    f32x4.mul
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    f32x4.mul
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    f32x4.mul
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    f32x4.mul
    f32x4.add
    f32x4.add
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
  ;; Function 6490
  ;; Public source: GrTextureEffect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: exact
  ;; Initial table slot: 7156
  (func $fn_6490 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load16_u offset=120
    local.set 3
    local.get 1
    i32.const 11
    i32.store offset=28
    local.get 1
    i32.const 106513
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    i32.const 8
    local.get 3
    local.get 1
    i32.const 8
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load16_u offset=122
    local.set 0
    local.get 1
    i32.const 11
    i32.store offset=20
    local.get 1
    i32.const 106324
    i32.store offset=16
    local.get 2
    i32.load
    i32.load offset=8
    local.set 3
    local.get 1
    local.get 1
    i64.load offset=16 align=4
    i64.store
    local.get 2
    i32.const 8
    local.get 0
    local.get 1
    local.get 3
    call_indirect (type 6)
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6491
  ;; Public source: GrTextureEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: exact
  ;; Initial table slot: 7155
  (func $fn_6491 (type 1) (param i32) (result i32)
    i32.const 40
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i64.const 0
    i64.store offset=32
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
    i32.const 1838024
    i32.store
    local.get 0
    i64.const -1
    i64.store offset=28 align=4
    local.get 0
    i32.const -1
    i32.store offset=36
    local.get 0)
  ;; Function 6492
  ;; Public source: GrTextureEffect::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: exact
  ;; Initial table slot: 7160
  (func $fn_6492 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 v128 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.const 44
    i32.add
    local.tee 5
    i32.load
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=12
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.tee 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=8
    local.tee 3
    local.get 3
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    local.tee 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=140
    local.set 6
    local.get 5
    i32.load
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=12
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.tee 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=8
    local.tee 3
    local.get 3
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    local.tee 3
    local.get 3
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=144
    local.set 3
    local.get 5
    i32.load
    local.tee 5
    if (result i32)  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.load offset=12
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.tee 5
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=8
    local.tee 5
    local.get 5
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.load offset=4
    local.set 5
    local.get 4
    f32.const 0x1p+0 (;=1;)
    local.get 3
    f32.convert_i32_s
    local.tee 11
    f32.div
    f32.store offset=28
    local.get 4
    f32.const 0x1p+0 (;=1;)
    local.get 6
    f32.convert_i32_s
    f32.div
    f32.store offset=24
    local.get 0
    i32.load offset=28
    local.tee 3
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.const 1
      local.get 4
      i32.const 24
      i32.add
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 6)
    end
    local.get 0
    i32.load offset=20
    local.tee 3
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 4
      local.get 2
      v128.load offset=88 align=4
      local.tee 7
      v128.store
      local.get 7
      f32x4.extract_lane 3
      local.set 8
      local.get 7
      f32x4.extract_lane 1
      local.set 10
      block  ;; label = @2
        local.get 2
        i32.load offset=48
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 8
          local.set 9
          br 1 (;@2;)
        end
        local.get 4
        local.get 11
        local.get 10
        f32.sub
        local.tee 9
        f32.store offset=12
        local.get 4
        local.get 11
        local.get 8
        f32.sub
        local.tee 10
        f32.store offset=4
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        f32.load offset=28
        local.tee 8
        local.get 9
        f32.mul
        f32.store offset=12
        local.get 4
        local.get 8
        local.get 10
        f32.mul
        f32.store offset=4
        local.get 4
        local.get 7
        f32x4.extract_lane 2
        local.get 4
        f32.load offset=24
        local.tee 9
        f32.mul
        f32.store offset=8
        local.get 4
        local.get 9
        local.get 7
        f32x4.extract_lane 0
        f32.mul
        f32.store
      end
      local.get 1
      local.get 3
      i32.const 1
      local.get 4
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end
    local.get 0
    i32.load offset=24
    local.tee 3
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 4
      local.get 2
      v128.load offset=104 align=4
      local.tee 7
      v128.store
      local.get 7
      f32x4.extract_lane 3
      local.set 8
      local.get 7
      f32x4.extract_lane 1
      local.set 10
      block  ;; label = @2
        local.get 2
        i32.load offset=48
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 8
          local.set 9
          br 1 (;@2;)
        end
        local.get 4
        local.get 11
        local.get 10
        f32.sub
        local.tee 9
        f32.store offset=12
        local.get 4
        local.get 11
        local.get 8
        f32.sub
        local.tee 10
        f32.store offset=4
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        i32.const -1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        f32.load offset=28
        local.tee 8
        local.get 9
        f32.mul
        f32.store offset=12
        local.get 4
        local.get 8
        local.get 10
        f32.mul
        f32.store offset=4
        local.get 4
        local.get 7
        f32x4.extract_lane 2
        local.get 4
        f32.load offset=24
        local.tee 9
        f32.mul
        f32.store offset=8
        local.get 4
        local.get 9
        local.get 7
        f32x4.extract_lane 0
        f32.mul
        f32.store
      end
      local.get 1
      local.get 3
      i32.const 1
      local.get 4
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end
    local.get 0
    i32.load offset=32
    local.tee 0
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 1
      local.get 2
      i32.const 72
      i32.add
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6493
  ;; Public source: GrTextureEffect::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrTextureEffect.cpp | match: close
  ;; Initial table slot: 7159
  (func $fn_6493 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 640
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 7
    local.get 2
    local.get 1
    i32.load
    local.tee 3
    i32.store offset=632
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load16_u offset=120
          br_if 0 (;@3;)
          local.get 7
          i32.load16_u offset=122
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 114356
          i32.const 0
          call $fn_213
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.get 0
          i32.load offset=36
          local.get 1
          i32.load offset=24
          call $fn_940
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 104767
          i32.const 0
          call $fn_213
          br 1 (;@2;)
        end
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 6
        local.get 2
        local.get 1
        i32.load offset=24
        i32.store offset=592
        local.get 3
        local.get 6
        i32.add
        i32.const 83965
        local.get 2
        i32.const 592
        i32.add
        call $fn_213
        local.get 2
        i32.const 0
        i32.store offset=628
        block  ;; label = @3
          local.get 7
          i32.load16_u offset=120
          local.tee 6
          i32.const 7
          i32.sub
          i32.const 65535
          i32.and
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 7
            i32.load16_u offset=122
            i32.const 7
            i32.sub
            i32.const 65535
            i32.and
            i32.const 1
            i32.gt_u
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.load offset=4
          local.tee 6
          local.get 7
          i32.const 2
          i32.const 23
          i32.const 41692
          i32.const 1
          i32.const 0
          local.get 2
          i32.const 628
          i32.add
          local.get 6
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=32
          local.get 7
          i32.load16_u offset=120
          local.set 6
        end
        local.get 6
        i32.const 65535
        i32.and
        local.tee 4
        i32.const 9
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            i32.load16_u offset=122
            local.tee 5
            i32.const 2
            i32.sub
            i32.const 7
            i32.ge_u
            if  ;; label = @5
              local.get 5
              i32.const 2
              i32.ge_u
              br_if 4 (;@1;)
              local.get 2
              i32.const 0
              i32.store offset=624
              local.get 5
              i32.const 0
              i32.ne
              local.set 9
              local.get 4
              i32.const 0
              i32.ne
              local.set 4
              i32.const 508
              local.get 6
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 2
            i32.const 0
            i32.store offset=624
            local.get 6
            i32.const 65535
            i32.and
            i32.const 0
            i32.ne
            local.set 4
            i32.const 1
            local.set 9
          end
          local.get 0
          local.get 1
          i32.load offset=4
          local.tee 10
          local.get 7
          i32.const 2
          i32.const 16
          i32.const 30963
          i32.const 1
          i32.const 0
          local.get 2
          i32.const 624
          i32.add
          local.get 10
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=20
        end
        local.get 2
        i32.const 0
        i32.store offset=620
        local.get 5
        local.get 6
        i32.or
        i32.const 65535
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=4
          local.tee 6
          local.get 7
          i32.const 2
          i32.const 16
          i32.const 45392
          i32.const 1
          i32.const 0
          local.get 2
          i32.const 620
          i32.add
          local.get 6
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=24
        end
        local.get 7
        i32.load16_u offset=120
        local.tee 5
        i32.const 8
        i32.gt_u
        br_if 1 (;@1;)
        i32.const 1
        local.set 6
        i32.const 1
        local.get 5
        i32.shl
        i32.const 440
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.load16_u offset=122
          local.tee 6
          i32.const 9
          i32.ge_u
          br_if 2 (;@1;)
          i32.const 440
          local.get 6
          i32.shr_u
          local.set 6
        end
        local.get 7
        i32.load offset=44
        local.tee 5
        if (result i32)  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.load offset=12
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 5
        i32.add
        i32.load offset=108
        local.set 10
        i32.const 0
        local.set 5
        local.get 2
        i32.const 0
        i32.store offset=616
        block  ;; label = @3
          local.get 6
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.load offset=4
          local.tee 1
          local.get 7
          i32.const 2
          i32.const 14
          i32.const 34792
          i32.const 1
          i32.const 0
          local.get 2
          i32.const 616
          i32.add
          local.get 1
          i32.load
          i32.load offset=52
          call_indirect (type 15)
          i32.store offset=28
        end
        local.get 7
        i32.load16_u offset=122
        i32.const -2
        i32.and
        local.set 6
        block (result i32)  ;; label = @3
          local.get 7
          i32.load16_u offset=120
          i32.const 65534
          i32.and
          local.tee 10
          i32.const 4
          i32.eq
          local.tee 8
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 1
            i32.const 0
            local.get 6
            i32.const 4
            i32.ne
            br_if 1 (;@3;)
            drop
          end
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 1
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 1
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 86075
          call $fn_224
          i32.const 0
          local.set 5
          i32.const 0
          local.set 1
          local.get 10
          i32.const 4
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 1
            i32.load offset=300
            local.tee 11
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 11
            local.get 1
            i32.load offset=88
            i32.ge_s
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=84
            local.get 11
            i32.const 2
            i32.shl
            i32.add
            i32.const 87231
            call $fn_224
            i32.const 70674
            local.set 12
            i32.const 26503
            local.set 1
          end
          local.get 8
          local.get 6
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          drop
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 5
          i32.load offset=300
          local.tee 11
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 11
          local.get 5
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 5
          i32.load offset=84
          local.get 11
          i32.const 2
          i32.shl
          i32.add
          i32.const 87206
          call $fn_224
          i32.const 25556
          local.set 13
          i32.const 70467
          local.set 14
          i32.const 1
          local.set 5
          local.get 8
        end
        local.set 15
        local.get 3
        local.get 3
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
        br_if 1 (;@1;)
        local.get 11
        local.get 8
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 8
        i32.load offset=84
        local.get 11
        i32.const 2
        i32.shl
        i32.add
        i32.const 86055
        call $fn_224
        local.get 2
        i32.const 632
        i32.add
        local.tee 8
        local.get 2
        i32.const 624
        i32.add
        local.tee 11
        local.get 7
        i32.load16_u offset=120
        i32.const 26541
        i32.const 26541
        i32.const 24352
        local.get 1
        local.get 12
        call $fn_3849
        local.get 8
        local.get 11
        local.get 7
        i32.load16_u offset=122
        i32.const 25582
        i32.const 25582
        i32.const 27298
        local.get 13
        local.get 14
        call $fn_3849
        local.get 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 1
        i32.load offset=300
        local.tee 8
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 8
        local.get 1
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=84
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        i32.const 86200
        call $fn_224
        local.get 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.set 1
        block  ;; label = @3
          local.get 4
          local.get 9
          i32.eq
          if  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=620
              local.tee 4
              i32.store offset=560
              local.get 2
              i32.const 26543
              i32.store offset=564
              local.get 2
              local.get 4
              i32.store offset=552
              local.get 2
              i32.const 126303
              i32.store offset=544
              local.get 2
              i32.const 126303
              i32.store offset=548
              local.get 2
              i32.const 24576
              i32.store offset=556
              local.get 1
              i32.const 94196
              local.get 2
              i32.const 544
              i32.add
              call $fn_213
              br 2 (;@3;)
            end
            local.get 2
            i32.const 126303
            i32.store offset=580
            local.get 2
            i32.const 126303
            i32.store offset=576
            local.get 1
            i32.const 83203
            local.get 2
            i32.const 576
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load offset=620
              local.tee 4
              i32.store offset=512
              local.get 2
              i32.const 24351
              i32.store offset=516
              local.get 2
              local.get 4
              i32.store offset=504
              local.get 2
              i32.const 26519
              i32.store offset=496
              local.get 2
              i32.const 26519
              i32.store offset=500
              local.get 2
              i32.const 26519
              i32.store offset=508
              local.get 1
              i32.const 94196
              local.get 2
              i32.const 496
              i32.add
              call $fn_213
              br 1 (;@4;)
            end
            local.get 2
            i32.const 26519
            i32.store offset=532
            local.get 2
            i32.const 26519
            i32.store offset=528
            local.get 1
            i32.const 83203
            local.get 2
            i32.const 528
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
          local.set 1
          local.get 9
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load offset=620
            local.tee 4
            i32.store offset=464
            local.get 2
            i32.const 27297
            i32.store offset=468
            local.get 2
            local.get 4
            i32.store offset=456
            local.get 2
            i32.const 25572
            i32.store offset=448
            local.get 2
            i32.const 25572
            i32.store offset=452
            local.get 2
            i32.const 25572
            i32.store offset=460
            local.get 1
            i32.const 94196
            local.get 2
            i32.const 448
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          local.get 2
          i32.const 25572
          i32.store offset=484
          local.get 2
          i32.const 25572
          i32.store offset=480
          local.get 1
          i32.const 83203
          local.get 2
          i32.const 480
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
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  i32.const 4
                  i32.eq
                  local.get 6
                  i32.const 4
                  i32.eq
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 15
                    br_if 1 (;@7;)
                    local.get 5
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 2
                    local.get 2
                    i32.load offset=620
                    local.tee 6
                    i32.store offset=400
                    local.get 2
                    local.get 6
                    i32.store offset=404
                    local.get 1
                    i32.const 93885
                    local.get 2
                    i32.const 400
                    i32.add
                    call $fn_213
                    local.get 3
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    local.set 4
                    local.get 2
                    i32.const 612
                    i32.add
                    local.tee 1
                    i32.const 1853300
                    i32.store
                    local.get 1
                    local.set 6
                    local.get 2
                    i32.const 636
                    i32.add
                    local.tee 1
                    i32.const 1853300
                    i32.store
                    local.get 2
                    i32.load offset=616
                    local.tee 5
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 2
                    local.get 5
                    i32.store offset=388
                    local.get 2
                    i32.const 63906
                    i32.store offset=384
                    local.get 1
                    i32.const 38160
                    local.get 2
                    i32.const 384
                    i32.add
                    call $fn_586
                    br 3 (;@5;)
                  end
                  local.get 2
                  local.get 2
                  i32.load offset=620
                  local.tee 6
                  i32.store offset=272
                  local.get 2
                  local.get 6
                  i32.store offset=276
                  local.get 1
                  i32.const 93827
                  local.get 2
                  i32.const 272
                  i32.add
                  call $fn_213
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  local.set 9
                  local.get 2
                  i32.const 612
                  i32.add
                  local.tee 1
                  i32.const 1853300
                  i32.store
                  local.get 1
                  local.set 6
                  local.get 2
                  i32.const 636
                  i32.add
                  local.tee 1
                  i32.const 1853300
                  i32.store
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=616
                    local.tee 4
                    if  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.store offset=260
                      local.get 2
                      i32.const 63906
                      i32.store offset=256
                      local.get 1
                      i32.const 38160
                      local.get 2
                      i32.const 256
                      i32.add
                      call $fn_586
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 63906
                    call $fn_382
                  end
                  local.get 3
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.get 6
                  local.get 0
                  i32.load offset=36
                  local.get 1
                  i32.load
                  i32.const 8
                  i32.add
                  call $fn_840
                  local.get 1
                  call $fn_209
                  drop
                  local.get 6
                  i32.load
                  local.get 2
                  i32.const 608
                  i32.add
                  local.tee 1
                  i32.const 1853300
                  i32.store
                  local.get 1
                  local.set 4
                  local.get 2
                  i32.const 636
                  i32.add
                  local.tee 1
                  i32.const 1853300
                  i32.store
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=616
                    local.tee 5
                    if  ;; label = @9
                      local.get 2
                      local.get 5
                      i32.store offset=244
                      local.get 2
                      i32.const 108664
                      i32.store offset=240
                      local.get 1
                      i32.const 38160
                      local.get 2
                      i32.const 240
                      i32.add
                      call $fn_586
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 108664
                    call $fn_382
                  end
                  local.get 3
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.get 4
                  local.get 0
                  i32.load offset=36
                  local.get 1
                  i32.load
                  i32.const 8
                  i32.add
                  call $fn_840
                  local.get 1
                  call $fn_209
                  drop
                  local.get 4
                  i32.load
                  local.set 8
                  local.get 2
                  i32.const 604
                  i32.add
                  local.tee 1
                  i32.const 1853300
                  i32.store
                  local.get 1
                  local.set 5
                  local.get 2
                  i32.const 636
                  i32.add
                  local.tee 1
                  i32.const 1853300
                  i32.store
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=616
                    local.tee 11
                    if  ;; label = @9
                      local.get 2
                      local.get 11
                      i32.store offset=228
                      local.get 2
                      i32.const 108621
                      i32.store offset=224
                      local.get 1
                      i32.const 38160
                      local.get 2
                      i32.const 224
                      i32.add
                      call $fn_586
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 108621
                    call $fn_382
                  end
                  local.get 3
                  local.get 9
                  i32.add
                  local.set 11
                  i32.const 8
                  i32.add
                  local.set 10
                  local.get 8
                  i32.const 8
                  i32.add
                  local.set 8
                  local.get 3
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.get 5
                  local.get 0
                  i32.load offset=36
                  local.get 1
                  i32.load
                  i32.const 8
                  i32.add
                  call $fn_840
                  local.get 1
                  call $fn_209
                  drop
                  local.get 5
                  i32.load
                  i32.const 8
                  i32.add
                  local.set 12
                  local.get 2
                  i32.const 600
                  i32.add
                  local.tee 1
                  i32.const 1853300
                  i32.store
                  local.get 1
                  local.set 9
                  local.get 2
                  i32.const 636
                  i32.add
                  local.tee 1
                  i32.const 1853300
                  i32.store
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=616
                    local.tee 13
                    if  ;; label = @9
                      local.get 2
                      local.get 13
                      i32.store offset=212
                      local.get 2
                      i32.const 108574
                      i32.store offset=208
                      local.get 1
                      i32.const 38160
                      local.get 2
                      i32.const 208
                      i32.add
                      call $fn_586
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 108574
                    call $fn_382
                  end
                  local.get 3
                  local.get 3
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.get 9
                  local.get 0
                  i32.load offset=36
                  local.get 1
                  i32.load
                  i32.const 8
                  i32.add
                  call $fn_840
                  local.get 1
                  call $fn_209
                  drop
                  local.get 9
                  i32.load
                  local.set 1
                  local.get 2
                  local.get 12
                  i32.store offset=200
                  local.get 2
                  local.get 8
                  i32.store offset=196
                  local.get 2
                  local.get 10
                  i32.store offset=192
                  local.get 2
                  local.get 1
                  i32.const 8
                  i32.add
                  i32.store offset=204
                  local.get 11
                  i32.const 98147
                  local.get 2
                  i32.const 192
                  i32.add
                  call $fn_213
                  local.get 9
                  call $fn_209
                  drop
                  local.get 5
                  call $fn_209
                  drop
                  local.get 4
                  call $fn_209
                  drop
                  local.get 6
                  call $fn_209
                  drop
                  br 4 (;@3;)
                end
                local.get 2
                local.get 2
                i32.load offset=620
                local.tee 6
                i32.store offset=336
                local.get 2
                local.get 6
                i32.store offset=340
                local.get 1
                i32.const 91544
                local.get 2
                i32.const 336
                i32.add
                call $fn_213
                local.get 3
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.set 4
                local.get 2
                i32.const 612
                i32.add
                local.tee 1
                i32.const 1853300
                i32.store
                local.get 1
                local.set 6
                local.get 2
                i32.const 636
                i32.add
                local.tee 1
                i32.const 1853300
                i32.store
                block  ;; label = @7
                  local.get 2
                  i32.load offset=616
                  local.tee 5
                  if  ;; label = @8
                    local.get 2
                    local.get 5
                    i32.store offset=324
                    local.get 2
                    i32.const 63906
                    i32.store offset=320
                    local.get 1
                    i32.const 38160
                    local.get 2
                    i32.const 320
                    i32.add
                    call $fn_586
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 63906
                  call $fn_382
                end
                local.get 3
                local.get 4
                i32.add
                local.get 3
                local.get 3
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.get 6
                local.get 0
                i32.load offset=36
                local.get 1
                i32.load
                i32.const 8
                i32.add
                call $fn_840
                local.get 1
                call $fn_209
                drop
                local.get 6
                i32.load
                i32.const 8
                i32.add
                local.set 9
                local.get 2
                i32.const 608
                i32.add
                local.tee 1
                i32.const 1853300
                i32.store
                local.get 1
                local.set 4
                local.get 2
                i32.const 636
                i32.add
                local.tee 1
                i32.const 1853300
                i32.store
                block  ;; label = @7
                  local.get 2
                  i32.load offset=616
                  local.tee 10
                  if  ;; label = @8
                    local.get 2
                    local.get 10
                    i32.store offset=308
                    local.get 2
                    i32.const 108664
                    i32.store offset=304
                    local.get 1
                    i32.const 38160
                    local.get 2
                    i32.const 304
                    i32.add
                    call $fn_586
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 108664
                  call $fn_382
                end
                local.get 3
                local.get 3
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.get 4
                local.get 0
                i32.load offset=36
                local.get 1
                i32.load
                i32.const 8
                i32.add
                call $fn_840
                local.get 1
                call $fn_209
                drop
                local.get 4
                i32.load
                local.set 1
                local.get 2
                local.get 9
                i32.store offset=288
                local.get 2
                local.get 1
                i32.const 8
                i32.add
                i32.store offset=292
                i32.const 98273
                local.get 2
                i32.const 288
                i32.add
                call $fn_213
                local.get 4
                call $fn_209
                drop
                local.get 6
                call $fn_209
                drop
                br 3 (;@3;)
              end
              local.get 1
              i32.const 63906
              call $fn_382
            end
            local.get 3
            local.get 4
            i32.add
            local.get 3
            local.get 3
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.get 6
            local.get 0
            i32.load offset=36
            local.get 1
            i32.load
            i32.const 8
            i32.add
            call $fn_840
            local.get 1
            call $fn_209
            drop
            local.get 6
            i32.load
            i32.const 8
            i32.add
            local.set 9
            local.get 2
            i32.const 608
            i32.add
            local.tee 1
            i32.const 1853300
            i32.store
            local.get 1
            local.set 4
            local.get 2
            i32.const 636
            i32.add
            local.tee 1
            i32.const 1853300
            i32.store
            block  ;; label = @5
              local.get 2
              i32.load offset=616
              local.tee 10
              if  ;; label = @6
                local.get 2
                local.get 10
                i32.store offset=372
                local.get 2
                i32.const 108621
                i32.store offset=368
                local.get 1
                i32.const 38160
                local.get 2
                i32.const 368
                i32.add
                call $fn_586
                br 1 (;@5;)
              end
              local.get 1
              i32.const 108621
              call $fn_382
            end
            local.get 3
            local.get 3
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.get 4
            local.get 0
            i32.load offset=36
            local.get 1
            i32.load
            i32.const 8
            i32.add
            call $fn_840
            local.get 1
            call $fn_209
            drop
            local.get 4
            i32.load
            local.set 1
            local.get 2
            local.get 9
            i32.store offset=352
            local.get 2
            local.get 1
            i32.const 8
            i32.add
            i32.store offset=356
            i32.const 98093
            local.get 2
            i32.const 352
            i32.add
            call $fn_213
            local.get 4
            call $fn_209
            drop
            local.get 6
            call $fn_209
            drop
            br 1 (;@3;)
          end
          local.get 2
          i32.const 612
          i32.add
          local.tee 6
          i32.const 1853300
          i32.store
          local.get 6
          local.set 4
          local.get 2
          i32.const 636
          i32.add
          local.tee 6
          i32.const 1853300
          i32.store
          block  ;; label = @4
            local.get 2
            i32.load offset=616
            local.tee 5
            if  ;; label = @5
              local.get 2
              local.get 5
              i32.store offset=436
              local.get 2
              i32.const 63906
              i32.store offset=432
              local.get 6
              i32.const 38160
              local.get 2
              i32.const 432
              i32.add
              call $fn_586
              br 1 (;@4;)
            end
            local.get 6
            i32.const 63906
            call $fn_382
          end
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.get 4
          local.get 0
          i32.load offset=36
          local.get 6
          i32.load
          i32.const 8
          i32.add
          call $fn_840
          local.get 6
          call $fn_209
          drop
          local.get 2
          local.get 4
          i32.load
          i32.const 8
          i32.add
          i32.store offset=416
          local.get 1
          i32.const 83847
          local.get 2
          i32.const 416
          i32.add
          call $fn_213
          local.get 4
          call $fn_209
          drop
        end
        local.get 2
        i32.const 612
        i32.add
        local.tee 1
        i32.const 1853300
        i32.store
        local.get 2
        i32.const 608
        i32.add
        local.tee 6
        i32.const 1853300
        i32.store
        local.get 7
        i32.load16_u offset=122
        local.set 10
        local.get 7
        i32.load16_u offset=120
        local.tee 4
        i32.const 3
        i32.sub
        local.set 9
        block  ;; label = @3
          local.get 4
          i32.const 8
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 4
          i32.shl
          i32.const 280
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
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
          br_if 2 (;@1;)
          local.get 5
          local.get 4
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 93517
          call $fn_224
          local.get 9
          i32.const 65535
          i32.and
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 4
          local.get 2
          local.get 2
          i32.load offset=620
          local.tee 5
          i32.store offset=176
          local.get 2
          local.get 5
          i32.store offset=180
          local.get 3
          local.get 4
          i32.add
          i32.const 80914
          local.get 2
          i32.const 176
          i32.add
          call $fn_213
          local.get 2
          i32.const 604
          i32.add
          local.tee 4
          i32.const 1853300
          i32.store
          local.get 2
          i32.const 636
          i32.add
          local.tee 5
          i32.const 1853300
          i32.store
          block  ;; label = @4
            local.get 2
            i32.load offset=616
            local.tee 8
            if  ;; label = @5
              local.get 2
              local.get 8
              i32.store offset=164
              local.get 2
              i32.const 108707
              i32.store offset=160
              local.get 5
              i32.const 38160
              local.get 2
              i32.const 160
              i32.add
              call $fn_586
              br 1 (;@4;)
            end
            local.get 5
            i32.const 108707
            call $fn_382
          end
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.get 4
          local.get 0
          i32.load offset=36
          local.get 5
          i32.load
          i32.const 8
          i32.add
          call $fn_840
          local.get 5
          call $fn_209
          drop
          local.get 1
          i32.load
          local.tee 5
          local.get 4
          i32.load
          local.tee 8
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 8
            i32.store
            local.get 4
            local.get 5
            i32.store
          end
          local.get 4
          call $fn_209
          drop
        end
        block  ;; label = @3
          local.get 10
          i32.const 3
          i32.sub
          local.tee 10
          i32.const 65535
          i32.and
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 7
            i32.load16_u offset=122
            i32.const 8
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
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
          br_if 2 (;@1;)
          local.get 5
          local.get 4
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 92912
          call $fn_224
          local.get 10
          i32.const 65535
          i32.and
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 4
          local.get 2
          local.get 2
          i32.load offset=620
          local.tee 5
          i32.store offset=144
          local.get 2
          local.get 5
          i32.store offset=148
          local.get 3
          local.get 4
          i32.add
          i32.const 82623
          local.get 2
          i32.const 144
          i32.add
          call $fn_213
          local.get 2
          i32.const 604
          i32.add
          local.tee 4
          i32.const 1853300
          i32.store
          local.get 2
          i32.const 636
          i32.add
          local.tee 5
          i32.const 1853300
          i32.store
          block  ;; label = @4
            local.get 2
            i32.load offset=616
            local.tee 8
            if  ;; label = @5
              local.get 2
              local.get 8
              i32.store offset=132
              local.get 2
              i32.const 110020
              i32.store offset=128
              local.get 5
              i32.const 38160
              local.get 2
              i32.const 128
              i32.add
              call $fn_586
              br 1 (;@4;)
            end
            local.get 5
            i32.const 110020
            call $fn_382
          end
          local.get 3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.get 4
          local.get 0
          i32.load offset=36
          local.get 5
          i32.load
          i32.const 8
          i32.add
          call $fn_840
          local.get 5
          call $fn_209
          drop
          local.get 6
          i32.load
          local.tee 5
          local.get 4
          i32.load
          local.tee 8
          i32.ne
          if  ;; label = @4
            local.get 6
            local.get 8
            i32.store
            local.get 4
            local.get 5
            i32.store
          end
          local.get 4
          call $fn_209
          drop
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            local.get 10
            i32.or
            i32.const 65535
            i32.and
            i32.const 1
            i32.le_u
            if  ;; label = @5
              local.get 2
              i32.const 604
              i32.add
              local.tee 4
              i32.const 1853300
              i32.store
              local.get 4
              local.set 5
              local.get 2
              i32.const 636
              i32.add
              local.tee 4
              i32.const 1853300
              i32.store
              block  ;; label = @6
                local.get 2
                i32.load offset=616
                local.tee 9
                if  ;; label = @7
                  local.get 2
                  local.get 9
                  i32.store offset=116
                  local.get 2
                  i32.const 110057
                  i32.store offset=112
                  local.get 4
                  i32.const 38160
                  local.get 2
                  i32.const 112
                  i32.add
                  call $fn_586
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 110057
                call $fn_382
              end
              local.get 3
              local.get 3
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.get 5
              local.get 0
              i32.load offset=36
              local.get 4
              i32.load
              i32.const 8
              i32.add
              call $fn_840
              local.get 4
              call $fn_209
              drop
              local.get 3
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.get 1
              i32.load
              local.set 4
              local.get 6
              i32.load
              local.set 9
              local.get 2
              local.get 5
              i32.load
              i32.const 8
              i32.add
              i32.store offset=104
              local.get 2
              local.get 9
              i32.const 8
              i32.add
              i32.store offset=100
              local.get 2
              local.get 4
              i32.const 8
              i32.add
              i32.store offset=96
              local.get 3
              i32.add
              i32.const 21061
              local.get 2
              i32.const 96
              i32.add
              call $fn_213
              local.get 5
              call $fn_209
              drop
              i32.const 57779
              local.set 0
              br 1 (;@4;)
            end
            i32.const 57784
            local.set 0
            local.get 9
            i32.const 65535
            i32.and
            i32.const 1
            i32.gt_u
            br_if 1 (;@3;)
          end
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 4
          local.get 2
          local.get 1
          i32.load
          i32.const 8
          i32.add
          i32.store offset=84
          local.get 2
          local.get 0
          i32.store offset=80
          local.get 3
          local.get 4
          i32.add
          i32.const 21239
          local.get 2
          i32.const 80
          i32.add
          call $fn_213
        end
        local.get 10
        i32.const 65535
        i32.and
        i32.const 1
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 4
          local.get 2
          local.get 6
          i32.load
          i32.const 8
          i32.add
          i32.store offset=68
          local.get 2
          local.get 0
          i32.store offset=64
          local.get 3
          local.get 4
          i32.add
          i32.const 20991
          local.get 2
          i32.const -64
          i32.sub
          call $fn_213
        end
        local.get 7
        i32.load16_u offset=120
        i32.const 8
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 2
          local.get 2
          i32.load offset=628
          i32.store offset=48
          local.get 3
          i32.add
          i32.const 103803
          local.get 2
          i32.const 48
          i32.add
          call $fn_213
        end
        local.get 7
        i32.load16_u offset=122
        i32.const 8
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 2
          local.get 2
          i32.load offset=628
          i32.store offset=32
          local.get 3
          i32.add
          i32.const 103746
          local.get 2
          i32.const 32
          i32.add
          call $fn_213
        end
        local.get 7
        i32.load16_u offset=120
        i32.const 7
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 2
          local.get 2
          i32.load offset=624
          local.tee 4
          i32.store offset=16
          local.get 2
          local.get 4
          i32.store offset=20
          local.get 2
          local.get 2
          i32.load offset=628
          i32.store offset=24
          local.get 3
          i32.add
          i32.const 3550
          local.get 2
          i32.const 16
          i32.add
          call $fn_213
        end
        local.get 7
        i32.load16_u offset=122
        i32.const 7
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 2
          local.get 2
          i32.load offset=624
          local.tee 7
          i32.store
          local.get 2
          local.get 7
          i32.store offset=4
          local.get 2
          local.get 2
          i32.load offset=628
          i32.store offset=8
          local.get 3
          i32.add
          i32.const 3663
          local.get 2
          call $fn_213
        end
        local.get 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 84750
        i32.const 0
        call $fn_213
        local.get 6
        call $fn_209
        drop
        local.get 1
        call $fn_209
        drop
      end
      local.get 2
      i32.const 640
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6494
  ;; Public source: portable::dot_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 566
  (func $fn_6494 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    f32x4.mul
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    f32x4.mul
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    f32x4.mul
    f32x4.add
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
  ;; Function 6495
  ;; Public source: GrOp::~GrOp() | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp (shared by several files) | match: exact
  ;; Initial table slot: 7147
  (func $fn_6495 (type 1) (param i32) (result i32)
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
    local.get 0)
  ;; Function 6496
  ;; Initial table slot: 7143
  (func $fn_6496 (type 0) (param i32)
    local.get 0
    call $fn_2220
    call $free)
  ;; Function 6497
  ;; Initial table slot: 7142
  (func $fn_6497 (type 1) (param i32) (result i32)
    local.get 0
    call $fn_2220)
  ;; Function 6498
  ;; Public source: portable::dot_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 565
  (func $fn_6498 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    f32x4.mul
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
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
  ;; Function 6499
  ;; Public source: portable::smoothstep_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 564
  (func $fn_6499 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load offset=4
    local.tee 12
    i32.const 4
    i32.shr_s
    local.set 16
    local.get 12
    local.get 12
    local.get 3
    local.get 13
    i32.load
    i32.add
    local.tee 12
    i32.add
    local.tee 13
    i32.add
    local.set 14
    loop  ;; label = @1
      local.get 12
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      local.get 14
      v128.load
      local.get 12
      v128.load
      local.tee 17
      f32x4.sub
      local.get 13
      v128.load
      local.get 17
      f32x4.sub
      f32x4.div
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      f32x4.pmax
      f32x4.pmin
      local.tee 17
      local.get 17
      f32x4.mul
      v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
      local.get 17
      local.get 17
      f32x4.add
      f32x4.sub
      f32x4.mul
      v128.store
      local.get 14
      i32.const 16
      i32.add
      local.set 14
      local.get 13
      i32.const 16
      i32.add
      local.set 13
      local.get 12
      i32.const 16
      i32.add
      local.set 12
      local.get 15
      i32.const 1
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
