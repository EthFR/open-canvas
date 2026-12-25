  ;; Function 1358
  ;; Initial table slot: 397
  (func $fn_1358 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i64.load offset=20 align=4
      local.set 6
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_586
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 1
        i64.store offset=8
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 6
        i64.const 25769803776
        i64.eq
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 1
            local.set 6
            br 2 (;@2;)
          end
          local.get 2
          i32.const 8
          i32.add
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i64.const 12884901888
          i32.const 1
          local.get 3
          call $fn_659
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 6
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 6
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1359
  ;; Initial table slot: 400
  (func $fn_1359 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i32.load offset=16
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 4
      local.get 6
      i32.load offset=24
      local.set 5
      local.get 6
      i32.load offset=28
      local.set 7
      local.get 6
      i32.load offset=32
      local.set 9
      local.get 6
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 8
      end
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.ge_u
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 1
                      i32.wrap_i64
                      local.tee 2
                      i32.load16_u offset=6
                      i32.const 48
                      i32.eq
                      local.tee 7
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    i32.const 1
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.load offset=32
                  local.set 7
                  local.get 4
                  i32.const 1
                  i32.store
                  local.get 7
                  br_if 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 8951
                i32.const 0
                call $fn_23
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.load
              local.tee 9
              i32.const 1
              i32.sub
              local.set 2
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          br_table 1 (;@10;) 1 (;@10;) 6 (;@5;) 5 (;@6;) 0 (;@11;)
                        end
                        local.get 5
                        br_if 3 (;@7;)
                        i32.const 0
                        local.set 3
                        local.get 7
                        i32.load offset=4
                        local.tee 5
                        local.set 2
                        br 2 (;@8;)
                      end
                      local.get 7
                      i32.load offset=4
                      local.set 2
                      local.get 3
                      i64.load
                      local.tee 1
                      i64.const -38654705664
                      i64.ge_u
                      if  ;; label = @10
                        local.get 1
                        i32.wrap_i64
                        local.tee 3
                        i32.load
                        i32.const 1
                        i32.add
                        local.set 6
                        local.get 3
                        local.get 6
                        i32.store
                      end
                      local.get 5
                      i32.const 2
                      i32.ne
                      local.set 3
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        br_if 1 (;@9;)
                        i32.const 1
                        local.set 3
                        local.get 9
                        i32.const 1
                        i32.ne
                        br_if 1 (;@9;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 1
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_139
                        i32.const 1
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        i32.load offset=4
                        local.set 5
                        br 2 (;@8;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=96
                      local.tee 3
                      local.get 5
                      i64.extend_i32_u
                      i64.store
                      local.get 3
                      i32.const 8
                      i32.sub
                      local.get 1
                      i64.store
                      local.get 2
                      local.get 3
                      i32.const 8
                      i32.add
                      i32.store offset=96
                      local.get 2
                      local.set 5
                      i32.const 0
                      local.set 3
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 3
                    i32.store offset=28
                    local.get 7
                    i32.const 3
                    i32.store
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    call $via_QTS_Eval_322
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.store
                    local.get 7
                    i32.load offset=4
                    i32.load offset=32
                    local.set 3
                  end
                  local.get 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.set 0
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 3
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 7
                      call $fn_395
                      i32.const 3
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      return
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.const 4294967296
                    i64.ge_u
                    br_if 6 (;@2;)
                    local.get 2
                    i32.load offset=96
                    i32.const 8
                    i32.sub
                    local.tee 0
                    i64.load
                    local.set 10
                    local.get 0
                    i64.const 12884901888
                    i64.store
                    local.get 1
                    i64.const 2
                    i64.eq
                    if  ;; label = @9
                      local.get 7
                      i32.const 2
                      i32.store
                      local.get 4
                      i32.const 2
                      i32.store
                      local.get 10
                      return
                    end
                    local.get 4
                    i32.const 0
                    i32.store
                    local.get 10
                    return
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=16
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 7
                  call $fn_395
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 1
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 5 (;@3;)
                  end
                  local.get 3
                  i64.load
                  local.tee 1
                  i64.const -38654705664
                  i64.lt_u
                  br_if 4 (;@3;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 0
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 2
                  local.get 0
                  local.get 2
                  i32.store
                  local.get 1
                  return
                end
                local.get 3
                i64.load
                local.tee 1
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  local.tee 2
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 2
                  local.get 3
                  i32.store
                end
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_139
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 8917
              i32.const 0
              call $fn_23
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          local.get 1
          i64.const 25769803776
          global.get 1
          select
          local.set 1
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 19412
        i32.const 18527
        i32.const 20535
        i32.const 4937
        call $host_b
        unreachable
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i32.store offset=12
    local.get 6
    local.get 3
    i32.store offset=16
    local.get 6
    local.get 4
    i32.store offset=20
    local.get 6
    local.get 5
    i32.store offset=24
    local.get 6
    local.get 7
    i32.store offset=28
    local.get 6
    local.get 9
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1360
  ;; Initial table slot: 401
  (func $fn_1360 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 60
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i64.load offset=24 align=4
      local.set 11
      local.get 5
      i32.load offset=32
      local.set 6
      local.get 5
      i64.load offset=36 align=4
      local.set 12
      local.get 5
      i32.load offset=44
      local.set 8
      local.get 5
      i32.load offset=48
      local.set 9
      local.get 5
      i64.load offset=52 align=4
      local.set 13
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 8
        i32.add
        local.set 6
        local.get 3
        i64.load
        local.set 11
        i64.const 25769803776
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 11
        call $via_QTS_bjson_decode_173
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 3
          i64.load offset=8
          local.tee 11
          i64.const -38654705664
          i64.ge_u
          local.tee 3
          if  ;; label = @4
            local.get 11
            i32.wrap_i64
            local.tee 3
            i32.load
            i32.const 1
            i32.add
            local.set 6
            local.get 3
            local.get 6
            i32.store
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_701
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 11
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          i64.const -4294967296
          i64.and
          local.tee 13
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 2
          i64.load offset=8
          local.tee 12
          i64.eqz
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 30064771072
            local.set 1
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              i64.const 30064771072
              i64.eq
              if  ;; label = @6
                local.get 12
                i64.const 31
                i64.gt_u
                br_if 1 (;@5;)
                local.get 11
                i64.extend32_s
                i64.const 64
                local.get 12
                i64.sub
                local.tee 1
                i64.shl
                local.tee 11
                local.get 1
                i64.shr_s
                local.get 11
                local.get 1
                i64.shr_u
                local.get 4
                select
                i64.const 4294967295
                i64.and
                i64.const 30064771072
                i64.or
                local.set 1
                br 4 (;@2;)
              end
              local.get 12
              local.get 11
              i32.wrap_i64
              local.tee 6
              i32.load offset=4
              i32.const 5
              i32.shl
              i64.extend_i32_u
              i64.lt_u
              br_if 1 (;@4;)
            end
            local.get 11
            local.set 1
            br 2 (;@2;)
          end
          local.get 12
          i64.const 31
          i64.add
          i64.const 5
          i64.shr_u
          i32.wrap_i64
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_90
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        i32.const 2
        i32.eq
        local.get 8
        local.get 9
        i32.eqz
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 7
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          local.get 3
          i32.store offset=4
          local.get 9
          i32.const 8
          i32.add
          local.set 8
          local.get 6
          i32.const 8
          i32.add
          local.set 6
          local.get 3
          i32.const 1
          i32.sub
          local.set 5
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 3
            local.get 5
            i32.ne
            if  ;; label = @5
              local.get 8
              local.get 3
              i32.const 2
              i32.shl
              local.tee 10
              i32.add
              local.get 6
              local.get 10
              i32.add
              i32.load
              i32.store
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          local.get 8
          local.get 5
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 3
          local.get 6
          i32.add
          i32.load
          i32.const 0
          local.get 12
          i32.wrap_i64
          i32.sub
          local.tee 3
          i32.shl
          local.tee 8
          local.get 3
          i32.shr_s
          local.get 8
          local.get 3
          i32.shr_u
          local.get 4
          select
          local.tee 3
          i32.store
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_252
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_195
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 11
    i64.store offset=24 align=4
    local.get 5
    local.get 6
    i32.store offset=32
    local.get 5
    local.get 12
    i64.store offset=36 align=4
    local.get 5
    local.get 8
    i32.store offset=44
    local.get 5
    local.get 9
    i32.store offset=48
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1361
  ;; Initial table slot: 403
  (func $fn_1361 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 5
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_843
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1362
  ;; Initial table slot: 402
  (func $fn_1362 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 7
      local.get 4
      i32.load offset=28
      local.set 4
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_843
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 7
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 1
          return
        end
        i32.const 10
        local.set 4
        local.get 2
        i32.eqz
        local.set 2
      end
      block (result i64)  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            local.get 3
            i64.load
            local.tee 7
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_842
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            i64.const 25769803776
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 1
          local.get 4
          call $fn_759
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 7
        end
      end
      local.set 7
      global.get 1
      i32.eqz
      local.get 6
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 7
    i64.store offset=20 align=4
    local.get 5
    local.get 4
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1363
  ;; Initial table slot: 223
  (func $fn_1363 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 7
      local.get 4
      i32.load offset=32
      local.set 8
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 6
        global.set 0
        local.get 6
        i32.const 0
        i32.const 56
        memory.fill
        local.get 6
        i64.const 4607182418800017408
        i64.store offset=16
        local.get 2
        i32.eqz
        local.set 5
        i64.const -42949672960
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.tee 2
          i32.const 7
          i32.ge_s
          local.set 5
          i32.const 7
          local.get 2
          local.get 5
          select
          local.set 5
        end
        block  ;; label = @3
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 7
              i32.eq
              br_if 2 (;@3;)
              local.get 7
              i32.const 3
              i32.shl
              local.set 2
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              local.get 2
              local.get 6
              i32.add
              local.set 8
              local.get 2
              local.get 3
              i32.add
              local.tee 2
              i64.load
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              local.get 1
              call $fn_73
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.eqz
              local.tee 2
              br_if 1 (;@4;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 0
            call $fn_851
            local.tee 10
            f64.const -0x1p+31 (;=-2.14748e+09;)
            f64.ge
            local.get 10
            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
            f64.le
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 10
              i64.reinterpret_f64
              local.set 1
              br 1 (;@4;)
            end
            local.get 10
            i64.reinterpret_f64
            local.tee 1
            local.get 10
            i32.trunc_sat_f64_s
            local.tee 0
            f64.convert_i32_s
            i64.reinterpret_f64
            i64.ne
            br_if 0 (;@4;)
            local.get 0
            i64.extend_i32_u
            local.set 1
            br 2 (;@2;)
          end
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 10
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
          local.set 1
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const -64
        i32.sub
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 7
    i32.store offset=28
    local.get 4
    local.get 8
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
