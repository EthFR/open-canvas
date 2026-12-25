  ;; Function 1291
  ;; Initial table slot: 311
  (func $fn_1291 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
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
      i32.load offset=24
      local.set 6
      local.get 5
      i32.load offset=28
      local.set 8
      local.get 5
      i32.load offset=32
      local.set 10
      local.get 5
      i32.load offset=36
      local.set 9
      local.get 5
      i32.load offset=40
      local.set 11
      local.get 5
      i32.load offset=44
      local.set 12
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
        local.tee 2
        i32.const 32
        i32.sub
        local.tee 10
        global.set 0
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_41
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 10
          i32.const 8
          i32.add
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 0
          call $fn_68
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 11
          i32.const 16
          i32.add
          local.set 12
          i32.const 0
          local.set 2
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 11
            i32.load offset=4
            local.tee 3
            i32.const 2147483647
            i32.and
            local.get 2
            i32.gt_s
            local.set 6
          end
          local.get 6
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 12
                  local.get 2
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 2
                local.get 12
                i32.add
                i32.load8_u
              end
              local.tee 3
              i32.const 37
              i32.eq
              local.set 6
            end
            block  ;; label = @5
              local.get 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  local.get 2
                  call $fn_828
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                local.get 6
                local.get 3
                i32.const 0
                i32.lt_s
                global.get 1
                select
                local.set 6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    br_if 1 (;@7;)
                    local.get 2
                    i32.const 3
                    i32.add
                    local.set 6
                    local.get 3
                    i32.const 127
                    i32.le_u
                    local.tee 8
                    if  ;; label = @9
                      local.get 4
                      br_if 4 (;@5;)
                      i32.const 37
                      local.get 3
                      local.get 3
                      call $fn_827
                      local.tee 8
                      select
                      local.set 3
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 6
                      local.get 8
                      select
                      local.set 6
                      br 4 (;@5;)
                    end
                    block (result i32)  ;; label = @9
                      local.get 3
                      i32.const 2147483616
                      i32.and
                      i32.const 192
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        i32.const 31
                        i32.and
                        local.set 3
                        i32.const 128
                        local.set 8
                        i32.const 1
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 2147483632
                      i32.and
                      i32.const 224
                      i32.eq
                      if  ;; label = @10
                        local.get 3
                        i32.const 15
                        i32.and
                        local.set 3
                        i32.const 2048
                        local.set 8
                        i32.const 2
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 2147483640
                      i32.and
                      i32.const 240
                      i32.ne
                      if  ;; label = @10
                        i32.const 1
                        local.set 8
                        i32.const 0
                        local.set 3
                        i32.const 0
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 7
                      i32.and
                      local.set 3
                      i32.const 65536
                      local.set 8
                      i32.const 3
                    end
                    local.set 2
                  end
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 9
                      local.get 2
                      i32.const 0
                      i32.gt_s
                      global.get 1
                      select
                      local.tee 9
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 7
                        i32.const 3
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 11
                          local.get 6
                          call $fn_828
                          i32.const 3
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 9
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 9
                          i32.const 0
                          i32.lt_s
                          br_if 4 (;@7;)
                          local.get 9
                          i32.const 192
                          i32.and
                          i32.const 128
                          i32.ne
                          br_if 3 (;@8;)
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.set 2
                          local.get 9
                          i32.const 63
                          i32.and
                          local.tee 9
                          local.get 3
                          i32.const 6
                          i32.shl
                          i32.or
                          local.set 3
                          local.get 6
                          i32.const 3
                          i32.add
                          local.set 6
                          br 2 (;@9;)
                        end
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      local.get 8
                      i32.lt_s
                      local.get 3
                      i32.const 1114111
                      i32.gt_s
                      local.tee 8
                      i32.or
                      local.tee 2
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const -2048
                      i32.and
                      i32.const 55296
                      i32.ne
                      local.tee 2
                      br_if 4 (;@5;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 21458
                    call $fn_582
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i32.load offset=8
                  i32.load offset=16
                  local.tee 0
                  i32.const 16
                  i32.add
                  local.set 2
                  local.get 10
                  i32.load offset=12
                  local.set 3
                  local.get 0
                  i32.load offset=4
                  local.set 0
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  local.get 0
                  call_indirect (type 0)
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i64.const 25769803776
                  local.set 1
                  br 5 (;@2;)
                end
              end
              local.get 6
              local.get 2
              i32.const 1
              i32.add
              global.get 1
              select
              local.set 6
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.set 2
              local.get 10
              i32.const 8
              i32.add
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 6
              local.get 3
              call $via_QTS_Dump_172
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 8
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 0
        local.get 10
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 0
        global.get 1
        i32.eqz
        local.get 7
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_61
          i32.const 9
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
        local.get 10
        i32.const 32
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
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 8
    i32.store offset=28
    local.get 5
    local.get 10
    i32.store offset=32
    local.get 5
    local.get 9
    i32.store offset=36
    local.get 5
    local.get 11
    i32.store offset=40
    local.get 5
    local.get 12
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1292
  ;; Initial table slot: 308
  (func $fn_1292 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 3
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_207
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
        local.get 2
        call $fn_277
        local.get 2
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 0
        i32.const 10
        i32.const 0
        call $fn_328
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_82
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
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
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1293
  ;; Initial table slot: 307
  (func $fn_1293 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64)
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
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_207
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 5
      local.get 6
      i32.eqz
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 2 (;@2;)
          end
          local.get 2
          i32.const 12
          i32.add
          local.set 5
          local.get 3
          i64.load offset=8
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 1
          call $fn_129
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            br_if 1 (;@3;)
            i64.const -42949672960
            local.set 1
            local.get 2
            i32.load offset=12
            local.tee 3
            i32.eqz
            local.get 3
            i32.const 37
            i32.sub
            i32.const -35
            i32.ge_u
            i32.or
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            call $fn_277
            local.get 6
            i32.add
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 0
            local.get 3
            i32.const 1025
            call $fn_328
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_82
          i32.const 3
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
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1294
  ;; Initial table slot: 319
  (func $fn_1294 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 f64)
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
      i64.load offset=20 align=4
      local.set 6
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 3
        i64.load
        local.tee 1
        i64.const 32
        i64.shr_u
        local.tee 6
        i64.eqz
        local.get 6
        i32.wrap_i64
        i32.const 9
        i32.add
        i32.const 17
        i32.ge_u
        i32.or
        i32.eqz
        local.set 3
        i64.const 4294967296
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 2
          i32.const 8
          i32.add
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 1
          call $fn_73
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          local.set 6
          local.get 0
          br_if 1 (;@2;)
          local.get 2
          f64.load offset=8
          local.tee 7
          f64.abs
          f64.const 0x1.fffffffffffffp+52 (;=9.0072e+15;)
          f64.le
          local.get 7
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.lt_u
          local.get 7
          f64.floor
          local.get 7
          f64.eq
          i32.and
          i32.and
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
          local.set 6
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
  ;; Function 1295
  ;; Initial table slot: 318
  (func $fn_1295 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32)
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
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_720
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.get 0
        i32.const 0
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.get 0
        i32.const 0
        i32.lt_s
        select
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
  ;; Function 1296
  ;; Initial table slot: 317
  (func $fn_1296 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=8 align=4
      local.set 4
      local.get 3
      i32.load offset=4
      local.set 3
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
        local.set 5
      end
      block (result i64)  ;; label = @2
        global.get 1
        i32.const 1
        global.get 1
        if (result i32)  ;; label = @3
          local.get 2
        else
          local.get 3
          i64.load
          i64.const 32
          i64.shr_u
          local.tee 1
          i64.const 0
          i64.ne
        end
        select
        i32.eqz
        if  ;; label = @3
          i64.const 4294967296
          local.tee 4
          local.get 1
          i32.wrap_i64
          i32.const 9
          i32.add
          i32.const 17
          i32.lt_u
          br_if 1 (;@2;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 4
          local.get 3
          local.get 3
          call $fn_829
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 4
        end
      end
      local.set 4
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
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
    local.get 3
    i32.store offset=4
    local.get 2
    local.get 4
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1297
  ;; Initial table slot: 316
  (func $fn_1297 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=8 align=4
      local.set 4
      local.get 3
      i32.load offset=4
      local.set 3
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
        local.set 5
      end
      block (result i64)  ;; label = @2
        global.get 1
        i32.const 1
        global.get 1
        if (result i32)  ;; label = @3
          local.get 2
        else
          local.get 3
          i64.load
          i64.const 32
          i64.shr_u
          local.tee 1
          i64.const 0
          i64.ne
        end
        select
        i32.eqz
        if  ;; label = @3
          i64.const 4294967296
          local.tee 4
          local.get 1
          i32.wrap_i64
          i32.const 9
          i32.add
          i32.const 17
          i32.lt_u
          br_if 1 (;@2;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 4
          local.get 3
          local.get 3
          call $fn_830
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 4
        end
      end
      local.set 4
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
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
    local.get 3
    i32.store offset=4
    local.get 2
    local.get 4
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1298
  ;; Initial table slot: 324
  (func $fn_1298 (type 2) (param i32 i64 i32 i32) (result i64)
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
        call $fn_361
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
  ;; Function 1299
  ;; Initial table slot: 323
  (func $fn_1299 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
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
      i32.load offset=24
      local.set 6
      local.get 5
      i64.load offset=28 align=4
      local.set 9
      local.get 5
      f64.load offset=36 align=4
      local.set 10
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
        i32.const 80
        i32.sub
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_361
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
        local.tee 9
        i64.const 25769803776
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          i32.const 10
          local.set 6
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              br_if 1 (;@4;)
              local.get 3
              i64.load
              local.tee 9
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              local.tee 3
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_842
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 0
              i32.lt_s
              local.tee 3
              br_if 2 (;@3;)
            end
          end
          local.get 3
          local.get 1
          i64.const 4294967295
          i64.le_u
          global.get 1
          select
          local.tee 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 1
              i64.extend32_s
              local.tee 1
              local.get 6
              call $fn_757
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 3
              call $fn_118
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 1
            call $fn_105
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            local.get 3
            br_if 2 (;@2;)
            local.get 2
            f64.load
            local.set 10
            i32.const 8
            i32.const 0
            local.get 6
            i32.const 10
            i32.ne
            select
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            local.get 6
            i32.const 0
            local.get 3
            call $fn_283
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 80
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
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 9
    i64.store offset=28 align=4
    local.get 5
    local.get 10
    f64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
