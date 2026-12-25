  ;; Function 12100
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: likely
  ;; Initial table slot: 8490
  (func $fn_12100 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    i32.const 1
    local.set 6
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=304
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 72
        i32.add
        local.tee 5
        local.get 0
        i32.const -64
        i32.sub
        local.get 0
        i32.const 120
        i32.add
        call $fn_263
        i32.const 1
        i32.eq
        local.get 0
        i32.load offset=136
        i32.eqz
        i32.and
        call $fn_584
        local.get 3
        i32.const 116
        i32.add
        local.tee 2
        local.get 5
        local.get 0
        i32.const 248
        i32.add
        call $fn_652
        local.get 5
        call $fn_217
        drop
        block  ;; label = @3
          local.get 2
          i32.load
          i32.load offset=56
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          v128.load offset=288 align=8
          f32x4.convert_i32x4_s
          v128.store offset=32
          local.get 3
          i32.const 0
          i32.store offset=24
          local.get 3
          i32.const 0
          i32.store offset=92
          local.get 3
          local.get 1
          i32.store offset=76
          local.get 3
          i32.const 1842760
          i32.store offset=72
          local.get 3
          local.get 3
          i32.const 20
          i32.add
          i32.store offset=84
          local.get 3
          local.get 3
          i32.const 24
          i32.add
          i32.store offset=80
          i32.const 0
          local.set 6
          global.get 0
          i32.const 80
          i32.sub
          local.tee 7
          global.set 0
          local.get 3
          i32.const 16
          i32.add
          local.tee 9
          i32.const 0
          i32.store
          local.get 7
          i32.const -64
          i32.sub
          i32.const 0
          i32.const 0
          i32.const 16384
          call $fn_375
          local.set 11
          local.get 7
          i32.const 1842692
          i32.store offset=12
          local.get 7
          i32.const 16
          i32.add
          local.set 4
          local.get 2
          i32.load
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 4
          local.get 8
          i32.store
          local.get 4
          local.get 2
          i32.load16_u offset=4
          i32.store16 offset=4
          local.get 4
          local.get 7
          i32.const 44
          i32.add
          local.tee 2
          i32.const 0
          i32.store
          local.get 7
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=28 align=4
          local.get 7
          local.get 11
          i32.store offset=24
          local.get 7
          i32.const 0
          i32.store offset=52
          local.get 7
          local.get 2
          i32.store offset=48
          local.get 7
          i64.const 0
          i64.store offset=56 align=4
          local.get 7
          i32.const 1847716
          i32.store offset=12
          local.get 7
          i32.const 257
          i32.store16 offset=40
          local.get 7
          local.get 7
          i32.const 12
          i32.add
          local.tee 4
          f32.const 0x1p-2 (;=0.25;)
          local.get 3
          i32.const 32
          i32.add
          local.get 7
          i32.const 11
          i32.add
          call $fn_3760
          local.get 7
          i32.load8_u offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.load
            local.set 6
            global.get 0
            i32.const 16
            i32.sub
            local.tee 8
            global.set 0
            local.get 9
            i32.const 0
            i32.store
            local.get 6
            local.tee 2
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=24
                  local.tee 10
                  i32.const 3
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 18
                  local.get 10
                  i32.const 3
                  i32.mul
                  i32.const 6
                  i32.sub
                  i64.extend_i32_u
                  i64.add
                  local.set 18
                end
                local.get 2
                i32.load offset=16
                local.tee 2
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.load offset=44
            local.tee 2
            if  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.load offset=24
                local.tee 10
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 18
                    i64.const 6
                    i64.add
                    local.set 18
                    local.get 10
                    i32.load offset=36
                    local.tee 10
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i32.load offset=12
                local.tee 2
                br_if 0 (;@6;)
              end
            end
            block (result i32)  ;; label = @5
              i32.const 1
              local.get 18
              i64.eqz
              br_if 0 (;@5;)
              drop
              i32.const 0
              local.get 18
              i64.const 2147483647
              i64.gt_s
              br_if 0 (;@5;)
              drop
              local.get 5
              i32.const 12
              local.get 18
              i32.wrap_i64
              local.get 5
              i32.load
              i32.load
              call_indirect (type 5)
              local.tee 12
              i32.eqz
              if  ;; label = @6
                i32.const 116476
                i32.const 0
                call $fn_231
                i32.const 0
                br 1 (;@5;)
              end
              local.get 8
              local.get 12
              i32.store offset=8
              local.get 8
              i32.const 12
              i32.add
              local.get 4
              local.get 6
              i32.const 0
              local.get 8
              i32.const 8
              i32.add
              call $fn_6277
              local.get 8
              i32.load offset=12
              local.set 6
              local.get 4
              i32.load offset=44
              local.tee 2
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=24
                  local.tee 10
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 10
                      i32.load offset=4
                      local.tee 13
                      i32.load offset=40
                      local.set 16
                      local.get 10
                      i32.load offset=8
                      local.tee 17
                      i32.load offset=40
                      local.set 14
                      local.get 8
                      local.get 6
                      i32.store offset=4
                      local.get 8
                      i32.const 12
                      i32.add
                      local.tee 6
                      local.get 4
                      local.get 13
                      local.get 17
                      local.get 14
                      i32.const 0
                      local.get 8
                      i32.const 4
                      i32.add
                      call $fn_3770
                      local.get 8
                      local.get 8
                      i32.load offset=12
                      i32.store
                      local.get 6
                      local.get 4
                      local.get 13
                      local.get 14
                      local.get 16
                      i32.const 0
                      local.get 8
                      call $fn_3770
                      local.get 8
                      i32.load offset=12
                      local.set 6
                      local.get 10
                      i32.load offset=36
                      local.tee 10
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  i32.load offset=12
                  local.tee 2
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 6
              local.get 12
              i32.sub
              i32.const 12
              i32.div_u
              local.tee 2
              local.get 5
              i32.load
              i32.load offset=4
              call_indirect (type 2)
              local.get 9
              local.get 2
              i32.store
              i32.const 1
            end
            local.get 8
            i32.const 16
            i32.add
            global.set 0
            local.set 6
          end
          local.get 7
          i32.const 1842692
          i32.store offset=12
          call $fn_217
          drop
          local.get 11
          call $fn_280
          drop
          local.get 7
          i32.const 80
          i32.add
          global.set 0
          local.get 3
          i32.load offset=24
          local.set 2
          block  ;; label = @4
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=16
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 0
            i32.store offset=24
            local.get 3
            i32.load offset=20
            local.set 9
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
            local.set 7
            local.get 4
            local.get 1
            i32.const 40
            i32.add
            i32.store offset=4
            local.get 4
            i32.const 7383
            local.get 1
            local.get 7
            i32.sub
            call $fn_262
            local.get 1
            i32.const 0
            i32.store offset=24
            local.get 1
            i64.const 0
            i64.store offset=16 align=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 1
            local.get 2
            i32.store offset=28
            local.get 3
            i32.load offset=24
            local.set 2
            local.get 1
            local.get 9
            i32.store offset=36
            local.get 1
            local.get 5
            i32.store offset=32
            local.get 0
            local.get 1
            i32.store offset=308
          end
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 3
        i32.const 116
        i32.add
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=88
      call_indirect (type 1)
      local.set 5
      local.get 1
      local.get 1
      i32.load
      i32.load offset=84
      call_indirect (type 1)
      local.set 6
      local.get 3
      i64.const 0
      i64.store offset=108 align=4
      local.get 3
      i64.const 0
      i64.store offset=76 align=4
      local.get 3
      local.get 3
      i32.const 76
      i32.add
      local.tee 7
      i32.store offset=72
      local.get 3
      i32.const 72
      i32.add
      local.tee 8
      local.get 0
      i32.const -64
      i32.sub
      local.tee 4
      local.get 0
      i32.const 288
      i32.add
      local.tee 10
      call $fn_6168
      local.get 3
      i32.const 32
      i32.add
      local.tee 9
      local.get 4
      call $fn_718
      f32.const 0x1p-2 (;=0.25;)
      local.get 0
      i32.const 248
      i32.add
      local.tee 11
      local.get 9
      call $fn_2520
      local.set 19
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=316
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 9
            local.get 6
            local.get 8
            call $fn_6097
            block  ;; label = @5
              local.get 3
              i32.load offset=32
              local.tee 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=36
              i32.load offset=12
              local.tee 2
              i32.load8_u offset=4
              i32.eqz
              if  ;; label = @6
                local.get 2
                f32.load offset=8
                local.get 19
                f32.const 0x1.8p+1 (;=3;)
                f32.mul
                f32.lt
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 3
              i32.const 0
              i32.store offset=32
              local.get 0
              i32.load offset=316
              local.set 2
              local.get 0
              local.get 9
              i32.store offset=316
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              call $fn_569
              call $free
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=36
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=4
              local.tee 9
              if  ;; label = @6
                local.get 2
                i32.load offset=12
                local.get 2
                i32.load offset=8
                local.get 9
                call_indirect (type 2)
              end
              local.get 2
              call $free
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=32
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              call $fn_569
              call $free
            end
            local.get 0
            i32.load offset=316
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 6
              br_if 0 (;@5;)
              i32.const 0
              local.set 6
              local.get 2
              i32.load offset=4
              local.set 8
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              i32.mul
              local.set 9
              global.get 0
              i32.const 16
              i32.sub
              local.tee 4
              global.set 0
              local.get 4
              i32.const 12
              i32.add
              local.get 5
              local.get 9
              i32.const 0
              i32.const 1
              call $fn_2203
              block  ;; label = @6
                local.get 4
                i32.load offset=12
                local.tee 2
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.store offset=32
                  br 1 (;@6;)
                end
                local.get 2
                local.get 8
                local.get 9
                call $fn_1076
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  i32.store offset=32
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 0
                i32.store offset=32
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                call $fn_241
              end
              local.get 4
              i32.const 16
              i32.add
              global.set 0
              local.get 3
              i32.load offset=32
              local.tee 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=316
              local.set 2
              local.get 3
              local.get 4
              i32.store offset=116
              local.get 3
              i32.const 0
              i32.store offset=32
              block  ;; label = @6
                local.get 3
                i32.load offset=116
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=112
                local.tee 4
                if (result i32)  ;; label = @7
                  local.get 4
                  i32.load offset=16
                else
                  i32.const 0
                end
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 4
                i32.load offset=48
                i32.store offset=20
              end
              local.get 3
              i32.load offset=116
              local.set 5
              local.get 3
              i32.const 0
              i32.store offset=116
              local.get 2
              i32.load offset=16
              local.set 4
              local.get 2
              local.get 5
              i32.store offset=16
              block  ;; label = @6
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                call $fn_241
              end
              block  ;; label = @6
                local.get 3
                i32.load offset=116
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                call $fn_241
              end
              block  ;; label = @6
                local.get 3
                i32.load offset=32
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                call $fn_241
              end
              local.get 0
              i32.load offset=316
              local.tee 2
              i32.load offset=16
              local.tee 6
              br_if 0 (;@5;)
              i32.const 0
              br 1 (;@4;)
            end
            local.get 6
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 0
            i32.load offset=316
            local.set 2
            local.get 6
            i32.const 140
            i32.add
          end
          local.set 4
          local.get 2
          i32.load offset=8
          local.set 5
          local.get 1
          local.get 1
          i32.load
          i32.load offset=116
          call_indirect (type 1)
          local.tee 2
          i32.const 45
          i32.const 4
          call $fn_261
          local.set 1
          local.get 2
          i32.load offset=4
          local.set 6
          local.get 2
          local.get 1
          i32.const 40
          i32.add
          i32.store offset=4
          local.get 2
          i32.const 7383
          local.get 1
          local.get 6
          i32.sub
          call $fn_262
          local.get 1
          i32.const 0
          i32.store offset=24
          local.get 1
          i64.const 0
          i64.store offset=16 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 1
          i32.const 0
          i32.store offset=36
          local.get 1
          local.get 5
          i32.store offset=32
          local.get 1
          local.get 4
          i32.store offset=28
          local.get 0
          local.get 1
          i32.store offset=308
          i32.const 1
          local.set 6
          br 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=108
        call_indirect (type 1)
        i32.load offset=32
        local.set 2
        local.get 3
        i64.const 0
        i64.store offset=52 align=4
        local.get 3
        local.get 2
        i32.const 0
        i32.ne
        i32.store8 offset=48
        local.get 3
        local.get 5
        i32.store offset=44
        local.get 3
        i64.const 0
        i64.store offset=36 align=4
        local.get 3
        i32.const 1847876
        i32.store offset=32
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 3
          i32.const 32
          i32.add
          local.get 11
          local.get 4
          local.get 10
          local.get 19
          local.get 3
          i32.const 31
          i32.add
          local.get 3
          i32.const 24
          i32.add
          call $fn_6167
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 3
          i32.load offset=36
          local.set 5
          local.get 3
          i32.const 0
          i32.store offset=36
          local.get 0
          i32.load offset=316
          local.set 2
          local.get 0
          local.get 5
          i32.store offset=316
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $fn_569
            call $free
          end
          i32.const 1
          local.get 3
          i32.load offset=24
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 3
          i32.load8_u offset=31
          local.set 5
          local.get 3
          local.get 19
          f32.store offset=124
          local.get 3
          local.get 5
          i32.store8 offset=120
          local.get 3
          local.get 2
          i32.store offset=116
          local.get 3
          i32.const 20
          i32.add
          local.get 3
          i32.const 116
          i32.add
          i32.const 12
          call $fn_395
          local.get 3
          i32.load offset=20
          local.set 5
          local.get 3
          i32.const 0
          i32.store offset=20
          local.get 3
          i32.load offset=108
          local.set 2
          local.get 3
          local.get 5
          i32.store offset=108
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 5
              if  ;; label = @6
                local.get 2
                i32.load offset=12
                local.get 2
                i32.load offset=8
                local.get 5
                call_indirect (type 2)
              end
              local.get 2
              call $free
            end
            local.get 3
            i32.load offset=20
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 5
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 5
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          local.get 0
          i32.load offset=316
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 3
          local.get 2
          i32.store offset=16
          local.get 3
          i32.const 116
          i32.add
          local.get 6
          local.get 3
          i32.const 72
          i32.add
          local.get 3
          i32.const 16
          i32.add
          call $fn_6096
          block  ;; label = @4
            local.get 3
            i32.load offset=16
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $fn_569
            call $free
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=116
            local.get 0
            i32.load offset=316
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=88
            call_indirect (type 1)
            i32.load
            i32.load offset=152
            local.set 5
            i32.const 64
            call $allocate_or_abort_207
            local.tee 2
            i32.const 0
            i32.store8 offset=8
            local.get 2
            i32.const 1
            i32.store offset=4
            local.get 2
            i32.const 908536
            i32.store
            local.get 2
            i32.const 0
            i32.store offset=48
            local.get 2
            i64.const 0
            i64.store offset=16 align=4
            local.get 2
            i32.const 1847852
            i32.store
            local.get 2
            local.get 2
            i32.const 16
            i32.add
            i32.store offset=12
            local.get 2
            i32.const 12
            i32.add
            local.get 3
            i32.const 72
            i32.add
            call $fn_655
            local.get 2
            i32.const 1
            i32.store8 offset=60
            local.get 2
            local.get 5
            i32.store offset=56
            local.get 3
            local.get 2
            i32.store offset=12
            local.get 4
            local.get 3
            i32.const 12
            i32.add
            call $fn_2510
            local.get 3
            i32.load offset=12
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
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 0
          i32.load offset=316
          i32.load offset=16
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 0
            i32.load offset=316
            i32.load offset=8
            local.set 5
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
            local.set 6
            local.get 4
            local.get 1
            i32.const 40
            i32.add
            i32.store offset=4
            local.get 4
            i32.const 7383
            local.get 1
            local.get 6
            i32.sub
            call $fn_262
            local.get 1
            i32.const 0
            i32.store offset=24
            local.get 1
            i64.const 0
            i64.store offset=16 align=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 1
            i32.const 0
            i32.store offset=36
            local.get 1
            local.get 5
            i32.store offset=32
            local.get 1
            local.get 2
            i32.const 140
            i32.add
            i32.store offset=28
            local.get 0
            local.get 1
            i32.store offset=308
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=120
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
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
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
          block  ;; label = @4
            local.get 3
            i32.load offset=116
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
            call $fn_569
            call $free
          end
          local.get 2
          i32.const 0
          i32.ne
        end
        local.set 6
        local.get 3
        i32.const 1847876
        i32.store offset=32
        block  ;; label = @3
          local.get 3
          i32.load offset=40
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
        local.get 3
        i32.load offset=36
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
        call $fn_569
        call $free
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=108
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
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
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
      i32.load offset=72
      local.tee 0
      local.get 7
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0
    local.get 6)
  ;; Function 12101
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: exact
  ;; Initial table slot: 8489
  (func $fn_12101 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=28
    local.get 9
    local.get 0
    v128.load offset=48 align=4
    v128.store offset=32 align=4
    local.get 0
    i32.load8_u offset=41
    local.tee 11
    i32.const 2
    i32.shr_u
    i32.const 1
    i32.and
    local.set 10
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=304
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 9
        i32.const 255
        i32.store8 offset=24
        local.get 9
        i32.const 3
        i32.const 2
        local.get 11
        i32.const 8
        i32.and
        select
        i32.store offset=20
        local.get 9
        i32.const 0
        i32.store offset=16
        local.get 9
        local.get 10
        i32.store offset=12
        local.get 2
        local.get 9
        i32.const 28
        i32.add
        local.get 9
        i32.const 20
        i32.add
        local.get 9
        i32.const 12
        i32.add
        local.get 0
        i32.const 248
        i32.add
        call $fn_3782
        br 1 (;@1;)
      end
      local.get 9
      i32.const 255
      i32.store8 offset=24
      local.get 9
      i32.const 0
      i32.store offset=20
      local.get 9
      i32.const 0
      i32.store offset=16
      local.get 9
      local.get 10
      i32.store offset=12
      local.get 2
      local.get 9
      i32.const 28
      i32.add
      local.get 9
      i32.const 20
      i32.add
      local.get 9
      i32.const 12
      i32.add
      local.get 0
      i32.const 248
      i32.add
      call $fn_1600
    end
    local.tee 10
    if  ;; label = @1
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
      call $fn_1845
      i32.store offset=312
    end
    local.get 9
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12102
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::programInfo() | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: exact
  ;; Initial table slot: 8488
  (func $fn_12102 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=312)
  ;; Function 12103
  ;; Public source: portable::cmpne_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 713
  (func $fn_12103 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      f32x4.ne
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
  ;; Function 12104
  ;; Initial table slot: 8487
  (func $fn_12104 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 112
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
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=304
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.load offset=128
      local.set 4
      local.get 7
      i64.const 0
      i64.store offset=92 align=4
      local.get 7
      i64.const 0
      i64.store offset=60 align=4
      local.get 7
      local.get 7
      i32.const 60
      i32.add
      local.tee 5
      i32.store offset=56
      local.get 7
      i32.const 56
      i32.add
      local.tee 2
      local.get 0
      i32.const -64
      i32.sub
      local.tee 3
      local.get 0
      i32.const 288
      i32.add
      local.tee 6
      call $fn_6168
      local.get 7
      i32.const 40
      i32.add
      local.tee 8
      local.get 3
      call $fn_718
      f32.const 0x1p-2 (;=0.25;)
      local.get 0
      i32.const 248
      i32.add
      local.tee 9
      local.get 8
      call $fn_2520
      local.set 10
      local.get 7
      i32.const 32
      i32.add
      local.get 4
      local.get 2
      call $fn_6097
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load offset=32
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=36
          i32.load offset=12
          local.tee 8
          i32.load8_u offset=4
          i32.eqz
          if  ;; label = @4
            local.get 8
            f32.load offset=8
            local.get 10
            f32.const 0x1.8p+1 (;=3;)
            f32.mul
            f32.lt
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 7
          i32.const 0
          i32.store offset=32
          local.get 0
          i32.load offset=316
          local.set 1
          local.get 0
          local.get 2
          i32.store offset=316
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          call $fn_569
          call $free
          br 1 (;@2;)
        end
        local.get 7
        i32.const 0
        i32.store offset=52
        local.get 7
        i64.const 0
        i64.store offset=44 align=4
        local.get 7
        i32.const 1842784
        i32.store offset=40
        block  ;; label = @3
          local.get 7
          i32.const 40
          i32.add
          local.get 9
          local.get 3
          local.get 6
          local.get 10
          local.get 7
          i32.const 31
          i32.add
          local.get 7
          i32.const 24
          i32.add
          call $fn_6167
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=24
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=44
          local.set 2
          local.get 7
          i32.const 0
          i32.store offset=44
          local.get 7
          local.get 2
          i32.store offset=100
          local.get 7
          i32.load offset=100
          local.set 6
          local.get 7
          i32.const 0
          i32.store offset=100
          local.get 0
          i32.load offset=316
          local.set 2
          local.get 0
          local.get 6
          i32.store offset=316
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              call $fn_569
              call $free
            end
            local.get 7
            i32.load offset=100
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $fn_569
            call $free
          end
          local.get 7
          i32.load offset=24
          local.set 2
          local.get 7
          i32.load8_u offset=31
          local.set 6
          local.get 7
          local.get 10
          f32.store offset=108
          local.get 7
          local.get 6
          i32.store8 offset=104
          local.get 7
          local.get 2
          i32.store offset=100
          local.get 7
          i32.const 20
          i32.add
          local.get 7
          i32.const 100
          i32.add
          i32.const 12
          call $fn_395
          local.get 7
          i32.load offset=20
          local.set 6
          local.get 7
          i32.const 0
          i32.store offset=20
          local.get 7
          i32.load offset=92
          local.set 2
          local.get 7
          local.get 6
          i32.store offset=92
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 6
              if  ;; label = @6
                local.get 2
                i32.load offset=12
                local.get 2
                i32.load offset=8
                local.get 6
                call_indirect (type 2)
              end
              local.get 2
              call $free
            end
            local.get 7
            i32.load offset=20
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 6
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 6
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          local.get 0
          i32.load offset=316
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 7
          local.get 2
          i32.store offset=16
          local.get 7
          i32.const 100
          i32.add
          local.get 4
          local.get 7
          i32.const 56
          i32.add
          local.get 7
          i32.const 16
          i32.add
          call $fn_6096
          block  ;; label = @4
            local.get 7
            i32.load offset=16
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $fn_569
            call $free
          end
          block  ;; label = @4
            local.get 7
            i32.load offset=100
            local.tee 4
            local.get 0
            i32.load offset=316
            local.tee 2
            i32.ne
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store offset=100
              local.get 0
              local.get 4
              i32.store offset=316
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 2
              call $fn_569
              call $free
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=8
            i32.load offset=116
            local.set 1
            i32.const 64
            call $allocate_or_abort_207
            local.tee 0
            i32.const 0
            i32.store8 offset=8
            local.get 0
            i32.const 1
            i32.store offset=4
            local.get 0
            i32.const 908536
            i32.store
            local.get 0
            i32.const 0
            i32.store offset=48
            local.get 0
            i64.const 0
            i64.store offset=16 align=4
            local.get 0
            i32.const 1847852
            i32.store
            local.get 0
            local.get 0
            i32.const 16
            i32.add
            i32.store offset=12
            local.get 0
            i32.const 12
            i32.add
            local.get 7
            i32.const 56
            i32.add
            call $fn_655
            local.get 0
            i32.const 1
            i32.store8 offset=60
            local.get 0
            local.get 1
            i32.store offset=56
            local.get 7
            local.get 0
            i32.store offset=12
            local.get 3
            local.get 7
            i32.const 12
            i32.add
            call $fn_2510
            local.get 7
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
            local.get 7
            i32.load offset=104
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
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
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
          local.get 7
          i32.load offset=100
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
          call $fn_569
          call $free
        end
        local.get 7
        i32.const 1842784
        i32.store offset=40
        local.get 7
        i32.load offset=44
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
        call $fn_569
        call $free
      end
      block  ;; label = @2
        local.get 7
        i32.load offset=36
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
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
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
      block  ;; label = @2
        local.get 7
        i32.load offset=32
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
        call $fn_569
        call $free
      end
      block  ;; label = @2
        local.get 7
        i32.load offset=92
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
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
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
      local.get 7
      i32.load offset=56
      local.tee 0
      local.get 5
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 7
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 12105
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: exact
  ;; Initial table slot: 8485
  (func $fn_12105 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 36
    i32.add
    local.get 2
    local.get 3
    local.get 4
    local.get 1
    i32.load8_u offset=304
    local.get 1
    i32.const 48
    i32.add
    i32.const 0
    call $fn_1604)
  ;; Function 12106
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: exact
  ;; Initial table slot: 8484
  (func $fn_12106 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=308
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=312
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
        i32.const 0
        local.get 0
        i32.load offset=312
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        drop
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
      i32.load offset=312
      local.tee 2
      i32.load offset=132
      local.set 3
      local.get 2
      i32.load offset=124
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.load offset=216
        local.tee 2
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.const 0
        local.get 4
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
      local.get 0
      i32.load offset=308
      call $fn_704
    end)
  ;; Function 12107
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: exact
  ;; Initial table slot: 8483
  (func $fn_12107 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=312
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
  ;; Function 12108
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::name() const | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: exact
  ;; Initial table slot: 8482
  (func $fn_12108 (type 1) (param i32) (result i32)
    i32.const 46046)
  ;; Function 12109
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::~TriangulatingPathOp() | match: exact
  ;; Initial table slot: 8481
  (func $fn_12109 (type 0) (param i32)
    local.get 0
    call $fn_6169
    call $free)
  ;; Function 12110
  ;; Public source: skgpu::ganesh::TriangulatingPathRenderer::name() const | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: exact
  ;; Initial table slot: 8476
  (func $fn_12110 (type 1) (param i32) (result i32)
    i32.const 57305)
  ;; Function 12111
  ;; Public source: portable::cmpne_imm_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 712
  (func $fn_12111 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    f32x4.ne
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
  ;; Function 12112
  ;; Public source: skgpu::ganesh::TriangulatingPathRenderer::onDrawPath(skgpu::ganesh::PathRenderer::DrawPathArgs const&) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: close
  ;; Initial table slot: 8478
  (func $fn_12112 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    i32.load offset=16
    local.tee 0
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 48
      i32.add
      local.get 2
      i32.const 55053
      call $fn_236
      local.tee 0
      call $fn_352
      local.get 0
      call $fn_209
      drop
    end
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 1
    i32.load offset=28
    local.set 0
    local.get 1
    i32.load offset=24
    local.set 4
    local.get 2
    local.get 1
    i32.load offset=20
    v128.load align=4
    v128.store offset=224 align=8
    local.get 1
    i32.load offset=32
    local.set 5
    local.get 1
    i32.load offset=8
    local.set 6
    local.get 2
    local.get 0
    call $fn_915
    local.set 0
    local.get 2
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=216
    local.get 2
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=200 align=8
    local.get 2
    local.get 4
    v128.load align=4
    v128.store offset=184 align=8
    local.get 2
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=240 align=8
    block (result i32)  ;; label = @1
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 320
        call $allocate_or_abort_207
        i32.const 0
        local.get 2
        i32.const 240
        i32.add
        local.get 0
        local.get 2
        i32.const 184
        i32.add
        local.get 2
        i32.const 224
        i32.add
        local.get 5
        local.get 6
        call $fn_6170
        br 1 (;@1;)
      end
      i32.const 336
      call $allocate_or_abort_207
      local.tee 4
      local.get 4
      i32.const 320
      i32.add
      local.get 3
      call $fn_488
      local.get 2
      i32.const 240
      i32.add
      local.get 0
      local.get 2
      i32.const 184
      i32.add
      local.get 2
      i32.const 224
      i32.add
      local.get 5
      local.get 6
      call $fn_6170
    end
    local.set 4
    local.get 0
    i32.load offset=176
    if  ;; label = @1
      local.get 0
      i32.load offset=136
      local.tee 3
      local.get 0
      i32.const 140
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 3
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=176
      local.get 0
      i32.const 0
      i32.store offset=136
    end
    local.get 0
    i32.load8_u offset=132
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 124
      i32.add
      call $fn_217
      drop
    end
    local.get 0
    i32.load offset=108
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      local.tee 3
      local.get 0
      i32.const 88
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 3
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=108
      local.get 0
      i32.const 0
      i32.store offset=84
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 3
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
    local.get 1
    i32.load offset=16
    local.set 0
    local.get 1
    i32.load offset=12
    local.get 2
    i32.const 0
    i32.store offset=16
    local.get 0
    local.get 4
    local.get 2
    call $fn_454
    block  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=16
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
    i32.const 256
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 12113
  ;; Initial table slot: 8479
  (func $fn_12113 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      i32.load8_u
      i32.const 2
      i32.and
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 3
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
      call $fn_584
      local.get 3
      local.get 3
      i32.load
      i64.load offset=52 align=4
      i64.store offset=8 align=4
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 2
        i32.const 16384
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=28
              br_table 0 (;@5;) 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 1
            i32.load offset=16
            call $fn_861
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 2
          local.get 0
          i32.load offset=8
          i32.gt_s
          br_if 1 (;@2;)
        end
        i32.const 2
        local.set 4
      end
      local.get 3
      call $fn_217
      drop
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12114
  ;; Public source: GrAATriangulator::tessellate(GrTriangulator::VertexList const&, GrTriangulator::Comparator const&) | src/gpu/ganesh/geometry/GrAATriangulator.cpp | match: exact
  ;; Initial table slot: 8473
  (func $fn_12114 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f32 f32 f32 f32 f32 f32 v128 v128 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    i64.const 0
    i64.store offset=8 align=4
    local.get 1
    local.set 6
    local.get 11
    i32.const 8
    i32.add
    local.set 14
    local.get 3
    local.set 9
    global.get 0
    i32.const 16
    i32.sub
    local.tee 15
    global.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i64.const 0
    i64.store offset=8 align=4
    local.get 2
    local.tee 3
    i32.load
    local.tee 7
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load offset=16
          local.get 7
          i32.load offset=24
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          local.get 5
          i32.const 8
          i32.add
          local.get 5
          i32.const 4
          i32.add
          local.get 5
          call $fn_6289
          local.get 5
          i32.load offset=4
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 6
            local.get 1
            i32.load
            call $fn_3768
          else
            i32.const 0
          end
          local.set 2
          local.get 7
          i32.load offset=16
          local.tee 1
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=28
              local.get 5
              i32.const 8
              i32.add
              local.get 1
              call $fn_1415
              local.get 2
              local.get 6
              local.get 1
              i32.load
              call $fn_3768
              local.tee 4
              i32.xor
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 1
                call $fn_1596
              end
              local.get 4
              local.set 2
              local.tee 1
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.load offset=24
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=4
          local.set 2
          loop  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              local.get 2
              i32.load
              i32.add
              i32.store
            end
            local.get 5
            i32.const 8
            i32.add
            local.get 1
            local.get 2
            call $fn_3767
            local.get 1
            local.tee 2
            i32.load offset=36
            local.tee 1
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.load offset=12
        local.tee 7
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    i32.load
    local.tee 17
    if  ;; label = @1
      loop  ;; label = @2
        local.get 17
        i32.load offset=24
        local.tee 3
        if  ;; label = @3
          local.get 15
          i64.const 0
          i64.store offset=8 align=4
          block  ;; label = @4
            local.get 3
            i32.load offset=4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=8
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 4
            i32.const 8
            local.get 6
            local.get 3
            i32.load
            call $fn_3768
            local.tee 2
            select
            i32.add
            i32.load
            local.set 10
            loop  ;; label = @5
              local.get 3
              i32.const 1
              i32.const -1
              local.get 2
              i32.const 1
              i32.and
              local.tee 4
              select
              local.tee 1
              i32.store
              block  ;; label = @6
                local.get 3
                f64.load offset=72
                local.tee 18
                local.get 18
                f64.mul
                local.get 3
                f64.load offset=80
                local.tee 20
                local.get 20
                f64.mul
                f64.add
                local.tee 19
                f64.const 0x0p+0 (;=0;)
                f64.eq
                if  ;; label = @7
                  local.get 3
                  f64.load offset=88
                  local.set 19
                  br 1 (;@6;)
                end
                f64.const 0x1p+0 (;=1;)
                local.get 19
                f64.sqrt
                f64.div
                local.tee 21
                local.get 3
                f64.load offset=88
                f64.mul
                local.set 19
                local.get 20
                local.get 21
                f64.mul
                local.set 20
                local.get 18
                local.get 21
                f64.mul
                local.set 18
              end
              local.get 3
              local.get 19
              local.get 1
              f64.convert_i32_s
              local.tee 19
              f64.mul
              f64.store offset=88
              local.get 3
              local.get 20
              local.get 19
              f64.mul
              f64.store offset=80
              local.get 3
              local.get 18
              local.get 19
              f64.mul
              f64.store offset=72
              local.get 15
              i32.load offset=12
              local.set 2
              local.get 3
              local.tee 1
              i32.const 0
              i32.store offset=20
              local.get 1
              local.get 2
              i32.store offset=16
              block  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 2
                  local.get 1
                  i32.store offset=20
                  br 1 (;@6;)
                end
                local.get 15
                local.get 1
                i32.store offset=8
              end
              local.get 15
              local.get 1
              i32.store offset=12
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        if  ;; label = @11
                          local.get 1
                          i32.load offset=28
                          local.tee 3
                          br_if 1 (;@10;)
                          local.get 1
                          i32.load offset=8
                          i32.load offset=28
                          local.tee 3
                          i32.eqz
                          br_if 2 (;@9;)
                          i32.const 1
                          local.set 2
                          local.get 1
                          call $fn_1596
                          br 5 (;@6;)
                        end
                        local.get 1
                        i32.load offset=32
                        local.tee 3
                        if  ;; label = @11
                          i32.const 1
                          local.set 2
                          local.get 1
                          call $fn_1596
                          br 5 (;@6;)
                        end
                        local.get 1
                        i32.load offset=4
                        i32.load offset=16
                        local.tee 3
                        i32.eqz
                        br_if 2 (;@8;)
                      end
                      i32.const 0
                      local.set 2
                      local.get 1
                      call $fn_1596
                      br 3 (;@6;)
                    end
                    local.get 1
                    i32.load offset=24
                    local.tee 3
                    i32.eqz
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=36
                  local.tee 3
                  i32.const 0
                  i32.ne
                end
                local.set 2
                local.get 1
                call $fn_1596
                local.get 3
                i32.eqz
                br_if 2 (;@4;)
              end
              local.get 3
              i32.load offset=4
              local.tee 1
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.load offset=8
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              local.get 4
              local.get 2
              select
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 15
          i32.const 8
          i32.add
          local.tee 10
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 10
            i32.load offset=4
            local.tee 2
            v128.load offset=72 align=8
            local.tee 33
            f64x2.extract_lane 0
            f32.demote_f64
            f32x4.splat
            local.get 33
            f64x2.extract_lane 1
            f32.demote_f64
            f32x4.replace_lane 1
            local.set 33
            loop  ;; label = @5
              local.get 1
              local.tee 3
              i32.const 8
              i32.const 4
              local.get 1
              i32.load
              i32.const 1
              i32.eq
              select
              i32.add
              i32.load
              local.set 4
              local.get 2
              i32.const 4
              i32.const 8
              local.get 2
              i32.load
              i32.const 1
              i32.eq
              select
              i32.add
              i32.load
              local.tee 7
              f32.load
              local.set 28
              block (result f64)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=4
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 28
                      local.get 1
                      f32.load
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      f32.load offset=4
                      local.get 1
                      f32.load offset=4
                      f32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    i32.load offset=8
                    local.tee 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      f32.load offset=4
                      local.set 29
                      br 2 (;@7;)
                    end
                    local.get 7
                    f32.load offset=4
                    local.set 29
                    local.get 28
                    local.get 1
                    f32.load
                    f32.ne
                    br_if 1 (;@7;)
                    local.get 29
                    local.get 1
                    f32.load offset=4
                    f32.ne
                    br_if 1 (;@7;)
                  end
                  f64.const 0x0p+0 (;=0;)
                  br 1 (;@6;)
                end
                local.get 3
                f64.load offset=88
                local.get 3
                f64.load offset=72
                local.get 28
                f64.promote_f32
                f64.mul
                local.get 3
                f64.load offset=80
                local.get 29
                f64.promote_f32
                f64.mul
                f64.add
                f64.add
              end
              local.set 18
              local.get 4
              f32.load
              local.set 28
              block (result f64)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=4
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 28
                      local.get 1
                      f32.load
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      f32.load offset=4
                      local.get 1
                      f32.load offset=4
                      f32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.load offset=8
                    local.tee 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      f32.load offset=4
                      local.set 29
                      br 2 (;@7;)
                    end
                    local.get 4
                    f32.load offset=4
                    local.set 29
                    local.get 28
                    local.get 1
                    f32.load
                    f32.ne
                    br_if 1 (;@7;)
                    local.get 29
                    local.get 1
                    f32.load offset=4
                    f32.ne
                    br_if 1 (;@7;)
                  end
                  f64.const 0x0p+0 (;=0;)
                  br 1 (;@6;)
                end
                local.get 2
                f64.load offset=88
                local.get 2
                f64.load offset=72
                local.get 28
                f64.promote_f32
                f64.mul
                local.get 2
                f64.load offset=80
                local.get 29
                f64.promote_f32
                f64.mul
                f64.add
                f64.add
              end
              local.set 20
              block  ;; label = @6
                local.get 4
                local.get 7
                i32.eq
                if  ;; label = @7
                  local.get 10
                  local.get 2
                  call $fn_1415
                  local.get 10
                  local.get 3
                  call $fn_1415
                  local.get 10
                  i32.load
                  local.set 1
                  local.get 10
                  i32.load offset=4
                  local.tee 2
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 2
                  v128.load offset=72 align=8
                  local.tee 33
                  f64x2.extract_lane 0
                  f32.demote_f64
                  f32x4.splat
                  local.get 33
                  f64x2.extract_lane 1
                  f32.demote_f64
                  f32x4.replace_lane 1
                  local.set 33
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 33
                  local.get 3
                  v128.load offset=72 align=8
                  local.tee 33
                  f64x2.extract_lane 0
                  f32.demote_f64
                  f32x4.splat
                  local.get 33
                  f64x2.extract_lane 1
                  f32.demote_f64
                  f32x4.replace_lane 1
                  local.tee 33
                  f32x4.mul
                  local.tee 34
                  f32x4.extract_lane 0
                  local.get 34
                  f32x4.extract_lane 1
                  f32.add
                  f32.const 0x0p+0 (;=0;)
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 18
                  local.get 18
                  f64.mul
                  f64.const 0x1p-4 (;=0.0625;)
                  f64.le
                  i32.eqz
                  if  ;; label = @8
                    local.get 20
                    local.get 20
                    f64.mul
                    f64.const 0x1p-4 (;=0.0625;)
                    f64.le
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 6
                  local.get 7
                  local.get 4
                  i32.const 0
                  local.get 9
                  call $fn_6290
                  local.set 1
                  block  ;; label = @8
                    local.get 7
                    f32.load
                    local.get 4
                    f32.load
                    f32.eq
                    if  ;; label = @9
                      local.get 7
                      f32.load offset=4
                      local.get 4
                      f32.load offset=4
                      f32.eq
                      br_if 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 1
                      f64.load offset=72
                      local.tee 18
                      local.get 18
                      f64.mul
                      local.get 1
                      f64.load offset=80
                      local.tee 20
                      local.get 20
                      f64.mul
                      f64.add
                      local.tee 19
                      f64.const 0x0p+0 (;=0;)
                      f64.eq
                      if  ;; label = @10
                        local.get 1
                        f64.load offset=88
                        local.set 19
                        br 1 (;@9;)
                      end
                      f64.const 0x1p+0 (;=1;)
                      local.get 19
                      f64.sqrt
                      f64.div
                      local.tee 21
                      local.get 1
                      f64.load offset=88
                      f64.mul
                      local.set 19
                      local.get 20
                      local.get 21
                      f64.mul
                      local.set 20
                      local.get 18
                      local.get 21
                      f64.mul
                      local.set 18
                    end
                    local.get 1
                    local.get 19
                    local.get 1
                    i32.load
                    f64.convert_i32_s
                    local.tee 19
                    f64.mul
                    f64.store offset=88
                    local.get 1
                    local.get 20
                    local.get 19
                    f64.mul
                    f64.store offset=80
                    local.get 1
                    local.get 18
                    local.get 19
                    f64.mul
                    f64.store offset=72
                  end
                  local.get 10
                  local.get 1
                  local.get 3
                  call $fn_3767
                  local.get 10
                  local.get 2
                  call $fn_1415
                  local.get 10
                  local.get 3
                  call $fn_1415
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=16
                    local.tee 2
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=20
                      br_if 1 (;@8;)
                    end
                    local.get 10
                    i32.load
                    local.set 1
                    local.get 10
                    i32.load offset=4
                    local.set 2
                  end
                  local.get 2
                  v128.load offset=72 align=8
                  local.tee 33
                  f64x2.extract_lane 0
                  f32.demote_f64
                  f32x4.splat
                  local.get 33
                  f64x2.extract_lane 1
                  f32.demote_f64
                  f32x4.replace_lane 1
                  local.set 33
                  br 1 (;@6;)
                end
                local.get 3
                i32.load offset=20
                local.set 1
                local.get 3
                local.set 2
              end
              local.get 1
              br_if 0 (;@5;)
            end
          end
          global.get 0
          i32.const 288
          i32.sub
          local.tee 4
          global.set 0
          block  ;; label = @4
            local.get 10
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=20
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=20
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            i32.load offset=4
            local.tee 1
            i32.const 4
            i32.const 8
            local.get 1
            i32.load
            i32.const 0
            i32.gt_s
            select
            i32.add
            i32.load
            local.set 2
            local.get 1
            f64.load offset=80
            local.get 1
            f64.load offset=72
            local.get 4
            local.get 1
            i64.load offset=88
            i64.store offset=280
            local.get 1
            v128.load offset=72 align=8
            local.set 33
            local.get 4
            local.get 4
            f64.load offset=280
            f64.const -0x1p-1 (;=-0.5;)
            f64.add
            f64.store offset=280
            local.get 4
            local.get 33
            v128.store offset=264 align=8
            local.get 4
            local.get 1
            i64.load offset=88
            i64.store offset=256
            local.get 1
            v128.load offset=72 align=8
            local.set 33
            local.get 4
            local.get 4
            f64.load offset=256
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.store offset=256
            local.get 4
            local.get 33
            v128.store offset=240 align=8
            local.get 4
            i64.const 0
            i64.store offset=232 align=4
            local.get 4
            i64.const 0
            i64.store offset=224 align=4
            f32.demote_f64
            local.set 29
            f32.demote_f64
            local.set 28
            i32.const 1
            local.set 7
            i32.const 1
            local.set 12
            loop  ;; label = @5
              local.get 3
              i32.const 4
              i32.const 8
              local.get 3
              i32.load
              i32.const 0
              i32.gt_s
              select
              i32.add
              i32.load
              local.set 10
              local.get 3
              f64.load offset=72
              local.get 3
              f64.load offset=80
              local.get 4
              local.get 3
              i64.load offset=88
              i64.store offset=216
              local.get 3
              v128.load offset=72 align=8
              local.set 33
              local.get 4
              local.get 4
              f64.load offset=216
              f64.const -0x1p-1 (;=-0.5;)
              f64.add
              f64.store offset=216
              local.get 4
              local.get 33
              v128.store offset=200 align=8
              local.get 4
              local.get 3
              i64.load offset=88
              i64.store offset=192
              local.get 3
              v128.load offset=72 align=8
              local.set 33
              local.get 4
              local.get 4
              f64.load offset=192
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.store offset=192
              local.get 4
              local.get 33
              v128.store offset=176 align=8
              f32.demote_f64
              local.set 31
              f32.demote_f64
              local.set 32
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  f64.load offset=72
                  local.get 1
                  f64.load offset=72
                  f64.sub
                  f64.abs
                  f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
                  f64.lt
                  if  ;; label = @8
                    local.get 3
                    f64.load offset=80
                    local.get 1
                    f64.load offset=80
                    f64.sub
                    f64.abs
                    f64.const 0x1.4f8b588e368f1p-17 (;=1e-05;)
                    f64.lt
                    br_if 1 (;@7;)
                  end
                  local.get 4
                  i32.const 264
                  i32.add
                  local.get 4
                  i32.const 200
                  i32.add
                  local.get 4
                  i32.const 168
                  i32.add
                  call $fn_990
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const 240
                  i32.add
                  local.get 4
                  i32.const 176
                  i32.add
                  local.get 4
                  i32.const 160
                  i32.add
                  call $fn_990
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 29
                  local.get 32
                  f32.mul
                  local.get 28
                  local.get 31
                  f32.mul
                  f32.add
                  f32.const -0x1.f0a3d8p-1 (;=-0.97;)
                  f32.lt
                  if  ;; label = @8
                    local.get 3
                    i32.const 8
                    i32.const 4
                    local.get 3
                    i32.load
                    i32.const 0
                    i32.gt_s
                    select
                    i32.add
                    i32.load
                    local.set 5
                    local.get 4
                    local.get 4
                    f32.load offset=172
                    f64.promote_f32
                    local.tee 18
                    local.get 4
                    f32.load offset=160
                    f64.promote_f32
                    local.tee 20
                    f64.mul
                    local.get 4
                    f32.load offset=164
                    f64.promote_f32
                    local.tee 19
                    local.get 4
                    f32.load offset=168
                    f64.promote_f32
                    local.tee 21
                    f64.mul
                    f64.sub
                    f64.store offset=152
                    local.get 4
                    local.get 19
                    local.get 18
                    f64.sub
                    local.tee 19
                    f64.store offset=136
                    local.get 4
                    local.get 21
                    local.get 20
                    f64.sub
                    local.tee 18
                    f64.store offset=144
                    local.get 10
                    f32.load offset=4
                    local.tee 27
                    local.get 18
                    f32.demote_f64
                    f32.add
                    f64.promote_f32
                    local.tee 21
                    local.get 27
                    f64.promote_f32
                    local.tee 22
                    f64.sub
                    local.tee 18
                    f64.const 0x0p+0 (;=0;)
                    f64.eq
                    local.get 10
                    f32.load
                    local.tee 27
                    f64.promote_f32
                    local.tee 23
                    local.get 27
                    local.get 19
                    f32.demote_f64
                    f32.add
                    f64.promote_f32
                    local.tee 19
                    f64.sub
                    local.tee 20
                    f64.const 0x0p+0 (;=0;)
                    f64.eq
                    i32.and
                    br_if 2 (;@6;)
                    local.get 22
                    local.get 19
                    f64.mul
                    local.get 23
                    local.get 21
                    f64.mul
                    f64.sub
                    local.set 19
                    local.get 20
                    local.get 20
                    f64.mul
                    local.get 18
                    local.get 18
                    f64.mul
                    f64.add
                    local.tee 21
                    f64.const 0x0p+0 (;=0;)
                    f64.ne
                    if  ;; label = @9
                      local.get 19
                      f64.const 0x1p+0 (;=1;)
                      local.get 21
                      f64.sqrt
                      f64.div
                      local.tee 21
                      f64.mul
                      local.set 19
                      local.get 20
                      local.get 21
                      f64.mul
                      local.set 20
                      local.get 18
                      local.get 21
                      f64.mul
                      local.set 18
                    end
                    local.get 4
                    local.get 20
                    f64.store offset=120
                    local.get 4
                    local.get 18
                    f64.store offset=112
                    local.get 4
                    local.get 19
                    f64.const -0x1p-1 (;=-0.5;)
                    f64.add
                    f64.store offset=128
                    local.get 4
                    local.get 20
                    f64.store offset=96
                    local.get 4
                    local.get 18
                    f64.store offset=88
                    local.get 4
                    local.get 19
                    f64.const 0x1p-1 (;=0.5;)
                    f64.add
                    f64.store offset=104
                    block (result f32)  ;; label = @9
                      local.get 29
                      local.get 31
                      f32.mul
                      local.get 28
                      local.get 32
                      f32.mul
                      f32.gt
                      if  ;; label = @10
                        local.get 4
                        i32.const 112
                        i32.add
                        local.tee 8
                        local.get 4
                        i32.const 264
                        i32.add
                        local.get 4
                        i32.const 80
                        i32.add
                        call $fn_990
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 8
                        local.get 4
                        i32.const 200
                        i32.add
                        local.get 4
                        i32.const 72
                        i32.add
                        call $fn_990
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 4
                        i32.const 88
                        i32.add
                        local.get 4
                        i32.const 136
                        i32.add
                        local.tee 8
                        local.get 4
                        i32.const 160
                        i32.add
                        local.tee 13
                        call $fn_990
                        i32.eqz
                        br_if 4 (;@6;)
                        local.get 4
                        local.get 2
                        f32.load offset=4
                        local.tee 27
                        f64.promote_f32
                        local.tee 18
                        local.get 2
                        f32.load
                        local.tee 30
                        local.get 4
                        f64.load offset=240
                        f32.demote_f64
                        f32.add
                        f64.promote_f32
                        local.tee 20
                        f64.mul
                        local.get 30
                        f64.promote_f32
                        local.tee 19
                        local.get 27
                        local.get 4
                        f64.load offset=248
                        f32.demote_f64
                        f32.add
                        f64.promote_f32
                        local.tee 21
                        f64.mul
                        f64.sub
                        local.tee 22
                        f64.store offset=48
                        local.get 4
                        local.get 21
                        local.get 18
                        f64.sub
                        local.tee 21
                        f64.store offset=32
                        local.get 4
                        local.get 19
                        local.get 20
                        f64.sub
                        local.tee 23
                        f64.store offset=40
                        local.get 5
                        f32.load offset=4
                        local.set 27
                        local.get 4
                        local.get 5
                        f32.load
                        local.tee 30
                        f64.promote_f32
                        local.tee 19
                        local.get 30
                        local.get 4
                        f64.load offset=176
                        f32.demote_f64
                        f32.add
                        f64.promote_f32
                        local.tee 24
                        f64.sub
                        local.tee 20
                        f64.store offset=16
                        local.get 4
                        local.get 27
                        local.get 4
                        f64.load offset=184
                        f32.demote_f64
                        f32.add
                        f64.promote_f32
                        local.tee 25
                        local.get 27
                        f64.promote_f32
                        local.tee 26
                        f64.sub
                        local.tee 18
                        f64.store offset=8
                        local.get 4
                        local.get 26
                        local.get 24
                        f64.mul
                        local.get 19
                        local.get 25
                        f64.mul
                        f64.sub
                        local.tee 19
                        f64.store offset=24
                        local.get 22
                        local.get 21
                        local.get 4
                        f32.load offset=160
                        f64.promote_f32
                        local.tee 21
                        f64.mul
                        local.get 23
                        local.get 4
                        f32.load offset=164
                        f64.promote_f32
                        local.tee 22
                        f64.mul
                        f64.add
                        f64.add
                        f64.const 0x0p+0 (;=0;)
                        f64.gt
                        if  ;; label = @11
                          local.get 8
                          local.get 4
                          i32.const 32
                          i32.add
                          local.get 13
                          call $fn_990
                          drop
                          local.get 4
                          f32.load offset=164
                          f64.promote_f32
                          local.set 22
                          local.get 4
                          f32.load offset=160
                          f64.promote_f32
                          local.set 21
                          local.get 4
                          f64.load offset=24
                          local.set 19
                          local.get 4
                          f64.load offset=16
                          local.set 20
                          local.get 4
                          f64.load offset=8
                          local.set 18
                        end
                        local.get 19
                        local.get 18
                        local.get 21
                        f64.mul
                        local.get 20
                        local.get 22
                        f64.mul
                        f64.add
                        f64.add
                        f64.const 0x0p+0 (;=0;)
                        f64.lt
                        if  ;; label = @11
                          local.get 4
                          i32.const 136
                          i32.add
                          local.get 4
                          i32.const 8
                          i32.add
                          local.get 4
                          i32.const 160
                          i32.add
                          call $fn_990
                          drop
                        end
                        local.get 4
                        local.get 4
                        i64.load offset=160
                        local.tee 35
                        i64.store offset=56
                        local.get 4
                        local.get 35
                        i64.store offset=64
                        local.get 4
                        f32.load offset=84
                        local.set 27
                        local.get 4
                        f32.load offset=80
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.const 88
                      i32.add
                      local.tee 8
                      local.get 4
                      i32.const 240
                      i32.add
                      local.get 4
                      i32.const -64
                      i32.sub
                      call $fn_990
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 8
                      local.get 4
                      i32.const 176
                      i32.add
                      local.get 4
                      i32.const 56
                      i32.add
                      call $fn_990
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 4
                      local.get 2
                      f32.load offset=4
                      local.tee 27
                      f64.promote_f32
                      local.tee 18
                      local.get 2
                      f32.load
                      local.tee 30
                      local.get 4
                      f64.load offset=264
                      f32.demote_f64
                      f32.add
                      f64.promote_f32
                      local.tee 20
                      f64.mul
                      local.get 30
                      f64.promote_f32
                      local.tee 19
                      local.get 27
                      local.get 4
                      f64.load offset=272
                      f32.demote_f64
                      f32.add
                      f64.promote_f32
                      local.tee 21
                      f64.mul
                      f64.sub
                      local.tee 22
                      f64.store offset=48
                      local.get 4
                      local.get 21
                      local.get 18
                      f64.sub
                      local.tee 21
                      f64.store offset=32
                      local.get 4
                      local.get 19
                      local.get 20
                      f64.sub
                      local.tee 23
                      f64.store offset=40
                      local.get 5
                      f32.load offset=4
                      local.set 27
                      local.get 4
                      local.get 5
                      f32.load
                      local.tee 30
                      f64.promote_f32
                      local.tee 19
                      local.get 30
                      local.get 4
                      f64.load offset=200
                      f32.demote_f64
                      f32.add
                      f64.promote_f32
                      local.tee 24
                      f64.sub
                      local.tee 20
                      f64.store offset=16
                      local.get 4
                      local.get 27
                      local.get 4
                      f64.load offset=208
                      f32.demote_f64
                      f32.add
                      f64.promote_f32
                      local.tee 25
                      local.get 27
                      f64.promote_f32
                      local.tee 26
                      f64.sub
                      local.tee 18
                      f64.store offset=8
                      local.get 4
                      local.get 26
                      local.get 24
                      f64.mul
                      local.get 19
                      local.get 25
                      f64.mul
                      f64.sub
                      local.tee 19
                      f64.store offset=24
                      local.get 22
                      local.get 21
                      local.get 4
                      f32.load offset=168
                      f64.promote_f32
                      local.tee 21
                      f64.mul
                      local.get 23
                      local.get 4
                      f32.load offset=172
                      f64.promote_f32
                      local.tee 22
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.gt
                      if  ;; label = @10
                        local.get 4
                        i32.const 136
                        i32.add
                        local.get 4
                        i32.const 32
                        i32.add
                        local.get 4
                        i32.const 168
                        i32.add
                        call $fn_990
                        drop
                        local.get 4
                        f32.load offset=172
                        f64.promote_f32
                        local.set 22
                        local.get 4
                        f32.load offset=168
                        f64.promote_f32
                        local.set 21
                        local.get 4
                        f64.load offset=24
                        local.set 19
                        local.get 4
                        f64.load offset=16
                        local.set 20
                        local.get 4
                        f64.load offset=8
                        local.set 18
                      end
                      local.get 19
                      local.get 18
                      local.get 21
                      f64.mul
                      local.get 20
                      local.get 22
                      f64.mul
                      f64.add
                      f64.add
                      f64.const 0x0p+0 (;=0;)
                      f64.lt
                      if  ;; label = @10
                        local.get 4
                        i32.const 136
                        i32.add
                        local.get 4
                        i32.const 8
                        i32.add
                        local.get 4
                        i32.const 168
                        i32.add
                        call $fn_990
                        drop
                      end
                      local.get 4
                      local.get 4
                      i64.load offset=168
                      local.tee 35
                      i64.store offset=72
                      local.get 4
                      local.get 35
                      i64.store offset=80
                      local.get 35
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.set 27
                      local.get 35
                      i32.wrap_i64
                      f32.reinterpret_i32
                    end
                    local.tee 30
                    local.get 30
                    f32.sub
                    local.get 27
                    f32.mul
                    local.tee 27
                    local.get 27
                    f32.ne
                    br_if 2 (;@6;)
                    local.get 4
                    f32.load offset=72
                    local.tee 27
                    local.get 27
                    f32.sub
                    local.get 4
                    f32.load offset=76
                    f32.mul
                    local.tee 27
                    local.get 27
                    f32.ne
                    br_if 2 (;@6;)
                    local.get 4
                    f32.load offset=64
                    local.tee 27
                    local.get 27
                    f32.sub
                    local.get 4
                    f32.load offset=68
                    f32.mul
                    local.tee 27
                    local.get 27
                    f32.ne
                    br_if 2 (;@6;)
                    local.get 4
                    f32.load offset=56
                    local.tee 27
                    local.get 27
                    f32.sub
                    local.get 4
                    f32.load offset=60
                    f32.mul
                    local.tee 27
                    local.get 27
                    f32.ne
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=12
                    local.get 4
                    i32.const 255
                    i32.store offset=32
                    local.get 4
                    i32.const 80
                    i32.add
                    local.get 4
                    i32.const 32
                    i32.add
                    local.tee 8
                    call $fn_2752
                    local.set 2
                    local.get 6
                    i32.load offset=12
                    local.get 4
                    i32.const 255
                    i32.store offset=32
                    local.get 4
                    i32.const 72
                    i32.add
                    local.get 8
                    call $fn_2752
                    local.set 13
                    local.get 6
                    i32.load offset=12
                    local.get 4
                    i32.const 0
                    i32.store offset=32
                    local.get 4
                    i32.const -64
                    i32.sub
                    local.get 8
                    call $fn_2752
                    local.set 5
                    local.get 6
                    i32.load offset=12
                    local.get 4
                    i32.const 0
                    i32.store offset=32
                    local.get 4
                    i32.const 56
                    i32.add
                    local.get 8
                    call $fn_2752
                    local.set 8
                    local.get 2
                    local.get 5
                    i32.store offset=40
                    local.get 13
                    local.get 8
                    i32.store offset=40
                    local.get 5
                    local.get 2
                    i32.store offset=40
                    local.get 8
                    local.get 13
                    i32.store offset=40
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      i32.load offset=236
                      local.tee 16
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1
                      i32.const -1
                      local.get 9
                      local.get 16
                      local.get 2
                      call $fn_1416
                      select
                      local.get 1
                      i32.load
                      i32.ne
                      local.get 7
                      i32.and
                      local.set 7
                    end
                    local.get 4
                    i32.load offset=228
                    local.tee 16
                    if  ;; label = @9
                      i32.const 1
                      i32.const -1
                      local.get 9
                      local.get 16
                      local.get 5
                      call $fn_1416
                      select
                      local.get 1
                      i32.load
                      i32.ne
                      local.get 12
                      i32.and
                      local.set 12
                    end
                    local.get 4
                    i32.const 232
                    i32.add
                    local.tee 1
                    local.get 2
                    local.get 4
                    i32.load offset=236
                    call $fn_1841
                    local.get 1
                    local.get 13
                    local.get 4
                    i32.load offset=236
                    call $fn_1841
                    local.get 4
                    i32.const 224
                    i32.add
                    local.tee 1
                    local.get 5
                    local.get 4
                    i32.load offset=228
                    call $fn_1841
                    local.get 1
                    local.get 8
                    local.get 4
                    i32.load offset=228
                    call $fn_1841
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 6
                  i32.load offset=12
                  local.tee 8
                  i32.load offset=4
                  local.tee 2
                  i32.sub
                  i32.const 3
                  i32.and
                  local.tee 5
                  i32.const 48
                  i32.or
                  local.get 8
                  i32.load offset=8
                  local.get 2
                  i32.sub
                  i32.gt_u
                  if  ;; label = @8
                    local.get 8
                    i32.const 48
                    i32.const 4
                    call $fn_232
                    i32.const 0
                    local.get 8
                    i32.load offset=4
                    local.tee 2
                    i32.sub
                    i32.const 3
                    i32.and
                    local.set 5
                  end
                  local.get 8
                  local.get 2
                  local.get 5
                  i32.add
                  local.tee 2
                  i32.const 48
                  i32.add
                  i32.store offset=4
                  local.get 2
                  local.get 4
                  i64.load offset=168
                  i64.store align=4
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=8 align=4
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=24 align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=40
                  local.get 2
                  i32.const 255
                  i32.store16 offset=44
                  i32.const 0
                  local.get 6
                  i32.load offset=12
                  local.tee 8
                  i32.load offset=4
                  local.tee 5
                  i32.sub
                  i32.const 3
                  i32.and
                  local.tee 13
                  i32.const 48
                  i32.or
                  local.get 8
                  i32.load offset=8
                  local.get 5
                  i32.sub
                  i32.gt_u
                  if  ;; label = @8
                    local.get 8
                    i32.const 48
                    i32.const 4
                    call $fn_232
                    i32.const 0
                    local.get 8
                    i32.load offset=4
                    local.tee 5
                    i32.sub
                    i32.const 3
                    i32.and
                    local.set 13
                  end
                  local.get 8
                  local.get 5
                  local.get 13
                  i32.add
                  local.tee 5
                  i32.const 48
                  i32.add
                  i32.store offset=4
                  local.get 5
                  local.get 4
                  i64.load offset=160
                  i64.store align=4
                  local.get 5
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=8 align=4
                  local.get 5
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=24 align=4
                  local.get 5
                  i64.const 0
                  i64.store offset=38 align=2
                  local.get 2
                  local.get 5
                  i32.store offset=40
                  local.get 5
                  local.get 2
                  i32.store offset=40
                  local.get 4
                  i32.load offset=236
                  local.tee 8
                  if  ;; label = @8
                    i32.const 1
                    i32.const -1
                    local.get 9
                    local.get 8
                    local.get 2
                    call $fn_1416
                    select
                    local.get 1
                    i32.load
                    i32.ne
                    local.get 7
                    i32.and
                    local.set 7
                  end
                  local.get 4
                  i32.load offset=228
                  local.tee 8
                  if  ;; label = @8
                    i32.const 1
                    i32.const -1
                    local.get 9
                    local.get 8
                    local.get 5
                    call $fn_1416
                    select
                    local.get 1
                    i32.load
                    i32.ne
                    local.get 12
                    i32.and
                    local.set 12
                  end
                  local.get 4
                  i32.const 232
                  i32.add
                  local.get 2
                  local.get 4
                  i32.load offset=236
                  call $fn_1841
                  local.get 4
                  i32.const 224
                  i32.add
                  local.get 5
                  local.get 4
                  i32.load offset=228
                  call $fn_1841
                end
                local.get 4
                local.get 4
                i64.load offset=216
                i64.store offset=280
                local.get 4
                local.get 4
                v128.load offset=184 align=8
                v128.store offset=248 align=8
                local.get 4
                local.get 4
                v128.load offset=200 align=8
                v128.store offset=264 align=8
                local.get 4
                local.get 4
                i64.load offset=176
                i64.store offset=240
                local.get 32
                local.set 29
                local.get 31
                local.set 28
                local.get 10
                local.set 2
                local.get 3
                local.set 1
              end
              local.get 3
              i32.load offset=20
              local.tee 3
              br_if 0 (;@5;)
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=236
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=232
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1
              i32.const -1
              local.get 9
              local.get 2
              local.get 3
              call $fn_1416
              select
              local.get 1
              i32.load
              i32.ne
              local.get 7
              i32.and
              local.set 7
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=228
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=224
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1
              i32.const -1
              local.get 9
              local.get 2
              local.get 3
              call $fn_1416
              select
              local.get 1
              i32.load
              i32.ne
              local.get 12
              i32.and
              local.set 12
            end
            i32.const 2
            i32.const -2
            local.get 7
            select
            local.set 10
            i32.const 0
            local.set 1
            i32.const 0
            local.set 2
            local.get 4
            i32.load offset=232
            local.tee 3
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.load offset=12
                local.tee 2
                if  ;; label = @7
                  local.get 6
                  local.get 3
                  local.get 2
                  i32.const 0
                  local.get 9
                  local.get 10
                  call $fn_1159
                  local.get 3
                  i32.load offset=12
                  local.tee 3
                  br_if 1 (;@6;)
                end
              end
              local.get 4
              i32.load offset=232
              local.set 2
            end
            i32.const -1
            i32.const 1
            local.get 12
            select
            local.set 7
            local.get 6
            local.get 4
            i32.load offset=236
            local.get 2
            i32.const 0
            local.get 9
            local.get 10
            call $fn_1159
            local.get 4
            i32.load offset=224
            local.tee 3
            if  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.load offset=12
                local.tee 1
                if  ;; label = @7
                  local.get 6
                  local.get 3
                  local.get 1
                  i32.const 1
                  local.get 9
                  local.get 7
                  call $fn_1159
                  local.get 3
                  i32.load offset=12
                  local.tee 3
                  br_if 1 (;@6;)
                end
              end
              local.get 4
              i32.load offset=224
              local.set 1
            end
            local.get 6
            local.get 4
            i32.load offset=228
            local.get 1
            i32.const 1
            local.get 9
            local.get 7
            call $fn_1159
            local.get 4
            i32.load offset=232
            local.tee 1
            if  ;; label = @5
              block  ;; label = @6
                local.get 14
                i32.load offset=4
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  local.get 1
                  i32.store offset=12
                  local.get 1
                  local.get 2
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 14
                local.get 1
                i32.store
              end
              local.get 14
              local.get 4
              i32.load offset=236
              i32.store offset=4
            end
            local.get 4
            i32.load offset=224
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 6
              i32.load offset=48
              local.tee 2
              if  ;; label = @6
                local.get 2
                local.get 1
                i32.store offset=12
                local.get 1
                local.get 2
                i32.store offset=8
                br 1 (;@5;)
              end
              local.get 6
              local.get 1
              i32.store offset=44
            end
            local.get 6
            local.get 4
            i32.load offset=228
            i32.store offset=48
          end
          local.get 4
          i32.const 288
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        local.get 17
        i32.load offset=12
        local.tee 17
        br_if 0 (;@2;)
      end
    end
    local.get 15
    i32.const 16
    i32.add
    global.set 0
    local.get 14
    local.get 9
    call $fn_6278
    local.get 6
    i32.const 44
    i32.add
    local.tee 1
    local.get 9
    call $fn_6278
    local.get 6
    local.get 14
    local.get 9
    call $fn_3762
    drop
    local.get 6
    local.get 1
    local.get 9
    call $fn_3762
    local.set 2
    block  ;; label = @1
      local.get 6
      local.get 14
      local.get 9
      call $fn_2771
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=4
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      local.get 1
      local.get 9
      call $fn_2771
      local.tee 10
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=4
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      local.get 11
      i32.const 8
      i32.add
      local.get 9
      i32.const 0
      call $fn_6171
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 1
          local.get 9
          i32.const 1
          call $fn_6171
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.const 2
          i32.eq
          i32.or
          br_if 0 (;@3;)
          local.get 10
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 11
        i64.const 0
        i64.store align=4
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=40
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=8
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              i32.load offset=8
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=12
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 6
              local.get 2
              local.get 3
              i32.const 2
              local.get 9
              i32.const 0
              call $fn_1159
              local.get 2
              i32.const 0
              i32.store offset=40
              local.get 3
              i32.const 0
              i32.store offset=40
            end
            local.get 2
            i32.load offset=12
            local.tee 2
            br_if 0 (;@4;)
          end
        end
        local.get 11
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=40
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=8
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              i32.load offset=8
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=12
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 6
              local.get 2
              local.get 3
              i32.const 2
              local.get 9
              i32.const 0
              call $fn_1159
              local.get 2
              i32.const 0
              i32.store offset=40
              local.get 3
              i32.const 0
              i32.store offset=40
            end
            local.get 2
            i32.load offset=12
            local.tee 2
            br_if 0 (;@4;)
          end
        end
        local.get 11
        i32.const 8
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 9
          i32.load
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 1
            local.get 11
            call $fn_6280
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          local.get 11
          call $fn_6279
        end
        local.get 6
        local.get 11
        local.get 9
        call $fn_3762
        drop
        local.get 6
        local.get 11
        local.get 9
        call $fn_2771
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=4
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 6
        i64.const 0
        i64.store offset=44 align=4
        local.get 0
        local.get 6
        local.get 11
        local.get 9
        call $fn_3761
        br 1 (;@1;)
      end
      local.get 0
      local.get 6
      local.get 11
      i32.const 8
      i32.add
      local.get 9
      call $fn_3761
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12115
  ;; Public source: portable::cmpeq_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 711
  (func $fn_12115 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.eq
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.eq
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.eq
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.eq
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
  ;; Function 12116
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: likely
  ;; Initial table slot: 8471
  (func $fn_12116 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64)
    global.get 0
    i32.const 1456
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=284
    local.set 27
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=100
        call_indirect (type 1)
        local.tee 17
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i64.const 0
        i64.store offset=120 align=4
        i32.const 0
        local.get 1
        local.get 1
        i32.load
        i32.load offset=116
        call_indirect (type 1)
        local.tee 4
        i32.load offset=4
        local.tee 16
        i32.sub
        i32.const 3
        i32.and
        local.tee 5
        i32.const 16
        i32.or
        local.get 4
        i32.load offset=8
        local.get 16
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 4
          i32.const 16
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 4
          i32.load offset=4
          local.tee 16
          i32.sub
          i32.const 3
          i32.and
          local.set 5
        end
        local.get 4
        local.get 5
        local.get 16
        i32.add
        local.tee 5
        i32.const 16
        i32.add
        i32.store offset=4
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 2
        local.get 5
        i32.store offset=132
        local.get 17
        i32.load offset=16
        local.tee 4
        i32.const 184
        i32.add
        local.set 5
        local.get 4
        i32.load offset=284
        local.tee 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.load offset=132
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.get 5
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            local.tee 8
            i32.load
            i32.store
            local.get 1
            local.get 1
            i32.load
            i32.load offset=104
            call_indirect (type 1)
            local.get 2
            local.get 8
            i32.load
            i32.store offset=288
            local.get 2
            i32.const 288
            i32.add
            call $fn_403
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
        i32.load offset=284
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=280
        local.set 3
        local.get 2
        i64.const 69784829952
        i64.store offset=112
        local.get 2
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=96
        local.get 2
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=80
        local.get 3
        i32.const 200
        i32.add
        local.set 8
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=301
          i32.const 4
          i32.and
          if  ;; label = @4
            local.get 2
            i32.const 288
            i32.add
            local.get 8
            call $fn_303
            i32.const 1
            local.set 29
            local.get 2
            i32.load8_u offset=328
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            i64.load offset=320 align=4
            i64.store offset=112
            local.get 2
            local.get 2
            v128.load offset=304 align=4
            v128.store offset=96
            local.get 2
            local.get 2
            v128.load offset=288 align=4
            v128.store offset=80
          end
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=36
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.load offset=236
              local.tee 16
              i32.const 128
              i32.and
              if  ;; label = @6
                local.get 3
                local.get 8
                call $fn_252
                local.tee 16
                i32.store offset=236
              end
              local.get 8
              call $fn_926
              local.set 9
              local.get 0
              i32.load8_u offset=309
              local.set 7
              local.get 0
              i32.load8_u offset=308
              local.set 6
              local.get 1
              local.get 1
              i32.load
              i32.load offset=116
              call_indirect (type 1)
              local.set 8
              local.get 1
              local.get 1
              i32.load
              i32.load offset=108
              call_indirect (type 1)
              i32.load offset=12
              local.set 18
              local.get 2
              i32.const 1
              i32.store offset=300
              local.get 2
              i64.const 1
              i64.store offset=292 align=4
              local.get 2
              i32.const 0
              i32.store16 offset=288
              local.get 8
              i32.const 669
              i32.const 8
              call $fn_261
              local.set 3
              local.get 8
              i32.load offset=4
              local.set 19
              local.get 8
              local.get 3
              i32.const 664
              i32.add
              i32.store offset=4
              local.get 8
              i32.const 8453
              local.get 3
              local.get 19
              i32.sub
              call $fn_262
              local.get 2
              local.get 2
              v128.load offset=288 align=8
              v128.store offset=24 align=8
              global.get 0
              i32.const 32
              i32.sub
              local.tee 8
              global.set 0
              local.get 3
              i32.const 32
              i32.store offset=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=8 align=4
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=24 align=4
              local.get 3
              i32.const 0
              i32.store offset=40
              local.get 3
              i32.const 1835588
              i32.store
              local.get 3
              i32.const 1847408
              i32.store
              local.get 3
              local.get 2
              i64.load offset=80 align=4
              i64.store offset=44 align=4
              local.get 2
              v128.load offset=104 align=4
              local.set 70
              local.get 2
              v128.load offset=88 align=4
              local.set 71
              local.get 3
              i32.const 1
              i32.store offset=100
              local.get 3
              i64.const 0
              i64.store offset=92 align=4
              i32.const 0
              local.set 11
              local.get 3
              i32.const 0
              i32.store16 offset=88
              local.get 3
              local.get 71
              v128.store offset=52 align=4
              local.get 3
              local.get 70
              v128.store offset=68 align=4
              local.get 3
              i32.const 0
              i32.store8 offset=200
              local.get 3
              i64.const 5
              i64.store offset=192
              local.get 3
              i32.const 0
              i32.store8 offset=184
              local.get 3
              i32.const 1
              i32.store offset=228
              local.get 3
              i64.const 0
              i64.store offset=220 align=4
              local.get 3
              i32.const 0
              i32.store16 offset=216
              local.get 3
              i32.const 0
              i32.store8 offset=210
              local.get 3
              i32.const 12816
              i32.store16 offset=208
              local.get 3
              i32.const 0
              i32.store8 offset=328
              local.get 3
              i64.const 5
              i64.store offset=320
              local.get 3
              i32.const 0
              i32.store8 offset=312
              local.get 3
              i32.const 1
              i32.store offset=356
              local.get 3
              i64.const 0
              i64.store offset=348 align=4
              local.get 3
              i32.const 0
              i32.store16 offset=344
              local.get 3
              i32.const 0
              i32.store8 offset=338
              local.get 3
              i32.const 12816
              i32.store16 offset=336
              local.get 3
              i32.const 0
              i32.store8 offset=456
              local.get 3
              i64.const 5
              i64.store offset=448
              local.get 3
              i32.const 0
              i32.store8 offset=440
              local.get 3
              i32.const 1
              i32.store offset=484
              local.get 3
              i64.const 0
              i64.store offset=476 align=4
              local.get 3
              i32.const 0
              i32.store16 offset=472
              local.get 3
              i32.const 0
              i32.store8 offset=466
              local.get 3
              i32.const 12816
              i32.store16 offset=464
              local.get 3
              i32.const 0
              i32.store8 offset=584
              local.get 3
              i64.const 5
              i64.store offset=576
              local.get 3
              i32.const 0
              i32.store8 offset=568
              local.get 3
              i64.const 0
              i64.store offset=640
              local.get 3
              i32.const 0
              i32.store8 offset=594
              local.get 3
              i32.const 12816
              i32.store16 offset=592
              local.get 3
              i32.const 0
              i32.store8 offset=648
              local.get 3
              local.get 6
              i32.const 6
              i32.shl
              i32.const 64
              i32.and
              i32.const 5
              i32.const 4
              local.get 9
              select
              i32.const 0
              i32.const 2
              local.get 16
              i32.const 12
              i32.and
              select
              i32.or
              i32.or
              local.get 7
              i32.const 8
              i32.shl
              i32.or
              local.tee 9
              i32.const 455
              i32.and
              i32.store offset=656
              local.get 3
              i32.const 1
              i32.store offset=636
              local.get 3
              i32.const 23
              i32.store8 offset=632
              local.get 3
              i32.const 3
              i32.const 17
              local.get 9
              i32.const 256
              i32.and
              select
              i32.store offset=628
              local.get 3
              i32.const 39275
              i32.store offset=624
              local.get 3
              i32.const 1
              i32.store offset=620
              local.get 3
              i32.const 15
              i32.store8 offset=616
              local.get 3
              i32.const 2
              i32.store offset=612
              local.get 3
              i32.const 47239
              i32.store offset=608
              local.get 18
              i32.load8_u offset=13
              local.set 9
              local.get 3
              i32.const 1
              i32.store offset=652
              local.get 3
              i32.const 20
              i32.store offset=644
              local.get 3
              i32.const 36994
              i32.store offset=640
              local.get 3
              i32.const 10
              i32.const 14
              local.get 9
              select
              i32.store8 offset=648
              local.get 3
              i32.const 8
              i32.add
              local.get 3
              i32.const 608
              i32.add
              i32.const 3
              call $fn_501
              block  ;; label = @6
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                local.get 5
                i32.load
                i64.load offset=120
                i64.store offset=600
                local.get 4
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 3
                i32.const 88
                i32.add
                local.set 9
                loop  ;; label = @7
                  local.get 5
                  local.get 11
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 7
                  i32.load
                  local.set 6
                  local.get 8
                  local.get 7
                  i32.load16_u offset=8
                  i32.store16 offset=30
                  local.get 8
                  local.get 2
                  v128.load offset=24 align=4
                  v128.store offset=8 align=8
                  local.get 9
                  local.get 11
                  i32.const 7
                  i32.shl
                  i32.add
                  local.get 8
                  i32.const 8
                  i32.add
                  local.get 6
                  i32.const 16
                  i32.add
                  local.get 8
                  i32.const 30
                  i32.add
                  call $fn_1167
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.get 4
              i32.store offset=40
              local.get 8
              i32.const 32
              i32.add
              global.set 0
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load
            i32.load offset=116
            call_indirect (type 1)
            local.set 3
            local.get 1
            local.get 1
            i32.load
            i32.load offset=108
            call_indirect (type 1)
            local.get 0
            i32.load offset=284
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load8_u offset=309
            local.set 11
            i32.load offset=12
            local.set 9
            local.get 0
            i32.load offset=280
            local.set 7
            local.get 2
            i32.const 1
            i32.store offset=300
            local.get 2
            i64.const 0
            i64.store offset=292 align=4
            local.get 2
            i32.const 0
            i32.store16 offset=288
            local.get 3
            i32.const 693
            i32.const 8
            call $fn_261
            local.set 8
            local.get 3
            i32.load offset=4
            local.set 6
            local.get 3
            local.get 8
            i32.const 688
            i32.add
            i32.store offset=4
            local.get 3
            i32.const 8454
            local.get 8
            local.get 6
            i32.sub
            call $fn_262
            local.get 2
            i32.const 0
            i32.store offset=196
            local.get 2
            local.get 2
            v128.load offset=288 align=8
            v128.store offset=40 align=8
            local.get 8
            local.get 9
            local.get 7
            local.get 11
            local.get 2
            i32.const 196
            i32.add
            local.get 5
            local.get 4
            local.get 2
            i32.const 40
            i32.add
            i32.const 0
            local.get 2
            i32.const 80
            i32.add
            i32.const 0
            call $fn_6182
            local.set 3
            local.get 2
            i32.load offset=196
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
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
          local.get 2
          local.get 3
          i32.store offset=128
          local.get 3
          i32.load offset=20
          local.set 3
          i32.const 0
          local.set 29
          local.get 27
          i32.const 536870911
          i32.gt_s
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          local.get 3
          local.get 27
          i32.const 2
          i32.shl
          local.get 2
          i32.const 120
          i32.add
          local.get 2
          i32.const 136
          i32.add
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 10)
          i32.store offset=76
          block  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=88
            call_indirect (type 1)
            local.tee 5
            i32.load offset=12
            local.tee 3
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 288
              i32.add
              local.get 5
              i32.const 859868
              i32.const 6
              i32.const 4096
              i32.const 4
              i32.const 0
              call $fn_992
              local.get 2
              i32.load offset=288
              local.set 3
              i32.const 0
              local.set 8
              local.get 2
              i32.const 0
              i32.store offset=288
              local.get 5
              i32.load offset=12
              local.set 4
              local.get 5
              local.get 3
              i32.store offset=12
              local.get 4
              if  ;; label = @6
                local.get 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  call $fn_241
                end
                block  ;; label = @7
                  local.get 2
                  i32.load offset=288
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  call $fn_241
                end
                local.get 5
                i32.load offset=12
                local.set 3
              end
              local.get 3
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 3
            local.set 8
          end
          local.get 2
          i32.load offset=124
          local.set 3
          local.get 2
          local.get 8
          i32.const 140
          i32.add
          i32.const 0
          local.get 8
          select
          local.tee 8
          i32.store offset=124
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 0)
            local.get 2
            i32.load offset=124
            local.set 8
          end
          local.get 2
          i32.load offset=76
          i32.const 0
          i32.ne
          local.get 8
          i32.const 0
          i32.ne
          i32.and
          local.tee 29
          i32.eqz
          if  ;; label = @4
            i32.const 116476
            i32.const 0
            call $fn_231
            br 1 (;@3;)
          end
          local.get 2
          i32.const 0
          i32.store offset=140
          local.get 27
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.const 288
            i32.add
            i32.const 12
            i32.or
            local.set 31
            local.get 2
            i32.const 1388
            i32.add
            local.set 32
            local.get 2
            i32.const 256
            i32.add
            local.set 33
            local.get 2
            i32.const 296
            i32.add
            local.set 28
            local.get 2
            i32.const 208
            i32.add
            local.set 34
            local.get 2
            i32.const 1336
            i32.add
            local.set 35
            i32.const 0
            local.set 16
            loop  ;; label = @5
              local.get 16
              local.get 0
              i32.load offset=284
              i32.ge_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=280
              local.get 16
              i32.const 240
              i32.mul
              i32.add
              local.set 12
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.load8_u offset=36
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            local.get 2
                            i32.const 56
                            i32.add
                            local.get 12
                            i32.const 16
                            i32.add
                            local.tee 5
                            call $fn_718
                            local.get 12
                            i32.const 200
                            i32.add
                            local.set 4
                            local.get 12
                            i32.load offset=236
                            local.tee 3
                            i32.const 192
                            i32.and
                            i32.const 128
                            i32.eq
                            if  ;; label = @13
                              local.get 12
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
                              local.tee 3
                              i32.store offset=236
                            end
                            block (result f32)  ;; label = @13
                              local.get 3
                              i32.const 8
                              i32.and
                              if  ;; label = @14
                                local.get 2
                                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                v128.store offset=288 align=8
                                local.get 4
                                local.get 2
                                i32.const 288
                                i32.add
                                local.get 2
                                i32.const 56
                                i32.add
                                call $fn_259
                                drop
                                local.get 28
                                v128.load64_zero
                                local.get 2
                                v128.load64_zero offset=288
                                f32x4.sub
                                local.get 2
                                v128.load64_zero offset=64
                                local.get 2
                                v128.load64_zero offset=56
                                f32x4.sub
                                local.tee 70
                                f32x4.div
                                local.tee 71
                                f32x4.extract_lane 1
                                local.tee 47
                                local.get 71
                                f32x4.extract_lane 0
                                local.tee 48
                                local.get 47
                                local.get 48
                                f32.gt
                                select
                                f32.abs
                                local.set 47
                                local.get 70
                                f32x4.extract_lane 0
                                local.set 48
                                local.get 70
                                f32x4.extract_lane 1
                                br 1 (;@13;)
                              end
                              local.get 4
                              call $fn_829
                              local.get 2
                              f32.load offset=64
                              local.get 2
                              f32.load offset=56
                              f32.sub
                              local.set 48
                              f32.abs
                              local.set 47
                              local.get 2
                              f32.load offset=68
                              local.get 2
                              f32.load offset=60
                              f32.sub
                            end
                            local.tee 49
                            local.get 48
                            local.get 48
                            local.get 49
                            f32.lt
                            select
                            local.tee 49
                            f32.abs
                            block (result f32)  ;; label = @13
                              local.get 47
                              f32.const 0x1p-1 (;=0.5;)
                              f32.le
                              if  ;; label = @14
                                f32.const 0x1p+0 (;=1;)
                                local.get 47
                                f32.div
                                call $via_image_encode_to_bytes_797
                                f32.floor
                                f32.neg
                                f64.promote_f32
                                call $fn_3674
                                f32.demote_f64
                                br 1 (;@13;)
                              end
                              f32.const 0x1p+0 (;=1;)
                              local.get 47
                              f32.const 0x1p+0 (;=1;)
                              f32.gt
                              i32.eqz
                              br_if 0 (;@13;)
                              drop
                              local.get 47
                              call $via_image_encode_to_bytes_797
                              f32.ceil
                              f64.promote_f32
                              call $fn_3674
                              f32.demote_f64
                            end
                            f32.mul
                            local.tee 48
                            local.set 47
                            block  ;; label = @13
                              local.get 48
                              f32.const 0x1.8p+3 (;=12;)
                              f32.lt
                              i32.eqz
                              br_if 0 (;@13;)
                              loop  ;; label = @14
                                local.get 47
                                local.get 47
                                f32.add
                                local.tee 47
                                f32.const 0x1.8p+3 (;=12;)
                                f32.lt
                                br_if 0 (;@14;)
                              end
                              local.get 47
                              local.get 48
                              f32.const 0x1p+2 (;=4;)
                              f32.mul
                              local.tee 48
                              f32.gt
                              i32.eqz
                              br_if 0 (;@13;)
                              loop  ;; label = @14
                                local.get 47
                                f32.const 0x1p-2 (;=0.25;)
                                f32.mul
                                local.tee 47
                                local.get 48
                                f32.gt
                                br_if 0 (;@14;)
                              end
                            end
                            f32.const 0x1.44p+7 (;=162;)
                            local.get 47
                            local.get 47
                            f32.const 0x1.44p+7 (;=162;)
                            f32.gt
                            select
                            local.tee 47
                            f32.ceil
                            local.tee 48
                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                            local.get 48
                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                            f32.lt
                            select
                            local.tee 48
                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                            local.get 48
                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                            f32.gt
                            select
                            i32.trunc_sat_f32_s
                            local.set 7
                            global.get 0
                            i32.const 112
                            i32.sub
                            local.tee 3
                            global.set 0
                            local.get 17
                            block (result i32)  ;; label = @13
                              local.get 3
                              i32.const 0
                              i32.store offset=108
                              local.get 3
                              i32.const 0
                              i32.store
                              local.get 5
                              local.tee 11
                              call $fn_861
                              local.set 8
                              local.get 3
                              i32.load
                              local.set 4
                              block  ;; label = @14
                                local.get 8
                                i32.const 2
                                i32.add
                                local.tee 9
                                local.get 3
                                i32.load offset=108
                                i32.eq
                                if  ;; label = @15
                                  local.get 4
                                  local.set 5
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.const 4
                                i32.add
                                local.tee 5
                                local.get 4
                                i32.ne
                                if  ;; label = @15
                                  local.get 4
                                  call $free_if_nonzero_208
                                end
                                local.get 8
                                i32.const 25
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 9
                                  i32.const 4
                                  call $fn_277
                                  local.set 5
                                end
                                local.get 3
                                local.get 9
                                i32.store offset=108
                                local.get 3
                                local.get 5
                                i32.store
                              end
                              local.get 5
                              i32.const 0
                              i32.store
                              block  ;; label = @14
                                local.get 3
                                i32.load offset=108
                                i32.const 1
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 5
                                local.get 7
                                i32.store offset=4
                                local.get 3
                                i32.load offset=108
                                i32.const 2
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 11
                                local.get 5
                                i32.const 8
                                i32.add
                                call $fn_1351
                                local.get 3
                                br 1 (;@13;)
                              end
                              unreachable
                            end
                            local.tee 5
                            local.get 11
                            call $fn_3811
                            block  ;; label = @13
                              local.get 5
                              i32.load offset=108
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 5
                              i32.load
                              local.tee 8
                              local.get 5
                              i32.const 4
                              i32.add
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 8
                              call $free_if_nonzero_208
                            end
                            local.get 3
                            i32.const 112
                            i32.add
                            global.set 0
                            local.tee 8
                            i64.load offset=128
                            i64.const 0
                            i64.ne
                            br_if 1 (;@11;)
                            local.get 2
                            i32.const 1440
                            i32.add
                            local.get 11
                            call $fn_718
                            local.get 2
                            i64.const 0
                            i64.store offset=1424
                            local.get 2
                            v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                            v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                            local.get 47
                            local.get 49
                            f32.div
                            local.tee 47
                            f32x4.splat
                            local.tee 74
                            local.get 2
                            v128.load64_zero offset=1448
                            f32x4.mul
                            local.get 74
                            local.get 2
                            v128.load64_zero offset=1440
                            f32x4.mul
                            local.tee 70
                            f32x4.floor
                            local.tee 71
                            f32x4.sub
                            f32x4.ceil
                            f32x4.pmin
                            f32x4.pmax
                            i32x4.trunc_sat_f32x4_s
                            v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                            v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                            local.get 70
                            local.get 71
                            f32x4.sub
                            f32x4.floor
                            f32x4.pmin
                            f32x4.pmax
                            i32x4.trunc_sat_f32x4_s
                            i32x4.sub
                            v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                            i32x4.add
                            local.tee 70
                            v128.store32_lane offset=1436 1
                            local.get 2
                            local.get 70
                            v128.store32_lane offset=1432 0
                            local.get 2
                            i64.const 69784829952
                            i64.store offset=1360
                            local.get 2
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=1344
                            local.get 2
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=1328
                            local.get 2
                            i32.const 1328
                            i32.add
                            local.tee 3
                            local.get 47
                            local.get 47
                            call $fn_462
                            local.get 3
                            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                            local.get 71
                            f32x4.sub
                            local.tee 75
                            f32x4.extract_lane 0
                            local.get 75
                            f32x4.extract_lane 1
                            call $fn_397
                            local.get 2
                            i64.const 4398046511104
                            i64.store offset=288
                            i32.const 0
                            local.set 3
                            local.get 70
                            v128.const i32x4 0x7ffffffb 0x7ffffffb 0x7ffffffb 0x7ffffffb
                            i32x4.min_s
                            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                            i32x4.add
                            local.tee 71
                            i32x4.extract_lane 1
                            local.tee 15
                            local.get 71
                            i32x4.extract_lane 0
                            local.tee 13
                            i32.mul
                            local.tee 5
                            i32.const 1025
                            i32.ge_u
                            if  ;; label = @13
                              local.get 5
                              i32.const 2
                              call $fn_313
                              local.set 3
                              local.get 2
                              local.get 5
                              i32.store offset=292
                              local.get 2
                              local.get 3
                              i32.store offset=288
                            end
                            local.get 2
                            i32.const 280
                            i32.add
                            local.tee 5
                            local.get 11
                            local.get 12
                            i32.const 72
                            i32.add
                            call $fn_263
                            i32.const 1
                            i32.eq
                            local.get 12
                            i32.load offset=88
                            i32.eqz
                            i32.and
                            call $fn_584
                            local.get 3
                            local.get 28
                            local.get 3
                            select
                            local.set 41
                            i32.const 0
                            local.set 3
                            f64.const 0x0p+0 (;=0;)
                            local.set 61
                            f64.const 0x0p+0 (;=0;)
                            local.set 62
                            i32.const 0
                            local.set 21
                            i32.const 0
                            local.set 20
                            i32.const 0
                            local.set 24
                            i32.const 0
                            local.set 25
                            i32.const 0
                            local.set 30
                            f64.const 0x0p+0 (;=0;)
                            local.set 64
                            global.get 0
                            i32.const 3712
                            i32.sub
                            local.tee 6
                            global.set 0
                            local.get 6
                            i32.const 3696
                            i32.add
                            local.get 2
                            i32.const 1328
                            i32.add
                            local.tee 4
                            i64.load offset=32 align=4
                            i64.store
                            local.get 6
                            i32.const 3680
                            i32.add
                            local.get 4
                            v128.load offset=16 align=4
                            v128.store align=8
                            local.get 6
                            local.get 4
                            v128.load align=4
                            v128.store offset=3664 align=8
                            local.get 6
                            i32.const 3664
                            i32.add
                            local.tee 4
                            f32.const 0x1p+2 (;=4;)
                            f32.const 0x1p+2 (;=4;)
                            call $fn_397
                            block  ;; label = @13
                              local.get 5
                              i32.load8_u offset=4
                              i32.const 253
                              i32.and
                              local.tee 42
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 6
                              i32.const 3656
                              i32.add
                              local.get 5
                              local.get 4
                              call $fn_652
                              local.get 6
                              i64.const 4398046511104
                              i64.store offset=2624
                              local.get 13
                              local.get 15
                              i32.mul
                              local.tee 9
                              i32.const 3
                              i32.shl
                              local.tee 5
                              i32.const 1025
                              i32.ge_u
                              if  ;; label = @14
                                local.get 5
                                i32.const 2
                                call $fn_313
                                local.set 21
                                local.get 6
                                local.get 5
                                i32.store offset=2628
                                local.get 6
                                local.get 21
                                i32.store offset=2624
                              end
                              local.get 21
                              local.get 6
                              i32.const 2632
                              i32.add
                              local.get 21
                              select
                              local.set 11
                              block  ;; label = @14
                                local.get 9
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 11
                                local.set 5
                                local.get 9
                                i32.const 8
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 9
                                  i32.const 2147483640
                                  i32.and
                                  local.set 3
                                  i32.const 0
                                  local.set 4
                                  loop  ;; label = @16
                                    local.get 5
                                    i64.const 1098907648
                                    i64.store offset=56 align=4
                                    local.get 5
                                    i64.const 1098907648
                                    i64.store offset=48 align=4
                                    local.get 5
                                    i64.const 1098907648
                                    i64.store offset=40 align=4
                                    local.get 5
                                    i64.const 1098907648
                                    i64.store offset=32 align=4
                                    local.get 5
                                    i64.const 1098907648
                                    i64.store offset=24 align=4
                                    local.get 5
                                    i64.const 1098907648
                                    i64.store offset=16 align=4
                                    local.get 5
                                    i64.const 1098907648
                                    i64.store offset=8 align=4
                                    local.get 5
                                    i64.const 1098907648
                                    i64.store align=4
                                    local.get 5
                                    i32.const -64
                                    i32.sub
                                    local.set 5
                                    local.get 4
                                    i32.const 8
                                    i32.add
                                    local.tee 4
                                    local.get 3
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 9
                                i32.const 7
                                i32.and
                                local.tee 9
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 4
                                loop  ;; label = @15
                                  local.get 5
                                  i64.const 1098907648
                                  i64.store align=4
                                  local.get 5
                                  i32.const 8
                                  i32.add
                                  local.set 5
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  local.tee 4
                                  local.get 9
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 6
                              i32.const 2584
                              i32.add
                              local.get 6
                              i32.const 3656
                              i32.add
                              call $fn_5670
                              local.set 7
                              local.get 6
                              i64.const 128849018880
                              i64.store offset=2572 align=4
                              local.get 7
                              i32.const 20
                              i32.add
                              local.set 9
                              local.get 6
                              local.get 6
                              i32.const 168
                              i32.add
                              i32.store offset=2568
                              local.get 6
                              i32.const 28
                              i32.add
                              local.set 22
                              local.get 6
                              i32.const 144
                              i32.add
                              local.set 26
                              local.get 6
                              i32.const 2568
                              i32.add
                              local.set 10
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 7
                                  i32.load8_u offset=36
                                  local.set 4
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 7
                                                  i32.load
                                                  local.tee 5
                                                  local.get 7
                                                  i32.load offset=4
                                                  local.tee 14
                                                  i32.ne
                                                  if  ;; label = @24
                                                    local.get 4
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 1 (;@23;)
                                                    local.get 5
                                                    i32.load8_u
                                                    local.set 4
                                                    local.get 5
                                                    i32.const 1
                                                    i32.add
                                                    local.set 5
                                                    local.get 4
                                                    br_table 6 (;@18;) 3 (;@21;) 3 (;@21;) 3 (;@21;) 3 (;@21;) 5 (;@19;) 3 (;@21;)
                                                  end
                                                  local.get 4
                                                  i32.const 1
                                                  i32.and
                                                  i32.eqz
                                                  br_if 1 (;@22;)
                                                  local.get 7
                                                  local.get 7
                                                  i32.load offset=8
                                                  i32.const 8
                                                  i32.sub
                                                  i64.load align=4
                                                  i64.store offset=20 align=4
                                                  local.get 7
                                                  local.get 7
                                                  i32.load offset=12
                                                  i64.load align=4
                                                  i64.store offset=28 align=4
                                                  br 6 (;@17;)
                                                end
                                                local.get 7
                                                i32.load offset=8
                                                local.set 3
                                                loop  ;; label = @23
                                                  local.get 5
                                                  i32.load8_u
                                                  local.set 4
                                                  local.get 5
                                                  i32.const 1
                                                  i32.add
                                                  local.set 5
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 4
                                                      br_table 0 (;@25;) 5 (;@20;) 5 (;@20;) 5 (;@20;) 5 (;@20;) 1 (;@24;) 5 (;@20;)
                                                    end
                                                    local.get 7
                                                    i32.const 1
                                                    i32.store8 offset=37
                                                    local.get 7
                                                    local.get 3
                                                    i32.store offset=12
                                                    local.get 7
                                                    local.get 3
                                                    i32.const 8
                                                    i32.add
                                                    local.tee 3
                                                    i32.store offset=8
                                                  end
                                                  local.get 5
                                                  local.get 14
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                end
                                                local.get 7
                                                local.get 14
                                                i32.store
                                              end
                                              local.get 6
                                              i32.load offset=2572
                                              local.tee 43
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 6
                                                i32.load offset=2568
                                                local.set 44
                                                loop  ;; label = @23
                                                  local.get 44
                                                  local.get 30
                                                  i32.const 160
                                                  i32.mul
                                                  i32.add
                                                  local.tee 10
                                                  v128.load64_zero offset=144 align=4
                                                  local.tee 72
                                                  f32x4.extract_lane 1
                                                  local.tee 49
                                                  f32.const -0x1p+2 (;=-4;)
                                                  f32.add
                                                  i32.trunc_sat_f32_s
                                                  local.tee 5
                                                  i32.const 0
                                                  local.get 5
                                                  i32.const 0
                                                  i32.gt_s
                                                  select
                                                  local.tee 22
                                                  local.get 15
                                                  v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                                                  local.get 10
                                                  v128.load64_zero offset=152 align=4
                                                  local.tee 73
                                                  v128.const i32x4 0x40800000 0x40800000 0x40800000 0x40800000
                                                  f32x4.add
                                                  f32x4.ceil
                                                  f32x4.pmin
                                                  local.tee 71
                                                  f32x4.extract_lane 1
                                                  i32.trunc_sat_f32_s
                                                  i32.const -2147483520
                                                  local.get 71
                                                  v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                                                  f32x4.gt
                                                  local.tee 76
                                                  i64x2.extend_low_i32x4_s
                                                  i32x4.extract_lane 2
                                                  i32.const 1
                                                  i32.and
                                                  select
                                                  local.tee 5
                                                  local.get 5
                                                  local.get 15
                                                  i32.gt_s
                                                  select
                                                  local.tee 45
                                                  i32.lt_s
                                                  if  ;; label = @24
                                                    v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                                                    v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                                                    local.get 73
                                                    f32x4.ceil
                                                    f32x4.pmin
                                                    f32x4.pmax
                                                    i32x4.trunc_sat_f32x4_s
                                                    i64x2.extend_low_i32x4_s
                                                    local.set 77
                                                    v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                                                    v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                                                    local.get 72
                                                    f32x4.floor
                                                    f32x4.pmin
                                                    f32x4.pmax
                                                    i32x4.trunc_sat_f32x4_s
                                                    i64x2.extend_low_i32x4_s
                                                    local.set 78
                                                    local.get 73
                                                    f32x4.extract_lane 1
                                                    local.set 51
                                                    local.get 13
                                                    local.get 71
                                                    f32x4.extract_lane 0
                                                    i32.trunc_sat_f32_s
                                                    i32.const -2147483520
                                                    local.get 76
                                                    i32x4.extract_lane 0
                                                    i32.const 1
                                                    i32.and
                                                    select
                                                    local.tee 5
                                                    local.get 5
                                                    local.get 13
                                                    i32.gt_s
                                                    select
                                                    local.tee 36
                                                    f32.convert_i32_s
                                                    f64.promote_f32
                                                    local.set 65
                                                    local.get 72
                                                    f32x4.extract_lane 0
                                                    f32.const -0x1p+2 (;=-4;)
                                                    f32.add
                                                    i32.trunc_sat_f32_s
                                                    local.tee 5
                                                    i32.const 0
                                                    local.get 5
                                                    i32.const 0
                                                    i32.gt_s
                                                    select
                                                    local.tee 9
                                                    f32.convert_i32_u
                                                    f64.promote_f32
                                                    local.set 66
                                                    loop  ;; label = @25
                                                      local.get 22
                                                      f32.convert_i32_u
                                                      f32.const 0x1p-1 (;=0.5;)
                                                      f32.add
                                                      local.tee 47
                                                      f64.promote_f32
                                                      local.set 63
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          local.get 49
                                                          local.get 51
                                                          f32.lt
                                                          local.tee 37
                                                          if  ;; label = @28
                                                            local.get 47
                                                            local.get 49
                                                            f32.ge
                                                            i32.eqz
                                                            br_if 2 (;@26;)
                                                            local.get 47
                                                            local.get 51
                                                            f32.lt
                                                            br_if 1 (;@27;)
                                                            br 2 (;@26;)
                                                          end
                                                          local.get 47
                                                          local.get 49
                                                          f32.lt
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                          local.get 47
                                                          local.get 51
                                                          f32.ge
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                        end
                                                        local.get 10
                                                        i32.load
                                                        i32.const 1
                                                        i32.ne
                                                        br_if 0 (;@26;)
                                                        f64.const 0x1p+0 (;=1;)
                                                        local.get 10
                                                        f64.load offset=48
                                                        local.get 10
                                                        f64.load offset=32
                                                        f64.sub
                                                        f64.copysign
                                                        i32.trunc_sat_f64_s
                                                        local.set 20
                                                        local.get 10
                                                        f64.load offset=80
                                                        local.tee 56
                                                        local.get 10
                                                        f64.load offset=64
                                                        local.tee 59
                                                        local.get 66
                                                        f64.mul
                                                        local.get 10
                                                        f64.load offset=72
                                                        local.get 63
                                                        f64.mul
                                                        local.tee 60
                                                        f64.add
                                                        f64.add
                                                        local.tee 58
                                                        local.get 56
                                                        local.get 59
                                                        local.get 65
                                                        f64.mul
                                                        local.get 60
                                                        f64.add
                                                        f64.add
                                                        local.tee 56
                                                        f64.sub
                                                        f64.abs
                                                        local.get 10
                                                        f64.load offset=128
                                                        local.get 56
                                                        local.get 56
                                                        f64.const 0x1p+2 (;=4;)
                                                        f64.mul
                                                        f64.mul
                                                        f64.const 0x1p+0 (;=1;)
                                                        f64.add
                                                        f64.sqrt
                                                        f64.div
                                                        f64.le
                                                        if  ;; label = @27
                                                          local.get 58
                                                          local.get 58
                                                          f64.mul
                                                          local.set 64
                                                          i32.const 0
                                                          local.set 24
                                                          i32.const 1
                                                          local.set 25
                                                          br 1 (;@26;)
                                                        end
                                                        local.get 10
                                                        f64.load offset=104
                                                        local.tee 59
                                                        local.get 10
                                                        f64.load offset=96
                                                        local.get 63
                                                        f64.mul
                                                        local.tee 60
                                                        local.get 10
                                                        f64.load offset=88
                                                        local.tee 57
                                                        local.get 65
                                                        f64.mul
                                                        f64.add
                                                        f64.add
                                                        local.get 59
                                                        local.get 60
                                                        local.get 57
                                                        local.get 66
                                                        f64.mul
                                                        f64.add
                                                        f64.add
                                                        local.tee 59
                                                        f64.sub
                                                        local.get 56
                                                        local.get 58
                                                        f64.sub
                                                        local.tee 60
                                                        f64.div
                                                        local.tee 56
                                                        local.get 56
                                                        f64.mul
                                                        local.tee 57
                                                        local.get 59
                                                        local.get 58
                                                        local.get 56
                                                        f64.mul
                                                        f64.sub
                                                        f64.const 0x1p+2 (;=4;)
                                                        f64.mul
                                                        f64.add
                                                        local.set 58
                                                        block  ;; label = @27
                                                          f64.const 0x1p+0 (;=1;)
                                                          local.get 60
                                                          f64.copysign
                                                          i32.trunc_sat_f64_s
                                                          local.tee 24
                                                          i32.const 1
                                                          i32.ne
                                                          br_if 0 (;@27;)
                                                          local.get 10
                                                          f32.load offset=8
                                                          local.get 47
                                                          f32.eq
                                                          local.get 10
                                                          f32.load offset=24
                                                          local.get 47
                                                          f32.eq
                                                          i32.or
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 58
                                                          f64.abs
                                                          local.get 10
                                                          f64.load offset=136
                                                          f64.const 0x1p+2 (;=4;)
                                                          f64.mul
                                                          local.get 57
                                                          f64.const 0x1p+0 (;=1;)
                                                          f64.add
                                                          f64.div
                                                          f64.le
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          i32.const 1
                                                          local.set 24
                                                          i32.const 2
                                                          local.set 25
                                                          local.get 56
                                                          f64.const 0x1p-1 (;=0.5;)
                                                          f64.mul
                                                          local.tee 61
                                                          local.set 62
                                                          br 1 (;@26;)
                                                        end
                                                        i32.const 0
                                                        local.set 25
                                                        local.get 58
                                                        f64.const 0x0p+0 (;=0;)
                                                        f64.le
                                                        br_if 0 (;@26;)
                                                        local.get 56
                                                        local.get 58
                                                        f64.sqrt
                                                        local.tee 58
                                                        f64.sub
                                                        f64.const 0x1p-1 (;=0.5;)
                                                        f64.mul
                                                        local.set 62
                                                        local.get 56
                                                        local.get 58
                                                        f64.add
                                                        f64.const 0x1p-1 (;=0.5;)
                                                        f64.mul
                                                        local.set 61
                                                        i32.const 3
                                                        local.set 25
                                                      end
                                                      local.get 9
                                                      local.get 36
                                                      i32.lt_s
                                                      if  ;; label = @26
                                                        local.get 47
                                                        local.get 51
                                                        f32.lt
                                                        local.get 47
                                                        local.get 49
                                                        f32.ge
                                                        i32.and
                                                        local.set 38
                                                        local.get 47
                                                        local.get 49
                                                        f32.lt
                                                        local.get 47
                                                        local.get 51
                                                        f32.ge
                                                        i32.and
                                                        local.set 39
                                                        local.get 11
                                                        local.get 13
                                                        local.get 22
                                                        i32.mul
                                                        i32.const 3
                                                        i32.shl
                                                        i32.add
                                                        local.set 46
                                                        local.get 62
                                                        local.get 62
                                                        f64.const 0x1p+2 (;=4;)
                                                        f64.mul
                                                        f64.mul
                                                        f64.const 0x1p+0 (;=1;)
                                                        f64.add
                                                        f64.sqrt
                                                        local.set 67
                                                        local.get 61
                                                        local.get 61
                                                        f64.const 0x1p+2 (;=4;)
                                                        f64.mul
                                                        f64.mul
                                                        f64.const 0x1p+0 (;=1;)
                                                        f64.add
                                                        f64.sqrt
                                                        local.set 68
                                                        local.get 20
                                                        f64.convert_i32_s
                                                        local.set 69
                                                        i32.const 2
                                                        local.set 5
                                                        local.get 9
                                                        local.set 4
                                                        loop  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block (result i64)  ;; label = @30
                                                                i64.const 1
                                                                local.get 46
                                                                local.get 4
                                                                i32.const 3
                                                                i32.shl
                                                                i32.add
                                                                local.tee 26
                                                                f32.load
                                                                local.tee 53
                                                                f32.const 0x1.2p+1 (;=2.25;)
                                                                f32.lt
                                                                br_if 0 (;@30;)
                                                                drop
                                                                i64.const 2
                                                                local.get 53
                                                                f32.const 0x1.9p+2 (;=6.25;)
                                                                f32.lt
                                                                br_if 0 (;@30;)
                                                                drop
                                                                local.get 53
                                                                f32.const 0x1.88p+3 (;=12.25;)
                                                                f32.lt
                                                                i32.eqz
                                                                br_if 1 (;@29;)
                                                                i64.const 3
                                                              end
                                                              local.set 79
                                                              local.get 4
                                                              i32x4.splat
                                                              local.get 22
                                                              i32x4.replace_lane 1
                                                              local.get 71
                                                              i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
                                                              local.tee 71
                                                              local.get 79
                                                              i64x2.splat
                                                              local.tee 72
                                                              local.get 77
                                                              i64x2.add
                                                              local.tee 73
                                                              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
                                                              local.get 73
                                                              v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
                                                              i64x2.lt_s
                                                              v128.bitselect
                                                              local.get 78
                                                              local.get 72
                                                              i64x2.sub
                                                              local.tee 72
                                                              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
                                                              local.get 72
                                                              v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
                                                              i64x2.gt_s
                                                              v128.bitselect
                                                              i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                                                              local.tee 72
                                                              i32x4.lt_s
                                                              local.get 71
                                                              local.get 72
                                                              i32x4.ge_s
                                                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                                                              i32x4.all_true
                                                              i32.eqz
                                                              br_if 1 (;@28;)
                                                            end
                                                            local.get 10
                                                            f64.load offset=104
                                                            local.get 10
                                                            f64.load offset=88
                                                            local.get 4
                                                            f32.convert_i32_u
                                                            f32.const 0x1p-1 (;=0.5;)
                                                            f32.add
                                                            f64.promote_f32
                                                            local.tee 56
                                                            f64.mul
                                                            local.get 10
                                                            f64.load offset=96
                                                            local.get 63
                                                            f64.mul
                                                            f64.add
                                                            f64.add
                                                            local.set 60
                                                            local.get 10
                                                            f64.load offset=80
                                                            local.get 10
                                                            f64.load offset=64
                                                            local.get 56
                                                            f64.mul
                                                            local.get 10
                                                            f64.load offset=72
                                                            local.get 63
                                                            f64.mul
                                                            f64.add
                                                            f64.add
                                                            local.set 59
                                                            local.get 10
                                                            f64.load offset=48
                                                            local.set 56
                                                            local.get 10
                                                            f64.load offset=32
                                                            local.set 58
                                                            block  ;; label = @29
                                                              block (result f64)  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 10
                                                                  i32.load
                                                                  i32.eqz
                                                                  if  ;; label = @32
                                                                    block  ;; label = @33
                                                                      local.get 56
                                                                      local.get 58
                                                                      f64.gt
                                                                      if  ;; label = @34
                                                                        local.get 58
                                                                        local.get 59
                                                                        f64.le
                                                                        i32.eqz
                                                                        br_if 3 (;@31;)
                                                                        local.get 56
                                                                        local.get 59
                                                                        f64.ge
                                                                        br_if 1 (;@33;)
                                                                        br 3 (;@31;)
                                                                      end
                                                                      local.get 58
                                                                      local.get 59
                                                                      f64.ge
                                                                      i32.eqz
                                                                      br_if 2 (;@31;)
                                                                      local.get 56
                                                                      local.get 59
                                                                      f64.le
                                                                      i32.eqz
                                                                      br_if 2 (;@31;)
                                                                    end
                                                                    local.get 60
                                                                    local.get 60
                                                                    f64.mul
                                                                    br 2 (;@30;)
                                                                  end
                                                                  block  ;; label = @32
                                                                    local.get 59
                                                                    f32.demote_f64
                                                                    f32.const -0x1p-1 (;=-0.5;)
                                                                    f32.mul
                                                                    local.tee 48
                                                                    local.get 48
                                                                    f32.mul
                                                                    f32.const 0x1p-2 (;=0.25;)
                                                                    f32.mul
                                                                    local.tee 50
                                                                    f32.const 0x1p-1 (;=0.5;)
                                                                    local.get 60
                                                                    f32.demote_f64
                                                                    f32.sub
                                                                    local.tee 52
                                                                    local.get 52
                                                                    local.get 52
                                                                    f32.mul
                                                                    f32.mul
                                                                    local.tee 54
                                                                    f32.const 0x1.2f684cp-5 (;=0.037037;)
                                                                    f32.mul
                                                                    f32.add
                                                                    local.tee 55
                                                                    f32.const 0x0p+0 (;=0;)
                                                                    f32.ge
                                                                    if  ;; label = @33
                                                                      local.get 48
                                                                      f32.const -0x1p-1 (;=-0.5;)
                                                                      f32.mul
                                                                      local.tee 48
                                                                      local.get 55
                                                                      f32.sqrt
                                                                      local.tee 50
                                                                      f32.add
                                                                      call $fn_877
                                                                      local.get 48
                                                                      local.get 50
                                                                      f32.sub
                                                                      call $fn_877
                                                                      f32.add
                                                                      local.set 48
                                                                      br 1 (;@32;)
                                                                    end
                                                                    local.get 50
                                                                    f32.const -0x1.bp+4 (;=-27;)
                                                                    local.get 54
                                                                    f32.div
                                                                    f32.mul
                                                                    f32.sqrt
                                                                    local.tee 50
                                                                    f32.neg
                                                                    local.get 50
                                                                    local.get 48
                                                                    f32.const 0x0p+0 (;=0;)
                                                                    f32.gt
                                                                    select
                                                                    call $fn_2155
                                                                    f32.const 0x1.555556p-2 (;=0.333333;)
                                                                    f32.mul
                                                                    local.set 50
                                                                    local.get 52
                                                                    f32.const -0x1.555556p-2 (;=-0.333333;)
                                                                    f32.mul
                                                                    f32.sqrt
                                                                    local.tee 48
                                                                    local.get 48
                                                                    f32.add
                                                                    local.set 52
                                                                    local.get 59
                                                                    f64.const 0x0p+0 (;=0;)
                                                                    f64.gt
                                                                    if  ;; label = @33
                                                                      local.get 52
                                                                      local.get 50
                                                                      call $cos_f32_551
                                                                      f32.mul
                                                                      local.tee 48
                                                                      f64.promote_f32
                                                                      local.set 57
                                                                      block  ;; label = @34
                                                                        local.get 56
                                                                        local.get 58
                                                                        f64.gt
                                                                        if  ;; label = @35
                                                                          local.get 57
                                                                          local.get 58
                                                                          f64.ge
                                                                          i32.eqz
                                                                          br_if 1 (;@34;)
                                                                          local.get 56
                                                                          local.get 57
                                                                          f64.ge
                                                                          i32.eqz
                                                                          br_if 1 (;@34;)
                                                                          br 3 (;@32;)
                                                                        end
                                                                        local.get 56
                                                                        local.get 57
                                                                        f64.le
                                                                        i32.eqz
                                                                        br_if 0 (;@34;)
                                                                        local.get 57
                                                                        local.get 58
                                                                        f64.le
                                                                        br_if 2 (;@32;)
                                                                      end
                                                                      local.get 52
                                                                      local.get 50
                                                                      f32.const 0x1.0c1524p+1 (;=2.0944;)
                                                                      f32.add
                                                                      call $cos_f32_551
                                                                      f32.mul
                                                                      local.set 48
                                                                      br 1 (;@32;)
                                                                    end
                                                                    local.get 52
                                                                    local.get 50
                                                                    f32.const 0x1.0c1524p+1 (;=2.0944;)
                                                                    f32.add
                                                                    call $cos_f32_551
                                                                    f32.mul
                                                                    local.tee 48
                                                                    f64.promote_f32
                                                                    local.set 57
                                                                    block  ;; label = @33
                                                                      local.get 56
                                                                      local.get 58
                                                                      f64.gt
                                                                      if  ;; label = @34
                                                                        local.get 57
                                                                        local.get 58
                                                                        f64.ge
                                                                        i32.eqz
                                                                        br_if 1 (;@33;)
                                                                        local.get 56
                                                                        local.get 57
                                                                        f64.ge
                                                                        i32.eqz
                                                                        br_if 1 (;@33;)
                                                                        br 2 (;@32;)
                                                                      end
                                                                      local.get 56
                                                                      local.get 57
                                                                      f64.le
                                                                      i32.eqz
                                                                      br_if 0 (;@33;)
                                                                      local.get 57
                                                                      local.get 58
                                                                      f64.le
                                                                      br_if 1 (;@32;)
                                                                    end
                                                                    local.get 52
                                                                    local.get 50
                                                                    call $cos_f32_551
                                                                    f32.mul
                                                                    local.set 48
                                                                  end
                                                                  local.get 48
                                                                  f64.promote_f32
                                                                  local.set 57
                                                                  block (result f32)  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        local.get 56
                                                                        local.get 58
                                                                        f64.gt
                                                                        local.tee 40
                                                                        if  ;; label = @35
                                                                          local.get 57
                                                                          local.get 58
                                                                          f64.ge
                                                                          i32.eqz
                                                                          br_if 2 (;@33;)
                                                                          local.get 56
                                                                          local.get 57
                                                                          f64.ge
                                                                          br_if 1 (;@34;)
                                                                          br 2 (;@33;)
                                                                        end
                                                                        local.get 56
                                                                        local.get 57
                                                                        f64.le
                                                                        i32.eqz
                                                                        br_if 1 (;@33;)
                                                                        local.get 57
                                                                        local.get 58
                                                                        f64.le
                                                                        i32.eqz
                                                                        br_if 1 (;@33;)
                                                                      end
                                                                      local.get 59
                                                                      local.get 57
                                                                      f64.sub
                                                                      local.tee 57
                                                                      local.get 57
                                                                      f64.mul
                                                                      local.get 60
                                                                      local.get 48
                                                                      local.get 48
                                                                      f32.mul
                                                                      f64.promote_f32
                                                                      f64.sub
                                                                      local.tee 57
                                                                      local.get 57
                                                                      f64.mul
                                                                      f64.add
                                                                      f32.demote_f64
                                                                      br 1 (;@32;)
                                                                    end
                                                                    local.get 59
                                                                    local.get 58
                                                                    f64.sub
                                                                    local.tee 57
                                                                    local.get 57
                                                                    f64.mul
                                                                    local.get 60
                                                                    local.get 10
                                                                    f64.load offset=40
                                                                    f64.sub
                                                                    local.tee 57
                                                                    local.get 57
                                                                    f64.mul
                                                                    f64.add
                                                                    f32.demote_f64
                                                                    local.tee 48
                                                                    local.get 59
                                                                    local.get 56
                                                                    f64.sub
                                                                    local.tee 57
                                                                    local.get 57
                                                                    f64.mul
                                                                    local.get 60
                                                                    local.get 10
                                                                    f64.load offset=56
                                                                    f64.sub
                                                                    local.tee 57
                                                                    local.get 57
                                                                    f64.mul
                                                                    f64.add
                                                                    f32.demote_f64
                                                                    local.tee 50
                                                                    local.get 48
                                                                    local.get 50
                                                                    f32.lt
                                                                    select
                                                                  end
                                                                  local.set 48
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      local.get 37
                                                                      if  ;; label = @34
                                                                        local.get 38
                                                                        br_if 1 (;@33;)
                                                                        i32.const 2
                                                                        local.set 3
                                                                        br 2 (;@32;)
                                                                      end
                                                                      local.get 39
                                                                      br_if 0 (;@33;)
                                                                      i32.const 2
                                                                      local.set 3
                                                                      br 1 (;@32;)
                                                                    end
                                                                    i32.const 2
                                                                    local.set 3
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    local.get 25
                                                                                    i32.const 1
                                                                                    i32.sub
                                                                                    br_table 0 (;@40;) 2 (;@38;) 1 (;@39;) 8 (;@32;)
                                                                                  end
                                                                                  f64.const 0x1p+0 (;=1;)
                                                                                  local.get 60
                                                                                  local.get 64
                                                                                  f64.sub
                                                                                  f64.copysign
                                                                                  local.get 69
                                                                                  f64.mul
                                                                                  i32.trunc_sat_f64_s
                                                                                  local.set 3
                                                                                  br 7 (;@32;)
                                                                                end
                                                                                i32.const 1
                                                                                local.set 7
                                                                                local.get 24
                                                                                i32.const 1
                                                                                i32.ne
                                                                                br_if 3 (;@35;)
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    local.get 20
                                                                                    i32.const 1
                                                                                    i32.add
                                                                                    br_table 0 (;@40;) 5 (;@35;) 1 (;@39;) 5 (;@35;)
                                                                                  end
                                                                                  block (result i32)  ;; label = @40
                                                                                    local.get 47
                                                                                    local.get 10
                                                                                    f32.load offset=8
                                                                                    f32.ge
                                                                                    if  ;; label = @41
                                                                                      i32.const 0
                                                                                      local.get 58
                                                                                      local.get 61
                                                                                      f64.sub
                                                                                      f64.abs
                                                                                      local.get 10
                                                                                      f64.load offset=128
                                                                                      local.get 68
                                                                                      f64.div
                                                                                      f64.le
                                                                                      br_if 1 (;@40;)
                                                                                      drop
                                                                                    end
                                                                                    i32.const 1
                                                                                  end
                                                                                  local.set 14
                                                                                  local.get 10
                                                                                  f32.load offset=24
                                                                                  local.get 47
                                                                                  f32.le
                                                                                  i32.eqz
                                                                                  br_if 2 (;@37;)
                                                                                  local.get 56
                                                                                  local.get 62
                                                                                  f64.sub
                                                                                  f64.abs
                                                                                  local.get 10
                                                                                  f64.load offset=128
                                                                                  local.get 67
                                                                                  f64.div
                                                                                  f64.le
                                                                                  i32.eqz
                                                                                  br_if 2 (;@37;)
                                                                                  i32.const 0
                                                                                  local.set 7
                                                                                  br 3 (;@36;)
                                                                                end
                                                                                block (result i32)  ;; label = @39
                                                                                  local.get 47
                                                                                  local.get 10
                                                                                  f32.load offset=24
                                                                                  f32.ge
                                                                                  if  ;; label = @40
                                                                                    i32.const 0
                                                                                    local.get 56
                                                                                    local.get 61
                                                                                    f64.sub
                                                                                    f64.abs
                                                                                    local.get 10
                                                                                    f64.load offset=128
                                                                                    local.get 68
                                                                                    f64.div
                                                                                    f64.le
                                                                                    br_if 1 (;@39;)
                                                                                    drop
                                                                                  end
                                                                                  i32.const 1
                                                                                end
                                                                                local.set 14
                                                                                local.get 10
                                                                                f32.load offset=8
                                                                                local.get 47
                                                                                f32.le
                                                                                i32.eqz
                                                                                br_if 2 (;@36;)
                                                                                local.get 58
                                                                                local.get 62
                                                                                f64.sub
                                                                                f64.abs
                                                                                local.get 10
                                                                                f64.load offset=128
                                                                                local.get 67
                                                                                f64.div
                                                                                f64.le
                                                                                i32.eqz
                                                                                br_if 2 (;@36;)
                                                                                i32.const 0
                                                                                local.set 7
                                                                                local.get 14
                                                                                i32.eqz
                                                                                br_if 6 (;@32;)
                                                                                br 3 (;@35;)
                                                                              end
                                                                              local.get 24
                                                                              i32.const 1
                                                                              i32.ne
                                                                              br_if 5 (;@32;)
                                                                              f64.const 0x1p+0 (;=1;)
                                                                              local.get 61
                                                                              local.get 59
                                                                              f64.sub
                                                                              f64.copysign
                                                                              i32.trunc_sat_f64_s
                                                                              local.set 7
                                                                              local.get 47
                                                                              local.get 10
                                                                              f32.load offset=8
                                                                              f32.eq
                                                                              if  ;; label = @38
                                                                                local.get 7
                                                                                local.set 3
                                                                                br 6 (;@32;)
                                                                              end
                                                                              local.get 10
                                                                              f32.load offset=24
                                                                              local.get 47
                                                                              f32.ne
                                                                              br_if 5 (;@32;)
                                                                              i32.const 0
                                                                              local.get 7
                                                                              i32.sub
                                                                              local.set 3
                                                                              br 5 (;@32;)
                                                                            end
                                                                            local.get 14
                                                                            br_if 1 (;@35;)
                                                                            br 3 (;@33;)
                                                                          end
                                                                          local.get 14
                                                                          i32.eqz
                                                                          br_if 1 (;@34;)
                                                                        end
                                                                        local.get 10
                                                                        f64.load offset=128
                                                                        local.tee 57
                                                                        local.get 56
                                                                        local.get 56
                                                                        f64.const 0x1p+2 (;=4;)
                                                                        f64.mul
                                                                        f64.mul
                                                                        f64.const 0x1p+0 (;=1;)
                                                                        f64.add
                                                                        f64.sqrt
                                                                        f64.div
                                                                        local.set 60
                                                                        local.get 57
                                                                        local.get 58
                                                                        local.get 58
                                                                        f64.const 0x1p+2 (;=4;)
                                                                        f64.mul
                                                                        f64.mul
                                                                        f64.const 0x1p+0 (;=1;)
                                                                        f64.add
                                                                        f64.sqrt
                                                                        f64.div
                                                                        local.set 57
                                                                        block  ;; label = @35
                                                                          local.get 40
                                                                          if  ;; label = @36
                                                                            local.get 61
                                                                            local.get 58
                                                                            local.get 57
                                                                            f64.sub
                                                                            f64.ge
                                                                            i32.eqz
                                                                            br_if 2 (;@34;)
                                                                            local.get 61
                                                                            local.get 56
                                                                            local.get 60
                                                                            f64.add
                                                                            f64.le
                                                                            i32.eqz
                                                                            br_if 2 (;@34;)
                                                                            br 1 (;@35;)
                                                                          end
                                                                          local.get 61
                                                                          local.get 56
                                                                          local.get 60
                                                                          f64.sub
                                                                          f64.ge
                                                                          i32.eqz
                                                                          br_if 1 (;@34;)
                                                                          local.get 61
                                                                          local.get 58
                                                                          local.get 57
                                                                          f64.add
                                                                          f64.le
                                                                          i32.eqz
                                                                          br_if 1 (;@34;)
                                                                        end
                                                                        local.get 20
                                                                        f64.const 0x1p+0 (;=1;)
                                                                        local.get 61
                                                                        local.get 59
                                                                        f64.sub
                                                                        f64.copysign
                                                                        i32.trunc_sat_f64_s
                                                                        i32.mul
                                                                        local.set 3
                                                                        local.get 7
                                                                        i32.eqz
                                                                        br_if 2 (;@32;)
                                                                        br 1 (;@33;)
                                                                      end
                                                                      local.get 7
                                                                      i32.eqz
                                                                      br_if 1 (;@32;)
                                                                    end
                                                                    local.get 10
                                                                    f64.load offset=128
                                                                    local.tee 57
                                                                    local.get 56
                                                                    local.get 56
                                                                    f64.const 0x1p+2 (;=4;)
                                                                    f64.mul
                                                                    f64.mul
                                                                    f64.const 0x1p+0 (;=1;)
                                                                    f64.add
                                                                    f64.sqrt
                                                                    f64.div
                                                                    local.set 60
                                                                    local.get 57
                                                                    local.get 58
                                                                    local.get 58
                                                                    f64.const 0x1p+2 (;=4;)
                                                                    f64.mul
                                                                    f64.mul
                                                                    f64.const 0x1p+0 (;=1;)
                                                                    f64.add
                                                                    f64.sqrt
                                                                    f64.div
                                                                    local.set 57
                                                                    block  ;; label = @33
                                                                      local.get 40
                                                                      if  ;; label = @34
                                                                        local.get 62
                                                                        local.get 58
                                                                        local.get 57
                                                                        f64.sub
                                                                        f64.ge
                                                                        i32.eqz
                                                                        br_if 2 (;@32;)
                                                                        local.get 62
                                                                        local.get 56
                                                                        local.get 60
                                                                        f64.add
                                                                        f64.le
                                                                        br_if 1 (;@33;)
                                                                        br 2 (;@32;)
                                                                      end
                                                                      local.get 62
                                                                      local.get 56
                                                                      local.get 60
                                                                      f64.sub
                                                                      f64.ge
                                                                      i32.eqz
                                                                      br_if 1 (;@32;)
                                                                      local.get 62
                                                                      local.get 58
                                                                      local.get 57
                                                                      f64.add
                                                                      f64.le
                                                                      i32.eqz
                                                                      br_if 1 (;@32;)
                                                                    end
                                                                    i32.const 0
                                                                    local.get 20
                                                                    f64.const 0x1p+0 (;=1;)
                                                                    local.get 62
                                                                    local.get 59
                                                                    f64.sub
                                                                    f64.copysign
                                                                    i32.trunc_sat_f64_s
                                                                    local.tee 7
                                                                    i32.mul
                                                                    i32.sub
                                                                    local.tee 14
                                                                    local.get 14
                                                                    local.get 3
                                                                    local.get 7
                                                                    i32.const 1
                                                                    i32.eq
                                                                    select
                                                                    local.get 3
                                                                    i32.const 2
                                                                    i32.eq
                                                                    select
                                                                    local.set 3
                                                                  end
                                                                  local.get 10
                                                                  f64.load offset=120
                                                                  local.get 48
                                                                  f64.promote_f32
                                                                  f64.mul
                                                                  local.set 56
                                                                  br 2 (;@29;)
                                                                end
                                                                local.get 59
                                                                local.get 59
                                                                f64.mul
                                                                local.get 60
                                                                local.get 60
                                                                f64.mul
                                                                local.tee 57
                                                                f64.add
                                                                local.get 58
                                                                local.get 59
                                                                f64.gt
                                                                br_if 0 (;@30;)
                                                                drop
                                                                local.get 57
                                                                local.get 59
                                                                local.get 56
                                                                f64.sub
                                                                local.tee 56
                                                                local.get 56
                                                                f64.mul
                                                                f64.add
                                                              end
                                                              local.set 56
                                                              block  ;; label = @30
                                                                local.get 37
                                                                if  ;; label = @31
                                                                  local.get 38
                                                                  br_if 1 (;@30;)
                                                                  i32.const 2
                                                                  local.set 3
                                                                  br 2 (;@29;)
                                                                end
                                                                local.get 39
                                                                br_if 0 (;@30;)
                                                                i32.const 2
                                                                local.set 3
                                                                br 1 (;@29;)
                                                              end
                                                              f64.const 0x1p+0 (;=1;)
                                                              local.get 60
                                                              f64.copysign
                                                              i32.trunc_sat_f64_s
                                                              local.set 3
                                                            end
                                                            i32.const -1
                                                            local.get 5
                                                            i32.const 1
                                                            i32.eq
                                                            local.get 3
                                                            i32.const -1
                                                            i32.eq
                                                            i32.and
                                                            local.tee 7
                                                            local.get 3
                                                            i32.const 1
                                                            i32.eq
                                                            select
                                                            local.get 7
                                                            local.get 5
                                                            i32.const -1
                                                            i32.eq
                                                            select
                                                            local.set 5
                                                            local.get 56
                                                            f32.demote_f64
                                                            local.tee 48
                                                            local.get 53
                                                            f32.lt
                                                            if  ;; label = @29
                                                              local.get 26
                                                              local.get 48
                                                              f32.store
                                                            end
                                                            local.get 26
                                                            local.get 26
                                                            i32.load offset=4
                                                            local.get 5
                                                            i32.add
                                                            i32.store offset=4
                                                            local.get 3
                                                            local.set 5
                                                          end
                                                          local.get 4
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 4
                                                          local.get 36
                                                          i32.ne
                                                          br_if 0 (;@27;)
                                                        end
                                                      end
                                                      local.get 22
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 22
                                                      local.get 45
                                                      i32.ne
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 30
                                                  i32.const 1
                                                  i32.add
                                                  local.tee 30
                                                  local.get 43
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                end
                                              end
                                              local.get 15
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                i32.const 0
                                                local.set 9
                                                local.get 13
                                                i32.const 0
                                                i32.le_s
                                                local.set 7
                                                loop  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 7
                                                    br_if 0 (;@24;)
                                                    local.get 41
                                                    local.get 9
                                                    local.get 13
                                                    i32.mul
                                                    local.tee 5
                                                    i32.add
                                                    local.set 10
                                                    local.get 11
                                                    local.get 5
                                                    i32.const 3
                                                    i32.shl
                                                    i32.add
                                                    local.set 20
                                                    i32.const 0
                                                    local.set 4
                                                    local.get 6
                                                    i32.load8_u offset=3660
                                                    local.set 24
                                                    i32.const 0
                                                    local.set 5
                                                    loop  ;; label = @25
                                                      local.get 20
                                                      local.get 5
                                                      i32.const 3
                                                      i32.shl
                                                      i32.add
                                                      local.tee 25
                                                      i32.load offset=4
                                                      local.get 4
                                                      i32.add
                                                      local.set 4
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                local.get 24
                                                                br_table 0 (;@30;) 2 (;@28;) 1 (;@29;) 3 (;@27;) 4 (;@26;)
                                                              end
                                                              i32.const -1
                                                              i32.const 1
                                                              local.get 4
                                                              select
                                                              local.set 3
                                                              br 3 (;@26;)
                                                            end
                                                            i32.const 1
                                                            i32.const -1
                                                            local.get 4
                                                            select
                                                            local.set 3
                                                            br 2 (;@26;)
                                                          end
                                                          i32.const -1
                                                          i32.const 1
                                                          local.get 4
                                                          i32.const 1
                                                          i32.and
                                                          select
                                                          local.set 3
                                                          br 1 (;@26;)
                                                        end
                                                        i32.const 1
                                                        i32.const -1
                                                        local.get 4
                                                        i32.const 1
                                                        i32.and
                                                        select
                                                        local.set 3
                                                      end
                                                      local.get 5
                                                      local.get 10
                                                      i32.add
                                                      f32.const 0x1.fcp+1 (;=3.96875;)
                                                      local.get 25
                                                      f32.load
                                                      f32.sqrt
                                                      local.get 3
                                                      f32.convert_i32_s
                                                      f32.neg
                                                      f32.mul
                                                      local.tee 47
                                                      local.get 47
                                                      f32.const 0x1.fcp+1 (;=3.96875;)
                                                      f32.gt
                                                      select
                                                      local.tee 47
                                                      f32.const -0x1p+2 (;=-4;)
                                                      local.get 47
                                                      f32.const -0x1p+2 (;=-4;)
                                                      f32.gt
                                                      select
                                                      f32.const 0x1p+2 (;=4;)
                                                      f32.add
                                                      f32.const 0x1p-3 (;=0.125;)
                                                      f32.mul
                                                      f32.const 0x1p+8 (;=256;)
                                                      f32.mul
                                                      f64.promote_f32
                                                      f64.const 0x1p-1 (;=0.5;)
                                                      f64.add
                                                      f64.floor
                                                      f32.demote_f64
                                                      local.tee 47
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      local.get 47
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      f32.lt
                                                      select
                                                      local.tee 47
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      local.get 47
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      f32.gt
                                                      select
                                                      i32.trunc_sat_f32_s
                                                      i32.store8
                                                      local.get 5
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 5
                                                      local.get 13
                                                      i32.ne
                                                      br_if 0 (;@25;)
                                                    end
                                                    local.get 4
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 7
                                                    br_if 0 (;@24;)
                                                    local.get 9
                                                    f64.convert_i32_u
                                                    f64.const 0x1p-1 (;=0.5;)
                                                    f64.add
                                                    f32.demote_f64
                                                    local.set 47
                                                    i32.const 0
                                                    local.set 5
                                                    loop  ;; label = @25
                                                      local.get 6
                                                      local.get 47
                                                      f32.store offset=28
                                                      local.get 6
                                                      local.get 5
                                                      f64.convert_i32_u
                                                      f64.const 0x1p-1 (;=0.5;)
                                                      f64.add
                                                      f32.demote_f64
                                                      f32.store offset=24
                                                      local.get 6
                                                      local.get 6
                                                      i64.load offset=24 align=4
                                                      i64.store offset=8
                                                      local.get 6
                                                      i32.const 3656
                                                      i32.add
                                                      local.get 6
                                                      i32.const 8
                                                      i32.add
                                                      call $via_path_contains_3518
                                                      local.set 4
                                                      local.get 5
                                                      local.get 10
                                                      i32.add
                                                      f32.const 0x1.fcp+1 (;=3.96875;)
                                                      local.get 20
                                                      local.get 5
                                                      i32.const 3
                                                      i32.shl
                                                      i32.add
                                                      f32.load
                                                      f32.sqrt
                                                      local.tee 48
                                                      local.get 48
                                                      f32.neg
                                                      local.get 4
                                                      select
                                                      local.tee 48
                                                      local.get 48
                                                      f32.const 0x1.fcp+1 (;=3.96875;)
                                                      f32.gt
                                                      select
                                                      local.tee 48
                                                      f32.const -0x1p+2 (;=-4;)
                                                      local.get 48
                                                      f32.const -0x1p+2 (;=-4;)
                                                      f32.gt
                                                      select
                                                      f32.const 0x1p+2 (;=4;)
                                                      f32.add
                                                      f32.const 0x1p-3 (;=0.125;)
                                                      f32.mul
                                                      f32.const 0x1p+8 (;=256;)
                                                      f32.mul
                                                      f64.promote_f32
                                                      f64.const 0x1p-1 (;=0.5;)
                                                      f64.add
                                                      f64.floor
                                                      f32.demote_f64
                                                      local.tee 48
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      local.get 48
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      f32.lt
                                                      select
                                                      local.tee 48
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      local.get 48
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      f32.gt
                                                      select
                                                      i32.trunc_sat_f32_s
                                                      i32.store8
                                                      local.get 5
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 5
                                                      local.get 13
                                                      i32.ne
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 9
                                                  i32.const 1
                                                  i32.add
                                                  local.tee 9
                                                  local.get 15
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                end
                                              end
                                              local.get 6
                                              i32.load8_u offset=2576
                                              i32.const 1
                                              i32.and
                                              if  ;; label = @22
                                                local.get 6
                                                i32.load offset=2568
                                                call $free_if_nonzero_208
                                              end
                                              local.get 21
                                              if  ;; label = @22
                                                local.get 21
                                                call $free_if_nonzero_208
                                              end
                                              local.get 6
                                              i32.const 3656
                                              i32.add
                                              call $fn_217
                                              drop
                                              br 8 (;@13;)
                                            end
                                            local.get 7
                                            i32.load offset=8
                                            local.set 3
                                          end
                                          local.get 7
                                          local.get 5
                                          i32.store
                                          local.get 7
                                          i32.const 1
                                          i32.store16 offset=36
                                          local.get 7
                                          local.get 3
                                          local.get 4
                                          i32.const 2
                                          i32.shl
                                          i32.const 8
                                          i32.add
                                          i32.const 2040
                                          i32.and
                                          i32.add
                                          i32.store offset=8
                                          local.get 7
                                          local.get 7
                                          i32.load offset=16
                                          local.get 4
                                          i32.const 1
                                          i32.sub
                                          local.tee 5
                                          local.get 4
                                          i32.and
                                          i32.const 1
                                          i32.shl
                                          i32.add
                                          local.tee 14
                                          i32.store offset=16
                                          local.get 3
                                          i32.const 8
                                          i32.sub
                                          local.set 4
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 5
                                                  br_table 7 (;@16;) 0 (;@23;) 1 (;@22;) 2 (;@21;) 9 (;@14;)
                                                end
                                                local.get 4
                                                local.get 10
                                                call $fn_3736
                                                br 8 (;@14;)
                                              end
                                              local.get 14
                                              f32.load
                                              local.set 47
                                              i32.const 0
                                              local.set 5
                                              local.get 6
                                              i32.const 0
                                              i32.store offset=164
                                              local.get 6
                                              local.get 22
                                              i32.store offset=24
                                              local.get 6
                                              i32.const 3
                                              i32.store offset=3708
                                              local.get 6
                                              local.get 4
                                              i32.store offset=3704
                                              local.get 6
                                              local.get 6
                                              i64.load offset=3704 align=4
                                              i64.store offset=16
                                              local.get 6
                                              i32.const 24
                                              i32.add
                                              local.get 6
                                              i32.const 16
                                              i32.add
                                              local.get 47
                                              f32.const 0x1p-2 (;=0.25;)
                                              call $fn_931
                                              local.set 4
                                              local.get 6
                                              i32.load offset=164
                                              i32.const 0
                                              i32.le_s
                                              br_if 1 (;@20;)
                                              loop  ;; label = @22
                                                local.get 4
                                                local.get 5
                                                i32.const 4
                                                i32.shl
                                                i32.add
                                                local.get 10
                                                call $fn_3736
                                                local.get 5
                                                i32.const 1
                                                i32.add
                                                local.tee 5
                                                local.get 6
                                                i32.load offset=164
                                                i32.lt_s
                                                br_if 0 (;@22;)
                                              end
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i64.const 128849018880
                                            i64.store offset=148 align=4
                                            local.get 6
                                            local.get 6
                                            i32.const 24
                                            i32.add
                                            i32.store offset=144
                                            local.get 4
                                            f32.const 0x1p+0 (;=1;)
                                            local.get 26
                                            call $fn_3362
                                            i32.const 0
                                            local.set 5
                                            local.get 6
                                            i32.load offset=148
                                            local.tee 4
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              loop  ;; label = @22
                                                local.get 5
                                                local.get 6
                                                i32.load offset=148
                                                i32.ge_s
                                                br_if 7 (;@15;)
                                                local.get 6
                                                i32.load offset=144
                                                local.get 5
                                                i32.const 3
                                                i32.shl
                                                i32.add
                                                local.get 10
                                                call $fn_3736
                                                local.get 5
                                                i32.const 3
                                                i32.add
                                                local.tee 5
                                                local.get 4
                                                i32.lt_s
                                                br_if 0 (;@22;)
                                              end
                                            end
                                            local.get 6
                                            i32.load8_u offset=152
                                            i32.const 1
                                            i32.and
                                            i32.eqz
                                            br_if 6 (;@14;)
                                            local.get 6
                                            i32.load offset=144
                                            call $free_if_nonzero_208
                                            br 6 (;@14;)
                                          end
                                          local.get 6
                                          i32.load offset=24
                                          local.tee 5
                                          local.get 22
                                          i32.eq
                                          br_if 5 (;@14;)
                                          local.get 5
                                          call $free_if_nonzero_208
                                          br 5 (;@14;)
                                        end
                                        local.get 7
                                        local.get 5
                                        i32.store
                                        local.get 7
                                        local.get 7
                                        i32.load offset=8
                                        i32.const 8
                                        i32.sub
                                        i64.load align=4
                                        i64.store offset=20 align=4
                                        local.get 7
                                        local.get 7
                                        i32.load offset=12
                                        i64.load align=4
                                        i64.store offset=28 align=4
                                        br 1 (;@17;)
                                      end
                                      local.get 7
                                      local.get 5
                                      i32.store
                                      local.get 7
                                      local.get 7
                                      i32.load offset=8
                                      local.tee 3
                                      i32.const 8
                                      i32.sub
                                      i64.load align=4
                                      i64.store offset=20 align=4
                                      local.get 7
                                      local.get 7
                                      i32.load offset=12
                                      i64.load align=4
                                      i64.store offset=28 align=4
                                      local.get 7
                                      local.get 3
                                      i32.const 8
                                      i32.add
                                      i32.store offset=8
                                      local.get 7
                                      local.get 3
                                      i32.store offset=12
                                    end
                                    local.get 7
                                    i32.const 256
                                    i32.store16 offset=36
                                    local.get 9
                                    local.set 4
                                  end
                                  block  ;; label = @16
                                    local.get 6
                                    i32.load offset=2572
                                    local.tee 5
                                    local.get 6
                                    i32.load offset=2576
                                    i32.const 1
                                    i32.shr_u
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 6
                                      i32.load offset=2568
                                      local.set 3
                                      br 1 (;@16;)
                                    end
                                    local.get 5
                                    i32.const 26843545
                                    i32.ge_u
                                    if  ;; label = @17
                                      call $fn_230
                                      local.get 6
                                      i32.load offset=2572
                                      local.set 5
                                    end
                                    local.get 6
                                    i64.const 26843545
                                    i64.store offset=32
                                    local.get 6
                                    i32.const 160
                                    i32.store offset=24
                                    local.get 6
                                    i32.const 3704
                                    i32.add
                                    local.get 6
                                    i32.const 24
                                    i32.add
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    f64.const 0x1.8p+0 (;=1.5;)
                                    call $fn_220
                                    local.get 6
                                    i32.load offset=3708
                                    local.set 14
                                    local.get 6
                                    i32.load offset=3704
                                    local.set 3
                                    block  ;; label = @17
                                      local.get 6
                                      i32.load offset=2572
                                      i32.const 160
                                      i32.mul
                                      local.tee 5
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 5
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 3
                                      local.get 6
                                      i32.load offset=2568
                                      local.get 5
                                      memory.copy
                                    end
                                    local.get 6
                                    i32.load8_u offset=2576
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 6
                                      i32.load offset=2568
                                      call $free_if_nonzero_208
                                    end
                                    local.get 6
                                    local.get 3
                                    i32.store offset=2568
                                    local.get 6
                                    local.get 14
                                    i32.const 160
                                    i32.div_u
                                    i32.const 1
                                    i32.shl
                                    i32.const 1
                                    i32.or
                                    i32.store offset=2576
                                    local.get 6
                                    i32.load offset=2572
                                    local.set 5
                                  end
                                  local.get 6
                                  local.get 5
                                  i32.const 1
                                  i32.add
                                  i32.store offset=2572
                                  local.get 3
                                  local.get 5
                                  i32.const 160
                                  i32.mul
                                  i32.add
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=144 align=8
                                  local.get 6
                                  i32.load offset=2572
                                  local.tee 5
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 6
                                  i32.load offset=2568
                                  local.get 5
                                  i32.const 160
                                  i32.mul
                                  i32.add
                                  local.tee 5
                                  i32.const 160
                                  i32.sub
                                  i32.const 0
                                  i32.store
                                  local.get 5
                                  i32.const 156
                                  i32.sub
                                  local.get 4
                                  i64.load align=4
                                  i64.store align=4
                                  local.get 6
                                  i32.load offset=2572
                                  local.tee 5
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 6
                                  i32.load offset=2568
                                  local.get 5
                                  i32.const 160
                                  i32.mul
                                  i32.add
                                  i32.const 148
                                  i32.sub
                                  local.get 4
                                  i64.load offset=8 align=4
                                  i64.store align=4
                                  local.get 6
                                  i32.load offset=2572
                                  local.tee 5
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 6
                                  i32.load offset=2568
                                  local.get 5
                                  i32.const 160
                                  i32.mul
                                  i32.add
                                  i32.const 160
                                  i32.sub
                                  call $fn_6180
                                  br 1 (;@14;)
                                end
                              end
                              unreachable
                            end
                            local.get 6
                            i32.const 3712
                            i32.add
                            global.set 0
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 42
                                i32.const 1
                                i32.eq
                                if (result v128)  ;; label = @15
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                else
                                  local.get 2
                                  i32.const 248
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
                                  local.get 3
                                  local.set 5
                                  local.get 2
                                  i32.const 196
                                  i32.add
                                  local.tee 3
                                  i64.const 8589934593
                                  i64.store offset=4 align=4
                                  local.get 3
                                  i32.const 0
                                  i32.store
                                  local.get 3
                                  local.get 70
                                  i32x4.extract_lane 0
                                  i64.extend_i32_u
                                  local.get 70
                                  i32x4.extract_lane 1
                                  i64.extend_i32_u
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  i64.store offset=12 align=4
                                  local.get 5
                                  local.get 3
                                  call $fn_2110
                                  local.get 3
                                  call $fn_211
                                  drop
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 5
                                  i32.load
                                  local.set 4
                                  block  ;; label = @16
                                    local.get 33
                                    local.get 2
                                    i32.load offset=252
                                    call $fn_857
                                    local.tee 3
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 3
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 4
                                    i32.const 0
                                    local.get 3
                                    memory.fill
                                  end
                                  local.get 2
                                  i32.const 196
                                  i32.add
                                  local.tee 3
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store align=4
                                  local.get 3
                                  i32.const 0
                                  i32.store offset=48
                                  local.get 3
                                  i64.const 4647714815446351872
                                  i64.store offset=40 align=4
                                  local.get 3
                                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=16 align=4
                                  local.get 3
                                  i64.const 4575657221408423936
                                  i64.store offset=32 align=4
                                  local.get 3
                                  local.get 3
                                  i32.load offset=48
                                  i32.const -193
                                  i32.and
                                  i32.store offset=48
                                  local.get 2
                                  local.get 2
                                  i32.load offset=244
                                  i32.const 1
                                  i32.or
                                  i32.store offset=244
                                  local.get 2
                                  i32.const 1376
                                  i32.add
                                  call $fn_728
                                  local.set 4
                                  local.get 2
                                  i32.const 144
                                  i32.add
                                  call $fn_1390
                                  local.tee 11
                                  local.get 2
                                  i32.const 1424
                                  i32.add
                                  call $fn_1567
                                  local.get 2
                                  local.get 11
                                  i32.store offset=1416
                                  local.get 2
                                  local.get 2
                                  i32.const 1328
                                  i32.add
                                  i32.store offset=1412
                                  local.get 2
                                  local.get 5
                                  i64.load
                                  i64.store offset=1380 align=4
                                  local.get 32
                                  local.get 33
                                  call $fn_360
                                  local.get 2
                                  local.get 2
                                  i64.load offset=268 align=4
                                  i64.store offset=1400 align=4
                                  local.get 4
                                  local.get 2
                                  i32.const 280
                                  i32.add
                                  local.get 3
                                  i32.const 0
                                  local.get 2
                                  i32.load offset=244
                                  i32.const 192
                                  i32.and
                                  i32.const 64
                                  i32.ne
                                  local.get 2
                                  f32.load offset=236
                                  f32.const 0x0p+0 (;=0;)
                                  f32.ne
                                  i32.or
                                  call $fn_832
                                  local.get 2
                                  i32.load offset=288
                                  local.tee 9
                                  local.get 28
                                  local.get 9
                                  select
                                  local.get 5
                                  i32.load
                                  local.get 2
                                  i32.load offset=268
                                  local.get 2
                                  i32.load offset=272
                                  local.get 2
                                  i32.load offset=252
                                  call $fn_3803
                                  drop
                                  local.get 11
                                  call $fn_567
                                  local.get 4
                                  i32.const 916276
                                  i32.store
                                  local.get 32
                                  call $fn_211
                                  drop
                                  local.get 3
                                  call $fn_249
                                  drop
                                  local.get 5
                                  call $fn_790
                                  local.get 2
                                  v128.load64_zero offset=1432
                                  local.set 70
                                  local.get 2
                                  v128.load64_zero offset=1424
                                  f32x4.convert_i32x4_s
                                end
                                local.set 71
                                local.get 2
                                i32.load offset=288
                                local.set 5
                                i32.const 0
                                local.set 3
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 17
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=88
                                    call_indirect (type 1)
                                    local.tee 4
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=112
                                    call_indirect (type 1)
                                    local.tee 11
                                    local.get 13
                                    local.get 15
                                    local.get 5
                                    local.get 28
                                    local.get 5
                                    select
                                    local.tee 9
                                    local.get 8
                                    i32.const 128
                                    i32.add
                                    local.tee 7
                                    call $fn_2194
                                    local.tee 5
                                    br_table 3 (;@13;) 1 (;@15;) 0 (;@16;) 1 (;@15;)
                                  end
                                  local.get 0
                                  local.get 1
                                  local.get 2
                                  i32.const 120
                                  i32.add
                                  call $fn_3735
                                  local.get 17
                                  local.get 4
                                  local.get 11
                                  local.get 13
                                  local.get 15
                                  local.get 9
                                  local.get 7
                                  call $fn_2194
                                  local.set 5
                                end
                                local.get 8
                                local.get 71
                                local.get 70
                                f32x4.convert_i32x4_s
                                i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                                local.get 75
                                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
                                f32x4.sub
                                local.get 74
                                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
                                f32x4.div
                                v128.store offset=112 align=8
                                local.get 8
                                local.get 8
                                i32.load16_u offset=136
                                i32.const 4
                                i32.add
                                i32.store16 offset=136
                                local.get 8
                                local.get 8
                                i32.load16_u offset=138
                                i32.const 4
                                i32.add
                                i32.store16 offset=138
                                local.get 8
                                local.get 8
                                i32.load16_u offset=140
                                i32.const 4
                                i32.sub
                                i32.store16 offset=140
                                local.get 8
                                local.get 8
                                i32.load16_u offset=142
                                i32.const 4
                                i32.sub
                                i32.store16 offset=142
                                local.get 5
                                i32.const 1
                                i32.eq
                                local.set 3
                                br 1 (;@13;)
                              end
                              local.get 5
                              call $fn_790
                              i32.const 0
                              local.set 3
                            end
                            local.get 2
                            i32.const 280
                            i32.add
                            call $fn_217
                            drop
                            local.get 2
                            i32.load offset=288
                            local.set 5
                            local.get 2
                            i32.const 0
                            i32.store offset=288
                            local.get 5
                            if  ;; label = @13
                              local.get 5
                              call $free_if_nonzero_208
                            end
                            local.get 3
                            br_if 1 (;@11;)
                            local.get 17
                            local.get 8
                            call $fn_3812
                            br 6 (;@6;)
                          end
                          global.get 0
                          i32.const 112
                          i32.sub
                          local.tee 4
                          global.set 0
                          local.get 17
                          block (result i32)  ;; label = @12
                            local.get 4
                            i32.const 0
                            i32.store offset=108
                            local.get 4
                            i32.const 0
                            i32.store
                            local.get 12
                            f32.load offset=208
                            local.set 47
                            local.get 12
                            f32.load offset=220
                            local.set 48
                            local.get 12
                            i32.load offset=212
                            local.set 6
                            local.get 12
                            i32.load offset=204
                            local.set 10
                            local.get 12
                            i32.load offset=216
                            local.set 13
                            local.get 12
                            i32.load offset=200
                            local.set 15
                            local.get 12
                            i32.const 16
                            i32.add
                            local.tee 11
                            local.tee 8
                            call $fn_861
                            local.set 9
                            local.get 4
                            i32.load
                            local.set 5
                            block  ;; label = @13
                              local.get 9
                              i32.const 6
                              i32.add
                              local.tee 7
                              local.get 4
                              i32.load offset=108
                              i32.eq
                              if  ;; label = @14
                                local.get 5
                                local.set 3
                                br 1 (;@13;)
                              end
                              local.get 4
                              i32.const 4
                              i32.add
                              local.tee 3
                              local.get 5
                              i32.ne
                              if  ;; label = @14
                                local.get 5
                                call $free_if_nonzero_208
                              end
                              local.get 9
                              i32.const 21
                              i32.ge_u
                              if  ;; label = @14
                                local.get 7
                                i32.const 4
                                call $fn_277
                                local.set 3
                              end
                              local.get 4
                              local.get 7
                              i32.store offset=108
                              local.get 4
                              local.get 3
                              i32.store
                            end
                            local.get 3
                            i32.const 1
                            i32.store
                            block  ;; label = @13
                              local.get 4
                              i32.load offset=108
                              i32.const 1
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 15
                              i32.store offset=4
                              local.get 4
                              i32.load offset=108
                              i32.const 2
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 13
                              i32.store offset=8
                              local.get 4
                              i32.load offset=108
                              i32.const 3
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 10
                              i32.store offset=12
                              local.get 4
                              i32.load offset=108
                              i32.const 4
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 6
                              i32.store offset=16
                              local.get 4
                              i32.load offset=108
                              i32.const 5
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 48
                              local.get 48
                              f32.floor
                              f32.sub
                              f32.const 0x1p+16 (;=65536;)
                              f32.mul
                              local.tee 48
                              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                              local.get 48
                              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                              f32.lt
                              select
                              local.tee 48
                              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                              local.get 48
                              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                              f32.gt
                              select
                              i32.trunc_sat_f32_s
                              i32.const 8
                              i32.shr_u
                              i32.const 255
                              i32.and
                              local.get 47
                              local.get 47
                              f32.floor
                              f32.sub
                              f32.const 0x1p+16 (;=65536;)
                              f32.mul
                              local.tee 47
                              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                              local.get 47
                              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                              f32.lt
                              select
                              local.tee 47
                              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                              local.get 47
                              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                              f32.gt
                              select
                              i32.trunc_sat_f32_s
                              i32.const 65280
                              i32.and
                              i32.or
                              i32.store offset=20
                              local.get 4
                              i32.load offset=108
                              i32.const 6
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 8
                              local.get 3
                              i32.const 24
                              i32.add
                              call $fn_1351
                              local.get 4
                              br 1 (;@12;)
                            end
                            unreachable
                          end
                          local.tee 3
                          local.get 8
                          call $fn_3811
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=108
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            i32.load
                            local.tee 8
                            local.get 3
                            i32.const 4
                            i32.add
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 8
                            call $free_if_nonzero_208
                          end
                          local.get 4
                          i32.const 112
                          i32.add
                          global.set 0
                          local.tee 8
                          i64.load offset=128
                          i64.const 0
                          i64.ne
                          br_if 0 (;@11;)
                          local.get 2
                          i32.const 248
                          i32.add
                          local.tee 3
                          local.get 11
                          call $fn_718
                          local.get 2
                          f32.load offset=248
                          local.get 2
                          f32.load offset=256
                          f32.lt
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 2
                          f32.load offset=252
                          local.get 2
                          f32.load offset=260
                          f32.lt
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 2
                          local.get 12
                          i32.load offset=232
                          i32.store offset=176
                          local.get 2
                          local.get 12
                          v128.load offset=216 align=4
                          v128.store offset=160 align=8
                          local.get 2
                          local.get 12
                          v128.load offset=200 align=4
                          v128.store offset=144 align=8
                          local.get 12
                          f32.load offset=220
                          local.set 47
                          local.get 2
                          local.get 12
                          f32.load offset=208
                          local.tee 48
                          local.get 48
                          f32.floor
                          f32.sub
                          f32.store offset=152
                          local.get 2
                          i32.const 128
                          i32.store offset=180
                          local.get 2
                          local.get 47
                          local.get 47
                          f32.floor
                          f32.sub
                          f32.store offset=164
                          local.get 2
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=1440 align=8
                          local.get 2
                          i32.const 144
                          i32.add
                          local.get 2
                          i32.const 1440
                          i32.add
                          local.get 3
                          call $fn_259
                          drop
                          local.get 2
                          v128.load64_zero offset=1440
                          local.set 70
                          local.get 2
                          i64.const 0
                          i64.store offset=1424
                          local.get 2
                          local.get 2
                          f32.load offset=1452
                          f32.ceil
                          local.tee 47
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 47
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 47
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 47
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          local.get 70
                          f32x4.floor
                          local.tee 70
                          f32x4.extract_lane 1
                          local.tee 47
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 47
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 47
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 47
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          i32.sub
                          i32.const 2
                          i32.add
                          local.tee 4
                          i32.store offset=1436
                          local.get 2
                          local.get 2
                          i32.const 1448
                          i32.add
                          f32.load
                          f32.ceil
                          local.tee 47
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 47
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 47
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 47
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          local.get 70
                          f32x4.extract_lane 0
                          local.tee 47
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          local.get 47
                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                          f32.lt
                          select
                          local.tee 47
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          local.get 47
                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                          f32.gt
                          select
                          i32.trunc_sat_f32_s
                          i32.sub
                          i32.const 2
                          i32.add
                          local.tee 9
                          i32.store offset=1432
                          local.get 2
                          i32.const 56
                          i32.add
                          local.get 11
                          local.get 12
                          i32.const 72
                          i32.add
                          call $fn_263
                          i32.const 1
                          i32.eq
                          local.get 12
                          i32.load offset=88
                          i32.eqz
                          i32.and
                          call $fn_584
                          local.get 2
                          i32.const 1328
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
                          local.get 3
                          local.set 5
                          local.get 2
                          i32.const 288
                          i32.add
                          local.tee 3
                          i64.const 8589934593
                          i64.store offset=4 align=4
                          local.get 3
                          i32.const 0
                          i32.store
                          local.get 3
                          local.get 9
                          i64.extend_i32_u
                          local.get 4
                          i64.extend_i32_u
                          i64.const 32
                          i64.shl
                          i64.or
                          i64.store offset=12 align=4
                          local.get 5
                          local.get 3
                          call $fn_2110
                          local.get 3
                          call $fn_211
                          drop
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 8
                          i32.const 128
                          i32.add
                          local.set 4
                          v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
                          local.get 70
                          f32x4.sub
                          local.set 70
                          local.get 5
                          i32.load
                          local.set 11
                          block  ;; label = @12
                            local.get 35
                            local.get 2
                            i32.load offset=1332
                            call $fn_857
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 11
                            i32.const 0
                            local.get 3
                            memory.fill
                          end
                          i32.const 0
                          local.set 11
                          local.get 2
                          i32.const 288
                          i32.add
                          local.tee 3
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store align=4
                          local.get 3
                          i32.const 0
                          i32.store offset=48
                          local.get 3
                          i64.const 4647714815446351872
                          i64.store offset=40 align=4
                          local.get 3
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=16 align=4
                          local.get 3
                          i64.const 4575657221408423936
                          i64.store offset=32 align=4
                          local.get 3
                          local.get 3
                          i32.load offset=48
                          i32.const -193
                          i32.and
                          i32.store offset=48
                          local.get 2
                          local.get 2
                          i32.load offset=336
                          i32.const 1
                          i32.or
                          i32.store offset=336
                          local.get 2
                          i32.const 196
                          i32.add
                          call $fn_728
                          local.set 9
                          local.get 2
                          i32.const 1376
                          i32.add
                          call $fn_1390
                          local.tee 7
                          local.get 2
                          i32.const 1424
                          i32.add
                          call $fn_1567
                          local.get 2
                          i32.const 144
                          i32.add
                          local.tee 6
                          local.get 70
                          f32x4.extract_lane 0
                          local.get 70
                          f32x4.extract_lane 1
                          call $fn_397
                          local.get 2
                          local.get 7
                          i32.store offset=236
                          local.get 2
                          local.get 6
                          i32.store offset=232
                          local.get 2
                          local.get 5
                          i64.load
                          i64.store offset=200 align=4
                          local.get 34
                          local.get 35
                          call $fn_360
                          local.get 2
                          local.get 2
                          i64.load offset=1348 align=4
                          i64.store offset=220 align=4
                          local.get 9
                          local.get 2
                          i32.const 56
                          i32.add
                          local.get 3
                          i32.const 0
                          local.get 2
                          i32.load offset=336
                          i32.const 192
                          i32.and
                          i32.const 64
                          i32.ne
                          local.get 2
                          f32.load offset=328
                          f32.const 0x0p+0 (;=0;)
                          f32.ne
                          i32.or
                          call $fn_832
                          local.get 5
                          i32.load
                          local.set 6
                          local.get 2
                          v128.load offset=1424
                          local.set 71
                          local.get 2
                          i32.load offset=1352
                          local.set 10
                          local.get 2
                          i32.load offset=1348
                          local.set 13
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 17
                                local.get 1
                                local.get 1
                                i32.load
                                i32.load offset=88
                                call_indirect (type 1)
                                local.tee 21
                                local.get 1
                                local.get 1
                                i32.load
                                i32.load offset=112
                                call_indirect (type 1)
                                local.tee 20
                                local.get 13
                                local.get 10
                                local.get 6
                                local.get 4
                                call $fn_2194
                                local.tee 15
                                br_table 2 (;@12;) 1 (;@13;) 0 (;@14;) 1 (;@13;)
                              end
                              local.get 0
                              local.get 1
                              local.get 2
                              i32.const 120
                              i32.add
                              call $fn_3735
                              local.get 17
                              local.get 21
                              local.get 20
                              local.get 13
                              local.get 10
                              local.get 6
                              local.get 4
                              call $fn_2194
                              local.set 15
                            end
                            local.get 8
                            local.get 71
                            f32x4.convert_i32x4_s
                            local.get 70
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
                            f32x4.sub
                            v128.store offset=112 align=8
                            local.get 15
                            i32.const 1
                            i32.eq
                            local.set 11
                          end
                          local.get 7
                          call $fn_567
                          local.get 9
                          i32.const 916276
                          i32.store
                          local.get 34
                          call $fn_211
                          drop
                          local.get 3
                          call $fn_249
                          drop
                          local.get 5
                          call $fn_790
                          local.get 2
                          i32.const 56
                          i32.add
                          call $fn_217
                          drop
                          local.get 11
                          i32.eqz
                          br_if 2 (;@9;)
                        end
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=112
                        call_indirect (type 1)
                        local.tee 3
                        local.get 3
                        i32.load
                        i32.load offset=8
                        call_indirect (type 1)
                        i64.load
                        i64.const 1
                        i64.add
                        local.set 79
                        block  ;; label = @11
                          local.get 17
                          i32.load offset=16
                          local.get 8
                          i32.load16_u offset=134
                          local.tee 3
                          i32.const 8
                          i32.shr_u
                          i32.const 12
                          i32.mul
                          i32.add
                          local.tee 4
                          local.tee 11
                          i32.load offset=236
                          local.tee 5
                          local.get 4
                          i32.load offset=232
                          local.get 3
                          i32.const 255
                          i32.and
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 4
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 4
                          i32.load offset=12
                          local.tee 9
                          local.set 3
                          local.get 4
                          i32.load offset=8
                          local.tee 7
                          if  ;; label = @12
                            local.get 7
                            local.get 9
                            i32.store offset=12
                            local.get 5
                            local.set 3
                          end
                          block  ;; label = @12
                            local.get 9
                            if  ;; label = @13
                              local.get 9
                              local.get 7
                              i32.store offset=8
                              br 1 (;@12;)
                            end
                            local.get 11
                            local.get 7
                            i32.store offset=240
                          end
                          local.get 4
                          i64.const 0
                          i64.store offset=8
                          local.get 4
                          local.get 3
                          i32.store offset=12
                          local.get 3
                          if  ;; label = @12
                            local.get 3
                            local.get 4
                            i32.store offset=8
                          end
                          local.get 11
                          local.get 4
                          i32.store offset=236
                          local.get 11
                          i32.load offset=240
                          br_if 0 (;@11;)
                          local.get 11
                          local.get 4
                          i32.store offset=240
                        end
                        local.get 4
                        local.get 79
                        i64.store offset=24
                        local.get 0
                        i32.load8_u offset=309
                        local.tee 3
                        i32.const 1
                        i32.ne
                        br_if 2 (;@8;)
                        local.get 12
                        i32.load offset=12
                        local.set 23
                        local.get 12
                        i32.load offset=8
                        local.set 19
                        local.get 12
                        i32.load offset=4
                        local.set 18
                        local.get 12
                        i32.load
                        br 3 (;@7;)
                      end
                      local.get 5
                      call $fn_790
                      local.get 2
                      i32.const 56
                      i32.add
                      call $fn_217
                      drop
                    end
                    local.get 17
                    local.get 8
                    call $fn_3812
                    br 2 (;@6;)
                  end
                  local.get 12
                  call $fn_449
                end
                local.set 5
                local.get 8
                f32.load offset=124
                local.set 47
                local.get 8
                f32.load offset=120
                local.set 49
                local.get 8
                f32.load offset=116
                local.set 48
                local.get 8
                f32.load offset=112
                local.set 51
                local.get 0
                i32.load8_u offset=36
                local.tee 4
                i32.eqz
                if  ;; label = @7
                  local.get 47
                  local.get 12
                  f32.load offset=220
                  f32.floor
                  local.tee 50
                  f32.add
                  local.set 47
                  local.get 49
                  local.get 12
                  f32.load offset=208
                  f32.floor
                  local.tee 52
                  f32.add
                  local.set 49
                  local.get 51
                  local.get 52
                  f32.add
                  local.set 51
                  local.get 48
                  local.get 50
                  f32.add
                  local.set 48
                end
                local.get 8
                i64.load offset=136
                local.tee 79
                i64.const 48
                i64.shr_u
                i32.wrap_i64
                local.set 8
                local.get 79
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.set 11
                local.get 79
                i64.const 16
                i64.shr_u
                i32.wrap_i64
                local.set 9
                local.get 79
                i32.wrap_i64
                local.set 7
                block  ;; label = @7
                  local.get 4
                  if  ;; label = @8
                    local.get 2
                    i32.const 4
                    i32.store offset=1380
                    local.get 2
                    i32.const 4
                    i32.store offset=148
                    local.get 2
                    local.get 2
                    i32.const 288
                    i32.add
                    i32.store offset=1376
                    local.get 2
                    local.get 47
                    f32.store offset=216
                    local.get 2
                    local.get 49
                    f32.store offset=212
                    local.get 2
                    local.get 48
                    f32.store offset=200
                    local.get 2
                    local.get 51
                    f32.store offset=196
                    local.get 2
                    local.get 47
                    f32.store offset=224
                    local.get 2
                    local.get 51
                    f32.store offset=220
                    local.get 2
                    local.get 48
                    f32.store offset=208
                    local.get 2
                    local.get 49
                    f32.store offset=204
                    local.get 2
                    local.get 2
                    i64.load offset=1376 align=4
                    i64.store offset=16
                    local.get 2
                    local.get 2
                    i32.const 196
                    i32.add
                    i32.store offset=144
                    local.get 2
                    local.get 2
                    i64.load offset=144 align=4
                    i64.store offset=8
                    local.get 12
                    i32.const 200
                    i32.add
                    local.get 2
                    i32.const 16
                    i32.add
                    local.get 2
                    i32.const 8
                    i32.add
                    call $fn_1042
                    local.get 2
                    i32.load offset=296
                    local.set 6
                    local.get 2
                    i64.load offset=288
                    local.set 79
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    local.get 5
                    i32.store offset=12 align=1
                    local.get 4
                    local.get 79
                    i64.store align=1
                    local.get 4
                    local.get 6
                    i32.store offset=8 align=1
                    local.get 3
                    if (result i32)  ;; label = @9
                      local.get 4
                      local.get 23
                      i32.store offset=24 align=1
                      local.get 4
                      local.get 19
                      i32.store offset=20 align=1
                      local.get 4
                      local.get 18
                      i32.store offset=16 align=1
                      local.get 4
                      i32.const 28
                      i32.add
                    else
                      local.get 4
                      i32.const 16
                      i32.add
                    end
                    local.tee 4
                    local.get 7
                    i32.store16 align=1
                    local.get 2
                    local.get 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 9
                    i32.store16 offset=2 align=1
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    local.get 2
                    i64.load offset=324 align=1
                    i64.store align=1
                    local.get 2
                    i32.load offset=332 align=1
                    local.set 6
                    local.get 4
                    local.get 5
                    i32.store offset=12 align=1
                    local.get 4
                    local.get 6
                    i32.store offset=8 align=1
                    local.get 3
                    if (result i32)  ;; label = @9
                      local.get 4
                      local.get 23
                      i32.store offset=24 align=1
                      local.get 4
                      local.get 19
                      i32.store offset=20 align=1
                      local.get 4
                      local.get 18
                      i32.store offset=16 align=1
                      local.get 4
                      i32.const 28
                      i32.add
                    else
                      local.get 4
                      i32.const 16
                      i32.add
                    end
                    local.tee 4
                    local.get 7
                    i32.store16 align=1
                    local.get 2
                    local.get 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 8
                    i32.store16 offset=2 align=1
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    local.get 31
                    i64.load align=1
                    i64.store align=1
                    local.get 31
                    i32.load offset=8 align=1
                    local.set 7
                    local.get 4
                    local.get 5
                    i32.store offset=12 align=1
                    local.get 4
                    local.get 7
                    i32.store offset=8 align=1
                    local.get 3
                    if (result i32)  ;; label = @9
                      local.get 4
                      local.get 23
                      i32.store offset=24 align=1
                      local.get 4
                      local.get 19
                      i32.store offset=20 align=1
                      local.get 4
                      local.get 18
                      i32.store offset=16 align=1
                      local.get 4
                      i32.const 28
                      i32.add
                    else
                      local.get 4
                      i32.const 16
                      i32.add
                    end
                    local.tee 4
                    local.get 11
                    i32.store16 align=1
                    local.get 2
                    local.get 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 9
                    i32.store16 offset=2 align=1
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    local.get 2
                    i64.load offset=312 align=1
                    i64.store align=1
                    local.get 2
                    i32.load offset=320 align=1
                    local.set 9
                    local.get 4
                    local.get 5
                    i32.store offset=12 align=1
                    local.get 4
                    local.get 9
                    i32.store offset=8 align=1
                    local.get 3
                    if (result i32)  ;; label = @9
                      local.get 4
                      local.get 23
                      i32.store offset=24 align=1
                      local.get 4
                      local.get 19
                      i32.store offset=20 align=1
                      local.get 4
                      local.get 18
                      i32.store offset=16 align=1
                      local.get 4
                      i32.const 28
                      i32.add
                    else
                      local.get 4
                      i32.const 16
                      i32.add
                    end
                    local.tee 3
                    local.get 11
                    i32.store16 align=1
                    local.get 2
                    local.get 3
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 3
                    local.get 8
                    i32.store16 offset=2 align=1
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 51
                  f32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 48
                  f32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 5
                  i32.store align=1
                  local.get 3
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 18
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 19
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 23
                    i32.store align=1
                  end
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 2
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 7
                  i32.store16 align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 2
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 9
                  i32.store16 align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 51
                  f32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 47
                  f32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 5
                  i32.store align=1
                  local.get 3
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 18
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 19
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 23
                    i32.store align=1
                  end
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 2
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 7
                  i32.store16 align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 2
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 8
                  i32.store16 align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 49
                  f32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 48
                  f32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 5
                  i32.store align=1
                  local.get 3
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 18
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 19
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 4
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 4
                    local.get 23
                    i32.store align=1
                  end
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 2
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 11
                  i32.store16 align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 2
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 9
                  i32.store16 align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 49
                  f32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 47
                  f32.store align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 4
                  i32.const 4
                  i32.add
                  i32.store offset=76
                  local.get 4
                  local.get 5
                  i32.store align=1
                  local.get 3
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 3
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 3
                    local.get 18
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 3
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 3
                    local.get 19
                    i32.store align=1
                    local.get 2
                    local.get 2
                    i32.load offset=76
                    local.tee 3
                    i32.const 4
                    i32.add
                    i32.store offset=76
                    local.get 3
                    local.get 23
                    i32.store align=1
                  end
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 3
                  i32.const 2
                  i32.add
                  i32.store offset=76
                  local.get 3
                  local.get 11
                  i32.store16 align=1
                  local.get 2
                  local.get 2
                  i32.load offset=76
                  local.tee 3
                  i32.const 2
                  i32.add
                  i32.store offset=76
                  local.get 3
                  local.get 8
                  i32.store16 align=1
                end
                local.get 2
                local.get 2
                i32.load offset=140
                i32.const 1
                i32.add
                i32.store offset=140
              end
              local.get 16
              i32.const 1
              i32.add
              local.tee 16
              local.get 27
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 1
          local.get 2
          i32.const 120
          i32.add
          call $fn_3735
        end
        local.get 2
        i32.load offset=124
        local.tee 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=12
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=120
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 2
      i32.const 1456
      i32.add
      global.set 0
      local.get 29
      return
    end
    unreachable)
  ;; Function 12117
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::fixedFunctionFlags() const | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: exact
  ;; Initial table slot: 8467
  (func $fn_12117 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 296
    i32.add
    call $fn_2188)
  ;; Function 12118
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: exact
  ;; Initial table slot: 8466
  (func $fn_12118 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=284
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 296
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=280
    local.get 1
    i32.const 309
    i32.add
    call $fn_1604)
  ;; Function 12119
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: likely
  ;; Initial table slot: 8465
  (func $fn_12119 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    local.get 0
    local.get 2
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=204
    i32.load offset=8
    local.set 5
    local.get 1
    i32.load offset=196
    i32.load offset=4
    i32.load16_u offset=8
    local.set 7
    local.get 2
    i32.const 20
    i32.add
    local.get 1
    call $fn_1412
    local.get 1
    i32.load offset=196
    local.tee 3
    i32.const 20
    i32.add
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=296
      local.tee 6
      if  ;; label = @2
        local.get 2
        i32.const 4
        i32.add
        local.get 6
        call $fn_2190
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.store8 offset=16
      local.get 2
      i32.const 0
      i32.store offset=12
      local.get 2
      i64.const 0
      i64.store offset=4 align=4
    end
    local.get 0
    i32.load8_u offset=300
    local.set 6
    local.get 2
    local.get 5
    i32.store offset=80
    local.get 2
    local.get 6
    i32.store8 offset=76
    local.get 2
    i32.const 0
    i32.store offset=84
    local.get 4
    local.get 2
    i32.const 84
    i32.add
    i32.ne
    if  ;; label = @1
      local.get 4
      i32.load
      local.tee 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 2
      local.get 4
      i32.store offset=84
    end
    local.get 2
    local.get 3
    i32.load offset=24
    i32.store offset=88
    local.get 2
    local.get 3
    i32.load16_u offset=28
    i32.store16 offset=92
    local.get 2
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=96 align=4
    local.get 2
    local.get 3
    v128.load offset=40 align=4
    v128.store offset=104 align=4
    local.get 3
    i32.load offset=56
    local.set 3
    local.get 2
    local.get 7
    i32.store16 offset=124
    local.get 2
    local.get 3
    i32.store offset=120
    local.get 1
    i32.const 8
    i32.add
    local.tee 4
    i32.const 109
    i32.const 4
    call $fn_261
    local.set 3
    local.get 1
    i32.load offset=12
    local.set 5
    local.get 1
    local.get 3
    i32.const 104
    i32.add
    i32.store offset=12
    local.get 4
    i32.const 7392
    local.get 3
    local.get 5
    i32.sub
    call $fn_262
    local.get 3
    local.get 2
    i32.const 76
    i32.add
    local.get 2
    i32.const 4
    i32.add
    local.get 2
    i32.const 20
    i32.add
    call $fn_1608
    block  ;; label = @1
      local.get 2
      i32.load offset=84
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
    local.get 2
    i32.const 4
    i32.add
    call $fn_633
    local.get 2
    i32.load offset=72
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=72
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=48
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=52
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      local.tee 4
      i32.store
      local.get 4
      br_if 0 (;@1;)
      local.get 1
      call $free
    end
    local.get 2
    i32.const 128
    i32.add
    global.set 0
    local.get 0
    i32.load offset=304
    call $fn_6204)
  ;; Function 12120
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: likely
  ;; Initial table slot: 8464
  (func $fn_12120 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    i32.const 2
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 296
        i32.add
        local.get 1
        i32.const 296
        i32.add
        i32.const 0
        call $fn_1603
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=36
        local.tee 2
        local.get 1
        i32.load8_u offset=36
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=284
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=284
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.const 280
        i32.add
        local.tee 10
        i32.load
        local.tee 3
        i32.const 200
        i32.add
        local.set 5
        local.get 1
        i32.load offset=280
        local.tee 6
        i32.const 200
        i32.add
        local.set 7
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=301
              i32.const 4
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 6
              i32.eq
              br_if 0 (;@5;)
              local.get 5
              local.get 7
              i32.const 36
              call $fn_219
              br_if 3 (;@2;)
            end
            local.get 3
            i32.load offset=236
            local.tee 2
            i32.const 128
            i32.and
            if  ;; label = @5
              local.get 3
              local.get 5
              call $fn_252
              local.tee 2
              i32.store offset=236
            end
            local.get 6
            i32.load offset=236
            local.tee 3
            i32.const 128
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 7
              call $fn_252
              local.tee 3
              i32.store offset=236
            end
            local.get 2
            i32.const 12
            i32.and
            i32.eqz
            local.get 3
            i32.const 12
            i32.and
            i32.eqz
            i32.xor
            br_if 2 (;@2;)
            local.get 5
            call $fn_926
            local.get 7
            call $fn_926
            i32.eq
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 3
          i32.load offset=236
          local.tee 2
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 3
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
            local.tee 2
            i32.store offset=236
          end
          local.get 6
          i32.load offset=236
          local.tee 9
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.const 15
            i32.const 15
            i32.const 15
            i32.const 192
            local.get 7
            f32.load offset=32
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            local.get 7
            f32.load offset=28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 7
            f32.load offset=24
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.tee 9
            i32.store offset=236
          end
          local.get 2
          local.get 9
          i32.xor
          i32.const 8
          i32.and
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=236
          local.tee 2
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 3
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
            local.tee 2
            i32.store offset=236
          end
          block  ;; label = @4
            local.get 2
            i32.const 8
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=301
              i32.const 4
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              local.get 6
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 3
            local.get 6
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 7
          i32.const 36
          call $fn_219
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=280
        local.set 6
        local.get 1
        i32.load offset=284
        local.tee 3
        local.get 0
        i32.load offset=288
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=284
        local.tee 4
        i32.sub
        i32.gt_s
        if  ;; label = @3
          i32.const 17895697
          local.get 4
          i32.sub
          local.get 3
          i32.lt_s
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=284
            local.set 4
          end
          local.get 8
          i64.const 17895697
          i64.store offset=24
          local.get 8
          i32.const 240
          i32.store offset=16
          local.get 8
          i32.const 8
          i32.add
          local.get 8
          i32.const 16
          i32.add
          local.get 3
          local.get 4
          i32.add
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 8
          local.get 8
          i64.load offset=8 align=4
          i64.store
          local.get 10
          local.get 8
          call $fn_6177
          local.get 0
          i32.load offset=284
          local.set 4
        end
        local.get 0
        local.get 3
        local.get 4
        i32.add
        i32.store offset=284
        local.get 3
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=280
          local.get 4
          i32.const 240
          i32.mul
          i32.add
          local.set 7
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 240
            i32.mul
            local.tee 4
            i32.add
            local.tee 5
            local.get 4
            local.get 6
            i32.add
            local.tee 4
            v128.load align=8
            v128.store align=8
            local.get 5
            i32.const 16
            i32.add
            local.get 4
            i32.const 16
            i32.add
            call $fn_915
            drop
            local.get 5
            local.get 4
            i64.load offset=232
            i64.store offset=232
            local.get 5
            local.get 4
            v128.load offset=216 align=8
            v128.store offset=216 align=8
            local.get 5
            local.get 4
            v128.load offset=200 align=8
            v128.store offset=200 align=8
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 0
        i32.load8_u offset=309
        local.get 1
        i32.load8_u offset=309
        i32.or
        i32.store8 offset=309
        i32.const 0
        local.set 4
      end
      local.get 8
      i32.const 32
      i32.add
      global.set 0
      local.get 4
      return
    end
    unreachable)
  ;; Function 12121
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: exact
  ;; Initial table slot: 8463
  (func $fn_12121 (type 2) (param i32 i32)
    local.get 0
    i32.load offset=296
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12122
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::name() const | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: exact
  ;; Initial table slot: 8462
  (func $fn_12122 (type 1) (param i32) (result i32)
    i32.const 46034)
  ;; Function 12123
  ;; Public source: portable::cmpeq_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 710
  (func $fn_12123 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.eq
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.eq
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.eq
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
  ;; Function 12124
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::~SmallPathOp() | match: exact
  ;; Initial table slot: 8461
  (func $fn_12124 (type 0) (param i32)
    local.get 0
    call $fn_6176
    call $free)
  ;; Function 12125
  ;; Initial table slot: 8456
  (func $fn_12125 (type 1) (param i32) (result i32)
    i32.const 51557)
  ;; Function 12126
  ;; Public source: skgpu::ganesh::SmallPathRenderer::onDrawPath(skgpu::ganesh::PathRenderer::DrawPathArgs const&) | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: close
  ;; Initial table slot: 8458
  (func $fn_12126 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    i32.load offset=16
    local.tee 0
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 48
      i32.add
      local.get 2
      i32.const 55023
      call $fn_236
      local.tee 0
      call $fn_352
      local.get 0
      call $fn_209
      drop
    end
    local.get 1
    i32.load offset=24
    local.set 3
    local.get 1
    i32.load offset=8
    local.set 5
    local.get 1
    i32.load8_u offset=36
    local.set 6
    local.get 1
    i32.load offset=4
    local.set 4
    local.get 2
    local.get 1
    i32.load offset=28
    call $fn_915
    local.set 0
    local.get 2
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=216
    local.get 2
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=200 align=8
    local.get 2
    local.get 3
    v128.load align=4
    v128.store offset=184 align=8
    local.get 2
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=224 align=8
    block (result i32)  ;; label = @1
      local.get 4
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 312
        call $allocate_or_abort_207
        i32.const 0
        local.get 2
        i32.const 224
        i32.add
        local.get 0
        local.get 2
        i32.const 184
        i32.add
        local.get 6
        i32.const 1
        i32.and
        local.get 5
        call $fn_6178
        br 1 (;@1;)
      end
      i32.const 328
      call $allocate_or_abort_207
      local.tee 3
      local.get 3
      i32.const 312
      i32.add
      local.get 4
      call $fn_488
      local.get 2
      i32.const 224
      i32.add
      local.get 0
      local.get 2
      i32.const 184
      i32.add
      local.get 6
      i32.const 1
      i32.and
      local.get 5
      call $fn_6178
    end
    local.set 4
    local.get 0
    i32.load offset=176
    if  ;; label = @1
      local.get 0
      i32.load offset=136
      local.tee 3
      local.get 0
      i32.const 140
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 3
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=176
      local.get 0
      i32.const 0
      i32.store offset=136
    end
    local.get 0
    i32.load8_u offset=132
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 124
      i32.add
      call $fn_217
      drop
    end
    local.get 0
    i32.load offset=108
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      local.tee 3
      local.get 0
      i32.const 88
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 3
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=108
      local.get 0
      i32.const 0
      i32.store offset=84
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 3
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
    local.get 1
    i32.load offset=16
    local.set 0
    local.get 1
    i32.load offset=12
    local.get 2
    i32.const 0
    i32.store offset=16
    local.get 0
    local.get 4
    local.get 2
    call $fn_454
    block  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=16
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
    i32.const 240
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 12127
  ;; Public source: skgpu::ganesh::SmallPathRenderer::onCanDrawPath(skgpu::ganesh::PathRenderer::CanDrawPathArgs const&) const | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: exact
  ;; Initial table slot: 8459
  (func $fn_12127 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 i32 i32 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      i32.load offset=12
      i32.load8_u offset=11
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      call $fn_861
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.tee 5
      i32.const 56
      i32.add
      call $fn_263
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=72
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=28
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.tee 5
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      local.get 5
      i32.load8_u offset=55
      local.get 5
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      select
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 32
      i32.add
      local.get 5
      call $fn_3348
      local.get 0
      i64.const 4575657222473777152
      i64.store offset=24
      local.get 1
      i32.load offset=12
      local.tee 5
      i32.load offset=36
      local.tee 6
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 5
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
        local.tee 6
        i32.store offset=36
      end
      block (result f32)  ;; label = @2
        local.get 6
        i32.const 8
        i32.and
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 0
          f32.load offset=32
          local.get 0
          f32.load offset=40
          f32.lt
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          f32.load offset=36
          local.get 0
          f32.load offset=44
          f32.lt
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=12
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 0
          i32.const 8
          i32.add
          local.get 0
          i32.const 32
          i32.add
          call $fn_259
          drop
          local.get 0
          local.get 0
          i32.const 16
          i32.add
          v128.load64_zero
          local.get 0
          v128.load64_zero offset=8
          f32x4.sub
          local.get 0
          v128.load64_zero offset=40
          local.get 0
          v128.load64_zero offset=32
          f32x4.sub
          f32x4.div
          local.tee 7
          f32x4.extract_lane 1
          local.tee 2
          local.get 7
          f32x4.extract_lane 0
          local.tee 3
          local.get 2
          local.get 3
          f32.gt
          select
          f32.store offset=28
          local.get 2
          local.get 3
          local.get 2
          local.get 3
          f32.lt
          select
          br 1 (;@2;)
        end
        i32.const 0
        local.set 6
        local.get 1
        i32.load offset=12
        local.get 0
        i32.const 24
        i32.add
        call $fn_2569
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=24
      end
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=28
      local.tee 4
      local.get 2
      f32.div
      f32.const 0x1p+2 (;=4;)
      f32.gt
      br_if 0 (;@1;)
      i32.const 0
      i32.const 0
      i32.const 0
      i32.const 2
      local.get 2
      f32.abs
      local.get 0
      f32.load offset=44
      local.get 0
      f32.load offset=36
      f32.sub
      local.tee 2
      local.get 0
      f32.load offset=40
      local.get 0
      f32.load offset=32
      f32.sub
      local.tee 3
      local.get 2
      local.get 3
      f32.lt
      select
      f32.mul
      f32.const 0x1p-1 (;=0.5;)
      f32.lt
      select
      local.get 2
      local.get 3
      local.get 2
      local.get 3
      f32.gt
      select
      local.tee 2
      f32.const 0x1.24p+6 (;=73;)
      f32.gt
      select
      local.get 4
      f32.abs
      local.get 2
      f32.mul
      f32.const 0x1.44p+8 (;=324;)
      f32.gt
      select
      local.set 6
    end
    local.get 0
    i32.const 48
    i32.add
    global.set 0
    local.get 6)
  ;; Function 12128
  ;; Public source: portable::cmpeq_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 709
  (func $fn_12128 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.eq
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.eq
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
  ;; Function 12129
  ;; Public source: GrBitmapTextGeoProc::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/effects/GrBitmapTextGeoProc.cpp | match: close
  ;; Initial table slot: 8452
  (func $fn_12129 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load
    local.get 1
    i32.load offset=8
    local.set 8
    local.get 0
    i32.const 104
    i32.add
    local.tee 13
    local.get 1
    i32.load offset=12
    local.tee 6
    local.get 1
    i32.load offset=20
    local.tee 10
    i32.load offset=60
    call $fn_1855
    local.get 8
    local.get 10
    call $fn_597
    local.get 0
    local.get 6
    i32.const 0
    i32.const 1
    i32.const 14
    i32.const 27361
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 232
    i32.add
    local.get 6
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=96
    local.get 1
    i32.load
    local.get 1
    i32.load offset=16
    i32.load8_u offset=13
    local.set 4
    local.get 10
    i32.load offset=40
    local.set 7
    local.get 3
    local.get 10
    i32.load offset=664
    local.tee 9
    i32.store offset=144
    local.get 3
    local.get 9
    i32.store offset=148
    local.get 3
    i32.load offset=232
    local.set 9
    i32.const 92510
    i32.const 92316
    local.get 7
    i32.const 2
    i32.lt_s
    local.tee 5
    select
    i32.const 92569
    i32.const 92766
    local.get 5
    select
    local.get 4
    select
    local.get 3
    i32.const 144
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=216 align=8
    local.get 3
    i32.const 14
    i32.store8 offset=216
    local.get 1
    i32.load offset=8
    i32.const 36996
    local.get 3
    i32.const 216
    i32.add
    i32.const 0
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=224
    i32.store offset=128
    local.get 3
    local.get 9
    i32.store offset=132
    i32.const 84181
    local.get 3
    i32.const 128
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=200 align=8
    local.get 3
    i32.const 13
    i32.store8 offset=200
    local.get 1
    i32.load offset=16
    i32.load8_u offset=13
    local.set 5
    local.get 1
    i32.load offset=8
    i32.const 26080
    local.get 3
    i32.const 200
    i32.add
    i32.const 1
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=208
    i32.store offset=112
    local.get 3
    i32.const 32022
    i32.const 126303
    local.get 5
    select
    i32.store offset=116
    i32.const 93297
    local.get 3
    i32.const 112
    i32.add
    call $fn_213
    local.get 1
    i32.load offset=4
    local.tee 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=96
    local.get 5
    i32.add
    i32.const 84103
    local.get 3
    i32.const 96
    i32.add
    call $fn_213
    block  ;; label = @1
      local.get 10
      i32.load8_u offset=656
      local.tee 7
      if  ;; label = @2
        local.get 3
        i32.const 236
        i32.add
        local.get 10
        i32.load offset=648
        call $fn_236
        local.set 4
        local.get 3
        i64.const 2
        i64.store offset=180 align=4
        local.get 3
        local.get 7
        i32.store8 offset=176
        local.get 3
        i32.const 188
        i32.add
        local.get 4
        call $fn_234
        local.get 3
        i32.const 192
        i32.add
        local.tee 9
        i32.const 1853300
        i32.store
        local.get 3
        i32.const 196
        i32.add
        local.tee 11
        i32.const 1853300
        i32.store
        local.get 4
        call $fn_209
        drop
        local.get 8
        local.get 3
        i32.const 176
        i32.add
        local.get 1
        i32.load offset=24
        i32.const 0
        call $fn_525
        local.get 11
        call $fn_209
        drop
        local.get 9
        call $fn_209
        drop
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 5
      local.get 6
      local.get 1
      i32.load offset=24
      local.get 0
      i32.const 92
      i32.add
      call $fn_1617
    end
    local.get 10
    i32.load8_u offset=640
    local.set 8
    local.get 3
    i32.const 236
    i32.add
    local.get 10
    i32.load offset=632
    call $fn_236
    local.set 9
    local.get 3
    i64.const 2
    i64.store offset=180 align=4
    local.get 3
    local.get 8
    i32.store8 offset=176
    local.get 3
    i32.const 188
    i32.add
    local.get 9
    call $fn_234
    local.set 8
    local.get 3
    i32.const 192
    i32.add
    local.tee 4
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 196
    i32.add
    local.tee 7
    i32.const 1853300
    i32.store
    local.get 9
    call $fn_209
    drop
    local.get 2
    local.get 3
    i32.load offset=184
    i32.store offset=8
    local.get 2
    local.get 3
    i64.load offset=176 align=4
    i64.store align=4
    local.get 2
    i32.load offset=12
    local.tee 9
    local.get 8
    i32.load
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 11
      i32.store offset=12
      local.get 8
      local.get 9
      i32.store
    end
    local.get 2
    i32.load offset=16
    local.tee 9
    local.get 4
    i32.load
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 11
      i32.store offset=16
      local.get 4
      local.get 9
      i32.store
    end
    local.get 2
    i32.load offset=20
    local.tee 9
    local.get 7
    i32.load
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 11
      i32.store offset=20
      local.get 7
      local.get 9
      i32.store
    end
    local.get 7
    call $fn_209
    drop
    local.get 4
    call $fn_209
    drop
    local.get 8
    call $fn_209
    drop
    local.get 1
    i32.load offset=16
    local.set 4
    local.get 10
    i32.load8_u offset=640
    local.set 7
    local.get 3
    i32.const 176
    i32.add
    local.get 10
    i32.load offset=632
    call $fn_236
    local.set 8
    local.get 3
    i64.const 2
    i64.store offset=156 align=4
    local.get 3
    local.get 7
    i32.store8 offset=152
    local.get 3
    i32.const 164
    i32.add
    local.get 8
    call $fn_234
    local.set 7
    local.get 3
    i32.const 168
    i32.add
    local.tee 9
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 172
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 8
    call $fn_209
    drop
    local.get 6
    local.get 4
    local.get 2
    local.get 3
    i32.const 152
    i32.add
    local.get 10
    i32.const -64
    i32.sub
    local.get 0
    i32.const 100
    i32.add
    call $fn_884
    local.get 11
    call $fn_209
    drop
    local.get 9
    call $fn_209
    drop
    local.get 7
    call $fn_209
    drop
    block  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 6
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 6
      i32.const 2
      i32.shl
      i32.add
      i32.const 84695
      call $fn_224
      block  ;; label = @2
        local.get 10
        i32.load offset=40
        local.tee 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 3
          i32.load offset=228
          local.set 6
          local.get 2
          i32.const 1
          i32.sub
          local.set 8
          local.get 2
          i32.const 1
          i32.ne
          if  ;; label = @4
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 1
              i32.load offset=4
              local.tee 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 7
              local.get 3
              local.get 3
              i32.load offset=212
              i32.store offset=80
              local.get 3
              i32.const 39174
              i32.store offset=88
              local.get 3
              local.get 2
              i32.store offset=84
              local.get 4
              local.get 7
              i32.add
              i32.const 115158
              local.get 3
              i32.const 80
              i32.add
              call $fn_213
              local.get 1
              i32.load offset=4
              local.tee 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.get 1
              i32.load offset=32
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 6
              call $fn_940
              local.get 1
              i32.load offset=4
              local.tee 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 4
              i32.load offset=300
              local.tee 7
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 7
              local.get 4
              i32.load offset=88
              i32.ge_s
              br_if 4 (;@1;)
              local.get 4
              i32.load offset=84
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              i32.const 114692
              call $fn_224
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 4
          local.get 3
          i32.const 39174
          i32.store offset=64
          local.get 2
          local.get 4
          i32.add
          i32.const 115183
          local.get 3
          i32.const -64
          i32.sub
          call $fn_213
          local.get 1
          i32.load offset=4
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.get 1
          i32.load offset=32
          local.get 8
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 6
          call $fn_940
          local.get 1
          i32.load offset=4
          local.tee 2
          local.get 2
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 6
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 6
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          i32.const 23760
          call $fn_224
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 6
        local.get 3
        i32.const 39174
        i32.store offset=48
        local.get 2
        local.get 6
        i32.add
        i32.const 100012
        local.get 3
        i32.const 48
        i32.add
        call $fn_213
      end
      local.get 0
      i32.load8_u offset=124
      local.get 0
      i32.load8_u offset=125
      i32.const 1
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=126
      i32.const 5
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=127
      i32.const 2
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=128
      i32.const 6
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=129
      i32.const 3
      i32.shl
      i32.or
      local.get 0
      i32.load8_u offset=130
      i32.const 4
      i32.shl
      i32.or
      i32.const 255
      i32.and
      if  ;; label = @2
        local.get 5
        local.get 5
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
        i32.const 115206
        call $fn_224
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.set 0
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 12
        i32.add
        local.tee 2
        i32.const 1853300
        i32.store
        local.get 0
        local.get 2
        i32.const 39174
        local.get 13
        call $fn_1859
        block  ;; label = @3
          local.get 0
          i32.load offset=300
          local.tee 8
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 8
            local.get 0
            i32.load offset=88
            i32.lt_s
            br_if 1 (;@3;)
          end
          unreachable
        end
        local.get 0
        i32.load offset=84
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        i32.load
        i32.const 8
        i32.add
        call $fn_224
        local.get 2
        call $fn_209
        drop
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 5
        local.get 5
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
        i32.const 104767
        call $fn_224
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.set 0
      block  ;; label = @2
        local.get 10
        i32.load offset=680
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.load offset=24
          local.tee 2
          i32.store offset=20
          local.get 3
          local.get 2
          i32.store offset=16
          local.get 0
          i32.const 84711
          local.get 3
          i32.const 16
          i32.add
          call $fn_213
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 3
          local.get 1
          i32.load offset=28
          i32.store
          local.get 5
          i32.add
          i32.const 100028
          local.get 3
          call $fn_213
          br 1 (;@2;)
        end
        local.get 3
        local.get 1
        i32.load offset=28
        i32.store offset=32
        local.get 0
        i32.const 84674
        local.get 3
        i32.const 32
        i32.add
        call $fn_213
      end
      local.get 3
      i32.const 240
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12130
  ;; Public source: GrBitmapTextGeoProc::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/effects/GrBitmapTextGeoProc.cpp | match: exact
  ;; Initial table slot: 8451
  (func $fn_12130 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    local.get 3
    i32.const 44
    i32.add
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        f32.load offset=56
        local.get 0
        f32.load offset=36
        f32.ne
        br_if 0 (;@2;)
        local.get 4
        f32.load
        local.get 0
        f32.load offset=24
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=48
        local.get 0
        f32.load offset=28
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=52
        local.get 0
        f32.load offset=32
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 3
      i32.load8_u offset=656
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=92
      i32.const 1
      local.get 4
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
      local.get 0
      local.get 4
      v128.load align=4
      v128.store offset=24 align=4
    end
    local.get 3
    i32.load offset=112
    local.set 4
    block  ;; label = @1
      local.get 3
      i32.load offset=108
      local.tee 5
      local.get 0
      i32.load offset=40
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=44
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=96
      f32.const 0x1p+0 (;=1;)
      local.get 5
      f32.convert_i32_s
      f32.div
      f32.const 0x1p+0 (;=1;)
      local.get 4
      f32.convert_i32_s
      f32.div
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 30)
      local.get 0
      local.get 3
      i64.load offset=108 align=4
      i64.store offset=40 align=4
    end
    local.get 1
    local.get 2
    local.get 0
    i32.const 100
    i32.add
    local.get 3
    i32.const -64
    i32.sub
    local.get 0
    i32.const 48
    i32.add
    call $fn_767
    local.get 3
    i32.load offset=60
    local.set 2
    local.get 0
    i32.load8_u offset=125
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=104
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
    i32.load8_u offset=126
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=108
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
    i32.load8_u offset=127
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=112
      local.get 2
      i32.const 72
      i32.add
      local.get 1
      i32.load
      i32.load offset=76
      call_indirect (type 4)
    end
    local.get 0
    i32.load8_u offset=128
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=116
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
    i32.load8_u offset=129
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=120
      i32.const 7
      local.get 2
      i32.const 44
      i32.add
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 6)
    end)
  ;; Function 12131
  ;; Initial table slot: 8449
  (func $fn_12131 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.const 7
    i32.shl
    i32.add
    i32.const 120
    i32.add)
  ;; Function 12132
  ;; Initial table slot: 8446
  (func $fn_12132 (type 1) (param i32) (result i32)
    i32.const 28409)
  ;; Function 12133
  ;; Initial table slot: 8445
  (func $fn_12133 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1847544
    i32.store
    local.get 0
    i32.const 520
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
    i32.const 392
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
    i32.const 264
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
    i32.const 136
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
    block  ;; label = @1
      local.get 0
      i32.load offset=60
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
    call $fn_676)
  ;; Function 12134
  ;; Initial table slot: 8444
  (func $fn_12134 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1847544
    i32.store
    local.get 0
    i32.const 520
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
    i32.const 392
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
    i32.const 264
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
    i32.const 136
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
    block  ;; label = @1
      local.get 0
      i32.load offset=60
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
  ;; Function 12135
  ;; Public source: GrBitmapTextGeoProc::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/effects/GrBitmapTextGeoProc.cpp | match: exact
  ;; Initial table slot: 8448
  (func $fn_12135 (type 3) (param i32 i32) (result i32)
    i32.const 140
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 140
    memory.fill
    local.get 0
    i32.const 1847576
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i64.const -1
    i64.store offset=92 align=4
    local.get 0
    i64.const -1
    i64.store offset=40 align=4
    local.get 0
    i64.const -1
    i64.store offset=100 align=4
    local.get 0
    i64.const -1
    i64.store offset=108 align=4
    local.get 0
    i64.const -1
    i64.store offset=116 align=4
    local.get 0
    i32.const 0
    i32.store offset=124
    local.get 0
    i32.const 0
    i32.store offset=127 align=1
    local.get 0
    i32.const 872804
    v128.load align=4
    v128.store offset=24 align=4
    local.get 0)
  ;; Function 12136
  ;; Public source: GrBitmapTextGeoProc::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrBitmapTextGeoProc.cpp | match: exact
  ;; Initial table slot: 8447
  (func $fn_12136 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    i32.load8_u offset=104
    local.set 4
    local.get 3
    i32.const 5
    i32.store offset=60
    local.get 3
    i32.const 70903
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
    local.get 3
    i32.const 32
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load offset=680
    local.set 4
    local.get 3
    i32.const 10
    i32.store offset=52
    local.get 3
    i32.const 32136
    i32.store offset=48
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=48 align=4
    i64.store offset=24
    local.get 2
    i32.const 2
    local.get 4
    local.get 3
    i32.const 24
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.const -64
    i32.sub
    local.set 5
    local.get 0
    i32.load offset=100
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
          i32.store offset=100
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
          i32.store offset=100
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
        i32.store offset=100
      end
      i32.const 3
      i32.const 2
      local.get 4
      i32.const 8
      i32.and
      select
    end
    local.set 1
    local.get 3
    i32.const 15
    i32.store offset=44
    local.get 3
    i32.const 60002
    i32.store offset=40
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 3
    local.get 3
    i64.load offset=40 align=4
    i64.store offset=16
    local.get 2
    i32.const 2
    local.get 1
    local.get 3
    i32.const 16
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load offset=40
    local.set 1
    local.get 3
    i32.const 11
    i32.store offset=60
    local.get 3
    i32.const 35854
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store offset=8
    local.get 2
    i32.const 32
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load offset=60
    call $fn_2205
    local.set 0
    local.get 3
    i32.const 15
    i32.store offset=60
    local.get 3
    i32.const 49982
    i32.store offset=56
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=56 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 0
    local.get 3
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12137
  ;; Public source: portable::cmpeq_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 708
  (func $fn_12137 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.eq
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
  ;; Function 12138
  ;; Public source: GrDistanceFieldLCDTextGeoProc::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: close
  ;; Initial table slot: 8443
  (func $fn_12138 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load
    local.set 6
    local.get 1
    i32.load offset=12
    local.set 13
    local.get 1
    i32.load offset=8
    local.tee 9
    local.get 1
    i32.load offset=20
    local.tee 7
    call $fn_597
    local.get 0
    local.get 13
    i32.const 0
    i32.const 1
    i32.const 14
    i32.const 27342
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 540
    i32.add
    local.get 13
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=92
    local.get 1
    i32.load offset=4
    local.tee 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 8
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=432
    local.get 5
    local.get 8
    i32.add
    i32.const 119344
    local.get 3
    i32.const 432
    i32.add
    call $fn_213
    local.get 7
    i32.load8_u offset=644
    local.set 10
    local.get 3
    i32.const 472
    i32.add
    local.tee 14
    local.get 7
    i32.load offset=636
    call $fn_236
    local.set 8
    local.get 3
    i64.const 2
    i64.store offset=516 align=4
    local.get 3
    local.get 10
    i32.store8 offset=512
    local.get 3
    i32.const 524
    i32.add
    local.tee 12
    local.get 8
    call $fn_234
    local.get 3
    i32.const 528
    i32.add
    local.tee 10
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 532
    i32.add
    local.tee 4
    i32.const 1853300
    i32.store
    local.get 8
    call $fn_209
    drop
    local.get 9
    local.get 3
    i32.const 512
    i32.add
    local.tee 15
    local.get 1
    i32.load offset=24
    i32.const 0
    call $fn_525
    local.get 4
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 7
    i32.load8_u offset=628
    local.set 8
    local.get 14
    local.get 7
    i32.load offset=620
    call $fn_236
    local.set 11
    local.get 3
    i64.const 2
    i64.store offset=516 align=4
    local.get 3
    local.get 8
    i32.store8 offset=512
    local.get 12
    local.get 11
    call $fn_234
    local.set 8
    local.get 10
    i32.const 1853300
    i32.store
    local.get 4
    i32.const 1853300
    i32.store
    local.get 11
    call $fn_209
    drop
    local.get 2
    local.get 3
    i32.load offset=520
    i32.store offset=8
    local.get 2
    local.get 3
    i64.load offset=512 align=4
    i64.store align=4
    local.get 2
    i32.load offset=12
    local.tee 11
    local.get 8
    i32.load
    local.tee 12
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 12
      i32.store offset=12
      local.get 8
      local.get 11
      i32.store
    end
    local.get 2
    i32.load offset=16
    local.tee 11
    local.get 10
    i32.load
    local.tee 12
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 12
      i32.store offset=16
      local.get 10
      local.get 11
      i32.store
    end
    local.get 2
    i32.load offset=20
    local.tee 11
    local.get 4
    i32.load
    local.tee 12
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 12
      i32.store offset=20
      local.get 4
      local.get 11
      i32.store
    end
    local.get 4
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    local.get 8
    call $fn_209
    drop
    local.get 1
    i32.load offset=16
    local.set 10
    local.get 7
    i32.load8_u offset=628
    local.set 4
    local.get 15
    local.get 7
    i32.load offset=620
    call $fn_236
    local.set 8
    local.get 3
    i64.const 2
    i64.store offset=492 align=4
    local.get 3
    local.get 4
    i32.store8 offset=488
    local.get 3
    i32.const 500
    i32.add
    local.get 8
    call $fn_234
    local.get 3
    i32.const 504
    i32.add
    local.tee 11
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 508
    i32.add
    local.tee 12
    i32.const 1853300
    i32.store
    local.get 8
    call $fn_209
    drop
    local.get 6
    local.get 13
    local.get 10
    local.get 2
    local.get 3
    i32.const 488
    i32.add
    local.get 7
    i32.const 568
    i32.add
    local.get 0
    i32.const 96
    i32.add
    call $fn_884
    local.get 12
    call $fn_209
    drop
    local.get 11
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 1
    i32.load
    local.get 1
    i32.load offset=16
    i32.load8_u offset=13
    local.set 8
    local.get 7
    i32.load offset=40
    local.set 10
    local.get 3
    local.get 7
    i32.load offset=652
    local.tee 4
    i32.store offset=416
    local.get 3
    local.get 4
    i32.store offset=420
    local.get 3
    i32.load offset=540
    local.set 4
    i32.const 92510
    i32.const 92316
    local.get 10
    i32.const 2
    i32.lt_s
    local.tee 2
    select
    i32.const 92569
    i32.const 92766
    local.get 2
    select
    local.get 8
    select
    local.get 3
    i32.const 416
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=512 align=8
    local.get 3
    i32.const 14
    i32.store8 offset=512
    local.get 1
    i32.load offset=8
    i32.const 36996
    local.get 15
    i32.const 0
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=520
    i32.store offset=400
    local.get 3
    local.get 4
    i32.store offset=404
    i32.const 84181
    local.get 3
    i32.const 400
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=472 align=8
    local.get 3
    i32.const 13
    i32.store8 offset=472
    local.get 1
    i32.load offset=16
    i32.load8_u offset=13
    local.set 2
    local.get 1
    i32.load offset=8
    i32.const 26080
    local.get 14
    i32.const 1
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=480
    i32.store offset=384
    local.get 3
    i32.const 32022
    i32.const 126303
    local.get 2
    select
    i32.store offset=388
    i32.const 93297
    local.get 3
    i32.const 384
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=456 align=8
    local.get 3
    i32.const 14
    i32.store8 offset=456
    local.get 1
    i32.load offset=8
    i32.const 36977
    local.get 3
    i32.const 456
    i32.add
    i32.const 0
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=464
    i32.store offset=368
    i32.const 83160
    local.get 3
    i32.const 368
    i32.add
    call $fn_213
    local.get 3
    i32.const 0
    i32.store offset=452
    local.get 3
    i64.const 0
    i64.store offset=444 align=4
    local.get 3
    i32.const 13
    i32.store8 offset=440
    local.get 9
    i32.const 69405
    local.get 3
    i32.const 440
    i32.add
    i32.const 0
    call $fn_431
    local.get 7
    i32.load offset=668
    local.set 2
    local.get 3
    local.get 3
    i32.load offset=448
    i32.store offset=352
    local.get 3
    local.get 3
    i32.load offset=540
    i32.store offset=356
    local.get 6
    i32.const 90057
    i32.const 90073
    local.get 2
    i32.const 16
    i32.and
    local.tee 8
    select
    i32.const 90088
    i32.const 90104
    local.get 8
    select
    local.get 2
    i32.const 32
    i32.and
    select
    local.get 3
    i32.const 352
    i32.add
    call $fn_213
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 7
    i32.load offset=668
    local.set 8
    local.get 3
    local.get 3
    i32.load offset=524
    i32.store offset=336
    local.get 5
    i32.add
    i32.const 119234
    local.get 3
    i32.const 336
    i32.add
    call $fn_213
    local.get 8
    i32.const 1
    i32.and
    local.set 10
    block  ;; label = @1
      block  ;; label = @2
        local.get 8
        i32.const 3
        i32.and
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 1
          i32.load offset=16
          i32.load8_u offset=83
          local.set 4
          local.get 3
          local.get 3
          i32.load offset=468
          i32.store offset=176
          local.get 5
          i32.add
          i32.const 102229
          i32.const 102376
          local.get 4
          select
          local.get 3
          i32.const 176
          i32.add
          call $fn_213
          local.get 5
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.set 2
          local.get 3
          i32.load offset=452
          local.set 4
          local.get 7
          i32.load8_u offset=668
          i32.const 32
          i32.and
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.store offset=160
            local.get 2
            i32.const 94247
            local.get 3
            i32.const 160
            i32.add
            call $fn_213
            br 2 (;@2;)
          end
          local.get 3
          local.get 4
          i32.store offset=144
          local.get 2
          i32.const 101003
          local.get 3
          i32.const 144
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 10
        if  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.set 2
          local.get 3
          i32.load offset=468
          local.set 4
          block  ;; label = @4
            local.get 1
            i32.load offset=16
            i32.load8_u offset=83
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.store offset=272
              local.get 2
              i32.const 94292
              local.get 3
              i32.const 272
              i32.add
              call $fn_213
              local.get 5
              local.get 5
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.set 2
              local.get 3
              i32.load offset=452
              local.set 4
              local.get 7
              i32.load8_u offset=668
              i32.const 32
              i32.and
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.store offset=256
                local.get 2
                i32.const 86230
                local.get 3
                i32.const 256
                i32.add
                call $fn_213
                br 2 (;@4;)
              end
              local.get 3
              local.get 4
              i32.store offset=240
              local.get 2
              i32.const 93567
              local.get 3
              i32.const 240
              i32.add
              call $fn_213
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.store offset=320
            local.get 2
            i32.const 94319
            local.get 3
            i32.const 320
            i32.add
            call $fn_213
            local.get 5
            local.get 5
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.set 2
            local.get 3
            i32.load offset=452
            local.set 4
            local.get 7
            i32.load8_u offset=668
            i32.const 32
            i32.and
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.store offset=304
              local.get 2
              i32.const 93616
              local.get 3
              i32.const 304
              i32.add
              call $fn_213
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.store offset=288
            local.get 2
            i32.const 86230
            local.get 3
            i32.const 288
            i32.add
            call $fn_213
          end
          local.get 5
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 97506
          call $fn_224
          br 1 (;@2;)
        end
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=468
        i32.store offset=224
        local.get 5
        i32.add
        i32.const 119251
        local.get 3
        i32.const 224
        i32.add
        call $fn_213
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 102621
        call $fn_224
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.set 2
        local.get 3
        i32.load offset=452
        local.set 4
        local.get 7
        i32.load8_u offset=668
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.store offset=208
          local.get 2
          i32.const 94799
          local.get 3
          i32.const 208
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 3
        local.get 4
        i32.store offset=192
        local.get 2
        i32.const 101837
        local.get 3
        i32.const 192
        i32.add
        call $fn_213
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      i32.const 85775
      call $fn_224
      block  ;; label = @2
        local.get 7
        i32.load offset=40
        local.tee 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 7
          i32.const 1
          i32.sub
          local.set 14
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 6
            local.get 3
            local.get 3
            i32.load offset=484
            i32.store offset=128
            local.get 3
            local.get 2
            i32.store offset=132
            local.get 4
            local.get 6
            i32.add
            i32.const 23889
            local.get 3
            i32.const 128
            i32.add
            call $fn_213
            local.get 1
            i32.load offset=4
            local.tee 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 6
            local.get 3
            i32.const 63187
            i32.store offset=112
            local.get 4
            local.get 6
            i32.add
            i32.const 115090
            local.get 3
            i32.const 112
            i32.add
            call $fn_213
            local.get 1
            i32.load offset=4
            local.tee 4
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.get 2
            i32.const 2
            i32.shl
            local.tee 4
            local.get 1
            i32.load offset=32
            i32.add
            i32.load
            i32.const 27320
            call $fn_940
            local.get 1
            i32.load offset=4
            local.tee 6
            local.get 6
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 6
            i32.load offset=300
            local.tee 9
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 9
            local.get 6
            i32.load offset=88
            i32.ge_s
            br_if 3 (;@1;)
            local.get 6
            i32.load offset=84
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            i32.const 84964
            call $fn_224
            local.get 1
            i32.load offset=4
            local.tee 6
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 9
            local.get 3
            i32.const 30894
            i32.store offset=100
            local.get 3
            i32.const 27320
            i32.store offset=96
            local.get 6
            local.get 9
            i32.add
            i32.const 84113
            local.get 3
            i32.const 96
            i32.add
            call $fn_213
            local.get 1
            i32.load offset=4
            local.tee 6
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 9
            local.get 3
            i32.const 63187
            i32.store offset=80
            local.get 6
            local.get 9
            i32.add
            i32.const 115140
            local.get 3
            i32.const 80
            i32.add
            call $fn_213
            local.get 1
            i32.load offset=4
            local.tee 6
            local.get 6
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.get 1
            i32.load offset=32
            local.get 4
            i32.add
            i32.load
            i32.const 64886
            call $fn_940
            local.get 1
            i32.load offset=4
            local.tee 6
            local.get 6
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 6
            i32.load offset=300
            local.tee 9
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 9
            local.get 6
            i32.load offset=88
            i32.ge_s
            br_if 3 (;@1;)
            local.get 6
            i32.load offset=84
            local.get 9
            i32.const 2
            i32.shl
            i32.add
            i32.const 84964
            call $fn_224
            local.get 1
            i32.load offset=4
            local.tee 6
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 9
            local.get 3
            i32.const 30894
            i32.store offset=68
            local.get 3
            i32.const 27320
            i32.store offset=64
            local.get 6
            local.get 9
            i32.add
            i32.const 84158
            local.get 3
            i32.const -64
            i32.sub
            call $fn_213
            local.get 1
            i32.load offset=4
            local.tee 6
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 9
            local.get 3
            i32.const 63187
            i32.store offset=48
            local.get 6
            local.get 9
            i32.add
            i32.const 115066
            local.get 3
            i32.const 48
            i32.add
            call $fn_213
            local.get 1
            i32.load offset=4
            local.tee 6
            local.get 6
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.get 1
            i32.load offset=32
            local.get 4
            i32.add
            i32.load
            i32.const 64886
            call $fn_940
            local.get 1
            i32.load offset=4
            local.tee 4
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 4
            i32.load offset=300
            local.tee 6
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 6
            local.get 4
            i32.load offset=88
            i32.ge_s
            br_if 3 (;@1;)
            local.get 4
            i32.load offset=84
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.const 84964
            call $fn_224
            local.get 1
            i32.load offset=4
            local.tee 4
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.tee 4
            i32.load offset=300
            local.tee 6
            i32.const 0
            i32.ge_s
            local.get 6
            local.get 4
            i32.load offset=88
            i32.lt_s
            i32.and
            local.set 9
            block (result i32)  ;; label = @5
              local.get 2
              local.get 14
              i32.lt_s
              if  ;; label = @6
                local.get 9
                i32.eqz
                br_if 5 (;@1;)
                i32.const 114694
                br 1 (;@5;)
              end
              local.get 9
              i32.eqz
              br_if 4 (;@1;)
              i32.const 23794
            end
            local.set 9
            local.get 4
            i32.load offset=84
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            local.get 9
            call $fn_224
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 7
        local.get 3
        i32.const 63187
        i32.store offset=32
        local.get 2
        local.get 7
        i32.add
        i32.const 100055
        local.get 3
        i32.const 32
        i32.add
        call $fn_213
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 7
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 7
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 7
      i32.const 2
      i32.shl
      i32.add
      i32.const 103604
      call $fn_224
      local.get 3
      i32.const 0
      i32.store offset=436
      local.get 0
      local.get 13
      i32.const 0
      i32.const 2
      i32.const 22
      i32.const 28792
      i32.const 1
      i32.const 0
      local.get 3
      i32.const 436
      i32.add
      local.get 13
      i32.load
      i32.load offset=52
      call_indirect (type 15)
      i32.store offset=88
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 3
      i32.load offset=436
      i32.store offset=16
      local.get 5
      i32.add
      i32.const 83627
      local.get 3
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
      i32.const 85279
      call $fn_224
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.tee 2
      i32.add
      local.tee 7
      i32.load offset=300
      local.tee 0
      i32.const 0
      i32.ge_s
      local.get 0
      local.get 7
      i32.load offset=88
      i32.lt_s
      i32.and
      local.set 13
      block (result i32)  ;; label = @2
        local.get 10
        if  ;; label = @3
          local.get 13
          i32.eqz
          br_if 2 (;@1;)
          i32.const 95726
          br 1 (;@2;)
        end
        local.get 13
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        i32.load offset=84
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        i32.const 102856
        call $fn_224
        local.get 5
        local.get 5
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
        i32.const 97308
        call $fn_224
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.tee 2
        i32.add
        local.tee 7
        i32.load offset=300
        local.tee 0
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 7
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        i32.const 97543
      end
      local.set 7
      local.get 2
      local.get 5
      i32.add
      i32.load offset=84
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.get 7
      call $fn_224
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store
      local.get 5
      i32.add
      i32.const 100820
      i32.const 100742
      local.get 8
      i32.const 64
      i32.and
      select
      local.get 3
      call $fn_213
      local.get 3
      i32.const 544
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12139
  ;; Public source: GrDistanceFieldLCDTextGeoProc::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8442
  (func $fn_12139 (type 6) (param i32 i32 i32 i32)
    (local f32 f32 f32 i32 i32)
    local.get 3
    f32.load offset=616
    local.set 4
    local.get 3
    f32.load offset=612
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        f32.load offset=608
        local.tee 6
        local.get 0
        f32.load offset=24
        f32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        f32.load offset=28
        f32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        f32.load offset=32
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=88
      local.get 6
      local.get 5
      local.get 4
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 80)
      local.get 0
      local.get 4
      f32.store offset=32
      local.get 0
      local.get 5
      f32.store offset=28
      local.get 0
      local.get 6
      f32.store offset=24
    end
    local.get 3
    i32.load offset=564
    local.set 7
    block  ;; label = @1
      local.get 3
      i32.load offset=560
      local.tee 8
      local.get 0
      i32.load offset=36
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=92
      f32.const 0x1p+0 (;=1;)
      local.get 8
      f32.convert_i32_s
      f32.div
      f32.const 0x1p+0 (;=1;)
      local.get 7
      f32.convert_i32_s
      f32.div
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 30)
      local.get 0
      local.get 3
      i64.load offset=560
      i64.store offset=36 align=4
    end
    local.get 1
    local.get 2
    local.get 0
    i32.const 96
    i32.add
    local.get 3
    i32.const 568
    i32.add
    local.get 0
    i32.const 44
    i32.add
    call $fn_767)
  ;; Function 12140
  ;; Public source: GrDistanceFieldPathGeoProc::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: close
  ;; Initial table slot: 8440
  (func $fn_12140 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load
    local.get 1
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load offset=12
    local.set 12
    local.get 1
    i32.load offset=8
    local.tee 8
    local.get 1
    i32.load offset=20
    local.tee 4
    call $fn_597
    local.get 0
    local.get 12
    i32.const 0
    i32.const 1
    i32.const 14
    i32.const 27342
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 264
    i32.add
    local.get 12
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=80
    local.get 1
    i32.load
    local.get 1
    i32.load offset=16
    i32.load8_u offset=13
    local.set 7
    local.get 4
    i32.load offset=40
    local.set 9
    local.get 3
    local.get 4
    i32.load offset=640
    local.tee 13
    i32.store offset=160
    local.get 3
    local.get 13
    i32.store offset=164
    local.get 3
    i32.load offset=264
    local.set 13
    i32.const 92510
    i32.const 92316
    local.get 9
    i32.const 2
    i32.lt_s
    local.tee 5
    select
    i32.const 92569
    i32.const 92766
    local.get 5
    select
    local.get 7
    select
    local.get 3
    i32.const 160
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=248 align=8
    local.get 3
    i32.const 14
    i32.store8 offset=248
    local.get 1
    i32.load offset=8
    i32.const 36996
    local.get 3
    i32.const 248
    i32.add
    i32.const 0
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=256
    i32.store offset=144
    local.get 3
    local.get 13
    i32.store offset=148
    i32.const 84181
    local.get 3
    i32.const 144
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=232 align=8
    local.get 3
    i32.const 13
    i32.store8 offset=232
    local.get 1
    i32.load offset=16
    i32.load8_u offset=13
    local.set 5
    local.get 1
    i32.load offset=8
    i32.const 26080
    local.get 3
    i32.const 232
    i32.add
    local.tee 13
    i32.const 1
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=240
    i32.store offset=128
    local.get 3
    i32.const 32022
    i32.const 126303
    local.get 5
    select
    i32.store offset=132
    i32.const 93297
    local.get 3
    i32.const 128
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=216 align=8
    local.get 3
    i32.const 14
    i32.store8 offset=216
    local.get 1
    i32.load offset=8
    i32.const 36977
    local.get 3
    i32.const 216
    i32.add
    i32.const 0
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=224
    i32.store offset=112
    i32.const 83160
    local.get 3
    i32.const 112
    i32.add
    call $fn_213
    local.get 6
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=96
    local.get 6
    i32.add
    i32.const 84103
    local.get 3
    i32.const 96
    i32.add
    call $fn_213
    local.get 4
    i32.load8_u offset=632
    local.set 7
    local.get 3
    i32.const 268
    i32.add
    local.tee 10
    local.get 4
    i32.load offset=624
    call $fn_236
    local.set 5
    local.get 3
    i64.const 2
    i64.store offset=196 align=4
    local.get 3
    local.get 7
    i32.store8 offset=192
    local.get 3
    i32.const 204
    i32.add
    local.tee 11
    local.get 5
    call $fn_234
    local.get 3
    i32.const 208
    i32.add
    local.tee 7
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 212
    i32.add
    local.tee 9
    i32.const 1853300
    i32.store
    local.get 5
    call $fn_209
    drop
    local.get 8
    local.get 3
    i32.const 192
    i32.add
    local.get 1
    i32.load offset=24
    i32.const 0
    call $fn_525
    local.get 9
    call $fn_209
    drop
    local.get 7
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 4
    i32.load8_u offset=616
    local.set 5
    local.get 10
    local.get 4
    i32.load offset=608
    call $fn_236
    local.set 8
    local.get 3
    i64.const 2
    i64.store offset=196 align=4
    local.get 3
    local.get 5
    i32.store8 offset=192
    local.get 11
    local.get 8
    call $fn_234
    local.set 5
    local.get 7
    i32.const 1853300
    i32.store
    local.get 9
    i32.const 1853300
    i32.store
    local.get 8
    call $fn_209
    drop
    local.get 2
    local.get 3
    i32.load offset=200
    i32.store offset=8
    local.get 2
    local.get 3
    i64.load offset=192 align=4
    i64.store align=4
    local.get 2
    i32.const 12
    i32.add
    local.tee 8
    i32.load
    local.tee 10
    local.get 5
    i32.load
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 8
      local.get 11
      i32.store
      local.get 5
      local.get 10
      i32.store
    end
    local.get 2
    i32.const 16
    i32.add
    local.tee 10
    i32.load
    local.tee 11
    local.get 7
    i32.load
    local.tee 14
    i32.ne
    if  ;; label = @1
      local.get 10
      local.get 14
      i32.store
      local.get 7
      local.get 11
      i32.store
    end
    local.get 2
    i32.const 20
    i32.add
    local.tee 11
    i32.load
    local.tee 14
    local.get 9
    i32.load
    local.tee 16
    i32.ne
    if  ;; label = @1
      local.get 11
      local.get 16
      i32.store
      local.get 9
      local.get 14
      i32.store
    end
    local.get 9
    call $fn_209
    drop
    local.get 7
    call $fn_209
    drop
    local.get 5
    call $fn_209
    drop
    local.get 1
    i32.load offset=16
    local.set 9
    local.get 3
    local.get 2
    i32.load offset=8
    i32.store offset=176
    local.get 3
    local.get 2
    i64.load align=4
    i64.store offset=168
    local.get 3
    i32.const 180
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 8
      i32.load
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 7
    local.get 5
    i32.store
    local.get 7
    local.set 8
    local.get 3
    i32.const 184
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 10
      i32.load
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 7
    local.get 5
    i32.store
    local.get 7
    local.set 10
    local.get 3
    i32.const 188
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 11
      i32.load
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 7
    local.get 5
    i32.store
    local.get 12
    local.get 9
    local.get 2
    local.get 3
    i32.const 168
    i32.add
    local.get 4
    i32.const 44
    i32.add
    local.get 0
    i32.const 68
    i32.add
    call $fn_884
    local.get 7
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    local.get 8
    call $fn_209
    drop
    local.get 6
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 3
    local.get 3
    i32.load offset=260
    i32.store offset=80
    local.get 6
    i32.add
    i32.const 83643
    local.get 3
    i32.const 80
    i32.add
    call $fn_213
    block  ;; label = @1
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
      i32.const 84695
      call $fn_224
      local.get 1
      local.get 4
      i32.load offset=40
      local.get 13
      call $fn_6183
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
      i32.const 99897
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
      i32.const 85279
      call $fn_224
      block  ;; label = @2
        local.get 4
        i32.load offset=656
        local.tee 0
        i32.const 3
        i32.and
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 6
          local.get 6
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.set 2
          local.get 3
          i32.load offset=228
          local.set 4
          local.get 1
          i32.load offset=16
          i32.load8_u offset=83
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.store offset=16
            local.get 2
            i32.const 104402
            local.get 3
            i32.const 16
            i32.add
            call $fn_213
            br 2 (;@2;)
          end
          local.get 3
          local.get 4
          i32.store offset=32
          local.get 2
          i32.const 104440
          local.get 3
          i32.const 32
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 0
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 6
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 1
          i32.load offset=16
          i32.load8_u offset=83
          local.set 4
          local.get 3
          local.get 3
          i32.load offset=228
          i32.store offset=64
          local.get 6
          i32.add
          i32.const 104566
          i32.const 104653
          local.get 4
          select
          local.get 3
          i32.const -64
          i32.sub
          call $fn_213
          local.get 6
          local.get 6
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 95693
          call $fn_224
          br 1 (;@2;)
        end
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 103016
        call $fn_224
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 21467
        call $fn_224
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=228
        local.tee 4
        i32.store offset=48
        local.get 3
        local.get 4
        i32.store offset=52
        local.get 6
        i32.add
        i32.const 102756
        local.get 3
        i32.const 48
        i32.add
        call $fn_213
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 97464
        call $fn_224
        local.get 6
        local.get 6
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 97543
        call $fn_224
      end
      local.get 6
      local.get 6
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 4
      i32.const 0
      i32.ge_s
      local.get 4
      local.get 2
      i32.load offset=88
      i32.lt_s
      i32.and
      local.set 12
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 64
        i32.and
        if  ;; label = @3
          local.get 12
          i32.eqz
          br_if 2 (;@1;)
          i32.const 102955
          br 1 (;@2;)
        end
        local.get 12
        i32.eqz
        br_if 1 (;@1;)
        i32.const 97147
      end
      local.set 0
      local.get 2
      i32.load offset=84
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.get 0
      call $fn_224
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
      i32.const 95760
      local.get 3
      call $fn_213
      local.get 3
      i32.const 272
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12141
  ;; Public source: GrDistanceFieldPathGeoProc::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8439
  (func $fn_12141 (type 6) (param i32 i32 i32 i32)
    (local i32)
    local.get 1
    local.get 2
    local.get 0
    i32.const 68
    i32.add
    local.get 3
    i32.const 44
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767
    local.get 3
    i32.load offset=604
    local.set 2
    block  ;; label = @1
      local.get 3
      i32.load offset=600
      local.tee 4
      local.get 0
      i32.load offset=72
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=76
        local.get 2
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=80
      f32.const 0x1p+0 (;=1;)
      local.get 4
      f32.convert_i32_s
      f32.div
      f32.const 0x1p+0 (;=1;)
      local.get 2
      f32.convert_i32_s
      f32.div
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 30)
      local.get 0
      local.get 3
      i64.load offset=600
      i64.store offset=72 align=4
    end)
  ;; Function 12142
  ;; Public source: GrDistanceFieldA8TextGeoProc::Impl::onEmitCode(GrGeometryProcessor::ProgramImpl::EmitArgs&, GrGeometryProcessor::ProgramImpl::GrGPArgs*) | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: close
  ;; Initial table slot: 8437
  (func $fn_12142 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load
    local.get 1
    i32.load offset=4
    local.set 5
    local.get 1
    i32.load offset=12
    local.set 8
    local.get 1
    i32.load offset=8
    local.tee 9
    local.get 1
    i32.load offset=20
    local.tee 4
    call $fn_597
    local.get 0
    local.get 8
    i32.const 0
    i32.const 1
    i32.const 14
    i32.const 27342
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 268
    i32.add
    local.get 8
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=84
    local.get 3
    i32.const 0
    i32.store offset=264
    local.get 0
    local.get 8
    i32.const 0
    i32.const 2
    i32.const 20
    i32.const 28792
    i32.const 1
    i32.const 0
    local.get 3
    i32.const 264
    i32.add
    local.get 8
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=80
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.set 13
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=176
    local.get 5
    local.get 13
    i32.add
    i32.const 119344
    local.get 3
    i32.const 176
    i32.add
    call $fn_213
    local.get 4
    i32.load8_u offset=632
    local.set 7
    local.get 3
    i32.const 200
    i32.add
    local.tee 13
    local.get 4
    i32.load offset=624
    call $fn_236
    local.set 6
    local.get 3
    i64.const 2
    i64.store offset=244 align=4
    local.get 3
    local.get 7
    i32.store8 offset=240
    local.get 3
    i32.const 252
    i32.add
    local.tee 10
    local.get 6
    call $fn_234
    local.get 3
    i32.const 256
    i32.add
    local.tee 7
    i32.const 1853300
    i32.store
    local.get 3
    i32.const 260
    i32.add
    local.tee 12
    i32.const 1853300
    i32.store
    local.get 6
    call $fn_209
    drop
    local.get 9
    local.get 3
    i32.const 240
    i32.add
    local.tee 16
    local.get 1
    i32.load offset=24
    i32.const 0
    call $fn_525
    local.get 12
    call $fn_209
    drop
    local.get 7
    call $fn_209
    drop
    call $fn_209
    drop
    local.get 4
    i32.load8_u offset=616
    local.set 6
    local.get 13
    local.get 4
    i32.load offset=608
    call $fn_236
    local.set 9
    local.get 3
    i64.const 2
    i64.store offset=244 align=4
    local.get 3
    local.get 6
    i32.store8 offset=240
    local.get 10
    local.get 9
    call $fn_234
    local.set 6
    local.get 7
    i32.const 1853300
    i32.store
    local.get 12
    i32.const 1853300
    i32.store
    local.get 9
    call $fn_209
    drop
    local.get 2
    local.get 3
    i32.load offset=248
    i32.store offset=8
    local.get 2
    local.get 3
    i64.load offset=240 align=4
    i64.store align=4
    local.get 2
    i32.const 12
    i32.add
    local.tee 9
    i32.load
    local.tee 10
    local.get 6
    i32.load
    local.tee 11
    i32.ne
    if  ;; label = @1
      local.get 9
      local.get 11
      i32.store
      local.get 6
      local.get 10
      i32.store
    end
    local.get 2
    i32.const 16
    i32.add
    local.tee 10
    i32.load
    local.tee 11
    local.get 7
    i32.load
    local.tee 14
    i32.ne
    if  ;; label = @1
      local.get 10
      local.get 14
      i32.store
      local.get 7
      local.get 11
      i32.store
    end
    local.get 2
    i32.const 20
    i32.add
    local.tee 11
    i32.load
    local.tee 14
    local.get 12
    i32.load
    local.tee 17
    i32.ne
    if  ;; label = @1
      local.get 11
      local.get 17
      i32.store
      local.get 12
      local.get 14
      i32.store
    end
    local.get 12
    call $fn_209
    drop
    local.get 7
    call $fn_209
    drop
    local.get 6
    call $fn_209
    drop
    local.get 1
    i32.load offset=16
    local.set 12
    local.get 3
    local.get 2
    i32.load offset=8
    i32.store offset=224
    local.get 3
    local.get 2
    i64.load align=4
    i64.store offset=216
    local.get 3
    i32.const 228
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 9
      i32.load
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 7
    local.get 6
    i32.store
    local.get 7
    local.set 9
    local.get 3
    i32.const 232
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 10
      i32.load
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 7
    local.get 6
    i32.store
    local.get 7
    local.set 10
    local.get 3
    i32.const 236
    i32.add
    local.set 7
    block  ;; label = @1
      local.get 11
      i32.load
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 7
    local.get 6
    i32.store
    local.get 8
    local.get 12
    local.get 2
    local.get 3
    i32.const 216
    i32.add
    local.get 4
    i32.const 568
    i32.add
    local.get 0
    i32.const 88
    i32.add
    call $fn_884
    local.get 7
    call $fn_209
    drop
    local.get 10
    call $fn_209
    drop
    local.get 9
    call $fn_209
    drop
    local.get 1
    i32.load
    local.get 1
    i32.load offset=16
    i32.load8_u offset=13
    local.set 2
    local.get 4
    i32.load offset=40
    local.set 8
    local.get 3
    local.get 4
    i32.load offset=640
    local.tee 6
    i32.store offset=160
    local.get 3
    local.get 6
    i32.store offset=164
    local.get 3
    i32.load offset=268
    local.set 6
    i32.const 92510
    i32.const 92316
    local.get 8
    i32.const 2
    i32.lt_s
    local.tee 0
    select
    i32.const 92569
    i32.const 92766
    local.get 0
    select
    local.get 2
    select
    local.get 3
    i32.const 160
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=240 align=8
    local.get 3
    i32.const 14
    i32.store8 offset=240
    local.get 1
    i32.load offset=8
    i32.const 36996
    local.get 16
    i32.const 0
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=248
    i32.store offset=144
    local.get 3
    local.get 6
    i32.store offset=148
    i32.const 84181
    local.get 3
    i32.const 144
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=200 align=8
    local.get 3
    i32.const 13
    i32.store8 offset=200
    local.get 1
    i32.load offset=16
    i32.load8_u offset=13
    local.set 0
    local.get 1
    i32.load offset=8
    i32.const 26080
    local.get 13
    i32.const 1
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=208
    i32.store offset=128
    local.get 3
    i32.const 32022
    i32.const 126303
    local.get 0
    select
    i32.store offset=132
    i32.const 93297
    local.get 3
    i32.const 128
    i32.add
    call $fn_213
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=184 align=8
    local.get 3
    i32.const 14
    i32.store8 offset=184
    local.get 1
    i32.load offset=8
    i32.const 36977
    local.get 3
    i32.const 184
    i32.add
    i32.const 0
    call $fn_431
    local.get 1
    i32.load
    local.get 3
    local.get 3
    i32.load offset=192
    i32.store offset=112
    i32.const 83160
    local.get 3
    i32.const 112
    i32.add
    call $fn_213
    local.get 5
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.get 4
    i32.load offset=656
    local.set 0
    local.get 3
    local.get 3
    i32.load offset=252
    i32.store offset=96
    local.get 5
    i32.add
    i32.const 119234
    local.get 3
    i32.const 96
    i32.add
    call $fn_213
    block  ;; label = @1
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 8
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 8
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 8
      i32.const 2
      i32.shl
      i32.add
      i32.const 84695
      call $fn_224
      local.get 1
      local.get 4
      i32.load offset=40
      local.get 13
      call $fn_6183
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      i32.const 99897
      call $fn_224
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 3
      i32.load offset=264
      i32.store offset=80
      local.get 5
      i32.add
      i32.const 83627
      local.get 3
      i32.const 80
      i32.add
      call $fn_213
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 2
      i32.load offset=300
      local.tee 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.load offset=88
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=84
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      i32.const 85279
      call $fn_224
      block  ;; label = @2
        local.get 0
        i32.const 3
        i32.and
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 5
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.set 2
          local.get 3
          i32.load offset=196
          local.set 4
          local.get 1
          i32.load offset=16
          i32.load8_u offset=83
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.store offset=16
            local.get 2
            i32.const 104402
            local.get 3
            i32.const 16
            i32.add
            call $fn_213
            br 2 (;@2;)
          end
          local.get 3
          local.get 4
          i32.store offset=32
          local.get 2
          i32.const 104440
          local.get 3
          i32.const 32
          i32.add
          call $fn_213
          br 1 (;@2;)
        end
        local.get 0
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 1
          i32.load offset=16
          i32.load8_u offset=83
          local.set 4
          local.get 3
          local.get 3
          i32.load offset=196
          i32.store offset=64
          local.get 5
          i32.add
          i32.const 104609
          i32.const 104696
          local.get 4
          select
          local.get 3
          i32.const -64
          i32.sub
          call $fn_213
          local.get 5
          local.get 5
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load offset=300
          local.tee 4
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 2
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=84
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const 95693
          call $fn_224
          br 1 (;@2;)
        end
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 103016
        call $fn_224
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 21467
        call $fn_224
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 3
        local.get 3
        i32.load offset=196
        local.tee 4
        i32.store offset=48
        local.get 3
        local.get 4
        i32.store offset=52
        local.get 5
        i32.add
        i32.const 102756
        local.get 3
        i32.const 48
        i32.add
        call $fn_213
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 97464
        call $fn_224
        local.get 5
        local.get 5
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 2
        i32.load offset=300
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 4
        local.get 2
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.const 97543
        call $fn_224
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 4
      i32.load offset=300
      local.tee 8
      i32.const 0
      i32.ge_s
      local.get 8
      local.get 4
      i32.load offset=88
      i32.lt_s
      i32.and
      local.set 2
      block (result i32)  ;; label = @2
        local.get 0
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          i32.const 90528
          br 1 (;@2;)
        end
        local.get 0
        i32.const 64
        i32.and
        if  ;; label = @3
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          i32.const 102955
          br 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 97147
      end
      local.set 0
      local.get 4
      i32.load offset=84
      local.get 8
      i32.const 2
      i32.shl
      i32.add
      local.get 0
      call $fn_224
      local.get 5
      i32.load
      i32.const 12
      i32.sub
      i32.load
      local.get 3
      local.get 1
      i32.load offset=28
      i32.store
      local.get 5
      i32.add
      i32.const 95760
      local.get 3
      call $fn_213
      local.get 3
      i32.const 272
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12143
  ;; Public source: GrDistanceFieldA8TextGeoProc::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8436
  (func $fn_12143 (type 6) (param i32 i32 i32 i32)
    (local f32 i32 i32)
    local.get 3
    f32.load offset=660
    local.tee 4
    local.get 0
    f32.load offset=24
    f32.ne
    if  ;; label = @1
      local.get 0
      local.get 4
      f32.store offset=24
      local.get 1
      local.get 0
      i32.load offset=80
      local.get 4
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 34)
    end
    local.get 3
    i32.load offset=564
    local.set 5
    block  ;; label = @1
      local.get 3
      i32.load offset=560
      local.tee 6
      local.get 0
      i32.load offset=28
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=32
        local.get 5
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=84
      f32.const 0x1p+0 (;=1;)
      local.get 6
      f32.convert_i32_s
      f32.div
      f32.const 0x1p+0 (;=1;)
      local.get 5
      f32.convert_i32_s
      f32.div
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 30)
      local.get 0
      local.get 3
      i64.load offset=560
      i64.store offset=28 align=4
    end
    local.get 1
    local.get 2
    local.get 0
    i32.const 88
    i32.add
    local.get 3
    i32.const 568
    i32.add
    local.get 0
    i32.const 36
    i32.add
    call $fn_767)
  ;; Function 12144
  ;; Public source: GrDistanceFieldLCDTextGeoProc::name() const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8431
  (func $fn_12144 (type 1) (param i32) (result i32)
    i32.const 28420)
  ;; Function 12145
  ;; Initial table slot: 8430
  (func $fn_12145 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1847440
    i32.store
    local.get 0
    i32.const 448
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
    i32.const 320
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
    i32.const 192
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
    i32.const -64
    i32.sub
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
  ;; Function 12146
  ;; Initial table slot: 8429
  (func $fn_12146 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1847440
    i32.store
    local.get 0
    i32.const 448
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
    i32.const 320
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
    i32.const 192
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
    i32.const -64
    i32.sub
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
  ;; Function 12147
  ;; Public source: portable::cmpeq_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 707
  (func $fn_12147 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.eq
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
  ;; Function 12148
  ;; Public source: GrDistanceFieldPathGeoProc::onTextureSampler(int) const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8428
  (func $fn_12148 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.const 7
    i32.shl
    i32.add
    i32.const 88
    i32.add)
  ;; Function 12149
  ;; Public source: GrDistanceFieldPathGeoProc::name() const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8425
  (func $fn_12149 (type 1) (param i32) (result i32)
    i32.const 55274)
  ;; Function 12150
  ;; Public source: GrDistanceFieldPathGeoProc::~GrDistanceFieldPathGeoProc() | match: likely
  ;; Initial table slot: 8424
  (func $fn_12150 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1847408
    i32.store
    local.get 0
    i32.const 488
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
    i32.const 360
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
    i32.const 232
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
    i32.const 104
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
  ;; Function 12151
  ;; Public source: GrDistanceFieldPathGeoProc::~GrDistanceFieldPathGeoProc() | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8423
  (func $fn_12151 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1847408
    i32.store
    local.get 0
    i32.const 488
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
    i32.const 360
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
    i32.const 232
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
    i32.const 104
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
  ;; Function 12152
  ;; Public source: GrDistanceFieldA8TextGeoProc::name() const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8419
  (func $fn_12152 (type 1) (param i32) (result i32)
    i32.const 28441)
  ;; Function 12153
  ;; Initial table slot: 8418
  (func $fn_12153 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1847376
    i32.store
    local.get 0
    i32.const 448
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
    i32.const 320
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
    i32.const 192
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
    i32.const -64
    i32.sub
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
  ;; Function 12154
  ;; Initial table slot: 8417
  (func $fn_12154 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1847376
    i32.store
    local.get 0
    i32.const 448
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
    i32.const 320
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
    i32.const 192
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
    i32.const -64
    i32.sub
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
  ;; Function 12155
  ;; Public source: GrDistanceFieldLCDTextGeoProc::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8433
  (func $fn_12155 (type 3) (param i32 i32) (result i32)
    i32.const 100
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 88
    memory.fill
    local.get 0
    i32.const -1
    i32.store offset=96
    local.get 0
    i64.const -1
    i64.store offset=88 align=4
    local.get 0
    i64.const -1
    i64.store offset=36 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=20 align=4
    local.get 0
    i32.const 1847520
    i32.store
    local.get 0)
  ;; Function 12156
  ;; Public source: GrDistanceFieldLCDTextGeoProc::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8432
  (func $fn_12156 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 568
    i32.add
    local.set 5
    local.get 0
    i32.load offset=604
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
          i32.store offset=604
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
          i32.store offset=604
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
        i32.store offset=604
      end
      i32.const 3
      i32.const 2
      local.get 4
      i32.const 8
      i32.and
      select
    end
    local.set 1
    local.get 0
    i32.load offset=668
    local.set 4
    local.get 3
    i32.const 7
    i32.store offset=28
    local.get 3
    i32.const 46881
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=16
    local.get 2
    i32.const 32
    local.get 4
    i32.const 16
    i32.shl
    local.get 1
    i32.or
    local.get 3
    i32.const 16
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load offset=40
    local.set 0
    local.get 3
    i32.const 7
    i32.store offset=28
    local.get 3
    i32.const 46881
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    i32.const 32
    local.get 0
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12157
  ;; Public source: portable::cmpeq_imm_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 706
  (func $fn_12157 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    i32x4.eq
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
  ;; Function 12158
  ;; Public source: GrDistanceFieldPathGeoProc::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8427
  (func $fn_12158 (type 3) (param i32 i32) (result i32)
    i32.const 84
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 80
    memory.fill
    local.get 0
    i32.const -1
    i32.store offset=80
    local.get 0
    i32.const -1
    i32.store offset=68
    local.get 0
    i32.const 1847496
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0)
  ;; Function 12159
  ;; Public source: GrDistanceFieldPathGeoProc::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8426
  (func $fn_12159 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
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
    local.get 0
    i32.load offset=656
    local.set 6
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
        i32.const 65536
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
      i32.const 196608
      i32.const 131072
      local.get 3
      i32.const 8
      i32.and
      select
    end
    local.set 1
    local.get 3
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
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
    local.get 4
    i32.const 7
    i32.store offset=28
    local.get 4
    i32.const 46881
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 5
    local.get 4
    local.get 4
    i64.load offset=24 align=4
    i64.store offset=16
    local.get 2
    i32.const 32
    local.get 3
    i32.const 15
    i32.shl
    i32.const 262144
    i32.and
    local.get 1
    local.get 6
    i32.or
    i32.or
    local.get 4
    i32.const 16
    i32.add
    local.get 5
    call_indirect (type 6)
    local.get 0
    i32.load offset=40
    local.set 0
    local.get 4
    i32.const 7
    i32.store offset=28
    local.get 4
    i32.const 46881
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 4
    local.get 4
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    i32.const 32
    local.get 0
    local.get 4
    i32.const 8
    i32.add
    local.get 1
    call_indirect (type 6)
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12160
  ;; Public source: GrDistanceFieldA8TextGeoProc::makeProgramImpl(GrShaderCaps const&) const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8421
  (func $fn_12160 (type 3) (param i32 i32) (result i32)
    i32.const 92
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 80
    memory.fill
    local.get 0
    i32.const -1
    i32.store offset=88
    local.get 0
    i64.const -1
    i64.store offset=80 align=4
    local.get 0
    i64.const -1
    i64.store offset=28 align=4
    local.get 0
    i32.const 1847472
    i32.store
    local.get 0
    i64.const -4647714814380998656
    i64.store offset=20 align=4
    local.get 0)
  ;; Function 12161
  ;; Public source: GrDistanceFieldA8TextGeoProc::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  ;; Initial table slot: 8420
  (func $fn_12161 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 568
    i32.add
    local.set 5
    local.get 0
    i32.load offset=604
    local.set 4
    local.get 0
    i32.load offset=656
    local.set 6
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
          i32.store offset=604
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
          i32.store offset=604
        end
        local.get 4
        i32.const 12
        i32.and
        br_if 0 (;@2;)
        i32.const 65536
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
        i32.store offset=604
      end
      i32.const 196608
      i32.const 131072
      local.get 4
      i32.const 8
      i32.and
      select
    end
    local.set 1
    local.get 3
    i32.const 7
    i32.store offset=28
    local.get 3
    i32.const 46881
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 4
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=16
    local.get 2
    i32.const 32
    local.get 1
    local.get 6
    i32.or
    local.get 3
    i32.const 16
    i32.add
    local.get 4
    call_indirect (type 6)
    local.get 0
    i32.load offset=40
    local.set 0
    local.get 3
    i32.const 7
    i32.store offset=28
    local.get 3
    i32.const 46881
    i32.store offset=24
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 3
    local.get 3
    i64.load offset=24 align=4
    i64.store offset=8
    local.get 2
    i32.const 32
    local.get 0
    local.get 3
    i32.const 8
    i32.add
    local.get 1
    call_indirect (type 6)
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12162
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: likely
  ;; Initial table slot: 8416
  (func $fn_12162 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 i64 i64 i64 i64 v128)
    global.get 0
    i32.const 336
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=160
        local.tee 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        call $fn_632
        local.get 0
        i32.load offset=160
        local.tee 3
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=120
      local.set 20
      local.get 3
      i32.load offset=132
      i32.load offset=20
      local.tee 16
      i32.const 100
      i32.mul
      i32.const 2
      call $fn_313
      local.set 13
      i32.const 200
      i32.const 2
      call $fn_313
      local.set 14
      local.get 20
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 16
        i64.extend_i32_u
        local.set 54
        local.get 8
        i32.const 128
        i32.add
        local.set 24
        local.get 8
        i32.const 144
        i32.add
        local.set 25
        local.get 8
        i32.const 160
        i32.add
        local.set 26
        local.get 8
        i32.const 176
        i32.add
        local.set 27
        local.get 8
        i32.const 192
        i32.add
        local.set 28
        local.get 8
        i32.const 212
        i32.add
        local.set 29
        local.get 8
        i32.const 228
        i32.add
        local.set 30
        local.get 8
        i32.const 260
        i32.add
        local.set 31
        local.get 8
        i32.const 244
        i32.add
        local.set 32
        local.get 8
        i32.const 276
        i32.add
        local.set 33
        local.get 8
        i32.const 312
        i32.add
        local.set 34
        i64.const 100
        local.set 51
        i64.const 100
        local.set 52
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 18
                  local.get 0
                  i32.load offset=120
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=116
                  local.get 18
                  i32.const 80
                  i32.mul
                  i32.add
                  local.tee 9
                  i32.load offset=72
                  local.set 5
                  local.get 9
                  f32.load offset=64
                  local.set 42
                  local.get 9
                  i32.load8_u offset=76
                  local.set 6
                  local.get 9
                  f32.load offset=68
                  local.set 39
                  local.get 8
                  i32.const 112
                  i32.add
                  local.tee 2
                  i32.const 0
                  i32.store offset=12
                  local.get 2
                  i64.const 0
                  i64.store offset=4 align=4
                  local.get 2
                  i32.const 8
                  i32.store
                  local.get 2
                  i32.const 0
                  i32.store offset=28
                  local.get 2
                  i64.const 0
                  i64.store offset=20 align=4
                  local.get 2
                  i32.const 4
                  i32.store offset=16
                  local.get 2
                  i32.const 0
                  i32.store offset=44
                  local.get 2
                  i64.const 0
                  i64.store offset=36 align=4
                  local.get 2
                  i32.const 1
                  i32.store offset=32
                  local.get 2
                  i32.const 0
                  i32.store offset=60
                  local.get 2
                  i64.const 0
                  i64.store offset=52 align=4
                  local.get 2
                  i32.const 4
                  i32.store offset=48
                  local.get 2
                  i32.const -64
                  i32.sub
                  local.tee 3
                  i32.const 0
                  i32.store offset=12
                  local.get 3
                  i64.const 0
                  i64.store offset=4 align=4
                  local.get 3
                  i32.const 8
                  i32.store
                  local.get 2
                  i32.const 0
                  i32.store offset=92
                  local.get 2
                  i64.const 0
                  i64.store offset=84 align=4
                  local.get 2
                  i32.const 8
                  i32.store offset=80
                  local.get 2
                  i32.const 0
                  i32.store offset=96
                  local.get 2
                  i32.const 0
                  i32.store offset=112
                  local.get 2
                  i64.const 0
                  i64.store offset=104 align=4
                  local.get 2
                  i32.const 4
                  i32.store offset=100
                  local.get 2
                  i32.const 0
                  i32.store offset=128
                  local.get 2
                  i64.const 0
                  i64.store offset=120 align=4
                  local.get 2
                  i32.const 24
                  i32.store offset=116
                  local.get 2
                  i32.const 0
                  i32.store offset=144
                  local.get 2
                  i64.const 0
                  i64.store offset=136 align=4
                  local.get 2
                  i32.const 24
                  i32.store offset=132
                  local.get 2
                  i32.const 0
                  i32.store offset=160
                  local.get 2
                  i64.const 0
                  i64.store offset=152 align=4
                  local.get 2
                  i32.const 24
                  i32.store offset=148
                  local.get 2
                  i32.const 0
                  i32.store offset=176
                  local.get 2
                  i64.const 0
                  i64.store offset=168 align=4
                  local.get 2
                  i32.const 20
                  i32.store offset=164
                  local.get 2
                  local.get 39
                  f32.store offset=192
                  local.get 2
                  local.get 6
                  i32.store8 offset=188
                  local.get 2
                  local.get 5
                  i32.store offset=184
                  local.get 2
                  local.get 42
                  f32.store offset=180
                  local.get 2
                  i32.const 0
                  i32.store offset=212
                  local.get 2
                  i64.const 0
                  i64.store offset=204 align=4
                  local.get 2
                  i32.const 8
                  i32.store offset=200
                  i32.const 4
                  block (result i32)  ;; label = @8
                    i32.const 0
                    local.set 17
                    f32.const 0x0p+0 (;=0;)
                    local.set 42
                    global.get 0
                    i32.const 32
                    i32.sub
                    local.tee 12
                    global.set 0
                    global.get 0
                    i32.const 128
                    i32.sub
                    local.tee 7
                    global.set 0
                    local.get 7
                    local.get 9
                    i32.const 40
                    i32.add
                    local.tee 3
                    i32.load
                    v128.load offset=60 align=4
                    v128.store offset=64 align=8
                    local.get 9
                    local.get 7
                    i32.const -64
                    i32.sub
                    local.tee 5
                    local.get 5
                    call $fn_259
                    drop
                    i32.const 0
                    local.set 5
                    block  ;; label = @9
                      local.get 7
                      f32.load offset=64
                      local.tee 39
                      local.get 39
                      f32.sub
                      local.get 7
                      f32.load offset=68
                      f32.mul
                      local.get 7
                      f32.load offset=72
                      f32.mul
                      local.get 7
                      f32.load offset=76
                      f32.mul
                      local.tee 39
                      local.get 39
                      f32.ne
                      br_if 0 (;@9;)
                      local.get 7
                      i32.const 24
                      i32.add
                      local.tee 6
                      local.get 3
                      i32.load
                      i64.load offset=36 align=4
                      i64.store align=4
                      local.get 7
                      i64.load32_s offset=28
                      local.tee 47
                      i64.const 77309411328
                      i64.mul
                      i64.const 32
                      i64.shr_s
                      local.tee 48
                      i64.const 2147483641
                      i64.gt_s
                      br_if 0 (;@9;)
                      local.get 47
                      i64.const 18
                      i64.mul
                      i64.const 2147483648
                      i64.add
                      i64.const 4294967295
                      i64.gt_u
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 3
                      i32.load
                      i64.load offset=36 align=4
                      i64.store align=4
                      local.get 2
                      local.get 7
                      i32.load offset=28
                      i32.const 5
                      i32.mul
                      local.tee 5
                      call $fn_444
                      local.get 2
                      i32.const 16
                      i32.add
                      local.tee 19
                      local.get 5
                      call $fn_444
                      local.get 2
                      i32.const 32
                      i32.add
                      local.tee 35
                      local.get 5
                      call $fn_444
                      local.get 2
                      i32.const 100
                      i32.add
                      local.get 48
                      i32.wrap_i64
                      i32.const 6
                      i32.add
                      call $fn_444
                      local.get 2
                      i32.const 0
                      i32.store offset=196
                      local.get 6
                      local.get 3
                      call $fn_5670
                      local.tee 6
                      i32.const 20
                      i32.add
                      local.set 5
                      loop  ;; label = @10
                        local.get 6
                        i32.load8_u offset=36
                        local.set 4
                        block (result f32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 6
                                      i32.load
                                      local.tee 3
                                      local.get 6
                                      i32.load offset=4
                                      local.tee 11
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 4
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 3
                                        i32.load8_u
                                        local.set 10
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        local.set 3
                                        local.get 10
                                        br_table 6 (;@12;) 3 (;@15;) 3 (;@15;) 3 (;@15;) 3 (;@15;) 5 (;@13;) 3 (;@15;)
                                      end
                                      local.get 4
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 6
                                      local.get 6
                                      i32.load offset=8
                                      i32.const 8
                                      i32.sub
                                      i64.load align=4
                                      local.tee 47
                                      i64.store offset=20 align=4
                                      local.get 6
                                      local.get 6
                                      i32.load offset=12
                                      i64.load align=4
                                      i64.store offset=28 align=4
                                      local.get 6
                                      i32.const 256
                                      i32.store16 offset=36
                                      local.get 5
                                      local.set 3
                                      local.get 47
                                      i32.wrap_i64
                                      f32.reinterpret_i32
                                      br 6 (;@11;)
                                    end
                                    local.get 6
                                    i32.load offset=8
                                    local.set 4
                                    loop  ;; label = @17
                                      local.get 3
                                      i32.load8_u
                                      local.set 10
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 3
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 10
                                          br_table 0 (;@19;) 5 (;@14;) 5 (;@14;) 5 (;@14;) 5 (;@14;) 1 (;@18;) 5 (;@14;)
                                        end
                                        local.get 6
                                        i32.const 1
                                        i32.store8 offset=37
                                        local.get 6
                                        local.get 4
                                        i32.store offset=12
                                        local.get 6
                                        local.get 4
                                        i32.const 8
                                        i32.add
                                        local.tee 4
                                        i32.store offset=8
                                      end
                                      local.get 3
                                      local.get 11
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    local.get 6
                                    local.get 11
                                    i32.store
                                  end
                                  i32.const 0
                                  local.set 5
                                  local.get 2
                                  i32.load offset=12
                                  local.tee 3
                                  i32.const 2
                                  i32.lt_s
                                  br_if 6 (;@9;)
                                  local.get 2
                                  i32.load offset=4
                                  local.tee 6
                                  local.get 3
                                  i32.const 1
                                  i32.sub
                                  local.tee 5
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  v128.load64_zero align=4
                                  local.get 6
                                  v128.load64_zero align=4
                                  f32x4.sub
                                  local.tee 55
                                  local.get 55
                                  f32x4.mul
                                  local.tee 55
                                  f32x4.extract_lane 0
                                  local.get 55
                                  f32x4.extract_lane 1
                                  f32.add
                                  f32.const 0x1p-8 (;=0.00390625;)
                                  f32.lt
                                  if  ;; label = @16
                                    local.get 2
                                    local.get 5
                                    i32.store offset=12
                                    local.get 2
                                    local.get 2
                                    i32.load offset=28
                                    i32.const 1
                                    i32.sub
                                    i32.store offset=28
                                    local.get 2
                                    local.get 2
                                    i32.load offset=44
                                    i32.const 1
                                    i32.sub
                                    i32.store offset=44
                                    local.get 2
                                    local.get 2
                                    i32.load offset=60
                                    i32.const 1
                                    i32.sub
                                    i32.store offset=60
                                    local.get 5
                                    local.set 3
                                  end
                                  i32.const 0
                                  local.set 5
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=196
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 3
                                        i32.const 3
                                        i32.lt_u
                                        br_if 0 (;@18;)
                                        local.get 2
                                        i32.const 48
                                        i32.add
                                        local.set 4
                                        loop  ;; label = @19
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load offset=4
                                            local.tee 6
                                            local.get 3
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            local.tee 3
                                            i32.const 16
                                            i32.sub
                                            local.tee 10
                                            f32.load
                                            local.set 40
                                            local.get 6
                                            f32.load
                                            local.set 41
                                            local.get 7
                                            local.get 6
                                            f32.load offset=4
                                            local.get 3
                                            i32.const 12
                                            i32.sub
                                            local.tee 11
                                            f32.load
                                            f32.sub
                                            local.tee 39
                                            f32.store offset=96
                                            local.get 7
                                            local.get 41
                                            local.get 40
                                            f32.sub
                                            local.tee 40
                                            f32.neg
                                            f32.store offset=100
                                            local.get 7
                                            i32.const 96
                                            i32.add
                                            call $fn_412
                                            drop
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 2
                                                f32.load offset=196
                                                local.get 7
                                                f32.load offset=96
                                                local.tee 43
                                                local.get 3
                                                i32.const 8
                                                i32.sub
                                                f32.load
                                                local.tee 41
                                                f32.mul
                                                local.get 7
                                                f32.load offset=100
                                                local.tee 44
                                                local.get 3
                                                i32.const 4
                                                i32.sub
                                                f32.load
                                                local.tee 45
                                                f32.mul
                                                f32.add
                                                local.get 43
                                                local.get 10
                                                f32.load
                                                local.tee 43
                                                f32.mul
                                                local.get 44
                                                local.get 11
                                                f32.load
                                                local.tee 44
                                                f32.mul
                                                f32.add
                                                f32.sub
                                                f32.abs
                                                f32.add
                                                local.tee 46
                                                f32.const 0x1p-4 (;=0.0625;)
                                                f32.ge
                                                br_if 0 (;@22;)
                                                local.get 40
                                                local.get 41
                                                local.get 43
                                                f32.sub
                                                f32.mul
                                                local.get 39
                                                local.get 45
                                                local.get 44
                                                f32.sub
                                                f32.mul
                                                f32.add
                                                f32.const 0x0p+0 (;=0;)
                                                f32.le
                                                br_if 0 (;@22;)
                                                local.get 40
                                                local.get 6
                                                f32.load
                                                local.get 41
                                                f32.sub
                                                f32.mul
                                                local.get 39
                                                local.get 6
                                                f32.load offset=4
                                                local.get 45
                                                f32.sub
                                                f32.mul
                                                f32.add
                                                f32.const 0x0p+0 (;=0;)
                                                f32.le
                                                br_if 0 (;@22;)
                                                local.get 2
                                                local.get 46
                                                f32.store offset=196
                                                local.get 2
                                                local.get 2
                                                i32.load offset=12
                                                i32.const 1
                                                i32.sub
                                                local.tee 3
                                                i32.store offset=12
                                                local.get 2
                                                local.get 2
                                                i32.load offset=28
                                                i32.const 1
                                                i32.sub
                                                i32.store offset=28
                                                local.get 2
                                                local.get 2
                                                i32.load offset=44
                                                i32.const 1
                                                i32.sub
                                                i32.store offset=44
                                                local.get 2
                                                local.get 2
                                                i32.load offset=60
                                                i32.const 1
                                                i32.sub
                                                i32.store offset=60
                                                br 1 (;@21;)
                                              end
                                              local.get 2
                                              i32.load offset=12
                                              local.tee 6
                                              i32.eqz
                                              br_if 5 (;@16;)
                                              local.get 6
                                              i32.const 0
                                              i32.le_s
                                              br_if 5 (;@16;)
                                              local.get 6
                                              i32.const 1
                                              i32.eq
                                              br_if 5 (;@16;)
                                              local.get 2
                                              i32.load offset=4
                                              local.tee 3
                                              local.get 6
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.tee 6
                                              i32.const 4
                                              i32.sub
                                              local.tee 10
                                              f32.load
                                              local.set 40
                                              local.get 3
                                              f32.load offset=12
                                              local.set 41
                                              local.get 7
                                              local.get 3
                                              f32.load offset=8
                                              local.get 6
                                              i32.const 8
                                              i32.sub
                                              local.tee 6
                                              f32.load
                                              f32.sub
                                              local.tee 39
                                              f32.neg
                                              f32.store offset=100
                                              local.get 7
                                              local.get 41
                                              local.get 40
                                              f32.sub
                                              local.tee 40
                                              f32.store offset=96
                                              local.get 7
                                              i32.const 96
                                              i32.add
                                              call $fn_412
                                              drop
                                              local.get 2
                                              f32.load offset=196
                                              local.get 7
                                              f32.load offset=96
                                              local.tee 43
                                              local.get 3
                                              f32.load
                                              local.tee 41
                                              f32.mul
                                              local.get 7
                                              f32.load offset=100
                                              local.tee 44
                                              local.get 3
                                              f32.load offset=4
                                              local.tee 45
                                              f32.mul
                                              f32.add
                                              local.get 43
                                              local.get 6
                                              f32.load
                                              local.tee 43
                                              f32.mul
                                              local.get 44
                                              local.get 10
                                              f32.load
                                              local.tee 44
                                              f32.mul
                                              f32.add
                                              f32.sub
                                              f32.abs
                                              f32.add
                                              local.tee 46
                                              f32.const 0x1p-4 (;=0.0625;)
                                              f32.ge
                                              br_if 1 (;@20;)
                                              local.get 39
                                              local.get 41
                                              local.get 43
                                              f32.sub
                                              f32.mul
                                              local.get 40
                                              local.get 45
                                              local.get 44
                                              f32.sub
                                              f32.mul
                                              f32.add
                                              f32.const 0x0p+0 (;=0;)
                                              f32.le
                                              br_if 1 (;@20;)
                                              local.get 39
                                              local.get 3
                                              f32.load offset=8
                                              local.get 41
                                              f32.sub
                                              f32.mul
                                              local.get 40
                                              local.get 3
                                              f32.load offset=12
                                              local.get 45
                                              f32.sub
                                              f32.mul
                                              f32.add
                                              f32.const 0x0p+0 (;=0;)
                                              f32.le
                                              br_if 1 (;@20;)
                                              local.get 2
                                              local.get 46
                                              f32.store offset=196
                                              local.get 2
                                              i32.const 0
                                              call $via_path_contains_1066
                                              local.get 19
                                              i32.const 0
                                              call $via_path_contains_1066
                                              local.get 35
                                              i32.const 0
                                              call $via_path_contains_1066
                                              local.get 4
                                              i32.const 0
                                              call $via_path_contains_1066
                                              local.get 2
                                              i32.load offset=12
                                              local.set 3
                                            end
                                            local.get 3
                                            i32.const 2
                                            i32.gt_s
                                            br_if 1 (;@19;)
                                            br 2 (;@18;)
                                          end
                                        end
                                        local.get 2
                                        i32.load offset=12
                                        local.tee 3
                                        i32.const 3
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                        global.get 0
                                        i32.const 16
                                        i32.sub
                                        local.tee 6
                                        global.set 0
                                        local.get 2
                                        i32.const -64
                                        i32.sub
                                        local.get 3
                                        call $fn_499
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load offset=12
                                            i32.const 1
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=76
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=4
                                            local.tee 3
                                            f32.load
                                            local.set 39
                                            local.get 3
                                            f32.load offset=8
                                            local.set 40
                                            local.get 2
                                            i32.load offset=68
                                            local.tee 5
                                            local.get 3
                                            f32.load offset=12
                                            local.get 3
                                            f32.load offset=4
                                            f32.sub
                                            f32.store offset=4
                                            local.get 5
                                            local.get 40
                                            local.get 39
                                            f32.sub
                                            f32.store
                                            local.get 2
                                            i32.load offset=12
                                            local.tee 5
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=76
                                            local.tee 4
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=4
                                            local.tee 3
                                            local.get 5
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            local.tee 5
                                            i32.const 8
                                            i32.sub
                                            f32.load
                                            local.set 39
                                            local.get 3
                                            f32.load
                                            local.set 40
                                            local.get 2
                                            i32.load offset=68
                                            local.get 4
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            local.tee 4
                                            i32.const 4
                                            i32.sub
                                            local.get 3
                                            f32.load offset=4
                                            local.get 5
                                            i32.const 4
                                            i32.sub
                                            f32.load
                                            f32.sub
                                            f32.store
                                            local.get 4
                                            i32.const 8
                                            i32.sub
                                            local.get 40
                                            local.get 39
                                            f32.sub
                                            f32.store
                                            local.get 2
                                            i32.load offset=76
                                            local.tee 5
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.const 1
                                            i32.const -1
                                            local.get 2
                                            i32.load offset=68
                                            local.tee 3
                                            f32.load
                                            local.get 3
                                            local.get 5
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            local.tee 5
                                            i32.const 4
                                            i32.sub
                                            f32.load
                                            f32.mul
                                            local.get 3
                                            f32.load offset=4
                                            local.get 5
                                            i32.const 8
                                            i32.sub
                                            f32.load
                                            f32.mul
                                            f32.gt
                                            local.tee 5
                                            select
                                            i32.store offset=96
                                            local.get 3
                                            f32.load offset=4
                                            local.set 39
                                            local.get 6
                                            local.get 3
                                            f32.load
                                            local.tee 40
                                            local.get 40
                                            f32.neg
                                            local.get 5
                                            select
                                            f32.store offset=12
                                            local.get 6
                                            local.get 39
                                            f32.neg
                                            local.get 39
                                            local.get 5
                                            select
                                            f32.store offset=8
                                            local.get 6
                                            i32.const 8
                                            i32.add
                                            call $fn_412
                                            drop
                                            local.get 2
                                            i32.load offset=76
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=68
                                            local.get 6
                                            i64.load offset=8
                                            i64.store align=4
                                            local.get 2
                                            i32.load offset=76
                                            local.tee 5
                                            i32.const 3
                                            i32.ge_s
                                            if  ;; label = @21
                                              i32.const 1
                                              local.set 3
                                              loop  ;; label = @22
                                                local.get 3
                                                i32.const 1
                                                i32.add
                                                local.tee 5
                                                local.get 2
                                                i32.load offset=12
                                                i32.ge_s
                                                br_if 2 (;@20;)
                                                local.get 2
                                                i32.load offset=4
                                                local.tee 4
                                                local.get 3
                                                i32.const 3
                                                i32.shl
                                                local.tee 10
                                                i32.add
                                                local.tee 11
                                                f32.load offset=4
                                                local.set 39
                                                local.get 4
                                                local.get 5
                                                i32.const 3
                                                i32.shl
                                                i32.add
                                                local.tee 4
                                                f32.load offset=4
                                                local.set 40
                                                local.get 6
                                                local.get 4
                                                f32.load
                                                local.get 11
                                                f32.load
                                                f32.sub
                                                local.tee 41
                                                local.get 41
                                                f32.neg
                                                local.get 2
                                                i32.load offset=96
                                                i32.const 1
                                                i32.eq
                                                local.tee 4
                                                select
                                                f32.store offset=12
                                                local.get 6
                                                local.get 40
                                                local.get 39
                                                f32.sub
                                                local.tee 39
                                                f32.neg
                                                local.get 39
                                                local.get 4
                                                select
                                                f32.store offset=8
                                                local.get 6
                                                i32.const 8
                                                i32.add
                                                call $fn_412
                                                drop
                                                local.get 3
                                                local.get 2
                                                i32.load offset=76
                                                i32.ge_s
                                                br_if 2 (;@20;)
                                                local.get 2
                                                i32.load offset=68
                                                local.get 10
                                                i32.add
                                                local.get 6
                                                i64.load offset=8
                                                i64.store align=4
                                                local.get 5
                                                local.tee 3
                                                local.get 2
                                                i32.load offset=76
                                                local.tee 5
                                                i32.const 1
                                                i32.sub
                                                i32.lt_s
                                                br_if 0 (;@22;)
                                              end
                                            end
                                            local.get 5
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=68
                                            local.get 5
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            local.tee 3
                                            i32.const 4
                                            i32.sub
                                            f32.load
                                            local.set 39
                                            local.get 6
                                            local.get 3
                                            i32.const 8
                                            i32.sub
                                            f32.load
                                            local.tee 40
                                            local.get 40
                                            f32.neg
                                            local.get 2
                                            i32.load offset=96
                                            i32.const 1
                                            i32.eq
                                            local.tee 3
                                            select
                                            f32.store offset=12
                                            local.get 6
                                            local.get 39
                                            f32.neg
                                            local.get 39
                                            local.get 3
                                            select
                                            f32.store offset=8
                                            local.get 6
                                            i32.const 8
                                            i32.add
                                            call $fn_412
                                            drop
                                            local.get 2
                                            i32.load offset=76
                                            local.tee 3
                                            i32.eqz
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=68
                                            local.get 3
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            i32.const 8
                                            i32.sub
                                            local.get 6
                                            i64.load offset=8
                                            i64.store align=4
                                            local.get 6
                                            i32.const 16
                                            i32.add
                                            global.set 0
                                            br 1 (;@19;)
                                          end
                                          unreachable
                                        end
                                        i32.const 0
                                        local.set 6
                                        local.get 2
                                        i32.const 80
                                        i32.add
                                        local.get 2
                                        i32.load offset=76
                                        call $via_make_webgl_gr_context_934
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load offset=92
                                            local.tee 3
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 3
                                              i32.const 1
                                              i32.sub
                                              local.set 3
                                              loop  ;; label = @22
                                                local.get 3
                                                local.set 5
                                                local.get 6
                                                local.tee 3
                                                local.get 2
                                                i32.load offset=76
                                                local.tee 6
                                                i32.ge_s
                                                br_if 2 (;@20;)
                                                local.get 5
                                                i32.const 0
                                                i32.lt_s
                                                br_if 2 (;@20;)
                                                local.get 5
                                                local.get 6
                                                i32.ge_s
                                                br_if 2 (;@20;)
                                                local.get 2
                                                i32.load offset=68
                                                local.tee 4
                                                local.get 5
                                                i32.const 3
                                                i32.shl
                                                local.tee 10
                                                i32.add
                                                local.tee 11
                                                f32.load
                                                local.set 39
                                                local.get 4
                                                local.get 3
                                                i32.const 3
                                                i32.shl
                                                local.tee 6
                                                i32.add
                                                local.tee 4
                                                f32.load
                                                local.set 40
                                                local.get 2
                                                i32.load offset=84
                                                local.get 6
                                                i32.add
                                                local.tee 15
                                                local.get 4
                                                f32.load offset=4
                                                local.get 11
                                                f32.load offset=4
                                                f32.add
                                                f32.store offset=4
                                                local.get 15
                                                local.get 40
                                                local.get 39
                                                f32.add
                                                f32.store
                                                local.get 3
                                                local.get 2
                                                i32.load offset=92
                                                i32.ge_s
                                                br_if 2 (;@20;)
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=84
                                                  local.get 6
                                                  i32.add
                                                  call $fn_412
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 3
                                                    local.get 2
                                                    i32.load offset=76
                                                    local.tee 4
                                                    i32.ge_s
                                                    br_if 4 (;@20;)
                                                    local.get 4
                                                    local.get 5
                                                    i32.le_u
                                                    br_if 4 (;@20;)
                                                    local.get 3
                                                    local.get 2
                                                    i32.load offset=92
                                                    i32.ge_s
                                                    br_if 4 (;@20;)
                                                    local.get 2
                                                    i32.load offset=68
                                                    local.tee 4
                                                    local.get 6
                                                    i32.add
                                                    local.tee 11
                                                    f32.load offset=4
                                                    local.set 39
                                                    local.get 4
                                                    local.get 10
                                                    i32.add
                                                    local.tee 4
                                                    f32.load offset=4
                                                    local.set 40
                                                    local.get 2
                                                    i32.load offset=84
                                                    local.get 6
                                                    i32.add
                                                    local.tee 15
                                                    local.get 11
                                                    f32.load
                                                    local.tee 41
                                                    local.get 41
                                                    f32.neg
                                                    local.get 2
                                                    i32.load offset=96
                                                    local.tee 11
                                                    i32.const -1
                                                    i32.eq
                                                    local.tee 19
                                                    select
                                                    local.get 4
                                                    f32.load
                                                    local.tee 41
                                                    local.get 41
                                                    f32.neg
                                                    local.get 11
                                                    i32.const 1
                                                    i32.eq
                                                    local.tee 4
                                                    select
                                                    f32.add
                                                    f32.store offset=4
                                                    local.get 15
                                                    local.get 39
                                                    f32.neg
                                                    local.get 39
                                                    local.get 19
                                                    select
                                                    local.get 40
                                                    f32.neg
                                                    local.get 40
                                                    local.get 4
                                                    select
                                                    f32.add
                                                    f32.store
                                                    local.get 3
                                                    local.get 2
                                                    i32.load offset=92
                                                    i32.ge_s
                                                    br_if 4 (;@20;)
                                                    local.get 2
                                                    i32.load offset=84
                                                    local.get 6
                                                    i32.add
                                                    call $fn_412
                                                    drop
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 3
                                                  local.get 2
                                                  i32.load offset=92
                                                  i32.ge_s
                                                  br_if 3 (;@20;)
                                                  local.get 2
                                                  i32.load offset=84
                                                  local.get 6
                                                  i32.add
                                                  local.tee 4
                                                  local.get 4
                                                  f32.load
                                                  f32.neg
                                                  f32.store
                                                  local.get 4
                                                  local.get 4
                                                  f32.load offset=4
                                                  f32.neg
                                                  f32.store offset=4
                                                end
                                                local.get 5
                                                local.get 2
                                                i32.load offset=60
                                                local.tee 11
                                                i32.ge_s
                                                br_if 2 (;@20;)
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=52
                                                  local.tee 15
                                                  local.get 5
                                                  i32.const 2
                                                  i32.shl
                                                  i32.add
                                                  local.tee 4
                                                  i32.load
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 3
                                                  local.get 11
                                                  i32.ge_u
                                                  br_if 3 (;@20;)
                                                  local.get 15
                                                  local.get 3
                                                  i32.const 2
                                                  i32.shl
                                                  i32.add
                                                  local.tee 11
                                                  i32.load
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 4
                                                    i32.const 0
                                                    i32.store
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 3
                                                  local.get 2
                                                  i32.load offset=76
                                                  local.tee 15
                                                  i32.ge_s
                                                  br_if 3 (;@20;)
                                                  local.get 5
                                                  local.get 15
                                                  i32.ge_u
                                                  br_if 3 (;@20;)
                                                  local.get 2
                                                  i32.load offset=68
                                                  local.tee 5
                                                  local.get 6
                                                  i32.add
                                                  local.tee 6
                                                  f32.load
                                                  local.get 5
                                                  local.get 10
                                                  i32.add
                                                  local.tee 5
                                                  f32.load
                                                  f32.mul
                                                  local.get 6
                                                  f32.load offset=4
                                                  local.get 5
                                                  f32.load offset=4
                                                  f32.mul
                                                  f32.add
                                                  f32.abs
                                                  f32.const 0x1.99999ap-1 (;=0.8;)
                                                  f32.gt
                                                  if  ;; label = @24
                                                    local.get 4
                                                    i32.const 2
                                                    i32.store
                                                    local.get 11
                                                    i32.const 2
                                                    i32.store
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 4
                                                  i32.const 0
                                                  i32.store
                                                  local.get 11
                                                  i32.const 0
                                                  i32.store
                                                end
                                                local.get 3
                                                i32.const 1
                                                i32.add
                                                local.tee 6
                                                local.get 2
                                                i32.load offset=92
                                                i32.lt_s
                                                br_if 0 (;@22;)
                                              end
                                            end
                                            br 1 (;@19;)
                                          end
                                          unreachable
                                        end
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      i32.const 2
                                      i32.ne
                                      br_if 8 (;@9;)
                                      local.get 2
                                      i32.load offset=184
                                      i32.const 1
                                      i32.eq
                                      br_if 8 (;@9;)
                                      local.get 2
                                      i32.const -1
                                      i32.store offset=96
                                      local.get 2
                                      i32.const -64
                                      i32.sub
                                      i32.const 2
                                      call $fn_499
                                      local.get 2
                                      i32.load offset=12
                                      i32.const 1
                                      i32.le_s
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=76
                                      i32.const 0
                                      i32.le_s
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=4
                                      local.tee 3
                                      f32.load offset=4
                                      local.set 39
                                      local.get 3
                                      f32.load offset=12
                                      local.set 40
                                      local.get 2
                                      i32.load offset=68
                                      local.tee 5
                                      local.get 3
                                      f32.load offset=8
                                      local.get 3
                                      f32.load
                                      f32.sub
                                      local.tee 41
                                      local.get 41
                                      f32.neg
                                      local.get 2
                                      i32.load offset=96
                                      i32.const 1
                                      i32.eq
                                      local.tee 3
                                      select
                                      f32.store offset=4
                                      local.get 5
                                      local.get 40
                                      local.get 39
                                      f32.sub
                                      local.tee 39
                                      f32.neg
                                      local.get 39
                                      local.get 3
                                      select
                                      f32.store
                                      local.get 2
                                      i32.load offset=76
                                      i32.const 0
                                      i32.le_s
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=68
                                      call $fn_412
                                      drop
                                      local.get 2
                                      i32.load offset=76
                                      local.tee 3
                                      i32.const 0
                                      i32.le_s
                                      br_if 1 (;@16;)
                                      local.get 3
                                      i32.const 1
                                      i32.eq
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=68
                                      local.tee 3
                                      local.get 3
                                      f32.load offset=4
                                      f32.neg
                                      f32.store offset=12
                                      local.get 3
                                      local.get 3
                                      f32.load
                                      f32.neg
                                      f32.store offset=8
                                      local.get 2
                                      i32.const 80
                                      i32.add
                                      local.tee 3
                                      call $fn_238
                                      local.get 2
                                      i32.load offset=92
                                      local.tee 5
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=84
                                      local.get 5
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      i32.const 8
                                      i32.sub
                                      i64.const 0
                                      i64.store align=4
                                      local.get 3
                                      call $fn_238
                                      local.get 2
                                      i32.load offset=92
                                      local.tee 3
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=84
                                      local.get 3
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      i32.const 8
                                      i32.sub
                                      i64.const 0
                                      i64.store align=4
                                    end
                                    local.get 2
                                    i32.const 164
                                    i32.add
                                    local.get 2
                                    i32.load offset=12
                                    call $fn_444
                                    local.get 2
                                    i32.const 116
                                    i32.add
                                    local.tee 5
                                    local.get 2
                                    i32.load offset=12
                                    call $fn_444
                                    i32.const 0
                                    local.set 3
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load offset=12
                                      i32.const 0
                                      i32.le_s
                                      if  ;; label = @18
                                        local.get 2
                                        i32.load offset=128
                                        local.set 10
                                        br 1 (;@17;)
                                      end
                                      loop  ;; label = @18
                                        local.get 5
                                        call $fn_238
                                        local.get 2
                                        i32.load offset=120
                                        local.get 2
                                        i32.load offset=128
                                        local.tee 10
                                        i32.const 24
                                        i32.mul
                                        i32.add
                                        local.tee 6
                                        i32.const 4
                                        i32.sub
                                        local.get 3
                                        i32.store
                                        local.get 6
                                        i32.const 8
                                        i32.sub
                                        local.get 3
                                        i32.store
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=12
                                        i32.lt_s
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    i32.const 1
                                    local.set 5
                                    local.get 10
                                    i32.const 0
                                    i32.le_s
                                    br_if 7 (;@9;)
                                    i32.const 0
                                    local.set 3
                                    loop  ;; label = @17
                                      local.get 3
                                      local.get 2
                                      i32.load offset=76
                                      i32.ge_s
                                      br_if 1 (;@16;)
                                      local.get 3
                                      i32.const 24
                                      i32.mul
                                      local.tee 5
                                      local.get 2
                                      i32.load offset=120
                                      i32.add
                                      local.get 3
                                      i32.const 3
                                      i32.shl
                                      local.tee 6
                                      local.get 2
                                      i32.load offset=68
                                      i32.add
                                      i64.load align=4
                                      i64.store align=4
                                      local.get 3
                                      local.get 2
                                      i32.load offset=92
                                      i32.ge_s
                                      br_if 1 (;@16;)
                                      local.get 3
                                      local.get 2
                                      i32.load offset=128
                                      i32.ge_s
                                      br_if 1 (;@16;)
                                      local.get 2
                                      i32.load offset=120
                                      local.get 5
                                      i32.add
                                      local.get 2
                                      i32.load offset=84
                                      local.get 6
                                      i32.add
                                      i64.load align=4
                                      i64.store offset=8 align=4
                                      i32.const 1
                                      local.set 5
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.tee 3
                                      local.get 2
                                      i32.load offset=128
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                    end
                                    br 7 (;@9;)
                                  end
                                  unreachable
                                end
                                local.get 6
                                i32.load offset=8
                                local.set 4
                              end
                              local.get 6
                              local.get 3
                              i32.store
                              local.get 6
                              i32.const 1
                              i32.store16 offset=36
                              local.get 6
                              local.get 4
                              local.get 10
                              i32.const 2
                              i32.shl
                              i32.const 8
                              i32.add
                              i32.const 2040
                              i32.and
                              i32.add
                              i32.store offset=8
                              local.get 6
                              local.get 6
                              i32.load offset=16
                              local.get 10
                              local.get 10
                              i32.const 1
                              i32.sub
                              local.tee 11
                              i32.and
                              i32.const 1
                              i32.shl
                              i32.add
                              local.tee 10
                              i32.store offset=16
                              local.get 4
                              i32.const 8
                              i32.sub
                              local.set 3
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 11
                                      br_table 0 (;@17;) 1 (;@16;) 3 (;@14;) 2 (;@15;) 7 (;@10;)
                                    end
                                    local.get 3
                                    f32.load
                                    br 5 (;@11;)
                                  end
                                  block  ;; label = @16
                                    local.get 3
                                    f32.load
                                    local.tee 39
                                    local.get 4
                                    f32.load
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 4
                                    i32.const 4
                                    i32.sub
                                    f32.load
                                    local.tee 40
                                    local.get 4
                                    f32.load offset=4
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 39
                                    local.get 4
                                    f32.load offset=8
                                    f32.ne
                                    br_if 0 (;@16;)
                                    local.get 40
                                    local.get 4
                                    f32.load offset=12
                                    f32.eq
                                    br_if 6 (;@10;)
                                  end
                                  local.get 7
                                  i32.const 3
                                  i32.store offset=92
                                  local.get 7
                                  i32.const 3
                                  i32.store offset=84
                                  local.get 7
                                  local.get 3
                                  i32.store offset=80
                                  local.get 7
                                  local.get 7
                                  i32.const 96
                                  i32.add
                                  local.tee 3
                                  i32.store offset=88
                                  local.get 7
                                  local.get 7
                                  i64.load offset=88 align=4
                                  i64.store offset=16
                                  local.get 7
                                  local.get 7
                                  i64.load offset=80 align=4
                                  i64.store offset=8
                                  local.get 9
                                  local.get 7
                                  i32.const 16
                                  i32.add
                                  local.get 7
                                  i32.const 8
                                  i32.add
                                  call $fn_362
                                  local.get 2
                                  local.get 3
                                  call $fn_6188
                                  br 5 (;@10;)
                                end
                                block  ;; label = @15
                                  local.get 3
                                  f32.load
                                  local.tee 39
                                  local.get 4
                                  f32.load
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 4
                                  i32.const 4
                                  i32.sub
                                  f32.load
                                  local.tee 40
                                  local.get 4
                                  f32.load offset=4
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 39
                                  local.get 4
                                  f32.load offset=8
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 40
                                  local.get 4
                                  f32.load offset=12
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 39
                                  local.get 4
                                  f32.load offset=16
                                  f32.ne
                                  br_if 0 (;@15;)
                                  local.get 40
                                  local.get 4
                                  f32.load offset=20
                                  f32.eq
                                  br_if 5 (;@10;)
                                end
                                global.get 0
                                i32.const 80
                                i32.sub
                                local.tee 4
                                global.set 0
                                local.get 4
                                i32.const 4
                                i32.store offset=44
                                local.get 4
                                i32.const 4
                                i32.store offset=36
                                local.get 4
                                local.get 3
                                i32.store offset=32
                                local.get 4
                                local.get 4
                                i32.const 48
                                i32.add
                                local.tee 3
                                i32.store offset=40
                                local.get 4
                                local.get 4
                                i64.load offset=40 align=4
                                i64.store offset=16
                                local.get 4
                                local.get 4
                                i64.load offset=32 align=4
                                i64.store offset=8
                                local.get 9
                                local.get 4
                                i32.const 16
                                i32.add
                                local.get 4
                                i32.const 8
                                i32.add
                                call $fn_362
                                local.get 2
                                i32.const 200
                                i32.add
                                local.tee 10
                                local.get 3
                                f32.const 0x1.99999ap-3 (;=0.2;)
                                call $fn_2518
                                local.tee 11
                                call $via_make_webgl_gr_context_934
                                local.get 4
                                local.get 2
                                i32.load offset=204
                                i32.store offset=28
                                local.get 10
                                local.get 3
                                local.get 3
                                i32.const 8
                                i32.or
                                local.get 4
                                i32.const -64
                                i32.sub
                                local.get 4
                                i32.const 72
                                i32.add
                                f32.const 0x1.47ae16p-5 (;=0.04;)
                                local.get 4
                                i32.const 28
                                i32.add
                                local.get 11
                                call $fn_2042
                                local.tee 3
                                call $via_make_webgl_gr_context_934
                                local.get 3
                                i32.const 1
                                i32.sub
                                local.set 11
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 3
                                    i32.const 2
                                    i32.ge_s
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 10
                                      loop  ;; label = @18
                                        local.get 10
                                        local.get 2
                                        i32.load offset=212
                                        i32.ge_s
                                        br_if 2 (;@16;)
                                        local.get 2
                                        local.get 2
                                        i32.load offset=204
                                        local.get 10
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        i32.const 2
                                        call $fn_2175
                                        local.get 10
                                        i32.const 1
                                        i32.add
                                        local.tee 10
                                        local.get 11
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 3
                                    i32.const 0
                                    i32.le_s
                                    br_if 0 (;@16;)
                                    local.get 3
                                    local.get 2
                                    i32.load offset=212
                                    i32.gt_s
                                    br_if 0 (;@16;)
                                    local.get 2
                                    local.get 2
                                    i32.load offset=204
                                    local.get 11
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.get 3
                                    i32.const 1
                                    i32.ne
                                    call $fn_2175
                                    local.get 4
                                    i32.const 80
                                    i32.add
                                    global.set 0
                                    br 1 (;@15;)
                                  end
                                  unreachable
                                end
                                br 4 (;@10;)
                              end
                              block  ;; label = @14
                                local.get 3
                                f32.load
                                local.tee 39
                                local.get 4
                                f32.load
                                f32.ne
                                br_if 0 (;@14;)
                                local.get 4
                                i32.const 4
                                i32.sub
                                f32.load
                                local.tee 40
                                local.get 4
                                f32.load offset=4
                                f32.ne
                                br_if 0 (;@14;)
                                local.get 39
                                local.get 4
                                f32.load offset=8
                                f32.ne
                                br_if 0 (;@14;)
                                local.get 40
                                local.get 4
                                f32.load offset=12
                                f32.eq
                                br_if 4 (;@10;)
                              end
                              local.get 10
                              f32.load
                              local.set 39
                              global.get 0
                              i32.const 256
                              i32.sub
                              local.tee 4
                              global.set 0
                              local.get 4
                              i32.const 3
                              i32.store offset=220
                              local.get 4
                              i32.const 3
                              i32.store offset=212
                              local.get 4
                              local.get 3
                              i32.store offset=208
                              local.get 4
                              local.get 4
                              i32.const 224
                              i32.add
                              local.tee 3
                              i32.store offset=216
                              local.get 4
                              local.get 4
                              i64.load offset=216 align=4
                              i64.store offset=24
                              local.get 4
                              local.get 4
                              i64.load offset=208 align=4
                              i64.store offset=16
                              local.get 9
                              local.get 4
                              i32.const 24
                              i32.add
                              local.get 4
                              i32.const 16
                              i32.add
                              call $fn_362
                              i32.const 0
                              local.set 10
                              local.get 4
                              i32.const 0
                              i32.store offset=204
                              local.get 4
                              local.get 4
                              i32.const 68
                              i32.add
                              local.tee 36
                              i32.store offset=64
                              local.get 4
                              i32.const 3
                              i32.store offset=36
                              local.get 4
                              local.get 3
                              i32.store offset=32
                              local.get 4
                              local.get 4
                              i64.load offset=32 align=4
                              i64.store offset=8
                              local.get 4
                              i32.const -64
                              i32.sub
                              local.get 4
                              i32.const 8
                              i32.add
                              local.get 39
                              f32.const 0x1p-2 (;=0.25;)
                              call $fn_931
                              local.set 11
                              local.get 4
                              i32.load offset=204
                              local.tee 15
                              i32.const 0
                              i32.gt_s
                              if  ;; label = @14
                                local.get 15
                                i32.const 1
                                i32.sub
                                local.set 37
                                local.get 11
                                i32.const 8
                                i32.add
                                local.set 3
                                local.get 4
                                i32.const 240
                                i32.add
                                local.set 38
                                local.get 11
                                i64.load align=4
                                local.set 47
                                loop  ;; label = @15
                                  local.get 4
                                  local.get 47
                                  i64.store offset=32
                                  local.get 4
                                  local.get 3
                                  i64.load align=4
                                  i64.store offset=40
                                  local.get 4
                                  local.get 38
                                  local.get 3
                                  i32.const 8
                                  i32.add
                                  local.get 10
                                  local.get 37
                                  i32.eq
                                  select
                                  i64.load align=4
                                  i64.store offset=48
                                  local.get 2
                                  local.get 4
                                  i32.const 32
                                  i32.add
                                  call $fn_6188
                                  local.get 3
                                  i32.const 16
                                  i32.add
                                  local.set 3
                                  local.get 4
                                  i64.load offset=48
                                  local.set 47
                                  local.get 10
                                  i32.const 1
                                  i32.add
                                  local.tee 10
                                  local.get 15
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 36
                              local.get 4
                              i32.load offset=64
                              local.tee 3
                              i32.ne
                              if  ;; label = @14
                                local.get 3
                                call $free_if_nonzero_208
                              end
                              local.get 4
                              i32.const 256
                              i32.add
                              global.set 0
                              br 3 (;@10;)
                            end
                            local.get 6
                            local.get 3
                            i32.store
                            local.get 6
                            local.get 6
                            i32.load offset=8
                            i32.const 8
                            i32.sub
                            i64.load align=4
                            local.tee 47
                            i64.store offset=20 align=4
                            local.get 6
                            local.get 6
                            i32.load offset=12
                            i64.load align=4
                            i64.store offset=28 align=4
                            local.get 6
                            i32.const 256
                            i32.store16 offset=36
                            local.get 5
                            local.set 3
                            local.get 47
                            i32.wrap_i64
                            f32.reinterpret_i32
                            br 1 (;@11;)
                          end
                          local.get 6
                          local.get 3
                          i32.store
                          local.get 6
                          local.get 6
                          i32.load offset=8
                          local.tee 3
                          i32.const 8
                          i32.sub
                          i64.load align=4
                          local.tee 47
                          i64.store offset=20 align=4
                          local.get 6
                          local.get 6
                          i32.load offset=12
                          i64.load align=4
                          i64.store offset=28 align=4
                          local.get 6
                          local.get 3
                          i32.const 8
                          i32.add
                          i32.store offset=8
                          local.get 6
                          local.get 3
                          i32.store offset=12
                          local.get 6
                          i32.const 256
                          i32.store16 offset=36
                          local.get 5
                          local.set 3
                          local.get 47
                          i32.wrap_i64
                          f32.reinterpret_i32
                        end
                        local.get 3
                        f32.load offset=8
                        f32.eq
                        if  ;; label = @11
                          local.get 3
                          f32.load offset=4
                          local.get 3
                          f32.load offset=12
                          f32.eq
                          br_if 1 (;@10;)
                        end
                        local.get 3
                        i64.load offset=8 align=4
                        local.set 47
                        local.get 9
                        i32.load offset=36
                        local.tee 3
                        i32.const 192
                        i32.and
                        i32.const 128
                        i32.eq
                        if  ;; label = @11
                          local.get 9
                          i32.const 15
                          i32.const 15
                          i32.const 15
                          i32.const 192
                          local.get 9
                          f32.load offset=32
                          f32.const 0x1p+0 (;=1;)
                          f32.ne
                          select
                          local.get 9
                          f32.load offset=28
                          f32.const 0x0p+0 (;=0;)
                          f32.ne
                          select
                          local.get 9
                          f32.load offset=24
                          f32.const 0x0p+0 (;=0;)
                          f32.ne
                          select
                          local.tee 3
                          i32.store offset=36
                        end
                        block  ;; label = @11
                          local.get 3
                          i32.const 8
                          i32.and
                          if  ;; label = @12
                            local.get 7
                            local.get 47
                            i64.store
                            local.get 7
                            local.get 47
                            i64.store offset=96
                            local.get 7
                            i32.const 88
                            i32.add
                            local.get 9
                            local.get 7
                            call $fn_377
                            br 1 (;@11;)
                          end
                          local.get 7
                          local.get 9
                          f32.load offset=8
                          local.get 9
                          f32.load
                          local.get 47
                          i32.wrap_i64
                          f32.reinterpret_i32
                          local.tee 39
                          f32.mul
                          local.get 9
                          f32.load offset=4
                          local.get 47
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          f32.reinterpret_i32
                          local.tee 40
                          f32.mul
                          f32.add
                          f32.add
                          f32.store offset=88
                          local.get 7
                          local.get 9
                          f32.load offset=20
                          local.get 9
                          f32.load offset=12
                          local.get 39
                          f32.mul
                          local.get 9
                          f32.load offset=16
                          local.get 40
                          f32.mul
                          f32.add
                          f32.add
                          f32.store offset=92
                        end
                        local.get 2
                        local.get 7
                        i32.const 88
                        i32.add
                        i32.const 0
                        call $fn_2175
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 7
                    i32.const 128
                    i32.add
                    global.set 0
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.load offset=184
                                i32.const 2
                                i32.sub
                                br_table 1 (;@13;) 0 (;@14;) 2 (;@12;)
                              end
                              local.get 2
                              local.get 2
                              i32.const 116
                              i32.add
                              local.get 9
                              call $fn_829
                              local.get 2
                              f32.load offset=180
                              f32.mul
                              f32.const 0x1p-1 (;=0.5;)
                              f32.mul
                              f32.const 0x1p-1 (;=0.5;)
                              f32.add
                              f32.const 0x0p+0 (;=0;)
                              local.get 12
                              i32.const 16
                              i32.add
                              local.tee 7
                              i32.const 0
                              i32.store offset=12
                              local.get 7
                              i64.const 0
                              i64.store offset=4 align=4
                              local.get 7
                              i32.const 24
                              i32.store
                              local.get 7
                              call $fn_2754
                              i32.const 0
                              local.set 6
                              local.get 2
                              i32.const 0
                              i32.store offset=112
                              local.get 7
                              local.get 2
                              call $fn_1070
                              local.get 7
                              local.get 2
                              call $fn_1069
                              block  ;; label = @14
                                local.get 7
                                i32.load offset=12
                                local.tee 4
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 7
                                i32.load offset=4
                                local.set 10
                                local.get 4
                                i32.const 4
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 4
                                  i32.const 2147483644
                                  i32.and
                                  local.set 11
                                  loop  ;; label = @16
                                    local.get 10
                                    local.get 6
                                    i32.const 24
                                    i32.mul
                                    i32.add
                                    local.tee 5
                                    local.get 5
                                    i32.load offset=16
                                    i32.store offset=20
                                    local.get 5
                                    local.get 5
                                    i32.load offset=40
                                    i32.store offset=44
                                    local.get 5
                                    local.get 5
                                    i32.load offset=64
                                    i32.store offset=68
                                    local.get 5
                                    local.get 5
                                    i32.load offset=88
                                    i32.store offset=92
                                    local.get 6
                                    i32.const 4
                                    i32.add
                                    local.set 6
                                    local.get 17
                                    i32.const 4
                                    i32.add
                                    local.tee 17
                                    local.get 11
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 4
                                i32.const 3
                                i32.and
                                local.tee 17
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 0
                                local.set 5
                                loop  ;; label = @15
                                  local.get 10
                                  local.get 6
                                  i32.const 24
                                  i32.mul
                                  i32.add
                                  local.tee 11
                                  local.get 11
                                  i32.load offset=16
                                  i32.store offset=20
                                  local.get 6
                                  i32.const 1
                                  i32.add
                                  local.set 6
                                  local.get 5
                                  i32.const 1
                                  i32.add
                                  local.tee 5
                                  local.get 17
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 2
                              i32.const -64
                              i32.sub
                              local.get 2
                              i32.load offset=76
                              local.get 4
                              i32.add
                              call $via_make_webgl_gr_context_934
                              local.get 7
                              i32.load offset=12
                              i32.const 0
                              i32.gt_s
                              if  ;; label = @14
                                i32.const 0
                                local.set 5
                                loop  ;; label = @15
                                  local.get 7
                                  i32.load offset=4
                                  local.get 5
                                  i32.const 24
                                  i32.mul
                                  i32.add
                                  local.tee 4
                                  i32.load offset=16
                                  local.tee 6
                                  i32.const 0
                                  i32.lt_s
                                  br_if 6 (;@9;)
                                  local.get 6
                                  local.get 2
                                  i32.load offset=76
                                  i32.ge_s
                                  br_if 6 (;@9;)
                                  local.get 2
                                  i32.load offset=68
                                  local.get 6
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.get 4
                                  i64.load align=4
                                  i64.store align=4
                                  local.get 5
                                  i32.const 1
                                  i32.add
                                  local.tee 5
                                  local.get 7
                                  i32.load offset=12
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 2
                              i32.const 0
                              i32.store offset=92
                              local.get 2
                              local.get 7
                              f32.const 0x0p+0 (;=0;)
                              f32.const 0x0p+0 (;=0;)
                              f32.const 0x1p+0 (;=1;)
                              f32.const 0x1p+0 (;=1;)
                              local.get 12
                              call $fn_2755
                              drop
                              local.get 7
                              call $fn_264
                              drop
                              br 3 (;@10;)
                            end
                            local.get 2
                            local.get 2
                            i32.const 116
                            i32.add
                            local.get 9
                            call $fn_829
                            local.tee 42
                            local.get 2
                            f32.load offset=180
                            f32.mul
                            f32.const 0x1p-1 (;=0.5;)
                            f32.mul
                            f32.const -0x1p-1 (;=-0.5;)
                            f32.add
                            f32.const 0x1p+0 (;=1;)
                            local.get 12
                            i32.const 16
                            i32.add
                            local.tee 5
                            i32.const 0
                            i32.store offset=12
                            local.get 5
                            i64.const 0
                            i64.store offset=4 align=4
                            local.get 5
                            i32.const 24
                            i32.store
                            local.get 5
                            call $fn_2754
                            local.get 5
                            local.get 2
                            call $fn_1070
                            local.get 5
                            local.get 2
                            call $fn_1069
                            local.get 12
                            i32.const 0
                            i32.store offset=12
                            local.get 12
                            i64.const 0
                            i64.store offset=4 align=4
                            local.get 12
                            i32.const 24
                            i32.store
                            local.get 2
                            local.get 5
                            f32.const 0x1p+0 (;=1;)
                            f32.const 0x0p+0 (;=0;)
                            local.get 12
                            call $fn_2754
                            local.get 12
                            call $fn_264
                            drop
                            br 1 (;@11;)
                          end
                          local.get 12
                          i32.const 16
                          i32.add
                          local.tee 5
                          i32.const 0
                          i32.store offset=12
                          local.get 5
                          i64.const 0
                          i64.store offset=4 align=4
                          local.get 5
                          i32.const 24
                          i32.store
                          local.get 2
                          local.get 2
                          i32.const 116
                          i32.add
                          f32.const 0x1p-1 (;=0.5;)
                          f32.const 0x0p+0 (;=0;)
                          local.get 5
                          call $fn_2754
                        end
                        local.get 5
                        call $fn_264
                        drop
                        local.get 2
                        i32.const 0
                        i32.store offset=92
                        block  ;; label = @11
                          local.get 2
                          i32.load offset=184
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=128
                          i32.const 3
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 2
                          local.get 2
                          i32.const 116
                          i32.add
                          f32.const 0x0p+0 (;=0;)
                          f32.const 0x1p+0 (;=1;)
                          local.get 42
                          local.get 2
                          f32.load offset=180
                          f32.mul
                          f32.const 0x1p-1 (;=0.5;)
                          f32.mul
                          f32.const -0x1p-1 (;=-0.5;)
                          f32.add
                          local.tee 42
                          f32.const 0x1p+0 (;=1;)
                          local.get 12
                          i32.const 16
                          i32.add
                          call $fn_2755
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 2
                          local.get 12
                          i32.load offset=16
                          local.get 42
                          f32.const 0x1p+0 (;=1;)
                          local.get 42
                          f32.const 0x1p+0 (;=1;)
                          f32.add
                          f32.const 0x0p+0 (;=0;)
                          local.get 12
                          call $fn_2755
                          drop
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 2
                        i32.const 116
                        i32.add
                        f32.const 0x0p+0 (;=0;)
                        f32.const 0x1p-1 (;=0.5;)
                        f32.const 0x1p-1 (;=0.5;)
                        f32.const 0x1p+0 (;=1;)
                        local.get 12
                        i32.const 16
                        i32.add
                        call $fn_2755
                        drop
                      end
                      local.get 12
                      i32.const 32
                      i32.add
                      global.set 0
                      local.get 3
                      br 1 (;@8;)
                    end
                    unreachable
                  end
                  i32.eqz
                  br_if 3 (;@4;)
                  drop
                  block  ;; label = @8
                    local.get 50
                    local.get 8
                    i64.load32_s offset=124
                    local.tee 53
                    i64.add
                    i64.const 65536
                    i64.lt_s
                    if  ;; label = @9
                      local.get 49
                      local.set 47
                      local.get 50
                      local.set 48
                      br 1 (;@8;)
                    end
                    i64.const 0
                    local.set 47
                    i64.const 0
                    local.set 48
                    local.get 0
                    local.get 1
                    local.get 50
                    i32.wrap_i64
                    local.get 16
                    local.get 13
                    local.get 49
                    i32.wrap_i64
                    local.get 14
                    call $fn_6186
                    br_if 0 (;@8;)
                    local.get 13
                    call $free_if_nonzero_208
                    local.get 14
                    call $free_if_nonzero_208
                    i32.const 1
                    br 4 (;@4;)
                  end
                  local.get 52
                  local.get 48
                  local.get 53
                  i64.add
                  local.tee 50
                  i64.lt_s
                  if  ;; label = @8
                    local.get 50
                    local.get 52
                    i64.const 1
                    i64.shl
                    local.tee 49
                    local.get 49
                    local.get 50
                    i64.lt_s
                    select
                    local.tee 52
                    local.get 54
                    i64.mul
                    local.tee 49
                    i64.const 2147483648
                    i64.ge_s
                    if  ;; label = @9
                      local.get 13
                      call $free_if_nonzero_208
                      local.get 14
                      call $free_if_nonzero_208
                      i32.const 116198
                      i32.const 0
                      call $fn_231
                      br 4 (;@5;)
                    end
                    local.get 13
                    local.get 49
                    i32.wrap_i64
                    call $fn_588
                    local.set 13
                  end
                  local.get 51
                  local.get 47
                  local.get 8
                  i64.load32_s offset=224
                  i64.add
                  local.tee 49
                  i64.lt_s
                  if  ;; label = @8
                    local.get 49
                    local.get 51
                    i64.const 1
                    i64.shl
                    local.tee 51
                    local.get 49
                    local.get 51
                    i64.gt_s
                    select
                    local.tee 51
                    i64.const 1073741824
                    i64.ge_s
                    if  ;; label = @9
                      local.get 13
                      call $free_if_nonzero_208
                      local.get 14
                      call $free_if_nonzero_208
                      i32.const 116240
                      i32.const 0
                      call $fn_231
                      br 4 (;@5;)
                    end
                    local.get 14
                    local.get 51
                    i32.wrap_i64
                    i32.const 1
                    i32.shl
                    call $fn_588
                    local.set 14
                  end
                  local.get 8
                  i64.const 69784829952
                  i64.store offset=96
                  local.get 8
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=80
                  local.get 8
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=64
                  i32.const 0
                  local.set 6
                  local.get 0
                  i32.load8_u offset=133
                  i32.const 4
                  i32.and
                  if  ;; label = @8
                    local.get 8
                    i32.const 16
                    i32.add
                    local.get 9
                    call $fn_303
                    local.get 8
                    i32.load8_u offset=56
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 8
                      local.get 8
                      i64.load offset=48 align=4
                      i64.store offset=96
                      local.get 8
                      local.get 8
                      v128.load offset=32 align=4
                      v128.store offset=80
                      local.get 8
                      local.get 8
                      v128.load offset=16 align=4
                      v128.store offset=64
                    end
                    local.get 8
                    i32.const -64
                    i32.sub
                    local.set 6
                  end
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load8_u offset=140
                    local.tee 4
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=60
                      local.set 21
                      local.get 9
                      i32.load offset=56
                      local.set 22
                      local.get 9
                      i32.load offset=52
                      local.set 23
                      local.get 9
                      i32.load offset=48
                      br 1 (;@8;)
                    end
                    local.get 9
                    i32.const 48
                    i32.add
                    call $fn_449
                  end
                  local.set 10
                  local.get 48
                  i32.wrap_i64
                  local.set 7
                  local.get 8
                  i32.load offset=124
                  local.tee 9
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 13
                  local.get 7
                  local.get 16
                  i32.mul
                  i32.add
                  local.set 5
                  i32.const 0
                  local.set 3
                  local.get 6
                  i32.eqz
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 3
                      local.get 9
                      i32.ge_s
                      br_if 2 (;@7;)
                      local.get 8
                      i32.load offset=116
                      local.get 3
                      i32.const 3
                      i32.shl
                      i32.add
                      i64.load align=4
                      local.set 48
                      local.get 5
                      local.get 10
                      i32.store offset=8 align=1
                      local.get 5
                      local.get 48
                      i64.store align=1
                      local.get 4
                      if (result i32)  ;; label = @10
                        local.get 5
                        local.get 21
                        i32.store offset=20 align=1
                        local.get 5
                        local.get 22
                        i32.store offset=16 align=1
                        local.get 5
                        local.get 23
                        i32.store offset=12 align=1
                        local.get 5
                        i32.const 24
                        i32.add
                      else
                        local.get 5
                        i32.const 12
                        i32.add
                      end
                      local.set 5
                      local.get 3
                      local.get 8
                      i32.load offset=140
                      i32.ge_s
                      br_if 2 (;@7;)
                      local.get 5
                      local.get 8
                      i32.load offset=132
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.store align=1
                      local.get 5
                      i32.const 4
                      i32.add
                      local.set 5
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      local.get 8
                      i32.load offset=124
                      local.tee 9
                      i32.lt_s
                      br_if 0 (;@9;)
                      br 3 (;@6;)
                    end
                    unreachable
                  end
                  loop  ;; label = @8
                    local.get 3
                    i32.const 3
                    i32.shl
                    local.tee 12
                    local.get 8
                    i32.load offset=116
                    i32.add
                    i64.load align=4
                    local.set 48
                    local.get 6
                    i32.load offset=36
                    local.tee 9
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
                      f32.load offset=32
                      f32.const 0x1p+0 (;=1;)
                      f32.ne
                      select
                      local.get 6
                      f32.load offset=28
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      select
                      local.get 6
                      f32.load offset=24
                      f32.const 0x0p+0 (;=0;)
                      f32.ne
                      select
                      local.tee 9
                      i32.store offset=36
                    end
                    block  ;; label = @9
                      local.get 9
                      i32.const 8
                      i32.and
                      if  ;; label = @10
                        local.get 8
                        local.get 48
                        i64.store offset=8
                        local.get 8
                        local.get 48
                        i64.store offset=16
                        local.get 8
                        i32.const 328
                        i32.add
                        local.get 6
                        local.get 8
                        i32.const 8
                        i32.add
                        call $fn_377
                        br 1 (;@9;)
                      end
                      local.get 8
                      local.get 6
                      f32.load offset=8
                      local.get 6
                      f32.load
                      local.get 48
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 42
                      f32.mul
                      local.get 6
                      f32.load offset=4
                      local.get 48
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      f32.reinterpret_i32
                      local.tee 39
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=328
                      local.get 8
                      local.get 6
                      f32.load offset=20
                      local.get 6
                      f32.load offset=12
                      local.get 42
                      f32.mul
                      local.get 6
                      f32.load offset=16
                      local.get 39
                      f32.mul
                      f32.add
                      f32.add
                      f32.store offset=332
                    end
                    local.get 3
                    local.get 8
                    i32.load offset=124
                    i32.ge_s
                    br_if 1 (;@7;)
                    local.get 8
                    i64.load offset=328
                    local.set 48
                    local.get 8
                    i32.load offset=116
                    local.get 12
                    i32.add
                    i64.load align=4
                    local.set 53
                    local.get 5
                    local.get 10
                    i32.store offset=8 align=1
                    local.get 5
                    local.get 53
                    i64.store align=1
                    local.get 4
                    if (result i32)  ;; label = @9
                      local.get 5
                      local.get 21
                      i32.store offset=20 align=1
                      local.get 5
                      local.get 22
                      i32.store offset=16 align=1
                      local.get 5
                      local.get 23
                      i32.store offset=12 align=1
                      local.get 5
                      i32.const 24
                      i32.add
                    else
                      local.get 5
                      i32.const 12
                      i32.add
                    end
                    local.tee 5
                    local.get 48
                    i64.store align=1
                    local.get 3
                    local.get 8
                    i32.load offset=140
                    i32.ge_s
                    br_if 1 (;@7;)
                    local.get 5
                    local.get 8
                    i32.load offset=132
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.store offset=8 align=1
                    local.get 5
                    i32.const 12
                    i32.add
                    local.set 5
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 8
                    i32.load offset=124
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                unreachable
              end
              block  ;; label = @6
                local.get 8
                i32.load offset=224
                local.tee 9
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 14
                local.get 47
                i32.wrap_i64
                i32.const 1
                i32.shl
                i32.add
                local.set 6
                i32.const 0
                local.set 3
                local.get 8
                i32.load offset=216
                local.set 4
                local.get 9
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 9
                  i32.const 2147483644
                  i32.and
                  local.set 3
                  local.get 7
                  i16x8.splat
                  local.set 55
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    local.get 6
                    local.get 5
                    i32.const 1
                    i32.shl
                    i32.add
                    local.get 55
                    local.get 4
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    v128.load align=4
                    local.get 55
                    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
                    i16x8.add
                    v128.store64_lane align=2 0
                    local.get 5
                    i32.const 4
                    i32.add
                    local.tee 5
                    local.get 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 3
                  local.get 9
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 6
                  local.get 3
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 4
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load16_u
                  local.get 7
                  i32.add
                  i32.store16
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              i32.const 0
              br 1 (;@4;)
            end
            local.get 47
            local.set 49
            local.get 48
            local.set 50
            i32.const 1
          end
          local.set 5
          local.get 34
          call $fn_264
          drop
          local.get 33
          call $fn_264
          drop
          local.get 31
          call $fn_264
          drop
          local.get 32
          call $fn_264
          drop
          local.get 30
          call $fn_264
          drop
          local.get 29
          call $fn_264
          drop
          local.get 28
          call $fn_264
          drop
          local.get 27
          call $fn_264
          drop
          local.get 26
          call $fn_264
          drop
          local.get 25
          call $fn_264
          drop
          local.get 24
          call $fn_264
          drop
          local.get 2
          call $fn_264
          drop
          i32.const 0
          local.set 3
          block  ;; label = @4
            local.get 5
            br_table 0 (;@4;) 3 (;@1;) 3 (;@1;) 3 (;@1;) 0 (;@4;) 3 (;@1;)
          end
          local.get 18
          i32.const 1
          i32.add
          local.tee 18
          local.get 20
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 50
          i64.const 2147483647
          i64.gt_s
          br_if 0 (;@3;)
          local.get 49
          i64.const 2147483647
          i64.gt_s
          br_if 0 (;@3;)
          i32.const 0
          local.get 0
          local.get 1
          local.get 50
          i32.wrap_i64
          local.get 16
          local.get 13
          local.get 49
          i32.wrap_i64
          local.get 14
          call $fn_6186
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        i32.const 1
      end
      local.set 3
      local.get 13
      call $free_if_nonzero_208
      local.get 14
      call $free_if_nonzero_208
    end
    local.get 8
    i32.const 336
    i32.add
    global.set 0
    local.get 3)
  ;; Function 12163
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8415
  (func $fn_12163 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.load8_u offset=133
    local.set 10
    local.get 9
    i32.const 2
    i32.const 1
    local.get 0
    i32.load8_u offset=140
    select
    i32.store offset=28
    local.get 9
    i32.const 872788
    v128.load align=4
    v128.store offset=32 align=4
    local.get 9
    i32.const 255
    i32.store8 offset=24
    local.get 9
    i32.const 3
    i32.const 2
    local.get 10
    i32.const 8
    i32.and
    select
    i32.store offset=20
    local.get 9
    i32.const 0
    i32.store offset=16
    local.get 9
    local.get 10
    i32.const 1
    i32.shr_u
    i32.const 2
    i32.and
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      local.get 9
      i32.const 28
      i32.add
      local.get 9
      i32.const 20
      i32.add
      local.get 9
      i32.const 12
      i32.add
      i32.const 908636
      call $fn_1600
      local.tee 10
      i32.eqz
      if  ;; label = @2
        i32.const 116949
        i32.const 0
        call $fn_423
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.const 128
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
      call $fn_1845
      i32.store offset=160
    end
    local.get 9
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12164
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::programInfo() | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8414
  (func $fn_12164 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=160)
  ;; Function 12165
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::fixedFunctionFlags() const | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8413
  (func $fn_12165 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 128
    i32.add
    call $fn_2188)
  ;; Function 12166
  ;; Public source: portable::cmpeq_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 705
  (func $fn_12166 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    f32x4.eq
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    f32x4.eq
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    f32x4.eq
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    f32x4.eq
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
  ;; Function 12167
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8412
  (func $fn_12167 (type 9) (param i32 i32 i32 i32 i32)
    (local i32)
    local.get 1
    i32.load offset=120
    local.tee 5
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 0
    local.get 1
    i32.const 128
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.load offset=116
    local.get 5
    i32.const 80
    i32.mul
    i32.add
    i32.const 32
    i32.sub
    local.get 1
    i32.const 140
    i32.add
    call $fn_1604)
  ;; Function 12168
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8411
  (func $fn_12168 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=156
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load offset=160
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
    i32.const 0
    local.set 3
    local.get 0
    i32.load offset=160
    local.tee 2
    i32.load offset=132
    local.set 4
    local.get 2
    i32.load offset=124
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.load offset=216
      local.tee 2
      i32.load offset=24
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 0
      local.get 5
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.store offset=24
    end
    i32.const 1
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=156
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=148
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call $fn_704
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=156
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 2)
  ;; Function 12169
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: likely
  ;; Initial table slot: 8410
  (func $fn_12169 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    i32.const 2
    local.set 2
    local.get 0
    i32.const 128
    i32.add
    local.get 1
    i32.const 128
    i32.add
    i32.const 0
    call $fn_1603
    if  ;; label = @1
      local.get 1
      i32.load offset=116
      local.set 9
      block  ;; label = @2
        local.get 1
        i32.load offset=120
        local.tee 5
        local.get 0
        i32.load offset=124
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=120
        local.tee 2
        i32.sub
        i32.le_s
        if  ;; label = @3
          local.get 0
          i32.load offset=116
          local.set 3
          br 1 (;@2;)
        end
        i32.const 53687091
        local.get 2
        i32.sub
        local.get 5
        i32.lt_s
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=120
          local.set 2
        end
        local.get 4
        i64.const 53687091
        i64.store offset=24
        local.get 4
        i32.const 80
        i32.store offset=16
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 16
        i32.add
        local.get 2
        local.get 5
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 4
        i32.load offset=12
        local.set 6
        local.get 4
        i32.load offset=8
        local.set 3
        block  ;; label = @3
          local.get 0
          i32.load offset=120
          i32.const 80
          i32.mul
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.load offset=116
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=124
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=116
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 3
        i32.store offset=116
        local.get 0
        local.get 6
        i32.const 80
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=124
        local.get 0
        i32.load offset=120
        local.set 2
      end
      local.get 0
      local.get 2
      local.get 5
      i32.add
      i32.store offset=120
      local.get 5
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.const 80
        i32.mul
        i32.add
        local.set 10
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 10
          local.get 6
          i32.const 80
          i32.mul
          local.tee 2
          i32.add
          local.tee 3
          local.get 2
          local.get 9
          i32.add
          local.tee 2
          v128.load align=4
          v128.store align=4
          local.get 3
          local.get 2
          i64.load offset=32 align=4
          i64.store offset=32 align=4
          local.get 3
          local.get 2
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          local.get 3
          i32.const 40
          i32.add
          local.set 7
          local.get 2
          i32.load offset=40
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 7
          local.get 8
          i32.store
          local.get 7
          local.get 2
          i32.load16_u offset=44
          i32.store16 offset=4
          local.get 3
          local.get 2
          i64.load offset=69 align=1
          i64.store offset=69 align=1
          local.get 3
          i32.const -64
          i32.sub
          local.get 2
          i32.const -64
          i32.sub
          i64.load align=4
          i64.store align=4
          local.get 3
          local.get 2
          v128.load offset=48 align=4
          v128.store offset=48 align=4
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 0
      i32.load8_u offset=140
      local.get 1
      i32.load8_u offset=140
      i32.or
      i32.store8 offset=140
      i32.const 0
      local.set 2
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 12170
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8409
  (func $fn_12170 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=160
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    local.get 0
    i32.load offset=128
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12171
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::name() const | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8408
  (func $fn_12171 (type 1) (param i32) (result i32)
    i32.const 45964)
  ;; Function 12172
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::~AAFlatteningConvexPathOp() | match: likely
  ;; Initial table slot: 8407
  (func $fn_12172 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 144
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 128
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=120
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=116
      local.tee 1
      local.get 2
      i32.const 80
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 40
        i32.add
        call $fn_217
        drop
        local.get 1
        i32.const 80
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=124
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=116
      call $free_if_nonzero_208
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
  ;; Function 12173
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::~AAFlatteningConvexPathOp() | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: exact
  ;; Initial table slot: 8406
  (func $fn_12173 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 144
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 128
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=120
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=116
      local.tee 1
      local.get 2
      i32.const 80
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 40
        i32.add
        call $fn_217
        drop
        local.get 1
        i32.const 80
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=124
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=116
      call $free_if_nonzero_208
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
  ;; Function 12174
  ;; Initial table slot: 8403
  (func $fn_12174 (type 1) (param i32) (result i32)
    i32.const 42621)
  ;; Function 12175
  ;; Public source: skgpu::ganesh::AALinearizingConvexPathRenderer::onDrawPath(skgpu::ganesh::PathRenderer::DrawPathArgs const&) | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: close
  ;; Initial table slot: 8404
  (func $fn_12175 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load
    i32.load offset=16
    local.tee 2
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 48
      i32.add
      local.get 0
      i32.const 24
      i32.add
      i32.const 54914
      call $fn_236
      local.tee 2
      call $fn_352
      local.get 2
      call $fn_209
      drop
    end
    local.get 0
    i32.const 8
    i32.add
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
    i32.load offset=28
    local.tee 3
    i32.const 56
    i32.add
    call $fn_263
    local.set 4
    local.get 1
    i32.load offset=28
    local.tee 2
    i32.const 56
    i32.add
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=72
        br_if 0 (;@2;)
        f32.const -0x1p+0 (;=-1;)
        local.set 8
        i32.const 0
        br 1 (;@1;)
      end
      local.get 2
      f32.load offset=60
      local.set 8
      local.get 2
      i32.load16_u offset=70
    end
    local.set 6
    local.get 1
    i32.load offset=24
    local.set 3
    local.get 2
    f32.load offset=64
    local.set 9
    local.get 1
    i32.load offset=4
    local.set 4
    call $fn_263
    local.set 5
    local.get 1
    i32.load offset=8
    local.set 7
    local.get 0
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=56
    local.get 0
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=40 align=8
    local.get 0
    local.get 3
    v128.load align=4
    v128.store offset=24 align=8
    local.get 0
    i32.const 16
    i32.add
    local.set 2
    local.get 0
    i32.load offset=8
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 3
    i32.store
    local.get 2
    local.get 0
    i32.load16_u offset=12
    i32.store16 offset=4
    local.get 2
    local.set 3
    local.get 0
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=64 align=8
    block (result i32)  ;; label = @1
      local.get 4
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 164
        call $allocate_or_abort_207
        i32.const 0
        local.get 0
        i32.const -64
        i32.sub
        local.get 0
        i32.const 24
        i32.add
        local.get 2
        local.get 8
        local.get 5
        local.get 6
        i32.const 255
        i32.and
        local.get 9
        local.get 7
        call $fn_6187
        br 1 (;@1;)
      end
      i32.const 180
      call $allocate_or_abort_207
      local.tee 2
      local.get 2
      i32.const 164
      i32.add
      local.get 4
      call $fn_488
      local.get 0
      i32.const -64
      i32.sub
      local.get 0
      i32.const 24
      i32.add
      local.get 3
      local.get 8
      local.get 5
      local.get 6
      i32.const 255
      i32.and
      local.get 9
      local.get 7
      call $fn_6187
    end
    local.set 2
    local.get 3
    call $fn_217
    drop
    local.get 1
    i32.load offset=16
    local.set 3
    local.get 1
    i32.load offset=12
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 3
    local.get 2
    local.get 0
    i32.const 24
    i32.add
    local.tee 2
    call $fn_454
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=40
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
    i32.const 8
    i32.add
    call $fn_217
    drop
    local.get 0
    i32.const 80
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 12176
  ;; Public source: portable::cmpeq_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 704
  (func $fn_12176 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    f32x4.eq
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    f32x4.eq
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    f32x4.eq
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
  ;; Function 12177
  ;; Initial table slot: 8405
  (func $fn_12177 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=28
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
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
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.load offset=72
      br_if 0 (;@1;)
      local.get 2
      i32.load8_u offset=4
      i32.const 1
      i32.shr_u
      local.get 2
      i32.load8_u offset=55
      local.get 2
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      select
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      call $fn_718
      local.get 0
      f32.load offset=24
      local.get 0
      f32.load offset=16
      f32.sub
      f32.const 0x0p+0 (;=0;)
      f32.le
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=16
        call $fn_718
        local.get 0
        f32.load offset=12
        local.get 0
        f32.load offset=4
        f32.sub
        f32.const 0x0p+0 (;=0;)
        f32.le
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 3
        i32.const 56
        i32.add
        local.tee 2
        call $fn_263
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 2
          call $fn_263
          i32.const 3
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        call $fn_926
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=12
        call $fn_829
        local.get 3
        f32.load offset=60
        f32.mul
        local.tee 5
        f32.const 0x1p+0 (;=1;)
        f32.lt
        if  ;; label = @3
          local.get 2
          call $fn_263
          i32.const 2
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 1
        i32.load offset=16
        local.set 1
        local.get 5
        f32.const 0x1.4p+4 (;=20;)
        f32.gt
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=52
          i32.const 2
          i32.ne
          br_if 2 (;@1;)
        end
        local.get 1
        call $fn_5257
        i32.eqz
        br_if 1 (;@1;)
        i32.const 2
        i32.const 0
        local.get 3
        i32.load8_u offset=70
        i32.const 16
        i32.shl
        i32.const 65536
        i32.ne
        select
        local.set 4
        br 1 (;@1;)
      end
      local.get 2
      call $fn_263
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.load offset=36
      local.tee 1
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
        local.tee 1
        i32.store offset=36
      end
      local.get 1
      i32.const -1
      i32.xor
      i32.const 2
      i32.shr_u
      i32.const 2
      i32.and
      local.set 4
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0
    local.get 4)
  ;; Function 12178
  ;; Public source: portable::cmpeq_2_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 703
  (func $fn_12178 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    f32x4.eq
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    f32x4.eq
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
  ;; Function 12179
  ;; Public source: (anonymous namespace)::AAHairlineOp::onPrepareDraws(GrMeshDrawTarget*) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: likely
  ;; Initial table slot: 8401
  (func $fn_12179 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64 i64 i64 i64 v128)
    global.get 0
    i32.const 4048
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=108
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 3332
                  i32.add
                  local.get 0
                  i32.load offset=104
                  call $fn_303
                  i32.const 1
                  local.set 5
                  local.get 2
                  i32.load8_u offset=3372
                  i32.const 1
                  i32.ne
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=108
                  local.tee 13
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=104
                  local.tee 3
                  i32.load offset=36
                  local.tee 4
                  i32.const 192
                  i32.and
                  i32.const 128
                  i32.eq
                  if  ;; label = @8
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
                    local.tee 4
                    i32.store offset=36
                    local.get 0
                    i32.load offset=108
                    local.set 13
                  end
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.const 8
                        i32.and
                        if  ;; label = @11
                          local.get 13
                          i32.const 0
                          i32.le_s
                          br_if 4 (;@7;)
                          local.get 2
                          i32.load8_u offset=3372
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 0
                          i32.load offset=104
                          local.set 23
                          local.get 2
                          i32.const 3332
                          i32.add
                          local.set 17
                        end
                        local.get 2
                        i64.const 1099511627776
                        i64.store offset=3324 align=4
                        local.get 2
                        local.get 2
                        i32.const 2296
                        i32.add
                        i32.store offset=3320
                        local.get 2
                        i64.const 1099511627776
                        i64.store offset=2288 align=4
                        local.get 2
                        local.get 2
                        i32.const 1260
                        i32.add
                        i32.store offset=2284
                        local.get 2
                        i64.const 1099511627776
                        i64.store offset=1252 align=4
                        local.get 2
                        local.get 2
                        i32.const 224
                        i32.add
                        i32.store offset=1248
                        i32.const 1
                        local.set 4
                        local.get 2
                        i32.const 1
                        i32.store offset=220
                        local.get 2
                        i64.const 0
                        i64.store offset=212 align=4
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=108
                        call_indirect (type 1)
                        i32.const 0
                        local.get 13
                        i32.const 0
                        i32.le_s
                        br_if 2 (;@8;)
                        drop
                        local.get 2
                        i32.const 2284
                        i32.add
                        local.set 18
                        local.get 2
                        i32.const 3320
                        i32.add
                        local.set 24
                        local.get 2
                        i32.const 3792
                        i32.add
                        i64.extend_i32_u
                        i64.const 8589934592
                        i64.or
                        local.set 48
                        local.get 2
                        i32.const 3396
                        i32.add
                        local.set 19
                        local.get 2
                        i32.const 3952
                        i32.add
                        local.set 11
                        local.get 2
                        i32.const 3936
                        i32.add
                        i32.const 8
                        i32.or
                        local.set 20
                        local.get 2
                        i32.const 3964
                        i32.add
                        local.set 10
                        local.get 2
                        i32.const 3648
                        i32.add
                        local.set 21
                        i32.load offset=12
                        i32.load8_u
                        i32.const 1
                        i32.and
                        local.set 25
                        i32.const 1
                        local.set 15
                        loop  ;; label = @11
                          local.get 9
                          local.get 0
                          i32.load offset=108
                          i32.ge_s
                          br_if 4 (;@7;)
                          local.get 0
                          i32.load offset=104
                          local.get 9
                          i32.const 68
                          i32.mul
                          i32.add
                          local.tee 5
                          f32.load offset=64
                          local.set 30
                          local.get 2
                          local.get 24
                          i32.store offset=3932
                          local.get 2
                          local.get 18
                          i32.store offset=3928
                          local.get 2
                          local.get 2
                          i32.const 212
                          i32.add
                          i32.store offset=3924
                          local.get 2
                          i32.const 0
                          i32.store offset=3920
                          local.get 5
                          i32.load offset=36
                          local.tee 4
                          i32.const 192
                          i32.and
                          i32.const 128
                          i32.eq
                          if  ;; label = @12
                            local.get 5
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
                            i32.store offset=36
                          end
                          local.get 2
                          local.get 4
                          i32.const 3
                          i32.shr_u
                          i32.const 1
                          i32.and
                          i32.store8 offset=3919
                          local.get 2
                          i32.const 0
                          i32.store offset=3912
                          local.get 2
                          i32.const 0
                          i32.store8 offset=3911
                          local.get 2
                          local.get 5
                          i32.const 48
                          i32.add
                          local.tee 16
                          i32.store offset=3856
                          local.get 2
                          local.get 2
                          i32.const 3920
                          i32.add
                          i32.store offset=3888
                          local.get 2
                          local.get 2
                          i32.const 3924
                          i32.add
                          i32.store offset=3884
                          local.get 2
                          local.get 2
                          i32.const 3928
                          i32.add
                          i32.store offset=3880
                          local.get 2
                          local.get 2
                          i32.const 3919
                          i32.add
                          i32.store offset=3876
                          local.get 2
                          local.get 2
                          i32.const 3896
                          i32.add
                          local.tee 3
                          i32.store offset=3872
                          local.get 2
                          local.get 2
                          i32.const 3911
                          i32.add
                          local.tee 6
                          i32.store offset=3868
                          local.get 2
                          local.get 2
                          i32.const 3932
                          i32.add
                          local.tee 4
                          i32.store offset=3864
                          local.get 2
                          local.get 2
                          i32.const 3895
                          i32.add
                          local.tee 7
                          i32.store offset=3860
                          local.get 2
                          local.get 16
                          i32.store offset=3832
                          local.get 2
                          local.get 5
                          i32.store offset=3828
                          local.get 2
                          local.get 3
                          i32.store offset=3852
                          local.get 2
                          local.get 6
                          i32.store offset=3848
                          local.get 2
                          local.get 2
                          i32.const 3912
                          i32.add
                          i32.store offset=3844
                          local.get 2
                          local.get 4
                          i32.store offset=3840
                          local.get 2
                          local.get 7
                          i32.store offset=3836
                          local.get 2
                          i32.const 3808
                          i32.add
                          local.tee 14
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store
                          local.get 2
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=3792
                          local.get 5
                          i32.const 40
                          i32.add
                          local.tee 26
                          i32.load
                          local.tee 6
                          i32.load offset=52
                          local.set 7
                          local.get 6
                          i32.load offset=56
                          local.set 4
                          local.get 6
                          i64.load offset=44 align=4
                          local.set 47
                          local.get 2
                          i32.const 3740
                          i32.add
                          local.tee 3
                          local.get 6
                          i32.const 40
                          i32.add
                          local.get 6
                          i32.const 36
                          i32.add
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.load32_lane 2
                          v128.load32_lane 3
                          v128.store offset=4 align=4
                          local.get 3
                          local.get 47
                          i64.store offset=28 align=4
                          local.get 3
                          i32.const 0
                          i32.store
                          local.get 3
                          local.get 7
                          i64.extend_i32_u
                          local.get 4
                          i64.extend_i32_u
                          i64.const 32
                          i64.shl
                          i64.or
                          i64.store offset=20 align=4
                          block  ;; label = @12
                            local.get 4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 4
                            local.get 7
                            i32.add
                            i32.const 1
                            i32.sub
                            i32.load8_u
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 7
                            i32.store offset=20
                            local.get 3
                            local.get 4
                            i32.const 1
                            i32.sub
                            i32.store offset=24
                          end
                          local.get 2
                          i32.const 3720
                          i32.add
                          local.get 3
                          call $fn_782
                          local.get 2
                          i32.load8_u offset=3736
                          i32.const 1
                          i32.eq
                          if  ;; label = @12
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.load offset=3724
                                local.tee 3
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 3
                                i32.const 3
                                i32.shl
                                local.tee 3
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 2
                                i32.const 3792
                                i32.add
                                local.get 2
                                i32.load offset=3720
                                local.get 3
                                memory.copy
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 2
                                                      i32.load8_u offset=3732
                                                      br_table 1 (;@24;) 2 (;@23;) 3 (;@22;) 0 (;@25;) 4 (;@21;) 5 (;@20;) 11 (;@14;)
                                                    end
                                                    local.get 25
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 2
                                                      f32.load offset=3728
                                                      local.set 29
                                                      i32.const 0
                                                      local.set 4
                                                      local.get 2
                                                      i32.const 0
                                                      i32.store offset=3532
                                                      local.get 2
                                                      local.get 19
                                                      i32.store offset=3392
                                                      local.get 2
                                                      i32.const 3
                                                      i32.store offset=3940
                                                      local.get 2
                                                      local.get 2
                                                      i32.const 3792
                                                      i32.add
                                                      i32.store offset=3936
                                                      local.get 2
                                                      local.get 2
                                                      i64.load offset=3936 align=4
                                                      i64.store offset=120
                                                      local.get 2
                                                      i32.const 3392
                                                      i32.add
                                                      local.get 2
                                                      i32.const 120
                                                      i32.add
                                                      local.get 29
                                                      f32.const 0x1p-2 (;=0.25;)
                                                      call $fn_931
                                                      local.set 3
                                                      local.get 2
                                                      i32.load offset=3532
                                                      i32.const 0
                                                      i32.le_s
                                                      br_if 9 (;@16;)
                                                      loop  ;; label = @26
                                                        local.get 2
                                                        i32.load offset=3912
                                                        local.set 6
                                                        local.get 2
                                                        i32.const 3
                                                        i32.store offset=4004
                                                        local.get 2
                                                        i32.const 3
                                                        i32.store offset=3692
                                                        local.get 2
                                                        local.get 3
                                                        local.get 4
                                                        i32.const 4
                                                        i32.shl
                                                        i32.add
                                                        local.tee 7
                                                        i32.store offset=3688
                                                        local.get 2
                                                        local.get 2
                                                        i32.const 3936
                                                        i32.add
                                                        local.tee 12
                                                        i32.store offset=4000
                                                        local.get 2
                                                        local.get 2
                                                        i64.load offset=4000 align=4
                                                        i64.store offset=112
                                                        local.get 2
                                                        local.get 2
                                                        i64.load offset=3688 align=4
                                                        i64.store offset=104
                                                        local.get 5
                                                        local.get 2
                                                        i32.const 112
                                                        i32.add
                                                        local.get 2
                                                        i32.const 104
                                                        i32.add
                                                        call $fn_362
                                                        local.get 2
                                                        i32.const 3856
                                                        i32.add
                                                        local.get 7
                                                        local.get 12
                                                        local.get 4
                                                        local.get 6
                                                        i32.or
                                                        i32.eqz
                                                        call $fn_2756
                                                        local.get 4
                                                        i32.const 1
                                                        i32.add
                                                        local.tee 4
                                                        local.get 2
                                                        i32.load offset=3532
                                                        i32.lt_s
                                                        br_if 0 (;@26;)
                                                      end
                                                      br 9 (;@16;)
                                                    end
                                                    local.get 2
                                                    f32.load offset=3728
                                                    local.set 29
                                                    block (result i32)  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 2
                                                            i32.const 3792
                                                            i32.add
                                                            call $fn_1650
                                                            local.tee 31
                                                            f32.const 0x0p+0 (;=0;)
                                                            f32.gt
                                                            i32.eqz
                                                            br_if 0 (;@28;)
                                                            local.get 31
                                                            f32.const 0x1p+0 (;=1;)
                                                            f32.lt
                                                            i32.eqz
                                                            br_if 0 (;@28;)
                                                            local.get 2
                                                            i32.const 3408
                                                            i32.add
                                                            local.tee 3
                                                            local.get 14
                                                            i64.load
                                                            i64.store
                                                            local.get 2
                                                            local.get 2
                                                            v128.load offset=3792
                                                            v128.store offset=3392 align=8
                                                            local.get 2
                                                            local.get 29
                                                            f32.const 0x1p+0 (;=1;)
                                                            local.get 29
                                                            local.get 29
                                                            f32.sub
                                                            local.tee 32
                                                            local.get 32
                                                            f32.eq
                                                            select
                                                            f32.const 0x1p+0 (;=1;)
                                                            local.get 29
                                                            f32.const 0x0p+0 (;=0;)
                                                            f32.gt
                                                            select
                                                            local.tee 29
                                                            f32.store offset=3416
                                                            local.get 2
                                                            i32.const 3392
                                                            i32.add
                                                            local.get 31
                                                            local.get 2
                                                            i32.const 3936
                                                            i32.add
                                                            call $fn_1606
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              local.get 11
                                                              local.get 14
                                                              i64.load
                                                              i64.store
                                                              local.get 2
                                                              local.get 2
                                                              v128.load offset=3792
                                                              v128.store offset=3936
                                                              local.get 2
                                                              local.get 29
                                                              f32.store offset=3960
                                                              br 2 (;@27;)
                                                            end
                                                            local.get 2
                                                            f32.load offset=3960
                                                            local.set 29
                                                            block (result i32)  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 2
                                                                  i32.const 3936
                                                                  i32.add
                                                                  call $fn_1650
                                                                  local.tee 31
                                                                  f32.const 0x0p+0 (;=0;)
                                                                  f32.gt
                                                                  i32.eqz
                                                                  br_if 0 (;@31;)
                                                                  local.get 31
                                                                  f32.const 0x1p+0 (;=1;)
                                                                  f32.lt
                                                                  i32.eqz
                                                                  br_if 0 (;@31;)
                                                                  local.get 2
                                                                  i32.const 4016
                                                                  i32.add
                                                                  local.get 11
                                                                  i64.load
                                                                  i64.store
                                                                  local.get 2
                                                                  local.get 2
                                                                  v128.load offset=3936
                                                                  v128.store offset=4000 align=8
                                                                  local.get 2
                                                                  local.get 29
                                                                  f32.const 0x1p+0 (;=1;)
                                                                  local.get 29
                                                                  local.get 29
                                                                  f32.sub
                                                                  local.tee 32
                                                                  local.get 32
                                                                  f32.eq
                                                                  select
                                                                  f32.const 0x1p+0 (;=1;)
                                                                  local.get 29
                                                                  f32.const 0x0p+0 (;=0;)
                                                                  f32.gt
                                                                  select
                                                                  local.tee 29
                                                                  f32.store offset=4024
                                                                  i32.const 2
                                                                  local.get 2
                                                                  i32.const 4000
                                                                  i32.add
                                                                  local.get 31
                                                                  local.get 2
                                                                  i32.const 3392
                                                                  i32.add
                                                                  call $fn_1606
                                                                  br_if 2 (;@29;)
                                                                  drop
                                                                  local.get 3
                                                                  local.get 11
                                                                  i64.load
                                                                  i64.store
                                                                  local.get 2
                                                                  local.get 2
                                                                  v128.load offset=3936
                                                                  v128.store offset=3392
                                                                  local.get 2
                                                                  local.get 29
                                                                  f32.store offset=3416
                                                                  br 1 (;@30;)
                                                                end
                                                                local.get 3
                                                                local.get 11
                                                                i64.load
                                                                i64.store
                                                                local.get 2
                                                                local.get 2
                                                                v128.load offset=3936
                                                                v128.store offset=3392
                                                                local.get 2
                                                                local.get 29
                                                                f32.const 0x1p+0 (;=1;)
                                                                local.get 29
                                                                local.get 29
                                                                f32.sub
                                                                local.tee 31
                                                                local.get 31
                                                                f32.eq
                                                                select
                                                                f32.const 0x1p+0 (;=1;)
                                                                local.get 29
                                                                f32.const 0x0p+0 (;=0;)
                                                                f32.gt
                                                                select
                                                                f32.store offset=3416
                                                              end
                                                              i32.const 1
                                                            end
                                                            local.set 6
                                                            local.get 2
                                                            f32.load offset=3988
                                                            local.set 29
                                                            local.get 2
                                                            i32.const 3392
                                                            i32.add
                                                            local.get 6
                                                            i32.const 28
                                                            i32.mul
                                                            i32.add
                                                            local.set 3
                                                            local.get 10
                                                            call $fn_1650
                                                            local.tee 31
                                                            f32.const 0x0p+0 (;=0;)
                                                            f32.gt
                                                            i32.eqz
                                                            br_if 2 (;@26;)
                                                            local.get 31
                                                            f32.const 0x1p+0 (;=1;)
                                                            f32.lt
                                                            i32.eqz
                                                            br_if 2 (;@26;)
                                                            local.get 2
                                                            i32.const 4016
                                                            i32.add
                                                            local.get 10
                                                            i64.load offset=16 align=4
                                                            i64.store
                                                            local.get 2
                                                            local.get 10
                                                            v128.load align=4
                                                            v128.store offset=4000 align=8
                                                            local.get 2
                                                            local.get 29
                                                            f32.const 0x1p+0 (;=1;)
                                                            local.get 29
                                                            local.get 29
                                                            f32.sub
                                                            local.tee 32
                                                            local.get 32
                                                            f32.eq
                                                            select
                                                            f32.const 0x1p+0 (;=1;)
                                                            local.get 29
                                                            f32.const 0x0p+0 (;=0;)
                                                            f32.gt
                                                            select
                                                            local.tee 29
                                                            f32.store offset=4024
                                                            local.get 2
                                                            i32.const 4000
                                                            i32.add
                                                            local.get 31
                                                            local.get 3
                                                            call $fn_1606
                                                            if (result i32)  ;; label = @29
                                                              i32.const 2
                                                            else
                                                              local.get 3
                                                              local.get 10
                                                              v128.load align=4
                                                              v128.store align=4
                                                              local.get 3
                                                              local.get 10
                                                              i64.load offset=16 align=4
                                                              i64.store offset=16 align=4
                                                              local.get 3
                                                              local.get 29
                                                              f32.store offset=24
                                                              i32.const 1
                                                            end
                                                            local.get 6
                                                            i32.add
                                                            br 3 (;@25;)
                                                          end
                                                          local.get 11
                                                          local.get 14
                                                          i64.load
                                                          i64.store
                                                          local.get 2
                                                          local.get 2
                                                          v128.load offset=3792
                                                          v128.store offset=3936
                                                          local.get 2
                                                          local.get 29
                                                          f32.const 0x1p+0 (;=1;)
                                                          local.get 29
                                                          local.get 29
                                                          f32.sub
                                                          local.tee 31
                                                          local.get 31
                                                          f32.eq
                                                          select
                                                          f32.const 0x1p+0 (;=1;)
                                                          local.get 29
                                                          f32.const 0x0p+0 (;=0;)
                                                          f32.gt
                                                          select
                                                          f32.store offset=3960
                                                        end
                                                        local.get 2
                                                        i32.const 3416
                                                        i32.add
                                                        local.get 2
                                                        i32.const 3960
                                                        i32.add
                                                        i32.load
                                                        i32.store
                                                        local.get 2
                                                        i32.const 3408
                                                        i32.add
                                                        local.get 11
                                                        i64.load
                                                        i64.store
                                                        local.get 2
                                                        local.get 2
                                                        v128.load offset=3936
                                                        v128.store offset=3392
                                                        i32.const 1
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 3
                                                      local.get 10
                                                      v128.load align=4
                                                      v128.store align=4
                                                      local.get 3
                                                      local.get 10
                                                      i64.load offset=16 align=4
                                                      i64.store offset=16 align=4
                                                      local.get 3
                                                      local.get 29
                                                      f32.const 0x1p+0 (;=1;)
                                                      local.get 29
                                                      local.get 29
                                                      f32.sub
                                                      local.tee 31
                                                      local.get 31
                                                      f32.eq
                                                      select
                                                      f32.const 0x1p+0 (;=1;)
                                                      local.get 29
                                                      f32.const 0x0p+0 (;=0;)
                                                      f32.gt
                                                      select
                                                      f32.store offset=24
                                                      local.get 6
                                                      i32.const 1
                                                      i32.add
                                                    end
                                                    local.set 27
                                                    i32.const 0
                                                    local.set 4
                                                    loop  ;; label = @25
                                                      local.get 2
                                                      i32.const 3
                                                      i32.store offset=3716
                                                      local.get 2
                                                      i32.const 3
                                                      i32.store offset=3708
                                                      local.get 2
                                                      local.get 2
                                                      i32.const 3392
                                                      i32.add
                                                      local.get 4
                                                      i32.const 28
                                                      i32.mul
                                                      i32.add
                                                      local.tee 12
                                                      i32.store offset=3704
                                                      local.get 2
                                                      local.get 2
                                                      i32.const 3936
                                                      i32.add
                                                      local.tee 3
                                                      i32.store offset=3712
                                                      local.get 2
                                                      local.get 2
                                                      i64.load offset=3712 align=4
                                                      i64.store offset=96
                                                      local.get 2
                                                      local.get 2
                                                      i64.load offset=3704 align=4
                                                      i64.store offset=88
                                                      local.get 5
                                                      local.get 2
                                                      i32.const 96
                                                      i32.add
                                                      local.get 2
                                                      i32.const 88
                                                      i32.add
                                                      call $fn_362
                                                      local.get 2
                                                      i32.const 3
                                                      i32.store offset=4044
                                                      local.get 2
                                                      local.get 3
                                                      i32.store offset=4040
                                                      local.get 2
                                                      local.get 2
                                                      i64.load offset=4040 align=4
                                                      i64.store offset=80
                                                      local.get 2
                                                      i32.const 4000
                                                      i32.add
                                                      local.tee 6
                                                      local.get 2
                                                      i32.const 80
                                                      i32.add
                                                      call $fn_458
                                                      local.get 2
                                                      local.get 2
                                                      v128.load offset=4000
                                                      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
                                                      f32x4.add
                                                      v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
                                                      local.get 2
                                                      i32.load8_u offset=4016
                                                      select
                                                      local.tee 53
                                                      f32x4.extract_lane 3
                                                      f32.ceil
                                                      local.tee 29
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      local.get 29
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      f32.lt
                                                      select
                                                      local.tee 29
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      local.get 29
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      f32.gt
                                                      select
                                                      i32.trunc_sat_f32_s
                                                      i32.store offset=3700
                                                      local.get 2
                                                      local.get 53
                                                      f32x4.extract_lane 2
                                                      f32.ceil
                                                      local.tee 29
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      local.get 29
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      f32.lt
                                                      select
                                                      local.tee 29
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      local.get 29
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      f32.gt
                                                      select
                                                      i32.trunc_sat_f32_s
                                                      i32.store offset=3696
                                                      local.get 2
                                                      local.get 53
                                                      f32x4.extract_lane 1
                                                      f32.floor
                                                      local.tee 29
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      local.get 29
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      f32.lt
                                                      select
                                                      local.tee 29
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      local.get 29
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      f32.gt
                                                      select
                                                      i32.trunc_sat_f32_s
                                                      i32.store offset=3692
                                                      local.get 2
                                                      local.get 53
                                                      f32x4.extract_lane 0
                                                      f32.floor
                                                      local.tee 29
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      local.get 29
                                                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                                      f32.lt
                                                      select
                                                      local.tee 29
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      local.get 29
                                                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                                      f32.gt
                                                      select
                                                      i32.trunc_sat_f32_s
                                                      i32.store offset=3688
                                                      local.get 2
                                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                      v128.store offset=4000 align=8
                                                      block  ;; label = @26
                                                        local.get 6
                                                        local.get 16
                                                        local.get 2
                                                        i32.const 3688
                                                        i32.add
                                                        call $fn_248
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 2
                                                            f32.load offset=3936
                                                            local.get 2
                                                            f32.load offset=3944
                                                            local.tee 29
                                                            f32.sub
                                                            local.tee 31
                                                            local.get 31
                                                            f32.mul
                                                            local.get 2
                                                            f32.load offset=3940
                                                            local.get 2
                                                            f32.load offset=3948
                                                            local.tee 31
                                                            f32.sub
                                                            local.tee 32
                                                            local.get 32
                                                            f32.mul
                                                            f32.add
                                                            f32.const 0x1p-4 (;=0.0625;)
                                                            f32.lt
                                                            br_if 0 (;@28;)
                                                            local.get 29
                                                            local.get 2
                                                            f32.load offset=3952
                                                            f32.sub
                                                            local.tee 29
                                                            local.get 29
                                                            f32.mul
                                                            local.get 31
                                                            local.get 2
                                                            f32.load offset=3956
                                                            f32.sub
                                                            local.tee 29
                                                            local.get 29
                                                            f32.mul
                                                            f32.add
                                                            f32.const 0x1p-4 (;=0.0625;)
                                                            f32.lt
                                                            br_if 0 (;@28;)
                                                            local.get 20
                                                            local.get 3
                                                            local.get 11
                                                            call $fn_1913
                                                            f32.const 0x1p-4 (;=0.0625;)
                                                            f32.lt
                                                            br_if 0 (;@28;)
                                                            local.get 11
                                                            local.get 20
                                                            local.get 3
                                                            call $fn_1913
                                                            f32.const 0x1p-4 (;=0.0625;)
                                                            f32.lt
                                                            i32.eqz
                                                            br_if 1 (;@27;)
                                                          end
                                                          block  ;; label = @28
                                                            local.get 2
                                                            i32.load offset=3932
                                                            local.tee 3
                                                            i32.load offset=8
                                                            i32.const 1
                                                            i32.shr_u
                                                            local.get 3
                                                            i32.load offset=4
                                                            local.tee 6
                                                            i32.sub
                                                            i32.const 4
                                                            i32.ge_s
                                                            if  ;; label = @29
                                                              local.get 3
                                                              i32.load
                                                              local.set 7
                                                              br 1 (;@28;)
                                                            end
                                                            local.get 6
                                                            i32.const 536870908
                                                            i32.ge_s
                                                            if  ;; label = @29
                                                              call $fn_230
                                                              local.get 3
                                                              i32.load offset=4
                                                              local.set 6
                                                            end
                                                            local.get 2
                                                            i64.const 536870911
                                                            i64.store offset=4008
                                                            local.get 2
                                                            i32.const 8
                                                            i32.store offset=4000
                                                            local.get 2
                                                            i32.const 3688
                                                            i32.add
                                                            local.get 2
                                                            i32.const 4000
                                                            i32.add
                                                            local.get 6
                                                            i32.const 4
                                                            i32.add
                                                            f64.const 0x1.8p+0 (;=1.5;)
                                                            call $fn_220
                                                            local.get 2
                                                            i32.load offset=3692
                                                            local.set 12
                                                            local.get 2
                                                            i32.load offset=3688
                                                            local.set 7
                                                            block  ;; label = @29
                                                              local.get 3
                                                              i32.load offset=4
                                                              i32.const 3
                                                              i32.shl
                                                              local.tee 6
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              local.get 6
                                                              i32.eqz
                                                              br_if 0 (;@29;)
                                                              local.get 7
                                                              local.get 3
                                                              i32.load
                                                              local.get 6
                                                              memory.copy
                                                            end
                                                            local.get 3
                                                            i32.load8_u offset=8
                                                            i32.const 1
                                                            i32.and
                                                            if  ;; label = @29
                                                              local.get 3
                                                              i32.load
                                                              call $free_if_nonzero_208
                                                            end
                                                            local.get 3
                                                            local.get 7
                                                            i32.store
                                                            local.get 3
                                                            local.get 12
                                                            i32.const 2
                                                            i32.shr_u
                                                            i32.const 1
                                                            i32.or
                                                            i32.store offset=8
                                                            local.get 3
                                                            i32.load offset=4
                                                            local.set 6
                                                          end
                                                          local.get 3
                                                          local.get 6
                                                          i32.const 4
                                                          i32.add
                                                          i32.store offset=4
                                                          local.get 7
                                                          local.get 6
                                                          i32.const 3
                                                          i32.shl
                                                          i32.add
                                                          local.tee 3
                                                          local.get 2
                                                          i64.load offset=3936
                                                          local.tee 47
                                                          i64.store align=4
                                                          local.get 3
                                                          local.get 2
                                                          i64.load offset=3944
                                                          local.tee 49
                                                          i64.store offset=8 align=4
                                                          local.get 3
                                                          local.get 2
                                                          i64.load offset=3944
                                                          local.tee 50
                                                          i64.store offset=16 align=4
                                                          local.get 3
                                                          local.get 2
                                                          i64.load offset=3952
                                                          local.tee 51
                                                          i64.store offset=24 align=4
                                                          local.get 2
                                                          i32.load offset=3912
                                                          local.get 4
                                                          i32.or
                                                          br_if 1 (;@26;)
                                                          local.get 47
                                                          i32.wrap_i64
                                                          f32.reinterpret_i32
                                                          local.get 49
                                                          i32.wrap_i64
                                                          f32.reinterpret_i32
                                                          f32.ne
                                                          br_if 1 (;@26;)
                                                          local.get 47
                                                          i64.const 32
                                                          i64.shr_u
                                                          i32.wrap_i64
                                                          f32.reinterpret_i32
                                                          local.get 49
                                                          i64.const 32
                                                          i64.shr_u
                                                          i32.wrap_i64
                                                          f32.reinterpret_i32
                                                          f32.ne
                                                          br_if 1 (;@26;)
                                                          local.get 50
                                                          i32.wrap_i64
                                                          f32.reinterpret_i32
                                                          local.get 51
                                                          i32.wrap_i64
                                                          f32.reinterpret_i32
                                                          f32.ne
                                                          br_if 1 (;@26;)
                                                          local.get 50
                                                          i64.const 32
                                                          i64.shr_u
                                                          i32.wrap_i64
                                                          f32.reinterpret_i32
                                                          local.get 51
                                                          i64.const 32
                                                          i64.shr_u
                                                          i32.wrap_i64
                                                          f32.reinterpret_i32
                                                          f32.ne
                                                          br_if 1 (;@26;)
                                                          local.get 2
                                                          local.get 47
                                                          i64.store offset=3896
                                                          local.get 2
                                                          i32.const 1
                                                          i32.store8 offset=3911
                                                          br 1 (;@26;)
                                                        end
                                                        local.get 2
                                                        i32.load8_u offset=3919
                                                        local.set 28
                                                        block  ;; label = @27
                                                          local.get 2
                                                          i32.load offset=1256
                                                          i32.const 1
                                                          i32.shr_u
                                                          local.get 2
                                                          i32.load offset=1252
                                                          local.tee 6
                                                          i32.sub
                                                          i32.const 3
                                                          i32.ge_s
                                                          if  ;; label = @28
                                                            local.get 2
                                                            i32.load offset=1248
                                                            local.set 7
                                                            br 1 (;@27;)
                                                          end
                                                          local.get 6
                                                          i32.const 536870909
                                                          i32.ge_s
                                                          if  ;; label = @28
                                                            call $fn_230
                                                            local.get 2
                                                            i32.load offset=1252
                                                            local.set 6
                                                          end
                                                          local.get 2
                                                          i64.const 536870911
                                                          i64.store offset=4008
                                                          local.get 2
                                                          i32.const 8
                                                          i32.store offset=4000
                                                          local.get 2
                                                          i32.const 3688
                                                          i32.add
                                                          local.get 2
                                                          i32.const 4000
                                                          i32.add
                                                          local.get 6
                                                          i32.const 3
                                                          i32.add
                                                          f64.const 0x1.8p+0 (;=1.5;)
                                                          call $fn_220
                                                          local.get 2
                                                          i32.load offset=3692
                                                          local.set 6
                                                          local.get 2
                                                          i32.load offset=3688
                                                          local.set 7
                                                          block  ;; label = @28
                                                            local.get 2
                                                            i32.load offset=1252
                                                            i32.const 3
                                                            i32.shl
                                                            local.tee 3
                                                            i32.eqz
                                                            br_if 0 (;@28;)
                                                            local.get 3
                                                            i32.eqz
                                                            br_if 0 (;@28;)
                                                            local.get 7
                                                            local.get 2
                                                            i32.load offset=1248
                                                            local.get 3
                                                            memory.copy
                                                          end
                                                          local.get 2
                                                          i32.load8_u offset=1256
                                                          i32.const 1
                                                          i32.and
                                                          if  ;; label = @28
                                                            local.get 2
                                                            i32.load offset=1248
                                                            call $free_if_nonzero_208
                                                          end
                                                          local.get 2
                                                          local.get 7
                                                          i32.store offset=1248
                                                          local.get 2
                                                          local.get 6
                                                          i32.const 2
                                                          i32.shr_u
                                                          i32.const 1
                                                          i32.or
                                                          i32.store offset=1256
                                                          local.get 2
                                                          i32.load offset=1252
                                                          local.set 6
                                                        end
                                                        local.get 2
                                                        local.get 6
                                                        i32.const 3
                                                        i32.add
                                                        i32.store offset=1252
                                                        local.get 7
                                                        local.get 6
                                                        i32.const 3
                                                        i32.shl
                                                        i32.add
                                                        local.tee 3
                                                        local.get 12
                                                        local.get 2
                                                        i32.const 3936
                                                        i32.add
                                                        local.get 28
                                                        i32.const 1
                                                        i32.and
                                                        select
                                                        local.tee 6
                                                        i64.load align=4
                                                        i64.store align=4
                                                        local.get 3
                                                        local.get 6
                                                        i64.load offset=8 align=4
                                                        i64.store offset=8 align=4
                                                        local.get 3
                                                        local.get 6
                                                        i64.load offset=16 align=4
                                                        i64.store offset=16 align=4
                                                        local.get 12
                                                        f32.load offset=24
                                                        local.set 29
                                                        block  ;; label = @27
                                                          local.get 8
                                                          local.get 15
                                                          i32.const 1
                                                          i32.shr_u
                                                          i32.lt_s
                                                          if  ;; label = @28
                                                            local.get 8
                                                            i32.const 1
                                                            i32.add
                                                            local.set 6
                                                            local.get 22
                                                            local.set 3
                                                            br 1 (;@27;)
                                                          end
                                                          local.get 8
                                                          i32.const 1073741823
                                                          i32.ge_u
                                                          if  ;; label = @28
                                                            call $fn_230
                                                          end
                                                          local.get 2
                                                          i64.const 1073741823
                                                          i64.store offset=4008
                                                          local.get 2
                                                          i32.const 4
                                                          i32.store offset=4000
                                                          local.get 2
                                                          i32.const 3688
                                                          i32.add
                                                          local.get 2
                                                          i32.const 4000
                                                          i32.add
                                                          local.get 8
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 6
                                                          f64.const 0x1.8p+0 (;=1.5;)
                                                          call $fn_220
                                                          local.get 2
                                                          i32.load offset=3692
                                                          local.get 2
                                                          i32.load offset=3688
                                                          local.set 3
                                                          block  ;; label = @28
                                                            local.get 8
                                                            i32.const 2
                                                            i32.shl
                                                            local.tee 7
                                                            i32.eqz
                                                            br_if 0 (;@28;)
                                                            local.get 7
                                                            i32.eqz
                                                            br_if 0 (;@28;)
                                                            local.get 3
                                                            local.get 22
                                                            local.get 7
                                                            memory.copy
                                                          end
                                                          local.get 15
                                                          i32.const 1
                                                          i32.and
                                                          if  ;; label = @28
                                                            local.get 22
                                                            call $free_if_nonzero_208
                                                          end
                                                          i32.const 1
                                                          i32.shr_u
                                                          i32.const 1
                                                          i32.or
                                                          local.set 15
                                                          local.get 3
                                                          local.set 22
                                                        end
                                                        local.get 3
                                                        local.get 8
                                                        i32.const 2
                                                        i32.shl
                                                        i32.add
                                                        local.get 29
                                                        f32.store
                                                        local.get 6
                                                        local.set 8
                                                      end
                                                      local.get 4
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 4
                                                      local.get 27
                                                      i32.ne
                                                      br_if 0 (;@25;)
                                                    end
                                                    br 9 (;@15;)
                                                  end
                                                  block  ;; label = @24
                                                    local.get 30
                                                    f32.const 0x0p+0 (;=0;)
                                                    f32.gt
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 2
                                                    i32.load8_u offset=3911
                                                    i32.const 1
                                                    i32.and
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 2
                                                    i32.load offset=3912
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 2
                                                    i32.load offset=3932
                                                    i32.const 2
                                                    call $fn_470
                                                    local.set 3
                                                    local.get 2
                                                    f32.load offset=3896
                                                    local.set 29
                                                    local.get 3
                                                    local.get 2
                                                    i32.load offset=3900
                                                    i32.store offset=4
                                                    local.get 3
                                                    local.get 29
                                                    local.get 30
                                                    f32.sub
                                                    f32.store
                                                    local.get 2
                                                    f32.load offset=3896
                                                    local.set 29
                                                    local.get 3
                                                    local.get 2
                                                    i32.load offset=3900
                                                    i32.store offset=12
                                                    local.get 3
                                                    local.get 30
                                                    local.get 29
                                                    f32.add
                                                    f32.store offset=8
                                                  end
                                                  local.get 2
                                                  i32.const 0
                                                  i32.store8 offset=3911
                                                  local.get 2
                                                  i32.const 0
                                                  i32.store offset=3912
                                                  br 9 (;@14;)
                                                end
                                                local.get 2
                                                i32.const 3828
                                                i32.add
                                                local.get 48
                                                call $fn_6192
                                                br 8 (;@14;)
                                              end
                                              i32.const 0
                                              local.set 4
                                              local.get 2
                                              i32.const 3792
                                              i32.add
                                              local.get 2
                                              i32.const 3392
                                              i32.add
                                              call $fn_4209
                                              local.tee 3
                                              i32.const 0
                                              i32.le_s
                                              br_if 4 (;@17;)
                                              loop  ;; label = @22
                                                local.get 2
                                                i32.load offset=3912
                                                local.set 6
                                                local.get 2
                                                i32.const 3
                                                i32.store offset=4004
                                                local.get 2
                                                i32.const 3
                                                i32.store offset=3692
                                                local.get 2
                                                local.get 2
                                                i32.const 3392
                                                i32.add
                                                local.get 4
                                                i32.const 4
                                                i32.shl
                                                i32.add
                                                local.tee 7
                                                i32.store offset=3688
                                                local.get 2
                                                local.get 2
                                                i32.const 3936
                                                i32.add
                                                local.tee 12
                                                i32.store offset=4000
                                                local.get 2
                                                local.get 2
                                                i64.load offset=4000 align=4
                                                i64.store offset=136
                                                local.get 2
                                                local.get 2
                                                i64.load offset=3688 align=4
                                                i64.store offset=128
                                                local.get 5
                                                local.get 2
                                                i32.const 136
                                                i32.add
                                                local.get 2
                                                i32.const 128
                                                i32.add
                                                call $fn_362
                                                local.get 2
                                                i32.const 3856
                                                i32.add
                                                local.get 7
                                                local.get 12
                                                local.get 4
                                                local.get 6
                                                i32.or
                                                i32.eqz
                                                call $fn_2756
                                                local.get 4
                                                i32.const 1
                                                i32.add
                                                local.tee 4
                                                local.get 3
                                                i32.ne
                                                br_if 0 (;@22;)
                                              end
                                              br 4 (;@17;)
                                            end
                                            local.get 2
                                            i32.const 4
                                            i32.store offset=3684
                                            local.get 2
                                            i32.const 4
                                            i32.store offset=3676
                                            local.get 2
                                            local.get 2
                                            i32.const 3936
                                            i32.add
                                            local.tee 3
                                            i32.store offset=3680
                                            local.get 2
                                            local.get 2
                                            i64.load offset=3680 align=4
                                            i64.store offset=176
                                            local.get 2
                                            local.get 2
                                            i32.const 3792
                                            i32.add
                                            local.tee 6
                                            i32.store offset=3672
                                            local.get 2
                                            local.get 2
                                            i64.load offset=3672 align=4
                                            i64.store offset=168
                                            local.get 5
                                            local.get 2
                                            i32.const 176
                                            i32.add
                                            local.get 2
                                            i32.const 168
                                            i32.add
                                            call $fn_362
                                            local.get 2
                                            i32.const 4
                                            i32.store offset=3692
                                            local.get 2
                                            local.get 3
                                            i32.store offset=3688
                                            local.get 2
                                            local.get 2
                                            i64.load offset=3688 align=4
                                            i64.store offset=160
                                            local.get 2
                                            i32.const 3392
                                            i32.add
                                            local.tee 3
                                            local.get 2
                                            i32.const 160
                                            i32.add
                                            call $fn_458
                                            local.get 2
                                            local.get 2
                                            v128.load offset=3392
                                            v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
                                            f32x4.add
                                            v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
                                            local.get 2
                                            i32.load8_u offset=3408
                                            select
                                            local.tee 53
                                            f32x4.extract_lane 3
                                            f32.ceil
                                            local.tee 29
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            local.get 29
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            f32.lt
                                            select
                                            local.tee 29
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            local.get 29
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            f32.gt
                                            select
                                            i32.trunc_sat_f32_s
                                            i32.store offset=4012
                                            local.get 2
                                            local.get 53
                                            f32x4.extract_lane 2
                                            f32.ceil
                                            local.tee 29
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            local.get 29
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            f32.lt
                                            select
                                            local.tee 29
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            local.get 29
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            f32.gt
                                            select
                                            i32.trunc_sat_f32_s
                                            i32.store offset=4008
                                            local.get 2
                                            local.get 53
                                            f32x4.extract_lane 1
                                            f32.floor
                                            local.tee 29
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            local.get 29
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            f32.lt
                                            select
                                            local.tee 29
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            local.get 29
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            f32.gt
                                            select
                                            i32.trunc_sat_f32_s
                                            i32.store offset=4004
                                            local.get 2
                                            local.get 53
                                            f32x4.extract_lane 0
                                            f32.floor
                                            local.tee 29
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            local.get 29
                                            f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                            f32.lt
                                            select
                                            local.tee 29
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            local.get 29
                                            f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                            f32.gt
                                            select
                                            i32.trunc_sat_f32_s
                                            i32.store offset=4000
                                            local.get 2
                                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                            v128.store offset=3392 align=8
                                            local.get 3
                                            local.get 16
                                            local.get 2
                                            i32.const 4000
                                            i32.add
                                            call $fn_248
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 2
                                            i64.const 274877906944
                                            i64.store offset=3652 align=4
                                            local.get 2
                                            i32.load8_u offset=3919
                                            local.set 4
                                            local.get 2
                                            local.get 3
                                            i32.store offset=3648
                                            block  ;; label = @21
                                              local.get 4
                                              i32.const 1
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 6
                                                f32.const 0x1p+0 (;=1;)
                                                local.get 5
                                                local.get 26
                                                i32.load
                                                i32.const 60
                                                i32.add
                                                call $fn_2520
                                                local.get 21
                                                call $fn_3362
                                                br 1 (;@21;)
                                              end
                                              local.get 2
                                              i32.const 3936
                                              i32.add
                                              f32.const 0x1p+0 (;=1;)
                                              local.get 21
                                              call $fn_3362
                                            end
                                            i32.const 0
                                            local.set 4
                                            local.get 2
                                            i32.load offset=3652
                                            i32.const 0
                                            i32.le_s
                                            br_if 1 (;@19;)
                                            loop  ;; label = @21
                                              local.get 2
                                              i32.load offset=3912
                                              local.get 4
                                              i32.or
                                              local.set 6
                                              local.get 2
                                              i32.load offset=3648
                                              local.get 4
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.set 3
                                              block  ;; label = @22
                                                local.get 2
                                                i32.load8_u offset=3919
                                                i32.const 1
                                                i32.eq
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.const 3
                                                  i32.store offset=3692
                                                  local.get 2
                                                  i32.const 3
                                                  i32.store offset=4044
                                                  local.get 2
                                                  local.get 3
                                                  i32.store offset=4040
                                                  local.get 2
                                                  local.get 2
                                                  i32.const 4000
                                                  i32.add
                                                  local.tee 7
                                                  i32.store offset=3688
                                                  local.get 2
                                                  local.get 2
                                                  i64.load offset=3688 align=4
                                                  i64.store offset=152
                                                  local.get 2
                                                  local.get 2
                                                  i64.load offset=4040 align=4
                                                  i64.store offset=144
                                                  local.get 5
                                                  local.get 2
                                                  i32.const 152
                                                  i32.add
                                                  local.get 2
                                                  i32.const 144
                                                  i32.add
                                                  call $fn_362
                                                  local.get 2
                                                  i32.const 3856
                                                  i32.add
                                                  local.get 3
                                                  local.get 7
                                                  local.get 6
                                                  i32.eqz
                                                  call $fn_2756
                                                  br 1 (;@22;)
                                                end
                                                local.get 2
                                                i32.const 3856
                                                i32.add
                                                i32.const 0
                                                local.get 3
                                                local.get 6
                                                i32.eqz
                                                call $fn_2756
                                              end
                                              local.get 4
                                              i32.const 3
                                              i32.add
                                              local.tee 4
                                              local.get 2
                                              i32.load offset=3652
                                              i32.lt_s
                                              br_if 0 (;@21;)
                                            end
                                            br 1 (;@19;)
                                          end
                                          block  ;; label = @20
                                            local.get 2
                                            f32.load offset=3792
                                            local.get 2
                                            f32.load offset=3800
                                            f32.eq
                                            if  ;; label = @21
                                              local.get 2
                                              f32.load offset=3796
                                              local.get 2
                                              f32.load offset=3804
                                              f32.eq
                                              br_if 1 (;@20;)
                                            end
                                            local.get 2
                                            i32.const 3828
                                            i32.add
                                            local.get 48
                                            call $fn_6192
                                          end
                                          local.get 30
                                          f32.const 0x0p+0 (;=0;)
                                          f32.gt
                                          i32.eqz
                                          br_if 5 (;@14;)
                                          local.get 2
                                          i32.load offset=3912
                                          local.set 3
                                          block  ;; label = @20
                                            local.get 2
                                            i32.load8_u offset=3911
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            local.get 3
                                            i32.const 1
                                            i32.ne
                                            br_if 0 (;@20;)
                                            local.get 2
                                            i32.load offset=3932
                                            i32.const 2
                                            call $fn_470
                                            local.set 3
                                            local.get 2
                                            f32.load offset=3896
                                            local.set 29
                                            local.get 3
                                            local.get 2
                                            i32.load offset=3900
                                            i32.store offset=4
                                            local.get 3
                                            local.get 29
                                            local.get 30
                                            f32.sub
                                            f32.store
                                            local.get 2
                                            f32.load offset=3896
                                            local.set 29
                                            local.get 3
                                            local.get 2
                                            i32.load offset=3900
                                            i32.store offset=12
                                            local.get 3
                                            local.get 30
                                            local.get 29
                                            f32.add
                                            f32.store offset=8
                                            br 6 (;@14;)
                                          end
                                          local.get 3
                                          br_if 5 (;@14;)
                                          local.get 2
                                          i32.const 1
                                          i32.store offset=3388
                                          local.get 2
                                          i32.const 1
                                          i32.store offset=3380
                                          local.get 2
                                          local.get 2
                                          i32.const 3936
                                          i32.add
                                          local.tee 3
                                          i32.store offset=3384
                                          local.get 2
                                          local.get 2
                                          i64.load offset=3384 align=4
                                          i64.store offset=200
                                          local.get 2
                                          local.get 2
                                          i32.const 3792
                                          i32.add
                                          i32.store offset=3376
                                          local.get 2
                                          local.get 2
                                          i64.load offset=3376 align=4
                                          i64.store offset=192
                                          local.get 5
                                          local.get 2
                                          i32.const 200
                                          i32.add
                                          local.get 2
                                          i32.const 192
                                          i32.add
                                          call $fn_362
                                          local.get 2
                                          local.get 2
                                          i64.load offset=3936
                                          i64.store offset=3944
                                          local.get 2
                                          i32.const 2
                                          i32.store offset=3692
                                          local.get 2
                                          local.get 3
                                          i32.store offset=3688
                                          local.get 2
                                          local.get 2
                                          i64.load offset=3688 align=4
                                          i64.store offset=184
                                          local.get 2
                                          i32.const 3392
                                          i32.add
                                          local.tee 3
                                          local.get 2
                                          i32.const 184
                                          i32.add
                                          call $fn_458
                                          local.get 2
                                          local.get 2
                                          v128.load offset=3392
                                          v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
                                          f32x4.add
                                          v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
                                          local.get 2
                                          i32.load8_u offset=3408
                                          select
                                          local.tee 53
                                          f32x4.extract_lane 3
                                          f32.ceil
                                          local.tee 29
                                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                          local.get 29
                                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                          f32.lt
                                          select
                                          local.tee 29
                                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                          local.get 29
                                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                          f32.gt
                                          select
                                          i32.trunc_sat_f32_s
                                          i32.store offset=4012
                                          local.get 2
                                          local.get 53
                                          f32x4.extract_lane 2
                                          f32.ceil
                                          local.tee 29
                                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                          local.get 29
                                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                          f32.lt
                                          select
                                          local.tee 29
                                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                          local.get 29
                                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                          f32.gt
                                          select
                                          i32.trunc_sat_f32_s
                                          i32.store offset=4008
                                          local.get 2
                                          local.get 53
                                          f32x4.extract_lane 1
                                          f32.floor
                                          local.tee 29
                                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                          local.get 29
                                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                          f32.lt
                                          select
                                          local.tee 29
                                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                          local.get 29
                                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                          f32.gt
                                          select
                                          i32.trunc_sat_f32_s
                                          i32.store offset=4004
                                          local.get 2
                                          local.get 53
                                          f32x4.extract_lane 0
                                          f32.floor
                                          local.tee 29
                                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                          local.get 29
                                          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                                          f32.lt
                                          select
                                          local.tee 29
                                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                          local.get 29
                                          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                                          f32.gt
                                          select
                                          i32.trunc_sat_f32_s
                                          i32.store offset=4000
                                          local.get 2
                                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                          v128.store offset=3392 align=8
                                          local.get 3
                                          local.get 16
                                          local.get 2
                                          i32.const 4000
                                          i32.add
                                          call $fn_248
                                          i32.eqz
                                          br_if 5 (;@14;)
                                          local.get 2
                                          i32.load offset=3932
                                          i32.const 2
                                          call $fn_470
                                          local.set 3
                                          local.get 2
                                          f32.load offset=3936
                                          local.set 29
                                          local.get 3
                                          local.get 2
                                          i32.load offset=3940
                                          i32.store offset=4
                                          local.get 3
                                          local.get 29
                                          local.get 30
                                          f32.sub
                                          f32.store
                                          local.get 2
                                          f32.load offset=3944
                                          local.set 29
                                          local.get 3
                                          local.get 2
                                          i32.load offset=3948
                                          i32.store offset=12
                                          local.get 3
                                          local.get 30
                                          local.get 29
                                          f32.add
                                          f32.store offset=8
                                          br 5 (;@14;)
                                        end
                                        local.get 2
                                        i32.load8_u offset=3656
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 2
                                        i32.load offset=3648
                                        call $free_if_nonzero_208
                                      end
                                      local.get 2
                                      local.get 2
                                      i32.load offset=3912
                                      i32.const 1
                                      i32.add
                                      i32.store offset=3912
                                      br 3 (;@14;)
                                    end
                                    local.get 2
                                    local.get 2
                                    i32.load offset=3912
                                    i32.const 1
                                    i32.add
                                    i32.store offset=3912
                                    br 2 (;@14;)
                                  end
                                  local.get 2
                                  i32.load offset=3392
                                  local.tee 3
                                  local.get 19
                                  i32.eq
                                  br_if 0 (;@15;)
                                  local.get 3
                                  call $free_if_nonzero_208
                                end
                                local.get 2
                                local.get 2
                                i32.load offset=3912
                                i32.const 1
                                i32.add
                                i32.store offset=3912
                              end
                              local.get 2
                              i32.const 3720
                              i32.add
                              local.get 2
                              i32.const 3740
                              i32.add
                              call $fn_782
                              local.get 2
                              i32.load8_u offset=3736
                              br_if 0 (;@13;)
                            end
                          end
                          block  ;; label = @12
                            local.get 30
                            f32.const 0x0p+0 (;=0;)
                            f32.gt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.load8_u offset=3911
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 2
                            i32.load offset=3912
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 2
                            i32.load offset=3932
                            i32.const 2
                            call $fn_470
                            local.set 3
                            local.get 2
                            f32.load offset=3896
                            local.set 29
                            local.get 3
                            local.get 2
                            i32.load offset=3900
                            i32.store offset=4
                            local.get 3
                            local.get 29
                            local.get 30
                            f32.sub
                            f32.store
                            local.get 2
                            f32.load offset=3896
                            local.set 29
                            local.get 3
                            local.get 2
                            i32.load offset=3900
                            i32.store offset=12
                            local.get 3
                            local.get 30
                            local.get 29
                            f32.add
                            f32.store offset=8
                          end
                          local.get 2
                          i64.load32_s offset=3920
                          local.get 52
                          i64.extend32_s
                          i64.add
                          local.tee 52
                          i64.const 2147483648
                          i64.add
                          local.set 47
                          local.get 9
                          i32.const 1
                          i32.add
                          local.tee 9
                          local.get 13
                          i32.ge_s
                          br_if 2 (;@9;)
                          local.get 47
                          i64.const 4294967296
                          i64.lt_u
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      call $fn_237
                      unreachable
                    end
                    local.get 47
                    i64.const 4294967296
                    i64.lt_u
                    local.set 4
                    local.get 15
                    i32.const 1
                    i32.and
                    i32.eqz
                    local.set 6
                    local.get 52
                    i32.wrap_i64
                  end
                  local.set 11
                  local.get 2
                  i32.load offset=3324
                  local.tee 3
                  i32.const 2
                  i32.div_s
                  local.set 9
                  i32.const 0
                  local.set 5
                  local.get 2
                  i32.load offset=1252
                  local.tee 15
                  i32.const 3
                  i32.div_s
                  local.tee 19
                  i64.extend_i32_s
                  local.get 11
                  i64.extend_i32_s
                  i64.add
                  local.tee 47
                  i64.const 2147483648
                  i64.add
                  i64.const 4294967295
                  i64.gt_u
                  br_if 5 (;@2;)
                  local.get 4
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 3
                  i32.const 715827883
                  i32.gt_s
                  br_if 5 (;@2;)
                  local.get 47
                  i64.const 429496729
                  i64.gt_s
                  br_if 5 (;@2;)
                  i32.const 0
                  local.set 7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.add
                      i32.const 3
                      i32.ge_u
                      if  ;; label = @10
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=88
                        call_indirect (type 1)
                        local.set 5
                        block  ;; label = @11
                          i32.const 1869864
                          i32.atomic.load8_u
                          i32.const 1
                          i32.and
                          br_if 0 (;@11;)
                          i32.const 1869864
                          call $fn_215
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1869864
                          i32.const 257
                          i32.store16 align=1
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              i32.const 1869876
                              i32.atomic.load8_u
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 1 (;@12;)
                            end
                            i32.const 1869876
                            i32.const 0
                            i32.const 1
                            i32.atomic.rmw8.cmpxchg_u
                            br_if 0 (;@12;)
                            i32.const 1869856
                            i64.const 0
                            i64.store align=4
                            i32.const 1869824
                            i64.const 0
                            i64.store align=4
                            i32.const 1869820
                            i32.const 1869824
                            i32.store
                            call $fn_514
                            local.set 4
                            i32.const 1869820
                            i32.load
                            local.tee 7
                            i32.const 1869824
                            i32.ne
                            if  ;; label = @13
                              local.get 7
                              call $free_if_nonzero_208
                            end
                            i32.const 1869860
                            i32.const 0
                            i32.store
                            i32.const 1869828
                            local.get 4
                            i32.store
                            i32.const 1869820
                            i32.const 1869824
                            i32.store
                            i32.const 1869824
                            i32.const 1869828
                            i32.const 4
                            i32.const 0
                            call $fn_250
                            i32.store
                            i32.const 1869876
                            i32.const 2
                            i32.atomic.store8
                            br 1 (;@11;)
                          end
                          loop  ;; label = @12
                            i32.const 1869876
                            i32.atomic.load8_u
                            i32.const 2
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        block  ;; label = @11
                          i32.const 1869872
                          i32.atomic.load8_u
                          i32.const 1
                          i32.and
                          br_if 0 (;@11;)
                          i32.const 1869872
                          call $fn_215
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1869868
                          i32.const 1869820
                          i32.store
                          i32.const 1869872
                          i32.const 257
                          i32.store16 align=1
                        end
                        local.get 2
                        i32.const 3392
                        i32.add
                        local.get 5
                        i32.const 1869868
                        i32.load
                        local.tee 7
                        call $fn_883
                        local.get 2
                        local.get 2
                        i32.load offset=3392
                        local.tee 4
                        i32.store offset=3936
                        local.get 4
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.const 3936
                          i32.add
                          local.get 5
                          i32.const 872720
                          i32.const 18
                          i32.const 256
                          i32.const 6
                          local.get 7
                          call $fn_992
                          local.get 2
                          i32.load offset=3936
                          local.set 4
                        end
                        local.get 2
                        local.get 4
                        i32.const 140
                        i32.add
                        i32.const 0
                        local.get 4
                        select
                        i32.store offset=208
                        local.get 2
                        i32.const 3392
                        i32.add
                        local.get 1
                        i32.const 12
                        local.get 2
                        i32.const 208
                        i32.add
                        i32.const 6
                        i32.const 18
                        local.get 9
                        call $fn_3792
                        local.set 7
                        local.get 2
                        i32.load offset=208
                        local.tee 5
                        if  ;; label = @11
                          local.get 5
                          local.get 5
                          i32.load
                          i32.load offset=12
                          call_indirect (type 0)
                        end
                        local.get 7
                        i32.load
                        local.tee 4
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 3
                        i32.const 2
                        i32.ge_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 3
                          loop  ;; label = @12
                            local.get 3
                            i32.const 1
                            i32.shl
                            local.tee 5
                            local.get 2
                            i32.load offset=3324
                            i32.ge_s
                            br_if 5 (;@7;)
                            local.get 0
                            i32.load8_u offset=144
                            local.set 10
                            local.get 2
                            local.get 2
                            i32.load offset=3320
                            local.get 5
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 5
                            i64.load offset=8 align=4
                            local.tee 48
                            i32.wrap_i64
                            f32.reinterpret_i32
                            local.get 5
                            f32.load
                            f32.sub
                            local.tee 29
                            f32.store offset=3936
                            local.get 2
                            local.get 48
                            i64.const 32
                            i64.shr_u
                            i32.wrap_i64
                            f32.reinterpret_i32
                            local.get 5
                            f32.load offset=4
                            f32.sub
                            local.tee 33
                            f32.store offset=3940
                            block  ;; label = @13
                              local.get 2
                              i32.const 3936
                              i32.add
                              f32.const 0x1p-1 (;=0.5;)
                              call $fn_636
                              i32.eqz
                              if  ;; label = @14
                                local.get 4
                                i64.const 9187343237679939583
                                i64.store offset=60 align=4
                                local.get 4
                                i64.const 9187343237679939583
                                i64.store offset=48 align=4
                                local.get 4
                                i64.const 9187343237679939583
                                i64.store offset=36 align=4
                                local.get 4
                                i64.const 9187343237679939583
                                i64.store offset=24 align=4
                                local.get 4
                                i64.const 9187343237679939583
                                i64.store offset=12 align=4
                                local.get 4
                                i64.const 9187343237679939583
                                i64.store align=4
                                br 1 (;@13;)
                              end
                              local.get 2
                              f32.load offset=3936
                              local.tee 34
                              f32.const -0x1p+1 (;=-2;)
                              f32.mul
                              local.set 31
                              local.get 10
                              f32.convert_i32_u
                              f32.const 0x1.010102p-8 (;=0.00392157;)
                              f32.mul
                              local.set 32
                              local.get 2
                              f32.load offset=3940
                              local.tee 30
                              local.get 30
                              f32.add
                              local.set 35
                              block (result f32)  ;; label = @14
                                local.get 29
                                local.get 29
                                f32.mul
                                local.get 33
                                local.get 33
                                f32.mul
                                f32.add
                                local.tee 29
                                f32.const 0x1p+0 (;=1;)
                                f32.ge
                                if  ;; label = @15
                                  local.get 5
                                  f32.load
                                  local.set 29
                                  local.get 4
                                  local.get 30
                                  local.get 5
                                  f32.load offset=4
                                  f32.add
                                  f32.store offset=4
                                  local.get 4
                                  local.get 34
                                  local.get 29
                                  f32.add
                                  f32.store
                                  local.get 5
                                  f32.load offset=8
                                  local.get 2
                                  f32.load offset=3936
                                  local.tee 30
                                  f32.sub
                                  local.set 33
                                  local.get 5
                                  f32.load offset=12
                                  local.get 2
                                  f32.load offset=3940
                                  local.tee 29
                                  f32.sub
                                  br 1 (;@14;)
                                end
                                local.get 5
                                f32.load offset=8
                                local.set 33
                                local.get 4
                                local.get 5
                                f32.load offset=12
                                local.get 30
                                f32.sub
                                f32.store offset=4
                                local.get 4
                                local.get 33
                                local.get 34
                                f32.sub
                                f32.store
                                local.get 32
                                local.get 29
                                f32.sqrt
                                f32.mul
                                local.set 32
                                local.get 5
                                f32.load
                                local.get 2
                                f32.load offset=3936
                                local.tee 30
                                f32.add
                                local.set 33
                                local.get 5
                                f32.load offset=4
                                local.get 2
                                f32.load offset=3940
                                local.tee 29
                                f32.add
                              end
                              local.set 34
                              local.get 4
                              local.get 32
                              f32.store offset=20
                              local.get 4
                              local.get 34
                              f32.store offset=16
                              local.get 4
                              local.get 33
                              f32.store offset=12
                              local.get 4
                              local.get 32
                              f32.store offset=8
                              local.get 5
                              f32.load
                              local.set 32
                              local.get 5
                              f32.load offset=4
                              local.set 33
                              local.get 4
                              i32.const 0
                              i32.store offset=32
                              local.get 4
                              local.get 31
                              local.get 33
                              local.get 29
                              f32.sub
                              f32.add
                              f32.store offset=28
                              local.get 4
                              local.get 35
                              local.get 32
                              local.get 30
                              f32.sub
                              f32.add
                              f32.store offset=24
                              local.get 5
                              f32.load offset=8
                              local.set 32
                              local.get 5
                              f32.load offset=12
                              local.set 33
                              local.get 4
                              i32.const 0
                              i32.store offset=44
                              local.get 4
                              local.get 31
                              local.get 29
                              local.get 33
                              f32.add
                              f32.add
                              f32.store offset=40
                              local.get 4
                              local.get 35
                              local.get 30
                              local.get 32
                              f32.add
                              f32.add
                              f32.store offset=36
                              local.get 5
                              f32.load
                              local.set 32
                              local.get 5
                              f32.load offset=4
                              local.set 33
                              local.get 4
                              i32.const 0
                              i32.store offset=56
                              local.get 4
                              local.get 33
                              local.get 29
                              f32.sub
                              local.get 31
                              f32.sub
                              f32.store offset=52
                              local.get 4
                              local.get 32
                              local.get 30
                              f32.sub
                              local.get 35
                              f32.sub
                              f32.store offset=48
                              local.get 5
                              f32.load offset=8
                              local.set 32
                              local.get 5
                              f32.load offset=12
                              local.set 33
                              local.get 4
                              i32.const 0
                              i32.store offset=68
                              local.get 4
                              local.get 29
                              local.get 33
                              f32.add
                              local.get 31
                              f32.sub
                              f32.store offset=64
                              local.get 4
                              local.get 30
                              local.get 32
                              f32.add
                              local.get 35
                              f32.sub
                              f32.store offset=60
                              local.get 17
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 17
                              local.get 4
                              i32.const 12
                              i32.const 6
                              call $fn_6191
                            end
                            local.get 4
                            i32.const 72
                            i32.add
                            local.set 4
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 9
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        local.get 7
                        i32.load offset=4
                        i32.store offset=148
                        i32.const 1
                        local.set 7
                      end
                      local.get 11
                      i32.eqz
                      local.get 15
                      i32.const 3
                      i32.sub
                      i32.const -6
                      i32.gt_u
                      i32.and
                      br_if 6 (;@3;)
                      local.get 2
                      i32.const 0
                      i32.store offset=3792
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=88
                      call_indirect (type 1)
                      local.set 3
                      block  ;; label = @10
                        i32.const 1869924
                        i32.atomic.load8_u
                        i32.const 1
                        i32.and
                        br_if 0 (;@10;)
                        i32.const 1869924
                        call $fn_215
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1869924
                        i32.const 257
                        i32.store16 align=1
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            i32.const 1869936
                            i32.atomic.load8_u
                            br_table 0 (;@12;) 1 (;@11;) 2 (;@10;) 1 (;@11;)
                          end
                          i32.const 1869936
                          i32.const 0
                          i32.const 1
                          i32.atomic.rmw8.cmpxchg_u
                          br_if 0 (;@11;)
                          i32.const 1869916
                          i64.const 0
                          i64.store align=4
                          i32.const 1869884
                          i64.const 0
                          i64.store align=4
                          i32.const 1869880
                          i32.const 1869884
                          i32.store
                          call $fn_514
                          local.set 5
                          i32.const 1869880
                          i32.load
                          local.tee 4
                          i32.const 1869884
                          i32.ne
                          if  ;; label = @12
                            local.get 4
                            call $free_if_nonzero_208
                          end
                          i32.const 1869920
                          i32.const 0
                          i32.store
                          i32.const 1869888
                          local.get 5
                          i32.store
                          i32.const 1869880
                          i32.const 1869884
                          i32.store
                          i32.const 1869884
                          i32.const 1869888
                          i32.const 4
                          i32.const 0
                          call $fn_250
                          i32.store
                          i32.const 1869936
                          i32.const 2
                          i32.atomic.store8
                          br 1 (;@10;)
                        end
                        loop  ;; label = @11
                          i32.const 1869936
                          i32.atomic.load8_u
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      block  ;; label = @10
                        i32.const 1869932
                        i32.atomic.load8_u
                        i32.const 1
                        i32.and
                        br_if 0 (;@10;)
                        i32.const 1869932
                        call $fn_215
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1869928
                        i32.const 1869880
                        i32.store
                        i32.const 1869932
                        i32.const 257
                        i32.store16 align=1
                      end
                      local.get 2
                      i32.const 3392
                      i32.add
                      local.get 3
                      i32.const 1869928
                      i32.load
                      local.tee 4
                      call $fn_883
                      local.get 2
                      local.get 2
                      i32.load offset=3392
                      local.tee 5
                      i32.store offset=3936
                      local.get 5
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 3936
                        i32.add
                        local.get 3
                        i32.const 872768
                        i32.const 9
                        i32.const 256
                        i32.const 5
                        local.get 4
                        call $fn_992
                        local.get 2
                        i32.load offset=3936
                        local.set 5
                      end
                      i32.const 0
                      local.set 3
                      local.get 5
                      i32.const 140
                      i32.add
                      local.tee 16
                      i32.const 0
                      local.get 5
                      select
                      local.set 10
                      local.get 1
                      i32.const 24
                      local.get 47
                      i32.wrap_i64
                      i32.const 5
                      i32.mul
                      local.get 2
                      i32.const 3792
                      i32.add
                      local.get 2
                      i32.const 4000
                      i32.add
                      local.get 1
                      i32.load
                      i32.load offset=12
                      call_indirect (type 10)
                      local.tee 4
                      i32.const 0
                      local.get 5
                      select
                      i32.eqz
                      if  ;; label = @10
                        i32.const 116476
                        i32.const 0
                        call $fn_231
                        i32.const 0
                        local.set 5
                        br 6 (;@4;)
                      end
                      local.get 2
                      i32.load offset=2288
                      local.tee 3
                      i32.const 3
                      i32.div_s
                      local.set 12
                      local.get 3
                      i32.const 3
                      i32.lt_s
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 3952
                      i32.add
                      local.set 13
                      i32.const 0
                      local.set 9
                      loop  ;; label = @10
                        local.get 9
                        i32.const 3
                        i32.mul
                        local.tee 3
                        local.get 2
                        i32.load offset=2288
                        local.tee 20
                        i32.ge_s
                        br_if 3 (;@7;)
                        i32.const 1
                        local.set 5
                        local.get 2
                        i32.load offset=2284
                        local.tee 21
                        local.get 3
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 14
                        f32.load
                        local.tee 30
                        local.get 30
                        f32.sub
                        local.get 14
                        f32.load offset=4
                        f32.mul
                        local.tee 30
                        local.get 30
                        f32.ne
                        br_if 5 (;@5;)
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 18
                        local.get 20
                        i32.ge_u
                        br_if 3 (;@7;)
                        local.get 21
                        local.get 18
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 18
                        f32.load
                        local.tee 30
                        local.get 30
                        f32.sub
                        local.get 18
                        f32.load offset=4
                        f32.mul
                        local.tee 30
                        local.get 30
                        f32.ne
                        br_if 5 (;@5;)
                        local.get 3
                        i32.const 2
                        i32.add
                        local.tee 3
                        local.get 20
                        i32.ge_u
                        br_if 3 (;@7;)
                        local.get 21
                        local.get 3
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 3
                        f32.load
                        local.tee 30
                        local.get 30
                        f32.sub
                        local.get 3
                        f32.load offset=4
                        f32.mul
                        local.tee 30
                        local.get 30
                        f32.ne
                        br_if 5 (;@5;)
                        local.get 9
                        local.get 2
                        i32.load offset=216
                        i32.ge_s
                        br_if 3 (;@7;)
                        local.get 2
                        i32.load offset=212
                        local.get 9
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.set 3
                        local.get 2
                        i32.const 3392
                        i32.add
                        i32.const 0
                        i32.const 120
                        memory.fill
                        local.get 13
                        local.get 14
                        i64.load offset=16 align=4
                        i64.store offset=16 align=4
                        local.get 13
                        local.get 14
                        v128.load align=4
                        v128.store align=4
                        i32.const 1
                        local.get 3
                        i32.shl
                        local.tee 3
                        i32.const 2
                        i32.ge_s
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 13
                            local.get 2
                            i32.const 3936
                            i32.add
                            local.tee 14
                            f32.const 0x1p+0 (;=1;)
                            local.get 3
                            local.tee 5
                            f32.convert_i32_u
                            f32.div
                            call $fn_1302
                            block  ;; label = @13
                              local.get 14
                              local.get 23
                              local.get 17
                              local.get 2
                              i32.const 3392
                              i32.add
                              local.tee 3
                              call $fn_3739
                              if  ;; label = @14
                                local.get 14
                                local.get 3
                                call $fn_6190
                                local.get 4
                                local.get 3
                                i32.const 120
                                memory.copy
                                br 1 (;@13;)
                              end
                              local.get 4
                              i32.const 8
                              i32.add
                              i32.const 0
                              i32.const 112
                              memory.fill
                              local.get 4
                              i64.const 9187343237679939583
                              i64.store offset=96 align=4
                              local.get 4
                              i64.const 9187343237679939583
                              i64.store offset=72 align=4
                              local.get 4
                              i64.const 9187343237679939583
                              i64.store offset=48 align=4
                              local.get 4
                              i64.const 9187343237679939583
                              i64.store offset=24 align=4
                              local.get 4
                              i64.const 9187343237679939583
                              i64.store align=4
                            end
                            local.get 5
                            i32.const 1
                            i32.sub
                            local.set 3
                            local.get 4
                            i32.const 120
                            i32.add
                            local.set 4
                            local.get 5
                            i32.const 2
                            i32.gt_s
                            br_if 0 (;@12;)
                          end
                        end
                        block  ;; label = @11
                          local.get 13
                          local.get 23
                          local.get 17
                          local.get 2
                          i32.const 3392
                          i32.add
                          local.tee 3
                          call $fn_3739
                          if  ;; label = @12
                            local.get 13
                            local.get 3
                            call $fn_6190
                            local.get 4
                            local.get 3
                            i32.const 120
                            memory.copy
                            br 1 (;@11;)
                          end
                          local.get 4
                          i32.const 8
                          i32.add
                          i32.const 0
                          i32.const 112
                          memory.fill
                          local.get 4
                          i64.const 9187343237679939583
                          i64.store offset=96 align=4
                          local.get 4
                          i64.const 9187343237679939583
                          i64.store offset=72 align=4
                          local.get 4
                          i64.const 9187343237679939583
                          i64.store offset=48 align=4
                          local.get 4
                          i64.const 9187343237679939583
                          i64.store offset=24 align=4
                          local.get 4
                          i64.const 9187343237679939583
                          i64.store align=4
                        end
                        local.get 4
                        i32.const 120
                        i32.add
                        local.set 4
                        local.get 9
                        i32.const 1
                        i32.add
                        local.tee 9
                        local.get 12
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 5
                    i32.const 116476
                    i32.const 0
                    call $fn_231
                    br 6 (;@2;)
                  end
                  local.get 15
                  i32.const 3
                  i32.lt_s
                  br_if 1 (;@6;)
                  local.get 8
                  i32.const 0
                  local.get 8
                  i32.const 0
                  i32.gt_s
                  select
                  local.set 9
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    local.get 5
                    i32.const 3
                    i32.mul
                    local.tee 3
                    local.get 2
                    i32.load offset=1252
                    i32.ge_s
                    br_if 1 (;@7;)
                    local.get 5
                    local.get 9
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 22
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    f32.load
                    local.set 30
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=1248
                      local.get 3
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 3
                      local.get 23
                      local.get 17
                      local.get 4
                      call $fn_3739
                      if  ;; label = @10
                        local.get 2
                        i64.const 69784829952
                        i64.store offset=3424
                        local.get 2
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=3408
                        local.get 2
                        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                        v128.store offset=3392
                        local.get 2
                        i32.const 3392
                        i32.add
                        local.tee 8
                        local.get 3
                        f32.load offset=20
                        local.get 3
                        f32.load offset=4
                        f32.sub
                        local.tee 29
                        f32.store
                        local.get 8
                        local.get 3
                        f32.load
                        local.get 3
                        f32.load offset=16
                        f32.sub
                        local.tee 31
                        f32.store offset=4
                        local.get 8
                        local.get 3
                        f32.load offset=16
                        local.get 3
                        f32.load offset=4
                        f32.mul
                        local.get 3
                        f32.load
                        local.get 3
                        f32.load offset=20
                        f32.mul
                        f32.sub
                        local.tee 32
                        f32.store offset=8
                        local.get 8
                        local.get 30
                        local.get 30
                        f32.add
                        local.tee 30
                        local.get 3
                        f32.load offset=12
                        local.get 3
                        f32.load offset=4
                        f32.sub
                        f32.mul
                        local.tee 35
                        f32.store offset=12
                        local.get 8
                        local.get 30
                        local.get 3
                        f32.load
                        local.get 3
                        f32.load offset=8
                        f32.sub
                        f32.mul
                        local.tee 33
                        f32.store offset=16
                        local.get 8
                        local.get 30
                        local.get 3
                        f32.load offset=8
                        local.get 3
                        f32.load offset=4
                        f32.mul
                        local.get 3
                        f32.load
                        local.get 3
                        f32.load offset=12
                        f32.mul
                        f32.sub
                        f32.mul
                        local.tee 34
                        f32.store offset=20
                        local.get 8
                        local.get 30
                        local.get 3
                        f32.load offset=20
                        local.get 3
                        f32.load offset=12
                        f32.sub
                        f32.mul
                        local.tee 45
                        f32.store offset=24
                        local.get 8
                        local.get 30
                        local.get 3
                        f32.load offset=8
                        local.get 3
                        f32.load offset=16
                        f32.sub
                        f32.mul
                        local.tee 46
                        f32.store offset=28
                        local.get 3
                        f32.load offset=12
                        local.set 39
                        local.get 3
                        f32.load offset=16
                        local.set 36
                        local.get 3
                        f32.load offset=20
                        local.set 37
                        local.get 3
                        f32.load offset=8
                        local.set 38
                        local.get 8
                        i32.const 128
                        i32.store offset=36
                        local.get 8
                        f32.const 0x1.4p+3 (;=10;)
                        local.get 30
                        local.get 36
                        local.get 39
                        f32.mul
                        local.get 38
                        local.get 37
                        f32.mul
                        f32.sub
                        f32.mul
                        local.tee 39
                        f32.abs
                        local.tee 30
                        local.get 46
                        f32.abs
                        local.tee 36
                        local.get 45
                        f32.abs
                        local.tee 37
                        local.get 34
                        f32.abs
                        local.tee 38
                        local.get 33
                        f32.abs
                        local.tee 40
                        local.get 35
                        f32.abs
                        local.tee 41
                        local.get 32
                        f32.abs
                        local.tee 42
                        local.get 31
                        f32.abs
                        local.tee 43
                        local.get 29
                        f32.abs
                        local.tee 44
                        f32.const 0x0p+0 (;=0;)
                        local.get 44
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        select
                        local.tee 44
                        local.get 43
                        local.get 44
                        f32.gt
                        select
                        local.tee 43
                        local.get 42
                        local.get 43
                        f32.gt
                        select
                        local.tee 42
                        local.get 41
                        local.get 42
                        f32.gt
                        select
                        local.tee 41
                        local.get 40
                        local.get 41
                        f32.gt
                        select
                        local.tee 40
                        local.get 38
                        local.get 40
                        f32.gt
                        select
                        local.tee 38
                        local.get 37
                        local.get 38
                        f32.gt
                        select
                        local.tee 37
                        local.get 36
                        local.get 37
                        f32.gt
                        select
                        local.tee 36
                        local.get 30
                        local.get 36
                        f32.gt
                        select
                        f32.div
                        local.tee 30
                        local.get 39
                        f32.mul
                        f32.store offset=32
                        local.get 8
                        local.get 30
                        local.get 46
                        f32.mul
                        f32.store offset=28
                        local.get 8
                        local.get 30
                        local.get 45
                        f32.mul
                        f32.store offset=24
                        local.get 8
                        local.get 30
                        local.get 34
                        f32.mul
                        f32.store offset=20
                        local.get 8
                        local.get 30
                        local.get 33
                        f32.mul
                        f32.store offset=16
                        local.get 8
                        local.get 30
                        local.get 35
                        f32.mul
                        f32.store offset=12
                        local.get 8
                        local.get 30
                        local.get 32
                        f32.mul
                        f32.store offset=8
                        local.get 8
                        local.get 30
                        local.get 31
                        f32.mul
                        f32.store offset=4
                        local.get 8
                        local.get 30
                        local.get 29
                        f32.mul
                        f32.store
                        local.get 2
                        local.get 4
                        f32.load
                        f32.store offset=3936
                        local.get 4
                        f32.load offset=4
                        local.set 30
                        local.get 2
                        i32.const 1
                        i32.store offset=3744
                        local.get 2
                        local.get 4
                        i32.const 8
                        i32.add
                        i32.store offset=3740
                        local.get 2
                        i32.const 1
                        i32.store offset=3860
                        local.get 2
                        i32.const 1065353216
                        i32.store offset=3944
                        local.get 2
                        local.get 30
                        f32.store offset=3940
                        local.get 2
                        local.get 2
                        i64.load offset=3740 align=4
                        i64.store offset=72
                        local.get 2
                        local.get 2
                        i32.const 3936
                        i32.add
                        local.tee 3
                        i32.store offset=3856
                        local.get 2
                        local.get 2
                        i64.load offset=3856 align=4
                        i64.store offset=64
                        local.get 8
                        local.get 2
                        i32.const 72
                        i32.add
                        local.get 2
                        i32.const -64
                        i32.sub
                        call $fn_1772
                        local.get 2
                        local.get 4
                        f32.load offset=24
                        f32.store offset=3936
                        local.get 4
                        f32.load offset=28
                        local.set 30
                        local.get 2
                        i32.const 1
                        i32.store offset=3744
                        local.get 2
                        local.get 4
                        i32.const 32
                        i32.add
                        i32.store offset=3740
                        local.get 2
                        i32.const 1
                        i32.store offset=3860
                        local.get 2
                        i32.const 1065353216
                        i32.store offset=3944
                        local.get 2
                        local.get 30
                        f32.store offset=3940
                        local.get 2
                        local.get 2
                        i64.load offset=3740 align=4
                        i64.store offset=56
                        local.get 2
                        local.get 3
                        i32.store offset=3856
                        local.get 2
                        local.get 2
                        i64.load offset=3856 align=4
                        i64.store offset=48
                        local.get 8
                        local.get 2
                        i32.const 56
                        i32.add
                        local.get 2
                        i32.const 48
                        i32.add
                        call $fn_1772
                        local.get 2
                        local.get 4
                        f32.load offset=48
                        f32.store offset=3936
                        local.get 4
                        f32.load offset=52
                        local.set 30
                        local.get 2
                        i32.const 1
                        i32.store offset=3744
                        local.get 2
                        local.get 4
                        i32.const 56
                        i32.add
                        i32.store offset=3740
                        local.get 2
                        i32.const 1
                        i32.store offset=3860
                        local.get 2
                        i32.const 1065353216
                        i32.store offset=3944
                        local.get 2
                        local.get 30
                        f32.store offset=3940
                        local.get 2
                        local.get 2
                        i64.load offset=3740 align=4
                        i64.store offset=40
                        local.get 2
                        local.get 3
                        i32.store offset=3856
                        local.get 2
                        local.get 2
                        i64.load offset=3856 align=4
                        i64.store offset=32
                        local.get 8
                        local.get 2
                        i32.const 40
                        i32.add
                        local.get 2
                        i32.const 32
                        i32.add
                        call $fn_1772
                        local.get 2
                        local.get 4
                        f32.load offset=72
                        f32.store offset=3936
                        local.get 4
                        f32.load offset=76
                        local.set 30
                        local.get 2
                        i32.const 1
                        i32.store offset=3744
                        local.get 2
                        local.get 4
                        i32.const 80
                        i32.add
                        i32.store offset=3740
                        local.get 2
                        i32.const 1
                        i32.store offset=3860
                        local.get 2
                        i32.const 1065353216
                        i32.store offset=3944
                        local.get 2
                        local.get 30
                        f32.store offset=3940
                        local.get 2
                        local.get 2
                        i64.load offset=3740 align=4
                        i64.store offset=24
                        local.get 2
                        local.get 3
                        i32.store offset=3856
                        local.get 2
                        local.get 2
                        i64.load offset=3856 align=4
                        i64.store offset=16
                        local.get 8
                        local.get 2
                        i32.const 24
                        i32.add
                        local.get 2
                        i32.const 16
                        i32.add
                        call $fn_1772
                        local.get 2
                        local.get 4
                        f32.load offset=96
                        f32.store offset=3936
                        local.get 4
                        f32.load offset=100
                        local.set 30
                        local.get 2
                        i32.const 1
                        i32.store offset=3744
                        local.get 2
                        local.get 4
                        i32.const 104
                        i32.add
                        i32.store offset=3740
                        local.get 2
                        i32.const 1
                        i32.store offset=3860
                        local.get 2
                        i32.const 1065353216
                        i32.store offset=3944
                        local.get 2
                        local.get 30
                        f32.store offset=3940
                        local.get 2
                        local.get 2
                        i64.load offset=3740 align=4
                        i64.store offset=8
                        local.get 2
                        local.get 3
                        i32.store offset=3856
                        local.get 2
                        local.get 2
                        i64.load offset=3856 align=4
                        i64.store
                        local.get 8
                        local.get 2
                        i32.const 8
                        i32.add
                        local.get 2
                        call $fn_1772
                        br 1 (;@9;)
                      end
                      local.get 4
                      i32.const 8
                      i32.add
                      i32.const 0
                      i32.const 112
                      memory.fill
                      local.get 4
                      i64.const 9187343237679939583
                      i64.store offset=96 align=4
                      local.get 4
                      i64.const 9187343237679939583
                      i64.store offset=72 align=4
                      local.get 4
                      i64.const 9187343237679939583
                      i64.store offset=48 align=4
                      local.get 4
                      i64.const 9187343237679939583
                      i64.store offset=24 align=4
                      local.get 4
                      i64.const 9187343237679939583
                      i64.store align=4
                    end
                    local.get 4
                    i32.const 120
                    i32.add
                    local.set 4
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 19
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                unreachable
              end
              i32.const 0
              local.set 5
              local.get 11
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_6189
                local.tee 3
                i32.store offset=152
                local.get 16
                local.get 16
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                local.get 2
                i32.load offset=3792
                local.tee 8
                if  ;; label = @7
                  local.get 8
                  local.get 8
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 3
                i32.load
                local.set 4
                local.get 2
                i32.load offset=4000
                local.set 9
                local.get 3
                local.get 16
                i32.store
                local.get 4
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=12
                  call_indirect (type 0)
                end
                local.get 3
                i32.const 5
                i32.store offset=32
                local.get 3
                local.get 11
                i32.store offset=8
                local.get 3
                i32.const 9
                i32.store offset=4
                local.get 3
                i32.const 0
                i32.store8 offset=24
                local.get 3
                i32.const 256
                i32.store offset=12
                local.get 3
                i32.load offset=28
                local.set 4
                local.get 3
                local.get 8
                i32.store offset=28
                local.get 4
                if  ;; label = @7
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=12
                  call_indirect (type 0)
                end
                local.get 3
                local.get 9
                i32.store offset=36
                local.get 2
                local.get 2
                i32.load offset=4000
                local.get 11
                i32.const 5
                i32.mul
                i32.add
                i32.store offset=4000
                local.get 7
                i32.const 2
                i32.or
                local.set 7
              end
              local.get 15
              i32.const 3
              i32.lt_s
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              call $fn_6189
              local.tee 1
              i32.store offset=156
              local.get 2
              i32.load offset=3792
              local.set 8
              local.get 2
              i32.const 0
              i32.store offset=3792
              local.get 1
              i32.load
              local.set 3
              local.get 2
              i32.load offset=4000
              local.set 5
              local.get 1
              local.get 10
              i32.store
              local.get 3
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=12
                call_indirect (type 0)
              end
              local.get 1
              i32.const 5
              i32.store offset=32
              local.get 1
              local.get 19
              i32.store offset=8
              local.get 1
              i32.const 9
              i32.store offset=4
              local.get 1
              i32.const 0
              i32.store8 offset=24
              local.get 1
              i32.const 256
              i32.store offset=12
              local.get 1
              i32.load offset=28
              local.set 3
              local.get 1
              local.get 8
              i32.store offset=28
              local.get 3
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.load
                i32.load offset=12
                call_indirect (type 0)
              end
              local.get 7
              i32.const 4
              i32.or
              local.set 7
              local.get 1
              local.get 5
              i32.store offset=36
              i32.const 0
              local.set 5
              i32.const 0
              local.set 10
            end
            local.get 5
            i32.const 1
            i32.xor
            local.set 3
          end
          local.get 10
          if  ;; label = @4
            local.get 10
            local.get 10
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 2
          i32.load offset=3792
          local.tee 1
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 7
        i32.store8 offset=145
        i32.const 1
        local.set 5
      end
      local.get 6
      i32.eqz
      if  ;; label = @2
        local.get 22
        call $free_if_nonzero_208
      end
      local.get 2
      i32.load8_u offset=220
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=212
        call $free_if_nonzero_208
      end
      local.get 2
      i32.load8_u offset=1256
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=1248
        call $free_if_nonzero_208
      end
      local.get 2
      i32.load8_u offset=2292
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=2284
        call $free_if_nonzero_208
      end
      local.get 2
      i32.load8_u offset=3328
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=3320
      call $free_if_nonzero_208
    end
    local.get 2
    i32.const 4048
    i32.add
    global.set 0
    local.get 5)
  ;; Function 12180
  ;; Public source: (anonymous namespace)::AAHairlineOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: close
  ;; Initial table slot: 8400
  (func $fn_12180 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=108
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 9
        local.get 0
        i32.load offset=104
        call $fn_303
        block  ;; label = @3
          local.get 9
          i32.load8_u offset=40
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=108
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=104
          local.tee 10
          i32.load offset=36
          local.tee 13
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 10
            i32.const 15
            i32.const 15
            i32.const 15
            i32.const 192
            local.get 10
            f32.load offset=32
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            local.get 10
            f32.load offset=28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 10
            f32.load offset=24
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.tee 13
            i32.store offset=36
          end
          i32.const 908636
          local.set 11
          local.get 9
          i32.load8_u offset=40
          i32.eqz
          br_if 2 (;@1;)
          local.get 9
          local.set 10
          local.get 13
          i32.const 8
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=108
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=104
            local.set 11
            i32.const 908636
            local.set 10
          end
          local.get 1
          local.set 13
          local.get 3
          i32.load16_u offset=8
          local.set 14
          global.get 0
          i32.const 80
          i32.sub
          local.tee 1
          global.set 0
          block  ;; label = @4
            local.get 0
            i32.load offset=116
            local.tee 12
            if  ;; label = @5
              local.get 1
              i32.const 12
              i32.add
              local.get 12
              call $fn_2190
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1
            i32.store8 offset=24
            local.get 1
            i32.const 0
            i32.store offset=20
            local.get 1
            i64.const 0
            i64.store offset=12 align=4
          end
          local.get 0
          i32.load8_u offset=120
          local.set 12
          local.get 1
          local.get 13
          i32.store offset=32
          local.get 1
          local.get 12
          i32.store8 offset=28
          local.get 1
          i32.const 0
          i32.store offset=36
          local.get 6
          local.get 1
          i32.const 36
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 6
            i32.load
            local.tee 12
            if  ;; label = @5
              local.get 12
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 1
            local.get 12
            i32.store offset=36
          end
          local.get 1
          local.get 6
          i32.load offset=4
          i32.store offset=40
          local.get 1
          local.get 6
          i32.load16_u offset=8
          i32.store16 offset=44
          local.get 1
          local.get 6
          i64.load offset=12 align=4
          i64.store offset=48 align=4
          local.get 1
          local.get 6
          v128.load offset=20 align=4
          v128.store offset=56 align=4
          local.get 6
          i32.load offset=36
          local.set 6
          local.get 1
          local.get 14
          i32.store16 offset=76
          local.get 1
          local.get 6
          i32.store offset=72
          local.get 2
          i32.const 109
          i32.const 4
          call $fn_261
          local.set 6
          local.get 2
          i32.load offset=4
          local.set 12
          local.get 2
          local.get 6
          i32.const 104
          i32.add
          i32.store offset=4
          local.get 2
          i32.const 7392
          local.get 6
          local.get 12
          i32.sub
          call $fn_262
          local.get 6
          local.get 1
          i32.const 28
          i32.add
          local.get 1
          i32.const 12
          i32.add
          local.get 5
          call $fn_1608
          block  ;; label = @4
            local.get 1
            i32.load offset=36
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 1
          i32.const 12
          i32.add
          call $fn_633
          local.get 1
          i32.const 80
          i32.add
          global.set 0
          local.set 5
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=145
            local.tee 6
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=160
            br_if 0 (;@4;)
            local.get 9
            i32.const 0
            i32.store offset=60
            local.get 9
            local.get 0
            v128.load offset=128 align=4
            v128.store offset=64 align=4
            local.get 0
            i32.load8_u offset=121
            local.set 1
            local.get 9
            local.get 10
            i32.store offset=56
            local.get 9
            local.get 1
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.and
            i32.store offset=52
            local.get 9
            i32.const 255
            i32.store8 offset=48
            local.get 9
            i32.const 2
            i32.store offset=44
            local.get 0
            local.get 13
            local.get 2
            local.get 5
            local.get 3
            local.get 4
            local.get 2
            local.get 9
            i32.const 60
            i32.add
            local.get 9
            i32.const 44
            i32.add
            local.get 9
            i32.const 52
            i32.add
            local.get 11
            call $fn_1600
            i32.const 0
            local.get 7
            local.get 8
            local.get 0
            i32.load offset=124
            call $fn_2784
            i32.store offset=160
            local.get 0
            i32.load8_u offset=145
            local.set 6
          end
          block  ;; label = @4
            local.get 6
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=164
            br_if 0 (;@4;)
            local.get 0
            local.get 13
            local.get 2
            local.get 5
            local.get 3
            local.get 4
            local.get 13
            i32.load offset=12
            i32.load8_u offset=11
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              local.get 0
              i32.load8_u offset=144
              local.set 6
              local.get 0
              i32.load8_u offset=121
              local.set 12
              local.get 2
              i32.const 149
              i32.const 4
              call $fn_261
              local.set 1
              local.get 2
              i32.load offset=4
              local.set 14
              local.get 2
              local.get 1
              i32.const 144
              i32.add
              i32.store offset=4
              local.get 2
              i32.const 8384
              local.get 1
              local.get 14
              i32.sub
              call $fn_262
              local.get 1
              i32.const 41
              i32.store offset=4
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=8 align=4
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=24 align=4
              local.get 1
              i32.const 0
              i32.store offset=40
              local.get 1
              i32.const 1835588
              i32.store
              local.get 1
              i32.const 1847032
              i32.store
              local.get 1
              local.get 0
              v128.load offset=128 align=4
              v128.store offset=44 align=4
              local.get 1
              local.get 11
              i64.load align=4
              i64.store offset=60 align=4
              local.get 1
              local.get 11
              v128.load offset=8 align=4
              v128.store offset=68 align=4
              local.get 1
              local.get 11
              v128.load offset=24 align=4
              v128.store offset=84 align=4
              local.get 10
              v128.load offset=24 align=4
              local.set 15
              local.get 10
              v128.load offset=8 align=4
              local.set 16
              local.get 10
              i64.load align=4
              local.set 17
              local.get 1
              local.get 6
              i32.store8 offset=141
              local.get 1
              local.get 17
              i64.store offset=100 align=4
              local.get 1
              local.get 16
              v128.store offset=108 align=4
              local.get 1
              local.get 15
              v128.store offset=124 align=4
              local.get 1
              local.get 12
              i32.const 4
              i32.and
              i32.const 2
              i32.shr_u
              i32.store8 offset=140
              local.get 1
              i32.const 8
              i32.add
              i32.const 1847056
              i32.const 2
              call $fn_501
              local.get 1
            else
              i32.const 0
            end
            i32.const 0
            local.get 7
            local.get 8
            local.get 0
            i32.load offset=124
            call $fn_2784
            i32.store offset=164
            local.get 0
            i32.load8_u offset=145
            local.set 6
          end
          local.get 6
          i32.const 4
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=168
          br_if 0 (;@3;)
          local.get 0
          local.get 13
          local.get 2
          local.get 5
          local.get 3
          local.get 4
          local.get 13
          i32.load offset=12
          i32.load8_u offset=11
          i32.const 1
          i32.eq
          if (result i32)  ;; label = @4
            local.get 0
            i32.load8_u offset=144
            local.set 3
            local.get 0
            i32.load8_u offset=121
            local.set 4
            local.get 2
            i32.const 149
            i32.const 4
            call $fn_261
            local.set 1
            local.get 2
            i32.load offset=4
            local.set 5
            local.get 2
            local.get 1
            i32.const 144
            i32.add
            i32.store offset=4
            local.get 2
            i32.const 8385
            local.get 1
            local.get 5
            i32.sub
            call $fn_262
            local.get 1
            i32.const 26
            i32.store offset=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=8 align=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=24 align=4
            local.get 1
            i32.const 0
            i32.store offset=40
            local.get 1
            i32.const 1835588
            i32.store
            local.get 1
            i32.const 1846956
            i32.store
            local.get 1
            local.get 0
            v128.load offset=128 align=4
            v128.store offset=44 align=4
            local.get 1
            local.get 11
            i64.load align=4
            i64.store offset=60 align=4
            local.get 1
            local.get 11
            v128.load offset=8 align=4
            v128.store offset=68 align=4
            local.get 1
            local.get 11
            v128.load offset=24 align=4
            v128.store offset=84 align=4
            local.get 11
            v128.load offset=24 align=4
            local.set 15
            local.get 11
            v128.load offset=8 align=4
            local.set 16
            local.get 11
            i64.load align=4
            local.set 17
            local.get 1
            local.get 3
            i32.store8 offset=141
            local.get 1
            local.get 17
            i64.store offset=100 align=4
            local.get 1
            local.get 16
            v128.store offset=108 align=4
            local.get 1
            local.get 15
            v128.store offset=124 align=4
            local.get 1
            local.get 4
            i32.const 4
            i32.and
            i32.const 2
            i32.shr_u
            i32.store8 offset=140
            local.get 1
            i32.const 8
            i32.add
            i32.const 1846992
            i32.const 2
            call $fn_501
            local.get 1
          else
            i32.const 0
          end
          i32.const 0
          local.get 7
          local.get 8
          local.get 0
          i32.load offset=124
          call $fn_2784
          i32.store offset=168
        end
        local.get 9
        i32.const 80
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 12181
  ;; Public source: (anonymous namespace)::AAHairlineOp::onPrePrepareDraws(GrRecordingContext*, GrSurfaceProxyView const&, GrAppliedClip*, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  ;; Initial table slot: 8398
  (func $fn_12181 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    local.get 7
    i32.const 8
    i32.add
    local.get 1
    i32.const 20
    i32.add
    call $fn_1263
    local.get 7
    i32.load offset=8
    local.set 10
    local.get 1
    i32.load offset=8
    i32.load offset=120
    local.set 9
    local.get 2
    i32.load
    local.tee 8
    if (result i32)  ;; label = @1
      local.get 8
      local.get 8
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    i32.load8_s offset=4
    local.set 11
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 7
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=24
        local.get 7
        local.get 3
        v128.load align=4
        v128.store offset=8 align=8
        local.get 7
        local.get 3
        i32.load8_u offset=24
        i32.store8 offset=32
        local.get 7
        local.get 3
        i32.load offset=28
        local.tee 8
        i32.store offset=36
        block  ;; label = @3
          local.get 8
          i32.const 1
          i32.le_s
          if  ;; label = @4
            local.get 7
            local.get 3
            v128.load offset=32 align=4
            v128.store offset=40 align=4
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=32
          local.tee 8
          local.get 8
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 7
          local.get 8
          i32.store offset=40
        end
        local.get 7
        local.get 3
        i32.load offset=48
        i32.store offset=56
        local.get 3
        i32.load offset=52
        local.set 8
        local.get 3
        i32.const 0
        i32.store offset=52
        local.get 7
        local.get 8
        i32.store offset=60
        br 1 (;@1;)
      end
      local.get 7
      i64.const 0
      i64.store offset=56
      local.get 7
      i32.const 0
      i32.store offset=36
      local.get 7
      i32.const 0
      i32.store8 offset=32
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
      v128.store offset=16 align=8
      local.get 7
      i64.const 2305843009750564864
      i64.store offset=8
    end
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=108
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 8
      local.get 9
      i32.load offset=12
      i32.load8_u
      i32.const 1
      i32.eq
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 2
          i32.or
          local.get 3
          local.get 0
          i32.load offset=104
          local.get 8
          i32.const 68
          i32.mul
          i32.add
          i32.load offset=40
          i32.load8_u offset=89
          local.tee 3
          i32.const 10
          i32.and
          select
          local.get 3
          i32.const 4
          i32.and
          i32.or
          local.set 3
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 0
          i32.load offset=108
          i32.lt_s
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 3
        i32.const 2
        i32.or
        local.get 3
        local.get 0
        i32.load offset=104
        local.get 8
        i32.const 68
        i32.mul
        i32.add
        i32.load offset=40
        i32.load8_u offset=89
        i32.const 14
        i32.and
        select
        local.set 3
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 0
        i32.load offset=108
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store8 offset=145
    local.get 0
    local.get 9
    local.get 10
    local.get 2
    local.get 11
    i32.const 1
    i32.gt_s
    local.get 7
    i32.const 8
    i32.add
    local.get 4
    local.get 5
    local.get 6
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 21)
    local.get 1
    local.get 0
    i32.load offset=160
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=164
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=168
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 7
    i32.load offset=60
    local.set 0
    local.get 7
    i32.const 0
    i32.store offset=60
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=36
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=40
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      local.tee 1
      i32.store
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12182
  ;; Public source: portable::cmpeq_float(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 702
  (func $fn_12182 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    f32x4.eq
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
  ;; Function 12183
  ;; Public source: (anonymous namespace)::AAHairlineOp::fixedFunctionFlags() const | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  ;; Initial table slot: 8397
  (func $fn_12183 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 116
    i32.add
    call $fn_2188)
  ;; Function 12184
  ;; Public source: (anonymous namespace)::AAHairlineOp::finalize(GrCaps const&, GrAppliedClip const*, GrClampType) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  ;; Initial table slot: 8396
  (func $fn_12184 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 116
    i32.add
    local.get 2
    local.get 3
    local.get 4
    i32.const 1
    local.get 1
    i32.const 128
    i32.add
    i32.const 0
    call $fn_1604)
  ;; Function 12185
  ;; Public source: (anonymous namespace)::AAHairlineOp::onExecute(GrOpFlushState*, SkRect const&) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  ;; Initial table slot: 8395
  (func $fn_12185 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    local.get 1
    i32.const 4
    i32.add
    i32.const 0
    local.get 1
    select
    call $fn_632
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=148
      if  ;; label = @2
        local.get 0
        i32.load offset=160
        local.tee 3
        i32.eqz
        if  ;; label = @3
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
        if  ;; label = @3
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
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 3
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
        end
        local.get 0
        i32.load offset=160
        local.tee 3
        i32.load offset=132
        local.set 4
        local.get 3
        i32.load offset=124
        local.set 5
        block  ;; label = @3
          local.get 1
          i32.load offset=216
          local.tee 3
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.const 0
          local.get 5
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 8)
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.store offset=24
        end
        i32.const 0
        local.get 1
        local.get 0
        i32.load offset=148
        call $fn_704
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      i32.load offset=152
      if  ;; label = @2
        local.get 0
        i32.load offset=164
        local.tee 3
        i32.eqz
        if  ;; label = @3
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
        if  ;; label = @3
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
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 3
            i32.load
            i32.load offset=28
            call_indirect (type 2)
          end
        end
        local.get 0
        i32.load offset=164
        local.tee 3
        i32.load offset=132
        local.set 4
        local.get 3
        i32.load offset=124
        local.set 5
        block  ;; label = @3
          local.get 1
          i32.load offset=216
          local.tee 3
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.const 0
          local.get 5
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 8)
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.store offset=24
        end
        i32.const 0
        local.get 1
        local.get 0
        i32.load offset=152
        call $fn_704
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      i32.load offset=156
      if  ;; label = @2
        i32.const 0
        local.get 0
        i32.load offset=168
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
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
        if  ;; label = @3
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
          if  ;; label = @4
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
        block  ;; label = @3
          local.get 1
          i32.load offset=216
          local.tee 2
          i32.load offset=24
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.const 0
          local.get 4
          local.get 2
          i32.load
          i32.load offset=32
          call_indirect (type 8)
          br_if 0 (;@3;)
          local.get 2
          i32.const 2
          i32.store offset=24
        end
        i32.const 0
        local.get 1
        local.get 0
        i32.load offset=156
        call $fn_704
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
    end)
  ;; Function 12186
  ;; Public source: (anonymous namespace)::AAHairlineOp::onCombineIfPossible(GrOp*, SkArenaAlloc*, GrCaps const&) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: likely
  ;; Initial table slot: 8394
  (func $fn_12186 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    i32.const 2
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 116
        i32.add
        local.get 1
        i32.const 116
        i32.add
        i32.const 0
        call $fn_1603
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=108
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=104
        local.tee 2
        i32.load offset=36
        local.tee 3
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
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
        local.get 1
        i32.load offset=108
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=104
        local.tee 4
        i32.load offset=36
        local.tee 2
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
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
          local.tee 2
          i32.store offset=36
        end
        local.get 2
        local.get 3
        i32.xor
        i32.const 8
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=108
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=104
        local.tee 2
        i32.load offset=36
        local.tee 3
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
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
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=108
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=108
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=104
          local.tee 2
          local.get 1
          i32.load offset=104
          local.tee 3
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.const 36
          call $fn_219
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=144
        local.get 1
        i32.load8_u offset=144
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=140
        local.get 1
        f32.load offset=140
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=128
        local.get 1
        f32.load offset=128
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=132
        local.get 1
        f32.load offset=132
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=136
        local.get 1
        f32.load offset=136
        f32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=121
          i32.const 4
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=104
            local.set 4
            local.get 1
            i32.load offset=108
            local.set 2
            local.get 0
            i32.load offset=108
            local.set 3
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=108
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=108
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=104
          local.tee 7
          local.get 1
          i32.load offset=104
          local.tee 4
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          local.get 4
          i32.const 36
          call $fn_219
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=112
          i32.const 1
          i32.shr_u
          local.get 3
          i32.sub
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=104
            local.set 1
            br 1 (;@3;)
          end
          i32.const 63161283
          local.get 3
          i32.sub
          local.get 2
          i32.lt_s
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=108
            local.set 3
          end
          local.get 5
          i64.const 63161283
          i64.store offset=24
          local.get 5
          i32.const 68
          i32.store offset=16
          local.get 5
          i32.const 8
          i32.add
          local.get 5
          i32.const 16
          i32.add
          local.get 2
          local.get 3
          i32.add
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_220
          local.get 5
          i32.load offset=12
          local.set 6
          local.get 5
          i32.load offset=8
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.load offset=108
            i32.const 68
            i32.mul
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=104
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load8_u offset=112
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load offset=104
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 1
          i32.store offset=104
          local.get 0
          local.get 6
          i32.const 68
          i32.div_u
          i32.const 1
          i32.shl
          i32.const 1
          i32.or
          i32.store offset=112
          local.get 0
          i32.load offset=108
          local.set 3
        end
        local.get 0
        local.get 2
        local.get 3
        i32.add
        i32.store offset=108
        i32.const 0
        local.set 6
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 68
        i32.mul
        i32.add
        local.set 9
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 9
          local.get 3
          i32.const 68
          i32.mul
          local.tee 0
          i32.add
          local.tee 1
          local.get 0
          local.get 4
          i32.add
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
          local.get 1
          i32.const 40
          i32.add
          local.set 7
          local.get 0
          i32.load offset=40
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 7
          local.get 8
          i32.store
          local.get 7
          local.get 0
          i32.load16_u offset=44
          i32.store16 offset=4
          local.get 1
          i32.const -64
          i32.sub
          local.get 0
          i32.const -64
          i32.sub
          i32.load
          i32.store
          local.get 1
          local.get 0
          v128.load offset=48 align=4
          v128.store offset=48 align=4
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      local.get 6
      return
    end
    unreachable)
  ;; Function 12187
  ;; Public source: (anonymous namespace)::AAHairlineOp::visitProxies(std::__2::function<void (GrSurfaceProxy*, skgpu::Mipmapped)> const&) const | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  ;; Initial table slot: 8393
  (func $fn_12187 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=160
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=124
      local.get 1
      call $fn_546
    end
    local.get 0
    i32.load offset=164
    local.tee 3
    if (result i32)  ;; label = @1
      local.get 3
      i32.load offset=124
      local.get 1
      call $fn_546
      i32.const 1
    else
      local.get 2
      i32.const 0
      i32.ne
    end
    local.set 2
    local.get 0
    i32.load offset=168
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.load offset=124
      local.get 1
      call $fn_546
      return
    end
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=116
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_596
    end)
  ;; Function 12188
  ;; Public source: (anonymous namespace)::AAHairlineOp::name() const | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  ;; Initial table slot: 8392
  (func $fn_12188 (type 1) (param i32) (result i32)
    i32.const 46161)
  ;; Function 12189
  ;; Public source: (anonymous namespace)::AAHairlineOp::~AAHairlineOp() | match: likely
  ;; Initial table slot: 8391
  (func $fn_12189 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 116
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=108
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 1
      local.get 2
      i32.const 68
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 40
        i32.add
        call $fn_217
        drop
        local.get 1
        i32.const 68
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=112
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=104
      call $free_if_nonzero_208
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
  ;; Function 12190
  ;; Public source: (anonymous namespace)::AAHairlineOp::~AAHairlineOp() | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  ;; Initial table slot: 8390
  (func $fn_12190 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 116
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=108
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 1
      local.get 2
      i32.const 68
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        i32.const 40
        i32.add
        call $fn_217
        drop
        local.get 1
        i32.const 68
        i32.add
        local.tee 1
        local.get 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=112
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=104
      call $free_if_nonzero_208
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
  ;; Function 12191
  ;; Initial table slot: 8387
  (func $fn_12191 (type 1) (param i32) (result i32)
    i32.const 60340)
  ;; Function 12192
  ;; Public source: portable::cmpeq_n_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 701
  (func $fn_12192 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      f32x4.eq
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
  ;; Function 12193
  ;; Public source: skgpu::ganesh::AAHairLinePathRenderer::onDrawPath(skgpu::ganesh::PathRenderer::DrawPathArgs const&) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: close
  ;; Initial table slot: 8388
  (func $fn_12193 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 0
    global.set 0
    local.get 1
    i32.load
    i32.load offset=16
    local.tee 2
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 48
      i32.add
      local.get 0
      i32.const 56
      i32.add
      i32.const 55126
      call $fn_236
      local.tee 2
      call $fn_352
      local.get 2
      call $fn_209
      drop
    end
    local.get 0
    i32.const 36
    i32.add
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
    i32.load offset=8
    local.set 7
    local.get 1
    i32.load offset=20
    local.set 8
    local.get 1
    i32.load offset=4
    local.set 3
    i32.const 255
    local.set 5
    local.get 1
    i32.load offset=28
    local.tee 4
    i32.const 56
    i32.add
    local.get 1
    i32.load offset=24
    local.tee 2
    local.get 0
    i32.const 52
    i32.add
    call $fn_1837
    local.get 0
    f32.load offset=52
    local.set 9
    if  ;; label = @1
      local.get 9
      f32.const 0x1.fep+7 (;=255;)
      f32.mul
      f64.promote_f32
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 10
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 10
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 10
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 10
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.set 5
    end
    local.get 4
    i32.load16_u offset=68
    local.set 6
    local.get 0
    local.get 2
    i64.load offset=32 align=4
    i64.store offset=88
    local.get 0
    local.get 2
    v128.load offset=16 align=4
    v128.store offset=72 align=8
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=56 align=8
    local.get 0
    i32.const 44
    i32.add
    local.set 2
    local.get 0
    i32.load offset=36
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 4
    i32.store
    local.get 2
    local.get 0
    i32.load16_u offset=40
    i32.store16 offset=4
    local.get 2
    local.set 4
    local.get 0
    local.get 8
    v128.load align=4
    v128.store offset=96 align=8
    local.get 0
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=112 align=8
    local.get 9
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    f32.const 0x0p+0 (;=0;)
    local.get 6
    select
    local.set 9
    block (result i32)  ;; label = @1
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 172
        call $allocate_or_abort_207
        local.get 0
        local.get 8
        v128.load align=4
        v128.store align=8
        i32.const 0
        local.get 0
        i32.const 112
        i32.add
        local.get 5
        i32.const 255
        i32.and
        local.get 0
        i32.const 56
        i32.add
        local.get 2
        local.get 0
        local.get 9
        local.get 7
        call $fn_6194
        br 1 (;@1;)
      end
      i32.const 188
      call $allocate_or_abort_207
      local.tee 2
      i32.const 172
      i32.add
      local.get 3
      call $fn_488
      local.set 3
      local.get 0
      local.get 0
      v128.load offset=96 align=8
      v128.store offset=16 align=8
      local.get 2
      local.get 3
      local.get 0
      i32.const 112
      i32.add
      local.get 5
      i32.const 255
      i32.and
      local.get 0
      i32.const 56
      i32.add
      local.get 4
      local.get 0
      i32.const 16
      i32.add
      local.get 9
      local.get 7
      call $fn_6194
    end
    local.set 2
    local.get 4
    call $fn_217
    drop
    local.get 1
    i32.load offset=16
    local.set 3
    local.get 1
    i32.load offset=12
    local.get 0
    i32.const 0
    i32.store offset=72
    local.get 3
    local.get 2
    local.get 0
    i32.const 56
    i32.add
    local.tee 2
    call $fn_454
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=72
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
    i32.const 36
    i32.add
    call $fn_217
    drop
    local.get 0
    i32.const 128
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 12194
  ;; Public source: skgpu::ganesh::AAHairLinePathRenderer::onCanDrawPath(skgpu::ganesh::PathRenderer::CanDrawPathArgs const&) const | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  ;; Initial table slot: 8389
  (func $fn_12194 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load offset=28
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      i32.const 56
      i32.add
      local.get 1
      i32.load offset=12
      i32.const 0
      call $fn_1837
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.tee 2
      i32.load offset=72
      br_if 0 (;@1;)
      local.get 2
      call $fn_3356
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 2
        return
      end
      local.get 1
      i32.load
      i32.load offset=12
      i32.load8_u offset=11
      i32.const 1
      i32.shl
      i32.const 2
      i32.and
      local.set 0
    end
    local.get 0)
  ;; Function 12195
  ;; Initial table slot: 8375
  (func $fn_12195 (type 1) (param i32) (result i32)
    i32.const 66657)
  ;; Function 12196
  ;; Public source: GrQuadEffect::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/effects/GrBezierEffect.cpp | match: exact
  ;; Initial table slot: 8382
  (func $fn_12196 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 0
    i32.const 140
    i32.add
    local.get 3
    i32.const 60
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767
    local.get 1
    local.get 2
    local.get 0
    i32.const 144
    i32.add
    local.get 3
    i32.const 100
    i32.add
    local.get 0
    i32.const 68
    i32.add
    call $fn_767
    local.get 3
    i32.const 44
    i32.add
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        f32.load offset=56
        local.get 0
        f32.load offset=124
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        f32.load
        local.get 0
        f32.load offset=112
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=48
        local.get 0
        f32.load offset=116
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=52
        local.get 0
        f32.load offset=120
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=132
      i32.const 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
      local.get 0
      local.get 2
      v128.load align=4
      v128.store offset=112 align=4
    end
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=141
      local.tee 2
      i32.const 255
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load8_u offset=128
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=136
      local.get 2
      f32.convert_i32_u
      f32.const 0x1.010102p-8 (;=0.00392157;)
      f32.mul
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 34)
      local.get 0
      local.get 3
      i32.load8_u offset=141
      i32.store8 offset=128
    end)
  ;; Function 12197
  ;; Initial table slot: 8370
  (func $fn_12197 (type 1) (param i32) (result i32)
    i32.const 68876)
  ;; Function 12198
  ;; Public source: GrConicEffect::Impl::setData(GrGLSLProgramDataManager const&, GrShaderCaps const&, GrGeometryProcessor const&) | src/gpu/ganesh/effects/GrBezierEffect.cpp | match: exact
  ;; Initial table slot: 8379
  (func $fn_12198 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 0
    i32.const 140
    i32.add
    local.get 3
    i32.const 60
    i32.add
    local.get 0
    i32.const 24
    i32.add
    call $fn_767
    local.get 1
    local.get 2
    local.get 0
    i32.const 144
    i32.add
    local.get 3
    i32.const 100
    i32.add
    local.get 0
    i32.const 68
    i32.add
    call $fn_767
    local.get 3
    i32.const 44
    i32.add
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        f32.load offset=124
        local.get 3
        f32.load offset=56
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=112
        local.get 2
        f32.load
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=116
        local.get 3
        f32.load offset=48
        f32.ne
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=120
        local.get 3
        f32.load offset=52
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=132
      i32.const 1
      local.get 2
      local.get 1
      i32.load
      i32.load offset=68
      call_indirect (type 6)
      local.get 0
      local.get 2
      v128.load align=4
      v128.store offset=112 align=4
    end
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=141
      local.tee 2
      i32.const 255
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load8_u offset=128
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=136
      local.get 2
      f32.convert_i32_u
      f32.const 0x1.010102p-8 (;=0.00392157;)
      f32.mul
      local.get 1
      i32.load
      i32.load offset=16
      call_indirect (type 34)
      local.get 0
      local.get 3
      i32.load8_u offset=141
      i32.store8 offset=128
    end)
  ;; Function 12199
  ;; Initial table slot: 8377
  (func $fn_12199 (type 3) (param i32 i32) (result i32)
    i32.const 148
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.const 136
    memory.fill
    local.get 0
    i32.const 0
    i32.store8 offset=108
    local.get 0
    i32.const 1847120
    i32.store
    local.get 0
    i32.const 1065353216
    i32.store offset=20
    local.get 0
    i64.const -1
    i64.store offset=132 align=4
    local.get 0
    i32.const 255
    i32.store8 offset=128
    local.get 0
    i64.const -1
    i64.store offset=140 align=4
    local.get 0
    i32.const 872700
    v128.load align=4
    v128.store offset=112 align=4
    local.get 0)
