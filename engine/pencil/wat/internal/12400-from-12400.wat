  ;; Function 12400
  ;; Public source: skgpu::ganesh::Device::drawMesh(SkMesh const&, sk_sp<SkBlender>, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: likely
  ;; Initial table slot: 8143
  (func $fn_12400 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 5
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 5
      i32.const 48
      i32.add
      local.get 4
      i32.const 16
      i32.add
      i32.const 55359
      call $fn_236
      local.tee 5
      call $fn_352
      local.get 5
      call $fn_209
      drop
    end
    block  ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.store8 offset=28
      local.get 4
      i32.const 0
      i32.store offset=24
      local.get 4
      i64.const 0
      i64.store offset=16 align=4
      local.get 4
      i32.const 872108
      v128.load align=4
      v128.store offset=32 align=4
      local.get 0
      i32.const 236
      i32.add
      local.set 8
      local.get 0
      i32.load offset=296
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          i32.load offset=76
          if  ;; label = @4
            local.get 5
            local.get 3
            local.get 8
            local.get 2
            i32.load
            local.get 4
            i32.const 16
            i32.add
            call $fn_3717
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 5
          local.get 3
          local.get 8
          local.get 4
          i32.const 16
          i32.add
          call $fn_740
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=24
        local.set 6
        local.get 1
        i32.load offset=28
        local.set 7
        local.get 0
        i32.load offset=296
        local.set 2
        local.get 4
        i32.const 1
        i32.store offset=68
        local.get 4
        local.get 2
        i32.const 52
        i32.add
        i32.store offset=64
        local.get 4
        local.get 2
        i32.const 20
        i32.add
        i32.store offset=60
        local.get 4
        local.get 2
        i32.store offset=56
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 5
                i32.const 0
                local.set 3
                br 1 (;@5;)
              end
              local.get 4
              i32.const 48
              i32.add
              local.get 6
              local.get 4
              i32.const 56
              i32.add
              call $fn_3724
              i32.const 0
              local.set 3
              i32.const 0
              local.set 5
              local.get 4
              i32.load8_u offset=48
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 4
              i64.const 1073741823
              i64.store offset=88
              local.get 4
              i32.const 4
              i32.store offset=80
              i32.const 1
              local.set 3
              local.get 4
              i32.const 72
              i32.add
              local.get 4
              i32.const 80
              i32.add
              i32.const 1
              f64.const 0x1.8p+0 (;=1.5;)
              call $fn_220
              local.get 4
              i32.load offset=52
              local.set 2
              local.get 4
              i32.const 0
              i32.store offset=52
              local.get 4
              i32.load offset=72
              local.get 2
              i32.store
              local.get 4
              i64.load offset=72
              local.set 13
              i32.const 0
              call $free_if_nonzero_208
              local.get 4
              i32.load offset=52
              local.set 2
              local.get 4
              i32.const 0
              i32.store offset=52
              local.get 13
              i32.wrap_i64
              local.set 5
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 2
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 7
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 6
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.set 10
                local.get 13
                i64.const 33
                i64.shr_u
                i32.wrap_i64
                i32.const 1
                i32.or
                local.set 7
                local.get 6
                i32.const 4
                i32.add
                local.set 6
                loop  ;; label = @7
                  local.get 4
                  i32.const 48
                  i32.add
                  local.get 6
                  local.get 4
                  i32.const 56
                  i32.add
                  call $fn_3724
                  local.get 4
                  i32.load8_u offset=48
                  i32.const 1
                  i32.ne
                  br_if 3 (;@4;)
                  block (result i32)  ;; label = @8
                    local.get 3
                    local.get 7
                    i32.const 1
                    i32.shr_u
                    i32.lt_u
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=52
                      local.set 2
                      local.get 4
                      i32.const 0
                      i32.store offset=52
                      local.get 5
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 2
                      i32.store
                      local.get 3
                      i32.const 1
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 1073741823
                    i32.ge_u
                    if  ;; label = @9
                      call $fn_230
                    end
                    local.get 4
                    i64.const 1073741823
                    i64.store offset=88
                    local.get 4
                    i32.const 4
                    i32.store offset=80
                    local.get 4
                    i32.const 72
                    i32.add
                    local.get 4
                    i32.const 80
                    i32.add
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 9
                    f64.const 0x1.8p+0 (;=1.5;)
                    call $fn_220
                    local.get 4
                    i32.load offset=52
                    local.set 2
                    local.get 4
                    i32.const 0
                    i32.store offset=52
                    local.get 3
                    i32.const 2
                    i32.shl
                    local.tee 3
                    local.get 4
                    i32.load offset=72
                    i32.add
                    local.get 2
                    i32.store
                    local.get 4
                    i64.load offset=72
                    local.tee 13
                    i32.wrap_i64
                    local.set 2
                    local.get 3
                    if  ;; label = @9
                      local.get 2
                      local.get 5
                      local.get 3
                      memory.copy
                    end
                    local.get 5
                    call $free_if_nonzero_208
                    local.get 13
                    i64.const 33
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 1
                    i32.or
                    local.set 7
                    local.get 2
                    local.set 5
                    local.get 9
                  end
                  local.set 3
                  local.get 4
                  i32.load offset=52
                  local.set 2
                  local.get 4
                  i32.const 0
                  i32.store offset=52
                  local.get 2
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 6
                  i32.const 4
                  i32.add
                  local.tee 6
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=296
              local.set 2
            end
            local.get 4
            local.get 5
            i32.store offset=4
            local.get 4
            local.get 3
            i32.store offset=8
            local.get 4
            local.get 3
            i32.const 1
            i32.shl
            i32.const 1
            i32.or
            i32.store offset=12
            local.get 0
            i32.const 304
            i32.add
            local.set 10
            local.get 4
            i32.const 16
            i32.add
            local.set 5
            global.get 0
            i32.const -64
            i32.add
            local.tee 0
            global.set 0
            block  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 3
              local.get 3
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=4
              i32.load offset=16
              local.tee 3
              i32.load8_u offset=64
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 48
                i32.add
                local.get 0
                i32.const 8
                i32.add
                i32.const 55330
                call $fn_236
                local.tee 3
                call $fn_352
                local.get 3
                call $fn_209
                drop
              end
              local.get 0
              i32.const 52
              i32.add
              local.get 1
              i32.load
              local.tee 3
              i32.load offset=80
              local.get 3
              i32.load offset=84
              local.get 2
              i32.load offset=20
              local.get 2
              i32.load offset=32
              call $fn_2206
              i32.const 2
              local.set 6
              local.get 2
              i32.load8_u offset=68
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.tee 3
                if (result i32)  ;; label = @7
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=20
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                local.set 3
                i32.const 2
                i32.const 2
                i32.const 0
                local.get 2
                i32.load8_u offset=68
                i32.const 1
                i32.and
                select
                local.get 3
                i32.load8_s offset=4
                i32.const 1
                i32.gt_s
                select
                local.set 6
              end
              local.get 2
              i32.load offset=4
              drop
              block  ;; label = @6
                local.get 4
                i32.load8_u offset=12
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 4
                  i32.load offset=8
                  local.set 3
                  local.get 0
                  local.get 4
                  i32.load offset=4
                  i32.store offset=40
                  local.get 0
                  local.get 3
                  i32.const 1
                  i32.shl
                  i32.const 1
                  i32.or
                  i32.store offset=48
                  local.get 4
                  i32.const 1
                  i32.store offset=12
                  local.get 4
                  i32.const 0
                  i32.store offset=4
                  br 1 (;@6;)
                end
                local.get 4
                i32.load offset=8
                local.set 3
                local.get 0
                i64.const 1073741823
                i64.store offset=16
                local.get 0
                i32.const 4
                i32.store offset=8
                local.get 0
                i32.const 56
                i32.add
                local.get 0
                i32.const 8
                i32.add
                local.get 3
                f64.const 0x1p+0 (;=1;)
                call $fn_220
                local.get 0
                local.get 0
                i32.load offset=56
                local.tee 9
                i32.store offset=40
                local.get 0
                local.get 0
                i32.load offset=60
                i32.const 1
                i32.shr_u
                i32.const 1
                i32.or
                i32.store offset=48
                local.get 4
                i32.load offset=8
                local.tee 3
                i32.const 2
                i32.shl
                local.tee 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                if  ;; label = @7
                  local.get 9
                  local.get 4
                  i32.load offset=4
                  local.get 7
                  memory.copy
                end
                local.get 4
                i32.load offset=8
                local.set 3
              end
              local.get 0
              local.get 3
              i32.store offset=44
              local.get 4
              i32.const 0
              i32.store offset=8
              local.get 0
              local.get 0
              i32.load offset=52
              i32.store offset=36
              local.get 0
              i32.const 0
              i32.store offset=52
              global.get 0
              i32.const -64
              i32.add
              local.tee 3
              global.set 0
              local.get 3
              local.get 5
              v128.load offset=16 align=4
              v128.store offset=8 align=8
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=12
                i32.const 1
                i32.eq
                if  ;; label = @7
                  i32.const 200
                  call $allocate_or_abort_207
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=48
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=44
                      local.set 5
                      local.get 3
                      local.get 0
                      i32.load offset=40
                      i32.store offset=28
                      local.get 3
                      local.get 5
                      i32.const 1
                      i32.shl
                      i32.const 1
                      i32.or
                      i32.store offset=36
                      local.get 0
                      i32.const 1
                      i32.store offset=48
                      local.get 0
                      i32.const 0
                      i32.store offset=40
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=44
                    local.set 5
                    local.get 3
                    i64.const 1073741823
                    i64.store offset=56
                    local.get 3
                    i32.const 4
                    i32.store offset=48
                    local.get 3
                    i32.const 40
                    i32.add
                    local.get 3
                    i32.const 48
                    i32.add
                    local.get 5
                    f64.const 0x1p+0 (;=1;)
                    call $fn_220
                    local.get 3
                    local.get 3
                    i32.load offset=40
                    local.tee 11
                    i32.store offset=28
                    local.get 3
                    local.get 3
                    i32.load offset=44
                    i32.const 1
                    i32.shr_u
                    i32.const 1
                    i32.or
                    i32.store offset=36
                    local.get 0
                    i32.load offset=44
                    local.tee 5
                    i32.const 2
                    i32.shl
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    if  ;; label = @9
                      local.get 11
                      local.get 0
                      i32.load offset=40
                      local.get 7
                      memory.copy
                    end
                    local.get 0
                    i32.load offset=44
                    local.set 5
                  end
                  local.get 3
                  local.get 5
                  i32.store offset=32
                  local.get 0
                  i32.const 0
                  i32.store offset=44
                  local.get 0
                  i32.load offset=36
                  local.set 5
                  local.get 0
                  i32.const 0
                  i32.store offset=36
                  local.get 3
                  local.get 5
                  i32.store offset=48
                  i32.const 0
                  local.get 3
                  i32.const 8
                  i32.add
                  local.get 1
                  local.get 3
                  i32.const 28
                  i32.add
                  local.get 6
                  local.get 3
                  i32.const 48
                  i32.add
                  local.get 8
                  call $fn_6337
                  local.set 8
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=48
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
                  local.get 3
                  i32.load offset=32
                  local.tee 1
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=28
                    local.tee 5
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 6
                    loop  ;; label = @9
                      local.get 5
                      i32.load
                      local.set 1
                      local.get 5
                      i32.const 0
                      i32.store
                      local.get 1
                      if  ;; label = @10
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 5
                      i32.const 4
                      i32.add
                      local.tee 5
                      local.get 6
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.load8_u offset=36
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 3
                  i32.load offset=28
                  call $free_if_nonzero_208
                  br 1 (;@6;)
                end
                i32.const 216
                call $allocate_or_abort_207
                local.tee 9
                i32.const 200
                i32.add
                local.get 5
                call $fn_488
                local.set 11
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=48
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=44
                    local.set 5
                    local.get 3
                    local.get 0
                    i32.load offset=40
                    i32.store offset=28
                    local.get 3
                    local.get 5
                    i32.const 1
                    i32.shl
                    i32.const 1
                    i32.or
                    i32.store offset=36
                    local.get 0
                    i32.const 1
                    i32.store offset=48
                    local.get 0
                    i32.const 0
                    i32.store offset=40
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load offset=44
                  local.set 5
                  local.get 3
                  i64.const 1073741823
                  i64.store offset=56
                  local.get 3
                  i32.const 4
                  i32.store offset=48
                  local.get 3
                  i32.const 40
                  i32.add
                  local.get 3
                  i32.const 48
                  i32.add
                  local.get 5
                  f64.const 0x1p+0 (;=1;)
                  call $fn_220
                  local.get 3
                  local.get 3
                  i32.load offset=40
                  local.tee 12
                  i32.store offset=28
                  local.get 3
                  local.get 3
                  i32.load offset=44
                  i32.const 1
                  i32.shr_u
                  i32.const 1
                  i32.or
                  i32.store offset=36
                  local.get 0
                  i32.load offset=44
                  local.tee 5
                  i32.const 2
                  i32.shl
                  local.tee 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  if  ;; label = @8
                    local.get 12
                    local.get 0
                    i32.load offset=40
                    local.get 7
                    memory.copy
                  end
                  local.get 0
                  i32.load offset=44
                  local.set 5
                end
                local.get 3
                local.get 5
                i32.store offset=32
                local.get 0
                i32.const 0
                i32.store offset=44
                local.get 0
                i32.load offset=36
                local.set 5
                local.get 0
                i32.const 0
                i32.store offset=36
                local.get 3
                local.get 5
                i32.store offset=48
                local.get 9
                local.get 11
                local.get 3
                i32.const 8
                i32.add
                local.get 1
                local.get 3
                i32.const 28
                i32.add
                local.get 6
                local.get 3
                i32.const 48
                i32.add
                local.get 8
                call $fn_6337
                local.set 8
                block  ;; label = @7
                  local.get 3
                  i32.load offset=48
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 3
                i32.load offset=32
                local.tee 1
                if  ;; label = @7
                  local.get 3
                  i32.load offset=28
                  local.tee 5
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 6
                  loop  ;; label = @8
                    local.get 5
                    i32.load
                    local.set 1
                    local.get 5
                    i32.const 0
                    i32.store
                    local.get 1
                    if  ;; label = @9
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 5
                    i32.const 4
                    i32.add
                    local.tee 5
                    local.get 6
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.load8_u offset=36
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=28
                call $free_if_nonzero_208
              end
              local.get 3
              i32.const -64
              i32.sub
              global.set 0
              block  ;; label = @6
                local.get 0
                i32.load offset=36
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
              local.get 0
              i32.load offset=44
              local.tee 3
              if  ;; label = @6
                local.get 0
                i32.load offset=40
                local.tee 1
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.set 5
                loop  ;; label = @7
                  local.get 1
                  i32.load
                  local.set 3
                  local.get 1
                  i32.const 0
                  i32.store
                  local.get 3
                  if  ;; label = @8
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 1
                  local.get 5
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load8_u offset=48
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 0
                i32.load offset=40
                call $free_if_nonzero_208
              end
              local.get 0
              i32.const 0
              i32.store offset=24
              local.get 2
              local.get 10
              local.get 8
              local.get 0
              i32.const 8
              i32.add
              call $fn_454
              local.get 0
              i32.load offset=52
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
            i32.const -64
            i32.sub
            global.set 0
            local.get 4
            i32.load offset=8
            local.tee 0
            if  ;; label = @5
              local.get 4
              i32.load offset=4
              local.tee 3
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.set 1
              loop  ;; label = @6
                local.get 3
                i32.load
                local.set 0
                local.get 3
                i32.const 0
                i32.store
                local.get 0
                if  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                i32.const 4
                i32.add
                local.tee 3
                local.get 1
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            i32.const 0
            local.set 5
            local.get 4
            i32.load8_u offset=12
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=4
            call $free_if_nonzero_208
            br 1 (;@3;)
          end
          local.get 4
          i32.load offset=52
          local.set 0
          local.get 4
          i32.const 0
          i32.store offset=52
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.set 1
          local.get 5
          local.set 3
          loop  ;; label = @4
            local.get 3
            i32.load
            local.set 0
            local.get 3
            i32.const 0
            i32.store
            local.get 0
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 1
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 5
        call $free_if_nonzero_208
      end
      local.get 4
      i32.load offset=24
      local.set 0
      local.get 4
      i32.const 0
      i32.store offset=24
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 4
      i32.load offset=20
      local.set 0
      local.get 4
      i32.const 0
      i32.store offset=20
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12401
  ;; Initial table slot: 8142
  (func $fn_12401 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 6
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 6
      i32.const 48
      i32.add
      local.get 5
      i32.const 16
      i32.add
      i32.const 36795
      call $fn_236
      local.tee 6
      call $fn_352
      local.get 6
      call $fn_209
      drop
    end
    local.get 5
    i32.const 1
    i32.store8 offset=28
    local.get 5
    i32.const 0
    i32.store offset=24
    local.get 5
    i64.const 0
    i64.store offset=16 align=4
    local.get 5
    i32.const 872108
    v128.load align=4
    v128.store offset=32 align=4
    local.get 0
    i32.const 236
    i32.add
    local.set 6
    local.get 0
    i32.load offset=296
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        if  ;; label = @3
          local.get 7
          local.get 3
          local.get 6
          local.get 2
          i32.load
          local.get 5
          i32.const 16
          i32.add
          call $fn_3717
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 7
        local.get 3
        local.get 6
        local.get 5
        i32.const 16
        i32.add
        call $fn_740
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=296
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
      local.get 5
      local.get 1
      i32.store offset=12
      local.get 0
      i32.const 304
      i32.add
      local.get 5
      i32.const 16
      i32.add
      local.get 6
      local.get 5
      i32.const 12
      i32.add
      i32.const 0
      local.get 4
      call $fn_6311
      local.get 5
      i32.load offset=12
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
    i32.load offset=24
    local.set 0
    local.get 5
    i32.const 0
    i32.store offset=24
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 5
    i32.load offset=20
    local.set 0
    local.get 5
    i32.const 0
    i32.store offset=20
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12402
  ;; Initial table slot: 8141
  (func $fn_12402 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    i32.const 88
    call $allocate_or_abort_207
    local.get 2
    local.get 3
    call $fn_5834
    local.set 6
    local.get 0
    i32.load offset=280
    local.set 9
    local.get 0
    i32.load offset=296
    local.tee 2
    i32.load offset=8
    local.tee 8
    if  ;; label = @1
      local.get 8
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 7
    local.get 8
    i32.store offset=16
    local.get 7
    local.get 2
    i32.load16_u offset=16
    i32.store16 offset=24
    local.get 7
    local.get 2
    i32.load offset=12
    i32.store offset=20
    local.get 7
    i32.load offset=16
    local.tee 2
    if (result i32)  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=20
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.set 8
    block  ;; label = @1
      local.get 7
      i32.load offset=16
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 7
    i32.const 32
    i32.add
    local.get 9
    local.get 1
    i32.const 0
    local.get 8
    call $fn_935
    block  ;; label = @1
      local.get 7
      i32.load offset=32
      if  ;; label = @2
        local.get 7
        i32.load offset=44
        local.set 2
        local.get 1
        i32.load offset=16
        local.set 8
        local.get 1
        i32.load offset=8
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 7
        i32.const 12
        i32.add
        local.tee 9
        local.get 1
        i32.store
        local.get 7
        i32.const 16
        i32.add
        local.get 2
        local.get 8
        local.get 9
        call $fn_765
        local.set 2
        block  ;; label = @3
          local.get 7
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $free
        end
        local.get 7
        local.get 7
        i32.load16_u offset=40
        i32.store16 offset=8
        local.get 7
        i64.load offset=32 align=4
        local.set 17
        local.get 7
        i32.const 0
        i32.store offset=32
        local.get 7
        local.get 17
        i64.store align=4
        local.get 6
        local.set 1
        global.get 0
        i32.const 112
        i32.sub
        local.tee 6
        global.set 0
        local.get 0
        i32.load offset=280
        i32.load offset=16
        local.tee 8
        i32.load8_u offset=64
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 8
          i32.const 48
          i32.add
          local.get 6
          i32.const 52
          i32.add
          i32.const 63241
          call $fn_236
          local.tee 8
          call $fn_352
          local.get 8
          call $fn_209
          drop
        end
        local.get 6
        local.get 5
        i32.store offset=108
        local.get 6
        i32.const 0
        i32.store8 offset=104
        local.get 6
        i32.const 0
        i32.store8 offset=52
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=8
                    br_table 0 (;@8;) 1 (;@7;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 1 (;@7;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 1 (;@7;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 1 (;@7;) 1 (;@7;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 2 (;@6;)
                  end
                  local.get 5
                  i32.const 24
                  i32.add
                  call $fn_853
                  i32.const 16777215
                  i32.and
                  i32.const 16777215
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load8_u offset=104
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    local.get 6
                    i32.const 52
                    i32.add
                    local.get 6
                    i32.load offset=108
                    call $fn_286
                    i32.store offset=108
                    local.get 6
                    i32.const 1
                    i32.store8 offset=104
                  end
                  local.get 6
                  i32.const 52
                  i32.add
                  local.get 5
                  f32.load offset=36
                  f32.const 0x1.fep+7 (;=255;)
                  f32.mul
                  f64.promote_f32
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  f32.demote_f64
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
                  i32.const 24
                  i32.shl
                  i32.const 16777215
                  i32.or
                  call $via_paint_set_color_int_625
                end
                local.get 6
                i32.const 1
                i32.store8 offset=32
                local.get 6
                i32.const 0
                i32.store offset=28
                local.get 6
                i64.const 0
                i64.store offset=20 align=4
                local.get 6
                i32.const 872108
                v128.load align=4
                v128.store offset=36 align=4
                local.get 0
                i32.load offset=296
                local.get 6
                i32.load offset=108
                local.get 0
                i32.const 236
                i32.add
                local.tee 10
                i32.const 0
                local.get 6
                i32.const 20
                i32.add
                call $fn_3718
                i32.eqz
                br_if 3 (;@3;)
                local.get 2
                i32.load offset=8
                br_table 2 (;@4;) 1 (;@5;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 1 (;@5;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 0 (;@6;)
              end
              unreachable
            end
            local.get 7
            call $fn_2218
          end
          local.get 6
          i32.const 16
          i32.add
          local.get 2
          local.get 0
          i32.load offset=296
          i32.const 20
          i32.add
          call $fn_1856
          local.get 0
          i32.load offset=296
          local.set 8
          local.get 7
          i32.load
          local.set 5
          local.get 7
          i32.const 0
          i32.store
          local.get 6
          local.get 5
          i32.store offset=4
          local.get 6
          local.get 7
          i32.load16_u offset=8
          i32.store16 offset=12
          local.get 6
          local.get 7
          i32.load offset=4
          i32.store offset=8
          local.get 2
          i32.load offset=12
          local.set 11
          local.get 6
          i32.load offset=16
          local.set 5
          local.get 6
          i32.const 0
          i32.store offset=16
          local.get 6
          local.get 5
          i32.store
          local.get 0
          i32.const 304
          i32.add
          local.set 14
          local.get 6
          i32.const 20
          i32.add
          local.set 9
          global.get 0
          i32.const 48
          i32.sub
          local.tee 5
          global.set 0
          block  ;; label = @4
            local.get 8
            i32.load offset=4
            local.tee 0
            local.get 0
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.load offset=4
              i32.load offset=16
              local.tee 0
              i32.load8_u offset=64
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 48
                i32.add
                local.get 5
                i32.const 8
                i32.add
                i32.const 63280
                call $fn_236
                local.tee 0
                call $fn_352
                local.get 0
                call $fn_209
                drop
                local.get 8
                i32.load offset=4
                drop
              end
              local.get 6
              i32.load offset=4
              local.set 0
              local.get 6
              i32.const 0
              i32.store offset=4
              local.get 5
              local.get 0
              i32.store offset=36
              local.get 5
              local.get 6
              i32.load16_u offset=12
              i32.store16 offset=44
              local.get 5
              local.get 6
              i32.load offset=8
              i32.store offset=40
              local.get 6
              i32.load
              local.set 0
              local.get 6
              i32.const 0
              i32.store
              local.get 5
              local.get 0
              i32.store offset=32
              global.get 0
              i32.const 48
              i32.sub
              local.tee 0
              global.set 0
              local.get 5
              i32.load offset=36
              local.set 12
              local.get 5
              i32.const 0
              i32.store offset=36
              local.get 0
              local.get 5
              i32.load16_u offset=44
              i32.store16 offset=12
              local.get 0
              local.get 5
              i32.load offset=40
              i32.store offset=8
              local.get 5
              i32.load offset=32
              local.set 13
              local.get 5
              i32.const 0
              i32.store offset=32
              local.get 0
              local.get 9
              v128.load offset=16 align=4
              v128.store offset=16 align=8
              block  ;; label = @6
                local.get 9
                i32.load8_u offset=12
                i32.const 1
                i32.eq
                if  ;; label = @7
                  i32.const 168
                  call $allocate_or_abort_207
                  local.get 0
                  local.get 0
                  i32.load16_u offset=12
                  i32.store16 offset=44
                  local.get 0
                  local.get 12
                  i32.store offset=36
                  local.get 0
                  local.get 13
                  i32.store offset=32
                  local.get 0
                  local.get 0
                  i32.load offset=8
                  i32.store offset=40
                  i32.const 0
                  local.get 0
                  i32.const 16
                  i32.add
                  local.get 10
                  local.get 0
                  i32.const 36
                  i32.add
                  local.get 11
                  local.get 0
                  i32.const 32
                  i32.add
                  local.get 4
                  local.get 1
                  local.get 3
                  call $fn_6322
                  local.set 3
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=32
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
                  local.get 0
                  i32.load offset=36
                  local.tee 1
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                  br 1 (;@6;)
                end
                i32.const 184
                call $allocate_or_abort_207
                local.tee 15
                i32.const 168
                i32.add
                local.get 9
                call $fn_488
                local.set 9
                local.get 0
                local.get 0
                i32.load16_u offset=12
                i32.store16 offset=44
                local.get 0
                local.get 12
                i32.store offset=36
                local.get 0
                local.get 13
                i32.store offset=32
                local.get 0
                local.get 0
                i32.load offset=8
                i32.store offset=40
                local.get 15
                local.get 9
                local.get 0
                i32.const 16
                i32.add
                local.get 10
                local.get 0
                i32.const 36
                i32.add
                local.get 11
                local.get 0
                i32.const 32
                i32.add
                local.get 4
                local.get 1
                local.get 3
                call $fn_6322
                local.set 3
                block  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 0
                i32.load offset=36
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
              i32.const 48
              i32.add
              global.set 0
              block  ;; label = @6
                local.get 5
                i32.load offset=32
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
              block  ;; label = @6
                local.get 5
                i32.load offset=36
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
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 5
              i32.const 0
              i32.store offset=24
              local.get 8
              local.get 14
              local.get 3
              local.get 5
              i32.const 8
              i32.add
              call $fn_454
              br 1 (;@4;)
            end
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            call $fn_2759
            call $free
          end
          local.get 5
          i32.const 48
          i32.add
          global.set 0
          block  ;; label = @4
            local.get 6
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
          block  ;; label = @4
            local.get 6
            i32.load offset=4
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
            i32.load offset=4
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 6
            i32.load offset=16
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
          i32.const 0
          local.set 1
        end
        local.get 6
        i32.load offset=28
        local.set 0
        local.get 6
        i32.const 0
        i32.store offset=28
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 6
        i32.load offset=24
        local.set 0
        local.get 6
        i32.const 0
        i32.store offset=24
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 6
        i32.load8_u offset=104
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.const 52
          i32.add
          call $fn_249
          drop
        end
        local.get 1
        if  ;; label = @3
          local.get 1
          call $fn_2759
          call $free
        end
        local.get 6
        i32.const 112
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 7
          i32.load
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
        call $fn_251
        local.get 7
        i32.load offset=32
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 6
      call $fn_2759
      call $free
    end
    local.get 7
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 12403
  ;; Initial table slot: 8140
  (func $fn_12403 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    local.get 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.tee 9
    if (result i32)  ;; label = @1
      local.get 6
      i32.load offset=48
      i32.const 1
      i32.and
      local.get 0
      i32.load offset=296
      i32.load offset=52
      i32.const 2
      i32.and
      i32.or
      local.set 8
      i32.const 0
      local.set 0
      local.get 9
      local.get 9
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 11
      if  ;; label = @2
        local.get 11
        i32.load offset=64
        i32.load offset=72
        local.set 0
      end
      i32.const 15
      i32.const 0
      local.get 8
      select
      local.get 9
      i32.load offset=8
      i32.load offset=120
      i32.load offset=52
      local.set 11
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 10
          local.get 3
          v128.load align=4
          v128.store offset=8 align=8
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=20
        local.set 3
        local.get 2
        i32.load offset=24
        local.set 12
        local.get 10
        i64.const 0
        i64.store offset=8
        local.get 10
        local.get 12
        f32.convert_i32_s
        f32.store offset=20
        local.get 10
        local.get 3
        f32.convert_i32_s
        f32.store offset=16
      end
      local.get 10
      i32.const 8
      i32.add
      local.set 12
      local.set 3
      local.get 9
      i32.load offset=8
      local.tee 8
      i32.load8_u offset=103
      local.set 13
      local.get 8
      i32.load offset=120
      i32.load offset=12
      i32.load8_u offset=78
      i32.const -1
      i32.xor
      i32.const 1
      i32.and
      local.set 20
      global.get 0
      i32.const 336
      i32.sub
      local.tee 8
      global.set 0
      local.get 8
      local.get 2
      i32.store offset=284
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        if  ;; label = @3
          local.get 10
          i32.const 0
          i32.store offset=28
          local.get 10
          i32.const 1
          i32.store8 offset=24
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=264 align=8
          local.get 8
          i64.const 69784829952
          i64.store offset=240
          local.get 8
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=224
          local.get 8
          v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
          v128.store offset=208
          local.get 8
          local.get 2
          i64.load offset=20 align=4
          i64.store offset=288 align=4
          local.get 8
          i32.const 288
          i32.add
          local.get 12
          local.get 4
          i32.const 0
          local.get 8
          i32.const 264
          i32.add
          local.get 8
          i32.const 248
          i32.add
          local.get 8
          i32.const 208
          i32.add
          call $fn_6222
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 10
            i32.const 0
            i32.store offset=28
            local.get 10
            i32.const 1
            i32.store8 offset=24
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=20
            local.tee 4
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=24
            local.tee 9
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            local.get 9
            i32.or
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            f32.load offset=272
            local.tee 23
            local.get 4
            f32.convert_i32_u
            f32.ge
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            f32.load offset=264
            local.tee 24
            f32.const 0x0p+0 (;=0;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 23
            local.get 24
            f32.gt
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            f32.load offset=268
            local.tee 23
            local.get 8
            f32.load offset=276
            local.tee 24
            f32.lt
            i32.eqz
            br_if 0 (;@4;)
            local.get 23
            f32.const 0x0p+0 (;=0;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1
            local.get 7
            local.get 24
            local.get 9
            f32.convert_i32_u
            f32.ge
            select
            local.set 7
          end
          local.get 1
          i32.load offset=2596
          i32.load offset=4
          local.set 4
          local.get 5
          i32.load8_u offset=4
          local.set 9
          local.get 5
          i32.load
          local.set 12
          local.get 8
          local.get 5
          i32.load8_u offset=7
          i32.store8 offset=206
          local.get 8
          local.get 5
          i32.load16_u offset=5 align=1
          i32.store16 offset=204
          local.get 4
          i32.const 236
          i32.add
          local.set 14
          local.get 5
          i32.load offset=16
          local.set 16
          local.get 5
          f32.load offset=12
          local.set 23
          local.get 5
          f32.load offset=8
          local.set 24
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load offset=20
                local.tee 17
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i64.const 69784829952
                i64.store offset=320
                local.get 8
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=304
                local.get 8
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=288
                local.get 8
                i32.const 288
                i32.add
                local.tee 5
                local.get 14
                local.get 8
                i32.const 208
                i32.add
                call $fn_406
                local.get 5
                call $via_picture_recorder_finish_2573
                f32.const 0x1.6a09e6p-1 (;=0.707107;)
                f32.const 0x1p+0 (;=1;)
                local.get 13
                select
                f32.ge
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.const 188
                i32.add
                local.get 4
                local.get 4
                i32.load
                i32.load offset=16
                call_indirect (type 2)
                f32.const 0x0p+0 (;=0;)
                local.set 23
                i32.const 0
                local.set 17
                f32.const 0x0p+0 (;=0;)
                local.set 24
                i32.const 0
                local.set 12
                br 1 (;@5;)
              end
              local.get 8
              i32.const 188
              i32.add
              local.get 4
              local.get 4
              i32.load
              i32.load offset=16
              call_indirect (type 2)
              i32.const 1
              local.set 13
              local.get 9
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              i32.const -4
              br 1 (;@4;)
            end
            local.get 16
            i32.const 1
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 13
              i32.const -2
              br 1 (;@4;)
            end
            i32.const 0
            local.set 13
            i32.const -2
            i32.const 0
            local.get 12
            select
          end
          local.set 5
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=168 align=8
          local.get 8
          local.get 2
          i64.load offset=20 align=4
          i64.store offset=288 align=4
          local.get 8
          local.get 8
          v128.load offset=188 align=4
          v128.store offset=56 align=8
          local.get 8
          i32.const 208
          i32.add
          local.set 18
          local.get 8
          i32.const 264
          i32.add
          local.set 19
          local.get 8
          i32.const 168
          i32.add
          local.set 4
          global.get 0
          i32.const 48
          i32.sub
          local.tee 9
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.const 288
              i32.add
              local.tee 15
              i32.load
              local.tee 21
              local.get 5
              local.get 11
              i32.add
              local.tee 5
              i32.le_s
              if  ;; label = @6
                local.get 15
                i32.load offset=4
                local.tee 11
                local.get 5
                i32.le_s
                br_if 1 (;@5;)
              end
              local.get 9
              local.get 8
              v128.load offset=56 align=4
              v128.store align=8
              local.get 9
              i32.const 32
              i32.add
              local.get 9
              local.get 14
              local.get 18
              local.get 15
              local.get 19
              call $fn_6223
              local.get 4
              local.get 9
              v128.load offset=32 align=4
              v128.store align=4
              local.get 8
              local.get 5
              i32.const 1025
              i32.ge_s
              if (result i32)  ;; label = @6
                i32.const 1024
                local.get 5
                local.get 5
                local.get 5
                i32.mul
                i32.const -1
                local.get 4
                i32.load offset=8
                local.tee 0
                local.get 5
                i32.div_s
                local.get 4
                i32.load
                local.tee 11
                local.get 5
                i32.div_s
                i32.sub
                i32.const 1
                i32.add
                i64.extend_i32_u
                local.get 4
                i32.load offset=12
                local.tee 14
                local.get 5
                i32.div_s
                local.get 4
                i32.load offset=4
                local.tee 15
                local.get 5
                i32.div_s
                i32.sub
                i32.const 1
                i32.add
                i64.extend_i32_u
                i64.mul
                local.tee 22
                i32.wrap_i64
                local.get 22
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                select
                i32.mul
                i32.const -1
                local.get 0
                i32.const 1024
                i32.div_s
                local.get 11
                i32.const -1024
                i32.div_s
                i32.add
                i32.const 1
                i32.add
                i64.extend_i32_u
                local.get 14
                i32.const 1024
                i32.div_s
                local.get 15
                i32.const -1024
                i32.div_s
                i32.add
                i32.const 1
                i32.add
                i64.extend_i32_u
                i64.mul
                local.tee 22
                i32.wrap_i64
                local.get 22
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                select
                i32.const 21
                i32.shl
                i32.gt_u
                select
              else
                local.get 5
              end
              i32.store offset=184
              i32.const 1
              local.set 5
              br 1 (;@4;)
            end
            i32.const 0
            local.set 5
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            local.get 21
            i32.mul
            local.tee 11
            i32.const 4194304
            i32.lt_u
            br_if 0 (;@4;)
            local.get 11
            i32.const 2
            i32.shl
            local.tee 11
            local.get 0
            i32.const 1
            i32.shr_u
            i32.lt_u
            br_if 0 (;@4;)
            local.get 9
            local.get 8
            v128.load offset=56 align=4
            v128.store offset=16 align=8
            local.get 9
            i32.const 32
            i32.add
            local.get 9
            i32.const 16
            i32.add
            local.get 14
            local.get 18
            local.get 15
            local.get 19
            call $fn_6223
            local.get 4
            local.get 9
            v128.load offset=32 align=4
            v128.store align=4
            local.get 8
            i32.const 1024
            i32.store offset=184
            i32.const -1
            local.get 4
            i32.load offset=8
            i32.const 1024
            i32.div_s
            local.get 4
            i32.load
            i32.const -1024
            i32.div_s
            i32.add
            i32.const 1
            i32.add
            i64.extend_i32_u
            local.get 4
            i32.load offset=12
            i32.const 1024
            i32.div_s
            local.get 4
            i32.load offset=4
            i32.const -1024
            i32.div_s
            i32.add
            i32.const 1
            i32.add
            i64.extend_i32_u
            i64.mul
            local.tee 22
            i32.wrap_i64
            local.get 22
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            select
            i32.const 23
            i32.shl
            local.get 11
            i32.lt_u
            local.set 5
          end
          local.get 9
          i32.const 48
          i32.add
          global.set 0
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 20
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=108
            call_indirect (type 1)
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 8
            i32.const 1845288
            i32.store offset=144
            local.get 8
            local.get 8
            i32.const 144
            i32.add
            local.tee 5
            i32.store offset=160
            local.get 8
            local.get 8
            i32.const 284
            i32.add
            i32.store offset=148
            local.get 2
            i32.load offset=24
            local.set 0
            local.get 2
            i32.load offset=20
            local.set 11
            i32.const 16
            local.set 2
            local.get 8
            local.get 16
            i32.store offset=136
            local.get 8
            local.get 24
            f32.store offset=128
            local.get 8
            local.get 8
            i32.load8_u offset=206
            i32.store8 offset=127
            local.get 8
            local.get 17
            i32.store offset=140
            local.get 8
            local.get 23
            f32.store offset=132
            local.get 8
            local.get 8
            v128.load offset=128 align=4
            v128.store offset=16 align=8
            local.get 8
            local.get 13
            i32.store8 offset=124
            local.get 8
            local.get 12
            i32.store offset=120
            local.get 8
            local.get 8
            i32.load16_u offset=204
            i32.store16 offset=125 align=1
            local.get 8
            local.get 8
            i64.load offset=120 align=4
            i64.store offset=8
            local.get 1
            local.get 5
            local.get 11
            local.get 0
            local.get 8
            i32.load offset=184
            local.get 18
            local.get 19
            local.get 4
            local.get 6
            local.get 3
            local.get 7
            local.get 8
            i32.const 8
            i32.add
            call $fn_6221
            local.set 1
            block  ;; label = @5
              local.get 5
              local.get 8
              i32.load offset=160
              local.tee 0
              i32.ne
              if  ;; label = @6
                i32.const 20
                local.set 2
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 0
              i32.load
              local.get 2
              i32.add
              i32.load
              call_indirect (type 0)
            end
            local.get 10
            local.get 1
            i32.store offset=28
            local.get 10
            i32.const 1
            i32.store8 offset=24
            br 2 (;@2;)
          end
          local.get 8
          i32.const 288
          i32.add
          local.tee 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store align=4
          local.get 0
          i64.const 0
          i64.store offset=16 align=4
          local.get 0
          i32.const 0
          i32.store offset=12
          local.get 0
          i64.const 0
          i64.store offset=24 align=4
          local.get 2
          i32.const 0
          local.get 0
          i32.const 0
          local.get 2
          i32.load
          i32.load offset=88
          call_indirect (type 8)
          if  ;; label = @4
            local.get 8
            i32.const 1845324
            i32.store offset=96
            local.get 8
            local.get 8
            i32.const 96
            i32.add
            local.tee 2
            i32.store offset=112
            local.get 8
            local.get 0
            i32.store offset=100
            local.get 0
            i64.load offset=24 align=4
            local.set 22
            i32.const 16
            local.set 4
            local.get 8
            local.get 16
            i32.store offset=88
            local.get 8
            local.get 24
            f32.store offset=80
            local.get 8
            local.get 8
            i32.load8_u offset=206
            i32.store8 offset=79
            local.get 8
            local.get 17
            i32.store offset=92
            local.get 8
            local.get 23
            f32.store offset=84
            local.get 8
            local.get 8
            v128.load offset=80 align=4
            v128.store offset=40 align=8
            local.get 8
            local.get 13
            i32.store8 offset=76
            local.get 8
            local.get 12
            i32.store offset=72
            local.get 8
            local.get 8
            i32.load16_u offset=204
            i32.store16 offset=77 align=1
            local.get 8
            local.get 8
            i64.load offset=72 align=4
            i64.store offset=32
            local.get 1
            local.get 2
            local.get 22
            i32.wrap_i64
            local.get 22
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.get 8
            i32.load offset=184
            local.get 8
            i32.const 208
            i32.add
            local.get 8
            i32.const 264
            i32.add
            local.get 8
            i32.const 168
            i32.add
            local.get 6
            local.get 3
            local.get 7
            local.get 8
            i32.const 32
            i32.add
            call $fn_6221
            local.set 3
            block  ;; label = @5
              local.get 2
              local.get 8
              i32.load offset=112
              local.tee 1
              i32.ne
              if  ;; label = @6
                i32.const 20
                local.set 4
                local.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 1
              local.get 1
              i32.load
              local.get 4
              i32.add
              i32.load
              call_indirect (type 0)
            end
            local.get 10
            local.get 3
            i32.store offset=28
            local.get 10
            i32.const 1
            i32.store8 offset=24
            local.get 0
            call $fn_246
            br 2 (;@2;)
          end
          local.get 0
          call $fn_246
        end
        local.get 10
        i32.const 0
        i32.store offset=28
        local.get 10
        i32.const 0
        i32.store8 offset=24
      end
      local.get 8
      i32.const 336
      i32.add
      global.set 0
      local.get 10
      i32.load8_u offset=24
    else
      i32.const 0
    end
    local.get 10
    i32.const 32
    i32.add
    global.set 0
    i32.const 1
    i32.and)
  ;; Function 12404
  ;; Public source: portable::cmplt_2_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 679
  (func $fn_12404 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.lt_u
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.lt_u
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
  ;; Function 12405
  ;; Public source: skgpu::ganesh::Device::drawImageRect(SkImage const*, SkRect const*, SkRect const&, SkSamplingOptions const&, SkPaint const&, SkCanvas::SrcRectConstraint) | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8138
  (func $fn_12405 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 5
    i32.load offset=48
    local.set 8
    local.get 0
    i32.load offset=296
    i32.load offset=52
    local.set 9
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 7
        local.get 2
        v128.load align=4
        v128.store align=8
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=20
      local.set 2
      local.get 1
      i32.load offset=24
      local.set 10
      local.get 7
      i64.const 0
      i64.store
      local.get 7
      local.get 10
      f32.convert_i32_s
      f32.store offset=12
      local.get 7
      local.get 2
      f32.convert_i32_s
      f32.store offset=8
    end
    local.get 0
    local.get 1
    local.get 7
    local.get 3
    i32.const 0
    i32.const 15
    i32.const 0
    local.get 8
    i32.const 1
    i32.and
    local.get 9
    i32.const 2
    i32.and
    i32.or
    select
    i32.const 0
    local.get 4
    local.get 5
    local.get 6
    call $fn_3745
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12406
  ;; Public source: skgpu::ganesh::Device::drawDevice(SkDevice*, SkSamplingOptions const&, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8151
  (func $fn_12406 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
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
      local.get 5
      i32.const 12
      i32.add
      i32.const 63196
      call $fn_236
      local.tee 4
      call $fn_352
      local.get 4
      call $fn_209
      drop
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_3341
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12407
  ;; Initial table slot: 8150
  (func $fn_12407 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=296
      local.tee 7
      i32.load offset=8
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      i32.load8_u offset=6
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      local.get 7
      i32.load offset=8
      i64.load offset=120
      i64.store offset=72
      local.get 4
      i32.const 48
      i32.add
      local.get 7
      i32.const 20
      i32.add
      local.get 4
      i32.const 72
      i32.add
      local.tee 8
      call $fn_2811
      local.set 9
      local.get 4
      local.get 3
      i64.load align=4
      local.tee 11
      i64.store offset=16
      local.get 4
      local.get 11
      i64.store offset=40
      local.get 8
      local.get 9
      local.get 4
      i32.const 16
      i32.add
      call $fn_3867
      local.get 7
      i32.load offset=12
      local.set 5
      local.get 4
      local.get 2
      v128.load align=4
      v128.store align=8
      i32.const 0
      local.set 2
      global.get 0
      i32.const 80
      i32.sub
      local.tee 6
      global.set 0
      local.get 6
      local.get 7
      i32.load offset=4
      i32.store offset=76
      local.get 6
      i32.const 76
      i32.add
      local.get 6
      i32.const 52
      i32.add
      local.get 8
      call $fn_347
      local.tee 10
      i32.const 1
      local.get 7
      i32.load offset=8
      i32.load8_u offset=171
      local.get 5
      call $fn_1157
      local.set 5
      local.get 10
      call $fn_251
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        local.get 5
        i32.load offset=8
        i64.load offset=120
        local.tee 11
        i64.store32 offset=44
        local.get 6
        i64.const 0
        i64.store offset=36 align=4
        local.get 6
        local.get 11
        i64.const 32
        i64.shr_u
        i64.store32 offset=48
        local.get 6
        local.get 6
        v128.load offset=36 align=4
        v128.store offset=16 align=8
        local.get 6
        local.get 4
        v128.load align=4
        v128.store align=8
        local.get 7
        local.get 5
        local.get 6
        i32.const 16
        i32.add
        local.get 6
        i32.const 0
        i32.const 1
        call $fn_2748
        if  ;; label = @3
          local.get 5
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        local.get 5
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 6
      i32.const 80
      i32.add
      global.set 0
      local.get 2
      local.set 5
      local.get 8
      call $fn_251
      local.get 9
      call $fn_251
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=280
      local.set 2
      local.get 4
      i64.const 0
      i64.store offset=72 align=4
      local.get 4
      local.get 3
      i32.load
      i32.store offset=80
      local.get 4
      local.get 3
      i32.load offset=4
      i32.store offset=84
      local.get 5
      i32.load offset=8
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 4
      local.get 3
      i32.store offset=28
      local.get 4
      local.get 5
      i32.load16_u offset=16
      i32.store16 offset=36
      local.get 4
      local.get 5
      i32.load offset=12
      i32.store offset=32
      local.get 0
      local.get 2
      local.get 4
      i32.const 72
      i32.add
      i32.const 0
      local.get 4
      i32.const 28
      i32.add
      local.get 4
      i32.const 48
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_939
      local.tee 0
      local.get 1
      i32.const 28
      i32.add
      call $fn_2762
      local.get 0
      call $fn_251
      block  ;; label = @2
        local.get 4
        i32.load offset=28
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
      local.get 5
      local.get 5
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12408
  ;; Initial table slot: 8149
  (func $fn_12408 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=296
      local.tee 6
      i32.load offset=8
      local.tee 5
      if (result i32)  ;; label = @2
        local.get 5
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      i32.load8_u offset=6
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      local.get 2
      v128.load align=4
      v128.store offset=96 align=8
      local.get 6
      i32.load offset=8
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 4
      local.get 5
      i32.store offset=84
      local.get 4
      local.get 6
      i32.load16_u offset=16
      i32.store16 offset=92
      local.get 4
      local.get 6
      i32.load offset=12
      i32.store offset=88
      block  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=84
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
          local.get 4
          i32.load offset=84
          local.set 5
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=280
        local.set 3
        local.get 4
        local.get 5
        i32.store offset=72
        local.get 4
        i32.const 0
        i32.store offset=84
        local.get 4
        local.get 4
        i32.load16_u offset=92
        i32.store16 offset=80
        local.get 4
        local.get 4
        i32.load offset=88
        i32.store offset=76
        local.get 4
        i32.const 18
        i32.store offset=68
        local.get 4
        i32.const 52550
        i32.store offset=64
        local.get 4
        local.get 2
        v128.load align=4
        v128.store offset=16 align=8
        local.get 4
        local.get 4
        i64.load offset=64 align=4
        i64.store offset=8
        local.get 4
        i32.const 36
        i32.add
        local.get 3
        local.get 4
        i32.const 72
        i32.add
        i32.const 0
        local.get 4
        i32.const 16
        i32.add
        i32.const 0
        i32.const 1
        local.get 4
        i32.const 8
        i32.add
        call $fn_1863
        local.get 4
        i32.load offset=36
        local.set 3
        local.get 4
        i32.const 0
        i32.store offset=36
        local.get 4
        i32.load offset=84
        local.set 2
        local.get 4
        local.get 3
        i32.store offset=84
        block  ;; label = @3
          local.get 2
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
        local.get 4
        local.get 4
        i32.load offset=40
        i32.store offset=88
        local.get 4
        local.get 4
        i32.load16_u offset=44
        i32.store16 offset=92
        block  ;; label = @3
          local.get 4
          i32.load offset=36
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
        block  ;; label = @3
          local.get 4
          i32.load offset=72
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
        local.get 4
        i32.load offset=84
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 4
        local.get 5
        i64.load offset=120
        local.tee 7
        i64.store32 offset=104
        local.get 4
        i64.const 0
        i64.store offset=96
        local.get 4
        local.get 7
        i64.const 32
        i64.shr_u
        i64.store32 offset=108
      end
      local.get 1
      i32.load offset=280
      local.set 2
      local.get 4
      local.get 5
      i32.store offset=52
      local.get 4
      i32.const 0
      i32.store offset=84
      local.get 4
      local.get 4
      i32.load16_u offset=92
      i32.store16 offset=60
      local.get 4
      local.get 4
      i32.load offset=88
      i32.store offset=56
      local.get 0
      local.get 2
      local.get 4
      i32.const 96
      i32.add
      i32.const 0
      local.get 4
      i32.const 52
      i32.add
      local.get 4
      i32.const 36
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_939
      local.tee 0
      local.get 1
      i32.const 28
      i32.add
      call $fn_2762
      local.get 0
      call $fn_251
      block  ;; label = @2
        local.get 4
        i32.load offset=52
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
      local.get 4
      i32.load offset=84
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
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 12409
  ;; Initial table slot: 8155
  (func $fn_12409 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=280
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 4
    i32.store offset=12
    local.get 1
    i32.load offset=296
    i32.load offset=12
    local.set 7
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    i32.const 48
    call $allocate_or_abort_207
    local.set 1
    local.get 5
    i32.load offset=12
    local.set 8
    local.get 5
    i32.const 0
    i32.store offset=12
    i32.const 60
    call $allocate_or_abort_207
    local.tee 4
    i32.const 1
    i32.store offset=4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 4
    i32.const 0
    i32.store offset=56
    local.get 4
    i32.const 0
    i32.store8 offset=52
    local.get 4
    i64.const 4294967296
    i64.store offset=44 align=4
    local.get 4
    i32.const 33554432
    i32.store offset=40
    local.get 4
    i32.const 912908
    i32.store
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 6
    local.get 4
    i32.store offset=12
    local.get 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 939700
    i32.store
    local.get 6
    i32.load offset=12
    local.set 4
    local.get 6
    i32.const 0
    i32.store offset=12
    local.get 1
    local.get 4
    i32.store offset=8
    local.get 1
    local.get 2
    v128.load align=4
    v128.store offset=12 align=4
    local.get 1
    local.get 3
    i32.store offset=28
    block  ;; label = @1
      local.get 6
      i32.load offset=12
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
    local.get 1
    local.get 7
    i32.store offset=44
    local.get 1
    local.get 8
    i32.store offset=40
    local.get 1
    i32.const 1845268
    i32.store offset=36
    local.get 1
    i32.const 1845236
    i32.store offset=32
    local.get 1
    i32.const 1845192
    i32.store
    local.get 0
    local.get 1
    i32.store
    local.get 6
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
  ;; Function 12410
  ;; Public source: skgpu::ganesh::Device::drawArc(SkArc const&, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: likely
  ;; Initial table slot: 8134
  (func $fn_12410 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 9
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 9
      i32.const 48
      i32.add
      local.get 7
      i32.const 4
      i32.add
      i32.const 68666
      call $fn_236
      local.tee 9
      call $fn_352
      local.get 9
      call $fn_209
      drop
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_5227
        br 1 (;@1;)
      end
      local.get 7
      i32.const 1
      i32.store8 offset=72
      local.get 7
      i32.const 0
      i32.store offset=68
      local.get 7
      i64.const 0
      i64.store offset=60 align=4
      local.get 7
      i32.const 872108
      v128.load align=4
      v128.store offset=76 align=4
      block  ;; label = @2
        local.get 0
        i32.load offset=296
        local.get 2
        local.get 0
        i32.const 236
        i32.add
        local.tee 12
        local.get 7
        i32.const 60
        i32.add
        call $fn_740
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=296
        local.tee 9
        i32.load offset=52
        local.set 3
        local.get 2
        i32.load offset=48
        local.get 7
        i32.const 4
        i32.add
        local.get 2
        f32.const 0x1p+0 (;=1;)
        call $via_path_make_stroked_791
        local.tee 5
        i32.const 0
        i32.store offset=52
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 2
        i32.load
        local.tee 10
        if  ;; label = @3
          local.get 10
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 7
        i32.const 92
        i32.add
        local.tee 2
        local.get 10
        i32.store
        local.get 5
        local.get 2
        call $fn_754
        i32.const 1
        i32.and
        local.get 3
        i32.const 2
        i32.and
        i32.or
        i32.const 0
        i32.ne
        local.set 2
        local.get 0
        i32.const 304
        i32.add
        local.set 0
        block  ;; label = @3
          local.get 7
          i32.load offset=92
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 7
        i32.const 60
        i32.add
        local.set 10
        local.get 1
        local.set 4
        local.get 5
        local.set 1
        i32.const 0
        local.set 3
        global.get 0
        i32.const 192
        i32.sub
        local.tee 6
        global.set 0
        block  ;; label = @3
          local.get 9
          i32.load offset=4
          local.tee 5
          local.get 5
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 9
          i32.load offset=4
          i32.load offset=16
          local.tee 5
          i32.load8_u offset=64
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 5
            i32.const 48
            i32.add
            local.get 6
            i32.const 8
            i32.add
            i32.const 68638
            call $fn_236
            local.tee 5
            call $fn_352
            local.get 5
            call $fn_209
            drop
          end
          local.get 9
          i32.load offset=8
          local.tee 5
          if (result i32)  ;; label = @4
            local.get 5
            local.get 5
            i32.load
            i32.load offset=20
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.set 5
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load8_s offset=4
            i32.const 1
            i32.gt_s
            br_if 0 (;@4;)
            local.get 9
            i32.load8_u offset=68
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=4
            i32.load offset=8
            i32.load offset=120
            i32.load offset=12
            drop
            local.get 4
            f32.load offset=16
            local.set 14
            local.get 4
            f32.load offset=20
            local.set 13
            local.get 4
            i32.load8_u offset=24
            local.set 5
            global.get 0
            i32.const 32
            i32.sub
            local.tee 8
            global.set 0
            block  ;; label = @5
              local.get 13
              f32.abs
              f32.const 0x1.68p+8 (;=360;)
              f32.ge
              br_if 0 (;@5;)
              local.get 4
              f32.load offset=8
              local.get 4
              f32.load
              f32.sub
              local.tee 15
              local.get 4
              f32.load offset=12
              local.get 4
              f32.load offset=4
              f32.sub
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 12
              call $fn_926
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              f32.load
              local.set 16
              local.get 4
              f32.load offset=8
              local.set 17
              local.get 8
              local.get 4
              f32.load offset=4
              f64.promote_f32
              local.get 4
              f32.load offset=12
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              f32.store offset=16
              local.get 8
              local.get 16
              f64.promote_f32
              local.get 17
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              f32.demote_f64
              f32.store offset=12
              local.get 8
              local.get 5
              i32.store8 offset=28
              local.get 8
              local.get 13
              f32.const 0x1.1df46ap-6 (;=0.0174533;)
              f32.mul
              f32.store offset=24
              local.get 8
              local.get 14
              f32.const 0x1.1df46ap-6 (;=0.0174533;)
              f32.mul
              f32.store offset=20
              local.get 8
              local.get 8
              i64.load offset=12 align=4
              i64.store
              local.get 10
              local.get 12
              local.get 8
              local.get 15
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.get 1
              local.get 8
              i32.const 20
              i32.add
              call $fn_6369
              local.set 3
            end
            local.get 8
            i32.const 32
            i32.add
            global.set 0
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 0
            i32.store offset=24
            local.get 9
            local.get 0
            local.get 3
            local.get 6
            i32.const 8
            i32.add
            call $fn_454
            br 1 (;@3;)
          end
          local.get 6
          i32.const 8
          i32.add
          local.tee 3
          i32.const 0
          i32.store8 offset=52
          local.get 3
          i32.const 56
          i32.add
          local.tee 8
          i64.const 1082130432
          i64.store offset=8 align=4
          local.get 8
          i32.const 1065353216
          i32.store
          local.get 8
          f32.const -0x1p+0 (;=-1;)
          f32.store offset=4
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=72 align=8
          local.get 3
          i32.const 0
          i32.store offset=176
          local.get 3
          i32.const 0
          i32.store offset=136
          local.get 3
          i32.const 0
          i32.store8 offset=132
          local.get 3
          i32.const 0
          i32.store8 offset=124
          local.get 3
          i64.const 0
          i64.store offset=108 align=4
          local.get 3
          i64.const 0
          i64.store offset=114 align=2
          local.get 4
          f32.load offset=12
          local.tee 18
          local.get 4
          f32.load offset=4
          local.tee 19
          local.get 18
          local.get 19
          f32.gt
          select
          local.set 14
          local.get 4
          f32.load offset=8
          local.tee 20
          local.get 4
          f32.load
          local.tee 13
          local.get 13
          local.get 20
          f32.lt
          select
          local.set 15
          local.get 4
          i32.load8_u offset=24
          local.set 5
          local.get 4
          f32.load offset=20
          local.set 16
          local.get 4
          f32.load offset=16
          local.set 17
          local.get 3
          i32.load8_u offset=52
          i32.const 4
          i32.eq
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load8_u offset=4
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.and
            i32.store8 offset=55
            local.get 3
            call $fn_217
            drop
          end
          local.get 3
          i32.const 65541
          i32.store offset=52
          local.get 3
          local.get 5
          i32.store8 offset=24
          local.get 3
          local.get 16
          f32.store offset=20
          local.get 3
          local.get 17
          f32.store offset=16
          local.get 3
          local.get 14
          f32.store offset=12
          local.get 3
          local.get 15
          f32.store offset=8
          local.get 3
          local.get 18
          local.get 19
          local.get 18
          local.get 19
          f32.lt
          select
          f32.store offset=4
          local.get 3
          local.get 20
          local.get 13
          local.get 13
          local.get 20
          f32.gt
          select
          f32.store
          block  ;; label = @4
            local.get 1
            local.get 8
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=16
            local.tee 5
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 3
            i32.load offset=72
            local.set 4
            local.get 3
            local.get 5
            i32.store offset=72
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
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          local.get 1
          i32.load offset=20
          i32.store offset=76
          local.get 3
          local.get 1
          f32.load offset=24
          f32.store offset=80
          local.get 3
          i32.load offset=84
          local.set 11
          block  ;; label = @4
            local.get 1
            i32.load offset=52
            local.tee 4
            local.get 3
            i32.load offset=108
            i32.ne
            if (result i32)  ;; label = @5
              local.get 3
              i32.const 88
              i32.add
              local.tee 5
              local.get 11
              i32.ne
              if  ;; label = @6
                local.get 11
                call $free_if_nonzero_208
              end
              block (result i32)  ;; label = @6
                local.get 4
                i32.const 6
                i32.ge_s
                if  ;; label = @7
                  local.get 4
                  i32.const 4
                  call $fn_277
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 0
                local.get 4
                i32.const 0
                i32.gt_s
                select
              end
              local.set 11
              local.get 3
              local.get 4
              i32.store offset=108
              local.get 3
              local.get 11
              i32.store offset=84
              local.get 1
              i32.load offset=52
            else
              local.get 4
            end
            i32.const 2
            i32.shl
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            local.get 1
            i32.load offset=28
            local.get 5
            memory.copy
          end
          local.get 8
          local.get 1
          v128.load align=4
          v128.store align=4
          local.get 9
          local.get 0
          local.get 10
          local.get 2
          local.get 12
          local.get 3
          i32.const 0
          call $fn_2184
          local.get 6
          i32.load offset=184
          if  ;; label = @4
            local.get 6
            i32.load offset=144
            local.tee 0
            local.get 6
            i32.const 148
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 0
              call $free_if_nonzero_208
            end
            local.get 6
            i32.const 0
            i32.store offset=184
            local.get 6
            i32.const 0
            i32.store offset=144
          end
          local.get 6
          i32.load8_u offset=140
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.const 132
            i32.add
            call $fn_217
            drop
          end
          local.get 6
          i32.load offset=116
          if  ;; label = @4
            local.get 6
            i32.load offset=92
            local.tee 0
            local.get 6
            i32.const 96
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 0
              call $free_if_nonzero_208
            end
            local.get 6
            i32.const 0
            i32.store offset=116
            local.get 6
            i32.const 0
            i32.store offset=92
          end
          block  ;; label = @4
            local.get 6
            i32.load offset=80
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
          i32.load8_u offset=60
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load8_u offset=12
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=63
          local.get 6
          i32.const 8
          i32.add
          call $fn_217
          drop
        end
        local.get 6
        i32.const 192
        i32.add
        global.set 0
        local.get 1
        i32.load offset=52
        if  ;; label = @3
          local.get 1
          i32.load offset=28
          local.tee 0
          local.get 1
          i32.const 32
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 0
            call $free_if_nonzero_208
          end
          local.get 1
          i32.const 0
          i32.store offset=52
          local.get 1
          i32.const 0
          i32.store offset=28
        end
        local.get 1
        i32.load offset=16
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
      local.get 7
      i32.load offset=68
      local.set 0
      local.get 7
      i32.const 0
      i32.store offset=68
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 7
      i32.load offset=64
      local.set 0
      local.get 7
      i32.const 0
      i32.store offset=64
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 7
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12411
  ;; Public source: skgpu::ganesh::Device::drawOval(SkRect const&, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: likely
  ;; Initial table slot: 8133
  (func $fn_12411 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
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
      local.get 3
      i32.const 52225
      call $fn_236
      local.tee 4
      call $fn_352
      local.get 4
      call $fn_209
      drop
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=48
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=32 align=8
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=8
        local.get 3
        local.get 1
        call $fn_875
        local.get 0
        local.get 3
        local.get 2
        call $fn_3743
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.store8 offset=72
      local.get 3
      i32.const 0
      i32.store offset=68
      local.get 3
      i64.const 0
      i64.store offset=60 align=4
      local.get 3
      i32.const 872108
      v128.load align=4
      v128.store offset=76 align=4
      block  ;; label = @2
        local.get 0
        i32.load offset=296
        local.get 2
        local.get 0
        i32.const 236
        i32.add
        local.tee 7
        local.get 3
        i32.const 60
        i32.add
        call $fn_740
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=296
        local.tee 8
        i32.load offset=52
        local.set 5
        local.get 2
        i32.load offset=48
        local.get 3
        local.get 2
        f32.const 0x1p+0 (;=1;)
        call $via_path_make_stroked_791
        local.tee 4
        i32.const 0
        i32.store offset=52
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 3
        i32.const 92
        i32.add
        local.set 6
        local.get 2
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 6
        local.get 2
        i32.store
        local.get 4
        local.get 6
        call $fn_754
        i32.const 1
        i32.and
        local.get 5
        i32.const 2
        i32.and
        i32.or
        i32.const 0
        i32.ne
        local.set 2
        local.get 0
        i32.const 304
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 3
          i32.load offset=92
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
        local.get 8
        local.get 5
        local.get 3
        i32.const 60
        i32.add
        local.get 2
        local.get 7
        local.get 1
        local.get 4
        call $fn_6308
        local.get 4
        i32.load offset=52
        if  ;; label = @3
          local.get 4
          i32.load offset=28
          local.tee 0
          local.get 4
          i32.const 32
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 0
            call $free_if_nonzero_208
          end
          local.get 4
          i32.const 0
          i32.store offset=52
          local.get 4
          i32.const 0
          i32.store offset=28
        end
        local.get 4
        i32.load offset=16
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
      i32.load offset=68
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=68
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=64
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=64
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12412
  ;; Initial table slot: 8132
  (func $fn_12412 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      if  ;; label = @2
        local.get 3
        i32.const 4
        i32.add
        local.tee 4
        local.get 1
        call $fn_3588
        local.get 3
        i32.const 1
        i32.store8 offset=9
        local.get 0
        local.get 4
        local.get 2
        call $fn_6214
        local.get 4
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.store8 offset=72
      local.get 3
      i32.const 0
      i32.store offset=68
      local.get 3
      i64.const 0
      i64.store offset=60 align=4
      local.get 3
      i32.const 872108
      v128.load align=4
      v128.store offset=76 align=4
      block  ;; label = @2
        local.get 0
        i32.load offset=296
        local.get 2
        local.get 0
        i32.const 236
        i32.add
        local.tee 7
        local.get 3
        i32.const 60
        i32.add
        call $fn_740
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=296
        local.tee 8
        i32.load offset=52
        local.set 5
        local.get 2
        i32.load offset=48
        local.get 3
        i32.const 4
        i32.add
        local.get 2
        f32.const 0x1p+0 (;=1;)
        call $via_path_make_stroked_791
        local.tee 4
        i32.const 0
        i32.store offset=52
        local.get 4
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 3
        i32.const 92
        i32.add
        local.set 6
        local.get 2
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 6
        local.get 2
        i32.store
        local.get 4
        local.get 6
        call $fn_754
        i32.const 1
        i32.and
        local.get 5
        i32.const 2
        i32.and
        i32.or
        i32.const 0
        i32.ne
        local.set 2
        local.get 0
        i32.const 304
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 3
          i32.load offset=92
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
        local.get 8
        local.get 5
        local.get 3
        i32.const 60
        i32.add
        local.get 2
        local.get 7
        local.get 1
        local.get 4
        i32.const 0
        call $fn_6309
        local.get 4
        i32.load offset=52
        if  ;; label = @3
          local.get 4
          i32.load offset=28
          local.tee 0
          local.get 4
          i32.const 32
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 0
            call $free_if_nonzero_208
          end
          local.get 4
          i32.const 0
          i32.store offset=52
          local.get 4
          i32.const 0
          i32.store offset=28
        end
        local.get 4
        i32.load offset=16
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
      i32.load offset=68
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=68
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=64
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=64
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 12413
  ;; Public source: portable::cmplt_uint(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 678
  (func $fn_12413 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.lt_u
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
  ;; Function 12414
  ;; Public source: skgpu::ganesh::Device::drawDRRect(SkRRect const&, SkRRect const&, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: close
  ;; Initial table slot: 8136
  (func $fn_12414 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 464
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 5
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 5
      i32.const 48
      i32.add
      local.get 4
      i32.const 8
      i32.add
      i32.const 31853
      call $fn_236
      local.tee 5
      call $fn_352
      local.get 5
      call $fn_209
      drop
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=48
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=48
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        call $fn_3743
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 4
        i32.const 448
        i32.add
        local.get 3
        f32.const 0x1p+0 (;=1;)
        call $via_path_make_stroked_791
        call $fn_263
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        br_if 0 (;@2;)
        local.get 3
        i32.load
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=48
        i32.const 1
        i32.and
        local.get 0
        i32.load offset=296
        local.tee 5
        i32.load offset=52
        i32.const 2
        i32.and
        i32.or
        i32.const 0
        i32.ne
        local.set 9
        local.get 5
        i32.load offset=4
        i32.load offset=8
        i32.load offset=120
        i32.load offset=12
        local.set 5
        global.get 0
        i32.const -64
        i32.add
        local.tee 7
        global.set 0
        local.get 7
        i32.const 8
        i32.add
        local.tee 10
        local.get 2
        local.get 0
        i32.const 236
        i32.add
        local.tee 8
        call $fn_1246
        block  ;; label = @3
          local.get 7
          i32.load8_u offset=60
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          i32.const 0
          i32.const 3
          i32.const 2
          local.get 9
          select
          local.get 10
          local.get 5
          call $fn_6306
          local.get 7
          i32.load offset=4
          local.set 5
          local.get 7
          i32.load8_u
          if  ;; label = @4
            local.get 5
            local.set 6
            br 1 (;@3;)
          end
          local.get 7
          i32.const 0
          i32.store offset=4
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 5
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 7
        i32.const -64
        i32.sub
        global.set 0
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.store8 offset=428
        local.get 4
        i32.const 0
        i32.store offset=424
        local.get 4
        i64.const 0
        i64.store offset=416 align=4
        local.get 4
        i32.const 872108
        v128.load align=4
        v128.store offset=432 align=4
        local.get 0
        i32.load offset=296
        local.get 3
        local.get 8
        local.get 4
        i32.const 416
        i32.add
        call $fn_740
        if  ;; label = @3
          local.get 4
          i32.load offset=424
          local.set 2
          local.get 4
          local.get 6
          i32.store offset=424
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 4
          i32.const 0
          i32.store8 offset=428
          local.get 0
          i32.load offset=296
          local.tee 6
          i32.load offset=52
          local.set 5
          local.get 3
          i32.load offset=48
          local.set 3
          local.get 4
          i32.const 8
          i32.add
          local.tee 2
          i64.const 1082130432
          i64.store offset=8 align=4
          local.get 2
          i32.const 1065353216
          i32.store
          local.get 2
          f32.const -0x1p+0 (;=-1;)
          f32.store offset=4
          local.get 2
          i32.const 0
          i32.store offset=52
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 6
          local.get 0
          i32.const 304
          i32.add
          local.get 4
          i32.const 416
          i32.add
          local.get 3
          i32.const 1
          i32.and
          local.get 5
          i32.const 2
          i32.and
          i32.or
          i32.const 0
          i32.ne
          local.get 8
          local.get 1
          local.get 2
          call $fn_2185
          local.get 2
          call $fn_6216
          i32.const 0
          local.set 6
        end
        local.get 4
        i32.load offset=424
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=424
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=420
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=420
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 6
        local.get 6
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 4
      i32.const 416
      i32.add
      local.tee 6
      local.get 4
      i32.const 8
      i32.add
      local.tee 5
      i32.const 1
      call $fn_2603
      local.tee 7
      local.get 1
      i32.const 0
      i32.const 6
      call $fn_1376
      local.get 2
      i32.const 0
      i32.const 6
      call $fn_1376
      i32.const 0
      call $fn_391
      local.get 7
      call $fn_345
      drop
      local.get 4
      i32.const 1
      i32.store8 offset=421
      local.get 5
      local.get 6
      local.get 3
      call $fn_6215
      local.set 1
      local.get 0
      i32.load offset=280
      local.get 0
      i32.load offset=296
      local.get 0
      i32.const 304
      i32.add
      local.get 3
      local.get 0
      i32.const 236
      i32.add
      local.get 1
      call $fn_2764
      local.get 1
      i32.load offset=176
      if  ;; label = @2
        local.get 1
        i32.load offset=136
        local.tee 0
        local.get 1
        i32.const 140
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 0
          call $free_if_nonzero_208
        end
        local.get 1
        i32.const 0
        i32.store offset=176
        local.get 1
        i32.const 0
        i32.store offset=136
      end
      local.get 1
      i32.load8_u offset=132
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 124
        i32.add
        call $fn_217
        drop
      end
      local.get 1
      i32.load offset=108
      if  ;; label = @2
        local.get 1
        i32.load offset=84
        local.tee 0
        local.get 1
        i32.const 88
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 0
          call $free_if_nonzero_208
        end
        local.get 1
        i32.const 0
        i32.store offset=108
        local.get 1
        i32.const 0
        i32.store offset=84
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=72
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
      i32.load8_u offset=52
      i32.const 4
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=55
        local.get 1
        call $fn_217
        drop
      end
      local.get 4
      i32.const 416
      i32.add
      call $fn_217
      drop
    end
    local.get 4
    i32.const 464
    i32.add
    global.set 0)
  ;; Function 12415
  ;; Public source: skgpu::ganesh::Device::drawEdgeAAQuad(SkRect const&, SkPoint const*, SkCanvas::QuadAAFlags, SkRGBA4f<(SkAlphaType)3> const&, SkBlendMode) | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8146
  (func $fn_12415 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32)
    global.get 0
    i32.const 160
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
      i32.const 52
      i32.add
      i32.const 66624
      call $fn_236
      local.tee 7
      call $fn_352
      local.get 7
      call $fn_209
      drop
    end
    local.get 0
    i32.load offset=296
    local.set 7
    local.get 6
    local.get 4
    v128.load align=4
    v128.store align=8
    local.get 6
    i32.const 52
    i32.add
    local.get 6
    local.get 7
    i32.const 20
    i32.add
    call $fn_3720
    local.get 6
    f32.load offset=52
    local.set 9
    local.get 6
    f32.load offset=56
    local.set 10
    local.get 6
    f32.load offset=60
    local.set 11
    local.get 6
    local.get 6
    f32.load offset=64
    local.tee 8
    f32.store offset=48
    local.get 6
    local.get 8
    local.get 11
    f32.mul
    f32.store offset=44
    local.get 6
    local.get 8
    local.get 10
    f32.mul
    f32.store offset=40
    local.get 6
    local.get 9
    local.get 8
    f32.mul
    f32.store offset=36
    local.get 6
    i32.const 1
    i32.store8 offset=32
    local.get 6
    i32.const 0
    i32.store offset=28
    local.get 6
    i64.const 0
    i64.store offset=20 align=4
    local.get 5
    i32.const 3
    i32.ne
    if  ;; label = @1
      local.get 6
      local.get 5
      call $fn_1861
      local.tee 4
      i32.store offset=20
      local.get 6
      local.get 4
      i32.eqz
      i32.store8 offset=32
    end
    local.get 0
    i32.const 236
    i32.add
    local.set 4
    local.get 0
    i32.const 304
    i32.add
    local.set 5
    local.get 0
    i32.load offset=296
    local.set 0
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 6
        i32.const 52
        i32.add
        local.tee 1
        local.get 2
        local.get 4
        call $fn_881
        local.get 6
        i32.const 104
        i32.add
        local.get 2
        i32.const 908636
        call $fn_881
        local.get 6
        local.get 3
        i32.store offset=156
        local.get 0
        local.get 5
        local.get 6
        i32.const 20
        i32.add
        local.get 1
        i32.const 0
        call $fn_705
        br 1 (;@1;)
      end
      local.get 3
      i32.const 15
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 6
        i32.const 20
        i32.add
        i32.const 1
        local.get 4
        local.get 1
        local.get 1
        call $fn_1599
        br 1 (;@1;)
      end
      local.get 6
      i32.const 52
      i32.add
      local.tee 2
      local.get 1
      local.get 4
      call $fn_446
      local.get 6
      local.get 1
      f32.load
      local.tee 8
      f32.store offset=108
      local.get 6
      local.get 8
      f32.store offset=104
      local.get 6
      local.get 1
      f32.load offset=8
      local.tee 8
      f32.store offset=116
      local.get 6
      local.get 8
      f32.store offset=112
      local.get 6
      local.get 1
      f32.load offset=4
      local.tee 9
      f32.store offset=120
      local.get 1
      f32.load offset=12
      local.set 8
      local.get 6
      local.get 3
      i32.store offset=156
      local.get 6
      i32.const 0
      i32.store offset=152
      local.get 6
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      v128.store offset=136 align=4
      local.get 6
      local.get 8
      f32.store offset=132
      local.get 6
      local.get 9
      f32.store offset=128
      local.get 6
      local.get 8
      f32.store offset=124
      local.get 0
      local.get 5
      local.get 6
      i32.const 20
      i32.add
      local.get 2
      i32.const 0
      call $fn_705
    end
    local.get 6
    i32.load offset=28
    local.set 0
    local.get 6
    i32.const 0
    i32.store offset=28
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.load offset=24
    local.set 0
    local.get 6
    i32.const 0
    i32.store offset=24
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 12416
  ;; Public source: skgpu::ganesh::Device::drawRect(SkRect const&, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: close
  ;; Initial table slot: 8131
  (func $fn_12416 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 5
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 5
      i32.const 48
      i32.add
      local.get 3
      i32.const 31698
      call $fn_236
      local.tee 5
      call $fn_352
      local.get 5
      call $fn_209
      drop
    end
    local.get 3
    i32.const 184
    i32.add
    local.get 2
    f32.const 0x1p+0 (;=1;)
    call $via_path_make_stroked_791
    local.tee 4
    i32.const 0
    i32.store offset=52
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 2
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 5
    i32.store
    local.get 4
    local.get 3
    call $fn_754
    block  ;; label = @1
      local.get 3
      i32.load
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.get 2
      i32.load
      i32.or
      if  ;; label = @2
        local.get 3
        i32.const 65538
        i32.store offset=52
        local.get 3
        local.get 1
        v128.load align=4
        v128.store align=8
        local.get 3
        local.get 4
        v128.load align=4
        v128.store offset=56 align=8
        local.get 4
        i32.load offset=16
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 3
        i32.const 0
        i32.store offset=108
        local.get 3
        i32.const 0
        i32.store offset=84
        local.get 3
        local.get 1
        i32.store offset=72
        local.get 3
        local.get 4
        i32.load offset=20
        i32.store offset=76
        local.get 3
        local.get 4
        f32.load offset=24
        f32.store offset=80
        block  ;; label = @3
          local.get 4
          i32.load offset=52
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          call $free_if_nonzero_208
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 6
            i32.ge_s
            if  ;; label = @5
              local.get 1
              i32.const 4
              call $fn_277
              br 1 (;@4;)
            end
            local.get 3
            i32.const 88
            i32.add
            i32.const 0
            local.get 1
            i32.const 0
            i32.gt_s
            select
          end
          local.set 5
          local.get 3
          local.get 1
          i32.store offset=108
          local.get 3
          local.get 5
          i32.store offset=84
          local.get 4
          i32.load offset=52
          i32.const 2
          i32.shl
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.load offset=28
          local.get 1
          memory.copy
        end
        local.get 3
        i32.const 0
        i32.store offset=176
        local.get 3
        i32.const 0
        i32.store offset=136
        local.get 3
        i32.const 0
        i32.store8 offset=132
        local.get 3
        i32.const 0
        i32.store8 offset=124
        local.get 3
        i32.const 0
        i32.store16 offset=120
        local.get 3
        i64.const 0
        i64.store offset=112
        local.get 3
        call $fn_1743
        local.get 0
        i32.load offset=280
        local.get 0
        i32.load offset=296
        local.get 0
        i32.const 304
        i32.add
        local.get 2
        local.get 0
        i32.const 236
        i32.add
        local.get 3
        call $fn_2764
        local.get 3
        i32.load offset=176
        if  ;; label = @3
          local.get 3
          i32.load offset=136
          local.tee 0
          local.get 3
          i32.const 140
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 0
            call $free_if_nonzero_208
          end
          local.get 3
          i32.const 0
          i32.store offset=176
          local.get 3
          i32.const 0
          i32.store offset=136
        end
        local.get 3
        i32.load8_u offset=132
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 124
          i32.add
          call $fn_217
          drop
        end
        local.get 3
        i32.load offset=108
        if  ;; label = @3
          local.get 3
          i32.load offset=84
          local.tee 0
          local.get 3
          i32.const 88
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 0
            call $free_if_nonzero_208
          end
          local.get 3
          i32.const 0
          i32.store offset=108
          local.get 3
          i32.const 0
          i32.store offset=84
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=72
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
        i32.load8_u offset=52
        i32.const 4
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        i32.load8_u offset=4
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=55
        local.get 3
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.store8 offset=12
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 3
      i32.const 872108
      v128.load align=4
      v128.store offset=16 align=4
      local.get 0
      i32.load offset=296
      local.get 2
      local.get 0
      i32.const 236
      i32.add
      local.tee 6
      local.get 3
      call $fn_740
      if  ;; label = @2
        local.get 0
        i32.load offset=296
        local.tee 5
        local.get 0
        i32.const 304
        i32.add
        local.get 3
        local.get 2
        i32.load offset=48
        i32.const 1
        i32.and
        local.get 5
        i32.load offset=52
        i32.const 2
        i32.and
        i32.or
        i32.const 0
        i32.ne
        local.get 6
        local.get 1
        local.get 4
        call $fn_1598
      end
      local.get 3
      i32.load offset=8
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=4
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.load offset=52
    if  ;; label = @1
      local.get 4
      i32.load offset=28
      local.tee 0
      local.get 4
      i32.const 32
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 0
        call $free_if_nonzero_208
      end
      local.get 4
      i32.const 0
      i32.store offset=52
      local.get 4
      i32.const 0
      i32.store offset=28
    end
    block  ;; label = @1
      local.get 4
      i32.load offset=16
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
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 12417
  ;; Initial table slot: 8108
  (func $fn_12417 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 304
    i32.add
    call $fn_2179)
  ;; Function 12418
  ;; Public source: skgpu::ganesh::Device::drawPoints(SkCanvas::PointMode, SkSpan<SkPoint const, 4294967295ul>, SkPaint const&) | src/gpu/ganesh/Device.cpp | match: likely
  ;; Initial table slot: 8130
  (func $fn_12418 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 f32 f32 v128)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 5
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 5
      i32.const 48
      i32.add
      local.get 4
      i32.const 160
      i32.add
      i32.const 32588
      call $fn_236
      local.tee 5
      call $fn_352
      local.get 5
      call $fn_209
      drop
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        f32.load offset=40
        local.tee 12
        f32.const 0x0p+0 (;=0;)
        f32.lt
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.set 7
        local.get 3
        i32.load offset=16
        local.get 3
        i32.load offset=8
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 2
          i64.load align=4
          local.tee 10
          i64.store offset=24
          local.get 4
          local.get 10
          i64.store offset=216
          local.get 4
          i32.const 160
          i32.add
          local.tee 5
          local.get 4
          i32.const 24
          i32.add
          call $fn_458
          local.get 4
          i32.load8_u offset=176
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          call $fn_1498
          br_if 1 (;@2;)
          local.get 4
          i32.load8_u offset=176
          i32.eqz
          br_if 2 (;@1;)
          local.get 4
          i32.const 104
          i32.add
          local.get 0
          i32.const 44
          i32.add
          local.get 5
          call $fn_699
          local.get 4
          f32.load offset=104
          local.tee 11
          local.get 11
          f32.sub
          local.get 4
          f32.load offset=108
          f32.mul
          local.get 4
          f32.load offset=112
          f32.mul
          local.get 4
          f32.load offset=116
          f32.mul
          local.tee 11
          local.get 11
          f32.ne
          br_if 1 (;@2;)
        end
        local.get 3
        i32.load offset=48
        local.tee 8
        i32.const 1
        i32.and
        local.get 0
        i32.load offset=296
        local.tee 6
        i32.load offset=52
        i32.const 2
        i32.and
        i32.or
        i32.const 0
        i32.ne
        local.set 5
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.store8 offset=116
            local.get 4
            i32.const 0
            i32.store offset=112
            local.get 4
            i64.const 0
            i64.store offset=104 align=4
            local.get 4
            i32.const 872108
            v128.load align=4
            v128.store offset=120 align=4
            local.get 6
            local.get 3
            local.get 0
            i32.const 236
            i32.add
            local.tee 7
            local.get 4
            i32.const 104
            i32.add
            call $fn_740
            if  ;; label = @5
              local.get 2
              i32.load
              v128.load align=4
              local.set 13
              local.get 4
              i32.const 2
              i32.store offset=76
              local.get 4
              local.get 13
              v128.store offset=160
              local.get 4
              local.get 4
              i32.const 160
              i32.add
              local.tee 1
              i32.store offset=72
              local.get 4
              local.get 4
              i64.load offset=72 align=4
              i64.store offset=16
              local.get 4
              i32.const 52
              i32.add
              local.get 4
              i32.const 16
              i32.add
              i32.const 0
              call $fn_1239
              local.get 4
              i32.const 1
              i32.store8 offset=57
              local.get 0
              i32.load offset=296
              local.get 1
              local.get 3
              call $fn_5776
              local.tee 1
              i32.const 0
              i32.store offset=52
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 3
              i32.load
              local.tee 2
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 4
              i32.const 72
              i32.add
              local.tee 3
              local.get 2
              i32.store
              local.get 1
              local.get 3
              call $fn_754
              local.get 0
              i32.const 304
              i32.add
              block  ;; label = @6
                local.get 4
                i32.load offset=72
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
              local.get 4
              i32.const 104
              i32.add
              local.get 5
              local.get 7
              local.get 4
              i32.const 52
              i32.add
              local.get 1
              call $fn_3776
              local.get 1
              i32.load offset=52
              if  ;; label = @6
                local.get 1
                i32.load offset=28
                local.tee 0
                local.get 1
                i32.const 32
                i32.add
                i32.ne
                if  ;; label = @7
                  local.get 0
                  call $free_if_nonzero_208
                end
                local.get 1
                i32.const 0
                i32.store offset=52
                local.get 1
                i32.const 0
                i32.store offset=28
              end
              block  ;; label = @6
                local.get 1
                i32.load offset=16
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
              local.get 4
              i32.const 52
              i32.add
              call $fn_217
              drop
            end
            local.get 4
            i32.load offset=112
            local.set 0
            local.get 4
            i32.const 0
            i32.store offset=112
            local.get 0
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 4
            i32.load offset=108
            local.set 0
            local.get 4
            i32.const 0
            i32.store offset=108
            local.get 0
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            br 2 (;@2;)
          end
          local.get 3
          i32.load offset=8
          br_if 0 (;@3;)
          local.get 3
          f32.load offset=40
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const 12
          i32.and
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          i32.store8 offset=172
          local.get 4
          i32.const 0
          i32.store offset=168
          local.get 4
          i64.const 0
          i64.store offset=160 align=4
          local.get 4
          i32.const 872108
          v128.load align=4
          v128.store offset=176 align=4
          local.get 6
          local.get 3
          local.get 0
          i32.const 236
          i32.add
          local.tee 1
          local.get 4
          i32.const 160
          i32.add
          local.tee 7
          call $fn_740
          if  ;; label = @4
            local.get 0
            i32.load offset=296
            local.get 0
            i32.const 304
            i32.add
            local.get 7
            local.get 5
            local.get 1
            local.get 2
            i32.load
            local.get 4
            i32.const 104
            i32.add
            local.get 3
            call $fn_5776
            call $fn_6307
          end
          local.get 4
          i32.load offset=168
          local.set 0
          local.get 4
          i32.const 0
          i32.store offset=168
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 4
          i32.load offset=164
          local.set 0
          local.get 4
          i32.const 0
          i32.store offset=164
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=280
        i32.load offset=8
        i32.load offset=120
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 12
            f32.const 0x0p+0 (;=0;)
            f32.ne
            if  ;; label = @5
              local.get 12
              f32.const 0x1p+0 (;=1;)
              f32.ne
              br_if 1 (;@4;)
              local.get 0
              i32.const 236
              i32.add
              local.get 4
              i32.const 152
              i32.add
              call $fn_2569
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              f32.load offset=152
              f32.const -0x1p+0 (;=-1;)
              f32.add
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              f32.load offset=156
              f32.const -0x1p+0 (;=-1;)
              f32.add
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              i32.eqz
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 1
              i32.const 1
              i32.sub
              i32.const 1
              i32.le_u
              if  ;; label = @6
                local.get 6
                i32.load8_u offset=21
                i32.const 128
                i32.and
                br_if 2 (;@4;)
                local.get 3
                i32.load
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 3
              i32.load
              br_if 1 (;@4;)
            end
            local.get 3
            i32.load offset=8
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.load offset=296
            local.tee 8
            i32.load offset=8
            local.tee 6
            if (result i32)  ;; label = @5
              local.get 6
              local.get 6
              i32.load
              i32.load offset=20
              call_indirect (type 1)
            else
              i32.const 0
            end
            i32.load8_s offset=4
            i32.const 2
            i32.lt_s
            local.get 8
            i32.load8_u offset=68
            i32.const 1
            i32.xor
            i32.and
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          i32.const 104
          i32.add
          local.tee 5
          local.get 0
          i32.const 304
          i32.add
          call $fn_2179
          local.get 4
          i32.const 160
          i32.add
          local.get 5
          call $fn_1568
          local.set 8
          local.get 5
          call $fn_728
          local.set 5
          local.get 0
          i32.load offset=20
          local.set 6
          local.get 0
          i32.load offset=24
          local.set 9
          local.get 4
          i32.const 52
          i32.add
          local.tee 7
          i64.const 0
          i64.store offset=4 align=4
          local.get 7
          i32.const 0
          i32.store
          local.get 7
          local.get 6
          i64.extend_i32_u
          local.get 9
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=12 align=4
          local.get 4
          i64.const 0
          i64.store offset=72
          local.get 7
          i32.load
          local.tee 9
          if  ;; label = @4
            local.get 9
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 4
          i32.const 80
          i32.add
          local.tee 6
          local.get 9
          i32.store
          local.get 6
          local.get 7
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 4
          local.get 4
          i64.load offset=64 align=4
          i64.store offset=92 align=4
          local.get 5
          local.get 4
          i64.load offset=72
          i64.store offset=4 align=4
          local.get 5
          i32.const 12
          i32.add
          local.tee 9
          local.get 6
          call $fn_390
          local.get 5
          local.get 4
          i64.load offset=92 align=4
          i64.store offset=24 align=4
          local.get 6
          call $fn_211
          drop
          local.get 7
          call $fn_211
          drop
          local.get 5
          local.get 8
          i32.store offset=40
          local.get 5
          local.get 0
          i32.const 236
          i32.add
          i32.store offset=36
          local.get 4
          local.get 2
          i64.load align=4
          local.tee 10
          i64.store offset=8
          local.get 4
          local.get 10
          i64.store offset=40
          local.get 5
          local.get 1
          local.get 4
          i32.const 8
          i32.add
          local.get 3
          local.get 0
          call $fn_2636
          local.get 5
          i32.const 916276
          i32.store
          local.get 9
          call $fn_211
          drop
          local.get 8
          call $fn_567
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.store8 offset=172
        local.get 4
        i32.const 0
        i32.store offset=168
        local.get 4
        i64.const 0
        i64.store offset=160 align=4
        local.get 4
        i32.const 872108
        v128.load align=4
        v128.store offset=176 align=4
        block  ;; label = @3
          local.get 0
          i32.load offset=296
          local.get 3
          local.get 0
          i32.const 236
          i32.add
          local.tee 3
          local.get 4
          i32.const 160
          i32.add
          local.tee 5
          call $fn_740
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 104
          i32.add
          i32.const 0
          local.get 7
          local.get 2
          i32.load
          i32.const 0
          i32.const 0
          i32.const 0
          i32.const 0
          call $via_vertices_make_2663
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 1
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 151
            i32.store offset=4
            local.get 2
            i32.const 44888
            i32.store
            i32.const 123213
            local.get 2
            call $fn_231
            unreachable
          end
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          local.get 4
          local.get 1
          i32.const 2
          i32.add
          i32.store8 offset=72
          local.get 0
          i32.load offset=296
          local.get 4
          local.get 4
          i32.load offset=104
          i32.store offset=36
          local.get 4
          i32.const 0
          i32.store offset=104
          local.get 0
          i32.const 304
          i32.add
          local.get 5
          local.get 3
          local.get 4
          i32.const 36
          i32.add
          local.get 4
          i32.const 72
          i32.add
          i32.const 0
          call $fn_6311
          block  ;; label = @4
            local.get 4
            i32.load offset=36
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
          local.get 4
          i32.load offset=104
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
        local.get 4
        i32.load offset=168
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=168
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=164
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=164
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 4
      i32.const 224
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 12419
  ;; Public source: skgpu::ganesh::Device::drawPaint(SkPaint const&) | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8129
  (func $fn_12419 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=280
    i32.load offset=16
    local.tee 3
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.const 48
      i32.add
      local.get 2
      i32.const 29631
      call $fn_236
      local.tee 3
      call $fn_352
      local.get 3
      call $fn_209
      drop
    end
    local.get 2
    i32.const 1
    i32.store8 offset=12
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i32.const 872108
    v128.load align=4
    v128.store offset=16 align=4
    local.get 0
    i32.load offset=296
    local.get 1
    local.get 0
    i32.const 236
    i32.add
    local.tee 1
    local.get 2
    call $fn_740
    if  ;; label = @1
      local.get 0
      i32.load offset=296
      local.get 0
      i32.const 304
      i32.add
      local.get 2
      local.get 1
      call $fn_2774
    end
    local.get 2
    i32.load offset=8
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.load offset=4
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=4
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12420
  ;; Public source: portable::cmplt_n_uints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 677
  (func $fn_12420 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.lt_u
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
  ;; Function 12421
  ;; Public source: skgpu::ganesh::Device::clipRegion(SkRegion const&, SkClipOp) | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8114
  (func $fn_12421 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=296
    i32.load offset=52
    i32.const 2
    i32.and
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=16
            i32.const 1
            i32.add
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=48 align=8
          local.get 3
          i32.const 65538
          i32.store offset=100
          local.get 0
          i32.const 304
          i32.add
          local.get 3
          i32.const 108
          i32.add
          i32.const 908636
          local.get 3
          i32.const 48
          i32.add
          local.get 4
          i32.const 0
          i32.ne
          local.get 2
          call $fn_2180
          local.tee 0
          call $fn_1838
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
          local.get 3
          i32.load8_u offset=100
          i32.const 4
          i32.ne
          br_if 2 (;@1;)
          local.get 3
          local.get 3
          i32.load8_u offset=52
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=103
          local.get 3
          i32.const 48
          i32.add
          call $fn_217
          drop
          br 2 (;@1;)
        end
        local.get 0
        f32.load offset=172
        local.set 6
        local.get 0
        f32.load offset=188
        local.set 7
        local.get 0
        f32.load offset=220
        local.set 8
        local.get 0
        f32.load offset=176
        local.set 9
        local.get 0
        f32.load offset=192
        local.set 10
        local.get 0
        f32.load offset=224
        local.set 11
        local.get 0
        f32.load offset=184
        local.set 12
        local.get 0
        f32.load offset=200
        local.set 13
        local.get 0
        f32.load offset=232
        local.set 14
        local.get 3
        i32.const 128
        i32.store offset=44
        local.get 3
        local.get 14
        f32.store offset=40
        local.get 3
        local.get 13
        f32.store offset=36
        local.get 3
        local.get 12
        f32.store offset=32
        local.get 3
        local.get 11
        f32.store offset=28
        local.get 3
        local.get 10
        f32.store offset=24
        local.get 3
        local.get 9
        f32.store offset=20
        local.get 3
        local.get 8
        f32.store offset=16
        local.get 3
        local.get 7
        f32.store offset=12
        local.get 3
        local.get 6
        f32.store offset=8
        local.get 3
        i32.const 65538
        i32.store offset=100
        local.get 3
        local.get 1
        v128.load align=4
        f32x4.convert_i32x4_s
        v128.store offset=48
        local.get 0
        i32.const 304
        i32.add
        local.get 3
        i32.const 108
        i32.add
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        i32.const 48
        i32.add
        local.get 4
        i32.const 0
        i32.ne
        local.get 2
        call $fn_2180
        local.tee 0
        call $fn_1838
        local.get 0
        i32.load8_u offset=52
        i32.const 4
        i32.eq
        if  ;; label = @3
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
        local.get 3
        i32.load8_u offset=100
        i32.const 4
        i32.ne
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        i32.load8_u offset=52
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.store8 offset=103
        local.get 3
        i32.const 48
        i32.add
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.const 48
      i32.add
      local.tee 5
      local.get 1
      call $fn_3588
      local.get 0
      f32.load offset=172
      local.set 6
      local.get 0
      f32.load offset=188
      local.set 7
      local.get 0
      f32.load offset=220
      local.set 8
      local.get 0
      f32.load offset=176
      local.set 9
      local.get 0
      f32.load offset=192
      local.set 10
      local.get 0
      f32.load offset=224
      local.set 11
      local.get 0
      f32.load offset=184
      local.set 12
      local.get 0
      f32.load offset=200
      local.set 13
      local.get 0
      f32.load offset=232
      local.set 14
      local.get 3
      i32.const 128
      i32.store offset=144
      local.get 3
      local.get 14
      f32.store offset=140
      local.get 3
      local.get 13
      f32.store offset=136
      local.get 3
      local.get 12
      f32.store offset=132
      local.get 3
      local.get 11
      f32.store offset=128
      local.get 3
      local.get 10
      f32.store offset=124
      local.get 3
      local.get 9
      f32.store offset=120
      local.get 3
      local.get 8
      f32.store offset=116
      local.get 3
      local.get 7
      f32.store offset=112
      local.get 3
      local.get 6
      f32.store offset=108
      local.get 0
      i32.const 304
      i32.add
      local.get 3
      i32.const 108
      i32.add
      local.get 5
      local.get 4
      i32.const 0
      i32.ne
      local.get 2
      call $fn_6219
      local.get 5
      call $fn_217
      drop
    end
    local.get 3
    i32.const 288
    i32.add
    global.set 0)
  ;; Function 12422
  ;; Public source: skgpu::ganesh::Device::clipPath(SkPath const&, SkClipOp, bool) | src/gpu/ganesh/Device.cpp | match: exact
  ;; Initial table slot: 8113
  (func $fn_12422 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.const 304
    i32.add
    local.get 0
    i32.const 236
    i32.add
    local.get 1
    local.get 3
    local.get 2
    call $fn_6219)
  ;; Function 12423
  ;; Initial table slot: 8157
  (func $fn_12423 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=280
      local.tee 6
      local.get 6
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=20
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=296
      local.get 4
      i32.const 20
      i32.add
      local.get 4
      i32.const 56
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_657
      local.tee 5
      local.get 1
      i32.load
      local.get 1
      i32.load offset=4
      call $fn_742
      local.set 1
      local.get 5
      call $fn_251
      local.get 4
      local.get 3
      i32.store offset=16
      local.get 4
      local.get 2
      i32.store offset=12
      local.get 4
      local.get 4
      i64.load offset=12 align=4
      i64.store
      local.get 6
      local.get 1
      local.get 4
      call $fn_6150
      local.set 8
      block  ;; label = @2
        local.get 1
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
        i32.load offset=4
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.get 2
          call_indirect (type 2)
        end
        local.get 0
        call $free
      end
      local.get 1
      i32.const 8
      i32.add
      call $fn_251
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0
    local.get 8)
  ;; Function 12424
  ;; Initial table slot: 8156
  (func $fn_12424 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=280
      local.tee 6
      local.get 6
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=20
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=24
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=296
      local.get 4
      i32.const 20
      i32.add
      local.get 4
      i32.const 56
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_657
      local.tee 5
      local.get 1
      i32.load
      local.get 1
      i32.load offset=4
      call $fn_742
      local.set 1
      local.get 5
      call $fn_251
      local.get 4
      local.get 3
      i32.store offset=16
      local.get 4
      local.get 2
      i32.store offset=12
      local.get 4
      local.get 4
      i64.load offset=12 align=4
      i64.store
      local.get 6
      local.get 1
      local.get 4
      call $fn_1068
      local.set 8
      block  ;; label = @2
        local.get 1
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
        i32.load offset=4
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.get 2
          call_indirect (type 2)
        end
        local.get 0
        call $free
      end
      local.get 1
      i32.const 8
      i32.add
      call $fn_251
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0
    local.get 8)
  ;; Function 12425
  ;; Initial table slot: 8106
  (func $fn_12425 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 304
    i32.add
    call $fn_2765
    drop
    local.get 0
    i32.load offset=296
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=296
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_880
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=280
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
    i32.const 937960
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop
    local.get 0
    call $free)
  ;; Function 12426
  ;; Initial table slot: 8105
  (func $fn_12426 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 304
    i32.add
    call $fn_2765
    drop
    local.get 0
    i32.load offset=296
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=296
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_880
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=280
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
    i32.const 937960
    i32.store
    local.get 0
    i32.const 8
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 12427
  ;; Initial table slot: 8154
  (func $fn_12427 (type 78) (param i32 i32 i32 i32 f32) (result i32)
    (local f32 f32 f32 i32 i32 i32 i32 i32 i64 f64 f64)
    global.get 0
    i32.const 416
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i64.load offset=268 align=4
    i64.store offset=400
    local.get 3
    local.get 0
    v128.load offset=252 align=4
    v128.store offset=384 align=8
    local.get 3
    local.get 0
    v128.load offset=236 align=4
    v128.store offset=368 align=8
    local.get 3
    i32.const 368
    i32.add
    call $fn_926
    if  ;; label = @1
      local.get 0
      i32.load offset=280
      local.set 9
      local.get 0
      i32.load offset=296
      local.set 10
      local.get 3
      i32.const 316
      i32.add
      local.get 2
      call $fn_286
      local.set 11
      local.get 3
      i32.const 0
      i32.store offset=312
      local.get 11
      local.get 3
      i32.const 312
      i32.add
      call $fn_602
      block  ;; label = @2
        local.get 3
        i32.load offset=312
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
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 304
      i32.add
      local.set 12
      local.get 3
      i32.const 1
      i32.store8 offset=292
      local.get 3
      i32.const 0
      i32.store offset=288
      local.get 3
      i64.const 0
      i64.store offset=280 align=4
      local.get 3
      i32.const 872064
      v128.load align=4
      v128.store offset=296 align=4
      local.get 10
      local.get 11
      local.get 3
      i32.const 368
      i32.add
      local.get 3
      i32.const 280
      i32.add
      call $fn_740
      drop
      block  ;; label = @2
        local.get 4
        f32.const 0x1.eb851ep-6 (;=0.03;)
        f32.le
        if  ;; label = @3
          block  ;; label = @4
            i32.const 1854540
            i32.atomic.load8_u
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            i32.const 1854540
            call $fn_215
            i32.eqz
            br_if 0 (;@4;)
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
          local.get 10
          local.get 12
          local.get 3
          i32.const 280
          i32.add
          i32.const 1
          local.get 3
          i32.const 368
          i32.add
          local.get 3
          i32.const 96
          i32.add
          local.get 1
          i32.const 6
          i32.const 1854484
          i32.const 1
          call $fn_2760
          local.tee 0
          call $fn_2183
          local.get 0
          i32.load offset=176
          if  ;; label = @4
            local.get 0
            i32.load offset=136
            local.tee 1
            local.get 0
            i32.const 140
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 1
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
          if  ;; label = @4
            local.get 0
            i32.const 124
            i32.add
            call $fn_217
            drop
          end
          local.get 0
          i32.load offset=108
          if  ;; label = @4
            local.get 0
            i32.load offset=84
            local.tee 1
            local.get 0
            i32.const 88
            i32.add
            i32.ne
            if  ;; label = @5
              local.get 1
              call $free_if_nonzero_208
            end
            local.get 0
            i32.const 0
            i32.store offset=108
            local.get 0
            i32.const 0
            i32.store offset=84
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=72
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
          i32.const 1
          local.set 8
          br 1 (;@2;)
        end
        local.get 3
        i32.const 96
        i32.add
        local.get 1
        local.get 3
        i32.const 368
        i32.add
        call $fn_1246
        block (result i32)  ;; label = @3
          local.get 3
          i32.load8_u offset=148
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.load offset=144
            local.tee 0
            i32.const 2
            i32.ne
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.eq
              br 2 (;@3;)
            end
            local.get 3
            f32.load offset=112
            local.get 3
            f32.load offset=116
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            local.set 8
          end
          i32.const 0
        end
        local.set 2
        i32.const 1
        local.set 0
        block  ;; label = @3
          local.get 1
          i32.load offset=48
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const 368
            i32.add
            call $fn_2069
            br_if 1 (;@3;)
          end
          local.get 2
          local.set 0
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=48
              i32.const 2
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              f32.load offset=16
              local.get 1
              f32.load offset=20
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 3
              i32.const 368
              i32.add
              call $fn_926
              local.get 8
              i32.or
              i32.or
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 0
            local.get 8
            i32.or
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          block (result i32)  ;; label = @4
            local.get 0
            if  ;; label = @5
              local.get 9
              i32.load offset=8
              i32.load offset=120
              i32.load offset=12
              local.set 0
              local.get 3
              block (result i32)  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 3
                  local.get 3
                  v128.load offset=96 align=4
                  v128.store offset=40 align=8
                  i32.const 1
                  br 1 (;@6;)
                end
                local.get 3
                i32.const 0
                i32.store8 offset=40
                i32.const 0
              end
              i32.store8 offset=56
              local.get 9
              local.get 0
              local.get 1
              local.get 3
              i32.const 40
              i32.add
              local.get 3
              i32.const 368
              i32.add
              local.get 4
              call $fn_6241
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 8
              if  ;; label = @6
                local.get 3
                local.get 3
                v128.load offset=96 align=4
                v128.store offset=40 align=8
                br 1 (;@5;)
              end
              local.get 1
              f32.load offset=4
              f64.promote_f32
              local.get 1
              f32.load offset=12
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              local.get 1
              f32.load
              f64.promote_f32
              local.get 1
              f32.load offset=8
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
              local.set 15
              local.get 3
              i32.load offset=404
              local.tee 0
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
                local.get 3
                f32.load offset=400
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 3
                f32.load offset=396
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 3
                f32.load offset=392
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 0
                i32.store offset=404
              end
              f32.demote_f64
              local.set 5
              local.get 15
              f32.demote_f64
              local.set 6
              block  ;; label = @6
                local.get 0
                i32.const 8
                i32.and
                if  ;; label = @7
                  local.get 3
                  local.get 6
                  i32.reinterpret_f32
                  i64.extend_i32_u
                  local.get 5
                  i32.reinterpret_f32
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  local.tee 13
                  i64.store offset=16
                  local.get 3
                  local.get 13
                  i64.store offset=40
                  local.get 3
                  i32.const 88
                  i32.add
                  local.get 3
                  i32.const 368
                  i32.add
                  local.get 3
                  i32.const 16
                  i32.add
                  call $fn_377
                  br 1 (;@6;)
                end
                local.get 3
                local.get 3
                f32.load offset=376
                local.get 3
                f32.load offset=368
                local.get 6
                f32.mul
                local.get 3
                f32.load offset=372
                local.get 5
                f32.mul
                f32.add
                f32.add
                f32.store offset=88
                local.get 3
                local.get 3
                f32.load offset=388
                local.get 3
                f32.load offset=380
                local.get 6
                f32.mul
                local.get 3
                f32.load offset=384
                local.get 5
                f32.mul
                f32.add
                f32.add
                f32.store offset=92
              end
              local.get 1
              f32.load
              local.set 5
              local.get 1
              f32.load offset=8
              local.set 6
              local.get 3
              i32.const 0
              i32.store offset=408
              local.get 3
              local.get 6
              local.get 5
              f32.sub
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              f32.store offset=412
              local.get 3
              i32.const 1
              i32.store offset=28
              local.get 3
              local.get 3
              i32.const 408
              i32.add
              local.tee 0
              i64.extend_i32_u
              i64.const 4294967296
              i64.or
              local.tee 13
              i64.store offset=8
              local.get 3
              local.get 13
              i64.store offset=40
              local.get 3
              local.get 0
              i32.store offset=24
              local.get 3
              local.get 3
              i64.load offset=24 align=4
              i64.store
              local.get 3
              i32.const 368
              i32.add
              local.get 3
              i32.const 8
              i32.add
              local.get 3
              call $via_picture_recorder_finish_587
              local.get 3
              local.get 3
              f32.load offset=408
              local.get 3
              f32.load offset=412
              call $fn_330
              local.tee 5
              local.get 3
              f32.load offset=92
              local.tee 6
              f32.add
              f32.store offset=52
              local.get 3
              local.get 5
              local.get 3
              f32.load offset=88
              local.tee 7
              f32.add
              f32.store offset=48
              local.get 3
              local.get 6
              local.get 5
              f32.sub
              f32.store offset=44
              local.get 3
              local.get 7
              local.get 5
              f32.sub
              f32.store offset=40
            end
            local.get 9
            local.get 3
            i32.const 40
            i32.add
            local.get 4
            call $fn_6242
          end
          local.tee 0
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 8
            br 2 (;@2;)
          end
          local.get 3
          local.get 1
          v128.load align=4
          v128.store offset=40 align=8
          local.get 3
          i32.load offset=404
          local.tee 1
          i32.const 128
          i32.and
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.const 368
            i32.add
            call $fn_252
            local.tee 1
            i32.store offset=404
          end
          block  ;; label = @4
            block (result f32)  ;; label = @5
              local.get 1
              i32.const 12
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 3
                f32.load offset=368
                f32.abs
                local.set 5
                local.get 3
                f32.load offset=384
                f32.abs
                br 1 (;@5;)
              end
              i32.const 0
              local.set 8
              local.get 3
              i32.const 368
              i32.add
              local.get 3
              i32.const 24
              i32.add
              i32.const 0
              call $fn_1534
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              f32.load offset=24
              local.set 5
              local.get 3
              f32.load offset=28
            end
            local.set 6
            local.get 3
            i32.load offset=288
            local.set 1
            local.get 3
            local.get 0
            i32.store offset=288
            local.get 3
            local.get 3
            f32.load offset=40
            local.get 4
            f32.const 0x1.8p+1 (;=3;)
            f32.mul
            local.tee 4
            local.get 5
            f32.div
            local.tee 5
            f32.sub
            f32.store offset=40
            local.get 3
            local.get 3
            f32.load offset=44
            local.get 4
            local.get 6
            f32.div
            local.tee 4
            f32.sub
            f32.store offset=44
            local.get 3
            local.get 5
            local.get 3
            f32.load offset=48
            f32.add
            f32.store offset=48
            local.get 3
            local.get 4
            local.get 3
            f32.load offset=52
            f32.add
            f32.store offset=52
            local.get 1
            if  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 3
            i32.const 0
            i32.store8 offset=292
            local.get 10
            local.get 12
            local.get 3
            i32.const 280
            i32.add
            i32.const 0
            local.get 3
            i32.const 368
            i32.add
            local.get 3
            i32.const 40
            i32.add
            i32.const 0
            call $fn_1598
            i32.const 1
            local.set 8
            br 2 (;@2;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=404
        local.tee 0
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.const 368
          i32.add
          call $fn_252
          local.tee 0
          i32.store offset=404
        end
        i32.const 0
        local.set 8
        local.get 0
        i32.const 16
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load8_u offset=148
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 96
        i32.add
        local.tee 0
        call $fn_5876
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 40
        i32.add
        local.tee 2
        local.get 3
        i32.const 368
        i32.add
        call $fn_303
        local.get 3
        i32.load8_u offset=80
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 9
        local.get 2
        local.get 4
        call $fn_692
        local.tee 5
        local.get 4
        local.get 1
        local.get 0
        call $fn_6240
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        v128.load align=4
        v128.store offset=24 align=8
        local.get 3
        local.get 5
        f32.const 0x1.8p+1 (;=3;)
        f32.mul
        local.tee 4
        local.get 3
        f32.load offset=32
        f32.add
        f32.store offset=32
        local.get 3
        i32.load offset=288
        local.set 0
        local.get 3
        local.get 2
        i32.store offset=288
        local.get 3
        local.get 3
        f32.load offset=24
        local.get 4
        f32.sub
        f32.store offset=24
        local.get 3
        local.get 3
        f32.load offset=28
        local.get 4
        f32.sub
        f32.store offset=28
        local.get 3
        local.get 4
        local.get 3
        f32.load offset=36
        f32.add
        f32.store offset=36
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 3
        i32.const 0
        i32.store8 offset=292
        local.get 10
        local.get 12
        local.get 3
        i32.const 280
        i32.add
        i32.const 0
        local.get 3
        i32.const 368
        i32.add
        local.get 3
        i32.const 24
        i32.add
        i32.const 0
        call $fn_1598
        i32.const 1
        local.set 8
      end
      local.get 3
      i32.load offset=288
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=288
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=284
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=284
      local.get 0
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 11
      call $fn_249
      drop
    end
    local.get 3
    i32.const 416
    i32.add
    global.set 0
    local.get 8)
  ;; Function 12428
  ;; Public source: portable::cmplt_imm_uint(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 676
  (func $fn_12428 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    i32x4.lt_u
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
  ;; Function 12429
  ;; Initial table slot: 8147
  (func $fn_12429 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 v128 i64)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 7
    i32.store offset=168
    local.get 8
    local.get 1
    i32.store offset=172
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          v128.load offset=4 align=4
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          i32x4.ne
          v128.any_true
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=20
          br_if 0 (;@3;)
          local.get 5
          i32.load
          br_if 0 (;@3;)
          local.get 5
          i32.load8_u offset=4
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=20
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 8
          local.get 6
          i32.store offset=164
          local.get 8
          i32.const 0
          i32.store8 offset=160
          local.get 8
          i32.const 0
          i32.store8 offset=108
          local.get 6
          local.set 1
          local.get 8
          i32.load offset=172
          local.tee 7
          local.get 9
          i32.const 52
          i32.mul
          local.tee 11
          i32.add
          f32.load offset=40
          f32.const 0x1p+0 (;=1;)
          f32.ne
          if  ;; label = @4
            local.get 1
            f32.load offset=36
            local.set 20
            local.get 8
            local.get 8
            i32.const 108
            i32.add
            local.get 1
            call $fn_286
            local.tee 1
            i32.store offset=164
            local.get 8
            i32.const 1
            i32.store8 offset=160
            local.get 1
            f32.const 0x1p+0 (;=1;)
            local.get 20
            local.get 8
            i32.load offset=172
            local.get 11
            i32.add
            f32.load offset=40
            f32.mul
            local.tee 20
            local.get 20
            f32.const 0x1p+0 (;=1;)
            f32.gt
            select
            local.tee 20
            f32.const 0x0p+0 (;=0;)
            local.get 20
            f32.const 0x0p+0 (;=0;)
            f32.gt
            select
            f32.store offset=36
            local.get 8
            i32.load offset=172
            local.set 7
            local.get 8
            i32.load offset=164
            local.set 1
          end
          local.get 0
          local.get 7
          local.get 11
          i32.add
          local.tee 7
          i32.load
          local.get 7
          i32.const 4
          i32.add
          local.get 7
          i32.const 20
          i32.add
          local.get 3
          local.get 16
          i32.const 3
          i32.shl
          i32.add
          i32.const 0
          local.get 7
          i32.load8_u offset=48
          select
          local.get 7
          i32.load offset=44
          local.get 4
          local.get 7
          i32.load offset=36
          local.tee 7
          i32.const 40
          i32.mul
          i32.add
          i32.const 0
          local.get 7
          i32.const 0
          i32.ge_s
          select
          local.get 5
          local.get 1
          local.get 8
          i32.load offset=168
          call $fn_3745
          local.get 8
          i32.load offset=172
          local.get 11
          i32.add
          i32.load8_u offset=48
          i32.const 2
          i32.shl
          i32.const 4
          i32.and
          local.get 8
          i32.load8_u offset=160
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 8
            i32.const 108
            i32.add
            call $fn_249
            drop
          end
          local.get 16
          i32.add
          local.set 16
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 8
      local.get 5
      i32.load offset=16
      i32.const 0
      i32.ne
      i32.store offset=104
      local.get 8
      local.get 6
      call $fn_1739
      i32.store offset=100
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 56512728
            i32.ge_u
            br_if 1 (;@3;)
            local.get 2
            i32.const 76
            i32.mul
            local.tee 11
            i32.const 4
            i32.add
            call $allocate_or_abort_207
            local.tee 1
            local.get 2
            i32.store
            local.get 1
            i32.const 4
            i32.add
            local.tee 9
            local.set 7
            local.get 11
            i32.const 76
            i32.sub
            local.tee 13
            i32.const 76
            i32.div_u
            local.tee 1
            i32.const 3
            i32.and
            i32.const 3
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.add
              i32.const 3
              i32.and
              local.set 12
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 7
                i32.const 12816
                i32.store16 offset=8
                local.get 7
                i64.const 0
                i64.store align=4
                local.get 7
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=4
                local.get 7
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=32 align=4
                local.get 7
                i32.const 76
                i32.add
                local.set 7
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 13
            i32.const 228
            i32.lt_u
            br_if 0 (;@4;)
            local.get 9
            local.get 11
            i32.add
            local.set 1
            loop  ;; label = @5
              local.get 7
              i32.const 12816
              i32.store16 offset=8
              local.get 7
              i64.const 0
              i64.store align=4
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 7
              i32.const 12816
              i32.store16 offset=84
              local.get 7
              i64.const 0
              i64.store offset=76 align=4
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=92 align=4
              local.get 7
              i32.const 12816
              i32.store16 offset=160
              local.get 7
              i64.const 0
              i64.store offset=152 align=4
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=168 align=4
              local.get 7
              i64.const 0
              i64.store offset=228 align=4
              local.get 7
              i32.const 12816
              i32.store16 offset=236
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=244 align=4
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=32 align=4
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=108 align=4
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=184 align=4
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=260 align=4
              local.get 7
              i32.const 304
              i32.add
              local.tee 7
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 8
          local.get 2
          i32.store offset=96
          local.get 8
          local.get 9
          i32.store offset=92
          local.get 8
          i32.const 0
          i32.store offset=88
          local.get 8
          i32.const 0
          i32.store offset=84
          local.get 8
          i32.const 0
          i32.store offset=80
          local.get 8
          local.get 8
          i32.const 168
          i32.add
          i32.store offset=76
          local.get 8
          local.get 8
          i32.const 100
          i32.add
          i32.store offset=72
          local.get 8
          local.get 8
          i32.const 104
          i32.add
          i32.store offset=68
          local.get 8
          local.get 8
          i32.const 80
          i32.add
          i32.store offset=64
          local.get 8
          local.get 8
          i32.const 92
          i32.add
          i32.store offset=60
          local.get 8
          local.get 8
          i32.const 88
          i32.add
          i32.store offset=52
          local.get 8
          local.get 8
          i32.const 172
          i32.add
          i32.store offset=48
          local.get 8
          local.get 8
          i32.const 84
          i32.add
          i32.store offset=44
          local.get 8
          local.get 0
          i32.store offset=56
          local.get 0
          i32.load offset=272
          local.tee 7
          i32.const 192
          i32.and
          i32.const 128
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 15
            i32.const 15
            i32.const 15
            i32.const 192
            local.get 0
            f32.load offset=268
            f32.const 0x1p+0 (;=1;)
            f32.ne
            select
            local.get 0
            f32.load offset=264
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.get 0
            f32.load offset=260
            f32.const 0x0p+0 (;=0;)
            f32.ne
            select
            local.tee 7
            i32.store offset=272
          end
          local.get 7
          i32.const 8
          i32.and
          i32.const 3
          i32.shr_u
          local.set 13
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.const 52
            i32.mul
            local.tee 11
            local.get 8
            i32.load offset=172
            i32.add
            local.tee 7
            i32.load8_u offset=48
            local.set 17
            block  ;; label = @5
              block  ;; label = @6
                local.get 7
                f32.load offset=4
                local.get 7
                f32.load offset=12
                f32.le
                if  ;; label = @7
                  local.get 7
                  f32.load offset=8
                  local.get 7
                  f32.load offset=16
                  f32.le
                  br_if 1 (;@6;)
                end
                local.get 8
                i32.const 44
                i32.add
                local.get 1
                i32.const 1
                i32.add
                local.get 13
                i32.const 1
                i32.and
                call $fn_2761
                br 1 (;@5;)
              end
              local.get 3
              local.get 16
              i32.const 3
              i32.shl
              i32.add
              i32.const 0
              local.get 17
              select
              local.set 18
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.load
                  local.tee 9
                  local.get 9
                  i32.load
                  i32.load offset=108
                  call_indirect (type 1)
                  i32.const 6
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 9
                  i32.load
                  i32.load offset=108
                  call_indirect (type 1)
                  i32.const 8
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const 108
                  i32.add
                  local.get 0
                  i32.load offset=280
                  local.get 9
                  i32.const 0
                  local.get 0
                  call $fn_1593
                  call $fn_935
                  local.get 8
                  i32.load16_u offset=116
                  local.set 7
                  local.get 8
                  i32.load offset=112
                  local.set 19
                  local.get 8
                  i32.load offset=108
                  local.set 15
                  local.get 9
                  i32.load offset=12
                  local.tee 12
                  i32.const 30
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  i32.const 9437186
                  local.get 12
                  i32.shr_u
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    local.get 7
                    i32.const 4
                    i32.shr_u
                    i32.const 3840
                    i32.and
                    local.get 7
                    i32.const 8
                    i32.shr_u
                    i32.const 240
                    i32.and
                    local.get 7
                    i32.const -4096
                    i32.and
                    local.get 7
                    i32.const 61440
                    i32.and
                    i32.const 12
                    i32.shr_u
                    i32.or
                    i32.or
                    i32.or
                    local.set 7
                  end
                  local.get 15
                  br_if 1 (;@6;)
                end
                local.get 8
                i32.const 44
                i32.add
                local.get 1
                i32.const 1
                i32.add
                local.get 13
                i32.const 1
                i32.and
                call $fn_2761
                local.get 8
                local.get 6
                i32.store offset=164
                local.get 8
                i32.const 0
                i32.store8 offset=160
                local.get 8
                i32.const 0
                i32.store8 offset=108
                local.get 6
                local.set 7
                local.get 8
                i32.load offset=172
                local.tee 12
                local.get 11
                i32.add
                f32.load offset=40
                f32.const 0x1p+0 (;=1;)
                f32.ne
                if  ;; label = @7
                  local.get 7
                  f32.load offset=36
                  local.set 20
                  local.get 8
                  local.get 8
                  i32.const 108
                  i32.add
                  local.get 7
                  call $fn_286
                  local.tee 7
                  i32.store offset=164
                  local.get 8
                  i32.const 1
                  i32.store8 offset=160
                  local.get 7
                  f32.const 0x1p+0 (;=1;)
                  local.get 20
                  local.get 8
                  i32.load offset=172
                  local.get 11
                  i32.add
                  f32.load offset=40
                  f32.mul
                  local.tee 20
                  local.get 20
                  f32.const 0x1p+0 (;=1;)
                  f32.gt
                  select
                  local.tee 20
                  f32.const 0x0p+0 (;=0;)
                  local.get 20
                  f32.const 0x0p+0 (;=0;)
                  f32.gt
                  select
                  f32.store offset=36
                  local.get 8
                  i32.load offset=172
                  local.set 12
                  local.get 8
                  i32.load offset=164
                  local.set 7
                end
                local.get 0
                local.get 9
                local.get 11
                local.get 12
                i32.add
                local.tee 9
                i32.const 4
                i32.add
                local.get 9
                i32.const 20
                i32.add
                local.get 18
                local.get 9
                i32.load offset=44
                local.get 4
                local.get 9
                i32.load offset=36
                local.tee 9
                i32.const 40
                i32.mul
                i32.add
                i32.const 0
                local.get 9
                i32.const 0
                i32.ge_s
                select
                local.get 5
                local.get 7
                local.get 8
                i32.load offset=168
                call $fn_3745
                local.get 8
                i32.load8_u offset=160
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
                local.get 8
                i32.const 108
                i32.add
                call $fn_249
                drop
                br 1 (;@5;)
              end
              local.get 1
              local.get 8
              i32.load offset=96
              i32.ge_u
              br_if 2 (;@3;)
              local.get 1
              i32.const 76
              i32.mul
              local.tee 12
              local.get 8
              i32.load offset=92
              i32.add
              local.tee 14
              i32.load
              local.set 10
              local.get 14
              local.get 15
              i32.store
              block  ;; label = @6
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 10
                local.get 10
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 14
              local.get 7
              i32.store16 offset=8
              local.get 14
              local.get 19
              i32.store offset=4
              local.get 9
              i32.load offset=16
              local.set 10
              local.get 1
              local.get 8
              i32.load offset=96
              i32.ge_u
              br_if 2 (;@3;)
              local.get 8
              i32.load offset=92
              local.get 12
              i32.add
              local.tee 7
              local.get 10
              i32.store offset=12
              local.get 7
              local.get 8
              i32.load offset=172
              local.tee 15
              local.get 11
              i32.add
              local.tee 10
              v128.load offset=4 align=4
              v128.store offset=16 align=4
              local.get 10
              v128.load offset=20 align=4
              local.set 24
              local.get 7
              local.get 18
              i32.store offset=48
              local.get 7
              local.get 24
              v128.store offset=32 align=4
              local.get 7
              local.get 4
              local.get 10
              i32.load offset=36
              local.tee 7
              i32.const 40
              i32.mul
              i32.add
              local.tee 10
              i32.const 0
              local.get 7
              i32.const 0
              i32.ge_s
              select
              local.tee 14
              i32.store offset=52
              local.get 14
              if  ;; label = @6
                local.get 14
                i32.load offset=36
                local.tee 7
                i32.const 192
                i32.and
                i32.const 128
                i32.eq
                if  ;; label = @7
                  local.get 14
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
                  local.tee 7
                  i32.store offset=36
                  local.get 8
                  i32.load offset=172
                  local.set 15
                end
                local.get 7
                i32.const 8
                i32.and
                i32.const 3
                i32.shr_u
                local.get 13
                i32.or
                local.set 13
              end
              local.get 8
              local.get 6
              v128.load offset=24 align=4
              v128.store offset=24 align=8
              local.get 11
              local.get 15
              i32.add
              f32.load offset=40
              local.set 20
              local.get 9
              i32.load offset=12
              local.tee 7
              i32.const 29
              i32.gt_u
              br_if 2 (;@3;)
              block (result f32)  ;; label = @6
                i32.const 1
                local.get 7
                i32.shl
                i32.const 1064304637
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=296
                  local.set 7
                  local.get 8
                  local.get 8
                  i64.load offset=32
                  i64.store offset=184
                  local.get 8
                  local.get 20
                  local.get 8
                  f32.load offset=188
                  f32.mul
                  f32.store offset=188
                  local.get 8
                  local.get 8
                  i64.load offset=184
                  i64.store offset=16
                  local.get 8
                  local.get 8
                  i64.load offset=24
                  local.tee 25
                  i64.store offset=176
                  local.get 8
                  local.get 25
                  i64.store offset=8
                  local.get 8
                  i32.const 108
                  i32.add
                  local.get 8
                  i32.const 8
                  i32.add
                  local.get 7
                  i32.const 20
                  i32.add
                  call $fn_3720
                  local.get 8
                  f32.load offset=120
                  local.tee 20
                  local.get 8
                  f32.load offset=116
                  f32.mul
                  local.set 21
                  local.get 20
                  local.get 8
                  f32.load offset=112
                  f32.mul
                  local.set 22
                  local.get 8
                  f32.load offset=108
                  local.get 20
                  f32.mul
                  br 1 (;@6;)
                end
                local.get 8
                local.get 8
                v128.load offset=24 align=8
                v128.store offset=176 align=8
                f32.const 0x1p+0 (;=1;)
                local.get 20
                local.get 8
                f32.load offset=188
                f32.mul
                local.tee 20
                f32.const 0x0p+0 (;=0;)
                local.get 20
                f32.const 0x0p+0 (;=0;)
                f32.gt
                select
                local.get 20
                f32.const 0x1p+0 (;=1;)
                f32.gt
                select
                local.tee 20
                local.set 21
                local.get 20
                local.tee 22
              end
              local.set 23
              local.get 1
              local.get 8
              i32.load offset=96
              local.tee 10
              i32.ge_u
              br_if 2 (;@3;)
              local.get 8
              i32.load offset=92
              local.tee 14
              local.get 12
              i32.add
              local.tee 9
              local.get 20
              f32.store offset=68
              local.get 9
              local.get 21
              f32.store offset=64
              local.get 9
              local.get 22
              f32.store offset=60
              local.get 9
              local.get 23
              f32.store offset=56
              local.get 9
              local.get 8
              i32.load offset=172
              local.get 11
              i32.add
              i32.load offset=44
              i32.store offset=72
              local.get 8
              i32.load offset=84
              local.tee 7
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=88
                local.tee 7
                local.get 10
                i32.ge_u
                br_if 3 (;@3;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.load
                    local.get 14
                    local.get 7
                    i32.const 76
                    i32.mul
                    i32.add
                    i32.load
                    call $fn_6125
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 8
                    i32.load offset=96
                    local.tee 7
                    i32.ge_u
                    br_if 5 (;@3;)
                    local.get 7
                    local.get 8
                    i32.load offset=88
                    local.tee 9
                    i32.le_u
                    br_if 5 (;@3;)
                    local.get 8
                    i32.load offset=92
                    local.tee 7
                    local.get 12
                    i32.add
                    i32.load16_u offset=8
                    local.get 7
                    local.get 9
                    i32.const 76
                    i32.mul
                    i32.add
                    i32.load16_u offset=8
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=172
                    local.get 11
                    i32.add
                    i32.load
                    local.tee 7
                    i32.load offset=16
                    local.get 8
                    i32.load offset=172
                    local.get 8
                    i32.load offset=88
                    i32.const 52
                    i32.mul
                    i32.add
                    i32.load
                    local.tee 15
                    i32.load offset=16
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load offset=8
                    local.get 15
                    i32.load offset=8
                    call $via_image_reinterpret_color_space_1028
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 44
                  i32.add
                  local.get 1
                  local.get 13
                  i32.const 1
                  i32.and
                  call $fn_2761
                end
                local.get 8
                i32.load offset=84
                local.set 7
              end
              local.get 8
              local.get 7
              i32.const 1
              i32.add
              i32.store offset=84
              local.get 7
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.sub
                local.tee 7
                local.get 8
                i32.load offset=96
                local.tee 9
                i32.ge_u
                br_if 3 (;@3;)
                local.get 1
                local.get 9
                i32.ge_u
                br_if 3 (;@3;)
                local.get 8
                i32.load offset=92
                local.tee 9
                local.get 7
                i32.const 76
                i32.mul
                i32.add
                i32.load
                local.get 9
                local.get 12
                i32.add
                i32.load
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 8
              local.get 8
              i32.load offset=80
              i32.const 1
              i32.add
              i32.store offset=80
            end
            local.get 16
            local.get 17
            i32.const 2
            i32.shl
            i32.add
            local.set 16
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 8
      i32.const 44
      i32.add
      local.get 2
      local.get 13
      i32.const 1
      i32.and
      call $fn_2761
      local.get 8
      i32.load offset=92
      local.set 0
      local.get 8
      i32.const 0
      i32.store offset=92
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.const 4
        i32.sub
        local.tee 3
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 76
        i32.mul
        i32.add
        local.set 7
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const 76
          i32.sub
          local.tee 7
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
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 7
            i32.const 76
            i32.sub
            i32.load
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
            i32.load offset=4
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 7
            i32.const 152
            i32.sub
            local.tee 7
            i32.load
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
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 0
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      call $free
    end
    local.get 8
    i32.const 192
    i32.add
    global.set 0)
  ;; Function 12430
  ;; Initial table slot: 8153
  (func $fn_12430 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 f32 f32)
    global.get 0
    i32.const 512
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 0
    i64.load offset=268 align=4
    i64.store offset=376
    local.get 5
    local.get 0
    v128.load offset=252 align=4
    v128.store offset=360 align=8
    local.get 5
    local.get 0
    v128.load offset=236 align=4
    v128.store offset=344 align=8
    local.get 5
    i32.const 300
    i32.add
    local.get 5
    i32.const 344
    i32.add
    call $fn_303
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=340
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 288
      i32.add
      local.get 0
      i32.load offset=280
      local.get 1
      call $fn_6226
      local.get 5
      i32.load offset=288
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 244
      i32.add
      local.tee 6
      local.get 2
      call $fn_303
      block  ;; label = @2
        local.get 5
        i32.load8_u offset=284
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i64.load offset=376
        i64.store offset=232
        local.get 5
        local.get 5
        v128.load offset=360 align=8
        v128.store offset=216 align=8
        local.get 5
        local.get 5
        v128.load offset=344 align=8
        v128.store offset=200 align=8
        local.get 5
        i32.const 200
        i32.add
        local.tee 7
        local.get 6
        call $fn_545
        drop
        local.get 7
        local.get 1
        i32.load offset=8
        f32.convert_i32_s
        local.get 1
        i32.load offset=12
        f32.convert_i32_s
        call $fn_397
        local.get 5
        local.get 1
        v128.load offset=8 align=4
        f32x4.convert_i32x4_s
        v128.store offset=176
        local.get 0
        i32.load offset=280
        local.get 5
        local.get 5
        i32.load16_u offset=296
        i32.store16 offset=172
        local.get 5
        i64.load offset=288 align=4
        local.set 11
        local.get 5
        i32.const 0
        i32.store offset=288
        local.get 5
        local.get 11
        i64.store offset=164 align=4
        local.get 1
        i32.load offset=36
        local.set 8
        local.get 5
        i64.const 12884901891
        i64.store offset=152
        local.get 5
        local.get 3
        v128.load offset=8 align=4
        v128.store offset=32 align=8
        local.get 3
        i64.load align=4
        local.set 11
        local.get 5
        i64.const 12884901891
        i64.store offset=16
        local.get 5
        local.get 11
        i64.store offset=24
        local.get 5
        i32.const 164
        i32.add
        local.get 8
        local.get 5
        i32.const 24
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 7
        local.get 5
        i32.const 176
        i32.add
        local.tee 3
        local.get 3
        call $fn_3746
        block  ;; label = @3
          local.get 5
          i32.load offset=164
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
        local.get 5
        i32.const 13107
        i32.store16 offset=404
        local.get 5
        i32.const 404
        i32.add
        call $fn_2820
        local.set 6
        local.get 0
        i32.load offset=296
        local.set 7
        local.get 5
        i32.const 1
        i32.store8 offset=132
        local.get 5
        i32.const 0
        i32.store offset=128
        local.get 5
        i64.const 0
        i64.store offset=120 align=4
        local.get 5
        i32.const 872064
        v128.load align=4
        v128.store offset=136 align=4
        local.get 7
        local.get 4
        local.get 5
        i32.const 344
        i32.add
        local.get 5
        i32.const 120
        i32.add
        call $fn_740
        drop
        local.get 5
        i32.load offset=128
        local.set 3
        local.get 5
        local.get 6
        i32.store offset=128
        local.get 3
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 5
        i32.const 0
        i32.store8 offset=132
        local.get 0
        i32.load offset=296
        i32.load offset=52
        local.set 3
        local.get 4
        i32.load offset=48
        local.set 4
        local.get 5
        i64.const 69784829952
        i64.store offset=112
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=96
        local.get 5
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=80
        local.get 5
        i32.const 80
        i32.add
        local.tee 6
        local.get 5
        i32.const 300
        i32.add
        local.get 2
        call $fn_406
        local.get 1
        i32.load offset=8
        local.set 2
        local.get 1
        i32.load offset=16
        local.set 8
        local.get 1
        i32.load offset=12
        local.set 9
        local.get 1
        i32.load offset=20
        local.set 10
        local.get 5
        i32.const 4
        i32.store offset=400
        local.get 5
        i32.const 4
        i32.store offset=392
        local.get 5
        local.get 5
        i32.const 48
        i32.add
        local.tee 1
        i32.store offset=396
        local.get 5
        local.get 10
        local.get 9
        i32.sub
        f32.convert_i32_s
        local.tee 12
        f32.store offset=424
        local.get 5
        local.get 8
        local.get 2
        i32.sub
        f32.convert_i32_s
        local.tee 13
        f32.store offset=420
        local.get 5
        i64.const 0
        i64.store offset=404 align=4
        local.get 5
        local.get 12
        f32.store offset=432
        local.get 5
        i32.const 0
        i32.store offset=428
        local.get 5
        i32.const 0
        i32.store offset=416
        local.get 5
        local.get 13
        f32.store offset=412
        local.get 5
        local.get 5
        i64.load offset=396 align=4
        i64.store offset=8
        local.get 5
        local.get 5
        i32.const 404
        i32.add
        local.tee 2
        i32.store offset=388
        local.get 5
        local.get 5
        i64.load offset=388 align=4
        i64.store
        local.get 6
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        call $fn_362
        local.get 2
        local.get 1
        local.get 5
        i32.const 344
        i32.add
        call $fn_881
        local.get 5
        i32.const 456
        i32.add
        local.get 1
        i32.const 908636
        call $fn_881
        local.get 5
        i32.const 15
        i32.const 0
        local.get 4
        i32.const 1
        i32.and
        local.get 3
        i32.const 2
        i32.and
        i32.or
        select
        i32.store offset=508
        local.get 7
        local.get 0
        i32.const 304
        i32.add
        local.get 5
        i32.const 120
        i32.add
        local.get 2
        i32.const 0
        call $fn_705
        local.get 5
        i32.load offset=128
        local.set 0
        local.get 5
        i32.const 0
        i32.store offset=128
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 5
        i32.load offset=124
        local.set 0
        local.get 5
        i32.const 0
        i32.store offset=124
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=288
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
    local.get 5
    i32.const 512
    i32.add
    global.set 0)
  ;; Function 12431
  ;; Initial table slot: 8152
  (func $fn_12431 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    v128.load offset=8 align=4
    local.tee 10
    f32x4.convert_i32x4_s
    v128.store offset=208
    local.get 6
    local.get 10
    i32x4.extract_lane 3
    local.get 10
    i32x4.extract_lane 1
    i32.sub
    f32.convert_i32_s
    f32.store offset=204
    local.get 6
    local.get 10
    i32x4.extract_lane 2
    local.get 10
    i32x4.extract_lane 0
    i32.sub
    f32.convert_i32_s
    f32.store offset=200
    local.get 6
    i64.const 0
    i64.store offset=192 align=4
    local.get 6
    i32.const 28
    i32.add
    local.tee 8
    local.get 6
    i32.const 208
    i32.add
    local.get 6
    i32.const 192
    i32.add
    call $via_image_filter_make_image_495
    local.get 6
    local.get 8
    i32.const 908636
    local.get 6
    i32.load8_u offset=68
    select
    local.tee 7
    v128.load offset=8 align=4
    v128.store offset=160 align=8
    local.get 6
    local.get 7
    v128.load offset=24 align=4
    v128.store offset=176 align=8
    local.get 6
    local.get 7
    i64.load align=4
    i64.store offset=152
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 8
    i32.add
    local.get 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=8
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.get 7
        i32.load offset=8
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=20
        local.get 7
        i32.load offset=12
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 3
        v128.load align=4
        v128.store offset=128 align=4
        local.get 6
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=144 align=4
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=4
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=20
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 6
        i64.const 1
        i64.store offset=144 align=4
        local.get 6
        i64.const 0
        i64.store offset=136 align=4
        local.get 6
        i32.const 0
        i32.store8 offset=132
        local.get 6
        i32.const 0
        i32.store offset=128
        br 1 (;@1;)
      end
      local.get 6
      local.get 3
      v128.load align=4
      v128.store offset=128 align=4
      local.get 6
      local.get 3
      i64.load offset=16 align=4
      i64.store offset=144 align=4
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.load offset=296
    i32.load offset=52
    local.set 7
    local.get 4
    i32.load offset=48
    local.set 9
    local.get 6
    i32.const 116
    i32.add
    local.get 0
    i32.load offset=280
    local.get 1
    call $fn_6226
    block  ;; label = @1
      local.get 6
      i32.load offset=116
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 6
        local.get 3
        i32.store offset=28
        local.get 8
        call $fn_6127
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 9
      i32.const 1
      i32.and
      local.get 7
      i32.const 2
      i32.and
      i32.or
      local.set 7
      local.get 6
      local.get 3
      i32.store offset=24
      local.get 1
      i32.load offset=24
      local.set 3
      local.get 6
      local.get 6
      i32.load16_u offset=124
      i32.store16 offset=20
      local.get 6
      i64.load offset=116 align=4
      local.set 11
      local.get 6
      i32.const 0
      i32.store offset=116
      local.get 6
      local.get 11
      i64.store offset=12 align=4
      local.get 6
      i32.const 28
      i32.add
      local.get 6
      i32.const 24
      i32.add
      local.get 3
      local.get 6
      i32.const 12
      i32.add
      local.get 1
      i32.load offset=28
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 6
      local.get 3
      i32.store
      local.get 6
      local.get 1
      i64.load offset=32 align=4
      i64.store offset=4 align=4
      local.get 6
      call $fn_1594
      local.set 3
      local.get 6
      call $fn_211
      drop
      block  ;; label = @2
        local.get 6
        i32.load offset=12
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
        i32.load offset=4
        call_indirect (type 0)
      end
      i32.const 15
      i32.const 0
      local.get 7
      select
      local.set 7
      block  ;; label = @2
        local.get 6
        i32.load offset=24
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
      local.get 0
      local.get 3
      local.get 6
      i32.const 208
      i32.add
      local.get 6
      i32.const 192
      i32.add
      i32.const 0
      local.get 7
      local.get 2
      local.get 6
      i32.const 128
      i32.add
      local.get 4
      local.get 5
      local.get 6
      i32.const 152
      i32.add
      i32.const 0
      call $fn_6220
      local.get 3
      call $fn_3747
      drop
      local.get 6
      i32.load offset=116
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
    i32.const 224
    i32.add
    global.set 0)
  ;; Function 12432
  ;; Initial table slot: 8102
  (func $fn_12432 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    v128.load align=4
    v128.store offset=8 align=8
    local.get 3
    i32.const 32
    i32.add
    local.tee 2
    i32.const 0
    i32.store offset=8
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    i64.const 0
    i64.store offset=16 align=4
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 2
    i64.const 0
    i64.store offset=24 align=4
    local.get 2
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.get 2
      local.get 3
      i32.const 8
      i32.add
      call $fn_1202
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=24
        local.get 3
        i32.const 28
        i32.add
        local.get 2
        i32.const 2
        local.get 3
        i32.const 24
        i32.add
        call $fn_1561
        local.get 3
        i32.load offset=28
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=28
        local.get 0
        local.get 1
        i32.store
        local.get 3
        i32.load offset=24
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 0
          call $via_image_make_copy_with_default_mipmaps_287
        end
        local.get 4
        call $fn_246
        br 1 (;@1;)
      end
      local.get 4
      call $fn_246
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12433
  ;; Initial table slot: 8099
  (func $fn_12433 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1845324
    i32.store)
  ;; Function 12434
  ;; Initial table slot: 8098
  (func $fn_12434 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1845324
    i32.store
    local.get 1)
  ;; Function 12435
  ;; Initial table slot: 8096
  (func $fn_12435 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=4
    i32.load
    local.set 1
    local.get 3
    local.get 2
    v128.load align=4
    v128.store align=8
    local.get 0
    local.get 1
    i32.const 0
    local.get 3
    i32.const 0
    local.get 1
    i32.load
    i32.load offset=24
    call_indirect (type 9)
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12436
  ;; Public source: portable::cmplt_4_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 675
  (func $fn_12436 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    i32x4.lt_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    i32x4.lt_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    i32x4.lt_s
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    i32x4.lt_s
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
  ;; Function 12437
  ;; Initial table slot: 8093
  (func $fn_12437 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1845288
    i32.store)
  ;; Function 12438
  ;; Initial table slot: 8092
  (func $fn_12438 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    i32.const 1845288
    i32.store
    local.get 1)
  ;; Function 12439
  ;; Initial table slot: 8089
  (func $fn_12439 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 4
    i32.sub)
  ;; Function 12440
  ;; Initial table slot: 8088
  (func $fn_12440 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1845268
    i32.store
    local.get 0
    i32.const 4
    i32.sub
    i32.const 1845236
    i32.store
    local.get 0
    i32.const 36
    i32.sub
    local.tee 1
    i32.const 1845192
    i32.store
    block  ;; label = @1
      local.get 0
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    call $fn_1501
    call $free)
  ;; Function 12441
  ;; Initial table slot: 8087
  (func $fn_12441 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1845268
    i32.store
    local.get 0
    i32.const 4
    i32.sub
    i32.const 1845236
    i32.store
    local.get 0
    i32.const 36
    i32.sub
    local.tee 1
    i32.const 1845192
    i32.store
    block  ;; label = @1
      local.get 0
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    call $fn_1501)
  ;; Function 12442
  ;; Initial table slot: 8086
  (func $fn_12442 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.load offset=8
    i32.store offset=12
    local.get 0
    local.get 3
    i32.const 12
    i32.add
    i32.const 1
    local.get 2
    i32.const 0
    i32.const 1
    i32.const 0
    i32.const 0
    local.get 1
    i32.load offset=12
    local.get 1
    i32.const 20
    i32.sub
    i32.const 1
    call $fn_2740
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12443
  ;; Initial table slot: 8085
  (func $fn_12443 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1845268
    i32.store offset=4
    local.get 0
    i32.const 1845236
    i32.store
    local.get 0
    i32.const 32
    i32.sub
    local.tee 1
    i32.const 1845192
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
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
    call $fn_1501
    call $free)
  ;; Function 12444
  ;; Public source: portable::cmplt_3_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 674
  (func $fn_12444 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    i32x4.lt_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    i32x4.lt_s
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    i32x4.lt_s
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
  ;; Function 12445
  ;; Initial table slot: 8084
  (func $fn_12445 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1845268
    i32.store offset=4
    local.get 0
    i32.const 1845236
    i32.store
    local.get 0
    i32.const 32
    i32.sub
    local.tee 1
    i32.const 1845192
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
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
    call $fn_1501)
  ;; Function 12446
  ;; Initial table slot: 8083
  (func $fn_12446 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.load offset=40
    i32.store offset=8
    local.get 3
    i32.const 12
    i32.add
    local.get 3
    i32.const 8
    i32.add
    i32.const 1
    local.get 2
    i32.const 0
    i32.const 1
    i32.const 0
    i32.const 0
    local.get 1
    i32.load offset=44
    local.get 1
    i32.const 12
    i32.add
    i32.const 1
    call $fn_2740
    local.get 0
    local.get 3
    i32.load offset=12
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12447
  ;; Initial table slot: 8082
  (func $fn_12447 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 32
    i32.add)
  ;; Function 12448
  ;; Initial table slot: 8080
  (func $fn_12448 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=40
    i32.load offset=8
    i32.load offset=128
    local.set 6
    local.get 3
    i64.const 0
    i64.store offset=168 align=4
    local.get 3
    i64.const 0
    i64.store offset=136 align=4
    local.get 3
    local.get 3
    i32.const 136
    i32.add
    local.tee 7
    i32.store offset=132
    local.get 3
    i32.const 108
    i32.add
    local.get 2
    call $fn_1728
    local.get 2
    i64.load offset=24 align=4
    local.set 10
    local.get 3
    local.get 3
    i32.load offset=112
    local.tee 4
    i32.store offset=120
    local.get 3
    local.get 3
    i32.load offset=108
    local.tee 5
    i32.store offset=116
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 4
    i64.extend_i32_s
    local.get 10
    i64.const 32
    i64.shr_s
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
    i64.store32 offset=128
    local.get 3
    i64.const -2147483647
    i64.const 2147483647
    local.get 5
    i64.extend_i32_s
    local.get 10
    i64.extend32_s
    i64.add
    local.tee 10
    local.get 10
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 10
    local.get 10
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=124
    local.get 3
    i32.const 132
    i32.add
    local.tee 4
    local.get 2
    call $fn_1111
    local.get 3
    i32.const 116
    i32.add
    call $fn_3721
    local.get 3
    i32.const 96
    i32.add
    local.get 6
    local.get 4
    call $fn_2163
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=96
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=40
        local.set 4
        local.get 3
        i32.const 44
        i32.add
        local.get 3
        i32.const 12
        i32.add
        local.get 2
        call $fn_320
        local.tee 8
        call $fn_320
        local.tee 5
        i32.const 0
        i32.store offset=32
        local.get 3
        i32.const 80
        i32.add
        local.get 4
        local.get 5
        i32.const 0
        i32.const 1
        call $fn_1158
        local.get 3
        i32.load offset=80
        local.set 9
        local.get 3
        i32.const 0
        i32.store offset=80
        local.get 3
        i32.load offset=96
        local.set 4
        local.get 3
        local.get 9
        i32.store offset=96
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 3
        local.get 3
        i32.load offset=84
        i32.store offset=100
        local.get 3
        local.get 3
        i32.load16_u offset=88
        i32.store16 offset=104
        block  ;; label = @3
          local.get 3
          i32.load offset=80
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 5
        i32.load offset=32
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 0
          call $via_image_make_copy_with_default_mipmaps_287
        end
        local.get 5
        call $fn_246
        local.get 8
        call $fn_246
        local.get 3
        i32.load offset=96
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 2 (;@1;)
        end
        local.get 3
        local.get 6
        local.get 3
        i32.const 132
        i32.add
        local.get 3
        i32.const 96
        i32.add
        call $fn_2162
        local.get 3
        i32.load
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
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 3
      local.get 2
      call $fn_1111
      i32.store offset=80
      global.get 0
      i32.const 32
      i32.sub
      local.tee 4
      global.set 0
      i32.const 88
      call $allocate_or_abort_207
      local.set 5
      local.get 1
      i32.load offset=40
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 4
      local.get 1
      i32.store offset=28
      local.get 3
      i32.load offset=80
      local.set 1
      local.get 3
      i32.load offset=96
      local.set 6
      local.get 3
      i32.const 0
      i32.store offset=96
      local.get 4
      local.get 6
      i32.store offset=16
      local.get 4
      local.get 3
      i32.load16_u offset=104
      i32.store16 offset=24
      local.get 4
      local.get 3
      i32.load offset=100
      i32.store offset=20
      local.get 3
      local.get 5
      local.get 4
      i32.const 28
      i32.add
      local.get 1
      local.get 4
      i32.const 16
      i32.add
      local.get 4
      i32.const 4
      i32.add
      local.set 1
      local.get 2
      i32.const 12
      i32.add
      local.tee 5
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 1
      local.get 2
      i32.store
      local.get 1
      local.get 5
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 1
      call $fn_1594
      i32.store offset=44
      local.get 1
      call $fn_211
      drop
      block  ;; label = @2
        local.get 4
        i32.load offset=16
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
        i32.load offset=4
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=28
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
      local.get 4
      i32.const 32
      i32.add
      global.set 0
      local.get 0
      local.get 3
      i32.load offset=44
      i32.store
      local.get 3
      i32.load offset=96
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
    block  ;; label = @1
      local.get 3
      i32.load offset=168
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
    local.get 7
    local.get 3
    i32.load offset=132
    local.tee 0
    i32.ne
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 3
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 12449
  ;; Initial table slot: 8079
  (func $fn_12449 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 1
    i32.load offset=40
    local.set 10
    local.get 3
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 9
    local.get 3
    i32.store offset=12
    local.get 1
    i32.const 12
    i32.add
    local.set 12
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          i32.load offset=12
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i64.load32_s offset=8
          local.get 2
          i64.load32_s
          i64.sub
          local.tee 14
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 2
          i64.load32_s offset=12
          local.get 2
          i64.load32_s offset=4
          i64.sub
          local.tee 13
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 13
          local.get 14
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 7
      local.get 7
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      local.set 1
      local.get 9
      i32.load offset=12
      local.set 5
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 6
            i32.eq
            if  ;; label = @5
              local.get 2
              v128.load align=4
              local.set 15
              block  ;; label = @6
                local.get 5
                i32.load offset=20
                local.tee 3
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=24
                local.tee 1
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 1
                local.get 3
                i32.or
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                local.get 15
                i32x4.extract_lane 3
                local.tee 6
                i32.gt_s
                br_if 0 (;@6;)
                local.get 3
                local.get 15
                i32x4.extract_lane 2
                local.tee 8
                i32.gt_s
                br_if 0 (;@6;)
                local.get 15
                i32x4.extract_lane 1
                local.tee 3
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 15
                i32x4.extract_lane 0
                local.tee 1
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 8
                i64.extend_i32_s
                local.get 1
                i64.extend_i32_s
                i64.sub
                local.tee 14
                i64.const 0
                i64.le_s
                br_if 0 (;@6;)
                local.get 6
                i64.extend_i32_s
                local.get 3
                i64.extend_i32_s
                i64.sub
                local.tee 13
                i64.const 0
                i64.le_s
                br_if 0 (;@6;)
                local.get 13
                local.get 14
                i64.or
                i64.const 2147483647
                i64.le_u
                br_if 2 (;@4;)
              end
              local.get 4
              local.get 15
              f32x4.convert_i32x4_s
              v128.store offset=32
              local.get 4
              i32.const 32
              i32.add
              local.set 8
              global.get 0
              i32.const 96
              i32.sub
              local.tee 5
              global.set 0
              block  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  if  ;; label = @8
                    local.get 10
                    i32.load offset=8
                    i32.load offset=116
                    local.get 7
                    i32.load offset=56
                    i32.load offset=8
                    i32.load offset=116
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 4
                  i32.const 12816
                  i32.store16 offset=24
                  br 1 (;@6;)
                end
                local.get 5
                local.get 10
                i32.store offset=80
                local.get 5
                i32.const 56
                i32.add
                local.get 7
                i32.const 8
                i32.add
                call $fn_657
                local.set 3
                local.get 5
                i32.const 21
                i32.store offset=52
                local.get 5
                i32.const 49388
                i32.store offset=48
                local.get 7
                i32.load offset=108
                local.set 1
                local.get 5
                local.get 5
                i64.load offset=48 align=4
                i64.store offset=24
                local.get 5
                i32.const 80
                i32.add
                local.get 3
                local.get 5
                i32.const 24
                i32.add
                i32.const 1
                i32.const 0
                local.get 1
                call $fn_1832
                local.set 6
                local.get 3
                call $fn_251
                local.get 6
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 4
                  i32.const 12816
                  i32.store16 offset=24
                  br 1 (;@6;)
                end
                local.get 10
                i32.load offset=8
                i32.load offset=120
                local.set 1
                local.get 5
                i64.const 4294967296
                i64.store offset=40 align=4
                local.get 5
                i32.const 0
                i32.store16 offset=32
                local.get 5
                local.get 8
                i32.const 0
                i32.ne
                i32.store offset=36
                local.get 5
                local.get 5
                v128.load offset=32 align=4
                v128.store offset=8 align=8
                local.get 7
                i32.const 60
                i32.add
                local.get 5
                i32.const 8
                i32.add
                local.get 1
                i32.const 908636
                local.get 8
                local.get 8
                call $fn_6231
                local.set 11
                local.get 7
                i32.load offset=148
                local.tee 1
                if  ;; label = @7
                  local.get 11
                  local.get 1
                  local.get 7
                  i32.load offset=16
                  local.tee 1
                  local.get 7
                  i32.load offset=8
                  local.get 1
                  call $fn_1275
                  local.set 11
                end
                local.get 5
                local.get 6
                i32.load offset=36
                i64.load offset=120
                local.tee 13
                i64.store32 offset=88
                local.get 5
                i64.const 0
                i64.store offset=80 align=4
                local.get 5
                local.get 13
                i64.const 32
                i64.shr_u
                i64.store32 offset=92
                local.get 6
                local.get 5
                i32.const 80
                i32.add
                local.get 11
                call $fn_1267
                local.get 6
                i32.load offset=8
                local.tee 3
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 4
                local.get 6
                i32.load offset=12
                i32.store offset=20
                local.get 4
                local.get 6
                i32.load16_u offset=16
                i32.store16 offset=24
                local.get 6
                i32.load offset=28
                local.set 1
                local.get 4
                local.get 3
                i32.store offset=16
                local.get 4
                local.get 1
                i32.store offset=28
                local.get 6
                local.get 6
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 5
              i32.const 96
              i32.add
              global.set 0
              local.get 4
              i32.load offset=20
              local.set 7
              local.get 4
              i32.load16_u offset=24
              local.set 6
              local.get 4
              i32.load offset=28
              local.set 11
              local.get 4
              i32.load offset=16
              local.set 8
              br 3 (;@2;)
            end
            local.get 5
            br_if 0 (;@4;)
            i32.const 1
            br 1 (;@3;)
          end
          local.get 5
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          i32.const 0
        end
        local.get 4
        i32.const 32
        i32.add
        local.get 10
        local.get 5
        i32.const 0
        i32.const 0
        call $fn_935
        local.get 4
        i32.load offset=32
        local.set 8
        local.get 4
        i32.const 0
        i32.store offset=32
        local.get 4
        i32.load offset=44
        local.set 11
        local.get 4
        i32.load16_u offset=40
        local.set 6
        local.get 4
        i32.load offset=36
        local.set 7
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
      local.get 9
      i32.load offset=12
      local.tee 1
      i32.load offset=28
      local.set 3
      local.get 4
      local.get 6
      i32.store16 offset=12
      local.get 4
      local.get 7
      i32.store offset=8
      local.get 4
      local.get 8
      i32.store offset=4
      local.get 1
      i32.load offset=16
      local.set 1
      local.get 9
      i32.load offset=12
      i32.load offset=8
      local.tee 8
      if  ;; label = @2
        local.get 8
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 4
      local.get 8
      i32.store
      local.get 0
      local.get 10
      local.get 2
      local.get 3
      local.get 4
      i32.const 4
      i32.add
      local.get 4
      i32.const 32
      i32.add
      local.get 11
      local.get 1
      local.get 4
      call $fn_765
      local.tee 0
      local.get 12
      call $fn_2762
      local.get 0
      call $fn_251
      block  ;; label = @2
        local.get 4
        i32.load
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
    i32.const 48
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 9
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
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12450
  ;; Initial table slot: 8078
  (func $fn_12450 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 5
    local.get 2
    i64.load align=4
    i64.store offset=32
    local.get 1
    i32.load offset=28
    local.set 2
    local.get 3
    i32.load
    local.set 6
    local.get 3
    i32.const 0
    i32.store
    local.get 5
    local.get 6
    i32.store offset=28
    local.get 5
    local.get 5
    i64.load offset=32
    i64.store offset=8
    local.get 5
    i32.const 44
    i32.add
    local.get 5
    i32.const 8
    i32.add
    local.get 2
    i32.const 2
    local.get 5
    i32.const 28
    i32.add
    call $fn_1341
    block  ;; label = @1
      local.get 5
      i32.load offset=28
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $free
    end
    local.get 5
    local.get 1
    i32.load offset=40
    i32.store offset=20
    local.get 5
    i32.const 24
    i32.add
    local.get 5
    i32.const 20
    i32.add
    i32.const 1
    local.get 5
    i32.const 44
    i32.add
    local.tee 2
    i32.const 0
    i32.const 1
    i32.const 0
    i32.const 0
    local.get 1
    i32.load offset=44
    local.get 4
    local.get 1
    i32.const 12
    i32.add
    local.get 4
    select
    i32.const 1
    call $fn_2740
    local.get 0
    local.get 5
    i32.load offset=24
    i32.store
    local.get 2
    call $fn_211
    drop
    local.get 5
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12451
  ;; Initial table slot: 8077
  (func $fn_12451 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1845268
    i32.store offset=36
    local.get 0
    i32.const 1845236
    i32.store offset=32
    local.get 0
    i32.const 1845192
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
    call $fn_1501
    call $free)
  ;; Function 12452
  ;; Initial table slot: 8076
  (func $fn_12452 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1845268
    i32.store offset=36
    local.get 0
    i32.const 1845236
    i32.store offset=32
    local.get 0
    i32.const 1845192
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
    call $fn_1501)
  ;; Function 12453
  ;; Public source: portable::cmplt_2_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 673
  (func $fn_12453 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=32
    i32x4.lt_s
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=48
    i32x4.lt_s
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
  ;; Function 12454
  ;; Initial table slot: 8075
  (func $fn_12454 (type 2) (param i32 i32)
    local.get 1
    i32.const 0
    call $via_image_make_copy_with_default_mipmaps_287)
  ;; Function 12455
  ;; Initial table slot: 8074
  (func $fn_12455 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=24
    local.set 5
    local.get 1
    i32.load offset=56
    local.set 6
    local.get 1
    i32.load offset=60
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 1
    i32.load16_u offset=68
    i32.store16 offset=28
    local.get 3
    local.get 1
    i32.load offset=64
    i32.store offset=24
    local.get 0
    local.get 6
    local.get 2
    local.get 5
    local.get 3
    i32.const 20
    i32.add
    local.get 3
    i32.const 4
    i32.add
    local.get 1
    i32.const 28
    i32.add
    call $fn_939
    local.tee 0
    local.get 1
    i32.const 40
    i32.add
    call $fn_2762
    local.get 0
    call $fn_251
    block  ;; label = @1
      local.get 3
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12456
  ;; Initial table slot: 8071
  (func $fn_12456 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.load offset=60
    i32.store offset=12
    local.get 3
    i32.const 12
    i32.add
    call $fn_6127
    local.get 1
    i32.load offset=56
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 1
    i32.load offset=24
    i32.store offset=4
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    i32.const 88
    call $allocate_or_abort_207
    local.set 5
    local.get 3
    i32.load offset=8
    local.set 4
    local.get 3
    i32.const 0
    i32.store offset=8
    local.get 2
    local.get 4
    i32.store offset=28
    local.get 3
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load offset=60
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 1
    i32.load16_u offset=68
    i32.store16 offset=24
    local.get 2
    local.get 1
    i32.load offset=64
    i32.store offset=20
    local.get 3
    local.get 5
    local.get 2
    i32.const 28
    i32.add
    local.get 6
    local.get 2
    i32.const 16
    i32.add
    local.get 2
    i32.const 4
    i32.add
    local.set 4
    local.get 1
    i32.const 28
    i32.add
    local.tee 5
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    local.get 1
    i32.store
    local.get 4
    local.get 5
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 4
    call $fn_1594
    i32.store offset=12
    local.get 4
    call $fn_211
    drop
    block  ;; label = @1
      local.get 2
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
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 2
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
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 3
    i32.load offset=12
    local.set 1
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load offset=8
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
    global.set 0)
  ;; Function 12457
  ;; Initial table slot: 8070
  (func $fn_12457 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=60
    local.tee 0
    i32.atomic.load offset=188
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      i32.atomic.store offset=188
    end
    local.get 0
    i32.atomic.load offset=188)
  ;; Function 12458
  ;; Initial table slot: 8069
  (func $fn_12458 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=60
    call $fn_486)
  ;; Function 12459
  ;; Initial table slot: 8068
  (func $fn_12459 (type 0) (param i32)
    (local i32)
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 938648
    i32.store
    local.get 0
    i32.const 28
    i32.add
    call $fn_211
    drop
    local.get 0
    call $free)
  ;; Function 12460
  ;; Initial table slot: 8067
  (func $fn_12460 (type 1) (param i32) (result i32)
    (local i32)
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 938648
    i32.store
    local.get 0
    i32.const 28
    i32.add
    call $fn_211
    drop
    local.get 0)
  ;; Function 12461
  ;; Public source: portable::cmplt_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 672
  (func $fn_12461 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=16
    i32x4.lt_s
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
  ;; Function 12462
  ;; Public source: SkImage_GaneshBase::directContext() const | src/gpu/ganesh/image/SkImage_Ganesh.cpp (shared by several files) | match: exact
  ;; Initial table slot: 8053
  (func $fn_12462 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=56
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1))
  ;; Function 12463
  ;; Initial table slot: 8065
  (func $fn_12463 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1844988
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=56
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
    call $fn_1563)
  ;; Function 12464
  ;; Public source: SkImage_GaneshBase::isValid(SkRecorder*) const | src/gpu/ganesh/image/SkImage_GaneshBase.cpp | match: exact
  ;; Initial table slot: 8045
  (func $fn_12464 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=56
      local.tee 2
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.load offset=116
      local.get 0
      i32.load offset=56
      i32.load offset=8
      i32.load offset=116
      i32.eq
      local.set 3
    end
    local.get 3)
  ;; Function 12465
  ;; Initial table slot: 8047
  (func $fn_12465 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.load offset=116
      local.get 0
      i32.load offset=56
      i32.load offset=8
      i32.load offset=116
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      local.tee 9
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 9
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 9
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 9
      i32.const 536870911
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 120
      i32.add
      local.get 1
      local.get 0
      i32.const 0
      i32.const 0
      call $fn_935
      local.get 7
      i32.load offset=132
      local.set 10
      local.get 0
      i32.load offset=16
      local.set 8
      local.get 7
      i32.const 100
      i32.add
      local.set 9
      local.get 0
      i32.load offset=8
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 9
      local.get 0
      i32.store
      local.get 7
      i32.const 104
      i32.add
      local.get 10
      local.get 8
      local.get 9
      call $fn_765
      local.set 9
      block  ;; label = @2
        local.get 7
        i32.load offset=100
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
      local.get 7
      local.get 7
      i32.load16_u offset=128
      i32.store16 offset=96
      local.get 7
      local.get 1
      i32.store offset=136
      local.get 7
      i64.load offset=120 align=4
      local.set 11
      local.get 7
      i32.const 0
      i32.store offset=120
      local.get 7
      local.get 11
      i64.store offset=88 align=4
      local.get 7
      i32.const 136
      i32.add
      local.get 7
      i32.const 88
      i32.add
      local.get 9
      call $fn_1590
      local.set 8
      block  ;; label = @2
        local.get 7
        i32.load offset=88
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
        local.get 8
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 10
          br 1 (;@2;)
        end
        local.get 7
        i32.const 52
        i32.add
        local.get 7
        i32.const 136
        i32.add
        local.get 7
        i32.const 28
        i32.add
        local.get 2
        call $fn_657
        local.tee 2
        call $fn_347
        local.tee 0
        local.get 3
        local.get 4
        call $fn_742
        local.set 3
        local.get 0
        call $fn_251
        local.get 7
        local.get 6
        i32.store offset=24
        local.get 7
        local.get 5
        i32.store offset=20
        local.get 7
        local.get 7
        i64.load offset=20 align=4
        i64.store offset=8
        local.get 8
        local.get 1
        local.get 3
        local.get 7
        i32.const 8
        i32.add
        call $fn_1068
        local.set 10
        block  ;; label = @3
          local.get 3
          i32.load offset=32
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 0
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 0
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 3
        i32.const 8
        i32.add
        call $fn_251
        local.get 2
        call $fn_251
        local.get 8
        local.get 8
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 9
      call $fn_251
      local.get 7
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
    local.get 7
    i32.const 160
    i32.add
    global.set 0
    local.get 10)
  ;; Function 12466
  ;; Initial table slot: 8057
  (func $fn_12466 (type 6) (param i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=56
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 3
          i32.load offset=12
          if  ;; label = @4
            local.get 3
            i32.load offset=16
            br_if 1 (;@3;)
          end
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.const 0
        local.get 3
        i32.const 0
        i32.const 1
        i32.const 0
        i32.const 0
        i32.const 0
        call $fn_1413
        return
      end
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      i32.const 1
      i32.ne
      if  ;; label = @2
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        if  ;; label = @3
          local.get 3
          i32.load offset=16
          br_if 1 (;@2;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.load offset=16
      i32.const 0
      local.get 3
      i32.const 0
      i32.const 1
      i32.const 0
      i32.const 0
      i32.const 0
      call $fn_1413
      return
    end
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 12467
  ;; Initial table slot: 8046
  (func $fn_12467 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 2
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 4
          i32.load
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=56
        local.tee 6
        if  ;; label = @3
          local.get 2
          i32.load offset=8
          i32.load offset=116
          local.get 6
          i32.load offset=8
          i32.load offset=116
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=12
      local.set 7
      local.get 1
      i32.load offset=8
      local.tee 6
      i32.eqz
      if  ;; label = @2
        call $fn_508
        local.set 6
      end
      block  ;; label = @2
        local.get 3
        local.get 7
        i32.ne
        br_if 0 (;@2;)
        local.get 6
        local.get 4
        i32.load
        call $via_image_reinterpret_color_space_1028
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 6
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          i32.const 9437186
          local.get 6
          i32.shr_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.load
      local.set 6
      local.get 4
      i32.const 0
      i32.store
      local.get 5
      local.get 6
      i32.store offset=12
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 5
      i32.const 12
      i32.add
      local.get 1
      i32.load
      i32.load offset=140
      call_indirect (type 9)
      local.get 5
      i32.load offset=12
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
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12468
  ;; Initial table slot: 8056
  (func $fn_12468 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 2
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      i32.load offset=116
      local.get 1
      i32.load offset=56
      i32.load offset=8
      i32.load offset=116
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i32.const 68
      i32.add
      local.get 2
      local.get 1
      i32.const 0
      i32.const 0
      call $fn_935
      local.get 4
      i32.load offset=68
      local.tee 5
      i32.load8_u offset=132
      local.set 6
      local.get 4
      local.get 4
      i32.load16_u offset=76
      i32.store16 offset=52
      local.get 4
      i32.const 0
      i32.store offset=68
      local.get 4
      local.get 5
      i32.store offset=44
      local.get 4
      local.get 4
      i32.load offset=72
      i32.store offset=48
      local.get 4
      i32.const 23
      i32.store offset=40
      local.get 4
      i32.const 31001
      i32.store offset=36
      local.get 3
      v128.load align=4
      local.set 7
      local.get 4
      local.get 4
      i64.load offset=36 align=4
      i64.store offset=8
      local.get 4
      local.get 7
      v128.store offset=16 align=8
      local.get 4
      i32.const 56
      i32.add
      local.get 2
      local.get 4
      i32.const 44
      i32.add
      i32.const 0
      local.get 4
      i32.const 16
      i32.add
      i32.const 1
      local.get 6
      local.get 4
      i32.const 8
      i32.add
      call $fn_1863
      block  ;; label = @2
        local.get 4
        i32.load offset=44
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=56
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        i32.const 88
        call $allocate_or_abort_207
        local.get 4
        local.get 4
        i32.const -64
        i32.sub
        i32.load16_u
        i32.store16 offset=104
        local.get 4
        i32.const 0
        i32.store offset=56
        local.get 4
        local.get 2
        i32.store offset=108
        local.get 4
        local.get 3
        i32.store offset=96
        local.get 4
        local.get 4
        i32.load offset=60
        i32.store offset=100
        local.get 4
        i32.const 84
        i32.add
        local.set 2
        local.get 1
        i32.load offset=8
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        local.get 3
        i32.store
        local.get 2
        local.get 1
        i64.load offset=12 align=4
        i64.store offset=4 align=4
        local.get 4
        i32.const 108
        i32.add
        i32.const 0
        local.get 4
        i32.const 96
        i32.add
        local.get 2
        call $fn_1594
        local.set 3
        local.get 2
        call $fn_211
        drop
        block  ;; label = @3
          local.get 4
          i32.load offset=96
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
        block  ;; label = @3
          local.get 4
          i32.load offset=108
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
        local.get 3
        i32.store
        local.get 4
        i32.load offset=56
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
      local.get 4
      i32.load offset=68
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
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 12469
  ;; Initial table slot: 8055
  (func $fn_12469 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.load offset=116
      local.get 0
      i32.load offset=56
      i32.load offset=8
      i32.load offset=116
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 20
      i32.add
      local.get 0
      v128.load32_zero offset=28
      v128.load32_lane 3
      local.set 12
      local.get 4
      i32.const 132
      i32.add
      local.tee 6
      local.tee 5
      local.get 0
      i32.load offset=24
      i32.store offset=16
      local.get 5
      local.get 12
      v128.store align=4
      i32.const 1
      local.set 5
      local.get 6
      local.get 2
      call $fn_5115
      br_if 0 (;@1;)
      local.get 4
      i64.const 0
      i64.store offset=104 align=4
      local.get 4
      i32.const 112
      i32.add
      local.tee 9
      local.tee 5
      i64.const 0
      i64.store offset=4 align=4
      local.get 5
      i32.const 0
      i32.store
      local.get 5
      i64.const 0
      i64.store offset=12 align=4
      local.get 0
      i32.const 8
      i32.add
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 5
            local.get 4
            i32.const 104
            i32.add
            call $fn_5116
            local.tee 3
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 5
          i32.load offset=4
          local.tee 3
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 2
          local.get 5
          local.get 0
          i64.load32_s offset=20
          local.get 3
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          i64.mul
          local.tee 11
          i32.wrap_i64
          i32.const 0
          local.get 11
          i64.const 2147483648
          i64.lt_u
          select
          call $via_image_encode_to_bytes_623
          i32.eqz
          br_if 1 (;@2;)
          i32.const 0
          local.set 3
          local.get 2
          local.get 4
          i32.const 104
          i32.add
          call $fn_1203
          i32.eqz
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 5
        local.get 4
        i32.const 88
        i32.add
        local.get 1
        local.get 0
        i32.const 0
        i32.const 0
        call $fn_935
        block  ;; label = @3
          local.get 4
          i32.load offset=88
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.set 1
            br 1 (;@3;)
          end
          local.get 4
          i32.load offset=100
          local.set 6
          local.get 0
          i32.load offset=16
          local.set 7
          local.get 4
          i32.const 68
          i32.add
          local.set 8
          local.get 0
          i32.load offset=8
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 8
          local.get 5
          i32.store
          local.get 4
          i32.const 72
          i32.add
          local.get 6
          local.get 7
          local.get 8
          call $fn_765
          local.set 8
          block  ;; label = @4
            local.get 4
            i32.load offset=68
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            call $free
          end
          local.get 4
          i32.const -64
          i32.sub
          local.get 4
          i32.load16_u offset=96
          i32.store16
          local.get 4
          local.get 1
          i32.store offset=152
          local.get 4
          i64.load offset=88 align=4
          local.set 11
          i32.const 0
          local.set 5
          local.get 4
          i32.const 0
          i32.store offset=88
          local.get 4
          local.get 11
          i64.store offset=56 align=4
          local.get 4
          i32.const 152
          i32.add
          local.get 4
          i32.const 56
          i32.add
          local.get 8
          call $fn_1590
          local.set 6
          block  ;; label = @4
            local.get 4
            i32.load offset=56
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 7
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.set 1
              br 1 (;@4;)
            end
            local.get 4
            i32.const 20
            i32.add
            local.get 4
            i32.const 152
            i32.add
            local.get 9
            call $fn_657
            local.tee 5
            local.get 4
            i32.load offset=104
            local.get 4
            i32.load offset=108
            call $fn_742
            local.set 7
            local.get 5
            call $fn_251
            local.get 4
            i64.const 0
            i64.store offset=12 align=4
            local.get 4
            i64.const 0
            i64.store
            local.get 6
            local.get 1
            local.get 7
            local.get 4
            call $fn_1068
            local.set 5
            block  ;; label = @5
              local.get 7
              i32.load offset=32
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=4
              local.tee 10
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.get 1
                i32.load offset=8
                local.get 10
                call_indirect (type 2)
              end
              local.get 1
              call $free
            end
            local.get 7
            i32.const 8
            i32.add
            call $fn_251
            block  ;; label = @5
              local.get 5
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.set 1
                br 1 (;@5;)
              end
              i32.const 0
              local.set 1
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 2
              call $fn_1206
              local.get 0
              local.get 0
              i32.load
              i32.load offset=112
              call_indirect (type 0)
            end
            local.get 6
            local.get 6
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 8
          call $fn_251
          local.get 4
          i32.load offset=88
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
        local.get 9
        call $fn_211
        drop
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        br 1 (;@1;)
      end
      local.get 9
      call $fn_211
      drop
      i32.const 0
      local.set 5
    end
    local.get 4
    i32.const 176
    i32.add
    global.set 0
    local.get 5)
  ;; Function 12470
  ;; Public source: portable::cmplt_n_ints(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 671
  (func $fn_12470 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
      i32x4.lt_s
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
  ;; Function 12471
  ;; Initial table slot: 8062
  (func $fn_12471 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.load offset=8
      i32.load offset=116
      local.get 0
      i32.load offset=56
      i32.load offset=8
      i32.load offset=116
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      i32.const 52
      i32.add
      local.get 8
      local.get 0
      local.get 2
      i32.load offset=20
      i32.const 0
      i32.ne
      local.get 1
      i32.load offset=8
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      call $fn_935
      local.get 7
      local.get 7
      i32.load16_u offset=60
      i32.store16 offset=76
      local.get 7
      i64.load offset=52 align=4
      local.set 10
      local.get 7
      i32.const 0
      i32.store offset=52
      local.get 7
      local.get 10
      i64.store offset=68 align=4
      local.get 0
      i32.load offset=16
      local.set 0
      local.get 7
      local.get 3
      i64.load align=4
      local.tee 10
      i64.store offset=40
      local.get 7
      local.get 2
      v128.load offset=8 align=4
      v128.store offset=24 align=8
      local.get 7
      local.get 2
      i64.load align=4
      i64.store offset=16
      local.get 7
      local.get 10
      i64.store offset=8
      local.get 8
      local.get 7
      i32.const 68
      i32.add
      local.get 0
      local.get 7
      i32.const 16
      i32.add
      local.get 7
      i32.const 8
      i32.add
      local.get 4
      local.get 5
      local.get 6
      call $fn_3746
      local.set 9
      block  ;; label = @2
        local.get 7
        i32.load offset=68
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
      local.get 7
      i32.load offset=52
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
    local.get 7
    i32.const 80
    i32.add
    global.set 0
    local.get 9)
  ;; Function 12472
  ;; Initial table slot: 8061
  (func $fn_12472 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 2
            i32.load offset=8
            i32.load offset=116
            local.get 1
            i32.load offset=56
            i32.load offset=8
            i32.load offset=116
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 12816
          i32.store16 offset=8
          br 1 (;@2;)
        end
        local.get 4
        if  ;; label = @3
          local.get 6
          i32.const 40
          i32.add
          local.get 1
          local.get 2
          local.get 5
          call $fn_6228
          local.get 6
          i32.const 17
          i32.store offset=36
          local.get 6
          i32.const 26937
          i32.store offset=32
          local.get 6
          local.get 6
          i64.load offset=32 align=4
          i64.store
          global.get 0
          i32.const 32
          i32.sub
          local.tee 5
          global.set 0
          local.get 6
          i32.load offset=40
          local.set 7
          local.get 6
          i32.const 0
          i32.store offset=40
          local.get 5
          local.get 7
          i32.store offset=20
          local.get 5
          local.get 6
          i32.load16_u offset=48
          i32.store16 offset=28
          local.get 5
          local.get 6
          i32.load offset=44
          i32.store offset=24
          local.get 5
          local.get 6
          i64.load align=4
          local.tee 12
          i64.store
          local.get 5
          local.get 12
          i64.store offset=8
          local.get 4
          i32.const 2
          i32.eq
          local.set 8
          global.get 0
          i32.const 32
          i32.sub
          local.tee 4
          global.set 0
          local.get 5
          i32.load offset=20
          local.tee 7
          if  ;; label = @4
            local.get 7
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 4
          local.get 7
          i32.store offset=24
          local.get 5
          i32.load offset=24
          local.set 7
          local.get 4
          local.get 5
          i64.load align=4
          local.tee 12
          i64.store offset=8
          local.get 4
          local.get 12
          i64.store offset=16
          local.get 4
          i32.const 28
          i32.add
          local.get 2
          local.get 4
          i32.const 24
          i32.add
          local.get 7
          local.get 3
          local.get 8
          local.get 4
          i32.const 8
          i32.add
          i32.const 0
          call $fn_2170
          block  ;; label = @4
            local.get 4
            i32.load offset=24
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
          local.get 5
          i32.load offset=24
          local.set 2
          local.get 4
          i32.load offset=28
          local.set 3
          local.get 6
          local.get 5
          i32.load16_u offset=28
          i32.store16 offset=60
          local.get 6
          local.get 2
          i32.store offset=56
          local.get 6
          local.get 3
          i32.store offset=52
          local.get 4
          i32.const 32
          i32.add
          global.set 0
          block  ;; label = @4
            local.get 5
            i32.load offset=20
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
          local.get 5
          i32.const 32
          i32.add
          global.set 0
          local.get 1
          i32.load offset=12
          local.tee 1
          i32.const 30
          i32.ge_u
          br_if 2 (;@1;)
          local.get 6
          i32.load offset=52
          local.set 2
          local.get 6
          i32.const 0
          i32.store offset=52
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 6
          i32.load offset=56
          i32.store offset=4
          local.get 0
          local.get 6
          i32.load16_u offset=60
          i32.store16 offset=8
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          i32.const 871476
          i32.add
          i32.load
          i32.store offset=12
          local.get 6
          i32.load offset=40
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
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 6
        i32.const 52
        i32.add
        local.get 1
        local.get 2
        local.get 5
        call $fn_6228
        local.get 1
        i32.load offset=12
        local.tee 4
        i32.const 30
        i32.ge_u
        br_if 1 (;@1;)
        local.get 4
        i32.const 2
        i32.shl
        i32.const 871476
        i32.add
        i32.load
        local.set 8
        local.get 6
        i32.load offset=52
        local.set 4
        local.get 0
        local.get 3
        if (result i32)  ;; label = @3
          local.get 6
          local.get 6
          i32.load16_u offset=60
          i32.store16 offset=16
          local.get 6
          local.get 4
          i32.store offset=8
          local.get 6
          local.get 6
          i32.load offset=56
          i32.store offset=12
          local.get 1
          i32.load offset=28
          local.set 7
          i32.const 0
          local.set 3
          global.get 0
          i32.const 112
          i32.sub
          local.tee 4
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load offset=8
              local.tee 1
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                call $fn_595
                local.get 6
                i32.load offset=8
                local.set 3
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 6
              i32.const 0
              i32.store offset=8
              local.get 6
              local.get 3
              i32.store offset=20
              local.get 6
              local.get 6
              i32.load offset=12
              i32.store offset=24
              local.get 6
              local.get 6
              i32.load16_u offset=16
              i32.store16 offset=28
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=32
            local.set 5
            local.get 4
            i64.const 0
            i64.store offset=104 align=4
            local.get 4
            i64.const 0
            i64.store offset=72 align=4
            local.get 4
            local.get 4
            i32.const 72
            i32.add
            local.tee 10
            i32.store offset=68
            local.get 4
            local.get 3
            i64.load offset=120
            local.tee 12
            i64.store32 offset=32
            local.get 4
            i64.const 0
            i64.store offset=24 align=4
            local.get 4
            local.get 12
            i64.const 32
            i64.shr_u
            i64.store32 offset=36
            local.get 4
            i32.const 68
            i32.add
            local.get 7
            local.get 4
            i32.const 24
            i32.add
            call $fn_3721
            local.get 4
            i64.const 0
            i64.store offset=60 align=4
            local.get 4
            i64.const 0
            i64.store offset=28 align=4
            local.get 4
            local.get 4
            i32.const 28
            i32.add
            local.tee 1
            i32.store offset=24
            block  ;; label = @5
              i32.const 1869792
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1869792
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1869788
              call $fn_514
              i32.store16
              i32.const 1869792
              i32.const 257
              i32.store16 align=1
            end
            i32.const 1869788
            i32.load16_u
            local.set 9
            local.get 4
            i32.load offset=68
            i32.load offset=4
            i32.const 16
            i32.shr_u
            local.tee 3
            i32.const 65535
            i32.eq
            if  ;; label = @5
              global.get 0
              i32.const 16
              i32.sub
              local.tee 0
              global.set 0
              local.get 0
              i32.const 315
              i32.store offset=4
              local.get 0
              i32.const 110974
              i32.store offset=8
              local.get 0
              i32.const 55909
              i32.store
              i32.const 125774
              local.get 0
              call $fn_231
              unreachable
            end
            local.get 1
            local.get 4
            i32.load offset=24
            local.tee 7
            i32.ne
            if  ;; label = @5
              local.get 7
              call $free_if_nonzero_208
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 11
            i32.const 65535
            i32.and
            local.set 7
            local.get 1
            local.set 3
            local.get 11
            i32.const 65535
            i32.and
            i32.const 7
            i32.ge_u
            if  ;; label = @5
              local.get 7
              i32.const 2
              i32.add
              i32.const 4
              call $fn_277
              local.set 3
            end
            local.get 4
            local.get 3
            i32.store offset=24
            local.get 3
            local.get 7
            i32.const 16
            i32.shl
            local.get 9
            i32.or
            i32.store offset=4
            local.get 3
            local.get 4
            i32.load offset=68
            local.tee 7
            i32.load16_u offset=4
            i32.store offset=8
            local.get 7
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            local.tee 9
            if  ;; label = @5
              local.get 3
              i32.const 12
              i32.add
              local.get 7
              i32.const 8
              i32.add
              local.get 9
              memory.copy
            end
            local.get 4
            i32.const 0
            i32.store offset=64
            local.get 4
            i32.load offset=24
            local.tee 3
            local.get 3
            i32.const 4
            i32.add
            local.get 3
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            i32.const 4
            i32.add
            i32.const 0
            call $fn_250
            i32.store
            local.get 4
            i32.const 12
            i32.add
            local.get 5
            local.get 4
            i32.const 24
            i32.add
            call $fn_1831
            block  ;; label = @5
              local.get 4
              i32.load offset=12
              local.tee 3
              if  ;; label = @6
                local.get 4
                i32.const 0
                i32.store offset=12
                local.get 3
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.set 2
                local.get 6
                i32.load offset=12
                local.set 5
                local.get 6
                local.get 6
                i32.load16_u offset=16
                i32.store16 offset=28
                local.get 6
                local.get 5
                i32.store offset=24
                local.get 6
                local.get 2
                local.get 3
                i32.add
                i32.store offset=20
                br 1 (;@5;)
              end
              local.get 6
              i32.load offset=8
              local.tee 3
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 4
              local.get 3
              i32.store
              local.get 4
              local.get 6
              i32.load16_u offset=16
              i32.store16 offset=8
              local.get 4
              local.get 6
              i32.load offset=12
              i32.store offset=4
              local.get 4
              i32.const 12
              i32.add
              local.get 2
              local.get 4
              call $fn_6134
              block  ;; label = @6
                local.get 4
                i32.load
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
                local.get 2
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 4
              i32.load offset=12
              local.tee 2
              if  ;; label = @6
                local.get 5
                local.get 4
                i32.const 24
                i32.add
                local.get 2
                if (result i32)  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                call $fn_1262
                local.get 6
                local.get 4
                i32.load offset=12
                i32.store offset=20
                local.get 6
                local.get 4
                i32.load offset=16
                i32.store offset=24
                local.get 6
                local.get 4
                i32.load16_u offset=20
                i32.store16 offset=28
                br 1 (;@5;)
              end
              local.get 6
              i32.load offset=8
              local.set 2
              local.get 6
              i32.const 0
              i32.store offset=8
              local.get 6
              local.get 2
              i32.store offset=20
              local.get 6
              local.get 6
              i32.load offset=12
              i32.store offset=24
              local.get 6
              local.get 6
              i32.load16_u offset=16
              i32.store16 offset=28
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=60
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
              local.tee 3
              if  ;; label = @6
                local.get 2
                i32.load offset=12
                local.get 2
                i32.load offset=8
                local.get 3
                call_indirect (type 2)
              end
              local.get 2
              call $free
            end
            local.get 1
            local.get 4
            i32.load offset=24
            local.tee 2
            i32.ne
            if  ;; label = @5
              local.get 2
              call $free_if_nonzero_208
            end
            block  ;; label = @5
              local.get 4
              i32.load offset=104
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=4
              local.tee 2
              if  ;; label = @6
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
            local.get 4
            i32.load offset=68
            local.tee 1
            local.get 10
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            call $free_if_nonzero_208
          end
          local.get 4
          i32.const 112
          i32.add
          global.set 0
          local.get 6
          local.get 6
          i32.load16_u offset=28
          i32.store16 offset=60
          local.get 6
          i64.load offset=20 align=4
          local.set 12
          local.get 6
          i32.const 0
          i32.store offset=20
          local.get 6
          local.get 12
          i64.store offset=52 align=4
          block  ;; label = @4
            local.get 6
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
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 6
          i32.load offset=52
        else
          local.get 4
        end
        i32.store
        local.get 0
        local.get 6
        i32.load offset=56
        i32.store offset=4
        local.get 0
        local.get 6
        i32.load16_u offset=60
        i32.store16 offset=8
        local.get 0
        local.get 8
        i32.store offset=12
      end
      local.get 6
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 12473
  ;; Initial table slot: 8054
  (func $fn_12473 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 60
    i32.add
    local.set 2
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      call $fn_435
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=68
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=68
      local.get 0
      i32.load offset=64
      local.set 1
      local.get 0
      local.get 3
      i32.store offset=64
      block  ;; label = @2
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
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=72
      local.tee 1
      i32.load offset=52
      local.tee 3
      i32.const 4
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 4
        i32.or
        i32.store offset=52
        local.get 1
        local.get 1
        i32.load
        i32.load offset=40
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=72
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=72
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
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=64
    local.tee 0
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.const 0
      i32.atomic.store8
      return
    end
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 2
    i32.const 0
    i32.atomic.store8
    local.get 0
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 12474
  ;; Initial table slot: 8051
  (func $fn_12474 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=56
      local.tee 10
      local.get 10
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 12
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 0
        local.get 8
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 11
      local.get 12
      i32.store offset=60
      local.get 0
      i32.const 1
      i32.atomic.rmw8.xchg_u offset=60
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 60
        i32.add
        call $fn_435
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=68
          if  ;; label = @4
            local.get 12
            local.get 12
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.set 13
            local.get 0
            i32.load offset=68
            local.set 10
            block  ;; label = @5
              block  ;; label = @6
                local.get 13
                if  ;; label = @7
                  local.get 0
                  i32.load offset=76
                  local.get 10
                  i32.load offset=172
                  i32.eq
                  br_if 4 (;@3;)
                  local.get 0
                  i32.const 0
                  i32.store offset=68
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 0
                i32.store offset=68
                local.get 10
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 10
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 10
              local.get 10
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 0
            i32.load offset=72
            local.set 10
            i32.const 0
            local.set 13
            local.get 0
            i32.const 0
            i32.store offset=72
            block  ;; label = @5
              local.get 10
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 10
              local.get 10
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 0
            i32.load offset=64
            local.tee 10
            i32.eqz
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=64
          local.tee 10
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        local.get 10
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 10
        local.set 13
      end
      local.get 0
      i32.const 0
      i32.atomic.store8 offset=60
      local.get 0
      i32.load offset=84
      local.set 10
      local.get 11
      local.get 0
      i32.load16_u offset=80
      i32.store16 offset=56
      local.get 11
      local.get 10
      i32.store offset=52
      local.get 11
      local.get 13
      i32.store offset=48
      local.get 11
      i32.const 60
      i32.add
      local.get 11
      i32.const 48
      i32.add
      local.get 11
      i32.const 32
      i32.add
      local.get 0
      i32.const 8
      i32.add
      call $fn_939
      local.tee 10
      call $fn_1590
      local.set 0
      local.get 10
      call $fn_251
      block  ;; label = @2
        local.get 11
        i32.load offset=48
        local.tee 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 10
        local.get 10
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      if  ;; label = @2
        local.get 3
        i32.load
        local.set 10
        local.get 3
        i32.const 0
        i32.store
        local.get 11
        local.get 10
        i32.store offset=28
        local.get 11
        local.get 5
        i64.load align=4
        local.tee 14
        i64.store offset=8
        local.get 11
        local.get 14
        i64.store offset=16
        local.get 0
        local.get 12
        local.get 1
        local.get 2
        local.get 11
        i32.const 28
        i32.add
        local.get 4
        local.get 11
        i32.const 8
        i32.add
        local.get 6
        local.get 7
        local.get 8
        local.get 9
        call $fn_6142
        block  ;; label = @3
          local.get 11
          i32.load offset=28
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $free
        end
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 9
      i32.const 0
      local.get 8
      call_indirect (type 2)
    end
    local.get 11
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12475
  ;; Initial table slot: 8050
  (func $fn_12475 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=56
      local.tee 7
      local.get 7
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 10
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 0
        local.get 5
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 8
      local.get 10
      i32.store offset=28
      local.get 0
      i32.const 1
      i32.atomic.rmw8.xchg_u offset=60
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 60
        i32.add
        call $fn_435
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=68
          if  ;; label = @4
            local.get 10
            local.get 10
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.set 9
            local.get 0
            i32.load offset=68
            local.set 7
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                if  ;; label = @7
                  local.get 0
                  i32.load offset=76
                  local.get 7
                  i32.load offset=172
                  i32.eq
                  br_if 4 (;@3;)
                  local.get 0
                  i32.const 0
                  i32.store offset=68
                  br 1 (;@6;)
                end
                local.get 0
                i32.const 0
                i32.store offset=68
                local.get 7
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              local.get 7
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 0
            i32.load offset=72
            local.set 7
            i32.const 0
            local.set 9
            local.get 0
            i32.const 0
            i32.store offset=72
            block  ;; label = @5
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 7
              local.get 7
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 0
            i32.load offset=64
            local.tee 7
            i32.eqz
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=64
          local.tee 7
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        local.get 7
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 7
        local.set 9
      end
      local.get 0
      i32.const 0
      i32.atomic.store8 offset=60
      local.get 0
      i32.load offset=84
      local.set 7
      local.get 8
      local.get 0
      i32.load16_u offset=80
      i32.store16 offset=24
      local.get 8
      local.get 7
      i32.store offset=20
      local.get 8
      local.get 9
      i32.store offset=16
      local.get 8
      i32.const 28
      i32.add
      local.get 8
      i32.const 16
      i32.add
      local.get 8
      local.get 0
      i32.const 8
      i32.add
      call $fn_939
      local.tee 7
      call $fn_1590
      local.set 0
      local.get 7
      call $fn_251
      block  ;; label = @2
        local.get 8
        i32.load offset=16
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        local.get 7
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 0
        local.get 5
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      local.get 10
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      call $fn_6145
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12476
  ;; Initial table slot: 8059
  (func $fn_12476 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.const 60
      i32.add
      call $fn_435
    end
    local.get 1
    i32.load offset=68
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=68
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 1
    i32.load offset=72
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=72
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
    local.get 1
    i32.load offset=64
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    i32.const 0
    i32.atomic.store8 offset=60
    local.get 1
    i32.load16_u offset=80
    local.set 6
    local.get 1
    i32.load offset=84
    local.set 7
    local.get 2
    i32.load
    local.set 3
    local.get 2
    i32.const 0
    i32.store
    local.get 4
    local.get 3
    i32.store offset=4
    local.get 4
    i32.load offset=4
    local.set 2
    local.get 1
    i64.load offset=12 align=4
    local.set 9
    local.get 4
    i32.const 0
    i32.store offset=4
    local.get 4
    local.get 9
    i64.store offset=12 align=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 1
    i32.load offset=56
    local.set 2
    i32.const 88
    call $allocate_or_abort_207
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    i32.load offset=8
    local.set 3
    local.get 4
    i32.const 0
    i32.store offset=8
    local.get 4
    i32.const 20
    i32.add
    local.tee 1
    local.get 3
    i32.store
    local.get 1
    local.get 4
    i64.load offset=12 align=4
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=60
    local.get 4
    i32.const 32
    i32.add
    local.get 5
    call $fn_486
    local.get 4
    i64.load offset=32
    local.set 9
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 4
    i32.const 40
    i32.add
    local.tee 3
    local.get 2
    i32.store
    local.get 3
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 3
    local.get 9
    i64.store offset=12 align=4
    local.get 4
    i32.const 60
    i32.add
    local.get 3
    i32.const 0
    call $fn_2178
    local.set 2
    local.get 3
    call $fn_211
    drop
    block  ;; label = @1
      local.get 4
      i32.load offset=60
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
    local.get 2
    local.get 7
    i32.store offset=84
    local.get 2
    local.get 6
    i32.store16 offset=80
    local.get 2
    i32.const 0
    i32.store offset=76
    local.get 2
    i64.const 0
    i64.store offset=68 align=4
    local.get 2
    local.get 5
    i32.store offset=64
    local.get 2
    i32.const 0
    i32.store8 offset=60
    local.get 2
    i32.const 1844836
    i32.store
    local.get 1
    call $fn_211
    drop
    local.get 0
    local.get 2
    i32.store
    local.get 4
    i32.const 8
    i32.add
    call $fn_211
    drop
    block  ;; label = @1
      local.get 4
      i32.load offset=4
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
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12477
  ;; Initial table slot: 8064
  (func $fn_12477 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=16
    local.set 6
    local.get 4
    i32.load
    local.set 7
    local.get 4
    i32.const 0
    i32.store
    local.get 5
    local.get 7
    i32.store offset=80
    local.get 5
    i32.load offset=80
    local.set 4
    local.get 5
    i32.const 0
    i32.store offset=80
    local.get 5
    i32.const 84
    i32.add
    local.tee 7
    local.get 6
    i32.store offset=8
    local.get 7
    local.get 3
    i32.store offset=4
    local.get 7
    local.get 4
    i32.store
    block  ;; label = @1
      local.get 5
      i32.load offset=80
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      call $free
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 2
            i32.load offset=8
            i32.load offset=116
            local.get 1
            i32.load offset=56
            i32.load offset=8
            i32.load offset=116
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.atomic.rmw8.xchg_u offset=60
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 1
          i32.const 60
          i32.add
          call $fn_435
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=68
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 1)
              local.set 4
              local.get 1
              i32.load offset=68
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=76
                    local.get 3
                    i32.load offset=172
                    i32.eq
                    br_if 4 (;@4;)
                    local.get 1
                    i32.const 0
                    i32.store offset=68
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 0
                  i32.store offset=68
                  local.get 3
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 3
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=72
              local.set 3
              i32.const 0
              local.set 4
              local.get 1
              i32.const 0
              i32.store offset=72
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 1
              i32.load offset=64
              local.tee 3
              i32.eqz
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=64
            local.tee 3
            br_if 0 (;@4;)
            i32.const 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 3
          local.set 4
        end
        local.get 1
        i32.const 0
        i32.atomic.store8 offset=60
        local.get 5
        local.get 2
        i32.store offset=12
        local.get 5
        i32.const 104
        i32.add
        local.get 7
        call $fn_939
        local.set 6
        local.get 5
        local.get 1
        i64.load offset=20 align=4
        i64.store offset=40 align=4
        local.get 5
        i32.const 12
        i32.add
        local.get 5
        i32.const 56
        i32.add
        local.get 6
        local.get 5
        i32.const 40
        i32.add
        call $fn_2811
        local.tee 8
        i32.const 1
        local.get 4
        i32.load8_u offset=171
        i32.const 0
        call $fn_1157
        local.set 3
        local.get 8
        call $fn_251
        local.get 6
        call $fn_251
        block  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=28
          local.tee 8
          i32.const 37
          i32.ge_u
          br_if 2 (;@1;)
          local.get 5
          i32.const 104
          i32.add
          local.tee 6
          local.get 7
          local.get 8
          i32.const 2
          i32.shl
          i32.const 871328
          i32.add
          i32.load
          call $fn_824
          local.get 7
          local.get 6
          call $fn_390
          local.get 6
          call $fn_211
          drop
          local.get 5
          i32.const 40
          i32.add
          local.get 2
          local.get 1
          local.get 1
          local.get 1
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          local.get 3
          i32.load offset=8
          local.tee 6
          if (result i32)  ;; label = @4
            local.get 6
            local.get 6
            i32.load
            i32.load offset=20
            call_indirect (type 1)
          else
            i32.const 0
          end
          call $fn_935
          local.get 5
          local.get 5
          i32.load16_u offset=48
          i32.store16 offset=36
          local.get 5
          i64.load offset=40 align=4
          local.set 12
          local.get 5
          i32.const 0
          i32.store offset=40
          local.get 5
          local.get 12
          i64.store offset=28 align=4
          local.get 5
          i32.const 28
          i32.add
          local.get 1
          i32.load offset=16
          i32.const 908636
          i32.const 0
          call $fn_535
          block  ;; label = @4
            local.get 5
            i32.load offset=28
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
          local.get 5
          i32.const 104
          i32.add
          local.tee 6
          local.get 1
          i32.const 8
          i32.add
          call $fn_939
          local.tee 1
          local.get 5
          i32.const 12
          i32.add
          local.get 7
          call $fn_939
          local.tee 8
          call $fn_1274
          local.set 9
          local.get 8
          call $fn_251
          local.get 1
          call $fn_251
          local.get 5
          local.get 3
          i32.load offset=36
          i64.load offset=120
          local.tee 12
          i64.store32 offset=112
          local.get 5
          i64.const 0
          i64.store offset=104 align=4
          local.get 5
          local.get 12
          i64.const 32
          i64.shr_u
          i64.store32 offset=116
          local.get 3
          local.get 6
          local.get 9
          call $fn_1267
          local.get 2
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 3
          i32.load offset=8
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 3
          i32.load16_u offset=16
          local.set 9
          local.get 3
          i32.load offset=12
          local.set 10
          i32.const 88
          call $allocate_or_abort_207
          local.get 7
          i32.load
          local.set 6
          local.get 7
          i32.const 0
          i32.store
          local.get 5
          i32.const 12
          i32.add
          local.tee 1
          local.get 6
          i32.store
          local.get 1
          local.get 7
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 5
          local.get 2
          i32.store offset=124
          local.get 5
          i32.const 96
          i32.add
          local.get 8
          call $fn_486
          local.get 5
          i64.load offset=96
          local.set 12
          local.get 1
          i32.load
          local.set 2
          local.get 1
          i32.const 0
          i32.store
          local.get 5
          i32.const 104
          i32.add
          local.tee 6
          local.get 2
          i32.store
          local.get 6
          local.get 1
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 6
          local.get 12
          i64.store offset=12 align=4
          local.get 5
          i32.const 124
          i32.add
          local.get 6
          i32.const 0
          call $fn_2178
          local.set 2
          local.get 6
          call $fn_211
          drop
          block  ;; label = @4
            local.get 5
            i32.load offset=124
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
          local.get 2
          local.get 10
          i32.store offset=84
          local.get 2
          local.get 9
          i32.store16 offset=80
          local.get 2
          i32.const 0
          i32.store offset=76
          local.get 2
          i64.const 0
          i64.store offset=68 align=4
          local.get 2
          local.get 8
          i32.store offset=64
          local.get 2
          i32.const 0
          i32.store8 offset=60
          local.get 2
          i32.const 1844836
          i32.store
          local.get 1
          call $fn_211
          drop
          local.get 0
          local.get 2
          i32.store
          block  ;; label = @4
            local.get 5
            i32.load offset=40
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
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 4
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 7
      call $fn_211
      drop
      local.get 5
      i32.const 128
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12478
  ;; Public source: portable::cmplt_imm_int(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 670
  (func $fn_12478 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    i32x4.lt_s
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
  ;; Function 12479
  ;; Initial table slot: 8044
  (func $fn_12479 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 60
    i32.add
    local.set 1
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      call $fn_435
    end
    local.get 0
    i32.load offset=64
    local.tee 0
    i32.atomic.load offset=188
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      i32.atomic.store offset=188
    end
    local.get 0
    i32.atomic.load offset=188
    local.get 1
    i32.const 0
    i32.atomic.store8)
  ;; Function 12480
  ;; Initial table slot: 8060
  (func $fn_12480 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=8
          i32.load offset=116
          local.get 1
          i32.load offset=56
          i32.load offset=8
          i32.load offset=116
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        call $fn_1833
        local.get 0
        i32.const 0
        i32.store16 align=1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 60
      i32.add
      local.set 7
      local.get 1
      i32.const 1
      i32.atomic.rmw8.xchg_u offset=60
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 7
        call $fn_435
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=68
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.set 6
            local.get 1
            i32.load offset=68
            local.set 4
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                if  ;; label = @7
                  local.get 1
                  i32.load offset=76
                  local.get 4
                  i32.load offset=172
                  i32.eq
                  br_if 4 (;@3;)
                  local.get 1
                  i32.const 0
                  i32.store offset=68
                  br 1 (;@6;)
                end
                local.get 1
                i32.const 0
                i32.store offset=68
                local.get 4
                i32.eqz
                br_if 1 (;@5;)
              end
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
            i32.load offset=72
            local.set 4
            i32.const 0
            local.set 6
            local.get 1
            i32.const 0
            i32.store offset=72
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
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 1
            i32.load offset=64
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=64
          local.tee 4
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 4
        local.set 6
      end
      local.get 7
      i32.const 0
      i32.atomic.store8
      local.get 5
      local.get 2
      i32.store offset=16
      local.get 5
      local.get 6
      i32.const 0
      i32.ne
      i32.store offset=24
      local.get 5
      local.get 6
      i32.store offset=28
      local.get 5
      local.get 5
      i32.const 28
      i32.add
      i32.store offset=20
      local.get 5
      local.get 5
      i64.load offset=20 align=4
      i64.store offset=8
      local.get 0
      local.get 5
      i32.const 16
      i32.add
      local.get 5
      i32.const 8
      i32.add
      local.get 3
      call $fn_1264
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      local.get 6
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 12481
  ;; Initial table slot: 8049
  (func $fn_12481 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 60
      i32.add
      call $fn_435
    end
    local.get 0
    i32.load offset=64
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.tee 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load8_u offset=171
    local.get 0
    i32.const 0
    i32.atomic.store8 offset=60)
  ;; Function 12482
  ;; Initial table slot: 8048
  (func $fn_12482 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 60
      i32.add
      call $fn_435
    end
    local.get 0
    i32.load offset=64
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    call $fn_595
    local.get 0
    i32.const 0
    i32.atomic.store8 offset=60)
  ;; Function 12483
  ;; Initial table slot: 8043
  (func $fn_12483 (type 0) (param i32)
    local.get 0
    call $fn_3747
    call $free)
  ;; Function 12484
  ;; Public source: GrBicubicEffect::clone() const | src/gpu/ganesh/effects/GrBicubicEffect.cpp | match: exact
  ;; Initial table slot: 8034
  (func $fn_12484 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 60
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
    i32.const 1844772
    i32.store
    local.get 1
    local.get 0
    i64.load offset=44 align=4
    i64.store offset=44 align=4
    local.get 1
    local.get 0
    i32.load offset=52
    i32.store offset=52
    local.get 1
    local.get 0
    i32.load offset=56
    i32.store offset=56
    local.get 1)
  ;; Function 12485
  ;; Public source: GrBicubicEffect::name() const | src/gpu/ganesh/effects/GrBicubicEffect.cpp | match: exact
  ;; Initial table slot: 8033
  (func $fn_12485 (type 1) (param i32) (result i32)
    i32.const 68905)
  ;; Function 12486
  ;; Public source: GrBicubicEffect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrBicubicEffect.cpp | match: exact
  ;; Initial table slot: 8038
  (func $fn_12486 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      local.get 1
      i32.load offset=52
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=56
      local.get 1
      i32.load offset=56
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=44
      local.get 1
      f32.load offset=44
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=48
      local.get 1
      f32.load offset=48
      f32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 12487
  ;; Public source: portable::cmplt_4_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 669
  (func $fn_12487 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=64
    f32x4.lt
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=80
    f32x4.lt
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=96
    f32x4.lt
    v128.store offset=32
    local.get 12
    local.get 12
    v128.load offset=48
    local.get 12
    v128.load offset=112
    f32x4.lt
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
  ;; Function 12488
  ;; Public source: GrBicubicEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrBicubicEffect.cpp | match: exact
  ;; Initial table slot: 8036
  (func $fn_12488 (type 1) (param i32) (result i32)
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
    i32.const -1
    i32.store offset=28
    local.get 0
    i64.const -4647714812233515008
    i64.store offset=20 align=4
    local.get 0
    i32.const 1844812
    i32.store
    local.get 0)
  ;; Function 12489
  ;; Public source: GrBicubicEffect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrBicubicEffect.cpp | match: exact
  ;; Initial table slot: 8037
  (func $fn_12489 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=52
    local.set 3
    local.get 0
    i32.load offset=56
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
    local.set 4
    local.get 1
    local.get 1
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 3
    local.get 0
    i32.const 2
    i32.shl
    i32.or
    local.get 1
    local.get 4
    call_indirect (type 6)
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12490
  ;; Public source: GrBicubicEffect::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrBicubicEffect.cpp | match: exact
  ;; Initial table slot: 8041
  (func $fn_12490 (type 4) (param i32 i32 i32)
    (local i32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      f32.load offset=20
      local.get 2
      f32.load offset=44
      f32.eq
      if  ;; label = @2
        local.get 0
        f32.load offset=24
        local.get 2
        f32.load offset=48
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i64.load offset=44 align=4
      local.tee 8
      i64.store offset=20 align=4
      local.get 0
      i32.load offset=28
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=28
      local.get 3
      i32.const 0
      i32.store offset=20
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 3
      local.get 8
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 4
      f32.neg
      f32.store offset=44
      local.get 3
      local.get 8
      i32.wrap_i64
      f32.reinterpret_i32
      local.tee 5
      f32.const 0x1.555556p-3 (;=0.166667;)
      f32.mul
      local.tee 6
      f32.store offset=8
      local.get 3
      local.get 6
      f32.store
      local.get 3
      local.get 6
      local.get 4
      f32.add
      f32.store offset=60
      local.get 3
      local.get 5
      f32.const -0x1.555556p-3 (;=-0.166667;)
      f32.mul
      local.get 4
      f32.sub
      f32.store offset=48
      local.get 3
      local.get 5
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.tee 6
      local.get 4
      local.get 4
      f32.add
      local.tee 7
      f32.add
      f32.store offset=32
      local.get 3
      local.get 6
      local.get 4
      f32.add
      f32.store offset=24
      local.get 3
      local.get 5
      f32.const -0x1p-1 (;=-0.5;)
      f32.mul
      local.get 4
      f32.sub
      f32.store offset=16
      local.get 3
      local.get 5
      f32.const -0x1.555556p-2 (;=-0.333333;)
      f32.mul
      f32.const 0x1p+0 (;=1;)
      f32.add
      f32.store offset=4
      local.get 3
      local.get 4
      local.get 5
      f32.const 0x1.8p+0 (;=1.5;)
      f32.mul
      local.tee 6
      f32.const -0x1p+1 (;=-2;)
      f32.add
      f32.add
      f32.store offset=56
      local.get 3
      f32.const 0x1p+1 (;=2;)
      local.get 6
      f32.sub
      local.get 4
      f32.sub
      f32.store offset=52
      local.get 3
      local.get 5
      f32.const -0x1.4p+1 (;=-2.5;)
      f32.mul
      f32.const 0x1.8p+1 (;=3;)
      f32.add
      local.get 7
      f32.sub
      f32.store offset=40
      local.get 3
      local.get 4
      local.get 5
      local.get 5
      f32.add
      f32.const -0x1.8p+1 (;=-3;)
      f32.add
      f32.add
      f32.store offset=36
      local.get 1
      local.get 0
      local.get 3
      local.get 1
      i32.load
      i32.load offset=80
      call_indirect (type 4)
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 12491
  ;; Public source: GrBicubicEffect::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrBicubicEffect.cpp | match: close
  ;; Initial table slot: 8040
  (func $fn_12491 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 304
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 4
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.load offset=12
    local.tee 10
    i32.const 2
    i32.const 26
    i32.const 32840
    i32.const 1
    i32.const 0
    local.get 2
    i32.const 300
    i32.add
    local.get 3
    i32.load
    i32.load offset=52
    call_indirect (type 15)
    i32.store offset=28
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 10
        i32.load offset=52
        local.tee 3
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 2
          local.get 1
          i32.load offset=24
          i32.store offset=176
          local.get 4
          i32.add
          i32.const 98915
          local.get 2
          i32.const 176
          i32.add
          call $fn_213
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 3
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 103102
          call $fn_224
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 3
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 85328
          call $fn_224
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 2
          local.get 2
          i32.load offset=300
          i32.store offset=160
          local.get 4
          i32.add
          i32.const 93418
          local.get 2
          i32.const 160
          i32.add
          call $fn_213
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.get 2
          local.get 2
          i32.load offset=300
          i32.store offset=144
          local.get 4
          i32.add
          i32.const 92663
          local.get 2
          i32.const 144
          i32.add
          call $fn_213
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 3
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 86855
          call $fn_224
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 2
            i32.const -1
            i32.store offset=128
            local.get 2
            local.get 3
            i32.const 1
            i32.sub
            local.tee 5
            i32.store offset=132
            local.get 2
            i32.const 288
            i32.add
            local.tee 6
            i32.const 109947
            local.get 2
            i32.const 128
            i32.add
            call $fn_421
            local.get 2
            i32.load offset=288
            local.set 7
            local.get 2
            local.get 2
            i32.load offset=292
            local.get 2
            i32.load8_s offset=299
            local.tee 8
            local.get 8
            i32.const 0
            i32.lt_s
            local.tee 8
            select
            i32.store offset=276
            local.get 2
            local.get 7
            local.get 6
            local.get 8
            select
            i32.store offset=272
            local.get 2
            local.get 2
            i64.load offset=272 align=4
            i64.store offset=120
            local.get 2
            i32.const 284
            i32.add
            local.tee 6
            local.get 0
            i32.const 0
            i32.const 0
            i32.const 0
            local.get 1
            local.get 2
            i32.const 120
            i32.add
            call $fn_430
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 7
            local.get 2
            i32.const 0
            i32.store offset=112
            local.get 2
            local.get 2
            i32.load offset=284
            i32.const 8
            i32.add
            i32.store offset=116
            local.get 4
            local.get 7
            i32.add
            i32.const 84033
            local.get 2
            i32.const 112
            i32.add
            call $fn_213
            local.get 6
            call $fn_209
            local.set 6
            local.get 2
            i32.load8_s offset=299
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load offset=296
              drop
              local.get 2
              i32.load offset=288
              call $free
            end
            local.get 2
            i32.const 0
            i32.store offset=96
            local.get 2
            local.get 5
            i32.store offset=100
            local.get 2
            i32.const 288
            i32.add
            local.tee 7
            i32.const 109947
            local.get 2
            i32.const 96
            i32.add
            call $fn_421
            local.get 2
            i32.load offset=288
            local.set 8
            local.get 2
            local.get 2
            i32.load offset=292
            local.get 2
            i32.load8_s offset=299
            local.tee 9
            local.get 9
            i32.const 0
            i32.lt_s
            local.tee 9
            select
            i32.store offset=276
            local.get 2
            local.get 8
            local.get 7
            local.get 9
            select
            i32.store offset=272
            local.get 2
            local.get 2
            i64.load offset=272 align=4
            i64.store offset=88
            local.get 6
            local.get 0
            i32.const 0
            i32.const 0
            i32.const 0
            local.get 1
            local.get 2
            i32.const 88
            i32.add
            call $fn_430
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 7
            local.get 2
            local.get 6
            i32.load
            i32.const 8
            i32.add
            i32.store offset=84
            local.get 2
            i32.const 1
            i32.store offset=80
            local.get 4
            local.get 7
            i32.add
            i32.const 84033
            local.get 2
            i32.const 80
            i32.add
            call $fn_213
            local.get 6
            call $fn_209
            local.set 6
            local.get 2
            i32.load8_s offset=299
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load offset=296
              drop
              local.get 2
              i32.load offset=288
              call $free
            end
            local.get 2
            i32.const 1
            i32.store offset=64
            local.get 2
            local.get 5
            i32.store offset=68
            local.get 2
            i32.const 288
            i32.add
            local.tee 7
            i32.const 109947
            local.get 2
            i32.const -64
            i32.sub
            call $fn_421
            local.get 2
            i32.load offset=288
            local.set 8
            local.get 2
            local.get 2
            i32.load offset=292
            local.get 2
            i32.load8_s offset=299
            local.tee 9
            local.get 9
            i32.const 0
            i32.lt_s
            local.tee 9
            select
            i32.store offset=276
            local.get 2
            local.get 8
            local.get 7
            local.get 9
            select
            i32.store offset=272
            local.get 2
            local.get 2
            i64.load offset=272 align=4
            i64.store offset=56
            local.get 6
            local.get 0
            i32.const 0
            i32.const 0
            i32.const 0
            local.get 1
            local.get 2
            i32.const 56
            i32.add
            call $fn_430
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 7
            local.get 2
            local.get 6
            i32.load
            i32.const 8
            i32.add
            i32.store offset=52
            local.get 2
            i32.const 2
            i32.store offset=48
            local.get 4
            local.get 7
            i32.add
            i32.const 84033
            local.get 2
            i32.const 48
            i32.add
            call $fn_213
            local.get 6
            call $fn_209
            local.set 6
            local.get 2
            i32.load8_s offset=299
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load offset=296
              drop
              local.get 2
              i32.load offset=288
              call $free
            end
            local.get 2
            i32.const 2
            i32.store offset=32
            local.get 2
            local.get 5
            i32.store offset=36
            local.get 2
            i32.const 288
            i32.add
            local.tee 5
            i32.const 109947
            local.get 2
            i32.const 32
            i32.add
            call $fn_421
            local.get 2
            i32.load offset=288
            local.set 7
            local.get 2
            local.get 2
            i32.load offset=292
            local.get 2
            i32.load8_s offset=299
            local.tee 8
            local.get 8
            i32.const 0
            i32.lt_s
            local.tee 8
            select
            i32.store offset=276
            local.get 2
            local.get 7
            local.get 5
            local.get 8
            select
            i32.store offset=272
            local.get 2
            local.get 2
            i64.load offset=272 align=4
            i64.store offset=24
            local.get 6
            local.get 0
            i32.const 0
            i32.const 0
            i32.const 0
            local.get 1
            local.get 2
            i32.const 24
            i32.add
            call $fn_430
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 5
            local.get 2
            local.get 6
            i32.load
            i32.const 8
            i32.add
            i32.store offset=20
            local.get 2
            i32.const 3
            i32.store offset=16
            local.get 4
            local.get 5
            i32.add
            i32.const 84033
            local.get 2
            i32.const 16
            i32.add
            call $fn_213
            local.get 6
            call $fn_209
            drop
            local.get 2
            i32.load8_s offset=299
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load offset=296
              drop
              local.get 2
              i32.load offset=288
              call $free
            end
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 5
            local.get 2
            local.get 3
            i32.store
            local.get 4
            local.get 5
            i32.add
            i32.const 86931
            local.get 2
            call $fn_213
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.tee 0
          i32.add
          local.tee 3
          i32.load offset=300
          local.tee 1
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          i32.const 89780
          br 1 (;@2;)
        end
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 5
        local.get 1
        i32.load offset=24
        local.set 6
        local.get 2
        i32.const 25582
        i32.const 26541
        local.get 3
        select
        i32.store offset=260
        local.get 2
        local.get 6
        i32.store offset=256
        local.get 4
        local.get 5
        i32.add
        i32.const 89248
        local.get 2
        i32.const 256
        i32.add
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 103073
        call $fn_224
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 85328
        call $fn_224
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 85346
        call $fn_224
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 2
        local.get 2
        i32.load offset=300
        i32.store offset=240
        local.get 4
        i32.add
        i32.const 96840
        local.get 2
        i32.const 240
        i32.add
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 86919
        call $fn_224
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=296
          local.get 2
          i64.const 0
          i64.store offset=288
          block  ;; label = @4
            local.get 10
            i32.load offset=52
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 1
              i32.load offset=24
              i32.store offset=212
              local.get 2
              local.get 3
              i32.const 1
              i32.sub
              i32.store offset=208
              local.get 2
              i32.const 272
              i32.add
              i32.const 108549
              local.get 2
              i32.const 208
              i32.add
              call $fn_421
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=24
            local.set 5
            local.get 2
            local.get 3
            i32.const 1
            i32.sub
            i32.store offset=228
            local.get 2
            local.get 5
            i32.store offset=224
            local.get 2
            i32.const 272
            i32.add
            i32.const 109970
            local.get 2
            i32.const 224
            i32.add
            call $fn_421
          end
          local.get 2
          i32.load8_s offset=299
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=296
            drop
            local.get 2
            i32.load offset=288
            call $free
          end
          local.get 2
          local.get 2
          i32.load offset=280
          i32.store offset=296
          local.get 2
          local.get 2
          i64.load offset=272 align=4
          i64.store offset=288
          local.get 2
          i32.load offset=288
          local.set 5
          local.get 2
          local.get 2
          i32.load offset=292
          local.get 2
          i32.load8_s offset=299
          local.tee 6
          local.get 6
          i32.const 0
          i32.lt_s
          local.tee 6
          select
          i32.store offset=276
          local.get 2
          local.get 5
          local.get 2
          i32.const 288
          i32.add
          local.get 6
          select
          i32.store offset=272
          local.get 2
          local.get 2
          i64.load offset=272 align=4
          i64.store offset=200
          local.get 2
          i32.const 284
          i32.add
          local.tee 5
          local.get 0
          i32.const 0
          i32.const 0
          i32.const 0
          local.get 1
          local.get 2
          i32.const 200
          i32.add
          call $fn_430
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 6
          local.get 2
          local.get 3
          i32.store offset=192
          local.get 2
          local.get 2
          i32.load offset=284
          i32.const 8
          i32.add
          i32.store offset=196
          local.get 4
          local.get 6
          i32.add
          i32.const 84053
          local.get 2
          i32.const 192
          i32.add
          call $fn_213
          local.get 5
          call $fn_209
          drop
          local.get 2
          i32.load8_s offset=299
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=296
            drop
            local.get 2
            i32.load offset=288
            call $free
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.tee 0
        i32.add
        local.tee 3
        i32.load offset=300
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        i32.const 82527
      end
      local.set 3
      local.get 0
      local.get 4
      i32.add
      i32.load offset=84
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 3
      call $fn_224
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 10
              i32.load offset=56
              br_table 0 (;@5;) 1 (;@4;) 3 (;@2;)
            end
            local.get 4
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.tee 0
            i32.add
            local.tee 3
            i32.load offset=300
            local.tee 1
            i32.const 0
            i32.lt_s
            br_if 3 (;@1;)
            local.get 1
            local.get 3
            i32.load offset=88
            i32.ge_s
            br_if 3 (;@1;)
            i32.const 95097
            br 1 (;@3;)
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
          local.tee 1
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 98050
          call $fn_224
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.tee 0
          i32.add
          local.tee 3
          i32.load offset=300
          local.tee 1
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          i32.const 103262
        end
        local.set 3
        local.get 0
        local.get 4
        i32.add
        i32.load offset=84
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        call $fn_224
      end
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 84771
      i32.const 0
      call $fn_213
      local.get 2
      i32.const 304
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12492
  ;; Public source: GrYUVtoRGBEffect::onMakeProgramImpl() const::Impl::onSetData(GrGLSLProgramDataManager const&, GrFragmentProcessor const&) | src/gpu/ganesh/effects/GrYUVtoRGBEffect.cpp | match: likely
  ;; Initial table slot: 8031
  (func $fn_12492 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    local.get 2
    i32.load offset=76
    local.tee 6
    i32.const 64
    i32.ne
    if  ;; label = @1
      local.get 4
      i32.const -64
      i32.sub
      local.set 5
      global.get 0
      i32.const 208
      i32.sub
      local.tee 3
      global.set 0
      block  ;; label = @2
        local.get 6
        i32.const 64
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 4
          i32.add
          i32.const 0
          i32.const 76
          memory.fill
          local.get 5
          i32.const 1065353216
          i32.store offset=48
          local.get 5
          i32.const 1065353216
          i32.store offset=72
          local.get 5
          i32.const 1065353216
          i32.store offset=24
          local.get 5
          i32.const 1065353216
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        i32.const 128
        i32.add
        local.get 6
        call $fn_6233
        local.get 3
        i32.load offset=132
        local.tee 7
        if  ;; label = @3
          local.get 5
          local.get 7
          i32.const 80
          memory.copy
          br 1 (;@2;)
        end
        local.get 3
        i32.const 128
        i32.add
        local.get 6
        i32.const 12
        i32.mul
        i32.const 866016
        i32.add
        local.tee 6
        i32.load
        local.get 6
        i32.load offset=8
        local.get 6
        i32.load offset=4
        call $fn_6232
        local.get 3
        i32.const 871312
        v128.load align=4
        v128.store offset=48 align=8
        local.get 3
        i32.const 871296
        v128.load align=4
        v128.store offset=32 align=8
        local.get 3
        i32.const 871280
        v128.load align=4
        v128.store offset=16 align=8
        local.get 3
        i32.const 871264
        v128.load align=4
        v128.store align=8
        local.get 3
        f32.load offset=128
        local.set 8
        local.get 3
        f32.load offset=148
        local.set 9
        local.get 3
        f32.load offset=168
        local.set 10
        local.get 3
        f32.load offset=132
        local.set 11
        local.get 3
        f32.load offset=152
        local.set 12
        local.get 3
        f32.load offset=172
        local.set 13
        local.get 3
        f32.load offset=136
        local.set 14
        local.get 3
        f32.load offset=156
        local.set 15
        local.get 3
        f32.load offset=176
        local.set 16
        local.get 3
        f32.load offset=144
        local.set 17
        local.get 3
        f32.load offset=164
        local.set 18
        local.get 3
        f32.load offset=184
        local.set 19
        local.get 3
        i32.const 1065353216
        i32.store offset=124
        local.get 3
        local.get 19
        f32.store offset=120
        local.get 3
        local.get 18
        f32.store offset=116
        local.get 3
        local.get 17
        f32.store offset=112
        local.get 3
        i32.const 0
        i32.store offset=108
        local.get 3
        local.get 16
        f32.store offset=104
        local.get 3
        local.get 15
        f32.store offset=100
        local.get 3
        local.get 14
        f32.store offset=96
        local.get 3
        i32.const 0
        i32.store offset=92
        local.get 3
        local.get 13
        f32.store offset=88
        local.get 3
        local.get 12
        f32.store offset=84
        local.get 3
        local.get 11
        f32.store offset=80
        local.get 3
        i32.const 0
        i32.store offset=76
        local.get 3
        local.get 10
        f32.store offset=72
        local.get 3
        local.get 9
        f32.store offset=68
        local.get 3
        local.get 8
        f32.store offset=64
        local.get 3
        i32.const -64
        i32.sub
        local.get 3
        call $fn_2130
        drop
        local.get 5
        local.get 3
        f32.load
        f32.store
        local.get 5
        local.get 3
        f32.load offset=16
        f32.store offset=4
        local.get 3
        f32.load offset=32
        local.set 8
        local.get 5
        i32.const 0
        i32.store offset=12
        local.get 5
        local.get 8
        f32.store offset=8
        local.get 5
        local.get 3
        f32.load offset=48
        f32.store offset=16
        local.get 5
        local.get 3
        f32.load offset=4
        f32.store offset=20
        local.get 5
        local.get 3
        f32.load offset=20
        f32.store offset=24
        local.get 3
        f32.load offset=36
        local.set 8
        local.get 5
        i32.const 0
        i32.store offset=32
        local.get 5
        local.get 8
        f32.store offset=28
        local.get 5
        local.get 3
        f32.load offset=52
        f32.store offset=36
        local.get 5
        local.get 3
        f32.load offset=8
        f32.store offset=40
        local.get 5
        local.get 3
        f32.load offset=24
        f32.store offset=44
        local.get 3
        f32.load offset=40
        local.set 8
        local.get 5
        i32.const 0
        i32.store offset=52
        local.get 5
        local.get 8
        f32.store offset=48
        local.get 3
        f32.load offset=56
        local.set 8
        local.get 5
        i32.const 0
        i32.store offset=76
        local.get 5
        local.get 8
        f32.store offset=56
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
        v128.store offset=60 align=4
      end
      local.get 3
      i32.const 208
      i32.add
      global.set 0
      local.get 4
      local.get 4
      f32.load offset=64
      f32.store offset=16
      local.get 4
      local.get 4
      i64.load offset=68 align=4
      i64.store offset=20 align=4
      local.get 4
      local.get 4
      f32.load offset=84
      f32.store offset=28
      local.get 4
      local.get 4
      i64.load offset=88
      i64.store offset=32
      local.get 4
      local.get 4
      f32.load offset=104
      f32.store offset=40
      local.get 4
      local.get 4
      i64.load offset=108 align=4
      i64.store offset=44 align=4
      local.get 4
      local.get 4
      f32.load offset=80
      f32.store offset=4
      local.get 4
      local.get 4
      f32.load offset=100
      f32.store offset=8
      local.get 4
      local.get 4
      f32.load offset=120
      f32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=20
      local.get 4
      i32.const 16
      i32.add
      local.get 1
      i32.load
      i32.load offset=76
      call_indirect (type 4)
      local.get 1
      local.get 0
      i32.load offset=24
      i32.const 1
      local.get 4
      i32.const 4
      i32.add
      local.get 1
      i32.load
      i32.load offset=52
      call_indirect (type 6)
    end
    local.get 0
    i32.load offset=28
    local.tee 6
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 4
      local.get 2
      v128.load offset=84 align=4
      v128.store offset=64
      local.get 4
      local.get 2
      f32.load offset=100
      f32.store offset=80
      local.get 2
      f32.load offset=104
      local.set 8
      local.get 4
      i32.const 1065353216
      i32.store offset=96
      local.get 4
      i64.const 0
      i64.store offset=88
      local.get 4
      local.get 8
      f32.store offset=84
      local.get 1
      local.get 6
      local.get 4
      i32.const -64
      i32.sub
      local.get 1
      i32.load
      i32.load offset=76
      call_indirect (type 4)
    end
    local.get 0
    i32.load offset=32
    local.tee 0
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 0
      local.get 2
      f32.load offset=124
      local.get 2
      f32.load offset=128
      local.get 2
      f32.load offset=132
      local.get 2
      f32.load offset=136
      local.get 1
      i32.load
      i32.load offset=64
      call_indirect (type 43)
    end
    local.get 4
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 12493
  ;; Public source: GrYUVtoRGBEffect::onMakeProgramImpl() const::Impl::emitCode(GrFragmentProcessor::ProgramImpl::EmitArgs&) | src/gpu/ganesh/effects/GrYUVtoRGBEffect.cpp | match: close
  ;; Initial table slot: 8030
  (func $fn_12493 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 352
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 4
    local.get 1
    i32.load offset=12
    local.tee 7
    i32.load offset=20
    local.set 15
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load8_u offset=80
          br_if 0 (;@3;)
          local.get 7
          i32.load8_u offset=81
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          i32.const 126303
          br 1 (;@2;)
        end
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 2
        local.get 1
        i32.load offset=24
        i32.store offset=304
        local.get 4
        i32.add
        i32.const 83732
        local.get 2
        i32.const 304
        i32.add
        call $fn_213
        local.get 7
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 3
          i32.load offset=300
          local.tee 5
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 5
          local.get 3
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          i32.load offset=84
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.const 89323
          call $fn_224
        end
        i32.const 37010
        local.get 7
        i32.load8_u offset=81
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        drop
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 3
        i32.load offset=300
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.load offset=88
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=84
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.const 89275
        call $fn_224
        i32.const 37010
      end
      local.set 16
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 84661
      i32.const 0
      call $fn_213
      local.get 7
      i32.load offset=68
      local.set 12
      block  ;; label = @2
        local.get 7
        i32.load8_u offset=82
        i32.eqz
        if  ;; label = @3
          local.get 15
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 7
            i32.const 44
            i32.add
            local.set 17
            i32.const 4
            i32.const 3
            local.get 12
            i32.const 0
            i32.ge_s
            select
            local.set 18
            loop  ;; label = @5
              local.get 2
              i32.const 0
              i32.store offset=336
              local.get 2
              i64.const 0
              i64.store offset=328
              local.get 2
              i32.const 0
              i32.store offset=320
              local.get 2
              i64.const 0
              i64.store offset=312
              i32.const 0
              local.set 11
              loop  ;; label = @6
                local.get 13
                local.get 17
                local.get 11
                i32.const 3
                i32.shl
                i32.add
                local.tee 3
                i32.load
                i32.eq
                if  ;; label = @7
                  local.get 11
                  i32.const 70153
                  i32.add
                  i32.load8_u
                  local.set 14
                  local.get 3
                  i32.load offset=4
                  local.set 19
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block (result i32)  ;; label = @15
                                  local.get 2
                                  i32.load8_s offset=339
                                  local.tee 5
                                  i32.const 0
                                  i32.ge_s
                                  if  ;; label = @16
                                    i32.const 10
                                    local.set 3
                                    local.get 5
                                    i32.const 10
                                    i32.ne
                                    br_if 4 (;@12;)
                                    local.get 2
                                    i32.const 328
                                    i32.add
                                    local.set 8
                                    i32.const 24
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  i32.load offset=332
                                  local.tee 3
                                  local.get 2
                                  i32.load offset=336
                                  i32.const 2147483647
                                  i32.and
                                  local.tee 9
                                  i32.const 1
                                  i32.sub
                                  local.tee 5
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 2
                                    i32.load offset=328
                                    local.set 6
                                    br 3 (;@13;)
                                  end
                                  local.get 9
                                  i32.const 2147483640
                                  i32.eq
                                  br_if 5 (;@10;)
                                  i32.const 2147483639
                                  local.set 10
                                  local.get 2
                                  i32.load offset=328
                                  local.set 8
                                  local.get 5
                                  i32.const 1073741810
                                  i32.gt_u
                                  if  ;; label = @16
                                    local.get 5
                                    local.set 3
                                    br 2 (;@14;)
                                  end
                                  local.get 5
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 0
                                    local.set 3
                                    i32.const 11
                                    br 1 (;@15;)
                                  end
                                  i32.const 11
                                  local.get 5
                                  local.tee 3
                                  i32.const 1
                                  i32.shl
                                  i32.const 7
                                  i32.or
                                  i32.const 1
                                  i32.add
                                  local.get 3
                                  i32.const 6
                                  i32.lt_u
                                  select
                                end
                                local.set 10
                                local.get 3
                                i32.const 1
                                i32.add
                                local.set 9
                              end
                              local.get 10
                              call $allocate_or_abort_207
                              local.set 6
                              block  ;; label = @14
                                local.get 3
                                i32.eqz
                                local.tee 5
                                br_if 0 (;@14;)
                                local.get 5
                                br_if 0 (;@14;)
                                local.get 6
                                local.get 8
                                local.get 3
                                memory.copy
                              end
                              local.get 9
                              i32.const 11
                              i32.ne
                              if  ;; label = @14
                                local.get 8
                                call $free
                              end
                              local.get 2
                              local.get 6
                              i32.store offset=328
                              local.get 2
                              local.get 10
                              i32.const -2147483648
                              i32.or
                              i32.store offset=336
                            end
                            local.get 2
                            local.get 3
                            i32.const 1
                            i32.add
                            i32.store offset=332
                            br 1 (;@11;)
                          end
                          local.get 2
                          local.get 5
                          i32.const 1
                          i32.add
                          i32.const 127
                          i32.and
                          i32.store8 offset=339
                          local.get 2
                          i32.const 328
                          i32.add
                          local.set 6
                          local.get 5
                          local.set 3
                        end
                        local.get 3
                        local.get 6
                        i32.add
                        local.tee 3
                        i32.const 0
                        i32.store8 offset=1
                        local.get 3
                        local.get 14
                        i32.store8
                        local.get 19
                        i32.const 70153
                        i32.add
                        i32.load8_u
                        local.set 14
                        block  ;; label = @11
                          block  ;; label = @12
                            block (result i32)  ;; label = @13
                              local.get 2
                              i32.load8_s offset=323
                              local.tee 5
                              i32.const 0
                              i32.ge_s
                              if  ;; label = @14
                                i32.const 10
                                local.set 3
                                local.get 5
                                i32.const 10
                                i32.ne
                                br_if 5 (;@9;)
                                local.get 2
                                i32.const 312
                                i32.add
                                local.set 10
                                i32.const 24
                                br 1 (;@13;)
                              end
                              local.get 2
                              i32.load offset=316
                              local.tee 3
                              local.get 2
                              i32.load offset=320
                              i32.const 2147483647
                              i32.and
                              local.tee 9
                              i32.const 1
                              i32.sub
                              local.tee 5
                              i32.ne
                              if  ;; label = @14
                                local.get 2
                                i32.load offset=312
                                local.set 6
                                br 3 (;@11;)
                              end
                              local.get 9
                              i32.const 2147483640
                              i32.eq
                              br_if 3 (;@10;)
                              i32.const 2147483639
                              local.set 8
                              local.get 2
                              i32.load offset=312
                              local.set 10
                              local.get 5
                              i32.const 1073741810
                              i32.gt_u
                              if  ;; label = @14
                                local.get 5
                                local.set 3
                                br 2 (;@12;)
                              end
                              local.get 5
                              i32.eqz
                              if  ;; label = @14
                                i32.const 0
                                local.set 3
                                i32.const 11
                                br 1 (;@13;)
                              end
                              i32.const 11
                              local.get 5
                              local.tee 3
                              i32.const 1
                              i32.shl
                              i32.const 7
                              i32.or
                              i32.const 1
                              i32.add
                              local.get 3
                              i32.const 6
                              i32.lt_u
                              select
                            end
                            local.set 8
                            local.get 3
                            i32.const 1
                            i32.add
                            local.set 9
                          end
                          local.get 8
                          call $allocate_or_abort_207
                          local.set 6
                          block  ;; label = @12
                            local.get 3
                            i32.eqz
                            local.tee 5
                            br_if 0 (;@12;)
                            local.get 5
                            br_if 0 (;@12;)
                            local.get 6
                            local.get 10
                            local.get 3
                            memory.copy
                          end
                          local.get 9
                          i32.const 11
                          i32.ne
                          if  ;; label = @12
                            local.get 10
                            call $free
                          end
                          local.get 2
                          local.get 6
                          i32.store offset=312
                          local.get 2
                          local.get 8
                          i32.const -2147483648
                          i32.or
                          i32.store offset=320
                        end
                        local.get 2
                        local.get 3
                        i32.const 1
                        i32.add
                        i32.store offset=316
                        br 2 (;@8;)
                      end
                      call $fn_225
                      unreachable
                    end
                    local.get 2
                    local.get 5
                    i32.const 1
                    i32.add
                    i32.const 127
                    i32.and
                    i32.store8 offset=323
                    local.get 2
                    i32.const 312
                    i32.add
                    local.set 6
                    local.get 5
                    local.set 3
                  end
                  local.get 3
                  local.get 6
                  i32.add
                  local.tee 3
                  i32.const 0
                  i32.store8 offset=1
                  local.get 3
                  local.get 14
                  i32.store8
                end
                local.get 11
                i32.const 1
                i32.add
                local.tee 11
                local.get 18
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 2
              i32.load offset=332
              local.get 2
              i32.load8_s offset=339
              local.tee 3
              local.get 3
              i32.const 0
              i32.lt_s
              local.tee 3
              select
              if  ;; label = @6
                local.get 4
                i32.load
                i32.const 12
                i32.sub
                i32.load
                local.set 5
                local.get 2
                i32.load offset=328
                local.set 6
                local.get 2
                local.get 16
                call $fn_218
                i32.store offset=348
                local.get 2
                local.get 16
                i32.store offset=344
                local.get 2
                local.get 2
                i64.load offset=344 align=4
                i64.store offset=296
                local.get 2
                i32.const 308
                i32.add
                local.tee 8
                local.get 0
                local.get 13
                i32.const 0
                i32.const 0
                local.get 1
                local.get 2
                i32.const 296
                i32.add
                call $fn_430
                local.get 2
                local.get 6
                local.get 2
                i32.const 328
                i32.add
                local.get 3
                select
                i32.store offset=272
                local.get 2
                local.get 2
                i32.load offset=308
                i32.const 8
                i32.add
                i32.store offset=276
                local.get 2
                local.get 2
                i32.load offset=312
                local.get 2
                i32.const 312
                i32.add
                local.get 2
                i32.load8_s offset=323
                i32.const 0
                i32.lt_s
                select
                i32.store offset=280
                local.get 4
                local.get 5
                i32.add
                i32.const 83596
                local.get 2
                i32.const 272
                i32.add
                call $fn_213
                local.get 8
                call $fn_209
                drop
              end
              local.get 2
              i32.load8_s offset=323
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.load offset=320
                drop
                local.get 2
                i32.load offset=312
                call $free
              end
              local.get 2
              i32.load8_s offset=339
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.load offset=336
                drop
                local.get 2
                i32.load offset=328
                call $free
              end
              local.get 13
              i32.const 1
              i32.add
              local.tee 13
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.const 90044
          i32.const 0
          call $fn_213
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 3
        local.get 7
        i32.const 2
        i32.const 16
        i32.const 31025
        i32.const 1
        i32.const 0
        local.get 2
        i32.const 312
        i32.add
        local.get 3
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=32
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 2
        local.get 1
        i32.load offset=24
        i32.store offset=256
        local.get 4
        i32.add
        i32.const 83986
        local.get 2
        i32.const 256
        i32.add
        call $fn_213
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load8_u offset=140
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 4 (;@1;) 2 (;@3;)
            end
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 5
            local.get 2
            i32.const 26541
            i32.store offset=224
            local.get 2
            local.get 2
            i32.load offset=312
            local.tee 3
            i32.store offset=228
            local.get 2
            i32.const 26541
            i32.store offset=232
            local.get 2
            i32.const 26541
            i32.store offset=236
            local.get 2
            local.get 3
            i32.store offset=240
            local.get 2
            i32.const 26541
            i32.store offset=244
            local.get 2
            local.get 3
            i32.store offset=208
            local.get 2
            i32.const 24352
            i32.store offset=212
            local.get 2
            local.get 3
            i32.store offset=216
            local.get 2
            i32.const 26541
            i32.store offset=220
            local.get 4
            local.get 5
            i32.add
            i32.const 3414
            local.get 2
            i32.const 208
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 5
          local.get 2
          local.get 2
          i32.load offset=312
          local.tee 3
          i32.store offset=176
          local.get 2
          i32.const 24352
          i32.store offset=180
          local.get 2
          local.get 3
          i32.store offset=184
          local.get 2
          i32.const 26541
          i32.store offset=188
          local.get 2
          local.get 3
          i32.store offset=192
          local.get 2
          i32.const 26541
          i32.store offset=196
          local.get 2
          i32.const 26541
          i32.store offset=160
          local.get 2
          i32.const 26541
          i32.store offset=164
          local.get 2
          local.get 3
          i32.store offset=168
          local.get 2
          i32.const 26541
          i32.store offset=172
          local.get 4
          local.get 5
          i32.add
          i32.const 83447
          local.get 2
          i32.const 160
          i32.add
          call $fn_213
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load8_u offset=141
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 4 (;@1;) 2 (;@3;)
            end
            local.get 4
            i32.load
            i32.const 12
            i32.sub
            i32.load
            local.set 5
            local.get 2
            i32.const 25582
            i32.store offset=128
            local.get 2
            local.get 2
            i32.load offset=312
            local.tee 3
            i32.store offset=132
            local.get 2
            i32.const 25582
            i32.store offset=136
            local.get 2
            i32.const 25582
            i32.store offset=140
            local.get 2
            local.get 3
            i32.store offset=144
            local.get 2
            i32.const 25582
            i32.store offset=148
            local.get 2
            local.get 3
            i32.store offset=112
            local.get 2
            i32.const 27298
            i32.store offset=116
            local.get 2
            local.get 3
            i32.store offset=120
            local.get 2
            i32.const 25582
            i32.store offset=124
            local.get 4
            local.get 5
            i32.add
            i32.const 3414
            local.get 2
            i32.const 112
            i32.add
            call $fn_213
            br 1 (;@3;)
          end
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 5
          local.get 2
          local.get 2
          i32.load offset=312
          local.tee 3
          i32.store offset=80
          local.get 2
          i32.const 27298
          i32.store offset=84
          local.get 2
          local.get 3
          i32.store offset=88
          local.get 2
          i32.const 25582
          i32.store offset=92
          local.get 2
          local.get 3
          i32.store offset=96
          local.get 2
          i32.const 25582
          i32.store offset=100
          local.get 2
          i32.const 25582
          i32.store offset=64
          local.get 2
          i32.const 25582
          i32.store offset=68
          local.get 2
          local.get 3
          i32.store offset=72
          local.get 2
          i32.const 25582
          i32.store offset=76
          local.get 4
          local.get 5
          i32.add
          i32.const 83447
          local.get 2
          i32.const -64
          i32.sub
          call $fn_213
        end
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 2
        local.get 2
        i32.load offset=312
        local.tee 5
        i32.store offset=48
        local.get 2
        local.get 5
        i32.store offset=52
        local.get 4
        i32.add
        i32.const 98948
        local.get 2
        i32.const 48
        i32.add
        call $fn_213
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 3
        local.get 7
        i32.const 2
        i32.const 18
        i32.const 25789
        i32.const 1
        i32.const 0
        i32.const 0
        local.get 3
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        local.tee 3
        i32.store offset=28
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 5
        local.get 2
        local.get 1
        i32.load offset=4
        local.tee 6
        local.get 3
        local.get 6
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        i32.store offset=32
        local.get 4
        local.get 5
        i32.add
        i32.const 81741
        local.get 2
        i32.const 32
        i32.add
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 93479
        i32.const 0
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 89174
        i32.const 0
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 99219
        i32.const 0
        call $fn_213
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 2
        i32.const 11
        i32.store offset=332
        local.get 2
        i32.const 39933
        i32.store offset=328
        local.get 2
        local.get 2
        i64.load offset=328 align=4
        i64.store offset=24
        local.get 2
        i32.const 344
        i32.add
        local.tee 5
        local.get 0
        i32.const 0
        i32.const 0
        i32.const 0
        local.get 1
        local.get 2
        i32.const 24
        i32.add
        call $fn_430
        local.get 2
        local.get 2
        i32.load offset=344
        i32.const 8
        i32.add
        i32.store offset=16
        local.get 4
        i32.add
        i32.const 84088
        local.get 2
        i32.const 16
        i32.add
        call $fn_213
        local.get 5
        call $fn_209
        drop
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 84939
        i32.const 0
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 85293
        i32.const 0
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 86673
        i32.const 0
        call $fn_213
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 90257
        i32.const 0
        call $fn_213
      end
      local.get 7
      i32.load offset=76
      i32.const 64
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 3
        local.get 7
        i32.const 2
        i32.const 25
        i32.const 25807
        i32.const 1
        i32.const 0
        i32.const 0
        local.get 3
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 3
        local.get 7
        i32.const 2
        i32.const 22
        i32.const 58902
        i32.const 1
        i32.const 0
        i32.const 0
        local.get 3
        i32.load
        i32.load offset=52
        call_indirect (type 15)
        i32.store offset=24
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.get 1
        i32.load offset=4
        local.tee 5
        local.get 0
        i32.load offset=20
        local.get 5
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        local.set 5
        local.get 2
        local.get 1
        i32.load offset=4
        local.tee 1
        local.get 0
        i32.load offset=24
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 3)
        i32.store offset=4
        local.get 2
        local.get 5
        i32.store
        local.get 4
        i32.add
        i32.const 94841
        local.get 2
        call $fn_213
      end
      local.get 12
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 4
        local.get 4
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.const 86651
        i32.const 0
        call $fn_213
      end
      local.get 4
      local.get 4
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.const 84633
      i32.const 0
      call $fn_213
      local.get 2
      i32.const 352
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 12494
  ;; Public source: GrYUVtoRGBEffect::name() const | src/gpu/ganesh/effects/GrYUVtoRGBEffect.cpp | match: exact
  ;; Initial table slot: 8024
  (func $fn_12494 (type 1) (param i32) (result i32)
    i32.const 31654)
  ;; Function 12495
  ;; Public source: portable::cmplt_3_floats(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 668
  (func $fn_12495 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    local.get 12
    v128.load
    local.get 12
    v128.load offset=48
    f32x4.lt
    v128.store
    local.get 12
    local.get 12
    v128.load offset=16
    local.get 12
    v128.load offset=64
    f32x4.lt
    v128.store offset=16
    local.get 12
    local.get 12
    v128.load offset=32
    local.get 12
    v128.load offset=80
    f32x4.lt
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
  ;; Function 12496
  ;; Public source: GrYUVtoRGBEffect::clone() const | src/gpu/ganesh/effects/GrYUVtoRGBEffect.cpp | match: exact
  ;; Initial table slot: 8025
  (func $fn_12496 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 144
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
    i32.const 1844708
    i32.store
    local.get 1
    local.get 0
    v128.load offset=44 align=4
    v128.store offset=44 align=4
    local.get 1
    local.get 0
    v128.load offset=60 align=4
    v128.store offset=60 align=4
    local.get 1
    local.get 0
    i32.load offset=76
    i32.store offset=76
    local.get 1
    local.get 0
    i32.load8_u offset=82
    i32.store8 offset=82
    local.get 1
    local.get 0
    i64.load offset=84 align=4
    i64.store offset=84 align=4
    local.get 1
    local.get 0
    v128.load offset=92 align=4
    v128.store offset=92 align=4
    local.get 1
    local.get 0
    v128.load offset=108 align=4
    v128.store offset=108 align=4
    local.get 1
    local.get 0
    v128.load offset=124 align=4
    v128.store offset=124 align=4
    local.get 1
    i32.const 0
    i32.store16 offset=140 align=1
    local.get 1
    local.get 0
    i32.load16_u offset=80
    i32.store16 offset=80
    local.get 1
    local.get 0
    i32.load16_u offset=140
    i32.store16 offset=140
    local.get 1)
  ;; Function 12497
  ;; Public source: GrYUVtoRGBEffect::onIsEqual(GrFragmentProcessor const&) const | src/gpu/ganesh/effects/GrYUVtoRGBEffect.cpp | match: exact
  ;; Initial table slot: 8028
  (func $fn_12497 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.get 1
      i32.load offset=44
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      local.get 1
      i32.load offset=48
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.get 1
      i32.load offset=52
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=56
      local.get 1
      i32.load offset=56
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
      i32.load offset=72
      local.get 1
      i32.load offset=72
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=80 align=1
      local.get 1
      i32.load16_u offset=80 align=1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=76
      local.get 1
      i32.load offset=76
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=82
      local.get 1
      i32.load8_u offset=82
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 84
      i32.add
      local.get 1
      i32.const 84
      i32.add
      call $fn_590
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=124
      local.get 1
      f32.load offset=124
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=128
      local.get 1
      f32.load offset=128
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=132
      local.get 1
      f32.load offset=132
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=136
      local.get 1
      f32.load offset=136
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=140
      local.get 1
      i32.load8_u offset=140
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=141
      local.get 1
      i32.load8_u offset=141
      i32.eq
      local.set 2
    end
    local.get 2)
  ;; Function 12498
  ;; Public source: GrYUVtoRGBEffect::onAddToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/effects/GrYUVtoRGBEffect.cpp | match: close
  ;; Initial table slot: 8027
  (func $fn_12498 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=44
    local.tee 4
    local.get 0
    i32.load offset=48
    i32.const 2
    i32.shl
    i32.const 1020
    i32.and
    i32.or
    i32.const 0
    local.get 4
    i32.const 0
    i32.ge_s
    local.tee 3
    select
    local.set 1
    local.get 0
    i32.load offset=52
    local.tee 4
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=56
      i32.const 2
      i32.shl
      i32.const 1020
      i32.and
      local.get 4
      i32.or
      i32.const 4
      i32.const 0
      local.get 3
      select
      i32.shl
      local.get 1
      i32.or
      local.set 1
      i32.const 2
      i32.const 1
      local.get 3
      select
      local.set 3
    end
    local.get 0
    i32.load offset=60
    local.tee 4
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      i32.const 2
      i32.shl
      i32.const 1020
      i32.and
      local.get 4
      i32.or
      local.get 3
      i32.const 2
      i32.shl
      i32.shl
      local.get 1
      i32.or
      local.set 1
      local.get 3
      i32.const 1
      i32.add
      local.set 3
    end
    local.get 0
    i32.load offset=68
    local.tee 4
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.const 2
      i32.shl
      i32.const 1020
      i32.and
      local.get 4
      i32.or
      local.get 3
      i32.const 2
      i32.shl
      i32.shl
      local.get 1
      i32.or
      local.set 1
    end
    local.get 0
    i32.load8_u offset=80
    i32.const 17
    i32.shl
    local.get 1
    i32.const 65536
    i32.or
    local.get 1
    local.get 0
    i32.load offset=76
    i32.const 64
    i32.eq
    select
    i32.or
    local.get 0
    i32.load8_u offset=81
    i32.const 18
    i32.shl
    i32.or
    local.set 1
    local.get 0
    i32.load8_u offset=82
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load8_u offset=140
      i32.const 20
      i32.shl
      local.get 0
      i32.load8_u offset=141
      i32.const 22
      i32.shl
      i32.or
      local.get 1
      i32.or
      i32.const 524288
      i32.or
      local.set 1
    end
    local.get 5
    i32.const 7
    i32.store offset=12
    local.get 5
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 0
    local.get 5
    local.get 5
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 1
    local.get 5
    local.get 0
    call_indirect (type 6)
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 12499
  ;; Public source: GrYUVtoRGBEffect::onMakeProgramImpl() const | src/gpu/ganesh/effects/GrYUVtoRGBEffect.cpp | match: exact
  ;; Initial table slot: 8026
  (func $fn_12499 (type 1) (param i32) (result i32)
    i32.const 36
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 0
    i32.const 0
    i32.store offset=32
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
    i32.const 1844748
    i32.store
    local.get 0
    i64.const -1
    i64.store offset=28 align=4
    local.get 0)
